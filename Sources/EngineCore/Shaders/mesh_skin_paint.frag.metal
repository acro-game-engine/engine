// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: f9bcba7932d48363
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

struct _394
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

struct _1589
{
    uint _m0[1];
};

struct _1851
{
    uint _m0[1];
};

struct _2765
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

struct _3447
{
    float4 _m0[1024];
};

struct _3481
{
    float4 _m0[1024];
};

struct _3489
{
    float4 _m0[1024];
};

struct _3582
{
    uint4 _m0[1024];
};

struct _3603
{
    uint4 _m0[1024];
};

struct _3697
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _24436 = {};
constant float2 _24474 = {};
constant float4 _24489 = {};
constant float _27285 = {};

constant spvUnsafeArray<float3, 4> _1070 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1387 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1396 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2478 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3804 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6836 [[color(0)]];
    float2 m_6844 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3456 [[user(locn0)]];
    float3 m_2836 [[user(locn1)]];
    float2 m_5397 [[user(locn2)]];
    float4 m_5993 [[user(locn3)]];
    float3 m_2870 [[user(locn4)]];
    float4 m_6321 [[user(locn5)]];
    float4 m_6845 [[user(locn6)]];
    float4 m_6846 [[user(locn7)]];
    float4 m_2841 [[user(locn8)]];
    float4 m_6013 [[user(locn9)]];
    float4 m_6614 [[user(locn10)]];
    float3 m_2976 [[user(locn11)]];
    float3 m_2978 [[user(locn12)]];
    float3 m_2980 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2765& _2767 [[buffer(2)]], constant _3447& _3449 [[buffer(3)]], constant _3481& _3483 [[buffer(4)]], constant _3489& _3491 [[buffer(5)]], constant _3582& _3584 [[buffer(6)]], constant _3603& _3605 [[buffer(7)]], constant _394& _396 [[buffer(15)]], constant _3697& _3699 [[buffer(16)]], const device _1589& _1591 [[buffer(22)]], const device _1851& _1853 [[buffer(24)]], texture2d<float> _416 [[texture(0)]], texture2d<float> _5984 [[texture(1)]], texture2d<float> _6400 [[texture(2)]], texture2d<float> _3232 [[texture(3)]], texture2d<float> _6084 [[texture(4)]], texture2d<float> _6699 [[texture(5)]], texture2d<float> _2416 [[texture(6)]], texture2d<float> _2522 [[texture(7)]], sampler _416Smplr [[sampler(0)]], sampler _2418 [[sampler(1)]], sampler _2524 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5974 = float2(dot(_2767._m2.xy, in.m_5397) + _2767._m2.z, dot(_2767._m3.xy, in.m_5397) + _2767._m3.z);
    bool _5978 = _2767._m7.x > 0.0;
    float4 _24405;
    float3 _24423;
    float3 _24443;
    float2 _24462;
    float4 _24481;
    float2 _24506;
    float4 _24526;
    float2 _24553;
    float4 _24575;
    if (_5978)
    {
        float3 _7006 = fast::normalize(transpose(float3x3(in.m_2976, in.m_2978, in.m_2980)) * fast::normalize(in.m_2836));
        float3 _7012 = fast::max(abs(_7006) - float3(0.5), float3(0.0));
        float3 _7015 = _7012 * _7012;
        float3 _7027 = _7015 / float3(fast::max((_7015.x + _7015.y) + _7015.z, 9.9999999392252902907785028219223e-09));
        float3 _7030 = in.m_2870 * _2767._m7.x;
        float3 _7032 = dfdx(in.m_2870);
        float3 _7034 = _7032 * _2767._m7.x;
        float3 _7036 = dfdy(in.m_2870);
        float3 _7038 = _7036 * _2767._m7.x;
        bool _7097 = (_2767._m7.y > 0.5) && (_2767._m7.y < 1.5);
        float2 _24393;
        if (_7097)
        {
            _24393 = _7030.yz;
        }
        else
        {
            _24393 = float2(_7030.z, -_7030.y);
        }
        float2 _7046 = _24393 + _2767._m7.zw;
        bool _7114 = _2767._m7.y > 1.5;
        float2 _24394;
        if (_7114)
        {
            _24394 = _7030.zx;
        }
        else
        {
            _24394 = _7030.xz;
        }
        float2 _7051 = _24394 + _2767._m7.zw;
        float2 _24395;
        if (_7097)
        {
            _24395 = _7030.yx;
        }
        else
        {
            _24395 = float2(_7030.x, -_7030.y);
        }
        float2 _7056 = _24395 + _2767._m7.zw;
        float2 _24396;
        if (_7097)
        {
            _24396 = _7034.yz;
        }
        else
        {
            _24396 = float2(_7034.z, -_7034.y);
        }
        float2 _24397;
        if (_7097)
        {
            _24397 = _7038.yz;
        }
        else
        {
            _24397 = float2(_7038.z, -_7038.y);
        }
        float4 _7067 = float4(_24396, _24397);
        float2 _24398;
        if (_7114)
        {
            _24398 = _7034.zx;
        }
        else
        {
            _24398 = _7034.xz;
        }
        float2 _24399;
        if (_7114)
        {
            _24399 = _7038.zx;
        }
        else
        {
            _24399 = _7038.xz;
        }
        float4 _7078 = float4(_24398, _24399);
        float2 _24400;
        if (_7097)
        {
            _24400 = _7034.yx;
        }
        else
        {
            _24400 = float2(_7034.x, -_7034.y);
        }
        float2 _24401;
        if (_7097)
        {
            _24401 = _7038.yx;
        }
        else
        {
            _24401 = float2(_7038.x, -_7038.y);
        }
        float4 _7089 = float4(_24400, _24401);
        float _7253 = _7027.x;
        float4 _24402;
        if (_7253 > 0.0)
        {
            _24402 = _5984.sample(_2418, _7046, gradient2d(_7067.xy, _7067.zw)) * _7253;
        }
        else
        {
            _24402 = float4(0.0);
        }
        float _7272 = _7027.y;
        float4 _24403;
        if (_7272 > 0.0)
        {
            _24403 = _24402 + (_5984.sample(_2418, _7051, gradient2d(_7078.xy, _7078.zw)) * _7272);
        }
        else
        {
            _24403 = _24402;
        }
        float _7291 = _7027.z;
        float4 _24404;
        if (_7291 > 0.0)
        {
            _24404 = _24403 + (_5984.sample(_2418, _7056, gradient2d(_7089.xy, _7089.zw)) * _7291);
        }
        else
        {
            _24404 = _24403;
        }
        _24575 = _7089;
        _24553 = _7056;
        _24526 = _7078;
        _24506 = _7051;
        _24481 = _7067;
        _24462 = _7046;
        _24443 = _7027;
        _24423 = _7006;
        _24405 = _24404;
    }
    else
    {
        _24575 = _24489;
        _24553 = _24474;
        _24526 = _24489;
        _24506 = _24474;
        _24481 = _24489;
        _24462 = _24474;
        _24443 = _24436;
        _24423 = _24436;
        _24405 = _5984.sample(_2418, _5974);
    }
    float3 _6017 = ((in.m_5993.xyz * _2767._m0.xyz) * _24405.xyz) * in.m_6013.xyz;
    float3 _24408;
    if (_2767._m1.x > 0.5)
    {
        float2 _6032 = floor(in.m_3456.xz * float2(0.5));
        _24408 = _6017 * ((mod(abs(_6032.x + _6032.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24408 = _6017;
    }
    float3 _24780;
    float _25369;
    float2 _25443;
    if (_2767._m3.w > 0.5)
    {
        float3 _7368;
        float2 _7375;
        float _24406;
        do
        {
            float3 _7339 = float4(_2767._m2.w, _2767._m3.w, 0.0, 0.0).xyy;
            float3 _7342 = floor(_7339 * float3(1.52587890625e-05));
            float3 _7347 = _7339 - (_7342 * 65536.0);
            float3 _7350 = floor(_7347 * float3(0.00390625));
            float3 _7358 = _7347 - (_7350 * 256.0);
            _7368 = (float3(_7358.x, _7350.x, _7342.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _7375 = float2(_7358.y, _7350.y) * float2(0.0039215688593685626983642578125);
            float _7378 = _7342.y - 128.0;
            float _7384 = floor(_7378 * 0.03125) * 0.3333333432674407958984375;
            float3 _7390 = fast::normalize(in.m_2836);
            float _7394 = dot(_7390, in.m_2841.xyz);
            float _7406 = (_7394 / fast::max(length(in.m_2841.xyz - (_7390 * _7394)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _7406) < (-2.0))
            {
                _24406 = 0.0;
                break;
            }
            float3 _7414 = in.m_2870 * (4.0 * exp2(mod(_7378, 32.0) * 0.3333333432674407958984375));
            float3 _7458 = floor(_7414);
            float3 _7461 = _7414 - _7458;
            float3 _7469 = (_7461 * _7461) * (float3(3.0) - (_7461 * 2.0));
            uint3 _7536 = uint3(int3(_7458));
            uint _7549 = (((_7536.x * 1597334677u) ^ (_7536.y * 3812015801u)) ^ (_7536.z * 2798796415u)) * 1597334677u;
            uint3 _7564 = uint3(int3(_7458 + float3(1.0, 0.0, 0.0)));
            uint _7577 = (((_7564.x * 1597334677u) ^ (_7564.y * 3812015801u)) ^ (_7564.z * 2798796415u)) * 1597334677u;
            float _7478 = _7469.x;
            uint3 _7592 = uint3(int3(_7458 + float3(0.0, 1.0, 0.0)));
            uint _7605 = (((_7592.x * 1597334677u) ^ (_7592.y * 3812015801u)) ^ (_7592.z * 2798796415u)) * 1597334677u;
            uint3 _7620 = uint3(int3(_7458 + float3(1.0, 1.0, 0.0)));
            uint _7633 = (((_7620.x * 1597334677u) ^ (_7620.y * 3812015801u)) ^ (_7620.z * 2798796415u)) * 1597334677u;
            float _7494 = _7469.y;
            uint3 _7648 = uint3(int3(_7458 + float3(0.0, 0.0, 1.0)));
            uint _7661 = (((_7648.x * 1597334677u) ^ (_7648.y * 3812015801u)) ^ (_7648.z * 2798796415u)) * 1597334677u;
            uint3 _7676 = uint3(int3(_7458 + float3(1.0, 0.0, 1.0)));
            uint _7689 = (((_7676.x * 1597334677u) ^ (_7676.y * 3812015801u)) ^ (_7676.z * 2798796415u)) * 1597334677u;
            uint3 _7704 = uint3(int3(_7458 + float3(0.0, 1.0, 1.0)));
            uint _7717 = (((_7704.x * 1597334677u) ^ (_7704.y * 3812015801u)) ^ (_7704.z * 2798796415u)) * 1597334677u;
            uint3 _7732 = uint3(int3(_7458 + float3(1.0)));
            uint _7745 = (((_7732.x * 1597334677u) ^ (_7732.y * 3812015801u)) ^ (_7732.z * 2798796415u)) * 1597334677u;
            float3 _7420 = (_7414 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7771 = floor(_7420);
            float3 _7774 = _7420 - _7771;
            float3 _7782 = (_7774 * _7774) * (float3(3.0) - (_7774 * 2.0));
            uint3 _7849 = uint3(int3(_7771));
            uint _7862 = (((_7849.x * 1597334677u) ^ (_7849.y * 3812015801u)) ^ (_7849.z * 2798796415u)) * 1597334677u;
            uint3 _7877 = uint3(int3(_7771 + float3(1.0, 0.0, 0.0)));
            uint _7890 = (((_7877.x * 1597334677u) ^ (_7877.y * 3812015801u)) ^ (_7877.z * 2798796415u)) * 1597334677u;
            float _7791 = _7782.x;
            uint3 _7905 = uint3(int3(_7771 + float3(0.0, 1.0, 0.0)));
            uint _7918 = (((_7905.x * 1597334677u) ^ (_7905.y * 3812015801u)) ^ (_7905.z * 2798796415u)) * 1597334677u;
            uint3 _7933 = uint3(int3(_7771 + float3(1.0, 1.0, 0.0)));
            uint _7946 = (((_7933.x * 1597334677u) ^ (_7933.y * 3812015801u)) ^ (_7933.z * 2798796415u)) * 1597334677u;
            float _7807 = _7782.y;
            uint3 _7961 = uint3(int3(_7771 + float3(0.0, 0.0, 1.0)));
            uint _7974 = (((_7961.x * 1597334677u) ^ (_7961.y * 3812015801u)) ^ (_7961.z * 2798796415u)) * 1597334677u;
            uint3 _7989 = uint3(int3(_7771 + float3(1.0, 0.0, 1.0)));
            uint _8002 = (((_7989.x * 1597334677u) ^ (_7989.y * 3812015801u)) ^ (_7989.z * 2798796415u)) * 1597334677u;
            uint3 _8017 = uint3(int3(_7771 + float3(0.0, 1.0, 1.0)));
            uint _8030 = (((_8017.x * 1597334677u) ^ (_8017.y * 3812015801u)) ^ (_8017.z * 2798796415u)) * 1597334677u;
            uint3 _8045 = uint3(int3(_7771 + float3(1.0)));
            uint _8058 = (((_8045.x * 1597334677u) ^ (_8045.y * 3812015801u)) ^ (_8045.z * 2798796415u)) * 1597334677u;
            float _7425 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _7384);
            float _7429 = ((mix(mix(mix(float((_7549 ^ (_7549 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7577 ^ (_7577 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7478), mix(float((_7605 ^ (_7605 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7633 ^ (_7633 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7478), _7494), mix(mix(float((_7661 ^ (_7661 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7689 ^ (_7689 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7478), mix(float((_7717 ^ (_7717 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7745 ^ (_7745 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7478), _7494), _7469.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7862 ^ (_7862 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7890 ^ (_7890 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7791), mix(float((_7918 ^ (_7918 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7946 ^ (_7946 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7791), _7807), mix(mix(float((_7974 ^ (_7974 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8002 ^ (_8002 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7791), mix(float((_8030 ^ (_8030 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8058 ^ (_8058 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7791), _7807), _7782.z) * 0.3499999940395355224609375)) - 0.5;
            _24406 = smoothstep(-_7425, _7425, (_7406 + (-24.450000762939453125)) + (_7429 * mix(0.800000011920928955078125, 2.2000000476837158203125, _7384)));
            break;
        } while(false);
        _25443 = _7375;
        _25369 = _24406;
        _24780 = mix(_24408, (in.m_5993.xyz * _7368) * mix(float3(1.0), _24405.xyz * 2.0, float3(0.5)), float3(_24406));
    }
    else
    {
        _25443 = float2(0.0);
        _25369 = 0.0;
        _24780 = _24408;
    }
    float3 _6074 = fast::normalize(in.m_2836);
    bool _6078 = _2767._m6.w < (-0.5);
    float3 _24412;
    float3 _24420;
    float4 _25252;
    if (_6078)
    {
        float4 _6089 = _6084.sample(_2418, in.m_5397);
        float3 _6099 = in.m_2841.xyz - (_6074 * dot(_6074, in.m_2841.xyz));
        float3 _24411;
        if (dot(_6099, _6099) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6107 = fast::normalize(_6099);
            _24411 = fast::normalize(((_6107 * ((_6089.x * 2.0) - 1.0)) + ((cross(_6074, _6107) * ((in.m_2841.w < 0.0) ? (-1.0) : 1.0)) * ((_6089.y * 2.0) - 1.0))) + (_6074 * ((_6089.z * 2.0) - 1.0)));
        }
        else
        {
            _24411 = _6074;
        }
        float3 _24438;
        if (_5978)
        {
            _24438 = fast::normalize(transpose(float3x3(in.m_2976, in.m_2978, in.m_2980)) * _24411);
        }
        else
        {
            _24438 = _24423;
        }
        _25252 = _6089;
        _24420 = _24438;
        _24412 = _24411;
    }
    else
    {
        _25252 = float4(0.5, 0.5, 1.0, 1.0);
        _24420 = _24423;
        _24412 = _6074;
    }
    bool _6163 = _2767._m6.y > 0.5;
    float3 _24598;
    if (_6163 && _5978)
    {
        bool _8105 = (_2767._m7.y > 0.5) && (_2767._m7.y < 1.5);
        float3 _8108 = sign(_24420 + float3(9.9999999747524270787835121154785e-07));
        float3 _24544;
        if (_24443.x > 0.0)
        {
            bool3 _8114 = bool3(_8105);
            float3 _8115 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8114);
            float3 _8118 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8114);
            float3 _8123 = float3(_8108.x, 0.0, 0.0);
            float4 _8236 = _3232.sample(_2418, _24462, gradient2d(_24481.xy, _24481.zw));
            float3 _24494;
            if (_2767._m6.z > 0.5)
            {
                float2 _24493;
                if (_2767._m6.z > 1.5)
                {
                    _24493 = _8236.xw;
                }
                else
                {
                    _24493 = _8236.xy;
                }
                float2 _8298 = (_24493 * 2.0) - float2(1.0);
                _24494 = float3(_8298, sqrt(fast::clamp(1.0 - dot(_8298, _8298), 0.0, 1.0)));
            }
            else
            {
                _24494 = (_8236.xyz * 2.0) - float3(1.0);
            }
            float2 _8320 = _24494.xy * _2767._m4.z;
            float3 _23589 = _24494;
            _23589.x = _8320.x;
            _23589.y = _8320.y;
            float3 _8248 = float3(dot(_24420, _8115), dot(_24420, _8118), dot(_24420, _8123)) + float3(0.0, 0.0, 1.0);
            float3 _8250 = _23589 * float3(-1.0, -1.0, 1.0);
            float3 _8261 = ((_8248 * dot(_8248, _8250)) / float3(_8248.z)) - _8250;
            _24544 = (((_8115 * _8261.x) + (_8118 * _8261.y)) + (_8123 * _8261.z)) * _24443.x;
        }
        else
        {
            _24544 = float3(0.0);
        }
        float3 _24593;
        if (_24443.y > 0.0)
        {
            bool3 _8139 = bool3(_2767._m7.y > 1.5);
            float3 _8140 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8139);
            float3 _8144 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8139);
            float3 _8149 = float3(0.0, _8108.y, 0.0);
            float4 _8341 = _3232.sample(_2418, _24506, gradient2d(_24526.xy, _24526.zw));
            float3 _24538;
            if (_2767._m6.z > 0.5)
            {
                float2 _24537;
                if (_2767._m6.z > 1.5)
                {
                    _24537 = _8341.xw;
                }
                else
                {
                    _24537 = _8341.xy;
                }
                float2 _8403 = (_24537 * 2.0) - float2(1.0);
                _24538 = float3(_8403, sqrt(fast::clamp(1.0 - dot(_8403, _8403), 0.0, 1.0)));
            }
            else
            {
                _24538 = (_8341.xyz * 2.0) - float3(1.0);
            }
            float2 _8425 = _24538.xy * _2767._m4.z;
            float3 _23600 = _24538;
            _23600.x = _8425.x;
            _23600.y = _8425.y;
            float3 _8353 = float3(dot(_24420, _8140), dot(_24420, _8144), dot(_24420, _8149)) + float3(0.0, 0.0, 1.0);
            float3 _8355 = _23600 * float3(-1.0, -1.0, 1.0);
            float3 _8366 = ((_8353 * dot(_8353, _8355)) / float3(_8353.z)) - _8355;
            _24593 = _24544 + ((((_8140 * _8366.x) + (_8144 * _8366.y)) + (_8149 * _8366.z)) * _24443.y);
        }
        else
        {
            _24593 = _24544;
        }
        float3 _24594;
        if (_24443.z > 0.0)
        {
            bool3 _8164 = bool3(_8105);
            float3 _8165 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8164);
            float3 _8168 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8164);
            float3 _8173 = float3(0.0, 0.0, _8108.z);
            float4 _8446 = _3232.sample(_2418, _24553, gradient2d(_24575.xy, _24575.zw));
            float3 _24587;
            if (_2767._m6.z > 0.5)
            {
                float2 _24586;
                if (_2767._m6.z > 1.5)
                {
                    _24586 = _8446.xw;
                }
                else
                {
                    _24586 = _8446.xy;
                }
                float2 _8508 = (_24586 * 2.0) - float2(1.0);
                _24587 = float3(_8508, sqrt(fast::clamp(1.0 - dot(_8508, _8508), 0.0, 1.0)));
            }
            else
            {
                _24587 = (_8446.xyz * 2.0) - float3(1.0);
            }
            float2 _8530 = _24587.xy * _2767._m4.z;
            float3 _23611 = _24587;
            _23611.x = _8530.x;
            _23611.y = _8530.y;
            float3 _8458 = float3(dot(_24420, _8165), dot(_24420, _8168), dot(_24420, _8173)) + float3(0.0, 0.0, 1.0);
            float3 _8460 = _23611 * float3(-1.0, -1.0, 1.0);
            float3 _8471 = ((_8458 * dot(_8458, _8460)) / float3(_8458.z)) - _8460;
            _24594 = _24593 + ((((_8165 * _8471.x) + (_8168 * _8471.y)) + (_8173 * _8471.z)) * _24443.z);
        }
        else
        {
            _24594 = _24593;
        }
        float3 _8194 = cross(in.m_2976, in.m_2978);
        _24598 = fast::normalize((float3x3(cross(in.m_2978, in.m_2980), cross(in.m_2980, in.m_2976), _8194) * _24594) * ((dot(_8194, in.m_2980) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24599;
        if (_6163)
        {
            float3 _6184 = in.m_2841.xyz - (_24412 * dot(_24412, in.m_2841.xyz));
            float3 _24600;
            if (dot(_6184, _6184) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6192 = fast::normalize(_6184);
                float4 _6207 = _3232.sample(_2418, _5974);
                float3 _24415;
                if (_2767._m6.z > 0.5)
                {
                    float2 _24414;
                    if (_2767._m6.z > 1.5)
                    {
                        _24414 = _6207.xw;
                    }
                    else
                    {
                        _24414 = _6207.xy;
                    }
                    float2 _6228 = (_24414 * 2.0) - float2(1.0);
                    _24415 = float3(_6228, sqrt(fast::clamp(1.0 - dot(_6228, _6228), 0.0, 1.0)));
                }
                else
                {
                    _24415 = (_6207.xyz * 2.0) - float3(1.0);
                }
                float2 _6250 = _24415.xy * _2767._m4.z;
                _24600 = fast::normalize(((_6192 * _6250.x) + ((cross(_24412, _6192) * ((in.m_2841.w < 0.0) ? (-1.0) : 1.0)) * _6250.y)) + (_24412 * _24415.z));
            }
            else
            {
                _24600 = _24412;
            }
            _24599 = _24600;
        }
        else
        {
            _24599 = _24412;
        }
        _24598 = _24599;
    }
    bool _6273 = _2767._m5.w > 0.5;
    float _24595;
    if (_6273)
    {
        _24595 = fast::clamp(_2767._m1.z, 0.0, 1.0);
    }
    else
    {
        _24595 = 0.0;
    }
    bool _6289;
    if (_6273)
    {
        _6289 = !gl_FrontFacing;
    }
    else
    {
        _6289 = _6273;
    }
    float3 _24710;
    if (_6289 && (_24595 <= 0.0))
    {
        _24710 = -_24598;
    }
    else
    {
        _24710 = _24598;
    }
    float3 _6301 = fast::normalize(_396._m4.xyz);
    float3 _6307 = _396._m6.xyz - in.m_3456;
    float3 _6308 = fast::normalize(_6307);
    float3 _6313 = fast::normalize(_6301 + _6308);
    float3 _6319 = _6074 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6324 = in.m_6321.x > 0.5;
    float3 _25509;
    float _25552;
    if ((_396._m5.w > 0.5) && _6324)
    {
        float _8572;
        float _24678;
        float3 _24679;
        do
        {
            int _8564 = int(_396._m21.x);
            _8572 = dot(_396._m20.xyz, in.m_3456) + _396._m20.w;
            int _24601;
            _24601 = 0;
            for (;;)
            {
                bool _8578 = _24601 < (_8564 - 1);
                bool _8586;
                if (_8578)
                {
                    _8586 = _8572 > _396._m16[_24601];
                }
                else
                {
                    _8586 = _8578;
                }
                if (_8586)
                {
                    _24601++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8572 > _396._m16[_24601])
            {
                _24679 = float3(1.0);
                _24678 = 1.0;
                break;
            }
            float _8707;
            bool _8708;
            float _8604 = dot(_6319, _6301);
            float _8610 = sqrt(fast::max(1.0 - (_8604 * _8604), 0.0));
            float _24603;
            do
            {
                _8707 = _396._m25.z;
                _8708 = _8707 <= 0.0;
                if (_8708)
                {
                    _24603 = _396._m22.z;
                    break;
                }
                _24603 = fast::max(_396._m25.w * (length(float3(_396._m14[_24601][0].x, _396._m14[_24601][1].x, _396._m14[_24601][2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                break;
            } while(false);
            float _24621;
            do
            {
                float4 _8765 = _396._m14[_24601] * float4(in.m_3456 + (_6319 * (_396._m18[_24601] * (1.0 + (_24603 * _8610)))), 1.0);
                float _8768 = _8765.x;
                bool _8769 = _8768 < 0.0;
                bool _8776;
                if (!_8769)
                {
                    _8776 = _8768 > 1.0;
                }
                else
                {
                    _8776 = _8769;
                }
                bool _8783;
                if (!_8776)
                {
                    _8783 = _8765.y < 0.0;
                }
                else
                {
                    _8783 = _8776;
                }
                bool _8790;
                if (!_8783)
                {
                    _8790 = _8765.y > 1.0;
                }
                else
                {
                    _8790 = _8783;
                }
                if (_8790)
                {
                    _24621 = 1.0;
                    break;
                }
                float2 _8803 = float2(float(_24601 & 1), float(_24601 >> 1)) * _396._m23.xy;
                float _8810 = fast::min(_8765.z, 1.0) - _396._m19[_24601];
                float2 _8833 = _8803 + (_8765.xy * _396._m23.xy);
                float2 _8846 = _396._m22.xy * 0.5;
                float4 _8859 = float4(_8803 + _8846, (_8803 + _396._m23.xy) - _8846);
                float _24619;
                do
                {
                    int _8876 = int(_8707);
                    if (_8876 > 0)
                    {
                        float2 _8910 = _396._m22.xy * _24603;
                        float _8912 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8920 = 1.0 / float(_8876);
                        float _24617;
                        float _24618;
                        float2 _24620;
                        _24620 = float2(cos(_8912), sin(_8912));
                        _24618 = 0.0;
                        _24617 = 0.0;
                        for (int _24616 = 0; _24616 < _8876; )
                        {
                            float _8931 = (float(_24616) + 0.5) * _8920;
                            float _8938 = 1.0 - (0.5 * _8931);
                            float2 _8948 = fast::clamp(_8833 + ((_24620 * sqrt(_8931)) * _8910), _8859.xy, _8859.zw);
                            _24620 = float2((_24620.x * (-0.7373688220977783203125)) - (_24620.y * 0.675490319728851318359375), (_24620.x * 0.675490319728851318359375) + (_24620.y * (-0.7373688220977783203125)));
                            _24618 += _8938;
                            _24617 += (_8938 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_8948, _8810).xy, _8810));
                            _24616++;
                            continue;
                        }
                        _24619 = _24617 / _24618;
                        break;
                    }
                    float _24615;
                    do
                    {
                        int _9024 = int(_396._m22.z);
                        if (_9024 <= 0)
                        {
                            _24615 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_8833, _8859.xy, _8859.zw), _8810).xy, _8810);
                            break;
                        }
                        float2 _9047 = (_8833 / _396._m22.xy) + float2(0.5);
                        float2 _9048 = floor(_9047);
                        float2 _9053 = _9047 - _9048;
                        float2 _9056 = _9048 - float2(0.5);
                        bool _9060 = _9024 == 1;
                        spvUnsafeArray<float2, 3> _9008;
                        spvUnsafeArray<float2, 3> _9009;
                        if (_9060)
                        {
                            float2 _9063 = _9053 * 2.0;
                            _9008[0] = float2(3.0) - _9063;
                            _9008[1] = float2(1.0) + _9063;
                            _9009[0] = ((float2(2.0) - _9053) / _9008[0]) - float2(1.0);
                            _9009[1] = (_9053 / _9008[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9090 = _9053 * 3.0;
                            _9008[0] = float2(4.0) - _9090;
                            _9008[1] = float2(7.0);
                            _9008[2] = float2(1.0) + _9090;
                            _9009[0] = ((float2(3.0) - (_9053 * 2.0)) / _9008[0]) - float2(2.0);
                            _9009[1] = (float2(3.0) + _9053) / _9008[1];
                            _9009[2] = (_9053 / _9008[2]) + float2(2.0);
                        }
                        int _27296 = _9060 ? 2 : 3;
                        int _24605;
                        float _24608;
                        _24608 = 0.0;
                        _24605 = 0;
                        float _24614;
                        for (; _24605 < _27296; _24608 = _24614, _24605++)
                        {
                            _24614 = _24608;
                            for (int _24611 = 0; _24611 < _27296; )
                            {
                                float2 _9152 = fast::clamp(_396._m22.xy * (_9056 + float2(_9009[_24611].x, _9009[_24605].y)), _8859.xy, _8859.zw);
                                _24614 += ((_9008[_24611].x * _9008[_24605].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9152, _8810).xy, _8810));
                                _24611++;
                                continue;
                            }
                        }
                        _24615 = _24608 * (_9060 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24619 = _24615;
                    break;
                } while(false);
                _24621 = _24619;
                break;
            } while(false);
            float3 _24673;
            float _24676;
            if (_8572 > _396._m17[_24601])
            {
                float _8646 = (_8572 - _396._m17[_24601]) / (_396._m16[_24601] - _396._m17[_24601]);
                int _8648 = _24601 + 1;
                float3 _24674;
                float _24677;
                if (_8648 < _8564)
                {
                    float _24632;
                    do
                    {
                        if (_8708)
                        {
                            _24632 = _396._m22.z;
                            break;
                        }
                        _24632 = fast::max(_396._m25.w * (length(float3(_396._m14[_8648][0].x, _396._m14[_8648][1].x, _396._m14[_8648][2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24651;
                    do
                    {
                        float4 _9251 = _396._m14[_8648] * float4(in.m_3456 + (_6319 * (_396._m18[_8648] * (1.0 + (_24632 * _8610)))), 1.0);
                        float _9254 = _9251.x;
                        bool _9255 = _9254 < 0.0;
                        bool _9262;
                        if (!_9255)
                        {
                            _9262 = _9254 > 1.0;
                        }
                        else
                        {
                            _9262 = _9255;
                        }
                        bool _9269;
                        if (!_9262)
                        {
                            _9269 = _9251.y < 0.0;
                        }
                        else
                        {
                            _9269 = _9262;
                        }
                        bool _9276;
                        if (!_9269)
                        {
                            _9276 = _9251.y > 1.0;
                        }
                        else
                        {
                            _9276 = _9269;
                        }
                        if (_9276)
                        {
                            _24651 = 1.0;
                            break;
                        }
                        float2 _9289 = float2(float(_8648 & 1), float(_8648 >> 1)) * _396._m23.xy;
                        float _9296 = fast::min(_9251.z, 1.0) - _396._m19[_8648];
                        float2 _9319 = _9289 + (_9251.xy * _396._m23.xy);
                        float2 _9332 = _396._m22.xy * 0.5;
                        float4 _9345 = float4(_9289 + _9332, (_9289 + _396._m23.xy) - _9332);
                        float _24649;
                        do
                        {
                            int _9362 = int(_8707);
                            if (_9362 > 0)
                            {
                                float2 _9396 = _396._m22.xy * _24632;
                                float _9398 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9406 = 1.0 / float(_9362);
                                float _24647;
                                float _24648;
                                float2 _24650;
                                _24650 = float2(cos(_9398), sin(_9398));
                                _24648 = 0.0;
                                _24647 = 0.0;
                                for (int _24646 = 0; _24646 < _9362; )
                                {
                                    float _9417 = (float(_24646) + 0.5) * _9406;
                                    float _9424 = 1.0 - (0.5 * _9417);
                                    float2 _9434 = fast::clamp(_9319 + ((_24650 * sqrt(_9417)) * _9396), _9345.xy, _9345.zw);
                                    _24650 = float2((_24650.x * (-0.7373688220977783203125)) - (_24650.y * 0.675490319728851318359375), (_24650.x * 0.675490319728851318359375) + (_24650.y * (-0.7373688220977783203125)));
                                    _24648 += _9424;
                                    _24647 += (_9424 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9434, _9296).xy, _9296));
                                    _24646++;
                                    continue;
                                }
                                _24649 = _24647 / _24648;
                                break;
                            }
                            float _24645;
                            do
                            {
                                int _9510 = int(_396._m22.z);
                                if (_9510 <= 0)
                                {
                                    _24645 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_9319, _9345.xy, _9345.zw), _9296).xy, _9296);
                                    break;
                                }
                                float2 _9533 = (_9319 / _396._m22.xy) + float2(0.5);
                                float2 _9534 = floor(_9533);
                                float2 _9539 = _9533 - _9534;
                                float2 _9542 = _9534 - float2(0.5);
                                bool _9546 = _9510 == 1;
                                spvUnsafeArray<float2, 3> _9494;
                                spvUnsafeArray<float2, 3> _9495;
                                if (_9546)
                                {
                                    float2 _9549 = _9539 * 2.0;
                                    _9494[0] = float2(3.0) - _9549;
                                    _9494[1] = float2(1.0) + _9549;
                                    _9495[0] = ((float2(2.0) - _9539) / _9494[0]) - float2(1.0);
                                    _9495[1] = (_9539 / _9494[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9576 = _9539 * 3.0;
                                    _9494[0] = float2(4.0) - _9576;
                                    _9494[1] = float2(7.0);
                                    _9494[2] = float2(1.0) + _9576;
                                    _9495[0] = ((float2(3.0) - (_9539 * 2.0)) / _9494[0]) - float2(2.0);
                                    _9495[1] = (float2(3.0) + _9539) / _9494[1];
                                    _9495[2] = (_9539 / _9494[2]) + float2(2.0);
                                }
                                int _27298 = _9546 ? 2 : 3;
                                int _24635;
                                float _24638;
                                _24638 = 0.0;
                                _24635 = 0;
                                float _24644;
                                for (; _24635 < _27298; _24638 = _24644, _24635++)
                                {
                                    _24644 = _24638;
                                    for (int _24641 = 0; _24641 < _27298; )
                                    {
                                        float2 _9638 = fast::clamp(_396._m22.xy * (_9542 + float2(_9495[_24641].x, _9495[_24635].y)), _9345.xy, _9345.zw);
                                        _24644 += ((_9494[_24641].x * _9494[_24635].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9638, _9296).xy, _9296));
                                        _24641++;
                                        continue;
                                    }
                                }
                                _24645 = _24638 * (_9546 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24649 = _24645;
                            break;
                        } while(false);
                        _24651 = _24649;
                        break;
                    } while(false);
                    _24677 = mix(_24621, _24651, _8646);
                    _24674 = mix(_1070[_24601], _1070[_8648], float3(_8646));
                }
                else
                {
                    _24677 = mix(_24621, 1.0, _8646);
                    _24674 = _1070[_24601];
                }
                _24676 = _24677;
                _24673 = _24674;
            }
            else
            {
                _24676 = _24621;
                _24673 = _1070[_24601];
            }
            _24679 = select(float3(1.0), _24673, bool3(_396._m22.w > 0.5));
            _24678 = _24676;
            break;
        } while(false);
        float _25553;
        if (_24678 > 0.0)
        {
            float _24759;
            do
            {
                float _9699 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24710, _6301));
                if ((_396._m21.y < 0.5) || (_9699 <= 0.0))
                {
                    _24759 = 1.0;
                    break;
                }
                int _9710 = int(_396._m24.w);
                int2 _9713 = int2(gl_FragCoord.xy);
                float2 _9720 = float2(_9713) / float2(float(1 << _9710));
                int2 _9724 = _9713 >> int2(_9710);
                int _9727 = int(_396._m21.y);
                float _9738 = (0.004999999888241291046142578125 * _8572) + 0.001000000047497451305389404296875;
                float _9740 = 0.100000001490116119384765625 * _8572;
                float _24737;
                float _24738;
                float _24739;
                _24739 = 0.0;
                _24738 = 255.0;
                _24737 = 0.0;
                float _24745;
                float _24750;
                float _24754;
                float _27007;
                int _24736 = -1;
                float _24746 = _9740;
                for (; _24736 <= 1; _24739 = _24750, _24738 = _27007, _24737 = _24754, _24736++, _24746 = _24745)
                {
                    _24754 = _24737;
                    _24750 = _24739;
                    _24745 = _24746;
                    _27007 = _24738;
                    float _27008;
                    float _27016;
                    float _27018;
                    float _27019;
                    for (int _24741 = -1; _24741 <= 1; _24754 = _27019, _24750 = _27018, _24745 = _27016, _24741++, _27007 = _27008)
                    {
                        int2 _9755 = _9724 + int2(_24741, _24736);
                        int _9757 = _9755.x;
                        bool _9758 = _9757 < 0;
                        bool _9765;
                        if (!_9758)
                        {
                            _9765 = _9755.y < 0;
                        }
                        else
                        {
                            _9765 = _9758;
                        }
                        bool _9773;
                        if (!_9765)
                        {
                            _9773 = _9757 >= _9727;
                        }
                        else
                        {
                            _9773 = _9765;
                        }
                        if (_9773)
                        {
                            _27019 = _24754;
                            _27018 = _24750;
                            _27016 = _24745;
                            _27008 = _27007;
                            continue;
                        }
                        float2 _9782 = fast::max(float2(1.5) - abs(_9720 - float2(_9755)), float2(0.0));
                        float _9787 = _9782.x * _9782.y;
                        int _9794 = (_9755.y * _9727) + _9757;
                        float _9802 = abs(as_type<float>(_1591._m0[_9794] & 4294967040u) - _8572);
                        bool _9805 = _9802 < _24745;
                        float _27011;
                        if (_9805)
                        {
                            _27011 = float(_1591._m0[_9794] & 255u);
                        }
                        else
                        {
                            _27011 = _27007;
                        }
                        float _27301 = _9805 ? _9802 : _24745;
                        if ((_9787 <= 0.0) || (_9802 > _9738))
                        {
                            _27019 = _24754;
                            _27018 = _24750;
                            _27016 = _27301;
                            _27008 = _27011;
                            continue;
                        }
                        _27019 = _24754 + _9787;
                        _27018 = _24750 + (_9787 * float(_1591._m0[_9794] & 255u));
                        _27016 = _27301;
                        _27008 = _27011;
                    }
                }
                float _24740;
                if (_24737 > 0.0)
                {
                    _24740 = _24739 / (255.0 * _24737);
                }
                else
                {
                    _24740 = _24738 * 0.0039215688593685626983642578125;
                }
                _24759 = mix(1.0, _24740, _9699);
                break;
            } while(false);
            _25553 = _24678 * _24759;
        }
        else
        {
            _25553 = _24678;
        }
        _25552 = _25553;
        _25509 = _24780 * _24679;
    }
    else
    {
        _25552 = 1.0;
        _25509 = _24780;
    }
    float3 _6363 = _396._m5.xyz * _396._m4.w;
    float _25199;
    if (_2767._m6.w > 0.5)
    {
        _25199 = 1.0;
    }
    else
    {
        float4 _25198;
        if (_5978)
        {
            float4 _25092;
            if (_24443.x > 0.0)
            {
                _25092 = _6084.sample(_2418, _24462, gradient2d(_24481.xy, _24481.zw)) * _24443.x;
            }
            else
            {
                _25092 = float4(0.0);
            }
            float4 _25196;
            if (_24443.y > 0.0)
            {
                _25196 = _25092 + (_6084.sample(_2418, _24506, gradient2d(_24526.xy, _24526.zw)) * _24443.y);
            }
            else
            {
                _25196 = _25092;
            }
            float4 _25197;
            if (_24443.z > 0.0)
            {
                _25197 = _25196 + (_6084.sample(_2418, _24553, gradient2d(_24575.xy, _24575.zw)) * _24443.z);
            }
            else
            {
                _25197 = _25196;
            }
            _25198 = _25197;
        }
        else
        {
            _25198 = _6084.sample(_2418, _5974);
        }
        _25199 = 1.0 + (_2767._m4.w * (_25198.x - 1.0));
    }
    float _25306;
    if (_6078)
    {
        float4 _25238;
        if (_5978)
        {
            float4 _25224;
            if (_24443.x > 0.0)
            {
                _25224 = _6400.sample(_2418, _24462, gradient2d(_24481.xy, _24481.zw)) * _24443.x;
            }
            else
            {
                _25224 = float4(0.0);
            }
            float4 _25236;
            if (_24443.y > 0.0)
            {
                _25236 = _25224 + (_6400.sample(_2418, _24506, gradient2d(_24526.xy, _24526.zw)) * _24443.y);
            }
            else
            {
                _25236 = _25224;
            }
            float4 _25237;
            if (_24443.z > 0.0)
            {
                _25237 = _25236 + (_6400.sample(_2418, _24553, gradient2d(_24575.xy, _24575.zw)) * _24443.z);
            }
            else
            {
                _25237 = _25236;
            }
            _25238 = _25237;
        }
        else
        {
            _25238 = _6400.sample(_2418, _5974);
        }
        _25306 = (1.0 + (_2767._m4.w * (_25238.x - 1.0))) * _25252.w;
    }
    else
    {
        _25306 = _25199;
    }
    float _6419 = abs(in.m_2841.w);
    float _25567;
    if (_6419 > 0.0)
    {
        _25567 = _25306 * fast::min(_6419, 1.0);
    }
    else
    {
        _25567 = _25306;
    }
    float3 _26415;
    float3 _26577;
    if (!_6273)
    {
        float _6436 = dot(_24710, _6301);
        float3 _26268;
        if (_396._m29.x > 0.5)
        {
            float _10034 = (_396._m29.z * _24710.x) - (_396._m29.w * _24710.z);
            float _10047 = (_396._m29.w * _24710.x) + (_396._m29.z * _24710.z);
            float _10065 = 1.09254801273345947265625 * _10034;
            spvUnsafeArray<float, 9> _23466 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24710.y, 0.48860299587249755859375 * _10047, 0.48860299587249755859375 * _10034, _10065 * _24710.y, (1.09254801273345947265625 * _24710.y) * _10047, 0.3153919875621795654296875 * (((3.0 * _10047) * _10047) - 1.0), _10065 * _10047, 0.546274006366729736328125 * ((_10034 * _10034) - (_24710.y * _24710.y)) });
            spvUnsafeArray<float, 9> _9979 = _23466;
            float3 _26267;
            _26267 = float3(0.0);
            for (int _26266 = 0; _26266 < 9; )
            {
                _26267 += (_2416.read(uint2((int2(496, 256) + int2(_26266, 0))), 0).xyz * _9979[_26266]);
                _26266++;
                continue;
            }
            _26268 = fast::max(_26267, float3(0.0)) * _396._m29.y;
        }
        else
        {
            _26268 = mix(_396._m9.xyz, _396._m8.xyz, float3((_24710.y * 0.5) + 0.5)) * _396._m8.w;
        }
        float3 _6486 = (_25509 * ((_26268 * _25567) + ((_6363 * fast::max(_6436, 0.0)) * _25552))) + ((_6363 * ((powr(fast::max(dot(_24710, _6313), 0.0), _2767._m1.w) * _2767._m1.z) * step(0.0, _6436))) * _25552);
        bool _26317;
        float _26340;
        float3 _26349;
        float _26368;
        do
        {
            if (_396._m35.x < 0.5)
            {
                _26368 = 1.0;
                _26349 = float3(0.0);
                _26340 = 1.0;
                _26317 = false;
                break;
            }
            int _10173 = int(_396._m35.x);
            int _10176 = int(_396._m35.y);
            int _10179 = _10173 * _10176;
            int _10436 = int(_396._m35.w + 0.5);
            float _10189 = float(1 << int(_396._m35.z));
            float2 _10191 = float2(int2(gl_FragCoord.xy)) / float2(_10189);
            int2 _10194 = int2(floor(_10191));
            float2 _10198 = _10191 - float2(_10194);
            float _10204 = length(_6307);
            float _10209 = fwidth(_10204);
            float _10217 = ((0.00999999977648258209228515625 * _10204) + 0.00999999977648258209228515625) + ((1.5 * _10209) * _10189);
            float _26276;
            float _26277;
            float3 _26280;
            float _26283;
            _26283 = 0.0;
            _26280 = float3(0.0);
            _26277 = 0.0;
            _26276 = 0.0;
            float _27132;
            float _27137;
            float3 _27146;
            float _27149;
            for (int _26275 = 0; _26275 < 4; _26283 = _27149, _26280 = _27146, _26277 = _27137, _26276 = _27132, _26275++)
            {
                int2 _10227 = int2(_26275 & 1, _26275 >> 1);
                int2 _10236 = min((_10194 + _10227), int2(_10173 - 1, _10176 - 1));
                int _10243 = (_10236.y * _10173) + _10236.x;
                if (abs(as_type<float>(_1853._m0[_10243] & 4294967040u) - _10204) > _10217)
                {
                    _27149 = _26283;
                    _27146 = _26280;
                    _27137 = _26277;
                    _27132 = _26276;
                    continue;
                }
                float2 _10262 = mix(float2(1.0) - _10198, _10198, float2(_10227));
                float _10268 = fast::max(_10262.x * _10262.y, 0.00999999977648258209228515625);
                float3 _27148;
                float _27151;
                if ((_10436 & 2) != 0)
                {
                    int _10303 = (2 * _10179) + _10243;
                    _27151 = _26283 + (_10268 * as_type<float>(_1853._m0[(3 * _10179) + _10243]));
                    _27148 = _26280 + ((float3(float(_1853._m0[_10303] & 511u), float((_1853._m0[_10303] >> uint(9)) & 511u), float((_1853._m0[_10303] >> uint(18)) & 511u)) * exp2(float(int(_1853._m0[_10303] >> uint(27)) - 24))) * _10268);
                }
                else
                {
                    _27151 = _26283;
                    _27148 = _26280;
                }
                _27149 = _27151;
                _27146 = _27148;
                _27137 = _26277 + (_10268 * float(_1853._m0[_10243] & 255u));
                _27132 = _26276 + _10268;
            }
            if (_26276 < 9.9999997473787516355514526367188e-05)
            {
                _26368 = 1.0;
                _26349 = float3(0.0);
                _26340 = 1.0;
                _26317 = false;
                break;
            }
            _26368 = _26277 / (255.0 * _26276);
            _26349 = _26280 / float3(_26276);
            _26340 = _26283 / _26276;
            _26317 = true;
            break;
        } while(false);
        float3 _26417;
        if (_26317)
        {
            float3 _26389;
            do
            {
                int _10601 = int(_396._m35.w + 0.5);
                float3 _26388;
                if ((_10601 & 1) != 0)
                {
                    _26388 = fast::max(float3(_26368), ((((((_25509 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _26368) + ((_25509 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _26368) + ((_25509 * 2.755199909210205078125) + float3(0.69029998779296875))) * _26368);
                }
                else
                {
                    _26388 = float3(1.0);
                }
                float3 _10575 = _26268 * _26388;
                if ((_10601 & 2) == 0)
                {
                    _26389 = _10575;
                    break;
                }
                _26389 = mix(_10575, _26349 + (_10575 * _26340), float3(_396._m36.y));
                break;
            } while(false);
            _26417 = _6486 + ((_25509 * (_26389 - _26268)) * _25567);
        }
        else
        {
            _26417 = _6486;
        }
        float3 _26416;
        if (_396._m13.w > 0.5)
        {
            float2 _10660 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
            uint _10688 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _10660.y) * _396._m13.x) + _10660.x);
            uint _10690 = _10688 >> uint(2);
            uint _10692 = _10688 & 3u;
            uint _10696 = _3584._m0[_10690][_10692] & 65535u;
            uint _10698 = _3584._m0[_10690][_10692] >> uint(16);
            float3 _26418;
            _26418 = _26417;
            float3 _6591;
            spvUnsafeArray<float2, 3> _11262;
            spvUnsafeArray<float2, 3> _11263;
            spvUnsafeArray<float2, 3> _11625;
            spvUnsafeArray<float2, 3> _11626;
            for (uint _26414 = _10696; _26414 < (_10696 + _10698); _26418 = _6591, _26414++)
            {
                uint _10704 = _26414 / 3u;
                uint _10717 = (_3605._m0[_10704 >> uint(2)][_10704 & 3u] >> ((_26414 - (_10704 * 3u)) * 10u)) & 1023u;
                float3 _10734 = _3449._m0[_10717].xyz - in.m_3456;
                float _10737 = dot(_10734, _10734);
                float _10741 = _10737 * _3449._m0[_10717].w;
                float _10746 = fast::clamp(1.0 - (_10741 * _10741), 0.0, 1.0);
                float3 _10751 = _10734 * rsqrt(fast::max(_10737, 9.9999999392252902907785028219223e-09));
                float _10769 = fast::clamp((dot(-_10751, _3491._m0[_10717].xyz) * _3483._m0[_10717].w) + _3491._m0[_10717].w, 0.0, 1.0);
                float3 _10782 = _3483._m0[_10717].xyz * ((((_10746 * _10746) * _10769) * _10769) / fast::max(_10737, 9.9999997473787516355514526367188e-05));
                float3 _26962;
                if (_6324)
                {
                    float _26883;
                    do
                    {
                        uint _10820 = uint(_396._m21.z);
                        if (_10717 < _10820)
                        {
                            float _10842 = _396._m26[_10717].z * fast::max((_396._m15[_10717] * float4(in.m_3456, 1.0)).w, 0.0);
                            float4 _10866 = _396._m15[_10717] * float4((in.m_3456 + (_6319 * (_10842 * _396._m25.x))) + (_10751 * (_10842 * _396._m25.y)), 1.0);
                            float _10868 = _10866.w;
                            if (_10868 <= 0.0)
                            {
                                _26883 = 1.0;
                                break;
                            }
                            float3 _10877 = _10866.xyz / float3(_10868);
                            float _10879 = _10877.x;
                            bool _10880 = _10879 < 0.0;
                            bool _10887;
                            if (!_10880)
                            {
                                _10887 = _10879 > 1.0;
                            }
                            else
                            {
                                _10887 = _10880;
                            }
                            bool _10894;
                            if (!_10887)
                            {
                                _10894 = _10877.y < 0.0;
                            }
                            else
                            {
                                _10894 = _10887;
                            }
                            bool _10901;
                            if (!_10894)
                            {
                                _10901 = _10877.y > 1.0;
                            }
                            else
                            {
                                _10901 = _10894;
                            }
                            bool _10908;
                            if (!_10901)
                            {
                                _10908 = _10877.z > 1.0;
                            }
                            else
                            {
                                _10908 = _10901;
                            }
                            if (_10908)
                            {
                                _26883 = 1.0;
                                break;
                            }
                            float _10914 = _10877.z;
                            float2 _11087 = _396._m26[_10717].xy + (_10877.xy * _396._m23.zw);
                            float2 _11100 = _396._m22.xy * 0.5;
                            float4 _11113 = float4(_396._m26[_10717].xy + _11100, (_396._m26[_10717].xy + _396._m23.zw) - _11100);
                            float _26881;
                            do
                            {
                                int _11130 = int(_396._m25.z);
                                if (_11130 > 0)
                                {
                                    float2 _11164 = _396._m22.xy * _396._m25.w;
                                    float _11166 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11174 = 1.0 / float(_11130);
                                    float _26879;
                                    float _26880;
                                    float2 _26882;
                                    _26882 = float2(cos(_11166), sin(_11166));
                                    _26880 = 0.0;
                                    _26879 = 0.0;
                                    for (int _26878 = 0; _26878 < _11130; )
                                    {
                                        float _11185 = (float(_26878) + 0.5) * _11174;
                                        float2 _11189 = _26882 * sqrt(_11185);
                                        float _11192 = 1.0 - (0.5 * _11185);
                                        _26882 = float2((_26882.x * (-0.7373688220977783203125)) - (_26882.y * 0.675490319728851318359375), (_26882.x * 0.675490319728851318359375) + (_26882.y * (-0.7373688220977783203125)));
                                        _26880 += _11192;
                                        _26879 += (_11192 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11087 + (_11189 * _11164), _11113.xy, _11113.zw), _10914).xy, _10914));
                                        _26878++;
                                        continue;
                                    }
                                    _26881 = _26879 / _26880;
                                    break;
                                }
                                float _26877;
                                do
                                {
                                    int _11278 = int(_396._m22.z);
                                    if (_11278 <= 0)
                                    {
                                        float2 _11288 = fast::clamp(_11087, _11113.xy, _11113.zw);
                                        _26877 = spvDepthCast(_416).sample_compare(_416Smplr, float3(_11288, _10914).xy, _10914);
                                        break;
                                    }
                                    float2 _11301 = (_11087 / _396._m22.xy) + float2(0.5);
                                    float2 _11302 = floor(_11301);
                                    float2 _11307 = _11301 - _11302;
                                    float2 _11310 = _11302 - float2(0.5);
                                    bool _11314 = _11278 == 1;
                                    if (_11314)
                                    {
                                        float2 _11317 = _11307 * 2.0;
                                        _11262[0] = float2(3.0) - _11317;
                                        _11262[1] = float2(1.0) + _11317;
                                        _11263[0] = ((float2(2.0) - _11307) / _11262[0]) - float2(1.0);
                                        _11263[1] = (_11307 / _11262[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _11344 = _11307 * 3.0;
                                        _11262[0] = float2(4.0) - _11344;
                                        _11262[1] = float2(7.0);
                                        _11262[2] = float2(1.0) + _11344;
                                        _11263[0] = ((float2(3.0) - (_11307 * 2.0)) / _11262[0]) - float2(2.0);
                                        _11263[1] = (float2(3.0) + _11307) / _11262[1];
                                        _11263[2] = (_11307 / _11262[2]) + float2(2.0);
                                    }
                                    int _27303 = _11314 ? 2 : 3;
                                    int _26867;
                                    float _26870;
                                    _26870 = 0.0;
                                    _26867 = 0;
                                    float _26876;
                                    for (; _26867 < _27303; _26870 = _26876, _26867++)
                                    {
                                        _26876 = _26870;
                                        for (int _26873 = 0; _26873 < _27303; )
                                        {
                                            _26876 += ((_11262[_26873].x * _11262[_26867].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_11310 + float2(_11263[_26873].x, _11263[_26867].y)), _11113.xy, _11113.zw), _10914).xy, _10914));
                                            _26873++;
                                            continue;
                                        }
                                    }
                                    _26877 = _26870 * (_11314 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26881 = _26877;
                                break;
                            } while(false);
                            _26883 = _26881;
                            break;
                        }
                        uint _10926 = _10717 - _10820;
                        if (_10926 >= uint(_396._m21.w))
                        {
                            _26883 = 1.0;
                            break;
                        }
                        float _10947 = _396._m27[_10926].w * length(in.m_3456 - _396._m27[_10926].xyz);
                        float3 _10965 = ((in.m_3456 + (_6319 * (_10947 * _396._m25.x))) + (_10751 * (_10947 * _396._m25.y))) - _396._m27[_10926].xyz;
                        float3 _10967 = abs(_10965);
                        float _10969 = _10967.x;
                        float _10971 = _10967.y;
                        bool _10972 = _10969 >= _10971;
                        bool _10980;
                        if (_10972)
                        {
                            _10980 = _10969 >= _10967.z;
                        }
                        else
                        {
                            _10980 = _10972;
                        }
                        float _26847;
                        int _26849;
                        if (_10980)
                        {
                            _26849 = (_10965.x > 0.0) ? 0 : 1;
                            _26847 = _10969;
                        }
                        else
                        {
                            float _10992 = _10967.z;
                            bool _10993 = _10971 >= _10992;
                            int _26850;
                            if (_10993)
                            {
                                _26850 = (_10965.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26850 = (_10965.z > 0.0) ? 4 : 5;
                            }
                            _26849 = _26850;
                            _26847 = _10993 ? _10971 : _10992;
                        }
                        if (_26847 <= 0.0)
                        {
                            _26883 = 1.0;
                            break;
                        }
                        float2 _11030 = float2(dot(_10965, _1387[_26849]), dot(_10965, _1396[_26849])) / float2(_26847 * _396._m24.z);
                        float _11037 = _396._m28[_10926].z + (_396._m28[_10926].w / _26847);
                        if (_11037 > 1.0)
                        {
                            _26883 = 1.0;
                            break;
                        }
                        float2 _11055 = _396._m28[_10926].xy + (float2(float(spvSMod(_26849, 3)), float(_26849 / 3)) * _396._m24.xy);
                        float2 _11450 = _11055 + (float2(0.5 + (0.5 * _11030.x), 0.5 - (0.5 * _11030.y)) * _396._m24.xy);
                        float2 _11463 = _396._m22.xy * 0.5;
                        float4 _11476 = float4(_11055 + _11463, (_11055 + _396._m24.xy) - _11463);
                        float _26865;
                        do
                        {
                            int _11493 = int(_396._m25.z);
                            if (_11493 > 0)
                            {
                                float2 _11527 = _396._m22.xy * _396._m25.w;
                                float _11529 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _11537 = 1.0 / float(_11493);
                                float _26863;
                                float _26864;
                                float2 _26866;
                                _26866 = float2(cos(_11529), sin(_11529));
                                _26864 = 0.0;
                                _26863 = 0.0;
                                for (int _26862 = 0; _26862 < _11493; )
                                {
                                    float _11548 = (float(_26862) + 0.5) * _11537;
                                    float2 _11552 = _26866 * sqrt(_11548);
                                    float _11555 = 1.0 - (0.5 * _11548);
                                    _26866 = float2((_26866.x * (-0.7373688220977783203125)) - (_26866.y * 0.675490319728851318359375), (_26866.x * 0.675490319728851318359375) + (_26866.y * (-0.7373688220977783203125)));
                                    _26864 += _11555;
                                    _26863 += (_11555 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11450 + (_11552 * _11527), _11476.xy, _11476.zw), _11037).xy, _11037));
                                    _26862++;
                                    continue;
                                }
                                _26865 = _26863 / _26864;
                                break;
                            }
                            float _26861;
                            do
                            {
                                int _11641 = int(_396._m22.z);
                                if (_11641 <= 0)
                                {
                                    _26861 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11450, _11476.xy, _11476.zw), _11037).xy, _11037);
                                    break;
                                }
                                float2 _11664 = (_11450 / _396._m22.xy) + float2(0.5);
                                float2 _11665 = floor(_11664);
                                float2 _11670 = _11664 - _11665;
                                float2 _11673 = _11665 - float2(0.5);
                                bool _11677 = _11641 == 1;
                                if (_11677)
                                {
                                    float2 _11680 = _11670 * 2.0;
                                    _11625[0] = float2(3.0) - _11680;
                                    _11625[1] = float2(1.0) + _11680;
                                    _11626[0] = ((float2(2.0) - _11670) / _11625[0]) - float2(1.0);
                                    _11626[1] = (_11670 / _11625[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11707 = _11670 * 3.0;
                                    _11625[0] = float2(4.0) - _11707;
                                    _11625[1] = float2(7.0);
                                    _11625[2] = float2(1.0) + _11707;
                                    _11626[0] = ((float2(3.0) - (_11670 * 2.0)) / _11625[0]) - float2(2.0);
                                    _11626[1] = (float2(3.0) + _11670) / _11625[1];
                                    _11626[2] = (_11670 / _11625[2]) + float2(2.0);
                                }
                                int _27306 = _11677 ? 2 : 3;
                                int _26851;
                                float _26854;
                                _26854 = 0.0;
                                _26851 = 0;
                                float _26860;
                                for (; _26851 < _27306; _26854 = _26860, _26851++)
                                {
                                    _26860 = _26854;
                                    for (int _26857 = 0; _26857 < _27306; )
                                    {
                                        _26860 += ((_11625[_26857].x * _11625[_26851].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_11673 + float2(_11626[_26857].x, _11626[_26851].y)), _11476.xy, _11476.zw), _11037).xy, _11037));
                                        _26857++;
                                        continue;
                                    }
                                }
                                _26861 = _26854 * (_11677 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26865 = _26861;
                            break;
                        } while(false);
                        _26883 = _26865;
                        break;
                    } while(false);
                    _26962 = _10782 * _26883;
                }
                else
                {
                    _26962 = _10782;
                }
                float _6562 = dot(_24710, _10751);
                _6591 = _26418 + (((_25509 * fast::max(_6562, 0.0)) * _26962) + (_26962 * ((powr(fast::max(dot(_24710, fast::normalize(_10751 + _6308)), 0.0), _2767._m1.w) * _2767._m1.z) * step(0.0, _6562))));
            }
            _26416 = _26418;
        }
        else
        {
            _26416 = _26417;
        }
        _26577 = float3(0.0);
        _26415 = _26416;
    }
    else
    {
        float4 _25352;
        if (_5978)
        {
            float4 _25336;
            if (_24443.x > 0.0)
            {
                _25336 = _6400.sample(_2418, _24462, gradient2d(_24481.xy, _24481.zw)) * _24443.x;
            }
            else
            {
                _25336 = float4(0.0);
            }
            float4 _25350;
            if (_24443.y > 0.0)
            {
                _25350 = _25336 + (_6400.sample(_2418, _24506, gradient2d(_24526.xy, _24526.zw)) * _24443.y);
            }
            else
            {
                _25350 = _25336;
            }
            float4 _25351;
            if (_24443.z > 0.0)
            {
                _25351 = _25350 + (_6400.sample(_2418, _24553, gradient2d(_24575.xy, _24575.zw)) * _24443.z);
            }
            else
            {
                _25351 = _25350;
            }
            _25352 = _25351;
        }
        else
        {
            _25352 = _6400.sample(_2418, _5974);
        }
        float _6618 = fast::clamp((_2767._m4.x * _25352.z) * in.m_6614.y, 0.0, 1.0);
        float _6628 = fast::clamp((_2767._m4.y * _25352.y) * in.m_6614.x, 0.04500000178813934326171875, 1.0);
        float _25568;
        float _25569;
        if (_25369 > 0.0)
        {
            _25569 = mix(_6618, _25443.y, _25369);
            _25568 = mix(_6628, fast::max(_25443.x, 0.04500000178813934326171875), _25369);
        }
        else
        {
            _25569 = _6618;
            _25568 = _6628;
        }
        float3 _26419;
        float3 _26595;
        if (_3699._m1.z > 0.5)
        {
            float2 _11971 = (in.m_5397 - float2(0.5)) * 2.0;
            float _11973 = length(_11971);
            bool _11979 = _11973 > 1.0;
            float2 _26168;
            if (_11979)
            {
                _26168 = _11971 / float2(_11973);
            }
            else
            {
                _26168 = _11971;
            }
            float3 _12478;
            float3 _26169;
            do
            {
                float _12438 = asin(fast::min(length(_26168), 1.0));
                float _12441 = asin(fast::clamp(_3699._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _12445 = fast::min(_12438 / _12441, 1.0);
                float _12449 = 1.0 - (_12445 * _12445);
                float _12461 = precise::atan2(_26168.y, _26168.x + 9.999999717180685365747194737196e-10);
                float _12463 = sin(_12438);
                float _12465 = cos(_12461);
                float _12470 = sin(_12461);
                float _12473 = cos(_12438);
                float3 _12474 = float3(_12463 * _12465, _12463 * _12470, _12473);
                float _12477 = 1.0 + ((0.07999999821186065673828125 * _12449) * _12449);
                _12478 = _12474 * _12477;
                if (_12438 >= _12441)
                {
                    _26169 = _12474;
                    break;
                }
                _26169 = fast::normalize(_12474 + ((float3(_12473 * _12465, _12473 * _12470, -_12463) * (((0.319999992847442626953125 * _12445) * _12449) / _12441)) / float3(_12477)));
                break;
            } while(false);
            float3 _26170;
            if (_11979)
            {
                _26170 = float3(_26169.xy, -_26169.z);
            }
            else
            {
                _26170 = _26169;
            }
            float3 _26173;
            float3 _26174;
            float3 _26175;
            if (dot(in.m_2841.xyz, in.m_2841.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _12015 = fast::normalize(cross(_6319, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _26175 = _6319;
                _26174 = _12015;
                _26173 = cross(_12015, _6319);
            }
            else
            {
                float3 _12021 = fast::normalize(in.m_2841.xyz);
                float3 _12027 = _6319 - (_12021 * _26170.x);
                float _12029 = length(_12027);
                float2 _12037 = _26170.yz / float2(fast::max(length(_26170.yz), 9.9999999747524270787835121154785e-07));
                float3 _26171;
                if (_12029 > 9.9999999747524270787835121154785e-07)
                {
                    _26171 = _12027 / float3(_12029);
                }
                else
                {
                    _26171 = _6319;
                }
                float3 _12051 = cross(_12021, _26171);
                float _12053 = _12037.x;
                float _12057 = _12037.y;
                _26175 = (_26171 * _12057) + (_12051 * _12053);
                _26174 = (_26171 * _12053) - (_12051 * _12057);
                _26173 = _12021;
            }
            float _12083 = 1.08000004291534423828125 - _3699._m6.z;
            bool _12085 = _11973 < 1.0;
            bool _12092;
            if (_12085)
            {
                _12092 = _12478.z > _12083;
            }
            else
            {
                _12092 = _12085;
            }
            float3 _26180;
            float _26184;
            float _26186;
            if (_12092)
            {
                float3 _12097 = refract(-float3(dot(_6308, _26173), dot(_6308, _26174), dot(_6308, _26175)), _26170, 0.7485029697418212890625);
                float _12100 = _12097.z;
                float2 _26179;
                if (_12100 < (-0.001000000047497451305389404296875))
                {
                    _26179 = _12478.xy + (_12097.xy * ((_12083 - _12478.z) / _12100));
                }
                else
                {
                    _26179 = _11971;
                }
                float _12122 = length(_26179);
                float _12123 = smoothstep(_3699._m4.w - 0.0350000001490116119384765625, _3699._m4.w + 0.014999999664723873138427734375, _12122);
                float _12535 = _12122 / _3699._m4.w;
                float _12541 = precise::atan2(_26179.y, _26179.x + 9.999999717180685365747194737196e-10);
                float2 _12546 = float2(cos(_12541), sin(_12541));
                float3 _12553 = float3(_12546 * 26.0, _12535 * 2.2000000476837158203125);
                float3 _12638 = floor(_12553);
                float3 _12641 = _12553 - _12638;
                float3 _12649 = (_12641 * _12641) * (float3(3.0) - (_12641 * 2.0));
                uint3 _12716 = uint3(int3(_12638));
                uint _12729 = (((_12716.x * 1597334677u) ^ (_12716.y * 3812015801u)) ^ (_12716.z * 2798796415u)) * 1597334677u;
                uint3 _12744 = uint3(int3(_12638 + float3(1.0, 0.0, 0.0)));
                uint _12757 = (((_12744.x * 1597334677u) ^ (_12744.y * 3812015801u)) ^ (_12744.z * 2798796415u)) * 1597334677u;
                float _12658 = _12649.x;
                uint3 _12772 = uint3(int3(_12638 + float3(0.0, 1.0, 0.0)));
                uint _12785 = (((_12772.x * 1597334677u) ^ (_12772.y * 3812015801u)) ^ (_12772.z * 2798796415u)) * 1597334677u;
                uint3 _12800 = uint3(int3(_12638 + float3(1.0, 1.0, 0.0)));
                uint _12813 = (((_12800.x * 1597334677u) ^ (_12800.y * 3812015801u)) ^ (_12800.z * 2798796415u)) * 1597334677u;
                float _12674 = _12649.y;
                uint3 _12828 = uint3(int3(_12638 + float3(0.0, 0.0, 1.0)));
                uint _12841 = (((_12828.x * 1597334677u) ^ (_12828.y * 3812015801u)) ^ (_12828.z * 2798796415u)) * 1597334677u;
                uint3 _12856 = uint3(int3(_12638 + float3(1.0, 0.0, 1.0)));
                uint _12869 = (((_12856.x * 1597334677u) ^ (_12856.y * 3812015801u)) ^ (_12856.z * 2798796415u)) * 1597334677u;
                uint3 _12884 = uint3(int3(_12638 + float3(0.0, 1.0, 1.0)));
                uint _12897 = (((_12884.x * 1597334677u) ^ (_12884.y * 3812015801u)) ^ (_12884.z * 2798796415u)) * 1597334677u;
                uint3 _12912 = uint3(int3(_12638 + float3(1.0)));
                uint _12925 = (((_12912.x * 1597334677u) ^ (_12912.y * 3812015801u)) ^ (_12912.z * 2798796415u)) * 1597334677u;
                float3 _12563 = float3(_12546 * 61.0, (_12535 * 4.0) + 7.0);
                float3 _12951 = floor(_12563);
                float3 _12954 = _12563 - _12951;
                float3 _12962 = (_12954 * _12954) * (float3(3.0) - (_12954 * 2.0));
                uint3 _13029 = uint3(int3(_12951));
                uint _13042 = (((_13029.x * 1597334677u) ^ (_13029.y * 3812015801u)) ^ (_13029.z * 2798796415u)) * 1597334677u;
                uint3 _13057 = uint3(int3(_12951 + float3(1.0, 0.0, 0.0)));
                uint _13070 = (((_13057.x * 1597334677u) ^ (_13057.y * 3812015801u)) ^ (_13057.z * 2798796415u)) * 1597334677u;
                float _12971 = _12962.x;
                uint3 _13085 = uint3(int3(_12951 + float3(0.0, 1.0, 0.0)));
                uint _13098 = (((_13085.x * 1597334677u) ^ (_13085.y * 3812015801u)) ^ (_13085.z * 2798796415u)) * 1597334677u;
                uint3 _13113 = uint3(int3(_12951 + float3(1.0, 1.0, 0.0)));
                uint _13126 = (((_13113.x * 1597334677u) ^ (_13113.y * 3812015801u)) ^ (_13113.z * 2798796415u)) * 1597334677u;
                float _12987 = _12962.y;
                uint3 _13141 = uint3(int3(_12951 + float3(0.0, 0.0, 1.0)));
                uint _13154 = (((_13141.x * 1597334677u) ^ (_13141.y * 3812015801u)) ^ (_13141.z * 2798796415u)) * 1597334677u;
                uint3 _13169 = uint3(int3(_12951 + float3(1.0, 0.0, 1.0)));
                uint _13182 = (((_13169.x * 1597334677u) ^ (_13169.y * 3812015801u)) ^ (_13169.z * 2798796415u)) * 1597334677u;
                uint3 _13197 = uint3(int3(_12951 + float3(0.0, 1.0, 1.0)));
                uint _13210 = (((_13197.x * 1597334677u) ^ (_13197.y * 3812015801u)) ^ (_13197.z * 2798796415u)) * 1597334677u;
                uint3 _13225 = uint3(int3(_12951 + float3(1.0)));
                uint _13238 = (((_13225.x * 1597334677u) ^ (_13225.y * 3812015801u)) ^ (_13225.z * 2798796415u)) * 1597334677u;
                float3 _12574 = float3(_12546 * 9.0, (_12535 * 7.0) + 3.0);
                float3 _13264 = floor(_12574);
                float3 _13267 = _12574 - _13264;
                float3 _13275 = (_13267 * _13267) * (float3(3.0) - (_13267 * 2.0));
                uint3 _13342 = uint3(int3(_13264));
                uint _13355 = (((_13342.x * 1597334677u) ^ (_13342.y * 3812015801u)) ^ (_13342.z * 2798796415u)) * 1597334677u;
                uint3 _13370 = uint3(int3(_13264 + float3(1.0, 0.0, 0.0)));
                uint _13383 = (((_13370.x * 1597334677u) ^ (_13370.y * 3812015801u)) ^ (_13370.z * 2798796415u)) * 1597334677u;
                float _13284 = _13275.x;
                uint3 _13398 = uint3(int3(_13264 + float3(0.0, 1.0, 0.0)));
                uint _13411 = (((_13398.x * 1597334677u) ^ (_13398.y * 3812015801u)) ^ (_13398.z * 2798796415u)) * 1597334677u;
                uint3 _13426 = uint3(int3(_13264 + float3(1.0, 1.0, 0.0)));
                uint _13439 = (((_13426.x * 1597334677u) ^ (_13426.y * 3812015801u)) ^ (_13426.z * 2798796415u)) * 1597334677u;
                float _13300 = _13275.y;
                uint3 _13454 = uint3(int3(_13264 + float3(0.0, 0.0, 1.0)));
                uint _13467 = (((_13454.x * 1597334677u) ^ (_13454.y * 3812015801u)) ^ (_13454.z * 2798796415u)) * 1597334677u;
                uint3 _13482 = uint3(int3(_13264 + float3(1.0, 0.0, 1.0)));
                uint _13495 = (((_13482.x * 1597334677u) ^ (_13482.y * 3812015801u)) ^ (_13482.z * 2798796415u)) * 1597334677u;
                uint3 _13510 = uint3(int3(_13264 + float3(0.0, 1.0, 1.0)));
                uint _13523 = (((_13510.x * 1597334677u) ^ (_13510.y * 3812015801u)) ^ (_13510.z * 2798796415u)) * 1597334677u;
                uint3 _13538 = uint3(int3(_13264 + float3(1.0)));
                uint _13551 = (((_13538.x * 1597334677u) ^ (_13538.y * 3812015801u)) ^ (_13538.z * 2798796415u)) * 1597334677u;
                float _12578 = 1.10000002384185791015625 * ((mix(mix(mix(float((_12729 ^ (_12729 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12757 ^ (_12757 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12658), mix(float((_12785 ^ (_12785 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12813 ^ (_12813 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12658), _12674), mix(mix(float((_12841 ^ (_12841 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12869 ^ (_12869 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12658), mix(float((_12897 ^ (_12897 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12925 ^ (_12925 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12658), _12674), _12649.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_13042 ^ (_13042 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13070 ^ (_13070 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12971), mix(float((_13098 ^ (_13098 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13126 ^ (_13126 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12971), _12987), mix(mix(float((_13154 ^ (_13154 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13182 ^ (_13182 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12971), mix(float((_13210 ^ (_13210 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13238 ^ (_13238 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12971), _12987), _12962.z) * 0.3499999940395355224609375));
                float3 _12601 = mix((_3699._m4.xyz * (0.449999988079071044921875 + _12578)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_13355 ^ (_13355 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13383 ^ (_13383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13284), mix(float((_13411 ^ (_13411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13439 ^ (_13439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13284), _13300), mix(mix(float((_13467 ^ (_13467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13495 ^ (_13495 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13284), mix(float((_13523 ^ (_13523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13551 ^ (_13551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13284), _13300), _13275.z))), (_3699._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_12535 - (_3699._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _13581 = _11971 / float2(fast::max(_11973, 9.9999997473787516355514526367188e-05));
                float3 _13589 = float3(_13581 * 6.0, (_11973 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13650 = floor(_13589);
                float3 _13653 = _13589 - _13650;
                float3 _13661 = (_13653 * _13653) * (float3(3.0) - (_13653 * 2.0));
                uint3 _13728 = uint3(int3(_13650));
                uint _13741 = (((_13728.x * 1597334677u) ^ (_13728.y * 3812015801u)) ^ (_13728.z * 2798796415u)) * 1597334677u;
                uint3 _13756 = uint3(int3(_13650 + float3(1.0, 0.0, 0.0)));
                uint _13769 = (((_13756.x * 1597334677u) ^ (_13756.y * 3812015801u)) ^ (_13756.z * 2798796415u)) * 1597334677u;
                float _13670 = _13661.x;
                uint3 _13784 = uint3(int3(_13650 + float3(0.0, 1.0, 0.0)));
                uint _13797 = (((_13784.x * 1597334677u) ^ (_13784.y * 3812015801u)) ^ (_13784.z * 2798796415u)) * 1597334677u;
                uint3 _13812 = uint3(int3(_13650 + float3(1.0, 1.0, 0.0)));
                uint _13825 = (((_13812.x * 1597334677u) ^ (_13812.y * 3812015801u)) ^ (_13812.z * 2798796415u)) * 1597334677u;
                float _13686 = _13661.y;
                uint3 _13840 = uint3(int3(_13650 + float3(0.0, 0.0, 1.0)));
                uint _13853 = (((_13840.x * 1597334677u) ^ (_13840.y * 3812015801u)) ^ (_13840.z * 2798796415u)) * 1597334677u;
                uint3 _13868 = uint3(int3(_13650 + float3(1.0, 0.0, 1.0)));
                uint _13881 = (((_13868.x * 1597334677u) ^ (_13868.y * 3812015801u)) ^ (_13868.z * 2798796415u)) * 1597334677u;
                uint3 _13896 = uint3(int3(_13650 + float3(0.0, 1.0, 1.0)));
                uint _13909 = (((_13896.x * 1597334677u) ^ (_13896.y * 3812015801u)) ^ (_13896.z * 2798796415u)) * 1597334677u;
                uint3 _13924 = uint3(int3(_13650 + float3(1.0)));
                uint _13937 = (((_13924.x * 1597334677u) ^ (_13924.y * 3812015801u)) ^ (_13924.z * 2798796415u)) * 1597334677u;
                float3 _13598 = float3(_13581 * 15.0, (_11973 * 5.0) + 9.30000019073486328125);
                float3 _13963 = floor(_13598);
                float3 _13966 = _13598 - _13963;
                float3 _13974 = (_13966 * _13966) * (float3(3.0) - (_13966 * 2.0));
                uint3 _14041 = uint3(int3(_13963));
                uint _14054 = (((_14041.x * 1597334677u) ^ (_14041.y * 3812015801u)) ^ (_14041.z * 2798796415u)) * 1597334677u;
                uint3 _14069 = uint3(int3(_13963 + float3(1.0, 0.0, 0.0)));
                uint _14082 = (((_14069.x * 1597334677u) ^ (_14069.y * 3812015801u)) ^ (_14069.z * 2798796415u)) * 1597334677u;
                float _13983 = _13974.x;
                uint3 _14097 = uint3(int3(_13963 + float3(0.0, 1.0, 0.0)));
                uint _14110 = (((_14097.x * 1597334677u) ^ (_14097.y * 3812015801u)) ^ (_14097.z * 2798796415u)) * 1597334677u;
                uint3 _14125 = uint3(int3(_13963 + float3(1.0, 1.0, 0.0)));
                uint _14138 = (((_14125.x * 1597334677u) ^ (_14125.y * 3812015801u)) ^ (_14125.z * 2798796415u)) * 1597334677u;
                float _13999 = _13974.y;
                uint3 _14153 = uint3(int3(_13963 + float3(0.0, 0.0, 1.0)));
                uint _14166 = (((_14153.x * 1597334677u) ^ (_14153.y * 3812015801u)) ^ (_14153.z * 2798796415u)) * 1597334677u;
                uint3 _14181 = uint3(int3(_13963 + float3(1.0, 0.0, 1.0)));
                uint _14194 = (((_14181.x * 1597334677u) ^ (_14181.y * 3812015801u)) ^ (_14181.z * 2798796415u)) * 1597334677u;
                uint3 _14209 = uint3(int3(_13963 + float3(0.0, 1.0, 1.0)));
                uint _14222 = (((_14209.x * 1597334677u) ^ (_14209.y * 3812015801u)) ^ (_14209.z * 2798796415u)) * 1597334677u;
                uint3 _14237 = uint3(int3(_13963 + float3(1.0)));
                uint _14250 = (((_14237.x * 1597334677u) ^ (_14237.y * 3812015801u)) ^ (_14237.z * 2798796415u)) * 1597334677u;
                float _13615 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_14054 ^ (_14054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14082 ^ (_14082 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13983), mix(float((_14110 ^ (_14110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14138 ^ (_14138 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13983), _13999), mix(mix(float((_14166 ^ (_14166 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14194 ^ (_14194 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13983), mix(float((_14222 ^ (_14222 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14250 ^ (_14250 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13983), _13999), _13974.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _11973);
                float _13624 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13741 ^ (_13741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13769 ^ (_13769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13670), mix(float((_13797 ^ (_13797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13825 ^ (_13825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13670), _13686), mix(mix(float((_13853 ^ (_13853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13881 ^ (_13881 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13670), mix(float((_13909 ^ (_13909 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13937 ^ (_13937 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13670), _13686), _13661.z)) - 1.0), 24.0) + _13615) * smoothstep(_3699._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _11973);
                _26186 = _12123;
                _26184 = 1.0 - _12123;
                _26180 = mix(mix(float3(0.0040000001899898052215576171875), _12601 * (1.0 - ((_3699._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _12535))), float3(smoothstep(_3699._m5.w - 0.02500000037252902984619140625, _3699._m5.w + 0.02500000037252902984619140625, _12535))), mix(_3699._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _11973))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13624 * _3699._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3699._m6.x)), float3(_12123));
            }
            else
            {
                float2 _14280 = _11971 / float2(fast::max(_11973, 9.9999997473787516355514526367188e-05));
                float3 _14288 = float3(_14280 * 6.0, (_11973 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _14349 = floor(_14288);
                float3 _14352 = _14288 - _14349;
                float3 _14360 = (_14352 * _14352) * (float3(3.0) - (_14352 * 2.0));
                uint3 _14427 = uint3(int3(_14349));
                uint _14440 = (((_14427.x * 1597334677u) ^ (_14427.y * 3812015801u)) ^ (_14427.z * 2798796415u)) * 1597334677u;
                uint3 _14455 = uint3(int3(_14349 + float3(1.0, 0.0, 0.0)));
                uint _14468 = (((_14455.x * 1597334677u) ^ (_14455.y * 3812015801u)) ^ (_14455.z * 2798796415u)) * 1597334677u;
                float _14369 = _14360.x;
                uint3 _14483 = uint3(int3(_14349 + float3(0.0, 1.0, 0.0)));
                uint _14496 = (((_14483.x * 1597334677u) ^ (_14483.y * 3812015801u)) ^ (_14483.z * 2798796415u)) * 1597334677u;
                uint3 _14511 = uint3(int3(_14349 + float3(1.0, 1.0, 0.0)));
                uint _14524 = (((_14511.x * 1597334677u) ^ (_14511.y * 3812015801u)) ^ (_14511.z * 2798796415u)) * 1597334677u;
                float _14385 = _14360.y;
                uint3 _14539 = uint3(int3(_14349 + float3(0.0, 0.0, 1.0)));
                uint _14552 = (((_14539.x * 1597334677u) ^ (_14539.y * 3812015801u)) ^ (_14539.z * 2798796415u)) * 1597334677u;
                uint3 _14567 = uint3(int3(_14349 + float3(1.0, 0.0, 1.0)));
                uint _14580 = (((_14567.x * 1597334677u) ^ (_14567.y * 3812015801u)) ^ (_14567.z * 2798796415u)) * 1597334677u;
                uint3 _14595 = uint3(int3(_14349 + float3(0.0, 1.0, 1.0)));
                uint _14608 = (((_14595.x * 1597334677u) ^ (_14595.y * 3812015801u)) ^ (_14595.z * 2798796415u)) * 1597334677u;
                uint3 _14623 = uint3(int3(_14349 + float3(1.0)));
                uint _14636 = (((_14623.x * 1597334677u) ^ (_14623.y * 3812015801u)) ^ (_14623.z * 2798796415u)) * 1597334677u;
                float3 _14297 = float3(_14280 * 15.0, (_11973 * 5.0) + 9.30000019073486328125);
                float3 _14662 = floor(_14297);
                float3 _14665 = _14297 - _14662;
                float3 _14673 = (_14665 * _14665) * (float3(3.0) - (_14665 * 2.0));
                uint3 _14740 = uint3(int3(_14662));
                uint _14753 = (((_14740.x * 1597334677u) ^ (_14740.y * 3812015801u)) ^ (_14740.z * 2798796415u)) * 1597334677u;
                uint3 _14768 = uint3(int3(_14662 + float3(1.0, 0.0, 0.0)));
                uint _14781 = (((_14768.x * 1597334677u) ^ (_14768.y * 3812015801u)) ^ (_14768.z * 2798796415u)) * 1597334677u;
                float _14682 = _14673.x;
                uint3 _14796 = uint3(int3(_14662 + float3(0.0, 1.0, 0.0)));
                uint _14809 = (((_14796.x * 1597334677u) ^ (_14796.y * 3812015801u)) ^ (_14796.z * 2798796415u)) * 1597334677u;
                uint3 _14824 = uint3(int3(_14662 + float3(1.0, 1.0, 0.0)));
                uint _14837 = (((_14824.x * 1597334677u) ^ (_14824.y * 3812015801u)) ^ (_14824.z * 2798796415u)) * 1597334677u;
                float _14698 = _14673.y;
                uint3 _14852 = uint3(int3(_14662 + float3(0.0, 0.0, 1.0)));
                uint _14865 = (((_14852.x * 1597334677u) ^ (_14852.y * 3812015801u)) ^ (_14852.z * 2798796415u)) * 1597334677u;
                uint3 _14880 = uint3(int3(_14662 + float3(1.0, 0.0, 1.0)));
                uint _14893 = (((_14880.x * 1597334677u) ^ (_14880.y * 3812015801u)) ^ (_14880.z * 2798796415u)) * 1597334677u;
                uint3 _14908 = uint3(int3(_14662 + float3(0.0, 1.0, 1.0)));
                uint _14921 = (((_14908.x * 1597334677u) ^ (_14908.y * 3812015801u)) ^ (_14908.z * 2798796415u)) * 1597334677u;
                uint3 _14936 = uint3(int3(_14662 + float3(1.0)));
                uint _14949 = (((_14936.x * 1597334677u) ^ (_14936.y * 3812015801u)) ^ (_14936.z * 2798796415u)) * 1597334677u;
                float _14314 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_14753 ^ (_14753 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14781 ^ (_14781 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14682), mix(float((_14809 ^ (_14809 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14837 ^ (_14837 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14682), _14698), mix(mix(float((_14865 ^ (_14865 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14893 ^ (_14893 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14682), mix(float((_14921 ^ (_14921 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14949 ^ (_14949 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14682), _14698), _14673.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _11973);
                float _14323 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_14440 ^ (_14440 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14468 ^ (_14468 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14369), mix(float((_14496 ^ (_14496 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14524 ^ (_14524 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14369), _14385), mix(mix(float((_14552 ^ (_14552 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14580 ^ (_14580 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14369), mix(float((_14608 ^ (_14608 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14636 ^ (_14636 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14369), _14385), _14360.z)) - 1.0), 24.0) + _14314) * smoothstep(_3699._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _11973);
                _26186 = 1.0;
                _26184 = 0.0;
                _26180 = mix(_3699._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _11973))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_14323 * _3699._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3699._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3699._m4.w, _3699._m4.w + 0.070000000298023223876953125, _11973))));
            }
            float _12183 = _11971.y;
            float _12198 = _11979 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_11971.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _12183)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_12183))));
            float _12200 = mix(1.0, _12198, 0.60000002384185791015625);
            float _12203 = dot(_6319, _6301);
            float3 _12237 = mix(_6319, _26175, float3(_26184));
            float3 _12241 = reflect(-_6308, _6319);
            bool _14966 = _396._m29.x > 0.5;
            float3 _26204;
            float3 _26211;
            if (_14966)
            {
                float _15033 = _12237.x;
                float _15038 = _12237.z;
                float _15040 = (_396._m29.z * _15033) - (_396._m29.w * _15038);
                float _15042 = _12237.y;
                float _15053 = (_396._m29.w * _15033) + (_396._m29.z * _15038);
                float _15071 = 1.09254801273345947265625 * _15040;
                spvUnsafeArray<float, 9> _23447 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _15042, 0.48860299587249755859375 * _15053, 0.48860299587249755859375 * _15040, _15071 * _15042, (1.09254801273345947265625 * _15042) * _15053, 0.3153919875621795654296875 * (((3.0 * _15053) * _15053) - 1.0), _15071 * _15053, 0.546274006366729736328125 * ((_15040 * _15040) - (_15042 * _15042)) });
                spvUnsafeArray<float, 9> _14985 = _23447;
                float3 _26189;
                _26189 = float3(0.0);
                for (int _26188 = 0; _26188 < 9; )
                {
                    _26189 += (_2416.read(uint2((int2(496, 256) + int2(_26188, 0))), 0).xyz * _14985[_26188]);
                    _26188++;
                    continue;
                }
                float _15166 = _12241.x;
                float _15171 = _12241.z;
                float2 _15203 = float2((precise::atan2((_396._m29.z * _15166) - (_396._m29.w * _15171), -((_396._m29.w * _15166) + (_396._m29.z * _15171))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_12241.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _15224 = (_15203 * float2(512.0, 256.0)) - float2(0.5);
                float2 _15226 = floor(_15224);
                float2 _15229 = _15224 - _15226;
                int _15232 = int(_15226.x);
                int _15235 = int(_15226.y);
                int _26190;
                if (_15232 < 0)
                {
                    _26190 = _15232 + 512;
                }
                else
                {
                    _26190 = _15232;
                }
                int _26191;
                if (_26190 >= 512)
                {
                    _26191 = _26190 - 512;
                }
                else
                {
                    _26191 = _26190;
                }
                int _15255 = _26191 + 1;
                int _27307 = (_15255 == 512) ? 0 : _15255;
                int _15270 = min((_15235 + 1), 255);
                int _15272 = max(_15235, 0);
                float3 _15325 = float3(_15229.x);
                float2 _15357 = (_15203 * float2(256.0, 128.0)) - float2(0.5);
                float2 _15359 = floor(_15357);
                float2 _15362 = _15357 - _15359;
                int _15365 = int(_15359.x);
                int _15368 = int(_15359.y);
                int _26197;
                if (_15365 < 0)
                {
                    _26197 = _15365 + 256;
                }
                else
                {
                    _26197 = _15365;
                }
                int _26198;
                if (_26197 >= 256)
                {
                    _26198 = _26197 - 256;
                }
                else
                {
                    _26198 = _26197;
                }
                int _15388 = _26198 + 1;
                int _27308 = (_15388 == 256) ? 0 : _15388;
                int _15403 = min((_15368 + 1), 127);
                int _15405 = max(_15368, 0);
                float3 _15458 = float3(_15362.x);
                _26211 = mix(mix(mix(_2416.read(uint2(int2(_26191, _15272)), 0).xyz, _2416.read(uint2(int2(_27307, _15272)), 0).xyz, _15325), mix(_2416.read(uint2(int2(_26191, _15270)), 0).xyz, _2416.read(uint2(int2(_27307, _15270)), 0).xyz, _15325), float3(_15229.y)), mix(mix(_2416.read(uint2((int2(0, 256) + int2(_26198, _15405))), 0).xyz, _2416.read(uint2((int2(0, 256) + int2(_27308, _15405))), 0).xyz, _15458), mix(_2416.read(uint2((int2(0, 256) + int2(_26198, _15403))), 0).xyz, _2416.read(uint2((int2(0, 256) + int2(_27308, _15403))), 0).xyz, _15458), float3(_15362.y)), float3(0.3499999940395355224609375)) * _396._m29.y;
                _26204 = fast::max(_26189, float3(0.0)) * _396._m29.y;
            }
            else
            {
                float3 _15486 = mix(_396._m9.xyz, _396._m8.xyz, float3((_12237.y * 0.5) + 0.5)) * _396._m8.w;
                _26211 = mix(mix(_396._m9.xyz, _396._m8.xyz, float3((_12241.y * 0.5) + 0.5)) * _396._m8.w, _15486, float3(0.070000000298023223876953125));
                _26204 = _15486;
            }
            float3 _12253 = (((float3((fast::max((dot(_26175, _6301) * 0.64999997615814208984375) + (_12203 * 0.3499999940395355224609375), 0.0) * _26184) + (fast::max((_12203 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _26186)) * _6363) * _25552) * _12200) + ((_26204 * _25567) * _12198);
            float _12257 = fast::max(dot(_6319, _6308), 9.9999997473787516355514526367188e-05);
            float _12263 = fast::clamp(_12203, 0.0, 1.0);
            float _12276 = fast::clamp(dot(_6319, _6313), 0.0, 1.0);
            float _15529 = ((_12276 * _12276) * (-0.999975979328155517578125)) + 1.0;
            float _15553 = sqrt(((_12257 * _12257) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _12294 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6308, _6313), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _15529) * _15529) * fast::max((_12263 * _15553) + (_12257 * sqrt(((_12263 * _12263) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _12263) * _6363) * _25552) * _12200;
            float3 _26223;
            float3 _26237;
            if (_396._m13.w > 0.5)
            {
                float2 _15598 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
                uint _15626 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _15598.y) * _396._m13.x) + _15598.x);
                uint _15628 = _15626 >> uint(2);
                uint _15630 = _15626 & 3u;
                uint _15634 = _3584._m0[_15628][_15630] & 65535u;
                uint _15636 = _3584._m0[_15628][_15630] >> uint(16);
                float3 _26224;
                float3 _26238;
                _26238 = _12253;
                _26224 = _12294;
                for (uint _26220 = _15634; _26220 < (_15634 + _15636); )
                {
                    uint _15642 = _26220 / 3u;
                    uint _15655 = (_3605._m0[_15642 >> uint(2)][_15642 & 3u] >> ((_26220 - (_15642 * 3u)) * 10u)) & 1023u;
                    float3 _15672 = _3449._m0[_15655].xyz - in.m_3456;
                    float _15675 = dot(_15672, _15672);
                    float _15679 = _15675 * _3449._m0[_15655].w;
                    float _15684 = fast::clamp(1.0 - (_15679 * _15679), 0.0, 1.0);
                    float3 _15689 = _15672 * rsqrt(fast::max(_15675, 9.9999999392252902907785028219223e-09));
                    float _15707 = fast::clamp((dot(-_15689, _3491._m0[_15655].xyz) * _3483._m0[_15655].w) + _3491._m0[_15655].w, 0.0, 1.0);
                    float3 _12320 = (_3483._m0[_15655].xyz * ((((_15684 * _15684) * _15707) * _15707) / fast::max(_15675, 9.9999997473787516355514526367188e-05))) * _12200;
                    float _12324 = dot(_6319, _15689);
                    float3 _12355 = fast::normalize(_15689 + _6308);
                    float _12357 = fast::clamp(_12324, 0.0, 1.0);
                    float _12370 = fast::clamp(dot(_6319, _12355), 0.0, 1.0);
                    float _15746 = ((_12370 * _12370) * (-0.999975979328155517578125)) + 1.0;
                    _26238 += (float3((fast::max((dot(_26175, _15689) * 0.64999997615814208984375) + (_12324 * 0.3499999940395355224609375), 0.0) * _26184) + (fast::max((_12324 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _26186)) * _12320);
                    _26224 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6308, _12355), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _15746) * _15746) * fast::max((_12357 * _15553) + (_12257 * sqrt(((_12357 * _12357) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _12357) * _12320);
                    _26220++;
                    continue;
                }
                _26237 = _26238;
                _26223 = _26224;
            }
            else
            {
                _26237 = _12253;
                _26223 = _12294;
            }
            float2 _26221;
            if (_14966)
            {
                _26221 = _2522.sample(_2524, (((float2(_12257, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _26221 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _12257)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _12402 = (float3(0.02500000037252902984619140625) * _26221.x) + float3(_26221.y);
            float3 _12410 = _26223 + ((_12402 * _26211) * mix(1.0, _12198, 0.699999988079071044921875));
            _26595 = _12410;
            _26419 = (((_26180 * _25509) * _26237) * (float3(1.0) - _12402)) + _12410;
        }
        else
        {
            float3 _25570;
            do
            {
                if ((_3699._m3.x <= 0.0) || (_3699._m3.y <= 0.0))
                {
                    _25570 = _24710;
                    break;
                }
                float3 _16356 = dfdx(in.m_2870);
                float3 _16358 = dfdy(in.m_2870);
                float _16365 = fast::max(length(_16356), length(_16358)) * _3699._m3.y;
                float _16368 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _16365);
                if (_16368 <= 0.0)
                {
                    _25570 = _24710;
                    break;
                }
                float3 _16376 = in.m_2870 * _3699._m3.y;
                float3 _16487 = floor(_16376);
                float3 _16490 = _16376 - _16487;
                float3 _16498 = (_16490 * _16490) * (float3(3.0) - (_16490 * 2.0));
                uint3 _16697 = uint3(int3(_16487));
                uint _16710 = (((_16697.x * 1597334677u) ^ (_16697.y * 3812015801u)) ^ (_16697.z * 2798796415u)) * 1597334677u;
                float _16717 = float((_16710 ^ (_16710 >> uint(16))) & 65535u);
                float _16718 = _16717 * 1.525902189314365386962890625e-05;
                uint3 _16725 = uint3(int3(_16487 + float3(1.0, 0.0, 0.0)));
                uint _16738 = (((_16725.x * 1597334677u) ^ (_16725.y * 3812015801u)) ^ (_16725.z * 2798796415u)) * 1597334677u;
                float _16746 = float((_16738 ^ (_16738 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16753 = uint3(int3(_16487 + float3(0.0, 1.0, 0.0)));
                uint _16766 = (((_16753.x * 1597334677u) ^ (_16753.y * 3812015801u)) ^ (_16753.z * 2798796415u)) * 1597334677u;
                float _16774 = float((_16766 ^ (_16766 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16781 = uint3(int3(_16487 + float3(1.0, 1.0, 0.0)));
                uint _16794 = (((_16781.x * 1597334677u) ^ (_16781.y * 3812015801u)) ^ (_16781.z * 2798796415u)) * 1597334677u;
                float _16802 = float((_16794 ^ (_16794 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16809 = uint3(int3(_16487 + float3(0.0, 0.0, 1.0)));
                uint _16822 = (((_16809.x * 1597334677u) ^ (_16809.y * 3812015801u)) ^ (_16809.z * 2798796415u)) * 1597334677u;
                float _16830 = float((_16822 ^ (_16822 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16837 = uint3(int3(_16487 + float3(1.0, 0.0, 1.0)));
                uint _16850 = (((_16837.x * 1597334677u) ^ (_16837.y * 3812015801u)) ^ (_16837.z * 2798796415u)) * 1597334677u;
                float _16858 = float((_16850 ^ (_16850 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16865 = uint3(int3(_16487 + float3(0.0, 1.0, 1.0)));
                uint _16878 = (((_16865.x * 1597334677u) ^ (_16865.y * 3812015801u)) ^ (_16865.z * 2798796415u)) * 1597334677u;
                float _16886 = float((_16878 ^ (_16878 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16893 = uint3(int3(_16487 + float3(1.0)));
                uint _16906 = (((_16893.x * 1597334677u) ^ (_16893.y * 3812015801u)) ^ (_16893.z * 2798796415u)) * 1597334677u;
                float _16530 = _16746 - _16718;
                float _16533 = _16774 - _16718;
                float _16536 = _16830 - _16718;
                float _16539 = _16718 - _16746;
                float _16543 = (_16539 - _16774) + _16802;
                float _16550 = ((_16718 - _16774) - _16830) + _16886;
                float _16557 = (_16539 - _16830) + _16858;
                float _16573 = (((((((_16717 * (-1.525902189314365386962890625e-05)) + _16746) + _16774) - _16802) + _16830) - _16858) - _16886) + (float((_16906 ^ (_16906 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _16577 = _16498.x;
                float _16582 = _16498.y;
                float _16587 = _16498.z;
                float _16593 = _16543 * _16577;
                float _16601 = _16550 * _16582;
                float _16609 = _16557 * _16587;
                float _16620 = (_16573 * _16577) * _16582;
                float _16624 = ((((((_16718 + (_16530 * _16577)) + (_16533 * _16582)) + (_16536 * _16587)) + (_16593 * _16582)) + (_16601 * _16587)) + (_16609 * _16577)) + (_16620 * _16587);
                float _16381 = 1.0 - _16624;
                float3 _16393 = (_16376 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _16947 = floor(_16393);
                float3 _16950 = _16393 - _16947;
                float3 _16958 = (_16950 * _16950) * (float3(3.0) - (_16950 * 2.0));
                uint3 _17157 = uint3(int3(_16947));
                uint _17170 = (((_17157.x * 1597334677u) ^ (_17157.y * 3812015801u)) ^ (_17157.z * 2798796415u)) * 1597334677u;
                float _17177 = float((_17170 ^ (_17170 >> uint(16))) & 65535u);
                float _17178 = _17177 * 1.525902189314365386962890625e-05;
                uint3 _17185 = uint3(int3(_16947 + float3(1.0, 0.0, 0.0)));
                uint _17198 = (((_17185.x * 1597334677u) ^ (_17185.y * 3812015801u)) ^ (_17185.z * 2798796415u)) * 1597334677u;
                float _17206 = float((_17198 ^ (_17198 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17213 = uint3(int3(_16947 + float3(0.0, 1.0, 0.0)));
                uint _17226 = (((_17213.x * 1597334677u) ^ (_17213.y * 3812015801u)) ^ (_17213.z * 2798796415u)) * 1597334677u;
                float _17234 = float((_17226 ^ (_17226 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17241 = uint3(int3(_16947 + float3(1.0, 1.0, 0.0)));
                uint _17254 = (((_17241.x * 1597334677u) ^ (_17241.y * 3812015801u)) ^ (_17241.z * 2798796415u)) * 1597334677u;
                float _17262 = float((_17254 ^ (_17254 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17269 = uint3(int3(_16947 + float3(0.0, 0.0, 1.0)));
                uint _17282 = (((_17269.x * 1597334677u) ^ (_17269.y * 3812015801u)) ^ (_17269.z * 2798796415u)) * 1597334677u;
                float _17290 = float((_17282 ^ (_17282 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17297 = uint3(int3(_16947 + float3(1.0, 0.0, 1.0)));
                uint _17310 = (((_17297.x * 1597334677u) ^ (_17297.y * 3812015801u)) ^ (_17297.z * 2798796415u)) * 1597334677u;
                float _17318 = float((_17310 ^ (_17310 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17325 = uint3(int3(_16947 + float3(0.0, 1.0, 1.0)));
                uint _17338 = (((_17325.x * 1597334677u) ^ (_17325.y * 3812015801u)) ^ (_17325.z * 2798796415u)) * 1597334677u;
                float _17346 = float((_17338 ^ (_17338 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17353 = uint3(int3(_16947 + float3(1.0)));
                uint _17366 = (((_17353.x * 1597334677u) ^ (_17353.y * 3812015801u)) ^ (_17353.z * 2798796415u)) * 1597334677u;
                float _16999 = _17178 - _17206;
                float _17003 = (_16999 - _17234) + _17262;
                float _17010 = ((_17178 - _17234) - _17290) + _17346;
                float _17017 = (_16999 - _17290) + _17318;
                float _17033 = (((((((_17177 * (-1.525902189314365386962890625e-05)) + _17206) + _17234) - _17262) + _17290) - _17318) - _17346) + (float((_17366 ^ (_17366 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _17037 = _16958.x;
                float _17042 = _16958.y;
                float _17047 = _16958.z;
                float3 _16410 = ((float4(_16624, ((_16490 * 6.0) * (float3(1.0) - _16490)) * float3(((_16530 + (_16543 * _16582)) + _16609) + ((_16573 * _16582) * _16587), ((_16533 + (_16550 * _16587)) + _16593) + ((_16573 * _16587) * _16577), ((_16536 + (_16557 * _16577)) + _16601) + _16620)).yzw * (((4.0 * _16381) * _16381) * _16381)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_27285, ((_16950 * 6.0) * (float3(1.0) - _16950)) * float3((((_17206 - _17178) + (_17003 * _17042)) + (_17017 * _17047)) + ((_17033 * _17042) * _17047), (((_17234 - _17178) + (_17010 * _17047)) + (_17003 * _17037)) + ((_17033 * _17047) * _17037), (((_17290 - _17178) + (_17017 * _17037)) + (_17010 * _17042)) + ((_17033 * _17037) * _17042))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _16365 * 2.900000095367431640625)))) * ((0.25 * _3699._m3.x) * _16368);
                float3 _16418 = dfdx(in.m_3456);
                float3 _16420 = dfdy(in.m_3456);
                float3 _16423 = cross(_16420, _24710);
                float _16429 = dot(_16418, _16423);
                float _16431 = abs(_16429);
                if (_16431 < 9.9999996826552253889678874634872e-21)
                {
                    _25570 = _24710;
                    break;
                }
                _25570 = fast::normalize((_24710 * _16431) - (((_16423 * dot(_16410, _16356)) + (cross(_24710, _16418) * dot(_16410, _16358))) * sign(_16429)));
                break;
            } while(false);
            float _15956 = fast::max(dot(_25570, _6308), 9.9999997473787516355514526367188e-05);
            float3 _15964 = mix(float3(0.0280000008642673492431640625), _25509, float3(_25569));
            float3 _15970 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3699._m0.w, float3(0.0), float3(1.0));
            bool _15973 = _3699._m0.w > 0.0;
            bool _15979;
            if (_15973)
            {
                _15979 = _3699._m1.x > 0.0;
            }
            else
            {
                _15979 = _15973;
            }
            bool _15986 = _15979 && (isunordered(_3699._m1.w, 0.5) || _3699._m1.w <= 0.5);
            float _25571;
            if (_15979)
            {
                _25571 = _3699._m1.y;
            }
            else
            {
                _25571 = 0.0;
            }
            bool _15996 = _25571 > 0.0;
            float _25572;
            if (_15986 || _15996)
            {
                _25572 = fast::clamp(length(fwidth(_6319)) / fast::max(length(fwidth(in.m_3456)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _25572 = 0.0;
            }
            float _16010 = fast::max(_25572, 2.0);
            spvUnsafeArray<float3, 2> _3951;
            spvUnsafeArray<float3, 2> _3958;
            spvUnsafeArray<float3, 2> _3964;
            spvUnsafeArray<float3, 2> _3971;
            if (_15986)
            {
                float3 _17387 = (_3699._m0.xyz * (_3699._m1.x * 0.5)) * _25572;
                for (int _25573 = 0; _25573 < 2; )
                {
                    float3 _17397 = _17387 * ((_25573 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _17400 = _17397 * 1.35562622547149658203125;
                    _3951[_25573] = cos(_17400);
                    _3958[_25573] = sin(_17400);
                    float3 _17410 = _17397 * 2.8569700717926025390625;
                    _3964[_25573] = cos(_17410);
                    _3971[_25573] = sin(_17410);
                    _25573++;
                    continue;
                }
            }
            float3 _25579;
            if (_15986)
            {
                _25579 = fast::normalize(mix(_25570, _6319, float3(_15970.x)));
            }
            else
            {
                _25579 = _25570;
            }
            float3 _25581;
            if (_15986)
            {
                _25581 = fast::normalize(mix(_25570, _6319, float3(_15970.y * 0.60000002384185791015625)));
            }
            else
            {
                _25581 = _25570;
            }
            float3 _25583;
            if (_15986)
            {
                _25583 = fast::normalize(mix(_25570, _6319, float3(_15970.z * 0.4000000059604644775390625)));
            }
            else
            {
                _25583 = _25570;
            }
            float _16063 = dot(_25581, _6301);
            float3 _16067 = float3(dot(_25579, _6301), _16063, dot(_25583, _6301));
            float3 _25586;
            if (_15986)
            {
                float3 _17432 = fast::clamp(_16067, float3(-1.0), float3(1.0));
                float3 _17439 = sqrt(fast::max(float3(1.0) - (_17432 * _17432), float3(0.0)));
                float3 _25585;
                _25585 = float3(0.0);
                for (int _25584 = 0; _25584 < 2; )
                {
                    _25585 += ((((fast::max(_17432, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_17432 * _3951[_25584]) - (_17439 * _3958[_25584]), float3(0.0)) + fast::max((_17432 * _3951[_25584]) + (_17439 * _3958[_25584]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_17432 * _3964[_25584]) - (_17439 * _3971[_25584]), float3(0.0)) + fast::max((_17432 * _3964[_25584]) + (_17439 * _3971[_25584]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_25584 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _25584++;
                    continue;
                }
                _25586 = mix(fast::max(_16067, float3(0.0)), _25585, _15970);
            }
            else
            {
                _25586 = float3(fast::max(_16063, 0.0));
            }
            float3 _16084 = (_25586 * _6363) * _25552;
            float3 _25593;
            do
            {
                float _17553 = fast::clamp(dot(_25570, _6301), 0.0, 1.0);
                if (_17553 <= 0.0)
                {
                    _25593 = float3(0.0);
                    break;
                }
                float _17561 = fast::clamp(dot(_25570, _6313), 0.0, 1.0);
                float _17572 = fast::clamp(_25568 * _3699._m2.x, 0.04500000178813934326171875, 1.0);
                float _17575 = _17572 * _17572;
                float _17635 = _17575 * _17575;
                float _17638 = _17561 * _17561;
                float _17642 = (_17638 * (_17635 - 1.0)) + 1.0;
                float _17660 = _15956 * _15956;
                float _17662 = 1.0 - _17635;
                float _17671 = _17553 * _17553;
                float _17583 = (_17635 / ((3.1415927410125732421875 * _17642) * _17642)) * (0.5 / fast::max((_17553 * sqrt((_17660 * _17662) + _17635)) + (_15956 * sqrt((_17671 * _17662) + _17635)), 9.9999997473787516355514526367188e-06));
                float _25592;
                if (_3699._m2.w > 0.5)
                {
                    float _17592 = fast::clamp(_25568 * _3699._m2.y, 0.04500000178813934326171875, 1.0);
                    float _17595 = _17592 * _17592;
                    float _17690 = _17595 * _17595;
                    float _17697 = (_17638 * (_17690 - 1.0)) + 1.0;
                    float _17717 = 1.0 - _17690;
                    _25592 = mix(_17583, (_17690 / ((3.1415927410125732421875 * _17697) * _17697)) * (0.5 / fast::max((_17553 * sqrt((_17660 * _17717) + _17690)) + (_15956 * sqrt((_17671 * _17717) + _17690)), 9.9999997473787516355514526367188e-06)), _3699._m2.z);
                }
                else
                {
                    _25592 = _17583;
                }
                _25593 = (_15964 + ((float3(1.0) - _15964) * powr(1.0 - fast::clamp(dot(_6308, _6313), 0.0, 1.0), 5.0))) * ((_25592 * 3.1415927410125732421875) * _17553);
                break;
            } while(false);
            float3 _16097 = (_25593 * _6363) * _25552;
            bool _16108;
            if (_15996)
            {
                _16108 = dot(_6319, _6301) < 0.100000001490116119384765625;
            }
            else
            {
                _16108 = _15996;
            }
            bool _16114;
            if (_16108)
            {
                _16114 = _396._m4.w > 0.0;
            }
            else
            {
                _16114 = _16108;
            }
            float3 _25776;
            if (_16114)
            {
                float3 _25674;
                if (_6324)
                {
                    float3 _25673;
                    do
                    {
                        int _17766 = int(_396._m21.x);
                        if ((_396._m5.w < 0.5) || (_17766 == 0))
                        {
                            float _17874 = (1200.0 / _16010) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _17881 = (-_17874) * _17874;
                            _25673 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17881 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17881 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17881 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17881 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17881 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17881 * 0.13495276868343353271484375));
                            break;
                        }
                        float _17785 = dot(_396._m20.xyz, in.m_3456) + _396._m20.w;
                        int _25598;
                        _25598 = 0;
                        for (;;)
                        {
                            bool _17791 = _25598 < (_17766 - 1);
                            bool _17799;
                            if (_17791)
                            {
                                _17799 = _17785 > _396._m16[_25598];
                            }
                            else
                            {
                                _17799 = _17791;
                            }
                            if (_17799)
                            {
                                _25598++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_17785 > _396._m16[_25598])
                        {
                            float _17919 = (1200.0 / _16010) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _17926 = (-_17919) * _17919;
                            _25673 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17926 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17926 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17926 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17926 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17926 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17926 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _17971;
                        float3 _17823 = in.m_3456 - (_6319 * fast::max(_396._m18[_25598] * 2.0, 0.0040000001899898052215576171875));
                        float _25617;
                        do
                        {
                            _17971 = _396._m14[_25598];
                            float4 _17977 = _17971 * float4(_17823 + (_6301 * 0.0199999995529651641845703125), 1.0);
                            float _17980 = _17977.x;
                            bool _17981 = _17980 < 0.0;
                            bool _17988;
                            if (!_17981)
                            {
                                _17988 = _17980 > 1.0;
                            }
                            else
                            {
                                _17988 = _17981;
                            }
                            bool _17995;
                            if (!_17988)
                            {
                                _17995 = _17977.y < 0.0;
                            }
                            else
                            {
                                _17995 = _17988;
                            }
                            bool _18002;
                            if (!_17995)
                            {
                                _18002 = _17977.y > 1.0;
                            }
                            else
                            {
                                _18002 = _17995;
                            }
                            if (_18002)
                            {
                                _25617 = 1.0;
                                break;
                            }
                            float _18039;
                            float2 _18015 = float2(float(_25598 & 1), float(_25598 >> 1)) * _396._m23.xy;
                            float _18018 = fast::min(_17977.z, 1.0);
                            float _25600;
                            do
                            {
                                _18039 = _396._m25.z;
                                if (_18039 <= 0.0)
                                {
                                    _25600 = _396._m22.z;
                                    break;
                                }
                                _25600 = fast::max(_396._m25.w * (length(float3(_17971[0].x, _17971[1].x, _17971[2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _18089 = _18015 + (_17977.xy * _396._m23.xy);
                            float2 _18102 = _396._m22.xy * 0.5;
                            float4 _18115 = float4(_18015 + _18102, (_18015 + _396._m23.xy) - _18102);
                            float _25615;
                            do
                            {
                                int _18132 = int(_18039);
                                if (_18132 > 0)
                                {
                                    float2 _18166 = _396._m22.xy * _25600;
                                    float _18168 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18176 = 1.0 / float(_18132);
                                    float _25613;
                                    float _25614;
                                    float2 _25616;
                                    _25616 = float2(cos(_18168), sin(_18168));
                                    _25614 = 0.0;
                                    _25613 = 0.0;
                                    for (int _25612 = 0; _25612 < _18132; )
                                    {
                                        float _18187 = (float(_25612) + 0.5) * _18176;
                                        float2 _18191 = _25616 * sqrt(_18187);
                                        float _18194 = 1.0 - (0.5 * _18187);
                                        _25616 = float2((_25616.x * (-0.7373688220977783203125)) - (_25616.y * 0.675490319728851318359375), (_25616.x * 0.675490319728851318359375) + (_25616.y * (-0.7373688220977783203125)));
                                        _25614 += _18194;
                                        _25613 += (_18194 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18089 + (_18191 * _18166), _18115.xy, _18115.zw), _18018).xy, _18018));
                                        _25612++;
                                        continue;
                                    }
                                    _25615 = _25613 / _25614;
                                    break;
                                }
                                float _25611;
                                do
                                {
                                    int _18280 = int(_396._m22.z);
                                    if (_18280 <= 0)
                                    {
                                        _25611 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18089, _18115.xy, _18115.zw), _18018).xy, _18018);
                                        break;
                                    }
                                    float2 _18303 = (_18089 / _396._m22.xy) + float2(0.5);
                                    float2 _18304 = floor(_18303);
                                    float2 _18309 = _18303 - _18304;
                                    float2 _18312 = _18304 - float2(0.5);
                                    bool _18316 = _18280 == 1;
                                    spvUnsafeArray<float2, 3> _18264;
                                    spvUnsafeArray<float2, 3> _18265;
                                    if (_18316)
                                    {
                                        float2 _18319 = _18309 * 2.0;
                                        _18264[0] = float2(3.0) - _18319;
                                        _18264[1] = float2(1.0) + _18319;
                                        _18265[0] = ((float2(2.0) - _18309) / _18264[0]) - float2(1.0);
                                        _18265[1] = (_18309 / _18264[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18346 = _18309 * 3.0;
                                        _18264[0] = float2(4.0) - _18346;
                                        _18264[1] = float2(7.0);
                                        _18264[2] = float2(1.0) + _18346;
                                        _18265[0] = ((float2(3.0) - (_18309 * 2.0)) / _18264[0]) - float2(2.0);
                                        _18265[1] = (float2(3.0) + _18309) / _18264[1];
                                        _18265[2] = (_18309 / _18264[2]) + float2(2.0);
                                    }
                                    int _27310 = _18316 ? 2 : 3;
                                    int _25601;
                                    float _25604;
                                    _25604 = 0.0;
                                    _25601 = 0;
                                    float _25610;
                                    for (; _25601 < _27310; _25604 = _25610, _25601++)
                                    {
                                        _25610 = _25604;
                                        for (int _25607 = 0; _25607 < _27310; )
                                        {
                                            _25610 += ((_18264[_25607].x * _18264[_25601].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_18312 + float2(_18265[_25607].x, _18265[_25601].y)), _18115.xy, _18115.zw), _18018).xy, _18018));
                                            _25607++;
                                            continue;
                                        }
                                    }
                                    _25611 = _25604 * (_18316 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25615 = _25611;
                                break;
                            } while(false);
                            _25617 = _25615;
                            break;
                        } while(false);
                        if (_25617 <= 0.0)
                        {
                            _25673 = float3(0.0);
                            break;
                        }
                        float3 _25619;
                        float3 _25620;
                        _25620 = float3(1.0);
                        _25619 = float3(0.0);
                        float3 _17857;
                        float3 _18484;
                        spvUnsafeArray<float2, 3> _18793;
                        spvUnsafeArray<float2, 3> _18794;
                        for (int _25618 = 0; _25618 < 4; _25620 = _18484, _25619 = _17857, _25618++)
                        {
                            float _18448 = (_3804[_25618] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _18455 = (-_18448) * _18448;
                            _18484 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18455 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18455 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18455 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18455 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18455 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18455 * 0.13495276868343353271484375));
                            float _25650;
                            do
                            {
                                float4 _18506 = _17971 * float4(_17823 + (_6301 * _3804[_25618]), 1.0);
                                float _18509 = _18506.x;
                                bool _18510 = _18509 < 0.0;
                                bool _18517;
                                if (!_18510)
                                {
                                    _18517 = _18509 > 1.0;
                                }
                                else
                                {
                                    _18517 = _18510;
                                }
                                bool _18524;
                                if (!_18517)
                                {
                                    _18524 = _18506.y < 0.0;
                                }
                                else
                                {
                                    _18524 = _18517;
                                }
                                bool _18531;
                                if (!_18524)
                                {
                                    _18531 = _18506.y > 1.0;
                                }
                                else
                                {
                                    _18531 = _18524;
                                }
                                if (_18531)
                                {
                                    _25650 = 1.0;
                                    break;
                                }
                                float _18568;
                                float2 _18544 = float2(float(_25598 & 1), float(_25598 >> 1)) * _396._m23.xy;
                                float _18547 = fast::min(_18506.z, 1.0);
                                float _25633;
                                do
                                {
                                    _18568 = _396._m25.z;
                                    if (_18568 <= 0.0)
                                    {
                                        _25633 = _396._m22.z;
                                        break;
                                    }
                                    _25633 = fast::max(_396._m25.w * (length(float3(_17971[0].x, _17971[1].x, _17971[2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _18618 = _18544 + (_18506.xy * _396._m23.xy);
                                float2 _18631 = _396._m22.xy * 0.5;
                                float4 _18644 = float4(_18544 + _18631, (_18544 + _396._m23.xy) - _18631);
                                float _25648;
                                do
                                {
                                    int _18661 = int(_18568);
                                    if (_18661 > 0)
                                    {
                                        float2 _18695 = _396._m22.xy * _25633;
                                        float _18697 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18705 = 1.0 / float(_18661);
                                        float _25646;
                                        float _25647;
                                        float2 _25649;
                                        _25649 = float2(cos(_18697), sin(_18697));
                                        _25647 = 0.0;
                                        _25646 = 0.0;
                                        for (int _25645 = 0; _25645 < _18661; )
                                        {
                                            float _18716 = (float(_25645) + 0.5) * _18705;
                                            float _18723 = 1.0 - (0.5 * _18716);
                                            float2 _18733 = fast::clamp(_18618 + ((_25649 * sqrt(_18716)) * _18695), _18644.xy, _18644.zw);
                                            _25649 = float2((_25649.x * (-0.7373688220977783203125)) - (_25649.y * 0.675490319728851318359375), (_25649.x * 0.675490319728851318359375) + (_25649.y * (-0.7373688220977783203125)));
                                            _25647 += _18723;
                                            _25646 += (_18723 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_18733, _18547).xy, _18547));
                                            _25645++;
                                            continue;
                                        }
                                        _25648 = _25646 / _25647;
                                        break;
                                    }
                                    float _25644;
                                    do
                                    {
                                        int _18809 = int(_396._m22.z);
                                        if (_18809 <= 0)
                                        {
                                            _25644 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18618, _18644.xy, _18644.zw), _18547).xy, _18547);
                                            break;
                                        }
                                        float2 _18832 = (_18618 / _396._m22.xy) + float2(0.5);
                                        float2 _18833 = floor(_18832);
                                        float2 _18838 = _18832 - _18833;
                                        float2 _18841 = _18833 - float2(0.5);
                                        bool _18845 = _18809 == 1;
                                        if (_18845)
                                        {
                                            float2 _18848 = _18838 * 2.0;
                                            _18793[0] = float2(3.0) - _18848;
                                            _18793[1] = float2(1.0) + _18848;
                                            _18794[0] = ((float2(2.0) - _18838) / _18793[0]) - float2(1.0);
                                            _18794[1] = (_18838 / _18793[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18875 = _18838 * 3.0;
                                            _18793[0] = float2(4.0) - _18875;
                                            _18793[1] = float2(7.0);
                                            _18793[2] = float2(1.0) + _18875;
                                            _18794[0] = ((float2(3.0) - (_18838 * 2.0)) / _18793[0]) - float2(2.0);
                                            _18794[1] = (float2(3.0) + _18838) / _18793[1];
                                            _18794[2] = (_18838 / _18793[2]) + float2(2.0);
                                        }
                                        int _27312 = _18845 ? 2 : 3;
                                        int _25634;
                                        float _25637;
                                        _25637 = 0.0;
                                        _25634 = 0;
                                        float _25643;
                                        for (; _25634 < _27312; _25637 = _25643, _25634++)
                                        {
                                            _25643 = _25637;
                                            for (int _25640 = 0; _25640 < _27312; )
                                            {
                                                _25643 += ((_18793[_25640].x * _18793[_25634].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_18841 + float2(_18794[_25640].x, _18794[_25634].y)), _18644.xy, _18644.zw), _18547).xy, _18547));
                                                _25640++;
                                                continue;
                                            }
                                        }
                                        _25644 = _25637 * (_18845 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _25648 = _25644;
                                    break;
                                } while(false);
                                _25650 = _25648;
                                break;
                            } while(false);
                            _17857 = _25619 + ((_25620 - _18484) * _25650);
                        }
                        _25673 = _25619;
                        break;
                    } while(false);
                    _25674 = _25673;
                }
                else
                {
                    float _18977 = (1200.0 / _16010) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                    float _18984 = (-_18977) * _18977;
                    _25674 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18984 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18984 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18984 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18984 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18984 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18984 * 0.13495276868343353271484375));
                }
                float _16131 = dot(_6319, _6301);
                _25776 = _16084 + ((_25674 * _6363) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _16131) * fast::clamp(0.300000011920928955078125 - _16131, 0.0, 1.0)) * _25571) * 2.0));
            }
            else
            {
                _25776 = _16084;
            }
            float3 _25775;
            float3 _25787;
            if (_396._m13.w > 0.5)
            {
                float2 _19049 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
                uint _19077 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _19049.y) * _396._m13.x) + _19049.x);
                uint _19079 = _19077 >> uint(2);
                uint _19081 = _19077 & 3u;
                uint _19085 = _3584._m0[_19079][_19081] & 65535u;
                uint _19087 = _3584._m0[_19079][_19081] >> uint(16);
                float3 _25777;
                float3 _25818;
                _25818 = _16097;
                _25777 = _25776;
                float3 _16217;
                spvUnsafeArray<float2, 3> _19651;
                spvUnsafeArray<float2, 3> _19652;
                spvUnsafeArray<float2, 3> _20014;
                spvUnsafeArray<float2, 3> _20015;
                spvUnsafeArray<float2, 3> _21118;
                spvUnsafeArray<float2, 3> _21119;
                spvUnsafeArray<float2, 3> _21481;
                spvUnsafeArray<float2, 3> _21482;
                spvUnsafeArray<float2, 3> _22181;
                spvUnsafeArray<float2, 3> _22182;
                spvUnsafeArray<float2, 3> _22544;
                spvUnsafeArray<float2, 3> _22545;
                float3 _27080;
                for (uint _25706 = _19085; _25706 < (_19085 + _19087); _25818 = _16217, _25777 = _27080, _25706++)
                {
                    uint _19093 = _25706 / 3u;
                    uint _19106 = (_3605._m0[_19093 >> uint(2)][_19093 & 3u] >> ((_25706 - (_19093 * 3u)) * 10u)) & 1023u;
                    float3 _19123 = _3449._m0[_19106].xyz - in.m_3456;
                    float _19126 = dot(_19123, _19123);
                    float _19130 = _19126 * _3449._m0[_19106].w;
                    float _19135 = fast::clamp(1.0 - (_19130 * _19130), 0.0, 1.0);
                    float3 _19140 = _19123 * rsqrt(fast::max(_19126, 9.9999999392252902907785028219223e-09));
                    float _19158 = fast::clamp((dot(-_19140, _3491._m0[_19106].xyz) * _3483._m0[_19106].w) + _3491._m0[_19106].w, 0.0, 1.0);
                    float3 _19171 = _3483._m0[_19106].xyz * ((((_19135 * _19135) * _19158) * _19158) / fast::max(_19126, 9.9999997473787516355514526367188e-05));
                    float _25856;
                    if (_6324)
                    {
                        float _25855;
                        do
                        {
                            uint _19209 = uint(_396._m21.z);
                            if (_19106 < _19209)
                            {
                                float _19231 = _396._m26[_19106].z * fast::max((_396._m15[_19106] * float4(in.m_3456, 1.0)).w, 0.0);
                                float4 _19255 = _396._m15[_19106] * float4((in.m_3456 + (_6319 * (_19231 * _396._m25.x))) + (_19140 * (_19231 * _396._m25.y)), 1.0);
                                float _19257 = _19255.w;
                                if (_19257 <= 0.0)
                                {
                                    _25855 = 1.0;
                                    break;
                                }
                                float3 _19266 = _19255.xyz / float3(_19257);
                                float _19268 = _19266.x;
                                bool _19269 = _19268 < 0.0;
                                bool _19276;
                                if (!_19269)
                                {
                                    _19276 = _19268 > 1.0;
                                }
                                else
                                {
                                    _19276 = _19269;
                                }
                                bool _19283;
                                if (!_19276)
                                {
                                    _19283 = _19266.y < 0.0;
                                }
                                else
                                {
                                    _19283 = _19276;
                                }
                                bool _19290;
                                if (!_19283)
                                {
                                    _19290 = _19266.y > 1.0;
                                }
                                else
                                {
                                    _19290 = _19283;
                                }
                                bool _19297;
                                if (!_19290)
                                {
                                    _19297 = _19266.z > 1.0;
                                }
                                else
                                {
                                    _19297 = _19290;
                                }
                                if (_19297)
                                {
                                    _25855 = 1.0;
                                    break;
                                }
                                float _19303 = _19266.z;
                                float2 _19476 = _396._m26[_19106].xy + (_19266.xy * _396._m23.zw);
                                float2 _19489 = _396._m22.xy * 0.5;
                                float4 _19502 = float4(_396._m26[_19106].xy + _19489, (_396._m26[_19106].xy + _396._m23.zw) - _19489);
                                float _25853;
                                do
                                {
                                    int _19519 = int(_396._m25.z);
                                    if (_19519 > 0)
                                    {
                                        float2 _19553 = _396._m22.xy * _396._m25.w;
                                        float _19555 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _19563 = 1.0 / float(_19519);
                                        float _25851;
                                        float _25852;
                                        float2 _25854;
                                        _25854 = float2(cos(_19555), sin(_19555));
                                        _25852 = 0.0;
                                        _25851 = 0.0;
                                        for (int _25850 = 0; _25850 < _19519; )
                                        {
                                            float _19574 = (float(_25850) + 0.5) * _19563;
                                            float2 _19578 = _25854 * sqrt(_19574);
                                            float _19581 = 1.0 - (0.5 * _19574);
                                            _25854 = float2((_25854.x * (-0.7373688220977783203125)) - (_25854.y * 0.675490319728851318359375), (_25854.x * 0.675490319728851318359375) + (_25854.y * (-0.7373688220977783203125)));
                                            _25852 += _19581;
                                            _25851 += (_19581 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19476 + (_19578 * _19553), _19502.xy, _19502.zw), _19303).xy, _19303));
                                            _25850++;
                                            continue;
                                        }
                                        _25853 = _25851 / _25852;
                                        break;
                                    }
                                    float _25849;
                                    do
                                    {
                                        int _19667 = int(_396._m22.z);
                                        if (_19667 <= 0)
                                        {
                                            float2 _19677 = fast::clamp(_19476, _19502.xy, _19502.zw);
                                            _25849 = spvDepthCast(_416).sample_compare(_416Smplr, float3(_19677, _19303).xy, _19303);
                                            break;
                                        }
                                        float2 _19690 = (_19476 / _396._m22.xy) + float2(0.5);
                                        float2 _19691 = floor(_19690);
                                        float2 _19696 = _19690 - _19691;
                                        float2 _19699 = _19691 - float2(0.5);
                                        bool _19703 = _19667 == 1;
                                        if (_19703)
                                        {
                                            float2 _19706 = _19696 * 2.0;
                                            _19651[0] = float2(3.0) - _19706;
                                            _19651[1] = float2(1.0) + _19706;
                                            _19652[0] = ((float2(2.0) - _19696) / _19651[0]) - float2(1.0);
                                            _19652[1] = (_19696 / _19651[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _19733 = _19696 * 3.0;
                                            _19651[0] = float2(4.0) - _19733;
                                            _19651[1] = float2(7.0);
                                            _19651[2] = float2(1.0) + _19733;
                                            _19652[0] = ((float2(3.0) - (_19696 * 2.0)) / _19651[0]) - float2(2.0);
                                            _19652[1] = (float2(3.0) + _19696) / _19651[1];
                                            _19652[2] = (_19696 / _19651[2]) + float2(2.0);
                                        }
                                        int _27314 = _19703 ? 2 : 3;
                                        int _25839;
                                        float _25842;
                                        _25842 = 0.0;
                                        _25839 = 0;
                                        float _25848;
                                        for (; _25839 < _27314; _25842 = _25848, _25839++)
                                        {
                                            _25848 = _25842;
                                            for (int _25845 = 0; _25845 < _27314; )
                                            {
                                                _25848 += ((_19651[_25845].x * _19651[_25839].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_19699 + float2(_19652[_25845].x, _19652[_25839].y)), _19502.xy, _19502.zw), _19303).xy, _19303));
                                                _25845++;
                                                continue;
                                            }
                                        }
                                        _25849 = _25842 * (_19703 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _25853 = _25849;
                                    break;
                                } while(false);
                                _25855 = _25853;
                                break;
                            }
                            uint _19315 = _19106 - _19209;
                            if (_19315 >= uint(_396._m21.w))
                            {
                                _25855 = 1.0;
                                break;
                            }
                            float _19336 = _396._m27[_19315].w * length(in.m_3456 - _396._m27[_19315].xyz);
                            float3 _19354 = ((in.m_3456 + (_6319 * (_19336 * _396._m25.x))) + (_19140 * (_19336 * _396._m25.y))) - _396._m27[_19315].xyz;
                            float3 _19356 = abs(_19354);
                            float _19358 = _19356.x;
                            float _19360 = _19356.y;
                            bool _19361 = _19358 >= _19360;
                            bool _19369;
                            if (_19361)
                            {
                                _19369 = _19358 >= _19356.z;
                            }
                            else
                            {
                                _19369 = _19361;
                            }
                            float _25819;
                            int _25821;
                            if (_19369)
                            {
                                _25821 = (_19354.x > 0.0) ? 0 : 1;
                                _25819 = _19358;
                            }
                            else
                            {
                                float _19381 = _19356.z;
                                bool _19382 = _19360 >= _19381;
                                int _25822;
                                if (_19382)
                                {
                                    _25822 = (_19354.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _25822 = (_19354.z > 0.0) ? 4 : 5;
                                }
                                _25821 = _25822;
                                _25819 = _19382 ? _19360 : _19381;
                            }
                            if (_25819 <= 0.0)
                            {
                                _25855 = 1.0;
                                break;
                            }
                            float2 _19419 = float2(dot(_19354, _1387[_25821]), dot(_19354, _1396[_25821])) / float2(_25819 * _396._m24.z);
                            float _19426 = _396._m28[_19315].z + (_396._m28[_19315].w / _25819);
                            if (_19426 > 1.0)
                            {
                                _25855 = 1.0;
                                break;
                            }
                            float2 _19444 = _396._m28[_19315].xy + (float2(float(spvSMod(_25821, 3)), float(_25821 / 3)) * _396._m24.xy);
                            float2 _19839 = _19444 + (float2(0.5 + (0.5 * _19419.x), 0.5 - (0.5 * _19419.y)) * _396._m24.xy);
                            float2 _19852 = _396._m22.xy * 0.5;
                            float4 _19865 = float4(_19444 + _19852, (_19444 + _396._m24.xy) - _19852);
                            float _25837;
                            do
                            {
                                int _19882 = int(_396._m25.z);
                                if (_19882 > 0)
                                {
                                    float2 _19916 = _396._m22.xy * _396._m25.w;
                                    float _19918 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _19926 = 1.0 / float(_19882);
                                    float _25835;
                                    float _25836;
                                    float2 _25838;
                                    _25838 = float2(cos(_19918), sin(_19918));
                                    _25836 = 0.0;
                                    _25835 = 0.0;
                                    for (int _25834 = 0; _25834 < _19882; )
                                    {
                                        float _19937 = (float(_25834) + 0.5) * _19926;
                                        float2 _19941 = _25838 * sqrt(_19937);
                                        float _19944 = 1.0 - (0.5 * _19937);
                                        _25838 = float2((_25838.x * (-0.7373688220977783203125)) - (_25838.y * 0.675490319728851318359375), (_25838.x * 0.675490319728851318359375) + (_25838.y * (-0.7373688220977783203125)));
                                        _25836 += _19944;
                                        _25835 += (_19944 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19839 + (_19941 * _19916), _19865.xy, _19865.zw), _19426).xy, _19426));
                                        _25834++;
                                        continue;
                                    }
                                    _25837 = _25835 / _25836;
                                    break;
                                }
                                float _25833;
                                do
                                {
                                    int _20030 = int(_396._m22.z);
                                    if (_20030 <= 0)
                                    {
                                        _25833 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19839, _19865.xy, _19865.zw), _19426).xy, _19426);
                                        break;
                                    }
                                    float2 _20053 = (_19839 / _396._m22.xy) + float2(0.5);
                                    float2 _20054 = floor(_20053);
                                    float2 _20059 = _20053 - _20054;
                                    float2 _20062 = _20054 - float2(0.5);
                                    bool _20066 = _20030 == 1;
                                    if (_20066)
                                    {
                                        float2 _20069 = _20059 * 2.0;
                                        _20014[0] = float2(3.0) - _20069;
                                        _20014[1] = float2(1.0) + _20069;
                                        _20015[0] = ((float2(2.0) - _20059) / _20014[0]) - float2(1.0);
                                        _20015[1] = (_20059 / _20014[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20096 = _20059 * 3.0;
                                        _20014[0] = float2(4.0) - _20096;
                                        _20014[1] = float2(7.0);
                                        _20014[2] = float2(1.0) + _20096;
                                        _20015[0] = ((float2(3.0) - (_20059 * 2.0)) / _20014[0]) - float2(2.0);
                                        _20015[1] = (float2(3.0) + _20059) / _20014[1];
                                        _20015[2] = (_20059 / _20014[2]) + float2(2.0);
                                    }
                                    int _27317 = _20066 ? 2 : 3;
                                    int _25823;
                                    float _25826;
                                    _25826 = 0.0;
                                    _25823 = 0;
                                    float _25832;
                                    for (; _25823 < _27317; _25826 = _25832, _25823++)
                                    {
                                        _25832 = _25826;
                                        for (int _25829 = 0; _25829 < _27317; )
                                        {
                                            _25832 += ((_20014[_25829].x * _20014[_25823].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_20062 + float2(_20015[_25829].x, _20015[_25823].y)), _19865.xy, _19865.zw), _19426).xy, _19426));
                                            _25829++;
                                            continue;
                                        }
                                    }
                                    _25833 = _25826 * (_20066 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25837 = _25833;
                                break;
                            } while(false);
                            _25855 = _25837;
                            break;
                        } while(false);
                        _25856 = _25855;
                    }
                    else
                    {
                        _25856 = 1.0;
                    }
                    float _16181 = dot(_25581, _19140);
                    float3 _16185 = float3(dot(_25579, _19140), _16181, dot(_25583, _19140));
                    float3 _25859;
                    if (_15986)
                    {
                        float3 _20200 = fast::clamp(_16185, float3(-1.0), float3(1.0));
                        float3 _20207 = sqrt(fast::max(float3(1.0) - (_20200 * _20200), float3(0.0)));
                        float3 _25858;
                        _25858 = float3(0.0);
                        for (int _25857 = 0; _25857 < 2; )
                        {
                            _25858 += ((((fast::max(_20200, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_20200 * _3951[_25857]) - (_20207 * _3958[_25857]), float3(0.0)) + fast::max((_20200 * _3951[_25857]) + (_20207 * _3958[_25857]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_20200 * _3964[_25857]) - (_20207 * _3971[_25857]), float3(0.0)) + fast::max((_20200 * _3964[_25857]) + (_20207 * _3971[_25857]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_25857 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _25857++;
                            continue;
                        }
                        _25859 = mix(fast::max(_16185, float3(0.0)), _25858, _15970);
                    }
                    else
                    {
                        _25859 = float3(fast::max(_16181, 0.0));
                    }
                    float3 _16204 = _25777 + ((_25859 * _19171) * _25856);
                    float3 _25907;
                    do
                    {
                        float3 _20317 = fast::normalize(_19140 + _6308);
                        float _20321 = fast::clamp(dot(_25570, _19140), 0.0, 1.0);
                        if (_20321 <= 0.0)
                        {
                            _25907 = float3(0.0);
                            break;
                        }
                        float _20329 = fast::clamp(dot(_25570, _20317), 0.0, 1.0);
                        float _20340 = fast::clamp(_25568 * _3699._m2.x, 0.04500000178813934326171875, 1.0);
                        float _20343 = _20340 * _20340;
                        float _20403 = _20343 * _20343;
                        float _20406 = _20329 * _20329;
                        float _20410 = (_20406 * (_20403 - 1.0)) + 1.0;
                        float _20428 = _15956 * _15956;
                        float _20430 = 1.0 - _20403;
                        float _20439 = _20321 * _20321;
                        float _20351 = (_20403 / ((3.1415927410125732421875 * _20410) * _20410)) * (0.5 / fast::max((_20321 * sqrt((_20428 * _20430) + _20403)) + (_15956 * sqrt((_20439 * _20430) + _20403)), 9.9999997473787516355514526367188e-06));
                        float _25906;
                        if (_3699._m2.w > 0.5)
                        {
                            float _20360 = fast::clamp(_25568 * _3699._m2.y, 0.04500000178813934326171875, 1.0);
                            float _20363 = _20360 * _20360;
                            float _20458 = _20363 * _20363;
                            float _20465 = (_20406 * (_20458 - 1.0)) + 1.0;
                            float _20485 = 1.0 - _20458;
                            _25906 = mix(_20351, (_20458 / ((3.1415927410125732421875 * _20465) * _20465)) * (0.5 / fast::max((_20321 * sqrt((_20428 * _20485) + _20458)) + (_15956 * sqrt((_20439 * _20485) + _20458)), 9.9999997473787516355514526367188e-06)), _3699._m2.z);
                        }
                        else
                        {
                            _25906 = _20351;
                        }
                        _25907 = (_15964 + ((float3(1.0) - _15964) * powr(1.0 - fast::clamp(dot(_6308, _20317), 0.0, 1.0), 5.0))) * ((_25906 * 3.1415927410125732421875) * _20321);
                        break;
                    } while(false);
                    _16217 = _25818 + ((_25907 * _19171) * _25856);
                    bool _16226;
                    if (_15996)
                    {
                        _16226 = dot(_6319, _19140) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _16226 = _15996;
                    }
                    if (_16226)
                    {
                        float3 _26051;
                        if (_6324)
                        {
                            float3 _26050;
                            do
                            {
                                if (_19106 >= uint(_396._m21.z + _396._m21.w))
                                {
                                    float _20602 = (1200.0 / _16010) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                                    float _20609 = (-_20602) * _20602;
                                    _26050 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20609 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20609 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20609 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20609 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20609 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20609 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _20676;
                                bool _20679;
                                float3 _20547 = in.m_3456 - (_6319 * 0.0040000001899898052215576171875);
                                float3 _20551 = _20547 + (_19140 * 0.0199999995529651641845703125);
                                float _25969;
                                do
                                {
                                    _20676 = uint(_396._m21.z);
                                    _20679 = _19106 < _20676;
                                    if (_20679)
                                    {
                                        float _20698 = _396._m26[_19106].z * fast::max((_396._m15[_19106] * float4(_20551, 1.0)).w, 0.0);
                                        float4 _20722 = _396._m15[_19106] * float4((_20551 + (_6319 * (_20698 * _396._m25.x))) + (_19140 * (_20698 * _396._m25.y)), 1.0);
                                        float _20724 = _20722.w;
                                        if (_20724 <= 0.0)
                                        {
                                            _25969 = 1.0;
                                            break;
                                        }
                                        float3 _20733 = _20722.xyz / float3(_20724);
                                        float _20735 = _20733.x;
                                        bool _20736 = _20735 < 0.0;
                                        bool _20743;
                                        if (!_20736)
                                        {
                                            _20743 = _20735 > 1.0;
                                        }
                                        else
                                        {
                                            _20743 = _20736;
                                        }
                                        bool _20750;
                                        if (!_20743)
                                        {
                                            _20750 = _20733.y < 0.0;
                                        }
                                        else
                                        {
                                            _20750 = _20743;
                                        }
                                        bool _20757;
                                        if (!_20750)
                                        {
                                            _20757 = _20733.y > 1.0;
                                        }
                                        else
                                        {
                                            _20757 = _20750;
                                        }
                                        bool _20764;
                                        if (!_20757)
                                        {
                                            _20764 = _20733.z > 1.0;
                                        }
                                        else
                                        {
                                            _20764 = _20757;
                                        }
                                        if (_20764)
                                        {
                                            _25969 = 1.0;
                                            break;
                                        }
                                        float _20770 = _20733.z;
                                        float2 _20943 = _396._m26[_19106].xy + (_20733.xy * _396._m23.zw);
                                        float2 _20956 = _396._m22.xy * 0.5;
                                        float4 _20969 = float4(_396._m26[_19106].xy + _20956, (_396._m26[_19106].xy + _396._m23.zw) - _20956);
                                        float _25967;
                                        do
                                        {
                                            int _20986 = int(_396._m25.z);
                                            if (_20986 > 0)
                                            {
                                                float2 _21020 = _396._m22.xy * _396._m25.w;
                                                float _21022 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21030 = 1.0 / float(_20986);
                                                float _25965;
                                                float _25966;
                                                float2 _25968;
                                                _25968 = float2(cos(_21022), sin(_21022));
                                                _25966 = 0.0;
                                                _25965 = 0.0;
                                                for (int _25964 = 0; _25964 < _20986; )
                                                {
                                                    float _21041 = (float(_25964) + 0.5) * _21030;
                                                    float2 _21045 = _25968 * sqrt(_21041);
                                                    float _21048 = 1.0 - (0.5 * _21041);
                                                    _25968 = float2((_25968.x * (-0.7373688220977783203125)) - (_25968.y * 0.675490319728851318359375), (_25968.x * 0.675490319728851318359375) + (_25968.y * (-0.7373688220977783203125)));
                                                    _25966 += _21048;
                                                    _25965 += (_21048 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_20943 + (_21045 * _21020), _20969.xy, _20969.zw), _20770).xy, _20770));
                                                    _25964++;
                                                    continue;
                                                }
                                                _25967 = _25965 / _25966;
                                                break;
                                            }
                                            float _25963;
                                            do
                                            {
                                                int _21134 = int(_396._m22.z);
                                                if (_21134 <= 0)
                                                {
                                                    _25963 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_20943, _20969.xy, _20969.zw), _20770).xy, _20770);
                                                    break;
                                                }
                                                float2 _21157 = (_20943 / _396._m22.xy) + float2(0.5);
                                                float2 _21158 = floor(_21157);
                                                float2 _21163 = _21157 - _21158;
                                                float2 _21166 = _21158 - float2(0.5);
                                                bool _21170 = _21134 == 1;
                                                if (_21170)
                                                {
                                                    float2 _21173 = _21163 * 2.0;
                                                    _21118[0] = float2(3.0) - _21173;
                                                    _21118[1] = float2(1.0) + _21173;
                                                    _21119[0] = ((float2(2.0) - _21163) / _21118[0]) - float2(1.0);
                                                    _21119[1] = (_21163 / _21118[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21200 = _21163 * 3.0;
                                                    _21118[0] = float2(4.0) - _21200;
                                                    _21118[1] = float2(7.0);
                                                    _21118[2] = float2(1.0) + _21200;
                                                    _21119[0] = ((float2(3.0) - (_21163 * 2.0)) / _21118[0]) - float2(2.0);
                                                    _21119[1] = (float2(3.0) + _21163) / _21118[1];
                                                    _21119[2] = (_21163 / _21118[2]) + float2(2.0);
                                                }
                                                int _27319 = _21170 ? 2 : 3;
                                                int _25953;
                                                float _25956;
                                                _25956 = 0.0;
                                                _25953 = 0;
                                                float _25962;
                                                for (; _25953 < _27319; _25956 = _25962, _25953++)
                                                {
                                                    _25962 = _25956;
                                                    for (int _25959 = 0; _25959 < _27319; )
                                                    {
                                                        _25962 += ((_21118[_25959].x * _21118[_25953].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_21166 + float2(_21119[_25959].x, _21119[_25953].y)), _20969.xy, _20969.zw), _20770).xy, _20770));
                                                        _25959++;
                                                        continue;
                                                    }
                                                }
                                                _25963 = _25956 * (_21170 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _25967 = _25963;
                                            break;
                                        } while(false);
                                        _25969 = _25967;
                                        break;
                                    }
                                    uint _20782 = _19106 - _20676;
                                    if (_20782 >= uint(_396._m21.w))
                                    {
                                        _25969 = 1.0;
                                        break;
                                    }
                                    float _20803 = _396._m27[_20782].w * length(_20551 - _396._m27[_20782].xyz);
                                    float3 _20821 = ((_20551 + (_6319 * (_20803 * _396._m25.x))) + (_19140 * (_20803 * _396._m25.y))) - _396._m27[_20782].xyz;
                                    float3 _20823 = abs(_20821);
                                    float _20825 = _20823.x;
                                    float _20827 = _20823.y;
                                    bool _20828 = _20825 >= _20827;
                                    bool _20836;
                                    if (_20828)
                                    {
                                        _20836 = _20825 >= _20823.z;
                                    }
                                    else
                                    {
                                        _20836 = _20828;
                                    }
                                    float _25933;
                                    int _25935;
                                    if (_20836)
                                    {
                                        _25935 = (_20821.x > 0.0) ? 0 : 1;
                                        _25933 = _20825;
                                    }
                                    else
                                    {
                                        float _20848 = _20823.z;
                                        bool _20849 = _20827 >= _20848;
                                        int _25936;
                                        if (_20849)
                                        {
                                            _25936 = (_20821.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _25936 = (_20821.z > 0.0) ? 4 : 5;
                                        }
                                        _25935 = _25936;
                                        _25933 = _20849 ? _20827 : _20848;
                                    }
                                    if (_25933 <= 0.0)
                                    {
                                        _25969 = 1.0;
                                        break;
                                    }
                                    float2 _20886 = float2(dot(_20821, _1387[_25935]), dot(_20821, _1396[_25935])) / float2(_25933 * _396._m24.z);
                                    float _20893 = _396._m28[_20782].z + (_396._m28[_20782].w / _25933);
                                    if (_20893 > 1.0)
                                    {
                                        _25969 = 1.0;
                                        break;
                                    }
                                    float2 _20911 = _396._m28[_20782].xy + (float2(float(spvSMod(_25935, 3)), float(_25935 / 3)) * _396._m24.xy);
                                    float2 _21306 = _20911 + (float2(0.5 + (0.5 * _20886.x), 0.5 - (0.5 * _20886.y)) * _396._m24.xy);
                                    float2 _21319 = _396._m22.xy * 0.5;
                                    float4 _21332 = float4(_20911 + _21319, (_20911 + _396._m24.xy) - _21319);
                                    float _25951;
                                    do
                                    {
                                        int _21349 = int(_396._m25.z);
                                        if (_21349 > 0)
                                        {
                                            float2 _21383 = _396._m22.xy * _396._m25.w;
                                            float _21385 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _21393 = 1.0 / float(_21349);
                                            float _25949;
                                            float _25950;
                                            float2 _25952;
                                            _25952 = float2(cos(_21385), sin(_21385));
                                            _25950 = 0.0;
                                            _25949 = 0.0;
                                            for (int _25948 = 0; _25948 < _21349; )
                                            {
                                                float _21404 = (float(_25948) + 0.5) * _21393;
                                                float2 _21408 = _25952 * sqrt(_21404);
                                                float _21411 = 1.0 - (0.5 * _21404);
                                                _25952 = float2((_25952.x * (-0.7373688220977783203125)) - (_25952.y * 0.675490319728851318359375), (_25952.x * 0.675490319728851318359375) + (_25952.y * (-0.7373688220977783203125)));
                                                _25950 += _21411;
                                                _25949 += (_21411 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21306 + (_21408 * _21383), _21332.xy, _21332.zw), _20893).xy, _20893));
                                                _25948++;
                                                continue;
                                            }
                                            _25951 = _25949 / _25950;
                                            break;
                                        }
                                        float _25947;
                                        do
                                        {
                                            int _21497 = int(_396._m22.z);
                                            if (_21497 <= 0)
                                            {
                                                _25947 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21306, _21332.xy, _21332.zw), _20893).xy, _20893);
                                                break;
                                            }
                                            float2 _21520 = (_21306 / _396._m22.xy) + float2(0.5);
                                            float2 _21521 = floor(_21520);
                                            float2 _21526 = _21520 - _21521;
                                            float2 _21529 = _21521 - float2(0.5);
                                            bool _21533 = _21497 == 1;
                                            if (_21533)
                                            {
                                                float2 _21536 = _21526 * 2.0;
                                                _21481[0] = float2(3.0) - _21536;
                                                _21481[1] = float2(1.0) + _21536;
                                                _21482[0] = ((float2(2.0) - _21526) / _21481[0]) - float2(1.0);
                                                _21482[1] = (_21526 / _21481[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _21563 = _21526 * 3.0;
                                                _21481[0] = float2(4.0) - _21563;
                                                _21481[1] = float2(7.0);
                                                _21481[2] = float2(1.0) + _21563;
                                                _21482[0] = ((float2(3.0) - (_21526 * 2.0)) / _21481[0]) - float2(2.0);
                                                _21482[1] = (float2(3.0) + _21526) / _21481[1];
                                                _21482[2] = (_21526 / _21481[2]) + float2(2.0);
                                            }
                                            int _27322 = _21533 ? 2 : 3;
                                            int _25937;
                                            float _25940;
                                            _25940 = 0.0;
                                            _25937 = 0;
                                            float _25946;
                                            for (; _25937 < _27322; _25940 = _25946, _25937++)
                                            {
                                                _25946 = _25940;
                                                for (int _25943 = 0; _25943 < _27322; )
                                                {
                                                    _25946 += ((_21481[_25943].x * _21481[_25937].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_21529 + float2(_21482[_25943].x, _21482[_25937].y)), _21332.xy, _21332.zw), _20893).xy, _20893));
                                                    _25943++;
                                                    continue;
                                                }
                                            }
                                            _25947 = _25940 * (_21533 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _25951 = _25947;
                                        break;
                                    } while(false);
                                    _25969 = _25951;
                                    break;
                                } while(false);
                                if (_25969 <= 0.0)
                                {
                                    _26050 = float3(0.0);
                                    break;
                                }
                                float3 _25971;
                                float3 _25972;
                                _25972 = float3(1.0);
                                _25971 = float3(0.0);
                                float3 _20585;
                                float3 _21701;
                                for (int _25970 = 0; _25970 < 4; _25972 = _21701, _25971 = _20585, _25970++)
                                {
                                    float _21665 = (_3804[_25970] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                                    float _21672 = (-_21665) * _21665;
                                    _21701 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21672 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21672 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21672 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21672 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21672 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21672 * 0.13495276868343353271484375));
                                    float3 _20578 = _20547 + (_19140 * _3804[_25970]);
                                    float _26009;
                                    do
                                    {
                                        if (_20679)
                                        {
                                            float _21761 = _396._m26[_19106].z * fast::max((_396._m15[_19106] * float4(_20578, 1.0)).w, 0.0);
                                            float4 _21785 = _396._m15[_19106] * float4((_20578 + (_6319 * (_21761 * _396._m25.x))) + (_19140 * (_21761 * _396._m25.y)), 1.0);
                                            float _21787 = _21785.w;
                                            if (_21787 <= 0.0)
                                            {
                                                _26009 = 1.0;
                                                break;
                                            }
                                            float3 _21796 = _21785.xyz / float3(_21787);
                                            float _21798 = _21796.x;
                                            bool _21799 = _21798 < 0.0;
                                            bool _21806;
                                            if (!_21799)
                                            {
                                                _21806 = _21798 > 1.0;
                                            }
                                            else
                                            {
                                                _21806 = _21799;
                                            }
                                            bool _21813;
                                            if (!_21806)
                                            {
                                                _21813 = _21796.y < 0.0;
                                            }
                                            else
                                            {
                                                _21813 = _21806;
                                            }
                                            bool _21820;
                                            if (!_21813)
                                            {
                                                _21820 = _21796.y > 1.0;
                                            }
                                            else
                                            {
                                                _21820 = _21813;
                                            }
                                            bool _21827;
                                            if (!_21820)
                                            {
                                                _21827 = _21796.z > 1.0;
                                            }
                                            else
                                            {
                                                _21827 = _21820;
                                            }
                                            if (_21827)
                                            {
                                                _26009 = 1.0;
                                                break;
                                            }
                                            float _21833 = _21796.z;
                                            float2 _22006 = _396._m26[_19106].xy + (_21796.xy * _396._m23.zw);
                                            float2 _22019 = _396._m22.xy * 0.5;
                                            float4 _22032 = float4(_396._m26[_19106].xy + _22019, (_396._m26[_19106].xy + _396._m23.zw) - _22019);
                                            float _26007;
                                            do
                                            {
                                                int _22049 = int(_396._m25.z);
                                                if (_22049 > 0)
                                                {
                                                    float2 _22083 = _396._m22.xy * _396._m25.w;
                                                    float _22085 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _22093 = 1.0 / float(_22049);
                                                    float _26005;
                                                    float _26006;
                                                    float2 _26008;
                                                    _26008 = float2(cos(_22085), sin(_22085));
                                                    _26006 = 0.0;
                                                    _26005 = 0.0;
                                                    for (int _26004 = 0; _26004 < _22049; )
                                                    {
                                                        float _22104 = (float(_26004) + 0.5) * _22093;
                                                        float2 _22108 = _26008 * sqrt(_22104);
                                                        float _22111 = 1.0 - (0.5 * _22104);
                                                        _26008 = float2((_26008.x * (-0.7373688220977783203125)) - (_26008.y * 0.675490319728851318359375), (_26008.x * 0.675490319728851318359375) + (_26008.y * (-0.7373688220977783203125)));
                                                        _26006 += _22111;
                                                        _26005 += (_22111 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22006 + (_22108 * _22083), _22032.xy, _22032.zw), _21833).xy, _21833));
                                                        _26004++;
                                                        continue;
                                                    }
                                                    _26007 = _26005 / _26006;
                                                    break;
                                                }
                                                float _26003;
                                                do
                                                {
                                                    int _22197 = int(_396._m22.z);
                                                    if (_22197 <= 0)
                                                    {
                                                        _26003 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22006, _22032.xy, _22032.zw), _21833).xy, _21833);
                                                        break;
                                                    }
                                                    float2 _22220 = (_22006 / _396._m22.xy) + float2(0.5);
                                                    float2 _22221 = floor(_22220);
                                                    float2 _22226 = _22220 - _22221;
                                                    float2 _22229 = _22221 - float2(0.5);
                                                    bool _22233 = _22197 == 1;
                                                    if (_22233)
                                                    {
                                                        float2 _22236 = _22226 * 2.0;
                                                        _22181[0] = float2(3.0) - _22236;
                                                        _22181[1] = float2(1.0) + _22236;
                                                        _22182[0] = ((float2(2.0) - _22226) / _22181[0]) - float2(1.0);
                                                        _22182[1] = (_22226 / _22181[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _22263 = _22226 * 3.0;
                                                        _22181[0] = float2(4.0) - _22263;
                                                        _22181[1] = float2(7.0);
                                                        _22181[2] = float2(1.0) + _22263;
                                                        _22182[0] = ((float2(3.0) - (_22226 * 2.0)) / _22181[0]) - float2(2.0);
                                                        _22182[1] = (float2(3.0) + _22226) / _22181[1];
                                                        _22182[2] = (_22226 / _22181[2]) + float2(2.0);
                                                    }
                                                    int _27324 = _22233 ? 2 : 3;
                                                    int _25993;
                                                    float _25996;
                                                    _25996 = 0.0;
                                                    _25993 = 0;
                                                    float _26002;
                                                    for (; _25993 < _27324; _25996 = _26002, _25993++)
                                                    {
                                                        _26002 = _25996;
                                                        for (int _25999 = 0; _25999 < _27324; )
                                                        {
                                                            _26002 += ((_22181[_25999].x * _22181[_25993].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_22229 + float2(_22182[_25999].x, _22182[_25993].y)), _22032.xy, _22032.zw), _21833).xy, _21833));
                                                            _25999++;
                                                            continue;
                                                        }
                                                    }
                                                    _26003 = _25996 * (_22233 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _26007 = _26003;
                                                break;
                                            } while(false);
                                            _26009 = _26007;
                                            break;
                                        }
                                        uint _21845 = _19106 - _20676;
                                        if (_21845 >= uint(_396._m21.w))
                                        {
                                            _26009 = 1.0;
                                            break;
                                        }
                                        float _21866 = _396._m27[_21845].w * length(_20578 - _396._m27[_21845].xyz);
                                        float3 _21884 = ((_20578 + (_6319 * (_21866 * _396._m25.x))) + (_19140 * (_21866 * _396._m25.y))) - _396._m27[_21845].xyz;
                                        float3 _21886 = abs(_21884);
                                        float _21888 = _21886.x;
                                        float _21890 = _21886.y;
                                        bool _21891 = _21888 >= _21890;
                                        bool _21899;
                                        if (_21891)
                                        {
                                            _21899 = _21888 >= _21886.z;
                                        }
                                        else
                                        {
                                            _21899 = _21891;
                                        }
                                        float _25973;
                                        int _25975;
                                        if (_21899)
                                        {
                                            _25975 = (_21884.x > 0.0) ? 0 : 1;
                                            _25973 = _21888;
                                        }
                                        else
                                        {
                                            float _21911 = _21886.z;
                                            bool _21912 = _21890 >= _21911;
                                            int _25976;
                                            if (_21912)
                                            {
                                                _25976 = (_21884.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _25976 = (_21884.z > 0.0) ? 4 : 5;
                                            }
                                            _25975 = _25976;
                                            _25973 = _21912 ? _21890 : _21911;
                                        }
                                        if (_25973 <= 0.0)
                                        {
                                            _26009 = 1.0;
                                            break;
                                        }
                                        float2 _21949 = float2(dot(_21884, _1387[_25975]), dot(_21884, _1396[_25975])) / float2(_25973 * _396._m24.z);
                                        float _21956 = _396._m28[_21845].z + (_396._m28[_21845].w / _25973);
                                        if (_21956 > 1.0)
                                        {
                                            _26009 = 1.0;
                                            break;
                                        }
                                        float2 _21974 = _396._m28[_21845].xy + (float2(float(spvSMod(_25975, 3)), float(_25975 / 3)) * _396._m24.xy);
                                        float2 _22369 = _21974 + (float2(0.5 + (0.5 * _21949.x), 0.5 - (0.5 * _21949.y)) * _396._m24.xy);
                                        float2 _22382 = _396._m22.xy * 0.5;
                                        float4 _22395 = float4(_21974 + _22382, (_21974 + _396._m24.xy) - _22382);
                                        float _25991;
                                        do
                                        {
                                            int _22412 = int(_396._m25.z);
                                            if (_22412 > 0)
                                            {
                                                float2 _22446 = _396._m22.xy * _396._m25.w;
                                                float _22448 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _22456 = 1.0 / float(_22412);
                                                float _25989;
                                                float _25990;
                                                float2 _25992;
                                                _25992 = float2(cos(_22448), sin(_22448));
                                                _25990 = 0.0;
                                                _25989 = 0.0;
                                                for (int _25988 = 0; _25988 < _22412; )
                                                {
                                                    float _22467 = (float(_25988) + 0.5) * _22456;
                                                    float2 _22471 = _25992 * sqrt(_22467);
                                                    float _22474 = 1.0 - (0.5 * _22467);
                                                    _25992 = float2((_25992.x * (-0.7373688220977783203125)) - (_25992.y * 0.675490319728851318359375), (_25992.x * 0.675490319728851318359375) + (_25992.y * (-0.7373688220977783203125)));
                                                    _25990 += _22474;
                                                    _25989 += (_22474 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22369 + (_22471 * _22446), _22395.xy, _22395.zw), _21956).xy, _21956));
                                                    _25988++;
                                                    continue;
                                                }
                                                _25991 = _25989 / _25990;
                                                break;
                                            }
                                            float _25987;
                                            do
                                            {
                                                int _22560 = int(_396._m22.z);
                                                if (_22560 <= 0)
                                                {
                                                    _25987 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22369, _22395.xy, _22395.zw), _21956).xy, _21956);
                                                    break;
                                                }
                                                float2 _22583 = (_22369 / _396._m22.xy) + float2(0.5);
                                                float2 _22584 = floor(_22583);
                                                float2 _22589 = _22583 - _22584;
                                                float2 _22592 = _22584 - float2(0.5);
                                                bool _22596 = _22560 == 1;
                                                if (_22596)
                                                {
                                                    float2 _22599 = _22589 * 2.0;
                                                    _22544[0] = float2(3.0) - _22599;
                                                    _22544[1] = float2(1.0) + _22599;
                                                    _22545[0] = ((float2(2.0) - _22589) / _22544[0]) - float2(1.0);
                                                    _22545[1] = (_22589 / _22544[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _22626 = _22589 * 3.0;
                                                    _22544[0] = float2(4.0) - _22626;
                                                    _22544[1] = float2(7.0);
                                                    _22544[2] = float2(1.0) + _22626;
                                                    _22545[0] = ((float2(3.0) - (_22589 * 2.0)) / _22544[0]) - float2(2.0);
                                                    _22545[1] = (float2(3.0) + _22589) / _22544[1];
                                                    _22545[2] = (_22589 / _22544[2]) + float2(2.0);
                                                }
                                                int _27327 = _22596 ? 2 : 3;
                                                int _25977;
                                                float _25980;
                                                _25980 = 0.0;
                                                _25977 = 0;
                                                float _25986;
                                                for (; _25977 < _27327; _25980 = _25986, _25977++)
                                                {
                                                    _25986 = _25980;
                                                    for (int _25983 = 0; _25983 < _27327; )
                                                    {
                                                        _25986 += ((_22544[_25983].x * _22544[_25977].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_22592 + float2(_22545[_25983].x, _22545[_25977].y)), _22395.xy, _22395.zw), _21956).xy, _21956));
                                                        _25983++;
                                                        continue;
                                                    }
                                                }
                                                _25987 = _25980 * (_22596 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _25991 = _25987;
                                            break;
                                        } while(false);
                                        _26009 = _25991;
                                        break;
                                    } while(false);
                                    _20585 = _25971 + ((_25972 - _21701) * _26009);
                                }
                                _26050 = _25971;
                                break;
                            } while(false);
                            _26051 = _26050;
                        }
                        else
                        {
                            float _22728 = (1200.0 / _16010) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _22735 = (-_22728) * _22728;
                            _26051 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_22735 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_22735 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_22735 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_22735 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_22735 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_22735 * 0.13495276868343353271484375));
                        }
                        float _16244 = dot(_6319, _19140);
                        _27080 = _16204 + ((_26051 * _19171) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _16244) * fast::clamp(0.300000011920928955078125 - _16244, 0.0, 1.0)) * _25571) * 2.0));
                    }
                    else
                    {
                        _27080 = _16204;
                    }
                }
                _25787 = _25818;
                _25775 = _25777;
            }
            else
            {
                _25787 = _16097;
                _25775 = _25776;
            }
            float _16271 = fast::clamp(_25568 * mix(_3699._m2.x, _3699._m2.y, _3699._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _16275 = reflect(-_6308, _25570);
            bool _22781 = _396._m29.x > 0.5;
            float3 _25757;
            float3 _25764;
            if (_22781)
            {
                float _22855 = (_396._m29.z * _25570.x) - (_396._m29.w * _25570.z);
                float _22868 = (_396._m29.w * _25570.x) + (_396._m29.z * _25570.z);
                float _22886 = 1.09254801273345947265625 * _22855;
                spvUnsafeArray<float, 9> _23428 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25570.y, 0.48860299587249755859375 * _22868, 0.48860299587249755859375 * _22855, _22886 * _25570.y, (1.09254801273345947265625 * _25570.y) * _22868, 0.3153919875621795654296875 * (((3.0 * _22868) * _22868) - 1.0), _22886 * _22868, 0.546274006366729736328125 * ((_22855 * _22855) - (_25570.y * _25570.y)) });
                spvUnsafeArray<float, 9> _22800 = _23428;
                float3 _25742;
                _25742 = float3(0.0);
                for (int _25741 = 0; _25741 < 9; )
                {
                    _25742 += (_2416.read(uint2((int2(496, 256) + int2(_25741, 0))), 0).xyz * _22800[_25741]);
                    _25741++;
                    continue;
                }
                float _22981 = _16275.x;
                float _22986 = _16275.z;
                float2 _23018 = float2((precise::atan2((_396._m29.z * _22981) - (_396._m29.w * _22986), -((_396._m29.w * _22981) + (_396._m29.z * _22986))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_16275.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _22950 = _16271 * 5.0;
                int _22953 = min(int(_22950), 4);
                float2 _23039 = (_23018 * float2(_2478[_22953].zw)) - float2(0.5);
                float2 _23041 = floor(_23039);
                float2 _23044 = _23039 - _23041;
                int _23047 = int(_23041.x);
                int _23050 = int(_23041.y);
                int _25743;
                if (_23047 < 0)
                {
                    _25743 = _23047 + _2478[_22953].z;
                }
                else
                {
                    _25743 = _23047;
                }
                int _25744;
                if (_25743 >= _2478[_22953].z)
                {
                    _25744 = _25743 - _2478[_22953].z;
                }
                else
                {
                    _25744 = _25743;
                }
                int _23070 = _25744 + 1;
                int _27328 = (_23070 == _2478[_22953].z) ? 0 : _23070;
                int _23085 = min((_23050 + 1), (_2478[_22953].w - 1));
                int _23087 = max(_23050, 0);
                float3 _23140 = float3(_23044.x);
                int _22960 = _22953 + 1;
                float2 _23172 = (_23018 * float2(_2478[_22960].zw)) - float2(0.5);
                float2 _23174 = floor(_23172);
                float2 _23177 = _23172 - _23174;
                int _23180 = int(_23174.x);
                int _23183 = int(_23174.y);
                int _25750;
                if (_23180 < 0)
                {
                    _25750 = _23180 + _2478[_22960].z;
                }
                else
                {
                    _25750 = _23180;
                }
                int _25751;
                if (_25750 >= _2478[_22960].z)
                {
                    _25751 = _25750 - _2478[_22960].z;
                }
                else
                {
                    _25751 = _25750;
                }
                int _23203 = _25751 + 1;
                int _27329 = (_23203 == _2478[_22960].z) ? 0 : _23203;
                int _23218 = min((_23183 + 1), (_2478[_22960].w - 1));
                int _23220 = max(_23183, 0);
                float3 _23273 = float3(_23177.x);
                float3 _22975 = mix(mix(mix(_2416.read(uint2((_2478[_22953].xy + int2(_25744, _23087))), 0).xyz, _2416.read(uint2((_2478[_22953].xy + int2(_27328, _23087))), 0).xyz, _23140), mix(_2416.read(uint2((_2478[_22953].xy + int2(_25744, _23085))), 0).xyz, _2416.read(uint2((_2478[_22953].xy + int2(_27328, _23085))), 0).xyz, _23140), float3(_23044.y)), mix(mix(_2416.read(uint2((_2478[_22960].xy + int2(_25751, _23220))), 0).xyz, _2416.read(uint2((_2478[_22960].xy + int2(_27329, _23220))), 0).xyz, _23273), mix(_2416.read(uint2((_2478[_22960].xy + int2(_25751, _23218))), 0).xyz, _2416.read(uint2((_2478[_22960].xy + int2(_27329, _23218))), 0).xyz, _23273), float3(_23177.y)), float3(_22950 - float(_22953))) * _396._m29.y;
                _25764 = _22975;
                _25757 = fast::max(_25742, float3(0.0)) * _396._m29.y;
            }
            else
            {
                float3 _23301 = mix(_396._m9.xyz, _396._m8.xyz, float3((_25570.y * 0.5) + 0.5)) * _396._m8.w;
                _25764 = mix(mix(_396._m9.xyz, _396._m8.xyz, float3((_16275.y * 0.5) + 0.5)) * _396._m8.w, _23301, float3(_16271));
                _25757 = _23301;
            }
            float2 _25765;
            if (_22781)
            {
                _25765 = _2522.sample(_2524, (((float2(_15956, _16271) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _23362 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _16271) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _23364 = _23362.x;
                _25765 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_23364 * _23364, exp2((-9.27999973297119140625) * _15956)) * _23364) + _23362.y)) + _23362.zw;
            }
            float3 _16292 = (_15964 * _25765.x) + float3(_25765.y);
            float3 _16310 = _25787 + ((_16292 * _25764) * _25567);
            _26595 = _16310;
            _26419 = ((_25509 * (1.0 - _25569)) * ((_25775 * (float3(1.0) - _15964)) + (((float3(1.0) - _16292) * _25757) * _25567))) + _16310;
        }
        _26577 = _26595;
        _26415 = _26419;
    }
    float4 _6704 = _6699.sample(_2418, _5974);
    float _6725 = -length(_6307);
    float _26573;
    if (_396._m9.w != 0.0)
    {
        float _6749 = _396._m9.w * (in.m_3456 - _396._m6.xyz).y;
        float _26570;
        if (abs(_6749) < 9.9999997473787516355514526367188e-05)
        {
            _26570 = 1.0 - (0.5 * _6749);
        }
        else
        {
            _26570 = (1.0 - exp(fast::min(-_6749, 60.0))) / _6749;
        }
        _26573 = 1.0 - exp((_6725 * (_396._m7.w * exp(fast::min((-_396._m9.w) * (_396._m6.y - _396._m6.w), 30.0)))) * _26570);
    }
    else
    {
        _26573 = 1.0 - exp(_6725 * _396._m7.w);
    }
    float3 _6799 = mix(mix(_26415, _25509, float3(_2767._m1.y)) + (((_2767._m5.xyz * _6704.xyz) * (float3(1.0) + in.m_6321.yzw)) * in.m_6614.z), _396._m7.xyz, float3(_26573));
    float3 _26601;
    if (_396._m33.w > 0.5)
    {
        _26601 = _6799 / (float3(1.0) + _6799);
    }
    else
    {
        _26601 = _6799;
    }
    bool _6813 = _3699._m1.w > 0.5;
    bool _6819;
    if (_6813)
    {
        _6819 = _396._m33.w < 0.5;
    }
    else
    {
        _6819 = _6813;
    }
    float _26602;
    if (_6819)
    {
        _26602 = (-1.0) - fast::max(dot(_26577 * (1.0 - _26573), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _26602 = ((in.m_5993.w * _2767._m0.w) * _24405.w) * in.m_6013.w;
    }
    out.m_6836 = float4(_26601, _26602);
    float2 _26846;
    do
    {
        if (in.m_6846.w <= 0.0)
        {
            _26846 = float2(0.0);
            break;
        }
        _26846 = ((in.m_6846.xy / float2(in.m_6846.w)) - (in.m_6845.xy / float2(in.m_6845.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6844 = _26846;
    return out;
}

