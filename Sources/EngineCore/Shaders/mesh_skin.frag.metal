// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 53195c2312bdd414
// glsl-fnv1a64: 89e3300a019dae6b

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

constant float3 _24417 = {};
constant float2 _24455 = {};
constant float4 _24470 = {};
constant float _27266 = {};

constant spvUnsafeArray<float3, 4> _1070 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1387 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1396 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2478 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3804 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6817 [[color(0)]];
    float2 m_6825 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3456 [[user(locn0)]];
    float3 m_2836 [[user(locn1)]];
    float2 m_5397 [[user(locn2)]];
    float4 m_5993 [[user(locn3)]];
    float3 m_2870 [[user(locn4)]];
    float4 m_6312 [[user(locn5)]];
    float4 m_6826 [[user(locn6)]];
    float4 m_6827 [[user(locn7)]];
    float4 m_2841 [[user(locn8)]];
    float3 m_2976 [[user(locn11)]];
    float3 m_2978 [[user(locn12)]];
    float3 m_2980 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2765& _2767 [[buffer(2)]], constant _3447& _3449 [[buffer(3)]], constant _3481& _3483 [[buffer(4)]], constant _3489& _3491 [[buffer(5)]], constant _3582& _3584 [[buffer(6)]], constant _3603& _3605 [[buffer(7)]], constant _394& _396 [[buffer(15)]], constant _3697& _3699 [[buffer(16)]], const device _1589& _1591 [[buffer(22)]], const device _1851& _1853 [[buffer(24)]], texture2d<float> _416 [[texture(0)]], texture2d<float> _5984 [[texture(1)]], texture2d<float> _6391 [[texture(2)]], texture2d<float> _3232 [[texture(3)]], texture2d<float> _6075 [[texture(4)]], texture2d<float> _6683 [[texture(5)]], texture2d<float> _2416 [[texture(6)]], texture2d<float> _2522 [[texture(7)]], sampler _416Smplr [[sampler(0)]], sampler _2418 [[sampler(1)]], sampler _2524 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5974 = float2(dot(_2767._m2.xy, in.m_5397) + _2767._m2.z, dot(_2767._m3.xy, in.m_5397) + _2767._m3.z);
    bool _5978 = _2767._m7.x > 0.0;
    float4 _24386;
    float3 _24404;
    float3 _24424;
    float2 _24443;
    float4 _24462;
    float2 _24487;
    float4 _24507;
    float2 _24534;
    float4 _24556;
    if (_5978)
    {
        float3 _6987 = fast::normalize(transpose(float3x3(in.m_2976, in.m_2978, in.m_2980)) * fast::normalize(in.m_2836));
        float3 _6993 = fast::max(abs(_6987) - float3(0.5), float3(0.0));
        float3 _6996 = _6993 * _6993;
        float3 _7008 = _6996 / float3(fast::max((_6996.x + _6996.y) + _6996.z, 9.9999999392252902907785028219223e-09));
        float3 _7011 = in.m_2870 * _2767._m7.x;
        float3 _7013 = dfdx(in.m_2870);
        float3 _7015 = _7013 * _2767._m7.x;
        float3 _7017 = dfdy(in.m_2870);
        float3 _7019 = _7017 * _2767._m7.x;
        bool _7078 = (_2767._m7.y > 0.5) && (_2767._m7.y < 1.5);
        float2 _24374;
        if (_7078)
        {
            _24374 = _7011.yz;
        }
        else
        {
            _24374 = float2(_7011.z, -_7011.y);
        }
        float2 _7027 = _24374 + _2767._m7.zw;
        bool _7095 = _2767._m7.y > 1.5;
        float2 _24375;
        if (_7095)
        {
            _24375 = _7011.zx;
        }
        else
        {
            _24375 = _7011.xz;
        }
        float2 _7032 = _24375 + _2767._m7.zw;
        float2 _24376;
        if (_7078)
        {
            _24376 = _7011.yx;
        }
        else
        {
            _24376 = float2(_7011.x, -_7011.y);
        }
        float2 _7037 = _24376 + _2767._m7.zw;
        float2 _24377;
        if (_7078)
        {
            _24377 = _7015.yz;
        }
        else
        {
            _24377 = float2(_7015.z, -_7015.y);
        }
        float2 _24378;
        if (_7078)
        {
            _24378 = _7019.yz;
        }
        else
        {
            _24378 = float2(_7019.z, -_7019.y);
        }
        float4 _7048 = float4(_24377, _24378);
        float2 _24379;
        if (_7095)
        {
            _24379 = _7015.zx;
        }
        else
        {
            _24379 = _7015.xz;
        }
        float2 _24380;
        if (_7095)
        {
            _24380 = _7019.zx;
        }
        else
        {
            _24380 = _7019.xz;
        }
        float4 _7059 = float4(_24379, _24380);
        float2 _24381;
        if (_7078)
        {
            _24381 = _7015.yx;
        }
        else
        {
            _24381 = float2(_7015.x, -_7015.y);
        }
        float2 _24382;
        if (_7078)
        {
            _24382 = _7019.yx;
        }
        else
        {
            _24382 = float2(_7019.x, -_7019.y);
        }
        float4 _7070 = float4(_24381, _24382);
        float _7234 = _7008.x;
        float4 _24383;
        if (_7234 > 0.0)
        {
            _24383 = _5984.sample(_2418, _7027, gradient2d(_7048.xy, _7048.zw)) * _7234;
        }
        else
        {
            _24383 = float4(0.0);
        }
        float _7253 = _7008.y;
        float4 _24384;
        if (_7253 > 0.0)
        {
            _24384 = _24383 + (_5984.sample(_2418, _7032, gradient2d(_7059.xy, _7059.zw)) * _7253);
        }
        else
        {
            _24384 = _24383;
        }
        float _7272 = _7008.z;
        float4 _24385;
        if (_7272 > 0.0)
        {
            _24385 = _24384 + (_5984.sample(_2418, _7037, gradient2d(_7070.xy, _7070.zw)) * _7272);
        }
        else
        {
            _24385 = _24384;
        }
        _24556 = _7070;
        _24534 = _7037;
        _24507 = _7059;
        _24487 = _7032;
        _24462 = _7048;
        _24443 = _7027;
        _24424 = _7008;
        _24404 = _6987;
        _24386 = _24385;
    }
    else
    {
        _24556 = _24470;
        _24534 = _24455;
        _24507 = _24470;
        _24487 = _24455;
        _24462 = _24470;
        _24443 = _24455;
        _24424 = _24417;
        _24404 = _24417;
        _24386 = _5984.sample(_2418, _5974);
    }
    float3 _6002 = (in.m_5993.xyz * _2767._m0.xyz) * _24386.xyz;
    float3 _24389;
    if (_2767._m1.x > 0.5)
    {
        float2 _6023 = floor(in.m_3456.xz * float2(0.5));
        _24389 = _6002 * ((mod(abs(_6023.x + _6023.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24389 = _6002;
    }
    float3 _24761;
    float _25350;
    float2 _25424;
    if (_2767._m3.w > 0.5)
    {
        float3 _7349;
        float2 _7356;
        float _24387;
        do
        {
            float3 _7320 = float4(_2767._m2.w, _2767._m3.w, 0.0, 0.0).xyy;
            float3 _7323 = floor(_7320 * float3(1.52587890625e-05));
            float3 _7328 = _7320 - (_7323 * 65536.0);
            float3 _7331 = floor(_7328 * float3(0.00390625));
            float3 _7339 = _7328 - (_7331 * 256.0);
            _7349 = (float3(_7339.x, _7331.x, _7323.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _7356 = float2(_7339.y, _7331.y) * float2(0.0039215688593685626983642578125);
            float _7359 = _7323.y - 128.0;
            float _7365 = floor(_7359 * 0.03125) * 0.3333333432674407958984375;
            float3 _7371 = fast::normalize(in.m_2836);
            float _7375 = dot(_7371, in.m_2841.xyz);
            float _7387 = (_7375 / fast::max(length(in.m_2841.xyz - (_7371 * _7375)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _7387) < (-2.0))
            {
                _24387 = 0.0;
                break;
            }
            float3 _7395 = in.m_2870 * (4.0 * exp2(mod(_7359, 32.0) * 0.3333333432674407958984375));
            float3 _7439 = floor(_7395);
            float3 _7442 = _7395 - _7439;
            float3 _7450 = (_7442 * _7442) * (float3(3.0) - (_7442 * 2.0));
            uint3 _7517 = uint3(int3(_7439));
            uint _7530 = (((_7517.x * 1597334677u) ^ (_7517.y * 3812015801u)) ^ (_7517.z * 2798796415u)) * 1597334677u;
            uint3 _7545 = uint3(int3(_7439 + float3(1.0, 0.0, 0.0)));
            uint _7558 = (((_7545.x * 1597334677u) ^ (_7545.y * 3812015801u)) ^ (_7545.z * 2798796415u)) * 1597334677u;
            float _7459 = _7450.x;
            uint3 _7573 = uint3(int3(_7439 + float3(0.0, 1.0, 0.0)));
            uint _7586 = (((_7573.x * 1597334677u) ^ (_7573.y * 3812015801u)) ^ (_7573.z * 2798796415u)) * 1597334677u;
            uint3 _7601 = uint3(int3(_7439 + float3(1.0, 1.0, 0.0)));
            uint _7614 = (((_7601.x * 1597334677u) ^ (_7601.y * 3812015801u)) ^ (_7601.z * 2798796415u)) * 1597334677u;
            float _7475 = _7450.y;
            uint3 _7629 = uint3(int3(_7439 + float3(0.0, 0.0, 1.0)));
            uint _7642 = (((_7629.x * 1597334677u) ^ (_7629.y * 3812015801u)) ^ (_7629.z * 2798796415u)) * 1597334677u;
            uint3 _7657 = uint3(int3(_7439 + float3(1.0, 0.0, 1.0)));
            uint _7670 = (((_7657.x * 1597334677u) ^ (_7657.y * 3812015801u)) ^ (_7657.z * 2798796415u)) * 1597334677u;
            uint3 _7685 = uint3(int3(_7439 + float3(0.0, 1.0, 1.0)));
            uint _7698 = (((_7685.x * 1597334677u) ^ (_7685.y * 3812015801u)) ^ (_7685.z * 2798796415u)) * 1597334677u;
            uint3 _7713 = uint3(int3(_7439 + float3(1.0)));
            uint _7726 = (((_7713.x * 1597334677u) ^ (_7713.y * 3812015801u)) ^ (_7713.z * 2798796415u)) * 1597334677u;
            float3 _7401 = (_7395 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7752 = floor(_7401);
            float3 _7755 = _7401 - _7752;
            float3 _7763 = (_7755 * _7755) * (float3(3.0) - (_7755 * 2.0));
            uint3 _7830 = uint3(int3(_7752));
            uint _7843 = (((_7830.x * 1597334677u) ^ (_7830.y * 3812015801u)) ^ (_7830.z * 2798796415u)) * 1597334677u;
            uint3 _7858 = uint3(int3(_7752 + float3(1.0, 0.0, 0.0)));
            uint _7871 = (((_7858.x * 1597334677u) ^ (_7858.y * 3812015801u)) ^ (_7858.z * 2798796415u)) * 1597334677u;
            float _7772 = _7763.x;
            uint3 _7886 = uint3(int3(_7752 + float3(0.0, 1.0, 0.0)));
            uint _7899 = (((_7886.x * 1597334677u) ^ (_7886.y * 3812015801u)) ^ (_7886.z * 2798796415u)) * 1597334677u;
            uint3 _7914 = uint3(int3(_7752 + float3(1.0, 1.0, 0.0)));
            uint _7927 = (((_7914.x * 1597334677u) ^ (_7914.y * 3812015801u)) ^ (_7914.z * 2798796415u)) * 1597334677u;
            float _7788 = _7763.y;
            uint3 _7942 = uint3(int3(_7752 + float3(0.0, 0.0, 1.0)));
            uint _7955 = (((_7942.x * 1597334677u) ^ (_7942.y * 3812015801u)) ^ (_7942.z * 2798796415u)) * 1597334677u;
            uint3 _7970 = uint3(int3(_7752 + float3(1.0, 0.0, 1.0)));
            uint _7983 = (((_7970.x * 1597334677u) ^ (_7970.y * 3812015801u)) ^ (_7970.z * 2798796415u)) * 1597334677u;
            uint3 _7998 = uint3(int3(_7752 + float3(0.0, 1.0, 1.0)));
            uint _8011 = (((_7998.x * 1597334677u) ^ (_7998.y * 3812015801u)) ^ (_7998.z * 2798796415u)) * 1597334677u;
            uint3 _8026 = uint3(int3(_7752 + float3(1.0)));
            uint _8039 = (((_8026.x * 1597334677u) ^ (_8026.y * 3812015801u)) ^ (_8026.z * 2798796415u)) * 1597334677u;
            float _7406 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _7365);
            float _7410 = ((mix(mix(mix(float((_7530 ^ (_7530 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7558 ^ (_7558 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7459), mix(float((_7586 ^ (_7586 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7614 ^ (_7614 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7459), _7475), mix(mix(float((_7642 ^ (_7642 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7670 ^ (_7670 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7459), mix(float((_7698 ^ (_7698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7726 ^ (_7726 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7459), _7475), _7450.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7843 ^ (_7843 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7871 ^ (_7871 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7772), mix(float((_7899 ^ (_7899 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7927 ^ (_7927 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7772), _7788), mix(mix(float((_7955 ^ (_7955 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7983 ^ (_7983 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7772), mix(float((_8011 ^ (_8011 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8039 ^ (_8039 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7772), _7788), _7763.z) * 0.3499999940395355224609375)) - 0.5;
            _24387 = smoothstep(-_7406, _7406, (_7387 + (-24.450000762939453125)) + (_7410 * mix(0.800000011920928955078125, 2.2000000476837158203125, _7365)));
            break;
        } while(false);
        _25424 = _7356;
        _25350 = _24387;
        _24761 = mix(_24389, (in.m_5993.xyz * _7349) * mix(float3(1.0), _24386.xyz * 2.0, float3(0.5)), float3(_24387));
    }
    else
    {
        _25424 = float2(0.0);
        _25350 = 0.0;
        _24761 = _24389;
    }
    float3 _6065 = fast::normalize(in.m_2836);
    bool _6069 = _2767._m6.w < (-0.5);
    float3 _24393;
    float3 _24401;
    float4 _25233;
    if (_6069)
    {
        float4 _6080 = _6075.sample(_2418, in.m_5397);
        float3 _6090 = in.m_2841.xyz - (_6065 * dot(_6065, in.m_2841.xyz));
        float3 _24392;
        if (dot(_6090, _6090) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6098 = fast::normalize(_6090);
            _24392 = fast::normalize(((_6098 * ((_6080.x * 2.0) - 1.0)) + ((cross(_6065, _6098) * ((in.m_2841.w < 0.0) ? (-1.0) : 1.0)) * ((_6080.y * 2.0) - 1.0))) + (_6065 * ((_6080.z * 2.0) - 1.0)));
        }
        else
        {
            _24392 = _6065;
        }
        float3 _24419;
        if (_5978)
        {
            _24419 = fast::normalize(transpose(float3x3(in.m_2976, in.m_2978, in.m_2980)) * _24392);
        }
        else
        {
            _24419 = _24404;
        }
        _25233 = _6080;
        _24401 = _24419;
        _24393 = _24392;
    }
    else
    {
        _25233 = float4(0.5, 0.5, 1.0, 1.0);
        _24401 = _24404;
        _24393 = _6065;
    }
    bool _6154 = _2767._m6.y > 0.5;
    float3 _24579;
    if (_6154 && _5978)
    {
        bool _8086 = (_2767._m7.y > 0.5) && (_2767._m7.y < 1.5);
        float3 _8089 = sign(_24401 + float3(9.9999999747524270787835121154785e-07));
        float3 _24525;
        if (_24424.x > 0.0)
        {
            bool3 _8095 = bool3(_8086);
            float3 _8096 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8095);
            float3 _8099 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8095);
            float3 _8104 = float3(_8089.x, 0.0, 0.0);
            float4 _8217 = _3232.sample(_2418, _24443, gradient2d(_24462.xy, _24462.zw));
            float3 _24475;
            if (_2767._m6.z > 0.5)
            {
                float2 _24474;
                if (_2767._m6.z > 1.5)
                {
                    _24474 = _8217.xw;
                }
                else
                {
                    _24474 = _8217.xy;
                }
                float2 _8279 = (_24474 * 2.0) - float2(1.0);
                _24475 = float3(_8279, sqrt(fast::clamp(1.0 - dot(_8279, _8279), 0.0, 1.0)));
            }
            else
            {
                _24475 = (_8217.xyz * 2.0) - float3(1.0);
            }
            float2 _8301 = _24475.xy * _2767._m4.z;
            float3 _23570 = _24475;
            _23570.x = _8301.x;
            _23570.y = _8301.y;
            float3 _8229 = float3(dot(_24401, _8096), dot(_24401, _8099), dot(_24401, _8104)) + float3(0.0, 0.0, 1.0);
            float3 _8231 = _23570 * float3(-1.0, -1.0, 1.0);
            float3 _8242 = ((_8229 * dot(_8229, _8231)) / float3(_8229.z)) - _8231;
            _24525 = (((_8096 * _8242.x) + (_8099 * _8242.y)) + (_8104 * _8242.z)) * _24424.x;
        }
        else
        {
            _24525 = float3(0.0);
        }
        float3 _24574;
        if (_24424.y > 0.0)
        {
            bool3 _8120 = bool3(_2767._m7.y > 1.5);
            float3 _8121 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8120);
            float3 _8125 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8120);
            float3 _8130 = float3(0.0, _8089.y, 0.0);
            float4 _8322 = _3232.sample(_2418, _24487, gradient2d(_24507.xy, _24507.zw));
            float3 _24519;
            if (_2767._m6.z > 0.5)
            {
                float2 _24518;
                if (_2767._m6.z > 1.5)
                {
                    _24518 = _8322.xw;
                }
                else
                {
                    _24518 = _8322.xy;
                }
                float2 _8384 = (_24518 * 2.0) - float2(1.0);
                _24519 = float3(_8384, sqrt(fast::clamp(1.0 - dot(_8384, _8384), 0.0, 1.0)));
            }
            else
            {
                _24519 = (_8322.xyz * 2.0) - float3(1.0);
            }
            float2 _8406 = _24519.xy * _2767._m4.z;
            float3 _23581 = _24519;
            _23581.x = _8406.x;
            _23581.y = _8406.y;
            float3 _8334 = float3(dot(_24401, _8121), dot(_24401, _8125), dot(_24401, _8130)) + float3(0.0, 0.0, 1.0);
            float3 _8336 = _23581 * float3(-1.0, -1.0, 1.0);
            float3 _8347 = ((_8334 * dot(_8334, _8336)) / float3(_8334.z)) - _8336;
            _24574 = _24525 + ((((_8121 * _8347.x) + (_8125 * _8347.y)) + (_8130 * _8347.z)) * _24424.y);
        }
        else
        {
            _24574 = _24525;
        }
        float3 _24575;
        if (_24424.z > 0.0)
        {
            bool3 _8145 = bool3(_8086);
            float3 _8146 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8145);
            float3 _8149 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8145);
            float3 _8154 = float3(0.0, 0.0, _8089.z);
            float4 _8427 = _3232.sample(_2418, _24534, gradient2d(_24556.xy, _24556.zw));
            float3 _24568;
            if (_2767._m6.z > 0.5)
            {
                float2 _24567;
                if (_2767._m6.z > 1.5)
                {
                    _24567 = _8427.xw;
                }
                else
                {
                    _24567 = _8427.xy;
                }
                float2 _8489 = (_24567 * 2.0) - float2(1.0);
                _24568 = float3(_8489, sqrt(fast::clamp(1.0 - dot(_8489, _8489), 0.0, 1.0)));
            }
            else
            {
                _24568 = (_8427.xyz * 2.0) - float3(1.0);
            }
            float2 _8511 = _24568.xy * _2767._m4.z;
            float3 _23592 = _24568;
            _23592.x = _8511.x;
            _23592.y = _8511.y;
            float3 _8439 = float3(dot(_24401, _8146), dot(_24401, _8149), dot(_24401, _8154)) + float3(0.0, 0.0, 1.0);
            float3 _8441 = _23592 * float3(-1.0, -1.0, 1.0);
            float3 _8452 = ((_8439 * dot(_8439, _8441)) / float3(_8439.z)) - _8441;
            _24575 = _24574 + ((((_8146 * _8452.x) + (_8149 * _8452.y)) + (_8154 * _8452.z)) * _24424.z);
        }
        else
        {
            _24575 = _24574;
        }
        float3 _8175 = cross(in.m_2976, in.m_2978);
        _24579 = fast::normalize((float3x3(cross(in.m_2978, in.m_2980), cross(in.m_2980, in.m_2976), _8175) * _24575) * ((dot(_8175, in.m_2980) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24580;
        if (_6154)
        {
            float3 _6175 = in.m_2841.xyz - (_24393 * dot(_24393, in.m_2841.xyz));
            float3 _24581;
            if (dot(_6175, _6175) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6183 = fast::normalize(_6175);
                float4 _6198 = _3232.sample(_2418, _5974);
                float3 _24396;
                if (_2767._m6.z > 0.5)
                {
                    float2 _24395;
                    if (_2767._m6.z > 1.5)
                    {
                        _24395 = _6198.xw;
                    }
                    else
                    {
                        _24395 = _6198.xy;
                    }
                    float2 _6219 = (_24395 * 2.0) - float2(1.0);
                    _24396 = float3(_6219, sqrt(fast::clamp(1.0 - dot(_6219, _6219), 0.0, 1.0)));
                }
                else
                {
                    _24396 = (_6198.xyz * 2.0) - float3(1.0);
                }
                float2 _6241 = _24396.xy * _2767._m4.z;
                _24581 = fast::normalize(((_6183 * _6241.x) + ((cross(_24393, _6183) * ((in.m_2841.w < 0.0) ? (-1.0) : 1.0)) * _6241.y)) + (_24393 * _24396.z));
            }
            else
            {
                _24581 = _24393;
            }
            _24580 = _24581;
        }
        else
        {
            _24580 = _24393;
        }
        _24579 = _24580;
    }
    bool _6264 = _2767._m5.w > 0.5;
    float _24576;
    if (_6264)
    {
        _24576 = fast::clamp(_2767._m1.z, 0.0, 1.0);
    }
    else
    {
        _24576 = 0.0;
    }
    bool _6280;
    if (_6264)
    {
        _6280 = !gl_FrontFacing;
    }
    else
    {
        _6280 = _6264;
    }
    float3 _24691;
    if (_6280 && (_24576 <= 0.0))
    {
        _24691 = -_24579;
    }
    else
    {
        _24691 = _24579;
    }
    float3 _6292 = fast::normalize(_396._m4.xyz);
    float3 _6298 = _396._m6.xyz - in.m_3456;
    float3 _6299 = fast::normalize(_6298);
    float3 _6304 = fast::normalize(_6292 + _6299);
    float3 _6310 = _6065 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6315 = in.m_6312.x > 0.5;
    float3 _25490;
    float _25533;
    if ((_396._m5.w > 0.5) && _6315)
    {
        float _8553;
        float _24659;
        float3 _24660;
        do
        {
            int _8545 = int(_396._m21.x);
            _8553 = dot(_396._m20.xyz, in.m_3456) + _396._m20.w;
            int _24582;
            _24582 = 0;
            for (;;)
            {
                bool _8559 = _24582 < (_8545 - 1);
                bool _8567;
                if (_8559)
                {
                    _8567 = _8553 > _396._m16[_24582];
                }
                else
                {
                    _8567 = _8559;
                }
                if (_8567)
                {
                    _24582++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8553 > _396._m16[_24582])
            {
                _24660 = float3(1.0);
                _24659 = 1.0;
                break;
            }
            float _8688;
            bool _8689;
            float _8585 = dot(_6310, _6292);
            float _8591 = sqrt(fast::max(1.0 - (_8585 * _8585), 0.0));
            float _24584;
            do
            {
                _8688 = _396._m25.z;
                _8689 = _8688 <= 0.0;
                if (_8689)
                {
                    _24584 = _396._m22.z;
                    break;
                }
                _24584 = fast::max(_396._m25.w * (length(float3(_396._m14[_24582][0].x, _396._m14[_24582][1].x, _396._m14[_24582][2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                break;
            } while(false);
            float _24602;
            do
            {
                float4 _8746 = _396._m14[_24582] * float4(in.m_3456 + (_6310 * (_396._m18[_24582] * (1.0 + (_24584 * _8591)))), 1.0);
                float _8749 = _8746.x;
                bool _8750 = _8749 < 0.0;
                bool _8757;
                if (!_8750)
                {
                    _8757 = _8749 > 1.0;
                }
                else
                {
                    _8757 = _8750;
                }
                bool _8764;
                if (!_8757)
                {
                    _8764 = _8746.y < 0.0;
                }
                else
                {
                    _8764 = _8757;
                }
                bool _8771;
                if (!_8764)
                {
                    _8771 = _8746.y > 1.0;
                }
                else
                {
                    _8771 = _8764;
                }
                if (_8771)
                {
                    _24602 = 1.0;
                    break;
                }
                float2 _8784 = float2(float(_24582 & 1), float(_24582 >> 1)) * _396._m23.xy;
                float _8791 = fast::min(_8746.z, 1.0) - _396._m19[_24582];
                float2 _8814 = _8784 + (_8746.xy * _396._m23.xy);
                float2 _8827 = _396._m22.xy * 0.5;
                float4 _8840 = float4(_8784 + _8827, (_8784 + _396._m23.xy) - _8827);
                float _24600;
                do
                {
                    int _8857 = int(_8688);
                    if (_8857 > 0)
                    {
                        float2 _8891 = _396._m22.xy * _24584;
                        float _8893 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8901 = 1.0 / float(_8857);
                        float _24598;
                        float _24599;
                        float2 _24601;
                        _24601 = float2(cos(_8893), sin(_8893));
                        _24599 = 0.0;
                        _24598 = 0.0;
                        for (int _24597 = 0; _24597 < _8857; )
                        {
                            float _8912 = (float(_24597) + 0.5) * _8901;
                            float _8919 = 1.0 - (0.5 * _8912);
                            float2 _8929 = fast::clamp(_8814 + ((_24601 * sqrt(_8912)) * _8891), _8840.xy, _8840.zw);
                            _24601 = float2((_24601.x * (-0.7373688220977783203125)) - (_24601.y * 0.675490319728851318359375), (_24601.x * 0.675490319728851318359375) + (_24601.y * (-0.7373688220977783203125)));
                            _24599 += _8919;
                            _24598 += (_8919 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_8929, _8791).xy, _8791));
                            _24597++;
                            continue;
                        }
                        _24600 = _24598 / _24599;
                        break;
                    }
                    float _24596;
                    do
                    {
                        int _9005 = int(_396._m22.z);
                        if (_9005 <= 0)
                        {
                            _24596 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_8814, _8840.xy, _8840.zw), _8791).xy, _8791);
                            break;
                        }
                        float2 _9028 = (_8814 / _396._m22.xy) + float2(0.5);
                        float2 _9029 = floor(_9028);
                        float2 _9034 = _9028 - _9029;
                        float2 _9037 = _9029 - float2(0.5);
                        bool _9041 = _9005 == 1;
                        spvUnsafeArray<float2, 3> _8989;
                        spvUnsafeArray<float2, 3> _8990;
                        if (_9041)
                        {
                            float2 _9044 = _9034 * 2.0;
                            _8989[0] = float2(3.0) - _9044;
                            _8989[1] = float2(1.0) + _9044;
                            _8990[0] = ((float2(2.0) - _9034) / _8989[0]) - float2(1.0);
                            _8990[1] = (_9034 / _8989[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9071 = _9034 * 3.0;
                            _8989[0] = float2(4.0) - _9071;
                            _8989[1] = float2(7.0);
                            _8989[2] = float2(1.0) + _9071;
                            _8990[0] = ((float2(3.0) - (_9034 * 2.0)) / _8989[0]) - float2(2.0);
                            _8990[1] = (float2(3.0) + _9034) / _8989[1];
                            _8990[2] = (_9034 / _8989[2]) + float2(2.0);
                        }
                        int _27277 = _9041 ? 2 : 3;
                        int _24586;
                        float _24589;
                        _24589 = 0.0;
                        _24586 = 0;
                        float _24595;
                        for (; _24586 < _27277; _24589 = _24595, _24586++)
                        {
                            _24595 = _24589;
                            for (int _24592 = 0; _24592 < _27277; )
                            {
                                float2 _9133 = fast::clamp(_396._m22.xy * (_9037 + float2(_8990[_24592].x, _8990[_24586].y)), _8840.xy, _8840.zw);
                                _24595 += ((_8989[_24592].x * _8989[_24586].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9133, _8791).xy, _8791));
                                _24592++;
                                continue;
                            }
                        }
                        _24596 = _24589 * (_9041 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24600 = _24596;
                    break;
                } while(false);
                _24602 = _24600;
                break;
            } while(false);
            float3 _24654;
            float _24657;
            if (_8553 > _396._m17[_24582])
            {
                float _8627 = (_8553 - _396._m17[_24582]) / (_396._m16[_24582] - _396._m17[_24582]);
                int _8629 = _24582 + 1;
                float3 _24655;
                float _24658;
                if (_8629 < _8545)
                {
                    float _24613;
                    do
                    {
                        if (_8689)
                        {
                            _24613 = _396._m22.z;
                            break;
                        }
                        _24613 = fast::max(_396._m25.w * (length(float3(_396._m14[_8629][0].x, _396._m14[_8629][1].x, _396._m14[_8629][2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24632;
                    do
                    {
                        float4 _9232 = _396._m14[_8629] * float4(in.m_3456 + (_6310 * (_396._m18[_8629] * (1.0 + (_24613 * _8591)))), 1.0);
                        float _9235 = _9232.x;
                        bool _9236 = _9235 < 0.0;
                        bool _9243;
                        if (!_9236)
                        {
                            _9243 = _9235 > 1.0;
                        }
                        else
                        {
                            _9243 = _9236;
                        }
                        bool _9250;
                        if (!_9243)
                        {
                            _9250 = _9232.y < 0.0;
                        }
                        else
                        {
                            _9250 = _9243;
                        }
                        bool _9257;
                        if (!_9250)
                        {
                            _9257 = _9232.y > 1.0;
                        }
                        else
                        {
                            _9257 = _9250;
                        }
                        if (_9257)
                        {
                            _24632 = 1.0;
                            break;
                        }
                        float2 _9270 = float2(float(_8629 & 1), float(_8629 >> 1)) * _396._m23.xy;
                        float _9277 = fast::min(_9232.z, 1.0) - _396._m19[_8629];
                        float2 _9300 = _9270 + (_9232.xy * _396._m23.xy);
                        float2 _9313 = _396._m22.xy * 0.5;
                        float4 _9326 = float4(_9270 + _9313, (_9270 + _396._m23.xy) - _9313);
                        float _24630;
                        do
                        {
                            int _9343 = int(_8688);
                            if (_9343 > 0)
                            {
                                float2 _9377 = _396._m22.xy * _24613;
                                float _9379 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9387 = 1.0 / float(_9343);
                                float _24628;
                                float _24629;
                                float2 _24631;
                                _24631 = float2(cos(_9379), sin(_9379));
                                _24629 = 0.0;
                                _24628 = 0.0;
                                for (int _24627 = 0; _24627 < _9343; )
                                {
                                    float _9398 = (float(_24627) + 0.5) * _9387;
                                    float _9405 = 1.0 - (0.5 * _9398);
                                    float2 _9415 = fast::clamp(_9300 + ((_24631 * sqrt(_9398)) * _9377), _9326.xy, _9326.zw);
                                    _24631 = float2((_24631.x * (-0.7373688220977783203125)) - (_24631.y * 0.675490319728851318359375), (_24631.x * 0.675490319728851318359375) + (_24631.y * (-0.7373688220977783203125)));
                                    _24629 += _9405;
                                    _24628 += (_9405 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9415, _9277).xy, _9277));
                                    _24627++;
                                    continue;
                                }
                                _24630 = _24628 / _24629;
                                break;
                            }
                            float _24626;
                            do
                            {
                                int _9491 = int(_396._m22.z);
                                if (_9491 <= 0)
                                {
                                    _24626 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_9300, _9326.xy, _9326.zw), _9277).xy, _9277);
                                    break;
                                }
                                float2 _9514 = (_9300 / _396._m22.xy) + float2(0.5);
                                float2 _9515 = floor(_9514);
                                float2 _9520 = _9514 - _9515;
                                float2 _9523 = _9515 - float2(0.5);
                                bool _9527 = _9491 == 1;
                                spvUnsafeArray<float2, 3> _9475;
                                spvUnsafeArray<float2, 3> _9476;
                                if (_9527)
                                {
                                    float2 _9530 = _9520 * 2.0;
                                    _9475[0] = float2(3.0) - _9530;
                                    _9475[1] = float2(1.0) + _9530;
                                    _9476[0] = ((float2(2.0) - _9520) / _9475[0]) - float2(1.0);
                                    _9476[1] = (_9520 / _9475[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9557 = _9520 * 3.0;
                                    _9475[0] = float2(4.0) - _9557;
                                    _9475[1] = float2(7.0);
                                    _9475[2] = float2(1.0) + _9557;
                                    _9476[0] = ((float2(3.0) - (_9520 * 2.0)) / _9475[0]) - float2(2.0);
                                    _9476[1] = (float2(3.0) + _9520) / _9475[1];
                                    _9476[2] = (_9520 / _9475[2]) + float2(2.0);
                                }
                                int _27279 = _9527 ? 2 : 3;
                                int _24616;
                                float _24619;
                                _24619 = 0.0;
                                _24616 = 0;
                                float _24625;
                                for (; _24616 < _27279; _24619 = _24625, _24616++)
                                {
                                    _24625 = _24619;
                                    for (int _24622 = 0; _24622 < _27279; )
                                    {
                                        float2 _9619 = fast::clamp(_396._m22.xy * (_9523 + float2(_9476[_24622].x, _9476[_24616].y)), _9326.xy, _9326.zw);
                                        _24625 += ((_9475[_24622].x * _9475[_24616].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(_9619, _9277).xy, _9277));
                                        _24622++;
                                        continue;
                                    }
                                }
                                _24626 = _24619 * (_9527 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24630 = _24626;
                            break;
                        } while(false);
                        _24632 = _24630;
                        break;
                    } while(false);
                    _24658 = mix(_24602, _24632, _8627);
                    _24655 = mix(_1070[_24582], _1070[_8629], float3(_8627));
                }
                else
                {
                    _24658 = mix(_24602, 1.0, _8627);
                    _24655 = _1070[_24582];
                }
                _24657 = _24658;
                _24654 = _24655;
            }
            else
            {
                _24657 = _24602;
                _24654 = _1070[_24582];
            }
            _24660 = select(float3(1.0), _24654, bool3(_396._m22.w > 0.5));
            _24659 = _24657;
            break;
        } while(false);
        float _25534;
        if (_24659 > 0.0)
        {
            float _24740;
            do
            {
                float _9680 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24691, _6292));
                if ((_396._m21.y < 0.5) || (_9680 <= 0.0))
                {
                    _24740 = 1.0;
                    break;
                }
                int _9691 = int(_396._m24.w);
                int2 _9694 = int2(gl_FragCoord.xy);
                float2 _9701 = float2(_9694) / float2(float(1 << _9691));
                int2 _9705 = _9694 >> int2(_9691);
                int _9708 = int(_396._m21.y);
                float _9719 = (0.004999999888241291046142578125 * _8553) + 0.001000000047497451305389404296875;
                float _9721 = 0.100000001490116119384765625 * _8553;
                float _24718;
                float _24719;
                float _24720;
                _24720 = 0.0;
                _24719 = 255.0;
                _24718 = 0.0;
                float _24726;
                float _24731;
                float _24735;
                float _26988;
                int _24717 = -1;
                float _24727 = _9721;
                for (; _24717 <= 1; _24720 = _24731, _24719 = _26988, _24718 = _24735, _24717++, _24727 = _24726)
                {
                    _24735 = _24718;
                    _24731 = _24720;
                    _24726 = _24727;
                    _26988 = _24719;
                    float _26989;
                    float _26997;
                    float _26999;
                    float _27000;
                    for (int _24722 = -1; _24722 <= 1; _24735 = _27000, _24731 = _26999, _24726 = _26997, _24722++, _26988 = _26989)
                    {
                        int2 _9736 = _9705 + int2(_24722, _24717);
                        int _9738 = _9736.x;
                        bool _9739 = _9738 < 0;
                        bool _9746;
                        if (!_9739)
                        {
                            _9746 = _9736.y < 0;
                        }
                        else
                        {
                            _9746 = _9739;
                        }
                        bool _9754;
                        if (!_9746)
                        {
                            _9754 = _9738 >= _9708;
                        }
                        else
                        {
                            _9754 = _9746;
                        }
                        if (_9754)
                        {
                            _27000 = _24735;
                            _26999 = _24731;
                            _26997 = _24726;
                            _26989 = _26988;
                            continue;
                        }
                        float2 _9763 = fast::max(float2(1.5) - abs(_9701 - float2(_9736)), float2(0.0));
                        float _9768 = _9763.x * _9763.y;
                        int _9775 = (_9736.y * _9708) + _9738;
                        float _9783 = abs(as_type<float>(_1591._m0[_9775] & 4294967040u) - _8553);
                        bool _9786 = _9783 < _24726;
                        float _26992;
                        if (_9786)
                        {
                            _26992 = float(_1591._m0[_9775] & 255u);
                        }
                        else
                        {
                            _26992 = _26988;
                        }
                        float _27282 = _9786 ? _9783 : _24726;
                        if ((_9768 <= 0.0) || (_9783 > _9719))
                        {
                            _27000 = _24735;
                            _26999 = _24731;
                            _26997 = _27282;
                            _26989 = _26992;
                            continue;
                        }
                        _27000 = _24735 + _9768;
                        _26999 = _24731 + (_9768 * float(_1591._m0[_9775] & 255u));
                        _26997 = _27282;
                        _26989 = _26992;
                    }
                }
                float _24721;
                if (_24718 > 0.0)
                {
                    _24721 = _24720 / (255.0 * _24718);
                }
                else
                {
                    _24721 = _24719 * 0.0039215688593685626983642578125;
                }
                _24740 = mix(1.0, _24721, _9680);
                break;
            } while(false);
            _25534 = _24659 * _24740;
        }
        else
        {
            _25534 = _24659;
        }
        _25533 = _25534;
        _25490 = _24761 * _24660;
    }
    else
    {
        _25533 = 1.0;
        _25490 = _24761;
    }
    float3 _6354 = _396._m5.xyz * _396._m4.w;
    float _25180;
    if (_2767._m6.w > 0.5)
    {
        _25180 = 1.0;
    }
    else
    {
        float4 _25179;
        if (_5978)
        {
            float4 _25073;
            if (_24424.x > 0.0)
            {
                _25073 = _6075.sample(_2418, _24443, gradient2d(_24462.xy, _24462.zw)) * _24424.x;
            }
            else
            {
                _25073 = float4(0.0);
            }
            float4 _25177;
            if (_24424.y > 0.0)
            {
                _25177 = _25073 + (_6075.sample(_2418, _24487, gradient2d(_24507.xy, _24507.zw)) * _24424.y);
            }
            else
            {
                _25177 = _25073;
            }
            float4 _25178;
            if (_24424.z > 0.0)
            {
                _25178 = _25177 + (_6075.sample(_2418, _24534, gradient2d(_24556.xy, _24556.zw)) * _24424.z);
            }
            else
            {
                _25178 = _25177;
            }
            _25179 = _25178;
        }
        else
        {
            _25179 = _6075.sample(_2418, _5974);
        }
        _25180 = 1.0 + (_2767._m4.w * (_25179.x - 1.0));
    }
    float _25287;
    if (_6069)
    {
        float4 _25219;
        if (_5978)
        {
            float4 _25205;
            if (_24424.x > 0.0)
            {
                _25205 = _6391.sample(_2418, _24443, gradient2d(_24462.xy, _24462.zw)) * _24424.x;
            }
            else
            {
                _25205 = float4(0.0);
            }
            float4 _25217;
            if (_24424.y > 0.0)
            {
                _25217 = _25205 + (_6391.sample(_2418, _24487, gradient2d(_24507.xy, _24507.zw)) * _24424.y);
            }
            else
            {
                _25217 = _25205;
            }
            float4 _25218;
            if (_24424.z > 0.0)
            {
                _25218 = _25217 + (_6391.sample(_2418, _24534, gradient2d(_24556.xy, _24556.zw)) * _24424.z);
            }
            else
            {
                _25218 = _25217;
            }
            _25219 = _25218;
        }
        else
        {
            _25219 = _6391.sample(_2418, _5974);
        }
        _25287 = (1.0 + (_2767._m4.w * (_25219.x - 1.0))) * _25233.w;
    }
    else
    {
        _25287 = _25180;
    }
    float _6410 = abs(in.m_2841.w);
    float _25548;
    if (_6410 > 0.0)
    {
        _25548 = _25287 * fast::min(_6410, 1.0);
    }
    else
    {
        _25548 = _25287;
    }
    float3 _26396;
    float3 _26558;
    if (!_6264)
    {
        float _6427 = dot(_24691, _6292);
        float3 _26249;
        if (_396._m29.x > 0.5)
        {
            float _10015 = (_396._m29.z * _24691.x) - (_396._m29.w * _24691.z);
            float _10028 = (_396._m29.w * _24691.x) + (_396._m29.z * _24691.z);
            float _10046 = 1.09254801273345947265625 * _10015;
            spvUnsafeArray<float, 9> _23447 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24691.y, 0.48860299587249755859375 * _10028, 0.48860299587249755859375 * _10015, _10046 * _24691.y, (1.09254801273345947265625 * _24691.y) * _10028, 0.3153919875621795654296875 * (((3.0 * _10028) * _10028) - 1.0), _10046 * _10028, 0.546274006366729736328125 * ((_10015 * _10015) - (_24691.y * _24691.y)) });
            spvUnsafeArray<float, 9> _9960 = _23447;
            float3 _26248;
            _26248 = float3(0.0);
            for (int _26247 = 0; _26247 < 9; )
            {
                _26248 += (_2416.read(uint2((int2(496, 256) + int2(_26247, 0))), 0).xyz * _9960[_26247]);
                _26247++;
                continue;
            }
            _26249 = fast::max(_26248, float3(0.0)) * _396._m29.y;
        }
        else
        {
            _26249 = mix(_396._m9.xyz, _396._m8.xyz, float3((_24691.y * 0.5) + 0.5)) * _396._m8.w;
        }
        float3 _6477 = (_25490 * ((_26249 * _25548) + ((_6354 * fast::max(_6427, 0.0)) * _25533))) + ((_6354 * ((powr(fast::max(dot(_24691, _6304), 0.0), _2767._m1.w) * _2767._m1.z) * step(0.0, _6427))) * _25533);
        bool _26298;
        float _26321;
        float3 _26330;
        float _26349;
        do
        {
            if (_396._m35.x < 0.5)
            {
                _26349 = 1.0;
                _26330 = float3(0.0);
                _26321 = 1.0;
                _26298 = false;
                break;
            }
            int _10154 = int(_396._m35.x);
            int _10157 = int(_396._m35.y);
            int _10160 = _10154 * _10157;
            int _10417 = int(_396._m35.w + 0.5);
            float _10170 = float(1 << int(_396._m35.z));
            float2 _10172 = float2(int2(gl_FragCoord.xy)) / float2(_10170);
            int2 _10175 = int2(floor(_10172));
            float2 _10179 = _10172 - float2(_10175);
            float _10185 = length(_6298);
            float _10190 = fwidth(_10185);
            float _10198 = ((0.00999999977648258209228515625 * _10185) + 0.00999999977648258209228515625) + ((1.5 * _10190) * _10170);
            float _26257;
            float _26258;
            float3 _26261;
            float _26264;
            _26264 = 0.0;
            _26261 = float3(0.0);
            _26258 = 0.0;
            _26257 = 0.0;
            float _27113;
            float _27118;
            float3 _27127;
            float _27130;
            for (int _26256 = 0; _26256 < 4; _26264 = _27130, _26261 = _27127, _26258 = _27118, _26257 = _27113, _26256++)
            {
                int2 _10208 = int2(_26256 & 1, _26256 >> 1);
                int2 _10217 = min((_10175 + _10208), int2(_10154 - 1, _10157 - 1));
                int _10224 = (_10217.y * _10154) + _10217.x;
                if (abs(as_type<float>(_1853._m0[_10224] & 4294967040u) - _10185) > _10198)
                {
                    _27130 = _26264;
                    _27127 = _26261;
                    _27118 = _26258;
                    _27113 = _26257;
                    continue;
                }
                float2 _10243 = mix(float2(1.0) - _10179, _10179, float2(_10208));
                float _10249 = fast::max(_10243.x * _10243.y, 0.00999999977648258209228515625);
                float3 _27129;
                float _27132;
                if ((_10417 & 2) != 0)
                {
                    int _10284 = (2 * _10160) + _10224;
                    _27132 = _26264 + (_10249 * as_type<float>(_1853._m0[(3 * _10160) + _10224]));
                    _27129 = _26261 + ((float3(float(_1853._m0[_10284] & 511u), float((_1853._m0[_10284] >> uint(9)) & 511u), float((_1853._m0[_10284] >> uint(18)) & 511u)) * exp2(float(int(_1853._m0[_10284] >> uint(27)) - 24))) * _10249);
                }
                else
                {
                    _27132 = _26264;
                    _27129 = _26261;
                }
                _27130 = _27132;
                _27127 = _27129;
                _27118 = _26258 + (_10249 * float(_1853._m0[_10224] & 255u));
                _27113 = _26257 + _10249;
            }
            if (_26257 < 9.9999997473787516355514526367188e-05)
            {
                _26349 = 1.0;
                _26330 = float3(0.0);
                _26321 = 1.0;
                _26298 = false;
                break;
            }
            _26349 = _26258 / (255.0 * _26257);
            _26330 = _26261 / float3(_26257);
            _26321 = _26264 / _26257;
            _26298 = true;
            break;
        } while(false);
        float3 _26398;
        if (_26298)
        {
            float3 _26370;
            do
            {
                int _10582 = int(_396._m35.w + 0.5);
                float3 _26369;
                if ((_10582 & 1) != 0)
                {
                    _26369 = fast::max(float3(_26349), ((((((_25490 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _26349) + ((_25490 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _26349) + ((_25490 * 2.755199909210205078125) + float3(0.69029998779296875))) * _26349);
                }
                else
                {
                    _26369 = float3(1.0);
                }
                float3 _10556 = _26249 * _26369;
                if ((_10582 & 2) == 0)
                {
                    _26370 = _10556;
                    break;
                }
                _26370 = mix(_10556, _26330 + (_10556 * _26321), float3(_396._m36.y));
                break;
            } while(false);
            _26398 = _6477 + ((_25490 * (_26370 - _26249)) * _25548);
        }
        else
        {
            _26398 = _6477;
        }
        float3 _26397;
        if (_396._m13.w > 0.5)
        {
            float2 _10641 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
            uint _10669 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _10641.y) * _396._m13.x) + _10641.x);
            uint _10671 = _10669 >> uint(2);
            uint _10673 = _10669 & 3u;
            uint _10677 = _3584._m0[_10671][_10673] & 65535u;
            uint _10679 = _3584._m0[_10671][_10673] >> uint(16);
            float3 _26399;
            _26399 = _26398;
            float3 _6582;
            spvUnsafeArray<float2, 3> _11243;
            spvUnsafeArray<float2, 3> _11244;
            spvUnsafeArray<float2, 3> _11606;
            spvUnsafeArray<float2, 3> _11607;
            for (uint _26395 = _10677; _26395 < (_10677 + _10679); _26399 = _6582, _26395++)
            {
                uint _10685 = _26395 / 3u;
                uint _10698 = (_3605._m0[_10685 >> uint(2)][_10685 & 3u] >> ((_26395 - (_10685 * 3u)) * 10u)) & 1023u;
                float3 _10715 = _3449._m0[_10698].xyz - in.m_3456;
                float _10718 = dot(_10715, _10715);
                float _10722 = _10718 * _3449._m0[_10698].w;
                float _10727 = fast::clamp(1.0 - (_10722 * _10722), 0.0, 1.0);
                float3 _10732 = _10715 * rsqrt(fast::max(_10718, 9.9999999392252902907785028219223e-09));
                float _10750 = fast::clamp((dot(-_10732, _3491._m0[_10698].xyz) * _3483._m0[_10698].w) + _3491._m0[_10698].w, 0.0, 1.0);
                float3 _10763 = _3483._m0[_10698].xyz * ((((_10727 * _10727) * _10750) * _10750) / fast::max(_10718, 9.9999997473787516355514526367188e-05));
                float3 _26943;
                if (_6315)
                {
                    float _26864;
                    do
                    {
                        uint _10801 = uint(_396._m21.z);
                        if (_10698 < _10801)
                        {
                            float _10823 = _396._m26[_10698].z * fast::max((_396._m15[_10698] * float4(in.m_3456, 1.0)).w, 0.0);
                            float4 _10847 = _396._m15[_10698] * float4((in.m_3456 + (_6310 * (_10823 * _396._m25.x))) + (_10732 * (_10823 * _396._m25.y)), 1.0);
                            float _10849 = _10847.w;
                            if (_10849 <= 0.0)
                            {
                                _26864 = 1.0;
                                break;
                            }
                            float3 _10858 = _10847.xyz / float3(_10849);
                            float _10860 = _10858.x;
                            bool _10861 = _10860 < 0.0;
                            bool _10868;
                            if (!_10861)
                            {
                                _10868 = _10860 > 1.0;
                            }
                            else
                            {
                                _10868 = _10861;
                            }
                            bool _10875;
                            if (!_10868)
                            {
                                _10875 = _10858.y < 0.0;
                            }
                            else
                            {
                                _10875 = _10868;
                            }
                            bool _10882;
                            if (!_10875)
                            {
                                _10882 = _10858.y > 1.0;
                            }
                            else
                            {
                                _10882 = _10875;
                            }
                            bool _10889;
                            if (!_10882)
                            {
                                _10889 = _10858.z > 1.0;
                            }
                            else
                            {
                                _10889 = _10882;
                            }
                            if (_10889)
                            {
                                _26864 = 1.0;
                                break;
                            }
                            float _10895 = _10858.z;
                            float2 _11068 = _396._m26[_10698].xy + (_10858.xy * _396._m23.zw);
                            float2 _11081 = _396._m22.xy * 0.5;
                            float4 _11094 = float4(_396._m26[_10698].xy + _11081, (_396._m26[_10698].xy + _396._m23.zw) - _11081);
                            float _26862;
                            do
                            {
                                int _11111 = int(_396._m25.z);
                                if (_11111 > 0)
                                {
                                    float2 _11145 = _396._m22.xy * _396._m25.w;
                                    float _11147 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11155 = 1.0 / float(_11111);
                                    float _26860;
                                    float _26861;
                                    float2 _26863;
                                    _26863 = float2(cos(_11147), sin(_11147));
                                    _26861 = 0.0;
                                    _26860 = 0.0;
                                    for (int _26859 = 0; _26859 < _11111; )
                                    {
                                        float _11166 = (float(_26859) + 0.5) * _11155;
                                        float2 _11170 = _26863 * sqrt(_11166);
                                        float _11173 = 1.0 - (0.5 * _11166);
                                        _26863 = float2((_26863.x * (-0.7373688220977783203125)) - (_26863.y * 0.675490319728851318359375), (_26863.x * 0.675490319728851318359375) + (_26863.y * (-0.7373688220977783203125)));
                                        _26861 += _11173;
                                        _26860 += (_11173 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11068 + (_11170 * _11145), _11094.xy, _11094.zw), _10895).xy, _10895));
                                        _26859++;
                                        continue;
                                    }
                                    _26862 = _26860 / _26861;
                                    break;
                                }
                                float _26858;
                                do
                                {
                                    int _11259 = int(_396._m22.z);
                                    if (_11259 <= 0)
                                    {
                                        float2 _11269 = fast::clamp(_11068, _11094.xy, _11094.zw);
                                        _26858 = spvDepthCast(_416).sample_compare(_416Smplr, float3(_11269, _10895).xy, _10895);
                                        break;
                                    }
                                    float2 _11282 = (_11068 / _396._m22.xy) + float2(0.5);
                                    float2 _11283 = floor(_11282);
                                    float2 _11288 = _11282 - _11283;
                                    float2 _11291 = _11283 - float2(0.5);
                                    bool _11295 = _11259 == 1;
                                    if (_11295)
                                    {
                                        float2 _11298 = _11288 * 2.0;
                                        _11243[0] = float2(3.0) - _11298;
                                        _11243[1] = float2(1.0) + _11298;
                                        _11244[0] = ((float2(2.0) - _11288) / _11243[0]) - float2(1.0);
                                        _11244[1] = (_11288 / _11243[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _11325 = _11288 * 3.0;
                                        _11243[0] = float2(4.0) - _11325;
                                        _11243[1] = float2(7.0);
                                        _11243[2] = float2(1.0) + _11325;
                                        _11244[0] = ((float2(3.0) - (_11288 * 2.0)) / _11243[0]) - float2(2.0);
                                        _11244[1] = (float2(3.0) + _11288) / _11243[1];
                                        _11244[2] = (_11288 / _11243[2]) + float2(2.0);
                                    }
                                    int _27284 = _11295 ? 2 : 3;
                                    int _26848;
                                    float _26851;
                                    _26851 = 0.0;
                                    _26848 = 0;
                                    float _26857;
                                    for (; _26848 < _27284; _26851 = _26857, _26848++)
                                    {
                                        _26857 = _26851;
                                        for (int _26854 = 0; _26854 < _27284; )
                                        {
                                            _26857 += ((_11243[_26854].x * _11243[_26848].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_11291 + float2(_11244[_26854].x, _11244[_26848].y)), _11094.xy, _11094.zw), _10895).xy, _10895));
                                            _26854++;
                                            continue;
                                        }
                                    }
                                    _26858 = _26851 * (_11295 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26862 = _26858;
                                break;
                            } while(false);
                            _26864 = _26862;
                            break;
                        }
                        uint _10907 = _10698 - _10801;
                        if (_10907 >= uint(_396._m21.w))
                        {
                            _26864 = 1.0;
                            break;
                        }
                        float _10928 = _396._m27[_10907].w * length(in.m_3456 - _396._m27[_10907].xyz);
                        float3 _10946 = ((in.m_3456 + (_6310 * (_10928 * _396._m25.x))) + (_10732 * (_10928 * _396._m25.y))) - _396._m27[_10907].xyz;
                        float3 _10948 = abs(_10946);
                        float _10950 = _10948.x;
                        float _10952 = _10948.y;
                        bool _10953 = _10950 >= _10952;
                        bool _10961;
                        if (_10953)
                        {
                            _10961 = _10950 >= _10948.z;
                        }
                        else
                        {
                            _10961 = _10953;
                        }
                        float _26828;
                        int _26830;
                        if (_10961)
                        {
                            _26830 = (_10946.x > 0.0) ? 0 : 1;
                            _26828 = _10950;
                        }
                        else
                        {
                            float _10973 = _10948.z;
                            bool _10974 = _10952 >= _10973;
                            int _26831;
                            if (_10974)
                            {
                                _26831 = (_10946.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26831 = (_10946.z > 0.0) ? 4 : 5;
                            }
                            _26830 = _26831;
                            _26828 = _10974 ? _10952 : _10973;
                        }
                        if (_26828 <= 0.0)
                        {
                            _26864 = 1.0;
                            break;
                        }
                        float2 _11011 = float2(dot(_10946, _1387[_26830]), dot(_10946, _1396[_26830])) / float2(_26828 * _396._m24.z);
                        float _11018 = _396._m28[_10907].z + (_396._m28[_10907].w / _26828);
                        if (_11018 > 1.0)
                        {
                            _26864 = 1.0;
                            break;
                        }
                        float2 _11036 = _396._m28[_10907].xy + (float2(float(spvSMod(_26830, 3)), float(_26830 / 3)) * _396._m24.xy);
                        float2 _11431 = _11036 + (float2(0.5 + (0.5 * _11011.x), 0.5 - (0.5 * _11011.y)) * _396._m24.xy);
                        float2 _11444 = _396._m22.xy * 0.5;
                        float4 _11457 = float4(_11036 + _11444, (_11036 + _396._m24.xy) - _11444);
                        float _26846;
                        do
                        {
                            int _11474 = int(_396._m25.z);
                            if (_11474 > 0)
                            {
                                float2 _11508 = _396._m22.xy * _396._m25.w;
                                float _11510 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _11518 = 1.0 / float(_11474);
                                float _26844;
                                float _26845;
                                float2 _26847;
                                _26847 = float2(cos(_11510), sin(_11510));
                                _26845 = 0.0;
                                _26844 = 0.0;
                                for (int _26843 = 0; _26843 < _11474; )
                                {
                                    float _11529 = (float(_26843) + 0.5) * _11518;
                                    float2 _11533 = _26847 * sqrt(_11529);
                                    float _11536 = 1.0 - (0.5 * _11529);
                                    _26847 = float2((_26847.x * (-0.7373688220977783203125)) - (_26847.y * 0.675490319728851318359375), (_26847.x * 0.675490319728851318359375) + (_26847.y * (-0.7373688220977783203125)));
                                    _26845 += _11536;
                                    _26844 += (_11536 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11431 + (_11533 * _11508), _11457.xy, _11457.zw), _11018).xy, _11018));
                                    _26843++;
                                    continue;
                                }
                                _26846 = _26844 / _26845;
                                break;
                            }
                            float _26842;
                            do
                            {
                                int _11622 = int(_396._m22.z);
                                if (_11622 <= 0)
                                {
                                    _26842 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_11431, _11457.xy, _11457.zw), _11018).xy, _11018);
                                    break;
                                }
                                float2 _11645 = (_11431 / _396._m22.xy) + float2(0.5);
                                float2 _11646 = floor(_11645);
                                float2 _11651 = _11645 - _11646;
                                float2 _11654 = _11646 - float2(0.5);
                                bool _11658 = _11622 == 1;
                                if (_11658)
                                {
                                    float2 _11661 = _11651 * 2.0;
                                    _11606[0] = float2(3.0) - _11661;
                                    _11606[1] = float2(1.0) + _11661;
                                    _11607[0] = ((float2(2.0) - _11651) / _11606[0]) - float2(1.0);
                                    _11607[1] = (_11651 / _11606[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11688 = _11651 * 3.0;
                                    _11606[0] = float2(4.0) - _11688;
                                    _11606[1] = float2(7.0);
                                    _11606[2] = float2(1.0) + _11688;
                                    _11607[0] = ((float2(3.0) - (_11651 * 2.0)) / _11606[0]) - float2(2.0);
                                    _11607[1] = (float2(3.0) + _11651) / _11606[1];
                                    _11607[2] = (_11651 / _11606[2]) + float2(2.0);
                                }
                                int _27287 = _11658 ? 2 : 3;
                                int _26832;
                                float _26835;
                                _26835 = 0.0;
                                _26832 = 0;
                                float _26841;
                                for (; _26832 < _27287; _26835 = _26841, _26832++)
                                {
                                    _26841 = _26835;
                                    for (int _26838 = 0; _26838 < _27287; )
                                    {
                                        _26841 += ((_11606[_26838].x * _11606[_26832].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_11654 + float2(_11607[_26838].x, _11607[_26832].y)), _11457.xy, _11457.zw), _11018).xy, _11018));
                                        _26838++;
                                        continue;
                                    }
                                }
                                _26842 = _26835 * (_11658 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26846 = _26842;
                            break;
                        } while(false);
                        _26864 = _26846;
                        break;
                    } while(false);
                    _26943 = _10763 * _26864;
                }
                else
                {
                    _26943 = _10763;
                }
                float _6553 = dot(_24691, _10732);
                _6582 = _26399 + (((_25490 * fast::max(_6553, 0.0)) * _26943) + (_26943 * ((powr(fast::max(dot(_24691, fast::normalize(_10732 + _6299)), 0.0), _2767._m1.w) * _2767._m1.z) * step(0.0, _6553))));
            }
            _26397 = _26399;
        }
        else
        {
            _26397 = _26398;
        }
        _26558 = float3(0.0);
        _26396 = _26397;
    }
    else
    {
        float4 _25333;
        if (_5978)
        {
            float4 _25317;
            if (_24424.x > 0.0)
            {
                _25317 = _6391.sample(_2418, _24443, gradient2d(_24462.xy, _24462.zw)) * _24424.x;
            }
            else
            {
                _25317 = float4(0.0);
            }
            float4 _25331;
            if (_24424.y > 0.0)
            {
                _25331 = _25317 + (_6391.sample(_2418, _24487, gradient2d(_24507.xy, _24507.zw)) * _24424.y);
            }
            else
            {
                _25331 = _25317;
            }
            float4 _25332;
            if (_24424.z > 0.0)
            {
                _25332 = _25331 + (_6391.sample(_2418, _24534, gradient2d(_24556.xy, _24556.zw)) * _24424.z);
            }
            else
            {
                _25332 = _25331;
            }
            _25333 = _25332;
        }
        else
        {
            _25333 = _6391.sample(_2418, _5974);
        }
        float _6605 = fast::clamp(_2767._m4.x * _25333.z, 0.0, 1.0);
        float _6612 = fast::clamp(_2767._m4.y * _25333.y, 0.04500000178813934326171875, 1.0);
        float _25549;
        float _25550;
        if (_25350 > 0.0)
        {
            _25550 = mix(_6605, _25424.y, _25350);
            _25549 = mix(_6612, fast::max(_25424.x, 0.04500000178813934326171875), _25350);
        }
        else
        {
            _25550 = _6605;
            _25549 = _6612;
        }
        float3 _26400;
        float3 _26576;
        if (_3699._m1.z > 0.5)
        {
            float2 _11952 = (in.m_5397 - float2(0.5)) * 2.0;
            float _11954 = length(_11952);
            bool _11960 = _11954 > 1.0;
            float2 _26149;
            if (_11960)
            {
                _26149 = _11952 / float2(_11954);
            }
            else
            {
                _26149 = _11952;
            }
            float3 _12459;
            float3 _26150;
            do
            {
                float _12419 = asin(fast::min(length(_26149), 1.0));
                float _12422 = asin(fast::clamp(_3699._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _12426 = fast::min(_12419 / _12422, 1.0);
                float _12430 = 1.0 - (_12426 * _12426);
                float _12442 = precise::atan2(_26149.y, _26149.x + 9.999999717180685365747194737196e-10);
                float _12444 = sin(_12419);
                float _12446 = cos(_12442);
                float _12451 = sin(_12442);
                float _12454 = cos(_12419);
                float3 _12455 = float3(_12444 * _12446, _12444 * _12451, _12454);
                float _12458 = 1.0 + ((0.07999999821186065673828125 * _12430) * _12430);
                _12459 = _12455 * _12458;
                if (_12419 >= _12422)
                {
                    _26150 = _12455;
                    break;
                }
                _26150 = fast::normalize(_12455 + ((float3(_12454 * _12446, _12454 * _12451, -_12444) * (((0.319999992847442626953125 * _12426) * _12430) / _12422)) / float3(_12458)));
                break;
            } while(false);
            float3 _26151;
            if (_11960)
            {
                _26151 = float3(_26150.xy, -_26150.z);
            }
            else
            {
                _26151 = _26150;
            }
            float3 _26154;
            float3 _26155;
            float3 _26156;
            if (dot(in.m_2841.xyz, in.m_2841.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _11996 = fast::normalize(cross(_6310, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _26156 = _6310;
                _26155 = _11996;
                _26154 = cross(_11996, _6310);
            }
            else
            {
                float3 _12002 = fast::normalize(in.m_2841.xyz);
                float3 _12008 = _6310 - (_12002 * _26151.x);
                float _12010 = length(_12008);
                float2 _12018 = _26151.yz / float2(fast::max(length(_26151.yz), 9.9999999747524270787835121154785e-07));
                float3 _26152;
                if (_12010 > 9.9999999747524270787835121154785e-07)
                {
                    _26152 = _12008 / float3(_12010);
                }
                else
                {
                    _26152 = _6310;
                }
                float3 _12032 = cross(_12002, _26152);
                float _12034 = _12018.x;
                float _12038 = _12018.y;
                _26156 = (_26152 * _12038) + (_12032 * _12034);
                _26155 = (_26152 * _12034) - (_12032 * _12038);
                _26154 = _12002;
            }
            float _12064 = 1.08000004291534423828125 - _3699._m6.z;
            bool _12066 = _11954 < 1.0;
            bool _12073;
            if (_12066)
            {
                _12073 = _12459.z > _12064;
            }
            else
            {
                _12073 = _12066;
            }
            float3 _26161;
            float _26165;
            float _26167;
            if (_12073)
            {
                float3 _12078 = refract(-float3(dot(_6299, _26154), dot(_6299, _26155), dot(_6299, _26156)), _26151, 0.7485029697418212890625);
                float _12081 = _12078.z;
                float2 _26160;
                if (_12081 < (-0.001000000047497451305389404296875))
                {
                    _26160 = _12459.xy + (_12078.xy * ((_12064 - _12459.z) / _12081));
                }
                else
                {
                    _26160 = _11952;
                }
                float _12103 = length(_26160);
                float _12104 = smoothstep(_3699._m4.w - 0.0350000001490116119384765625, _3699._m4.w + 0.014999999664723873138427734375, _12103);
                float _12516 = _12103 / _3699._m4.w;
                float _12522 = precise::atan2(_26160.y, _26160.x + 9.999999717180685365747194737196e-10);
                float2 _12527 = float2(cos(_12522), sin(_12522));
                float3 _12534 = float3(_12527 * 26.0, _12516 * 2.2000000476837158203125);
                float3 _12619 = floor(_12534);
                float3 _12622 = _12534 - _12619;
                float3 _12630 = (_12622 * _12622) * (float3(3.0) - (_12622 * 2.0));
                uint3 _12697 = uint3(int3(_12619));
                uint _12710 = (((_12697.x * 1597334677u) ^ (_12697.y * 3812015801u)) ^ (_12697.z * 2798796415u)) * 1597334677u;
                uint3 _12725 = uint3(int3(_12619 + float3(1.0, 0.0, 0.0)));
                uint _12738 = (((_12725.x * 1597334677u) ^ (_12725.y * 3812015801u)) ^ (_12725.z * 2798796415u)) * 1597334677u;
                float _12639 = _12630.x;
                uint3 _12753 = uint3(int3(_12619 + float3(0.0, 1.0, 0.0)));
                uint _12766 = (((_12753.x * 1597334677u) ^ (_12753.y * 3812015801u)) ^ (_12753.z * 2798796415u)) * 1597334677u;
                uint3 _12781 = uint3(int3(_12619 + float3(1.0, 1.0, 0.0)));
                uint _12794 = (((_12781.x * 1597334677u) ^ (_12781.y * 3812015801u)) ^ (_12781.z * 2798796415u)) * 1597334677u;
                float _12655 = _12630.y;
                uint3 _12809 = uint3(int3(_12619 + float3(0.0, 0.0, 1.0)));
                uint _12822 = (((_12809.x * 1597334677u) ^ (_12809.y * 3812015801u)) ^ (_12809.z * 2798796415u)) * 1597334677u;
                uint3 _12837 = uint3(int3(_12619 + float3(1.0, 0.0, 1.0)));
                uint _12850 = (((_12837.x * 1597334677u) ^ (_12837.y * 3812015801u)) ^ (_12837.z * 2798796415u)) * 1597334677u;
                uint3 _12865 = uint3(int3(_12619 + float3(0.0, 1.0, 1.0)));
                uint _12878 = (((_12865.x * 1597334677u) ^ (_12865.y * 3812015801u)) ^ (_12865.z * 2798796415u)) * 1597334677u;
                uint3 _12893 = uint3(int3(_12619 + float3(1.0)));
                uint _12906 = (((_12893.x * 1597334677u) ^ (_12893.y * 3812015801u)) ^ (_12893.z * 2798796415u)) * 1597334677u;
                float3 _12544 = float3(_12527 * 61.0, (_12516 * 4.0) + 7.0);
                float3 _12932 = floor(_12544);
                float3 _12935 = _12544 - _12932;
                float3 _12943 = (_12935 * _12935) * (float3(3.0) - (_12935 * 2.0));
                uint3 _13010 = uint3(int3(_12932));
                uint _13023 = (((_13010.x * 1597334677u) ^ (_13010.y * 3812015801u)) ^ (_13010.z * 2798796415u)) * 1597334677u;
                uint3 _13038 = uint3(int3(_12932 + float3(1.0, 0.0, 0.0)));
                uint _13051 = (((_13038.x * 1597334677u) ^ (_13038.y * 3812015801u)) ^ (_13038.z * 2798796415u)) * 1597334677u;
                float _12952 = _12943.x;
                uint3 _13066 = uint3(int3(_12932 + float3(0.0, 1.0, 0.0)));
                uint _13079 = (((_13066.x * 1597334677u) ^ (_13066.y * 3812015801u)) ^ (_13066.z * 2798796415u)) * 1597334677u;
                uint3 _13094 = uint3(int3(_12932 + float3(1.0, 1.0, 0.0)));
                uint _13107 = (((_13094.x * 1597334677u) ^ (_13094.y * 3812015801u)) ^ (_13094.z * 2798796415u)) * 1597334677u;
                float _12968 = _12943.y;
                uint3 _13122 = uint3(int3(_12932 + float3(0.0, 0.0, 1.0)));
                uint _13135 = (((_13122.x * 1597334677u) ^ (_13122.y * 3812015801u)) ^ (_13122.z * 2798796415u)) * 1597334677u;
                uint3 _13150 = uint3(int3(_12932 + float3(1.0, 0.0, 1.0)));
                uint _13163 = (((_13150.x * 1597334677u) ^ (_13150.y * 3812015801u)) ^ (_13150.z * 2798796415u)) * 1597334677u;
                uint3 _13178 = uint3(int3(_12932 + float3(0.0, 1.0, 1.0)));
                uint _13191 = (((_13178.x * 1597334677u) ^ (_13178.y * 3812015801u)) ^ (_13178.z * 2798796415u)) * 1597334677u;
                uint3 _13206 = uint3(int3(_12932 + float3(1.0)));
                uint _13219 = (((_13206.x * 1597334677u) ^ (_13206.y * 3812015801u)) ^ (_13206.z * 2798796415u)) * 1597334677u;
                float3 _12555 = float3(_12527 * 9.0, (_12516 * 7.0) + 3.0);
                float3 _13245 = floor(_12555);
                float3 _13248 = _12555 - _13245;
                float3 _13256 = (_13248 * _13248) * (float3(3.0) - (_13248 * 2.0));
                uint3 _13323 = uint3(int3(_13245));
                uint _13336 = (((_13323.x * 1597334677u) ^ (_13323.y * 3812015801u)) ^ (_13323.z * 2798796415u)) * 1597334677u;
                uint3 _13351 = uint3(int3(_13245 + float3(1.0, 0.0, 0.0)));
                uint _13364 = (((_13351.x * 1597334677u) ^ (_13351.y * 3812015801u)) ^ (_13351.z * 2798796415u)) * 1597334677u;
                float _13265 = _13256.x;
                uint3 _13379 = uint3(int3(_13245 + float3(0.0, 1.0, 0.0)));
                uint _13392 = (((_13379.x * 1597334677u) ^ (_13379.y * 3812015801u)) ^ (_13379.z * 2798796415u)) * 1597334677u;
                uint3 _13407 = uint3(int3(_13245 + float3(1.0, 1.0, 0.0)));
                uint _13420 = (((_13407.x * 1597334677u) ^ (_13407.y * 3812015801u)) ^ (_13407.z * 2798796415u)) * 1597334677u;
                float _13281 = _13256.y;
                uint3 _13435 = uint3(int3(_13245 + float3(0.0, 0.0, 1.0)));
                uint _13448 = (((_13435.x * 1597334677u) ^ (_13435.y * 3812015801u)) ^ (_13435.z * 2798796415u)) * 1597334677u;
                uint3 _13463 = uint3(int3(_13245 + float3(1.0, 0.0, 1.0)));
                uint _13476 = (((_13463.x * 1597334677u) ^ (_13463.y * 3812015801u)) ^ (_13463.z * 2798796415u)) * 1597334677u;
                uint3 _13491 = uint3(int3(_13245 + float3(0.0, 1.0, 1.0)));
                uint _13504 = (((_13491.x * 1597334677u) ^ (_13491.y * 3812015801u)) ^ (_13491.z * 2798796415u)) * 1597334677u;
                uint3 _13519 = uint3(int3(_13245 + float3(1.0)));
                uint _13532 = (((_13519.x * 1597334677u) ^ (_13519.y * 3812015801u)) ^ (_13519.z * 2798796415u)) * 1597334677u;
                float _12559 = 1.10000002384185791015625 * ((mix(mix(mix(float((_12710 ^ (_12710 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12738 ^ (_12738 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12639), mix(float((_12766 ^ (_12766 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12794 ^ (_12794 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12639), _12655), mix(mix(float((_12822 ^ (_12822 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12850 ^ (_12850 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12639), mix(float((_12878 ^ (_12878 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12906 ^ (_12906 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12639), _12655), _12630.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_13023 ^ (_13023 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13051 ^ (_13051 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12952), mix(float((_13079 ^ (_13079 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13107 ^ (_13107 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12952), _12968), mix(mix(float((_13135 ^ (_13135 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13163 ^ (_13163 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12952), mix(float((_13191 ^ (_13191 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13219 ^ (_13219 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12952), _12968), _12943.z) * 0.3499999940395355224609375));
                float3 _12582 = mix((_3699._m4.xyz * (0.449999988079071044921875 + _12559)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_13336 ^ (_13336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13364 ^ (_13364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13265), mix(float((_13392 ^ (_13392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13420 ^ (_13420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13265), _13281), mix(mix(float((_13448 ^ (_13448 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13476 ^ (_13476 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13265), mix(float((_13504 ^ (_13504 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13532 ^ (_13532 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13265), _13281), _13256.z))), (_3699._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_12516 - (_3699._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _13562 = _11952 / float2(fast::max(_11954, 9.9999997473787516355514526367188e-05));
                float3 _13570 = float3(_13562 * 6.0, (_11954 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13631 = floor(_13570);
                float3 _13634 = _13570 - _13631;
                float3 _13642 = (_13634 * _13634) * (float3(3.0) - (_13634 * 2.0));
                uint3 _13709 = uint3(int3(_13631));
                uint _13722 = (((_13709.x * 1597334677u) ^ (_13709.y * 3812015801u)) ^ (_13709.z * 2798796415u)) * 1597334677u;
                uint3 _13737 = uint3(int3(_13631 + float3(1.0, 0.0, 0.0)));
                uint _13750 = (((_13737.x * 1597334677u) ^ (_13737.y * 3812015801u)) ^ (_13737.z * 2798796415u)) * 1597334677u;
                float _13651 = _13642.x;
                uint3 _13765 = uint3(int3(_13631 + float3(0.0, 1.0, 0.0)));
                uint _13778 = (((_13765.x * 1597334677u) ^ (_13765.y * 3812015801u)) ^ (_13765.z * 2798796415u)) * 1597334677u;
                uint3 _13793 = uint3(int3(_13631 + float3(1.0, 1.0, 0.0)));
                uint _13806 = (((_13793.x * 1597334677u) ^ (_13793.y * 3812015801u)) ^ (_13793.z * 2798796415u)) * 1597334677u;
                float _13667 = _13642.y;
                uint3 _13821 = uint3(int3(_13631 + float3(0.0, 0.0, 1.0)));
                uint _13834 = (((_13821.x * 1597334677u) ^ (_13821.y * 3812015801u)) ^ (_13821.z * 2798796415u)) * 1597334677u;
                uint3 _13849 = uint3(int3(_13631 + float3(1.0, 0.0, 1.0)));
                uint _13862 = (((_13849.x * 1597334677u) ^ (_13849.y * 3812015801u)) ^ (_13849.z * 2798796415u)) * 1597334677u;
                uint3 _13877 = uint3(int3(_13631 + float3(0.0, 1.0, 1.0)));
                uint _13890 = (((_13877.x * 1597334677u) ^ (_13877.y * 3812015801u)) ^ (_13877.z * 2798796415u)) * 1597334677u;
                uint3 _13905 = uint3(int3(_13631 + float3(1.0)));
                uint _13918 = (((_13905.x * 1597334677u) ^ (_13905.y * 3812015801u)) ^ (_13905.z * 2798796415u)) * 1597334677u;
                float3 _13579 = float3(_13562 * 15.0, (_11954 * 5.0) + 9.30000019073486328125);
                float3 _13944 = floor(_13579);
                float3 _13947 = _13579 - _13944;
                float3 _13955 = (_13947 * _13947) * (float3(3.0) - (_13947 * 2.0));
                uint3 _14022 = uint3(int3(_13944));
                uint _14035 = (((_14022.x * 1597334677u) ^ (_14022.y * 3812015801u)) ^ (_14022.z * 2798796415u)) * 1597334677u;
                uint3 _14050 = uint3(int3(_13944 + float3(1.0, 0.0, 0.0)));
                uint _14063 = (((_14050.x * 1597334677u) ^ (_14050.y * 3812015801u)) ^ (_14050.z * 2798796415u)) * 1597334677u;
                float _13964 = _13955.x;
                uint3 _14078 = uint3(int3(_13944 + float3(0.0, 1.0, 0.0)));
                uint _14091 = (((_14078.x * 1597334677u) ^ (_14078.y * 3812015801u)) ^ (_14078.z * 2798796415u)) * 1597334677u;
                uint3 _14106 = uint3(int3(_13944 + float3(1.0, 1.0, 0.0)));
                uint _14119 = (((_14106.x * 1597334677u) ^ (_14106.y * 3812015801u)) ^ (_14106.z * 2798796415u)) * 1597334677u;
                float _13980 = _13955.y;
                uint3 _14134 = uint3(int3(_13944 + float3(0.0, 0.0, 1.0)));
                uint _14147 = (((_14134.x * 1597334677u) ^ (_14134.y * 3812015801u)) ^ (_14134.z * 2798796415u)) * 1597334677u;
                uint3 _14162 = uint3(int3(_13944 + float3(1.0, 0.0, 1.0)));
                uint _14175 = (((_14162.x * 1597334677u) ^ (_14162.y * 3812015801u)) ^ (_14162.z * 2798796415u)) * 1597334677u;
                uint3 _14190 = uint3(int3(_13944 + float3(0.0, 1.0, 1.0)));
                uint _14203 = (((_14190.x * 1597334677u) ^ (_14190.y * 3812015801u)) ^ (_14190.z * 2798796415u)) * 1597334677u;
                uint3 _14218 = uint3(int3(_13944 + float3(1.0)));
                uint _14231 = (((_14218.x * 1597334677u) ^ (_14218.y * 3812015801u)) ^ (_14218.z * 2798796415u)) * 1597334677u;
                float _13596 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_14035 ^ (_14035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14063 ^ (_14063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13964), mix(float((_14091 ^ (_14091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14119 ^ (_14119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13964), _13980), mix(mix(float((_14147 ^ (_14147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14175 ^ (_14175 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13964), mix(float((_14203 ^ (_14203 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14231 ^ (_14231 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13964), _13980), _13955.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _11954);
                float _13605 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13722 ^ (_13722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13750 ^ (_13750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13651), mix(float((_13778 ^ (_13778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13806 ^ (_13806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13651), _13667), mix(mix(float((_13834 ^ (_13834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13862 ^ (_13862 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13651), mix(float((_13890 ^ (_13890 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13918 ^ (_13918 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13651), _13667), _13642.z)) - 1.0), 24.0) + _13596) * smoothstep(_3699._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _11954);
                _26167 = _12104;
                _26165 = 1.0 - _12104;
                _26161 = mix(mix(float3(0.0040000001899898052215576171875), _12582 * (1.0 - ((_3699._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _12516))), float3(smoothstep(_3699._m5.w - 0.02500000037252902984619140625, _3699._m5.w + 0.02500000037252902984619140625, _12516))), mix(_3699._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _11954))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13605 * _3699._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3699._m6.x)), float3(_12104));
            }
            else
            {
                float2 _14261 = _11952 / float2(fast::max(_11954, 9.9999997473787516355514526367188e-05));
                float3 _14269 = float3(_14261 * 6.0, (_11954 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _14330 = floor(_14269);
                float3 _14333 = _14269 - _14330;
                float3 _14341 = (_14333 * _14333) * (float3(3.0) - (_14333 * 2.0));
                uint3 _14408 = uint3(int3(_14330));
                uint _14421 = (((_14408.x * 1597334677u) ^ (_14408.y * 3812015801u)) ^ (_14408.z * 2798796415u)) * 1597334677u;
                uint3 _14436 = uint3(int3(_14330 + float3(1.0, 0.0, 0.0)));
                uint _14449 = (((_14436.x * 1597334677u) ^ (_14436.y * 3812015801u)) ^ (_14436.z * 2798796415u)) * 1597334677u;
                float _14350 = _14341.x;
                uint3 _14464 = uint3(int3(_14330 + float3(0.0, 1.0, 0.0)));
                uint _14477 = (((_14464.x * 1597334677u) ^ (_14464.y * 3812015801u)) ^ (_14464.z * 2798796415u)) * 1597334677u;
                uint3 _14492 = uint3(int3(_14330 + float3(1.0, 1.0, 0.0)));
                uint _14505 = (((_14492.x * 1597334677u) ^ (_14492.y * 3812015801u)) ^ (_14492.z * 2798796415u)) * 1597334677u;
                float _14366 = _14341.y;
                uint3 _14520 = uint3(int3(_14330 + float3(0.0, 0.0, 1.0)));
                uint _14533 = (((_14520.x * 1597334677u) ^ (_14520.y * 3812015801u)) ^ (_14520.z * 2798796415u)) * 1597334677u;
                uint3 _14548 = uint3(int3(_14330 + float3(1.0, 0.0, 1.0)));
                uint _14561 = (((_14548.x * 1597334677u) ^ (_14548.y * 3812015801u)) ^ (_14548.z * 2798796415u)) * 1597334677u;
                uint3 _14576 = uint3(int3(_14330 + float3(0.0, 1.0, 1.0)));
                uint _14589 = (((_14576.x * 1597334677u) ^ (_14576.y * 3812015801u)) ^ (_14576.z * 2798796415u)) * 1597334677u;
                uint3 _14604 = uint3(int3(_14330 + float3(1.0)));
                uint _14617 = (((_14604.x * 1597334677u) ^ (_14604.y * 3812015801u)) ^ (_14604.z * 2798796415u)) * 1597334677u;
                float3 _14278 = float3(_14261 * 15.0, (_11954 * 5.0) + 9.30000019073486328125);
                float3 _14643 = floor(_14278);
                float3 _14646 = _14278 - _14643;
                float3 _14654 = (_14646 * _14646) * (float3(3.0) - (_14646 * 2.0));
                uint3 _14721 = uint3(int3(_14643));
                uint _14734 = (((_14721.x * 1597334677u) ^ (_14721.y * 3812015801u)) ^ (_14721.z * 2798796415u)) * 1597334677u;
                uint3 _14749 = uint3(int3(_14643 + float3(1.0, 0.0, 0.0)));
                uint _14762 = (((_14749.x * 1597334677u) ^ (_14749.y * 3812015801u)) ^ (_14749.z * 2798796415u)) * 1597334677u;
                float _14663 = _14654.x;
                uint3 _14777 = uint3(int3(_14643 + float3(0.0, 1.0, 0.0)));
                uint _14790 = (((_14777.x * 1597334677u) ^ (_14777.y * 3812015801u)) ^ (_14777.z * 2798796415u)) * 1597334677u;
                uint3 _14805 = uint3(int3(_14643 + float3(1.0, 1.0, 0.0)));
                uint _14818 = (((_14805.x * 1597334677u) ^ (_14805.y * 3812015801u)) ^ (_14805.z * 2798796415u)) * 1597334677u;
                float _14679 = _14654.y;
                uint3 _14833 = uint3(int3(_14643 + float3(0.0, 0.0, 1.0)));
                uint _14846 = (((_14833.x * 1597334677u) ^ (_14833.y * 3812015801u)) ^ (_14833.z * 2798796415u)) * 1597334677u;
                uint3 _14861 = uint3(int3(_14643 + float3(1.0, 0.0, 1.0)));
                uint _14874 = (((_14861.x * 1597334677u) ^ (_14861.y * 3812015801u)) ^ (_14861.z * 2798796415u)) * 1597334677u;
                uint3 _14889 = uint3(int3(_14643 + float3(0.0, 1.0, 1.0)));
                uint _14902 = (((_14889.x * 1597334677u) ^ (_14889.y * 3812015801u)) ^ (_14889.z * 2798796415u)) * 1597334677u;
                uint3 _14917 = uint3(int3(_14643 + float3(1.0)));
                uint _14930 = (((_14917.x * 1597334677u) ^ (_14917.y * 3812015801u)) ^ (_14917.z * 2798796415u)) * 1597334677u;
                float _14295 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_14734 ^ (_14734 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14762 ^ (_14762 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14663), mix(float((_14790 ^ (_14790 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14818 ^ (_14818 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14663), _14679), mix(mix(float((_14846 ^ (_14846 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14874 ^ (_14874 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14663), mix(float((_14902 ^ (_14902 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14930 ^ (_14930 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14663), _14679), _14654.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _11954);
                float _14304 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_14421 ^ (_14421 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14449 ^ (_14449 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14350), mix(float((_14477 ^ (_14477 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14505 ^ (_14505 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14350), _14366), mix(mix(float((_14533 ^ (_14533 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14561 ^ (_14561 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14350), mix(float((_14589 ^ (_14589 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14617 ^ (_14617 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14350), _14366), _14341.z)) - 1.0), 24.0) + _14295) * smoothstep(_3699._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _11954);
                _26167 = 1.0;
                _26165 = 0.0;
                _26161 = mix(_3699._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _11954))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_14304 * _3699._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3699._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3699._m4.w, _3699._m4.w + 0.070000000298023223876953125, _11954))));
            }
            float _12164 = _11952.y;
            float _12179 = _11960 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_11952.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _12164)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_12164))));
            float _12181 = mix(1.0, _12179, 0.60000002384185791015625);
            float _12184 = dot(_6310, _6292);
            float3 _12218 = mix(_6310, _26156, float3(_26165));
            float3 _12222 = reflect(-_6299, _6310);
            bool _14947 = _396._m29.x > 0.5;
            float3 _26185;
            float3 _26192;
            if (_14947)
            {
                float _15014 = _12218.x;
                float _15019 = _12218.z;
                float _15021 = (_396._m29.z * _15014) - (_396._m29.w * _15019);
                float _15023 = _12218.y;
                float _15034 = (_396._m29.w * _15014) + (_396._m29.z * _15019);
                float _15052 = 1.09254801273345947265625 * _15021;
                spvUnsafeArray<float, 9> _23428 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _15023, 0.48860299587249755859375 * _15034, 0.48860299587249755859375 * _15021, _15052 * _15023, (1.09254801273345947265625 * _15023) * _15034, 0.3153919875621795654296875 * (((3.0 * _15034) * _15034) - 1.0), _15052 * _15034, 0.546274006366729736328125 * ((_15021 * _15021) - (_15023 * _15023)) });
                spvUnsafeArray<float, 9> _14966 = _23428;
                float3 _26170;
                _26170 = float3(0.0);
                for (int _26169 = 0; _26169 < 9; )
                {
                    _26170 += (_2416.read(uint2((int2(496, 256) + int2(_26169, 0))), 0).xyz * _14966[_26169]);
                    _26169++;
                    continue;
                }
                float _15147 = _12222.x;
                float _15152 = _12222.z;
                float2 _15184 = float2((precise::atan2((_396._m29.z * _15147) - (_396._m29.w * _15152), -((_396._m29.w * _15147) + (_396._m29.z * _15152))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_12222.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _15205 = (_15184 * float2(512.0, 256.0)) - float2(0.5);
                float2 _15207 = floor(_15205);
                float2 _15210 = _15205 - _15207;
                int _15213 = int(_15207.x);
                int _15216 = int(_15207.y);
                int _26171;
                if (_15213 < 0)
                {
                    _26171 = _15213 + 512;
                }
                else
                {
                    _26171 = _15213;
                }
                int _26172;
                if (_26171 >= 512)
                {
                    _26172 = _26171 - 512;
                }
                else
                {
                    _26172 = _26171;
                }
                int _15236 = _26172 + 1;
                int _27288 = (_15236 == 512) ? 0 : _15236;
                int _15251 = min((_15216 + 1), 255);
                int _15253 = max(_15216, 0);
                float3 _15306 = float3(_15210.x);
                float2 _15338 = (_15184 * float2(256.0, 128.0)) - float2(0.5);
                float2 _15340 = floor(_15338);
                float2 _15343 = _15338 - _15340;
                int _15346 = int(_15340.x);
                int _15349 = int(_15340.y);
                int _26178;
                if (_15346 < 0)
                {
                    _26178 = _15346 + 256;
                }
                else
                {
                    _26178 = _15346;
                }
                int _26179;
                if (_26178 >= 256)
                {
                    _26179 = _26178 - 256;
                }
                else
                {
                    _26179 = _26178;
                }
                int _15369 = _26179 + 1;
                int _27289 = (_15369 == 256) ? 0 : _15369;
                int _15384 = min((_15349 + 1), 127);
                int _15386 = max(_15349, 0);
                float3 _15439 = float3(_15343.x);
                _26192 = mix(mix(mix(_2416.read(uint2(int2(_26172, _15253)), 0).xyz, _2416.read(uint2(int2(_27288, _15253)), 0).xyz, _15306), mix(_2416.read(uint2(int2(_26172, _15251)), 0).xyz, _2416.read(uint2(int2(_27288, _15251)), 0).xyz, _15306), float3(_15210.y)), mix(mix(_2416.read(uint2((int2(0, 256) + int2(_26179, _15386))), 0).xyz, _2416.read(uint2((int2(0, 256) + int2(_27289, _15386))), 0).xyz, _15439), mix(_2416.read(uint2((int2(0, 256) + int2(_26179, _15384))), 0).xyz, _2416.read(uint2((int2(0, 256) + int2(_27289, _15384))), 0).xyz, _15439), float3(_15343.y)), float3(0.3499999940395355224609375)) * _396._m29.y;
                _26185 = fast::max(_26170, float3(0.0)) * _396._m29.y;
            }
            else
            {
                float3 _15467 = mix(_396._m9.xyz, _396._m8.xyz, float3((_12218.y * 0.5) + 0.5)) * _396._m8.w;
                _26192 = mix(mix(_396._m9.xyz, _396._m8.xyz, float3((_12222.y * 0.5) + 0.5)) * _396._m8.w, _15467, float3(0.070000000298023223876953125));
                _26185 = _15467;
            }
            float3 _12234 = (((float3((fast::max((dot(_26156, _6292) * 0.64999997615814208984375) + (_12184 * 0.3499999940395355224609375), 0.0) * _26165) + (fast::max((_12184 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _26167)) * _6354) * _25533) * _12181) + ((_26185 * _25548) * _12179);
            float _12238 = fast::max(dot(_6310, _6299), 9.9999997473787516355514526367188e-05);
            float _12244 = fast::clamp(_12184, 0.0, 1.0);
            float _12257 = fast::clamp(dot(_6310, _6304), 0.0, 1.0);
            float _15510 = ((_12257 * _12257) * (-0.999975979328155517578125)) + 1.0;
            float _15534 = sqrt(((_12238 * _12238) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _12275 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6299, _6304), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _15510) * _15510) * fast::max((_12244 * _15534) + (_12238 * sqrt(((_12244 * _12244) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _12244) * _6354) * _25533) * _12181;
            float3 _26204;
            float3 _26218;
            if (_396._m13.w > 0.5)
            {
                float2 _15579 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
                uint _15607 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _15579.y) * _396._m13.x) + _15579.x);
                uint _15609 = _15607 >> uint(2);
                uint _15611 = _15607 & 3u;
                uint _15615 = _3584._m0[_15609][_15611] & 65535u;
                uint _15617 = _3584._m0[_15609][_15611] >> uint(16);
                float3 _26205;
                float3 _26219;
                _26219 = _12234;
                _26205 = _12275;
                for (uint _26201 = _15615; _26201 < (_15615 + _15617); )
                {
                    uint _15623 = _26201 / 3u;
                    uint _15636 = (_3605._m0[_15623 >> uint(2)][_15623 & 3u] >> ((_26201 - (_15623 * 3u)) * 10u)) & 1023u;
                    float3 _15653 = _3449._m0[_15636].xyz - in.m_3456;
                    float _15656 = dot(_15653, _15653);
                    float _15660 = _15656 * _3449._m0[_15636].w;
                    float _15665 = fast::clamp(1.0 - (_15660 * _15660), 0.0, 1.0);
                    float3 _15670 = _15653 * rsqrt(fast::max(_15656, 9.9999999392252902907785028219223e-09));
                    float _15688 = fast::clamp((dot(-_15670, _3491._m0[_15636].xyz) * _3483._m0[_15636].w) + _3491._m0[_15636].w, 0.0, 1.0);
                    float3 _12301 = (_3483._m0[_15636].xyz * ((((_15665 * _15665) * _15688) * _15688) / fast::max(_15656, 9.9999997473787516355514526367188e-05))) * _12181;
                    float _12305 = dot(_6310, _15670);
                    float3 _12336 = fast::normalize(_15670 + _6299);
                    float _12338 = fast::clamp(_12305, 0.0, 1.0);
                    float _12351 = fast::clamp(dot(_6310, _12336), 0.0, 1.0);
                    float _15727 = ((_12351 * _12351) * (-0.999975979328155517578125)) + 1.0;
                    _26219 += (float3((fast::max((dot(_26156, _15670) * 0.64999997615814208984375) + (_12305 * 0.3499999940395355224609375), 0.0) * _26165) + (fast::max((_12305 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _26167)) * _12301);
                    _26205 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6299, _12336), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _15727) * _15727) * fast::max((_12338 * _15534) + (_12238 * sqrt(((_12338 * _12338) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _12338) * _12301);
                    _26201++;
                    continue;
                }
                _26218 = _26219;
                _26204 = _26205;
            }
            else
            {
                _26218 = _12234;
                _26204 = _12275;
            }
            float2 _26202;
            if (_14947)
            {
                _26202 = _2522.sample(_2524, (((float2(_12238, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _26202 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _12238)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _12383 = (float3(0.02500000037252902984619140625) * _26202.x) + float3(_26202.y);
            float3 _12391 = _26204 + ((_12383 * _26192) * mix(1.0, _12179, 0.699999988079071044921875));
            _26576 = _12391;
            _26400 = (((_26161 * _25490) * _26218) * (float3(1.0) - _12383)) + _12391;
        }
        else
        {
            float3 _25551;
            do
            {
                if ((_3699._m3.x <= 0.0) || (_3699._m3.y <= 0.0))
                {
                    _25551 = _24691;
                    break;
                }
                float3 _16337 = dfdx(in.m_2870);
                float3 _16339 = dfdy(in.m_2870);
                float _16346 = fast::max(length(_16337), length(_16339)) * _3699._m3.y;
                float _16349 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _16346);
                if (_16349 <= 0.0)
                {
                    _25551 = _24691;
                    break;
                }
                float3 _16357 = in.m_2870 * _3699._m3.y;
                float3 _16468 = floor(_16357);
                float3 _16471 = _16357 - _16468;
                float3 _16479 = (_16471 * _16471) * (float3(3.0) - (_16471 * 2.0));
                uint3 _16678 = uint3(int3(_16468));
                uint _16691 = (((_16678.x * 1597334677u) ^ (_16678.y * 3812015801u)) ^ (_16678.z * 2798796415u)) * 1597334677u;
                float _16698 = float((_16691 ^ (_16691 >> uint(16))) & 65535u);
                float _16699 = _16698 * 1.525902189314365386962890625e-05;
                uint3 _16706 = uint3(int3(_16468 + float3(1.0, 0.0, 0.0)));
                uint _16719 = (((_16706.x * 1597334677u) ^ (_16706.y * 3812015801u)) ^ (_16706.z * 2798796415u)) * 1597334677u;
                float _16727 = float((_16719 ^ (_16719 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16734 = uint3(int3(_16468 + float3(0.0, 1.0, 0.0)));
                uint _16747 = (((_16734.x * 1597334677u) ^ (_16734.y * 3812015801u)) ^ (_16734.z * 2798796415u)) * 1597334677u;
                float _16755 = float((_16747 ^ (_16747 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16762 = uint3(int3(_16468 + float3(1.0, 1.0, 0.0)));
                uint _16775 = (((_16762.x * 1597334677u) ^ (_16762.y * 3812015801u)) ^ (_16762.z * 2798796415u)) * 1597334677u;
                float _16783 = float((_16775 ^ (_16775 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16790 = uint3(int3(_16468 + float3(0.0, 0.0, 1.0)));
                uint _16803 = (((_16790.x * 1597334677u) ^ (_16790.y * 3812015801u)) ^ (_16790.z * 2798796415u)) * 1597334677u;
                float _16811 = float((_16803 ^ (_16803 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16818 = uint3(int3(_16468 + float3(1.0, 0.0, 1.0)));
                uint _16831 = (((_16818.x * 1597334677u) ^ (_16818.y * 3812015801u)) ^ (_16818.z * 2798796415u)) * 1597334677u;
                float _16839 = float((_16831 ^ (_16831 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16846 = uint3(int3(_16468 + float3(0.0, 1.0, 1.0)));
                uint _16859 = (((_16846.x * 1597334677u) ^ (_16846.y * 3812015801u)) ^ (_16846.z * 2798796415u)) * 1597334677u;
                float _16867 = float((_16859 ^ (_16859 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16874 = uint3(int3(_16468 + float3(1.0)));
                uint _16887 = (((_16874.x * 1597334677u) ^ (_16874.y * 3812015801u)) ^ (_16874.z * 2798796415u)) * 1597334677u;
                float _16511 = _16727 - _16699;
                float _16514 = _16755 - _16699;
                float _16517 = _16811 - _16699;
                float _16520 = _16699 - _16727;
                float _16524 = (_16520 - _16755) + _16783;
                float _16531 = ((_16699 - _16755) - _16811) + _16867;
                float _16538 = (_16520 - _16811) + _16839;
                float _16554 = (((((((_16698 * (-1.525902189314365386962890625e-05)) + _16727) + _16755) - _16783) + _16811) - _16839) - _16867) + (float((_16887 ^ (_16887 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _16558 = _16479.x;
                float _16563 = _16479.y;
                float _16568 = _16479.z;
                float _16574 = _16524 * _16558;
                float _16582 = _16531 * _16563;
                float _16590 = _16538 * _16568;
                float _16601 = (_16554 * _16558) * _16563;
                float _16605 = ((((((_16699 + (_16511 * _16558)) + (_16514 * _16563)) + (_16517 * _16568)) + (_16574 * _16563)) + (_16582 * _16568)) + (_16590 * _16558)) + (_16601 * _16568);
                float _16362 = 1.0 - _16605;
                float3 _16374 = (_16357 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _16928 = floor(_16374);
                float3 _16931 = _16374 - _16928;
                float3 _16939 = (_16931 * _16931) * (float3(3.0) - (_16931 * 2.0));
                uint3 _17138 = uint3(int3(_16928));
                uint _17151 = (((_17138.x * 1597334677u) ^ (_17138.y * 3812015801u)) ^ (_17138.z * 2798796415u)) * 1597334677u;
                float _17158 = float((_17151 ^ (_17151 >> uint(16))) & 65535u);
                float _17159 = _17158 * 1.525902189314365386962890625e-05;
                uint3 _17166 = uint3(int3(_16928 + float3(1.0, 0.0, 0.0)));
                uint _17179 = (((_17166.x * 1597334677u) ^ (_17166.y * 3812015801u)) ^ (_17166.z * 2798796415u)) * 1597334677u;
                float _17187 = float((_17179 ^ (_17179 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17194 = uint3(int3(_16928 + float3(0.0, 1.0, 0.0)));
                uint _17207 = (((_17194.x * 1597334677u) ^ (_17194.y * 3812015801u)) ^ (_17194.z * 2798796415u)) * 1597334677u;
                float _17215 = float((_17207 ^ (_17207 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17222 = uint3(int3(_16928 + float3(1.0, 1.0, 0.0)));
                uint _17235 = (((_17222.x * 1597334677u) ^ (_17222.y * 3812015801u)) ^ (_17222.z * 2798796415u)) * 1597334677u;
                float _17243 = float((_17235 ^ (_17235 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17250 = uint3(int3(_16928 + float3(0.0, 0.0, 1.0)));
                uint _17263 = (((_17250.x * 1597334677u) ^ (_17250.y * 3812015801u)) ^ (_17250.z * 2798796415u)) * 1597334677u;
                float _17271 = float((_17263 ^ (_17263 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17278 = uint3(int3(_16928 + float3(1.0, 0.0, 1.0)));
                uint _17291 = (((_17278.x * 1597334677u) ^ (_17278.y * 3812015801u)) ^ (_17278.z * 2798796415u)) * 1597334677u;
                float _17299 = float((_17291 ^ (_17291 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17306 = uint3(int3(_16928 + float3(0.0, 1.0, 1.0)));
                uint _17319 = (((_17306.x * 1597334677u) ^ (_17306.y * 3812015801u)) ^ (_17306.z * 2798796415u)) * 1597334677u;
                float _17327 = float((_17319 ^ (_17319 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _17334 = uint3(int3(_16928 + float3(1.0)));
                uint _17347 = (((_17334.x * 1597334677u) ^ (_17334.y * 3812015801u)) ^ (_17334.z * 2798796415u)) * 1597334677u;
                float _16980 = _17159 - _17187;
                float _16984 = (_16980 - _17215) + _17243;
                float _16991 = ((_17159 - _17215) - _17271) + _17327;
                float _16998 = (_16980 - _17271) + _17299;
                float _17014 = (((((((_17158 * (-1.525902189314365386962890625e-05)) + _17187) + _17215) - _17243) + _17271) - _17299) - _17327) + (float((_17347 ^ (_17347 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _17018 = _16939.x;
                float _17023 = _16939.y;
                float _17028 = _16939.z;
                float3 _16391 = ((float4(_16605, ((_16471 * 6.0) * (float3(1.0) - _16471)) * float3(((_16511 + (_16524 * _16563)) + _16590) + ((_16554 * _16563) * _16568), ((_16514 + (_16531 * _16568)) + _16574) + ((_16554 * _16568) * _16558), ((_16517 + (_16538 * _16558)) + _16582) + _16601)).yzw * (((4.0 * _16362) * _16362) * _16362)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_27266, ((_16931 * 6.0) * (float3(1.0) - _16931)) * float3((((_17187 - _17159) + (_16984 * _17023)) + (_16998 * _17028)) + ((_17014 * _17023) * _17028), (((_17215 - _17159) + (_16991 * _17028)) + (_16984 * _17018)) + ((_17014 * _17028) * _17018), (((_17271 - _17159) + (_16998 * _17018)) + (_16991 * _17023)) + ((_17014 * _17018) * _17023))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _16346 * 2.900000095367431640625)))) * ((0.25 * _3699._m3.x) * _16349);
                float3 _16399 = dfdx(in.m_3456);
                float3 _16401 = dfdy(in.m_3456);
                float3 _16404 = cross(_16401, _24691);
                float _16410 = dot(_16399, _16404);
                float _16412 = abs(_16410);
                if (_16412 < 9.9999996826552253889678874634872e-21)
                {
                    _25551 = _24691;
                    break;
                }
                _25551 = fast::normalize((_24691 * _16412) - (((_16404 * dot(_16391, _16337)) + (cross(_24691, _16399) * dot(_16391, _16339))) * sign(_16410)));
                break;
            } while(false);
            float _15937 = fast::max(dot(_25551, _6299), 9.9999997473787516355514526367188e-05);
            float3 _15945 = mix(float3(0.0280000008642673492431640625), _25490, float3(_25550));
            float3 _15951 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3699._m0.w, float3(0.0), float3(1.0));
            bool _15954 = _3699._m0.w > 0.0;
            bool _15960;
            if (_15954)
            {
                _15960 = _3699._m1.x > 0.0;
            }
            else
            {
                _15960 = _15954;
            }
            bool _15967 = _15960 && (isunordered(_3699._m1.w, 0.5) || _3699._m1.w <= 0.5);
            float _25552;
            if (_15960)
            {
                _25552 = _3699._m1.y;
            }
            else
            {
                _25552 = 0.0;
            }
            bool _15977 = _25552 > 0.0;
            float _25553;
            if (_15967 || _15977)
            {
                _25553 = fast::clamp(length(fwidth(_6310)) / fast::max(length(fwidth(in.m_3456)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _25553 = 0.0;
            }
            float _15991 = fast::max(_25553, 2.0);
            spvUnsafeArray<float3, 2> _3951;
            spvUnsafeArray<float3, 2> _3958;
            spvUnsafeArray<float3, 2> _3964;
            spvUnsafeArray<float3, 2> _3971;
            if (_15967)
            {
                float3 _17368 = (_3699._m0.xyz * (_3699._m1.x * 0.5)) * _25553;
                for (int _25554 = 0; _25554 < 2; )
                {
                    float3 _17378 = _17368 * ((_25554 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _17381 = _17378 * 1.35562622547149658203125;
                    _3951[_25554] = cos(_17381);
                    _3958[_25554] = sin(_17381);
                    float3 _17391 = _17378 * 2.8569700717926025390625;
                    _3964[_25554] = cos(_17391);
                    _3971[_25554] = sin(_17391);
                    _25554++;
                    continue;
                }
            }
            float3 _25560;
            if (_15967)
            {
                _25560 = fast::normalize(mix(_25551, _6310, float3(_15951.x)));
            }
            else
            {
                _25560 = _25551;
            }
            float3 _25562;
            if (_15967)
            {
                _25562 = fast::normalize(mix(_25551, _6310, float3(_15951.y * 0.60000002384185791015625)));
            }
            else
            {
                _25562 = _25551;
            }
            float3 _25564;
            if (_15967)
            {
                _25564 = fast::normalize(mix(_25551, _6310, float3(_15951.z * 0.4000000059604644775390625)));
            }
            else
            {
                _25564 = _25551;
            }
            float _16044 = dot(_25562, _6292);
            float3 _16048 = float3(dot(_25560, _6292), _16044, dot(_25564, _6292));
            float3 _25567;
            if (_15967)
            {
                float3 _17413 = fast::clamp(_16048, float3(-1.0), float3(1.0));
                float3 _17420 = sqrt(fast::max(float3(1.0) - (_17413 * _17413), float3(0.0)));
                float3 _25566;
                _25566 = float3(0.0);
                for (int _25565 = 0; _25565 < 2; )
                {
                    _25566 += ((((fast::max(_17413, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_17413 * _3951[_25565]) - (_17420 * _3958[_25565]), float3(0.0)) + fast::max((_17413 * _3951[_25565]) + (_17420 * _3958[_25565]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_17413 * _3964[_25565]) - (_17420 * _3971[_25565]), float3(0.0)) + fast::max((_17413 * _3964[_25565]) + (_17420 * _3971[_25565]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_25565 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _25565++;
                    continue;
                }
                _25567 = mix(fast::max(_16048, float3(0.0)), _25566, _15951);
            }
            else
            {
                _25567 = float3(fast::max(_16044, 0.0));
            }
            float3 _16065 = (_25567 * _6354) * _25533;
            float3 _25574;
            do
            {
                float _17534 = fast::clamp(dot(_25551, _6292), 0.0, 1.0);
                if (_17534 <= 0.0)
                {
                    _25574 = float3(0.0);
                    break;
                }
                float _17542 = fast::clamp(dot(_25551, _6304), 0.0, 1.0);
                float _17553 = fast::clamp(_25549 * _3699._m2.x, 0.04500000178813934326171875, 1.0);
                float _17556 = _17553 * _17553;
                float _17616 = _17556 * _17556;
                float _17619 = _17542 * _17542;
                float _17623 = (_17619 * (_17616 - 1.0)) + 1.0;
                float _17641 = _15937 * _15937;
                float _17643 = 1.0 - _17616;
                float _17652 = _17534 * _17534;
                float _17564 = (_17616 / ((3.1415927410125732421875 * _17623) * _17623)) * (0.5 / fast::max((_17534 * sqrt((_17641 * _17643) + _17616)) + (_15937 * sqrt((_17652 * _17643) + _17616)), 9.9999997473787516355514526367188e-06));
                float _25573;
                if (_3699._m2.w > 0.5)
                {
                    float _17573 = fast::clamp(_25549 * _3699._m2.y, 0.04500000178813934326171875, 1.0);
                    float _17576 = _17573 * _17573;
                    float _17671 = _17576 * _17576;
                    float _17678 = (_17619 * (_17671 - 1.0)) + 1.0;
                    float _17698 = 1.0 - _17671;
                    _25573 = mix(_17564, (_17671 / ((3.1415927410125732421875 * _17678) * _17678)) * (0.5 / fast::max((_17534 * sqrt((_17641 * _17698) + _17671)) + (_15937 * sqrt((_17652 * _17698) + _17671)), 9.9999997473787516355514526367188e-06)), _3699._m2.z);
                }
                else
                {
                    _25573 = _17564;
                }
                _25574 = (_15945 + ((float3(1.0) - _15945) * powr(1.0 - fast::clamp(dot(_6299, _6304), 0.0, 1.0), 5.0))) * ((_25573 * 3.1415927410125732421875) * _17534);
                break;
            } while(false);
            float3 _16078 = (_25574 * _6354) * _25533;
            bool _16089;
            if (_15977)
            {
                _16089 = dot(_6310, _6292) < 0.100000001490116119384765625;
            }
            else
            {
                _16089 = _15977;
            }
            bool _16095;
            if (_16089)
            {
                _16095 = _396._m4.w > 0.0;
            }
            else
            {
                _16095 = _16089;
            }
            float3 _25757;
            if (_16095)
            {
                float3 _25655;
                if (_6315)
                {
                    float3 _25654;
                    do
                    {
                        int _17747 = int(_396._m21.x);
                        if ((_396._m5.w < 0.5) || (_17747 == 0))
                        {
                            float _17855 = (1200.0 / _15991) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _17862 = (-_17855) * _17855;
                            _25654 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17862 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17862 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17862 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17862 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17862 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17862 * 0.13495276868343353271484375));
                            break;
                        }
                        float _17766 = dot(_396._m20.xyz, in.m_3456) + _396._m20.w;
                        int _25579;
                        _25579 = 0;
                        for (;;)
                        {
                            bool _17772 = _25579 < (_17747 - 1);
                            bool _17780;
                            if (_17772)
                            {
                                _17780 = _17766 > _396._m16[_25579];
                            }
                            else
                            {
                                _17780 = _17772;
                            }
                            if (_17780)
                            {
                                _25579++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_17766 > _396._m16[_25579])
                        {
                            float _17900 = (1200.0 / _15991) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _17907 = (-_17900) * _17900;
                            _25654 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17907 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17907 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17907 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17907 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17907 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17907 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _17952;
                        float3 _17804 = in.m_3456 - (_6310 * fast::max(_396._m18[_25579] * 2.0, 0.0040000001899898052215576171875));
                        float _25598;
                        do
                        {
                            _17952 = _396._m14[_25579];
                            float4 _17958 = _17952 * float4(_17804 + (_6292 * 0.0199999995529651641845703125), 1.0);
                            float _17961 = _17958.x;
                            bool _17962 = _17961 < 0.0;
                            bool _17969;
                            if (!_17962)
                            {
                                _17969 = _17961 > 1.0;
                            }
                            else
                            {
                                _17969 = _17962;
                            }
                            bool _17976;
                            if (!_17969)
                            {
                                _17976 = _17958.y < 0.0;
                            }
                            else
                            {
                                _17976 = _17969;
                            }
                            bool _17983;
                            if (!_17976)
                            {
                                _17983 = _17958.y > 1.0;
                            }
                            else
                            {
                                _17983 = _17976;
                            }
                            if (_17983)
                            {
                                _25598 = 1.0;
                                break;
                            }
                            float _18020;
                            float2 _17996 = float2(float(_25579 & 1), float(_25579 >> 1)) * _396._m23.xy;
                            float _17999 = fast::min(_17958.z, 1.0);
                            float _25581;
                            do
                            {
                                _18020 = _396._m25.z;
                                if (_18020 <= 0.0)
                                {
                                    _25581 = _396._m22.z;
                                    break;
                                }
                                _25581 = fast::max(_396._m25.w * (length(float3(_17952[0].x, _17952[1].x, _17952[2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _18070 = _17996 + (_17958.xy * _396._m23.xy);
                            float2 _18083 = _396._m22.xy * 0.5;
                            float4 _18096 = float4(_17996 + _18083, (_17996 + _396._m23.xy) - _18083);
                            float _25596;
                            do
                            {
                                int _18113 = int(_18020);
                                if (_18113 > 0)
                                {
                                    float2 _18147 = _396._m22.xy * _25581;
                                    float _18149 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18157 = 1.0 / float(_18113);
                                    float _25594;
                                    float _25595;
                                    float2 _25597;
                                    _25597 = float2(cos(_18149), sin(_18149));
                                    _25595 = 0.0;
                                    _25594 = 0.0;
                                    for (int _25593 = 0; _25593 < _18113; )
                                    {
                                        float _18168 = (float(_25593) + 0.5) * _18157;
                                        float2 _18172 = _25597 * sqrt(_18168);
                                        float _18175 = 1.0 - (0.5 * _18168);
                                        _25597 = float2((_25597.x * (-0.7373688220977783203125)) - (_25597.y * 0.675490319728851318359375), (_25597.x * 0.675490319728851318359375) + (_25597.y * (-0.7373688220977783203125)));
                                        _25595 += _18175;
                                        _25594 += (_18175 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18070 + (_18172 * _18147), _18096.xy, _18096.zw), _17999).xy, _17999));
                                        _25593++;
                                        continue;
                                    }
                                    _25596 = _25594 / _25595;
                                    break;
                                }
                                float _25592;
                                do
                                {
                                    int _18261 = int(_396._m22.z);
                                    if (_18261 <= 0)
                                    {
                                        _25592 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18070, _18096.xy, _18096.zw), _17999).xy, _17999);
                                        break;
                                    }
                                    float2 _18284 = (_18070 / _396._m22.xy) + float2(0.5);
                                    float2 _18285 = floor(_18284);
                                    float2 _18290 = _18284 - _18285;
                                    float2 _18293 = _18285 - float2(0.5);
                                    bool _18297 = _18261 == 1;
                                    spvUnsafeArray<float2, 3> _18245;
                                    spvUnsafeArray<float2, 3> _18246;
                                    if (_18297)
                                    {
                                        float2 _18300 = _18290 * 2.0;
                                        _18245[0] = float2(3.0) - _18300;
                                        _18245[1] = float2(1.0) + _18300;
                                        _18246[0] = ((float2(2.0) - _18290) / _18245[0]) - float2(1.0);
                                        _18246[1] = (_18290 / _18245[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18327 = _18290 * 3.0;
                                        _18245[0] = float2(4.0) - _18327;
                                        _18245[1] = float2(7.0);
                                        _18245[2] = float2(1.0) + _18327;
                                        _18246[0] = ((float2(3.0) - (_18290 * 2.0)) / _18245[0]) - float2(2.0);
                                        _18246[1] = (float2(3.0) + _18290) / _18245[1];
                                        _18246[2] = (_18290 / _18245[2]) + float2(2.0);
                                    }
                                    int _27291 = _18297 ? 2 : 3;
                                    int _25582;
                                    float _25585;
                                    _25585 = 0.0;
                                    _25582 = 0;
                                    float _25591;
                                    for (; _25582 < _27291; _25585 = _25591, _25582++)
                                    {
                                        _25591 = _25585;
                                        for (int _25588 = 0; _25588 < _27291; )
                                        {
                                            _25591 += ((_18245[_25588].x * _18245[_25582].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_18293 + float2(_18246[_25588].x, _18246[_25582].y)), _18096.xy, _18096.zw), _17999).xy, _17999));
                                            _25588++;
                                            continue;
                                        }
                                    }
                                    _25592 = _25585 * (_18297 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25596 = _25592;
                                break;
                            } while(false);
                            _25598 = _25596;
                            break;
                        } while(false);
                        if (_25598 <= 0.0)
                        {
                            _25654 = float3(0.0);
                            break;
                        }
                        float3 _25600;
                        float3 _25601;
                        _25601 = float3(1.0);
                        _25600 = float3(0.0);
                        float3 _17838;
                        float3 _18465;
                        spvUnsafeArray<float2, 3> _18774;
                        spvUnsafeArray<float2, 3> _18775;
                        for (int _25599 = 0; _25599 < 4; _25601 = _18465, _25600 = _17838, _25599++)
                        {
                            float _18429 = (_3804[_25599] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _18436 = (-_18429) * _18429;
                            _18465 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18436 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18436 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18436 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18436 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18436 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18436 * 0.13495276868343353271484375));
                            float _25631;
                            do
                            {
                                float4 _18487 = _17952 * float4(_17804 + (_6292 * _3804[_25599]), 1.0);
                                float _18490 = _18487.x;
                                bool _18491 = _18490 < 0.0;
                                bool _18498;
                                if (!_18491)
                                {
                                    _18498 = _18490 > 1.0;
                                }
                                else
                                {
                                    _18498 = _18491;
                                }
                                bool _18505;
                                if (!_18498)
                                {
                                    _18505 = _18487.y < 0.0;
                                }
                                else
                                {
                                    _18505 = _18498;
                                }
                                bool _18512;
                                if (!_18505)
                                {
                                    _18512 = _18487.y > 1.0;
                                }
                                else
                                {
                                    _18512 = _18505;
                                }
                                if (_18512)
                                {
                                    _25631 = 1.0;
                                    break;
                                }
                                float _18549;
                                float2 _18525 = float2(float(_25579 & 1), float(_25579 >> 1)) * _396._m23.xy;
                                float _18528 = fast::min(_18487.z, 1.0);
                                float _25614;
                                do
                                {
                                    _18549 = _396._m25.z;
                                    if (_18549 <= 0.0)
                                    {
                                        _25614 = _396._m22.z;
                                        break;
                                    }
                                    _25614 = fast::max(_396._m25.w * (length(float3(_17952[0].x, _17952[1].x, _17952[2].x)) / length(float3(_396._m14[0][0].x, _396._m14[0][1].x, _396._m14[0][2].x))), fast::min(_396._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _18599 = _18525 + (_18487.xy * _396._m23.xy);
                                float2 _18612 = _396._m22.xy * 0.5;
                                float4 _18625 = float4(_18525 + _18612, (_18525 + _396._m23.xy) - _18612);
                                float _25629;
                                do
                                {
                                    int _18642 = int(_18549);
                                    if (_18642 > 0)
                                    {
                                        float2 _18676 = _396._m22.xy * _25614;
                                        float _18678 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18686 = 1.0 / float(_18642);
                                        float _25627;
                                        float _25628;
                                        float2 _25630;
                                        _25630 = float2(cos(_18678), sin(_18678));
                                        _25628 = 0.0;
                                        _25627 = 0.0;
                                        for (int _25626 = 0; _25626 < _18642; )
                                        {
                                            float _18697 = (float(_25626) + 0.5) * _18686;
                                            float _18704 = 1.0 - (0.5 * _18697);
                                            float2 _18714 = fast::clamp(_18599 + ((_25630 * sqrt(_18697)) * _18676), _18625.xy, _18625.zw);
                                            _25630 = float2((_25630.x * (-0.7373688220977783203125)) - (_25630.y * 0.675490319728851318359375), (_25630.x * 0.675490319728851318359375) + (_25630.y * (-0.7373688220977783203125)));
                                            _25628 += _18704;
                                            _25627 += (_18704 * spvDepthCast(_416).sample_compare(_416Smplr, float3(_18714, _18528).xy, _18528));
                                            _25626++;
                                            continue;
                                        }
                                        _25629 = _25627 / _25628;
                                        break;
                                    }
                                    float _25625;
                                    do
                                    {
                                        int _18790 = int(_396._m22.z);
                                        if (_18790 <= 0)
                                        {
                                            _25625 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_18599, _18625.xy, _18625.zw), _18528).xy, _18528);
                                            break;
                                        }
                                        float2 _18813 = (_18599 / _396._m22.xy) + float2(0.5);
                                        float2 _18814 = floor(_18813);
                                        float2 _18819 = _18813 - _18814;
                                        float2 _18822 = _18814 - float2(0.5);
                                        bool _18826 = _18790 == 1;
                                        if (_18826)
                                        {
                                            float2 _18829 = _18819 * 2.0;
                                            _18774[0] = float2(3.0) - _18829;
                                            _18774[1] = float2(1.0) + _18829;
                                            _18775[0] = ((float2(2.0) - _18819) / _18774[0]) - float2(1.0);
                                            _18775[1] = (_18819 / _18774[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18856 = _18819 * 3.0;
                                            _18774[0] = float2(4.0) - _18856;
                                            _18774[1] = float2(7.0);
                                            _18774[2] = float2(1.0) + _18856;
                                            _18775[0] = ((float2(3.0) - (_18819 * 2.0)) / _18774[0]) - float2(2.0);
                                            _18775[1] = (float2(3.0) + _18819) / _18774[1];
                                            _18775[2] = (_18819 / _18774[2]) + float2(2.0);
                                        }
                                        int _27293 = _18826 ? 2 : 3;
                                        int _25615;
                                        float _25618;
                                        _25618 = 0.0;
                                        _25615 = 0;
                                        float _25624;
                                        for (; _25615 < _27293; _25618 = _25624, _25615++)
                                        {
                                            _25624 = _25618;
                                            for (int _25621 = 0; _25621 < _27293; )
                                            {
                                                _25624 += ((_18774[_25621].x * _18774[_25615].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_18822 + float2(_18775[_25621].x, _18775[_25615].y)), _18625.xy, _18625.zw), _18528).xy, _18528));
                                                _25621++;
                                                continue;
                                            }
                                        }
                                        _25625 = _25618 * (_18826 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _25629 = _25625;
                                    break;
                                } while(false);
                                _25631 = _25629;
                                break;
                            } while(false);
                            _17838 = _25600 + ((_25601 - _18465) * _25631);
                        }
                        _25654 = _25600;
                        break;
                    } while(false);
                    _25655 = _25654;
                }
                else
                {
                    float _18958 = (1200.0 / _15991) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                    float _18965 = (-_18958) * _18958;
                    _25655 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18965 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18965 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18965 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18965 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18965 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18965 * 0.13495276868343353271484375));
                }
                float _16112 = dot(_6310, _6292);
                _25757 = _16065 + ((_25655 * _6354) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _16112) * fast::clamp(0.300000011920928955078125 - _16112, 0.0, 1.0)) * _25552) * 2.0));
            }
            else
            {
                _25757 = _16065;
            }
            float3 _25756;
            float3 _25768;
            if (_396._m13.w > 0.5)
            {
                float2 _19030 = fast::clamp(floor(gl_FragCoord.xy * _396._m12.xy), float2(0.0), _396._m13.xy - float2(1.0));
                uint _19058 = uint((((fast::clamp(floor((log2(fast::max(dot(_396._m11.xyz, in.m_3456) + _396._m11.w, 9.9999999747524270787835121154785e-07)) * _396._m12.z) + _396._m12.w), 0.0, _396._m13.z - 1.0) * _396._m13.y) + _19030.y) * _396._m13.x) + _19030.x);
                uint _19060 = _19058 >> uint(2);
                uint _19062 = _19058 & 3u;
                uint _19066 = _3584._m0[_19060][_19062] & 65535u;
                uint _19068 = _3584._m0[_19060][_19062] >> uint(16);
                float3 _25758;
                float3 _25799;
                _25799 = _16078;
                _25758 = _25757;
                float3 _16198;
                spvUnsafeArray<float2, 3> _19632;
                spvUnsafeArray<float2, 3> _19633;
                spvUnsafeArray<float2, 3> _19995;
                spvUnsafeArray<float2, 3> _19996;
                spvUnsafeArray<float2, 3> _21099;
                spvUnsafeArray<float2, 3> _21100;
                spvUnsafeArray<float2, 3> _21462;
                spvUnsafeArray<float2, 3> _21463;
                spvUnsafeArray<float2, 3> _22162;
                spvUnsafeArray<float2, 3> _22163;
                spvUnsafeArray<float2, 3> _22525;
                spvUnsafeArray<float2, 3> _22526;
                float3 _27061;
                for (uint _25687 = _19066; _25687 < (_19066 + _19068); _25799 = _16198, _25758 = _27061, _25687++)
                {
                    uint _19074 = _25687 / 3u;
                    uint _19087 = (_3605._m0[_19074 >> uint(2)][_19074 & 3u] >> ((_25687 - (_19074 * 3u)) * 10u)) & 1023u;
                    float3 _19104 = _3449._m0[_19087].xyz - in.m_3456;
                    float _19107 = dot(_19104, _19104);
                    float _19111 = _19107 * _3449._m0[_19087].w;
                    float _19116 = fast::clamp(1.0 - (_19111 * _19111), 0.0, 1.0);
                    float3 _19121 = _19104 * rsqrt(fast::max(_19107, 9.9999999392252902907785028219223e-09));
                    float _19139 = fast::clamp((dot(-_19121, _3491._m0[_19087].xyz) * _3483._m0[_19087].w) + _3491._m0[_19087].w, 0.0, 1.0);
                    float3 _19152 = _3483._m0[_19087].xyz * ((((_19116 * _19116) * _19139) * _19139) / fast::max(_19107, 9.9999997473787516355514526367188e-05));
                    float _25837;
                    if (_6315)
                    {
                        float _25836;
                        do
                        {
                            uint _19190 = uint(_396._m21.z);
                            if (_19087 < _19190)
                            {
                                float _19212 = _396._m26[_19087].z * fast::max((_396._m15[_19087] * float4(in.m_3456, 1.0)).w, 0.0);
                                float4 _19236 = _396._m15[_19087] * float4((in.m_3456 + (_6310 * (_19212 * _396._m25.x))) + (_19121 * (_19212 * _396._m25.y)), 1.0);
                                float _19238 = _19236.w;
                                if (_19238 <= 0.0)
                                {
                                    _25836 = 1.0;
                                    break;
                                }
                                float3 _19247 = _19236.xyz / float3(_19238);
                                float _19249 = _19247.x;
                                bool _19250 = _19249 < 0.0;
                                bool _19257;
                                if (!_19250)
                                {
                                    _19257 = _19249 > 1.0;
                                }
                                else
                                {
                                    _19257 = _19250;
                                }
                                bool _19264;
                                if (!_19257)
                                {
                                    _19264 = _19247.y < 0.0;
                                }
                                else
                                {
                                    _19264 = _19257;
                                }
                                bool _19271;
                                if (!_19264)
                                {
                                    _19271 = _19247.y > 1.0;
                                }
                                else
                                {
                                    _19271 = _19264;
                                }
                                bool _19278;
                                if (!_19271)
                                {
                                    _19278 = _19247.z > 1.0;
                                }
                                else
                                {
                                    _19278 = _19271;
                                }
                                if (_19278)
                                {
                                    _25836 = 1.0;
                                    break;
                                }
                                float _19284 = _19247.z;
                                float2 _19457 = _396._m26[_19087].xy + (_19247.xy * _396._m23.zw);
                                float2 _19470 = _396._m22.xy * 0.5;
                                float4 _19483 = float4(_396._m26[_19087].xy + _19470, (_396._m26[_19087].xy + _396._m23.zw) - _19470);
                                float _25834;
                                do
                                {
                                    int _19500 = int(_396._m25.z);
                                    if (_19500 > 0)
                                    {
                                        float2 _19534 = _396._m22.xy * _396._m25.w;
                                        float _19536 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _19544 = 1.0 / float(_19500);
                                        float _25832;
                                        float _25833;
                                        float2 _25835;
                                        _25835 = float2(cos(_19536), sin(_19536));
                                        _25833 = 0.0;
                                        _25832 = 0.0;
                                        for (int _25831 = 0; _25831 < _19500; )
                                        {
                                            float _19555 = (float(_25831) + 0.5) * _19544;
                                            float2 _19559 = _25835 * sqrt(_19555);
                                            float _19562 = 1.0 - (0.5 * _19555);
                                            _25835 = float2((_25835.x * (-0.7373688220977783203125)) - (_25835.y * 0.675490319728851318359375), (_25835.x * 0.675490319728851318359375) + (_25835.y * (-0.7373688220977783203125)));
                                            _25833 += _19562;
                                            _25832 += (_19562 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19457 + (_19559 * _19534), _19483.xy, _19483.zw), _19284).xy, _19284));
                                            _25831++;
                                            continue;
                                        }
                                        _25834 = _25832 / _25833;
                                        break;
                                    }
                                    float _25830;
                                    do
                                    {
                                        int _19648 = int(_396._m22.z);
                                        if (_19648 <= 0)
                                        {
                                            float2 _19658 = fast::clamp(_19457, _19483.xy, _19483.zw);
                                            _25830 = spvDepthCast(_416).sample_compare(_416Smplr, float3(_19658, _19284).xy, _19284);
                                            break;
                                        }
                                        float2 _19671 = (_19457 / _396._m22.xy) + float2(0.5);
                                        float2 _19672 = floor(_19671);
                                        float2 _19677 = _19671 - _19672;
                                        float2 _19680 = _19672 - float2(0.5);
                                        bool _19684 = _19648 == 1;
                                        if (_19684)
                                        {
                                            float2 _19687 = _19677 * 2.0;
                                            _19632[0] = float2(3.0) - _19687;
                                            _19632[1] = float2(1.0) + _19687;
                                            _19633[0] = ((float2(2.0) - _19677) / _19632[0]) - float2(1.0);
                                            _19633[1] = (_19677 / _19632[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _19714 = _19677 * 3.0;
                                            _19632[0] = float2(4.0) - _19714;
                                            _19632[1] = float2(7.0);
                                            _19632[2] = float2(1.0) + _19714;
                                            _19633[0] = ((float2(3.0) - (_19677 * 2.0)) / _19632[0]) - float2(2.0);
                                            _19633[1] = (float2(3.0) + _19677) / _19632[1];
                                            _19633[2] = (_19677 / _19632[2]) + float2(2.0);
                                        }
                                        int _27295 = _19684 ? 2 : 3;
                                        int _25820;
                                        float _25823;
                                        _25823 = 0.0;
                                        _25820 = 0;
                                        float _25829;
                                        for (; _25820 < _27295; _25823 = _25829, _25820++)
                                        {
                                            _25829 = _25823;
                                            for (int _25826 = 0; _25826 < _27295; )
                                            {
                                                _25829 += ((_19632[_25826].x * _19632[_25820].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_19680 + float2(_19633[_25826].x, _19633[_25820].y)), _19483.xy, _19483.zw), _19284).xy, _19284));
                                                _25826++;
                                                continue;
                                            }
                                        }
                                        _25830 = _25823 * (_19684 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _25834 = _25830;
                                    break;
                                } while(false);
                                _25836 = _25834;
                                break;
                            }
                            uint _19296 = _19087 - _19190;
                            if (_19296 >= uint(_396._m21.w))
                            {
                                _25836 = 1.0;
                                break;
                            }
                            float _19317 = _396._m27[_19296].w * length(in.m_3456 - _396._m27[_19296].xyz);
                            float3 _19335 = ((in.m_3456 + (_6310 * (_19317 * _396._m25.x))) + (_19121 * (_19317 * _396._m25.y))) - _396._m27[_19296].xyz;
                            float3 _19337 = abs(_19335);
                            float _19339 = _19337.x;
                            float _19341 = _19337.y;
                            bool _19342 = _19339 >= _19341;
                            bool _19350;
                            if (_19342)
                            {
                                _19350 = _19339 >= _19337.z;
                            }
                            else
                            {
                                _19350 = _19342;
                            }
                            float _25800;
                            int _25802;
                            if (_19350)
                            {
                                _25802 = (_19335.x > 0.0) ? 0 : 1;
                                _25800 = _19339;
                            }
                            else
                            {
                                float _19362 = _19337.z;
                                bool _19363 = _19341 >= _19362;
                                int _25803;
                                if (_19363)
                                {
                                    _25803 = (_19335.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _25803 = (_19335.z > 0.0) ? 4 : 5;
                                }
                                _25802 = _25803;
                                _25800 = _19363 ? _19341 : _19362;
                            }
                            if (_25800 <= 0.0)
                            {
                                _25836 = 1.0;
                                break;
                            }
                            float2 _19400 = float2(dot(_19335, _1387[_25802]), dot(_19335, _1396[_25802])) / float2(_25800 * _396._m24.z);
                            float _19407 = _396._m28[_19296].z + (_396._m28[_19296].w / _25800);
                            if (_19407 > 1.0)
                            {
                                _25836 = 1.0;
                                break;
                            }
                            float2 _19425 = _396._m28[_19296].xy + (float2(float(spvSMod(_25802, 3)), float(_25802 / 3)) * _396._m24.xy);
                            float2 _19820 = _19425 + (float2(0.5 + (0.5 * _19400.x), 0.5 - (0.5 * _19400.y)) * _396._m24.xy);
                            float2 _19833 = _396._m22.xy * 0.5;
                            float4 _19846 = float4(_19425 + _19833, (_19425 + _396._m24.xy) - _19833);
                            float _25818;
                            do
                            {
                                int _19863 = int(_396._m25.z);
                                if (_19863 > 0)
                                {
                                    float2 _19897 = _396._m22.xy * _396._m25.w;
                                    float _19899 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _19907 = 1.0 / float(_19863);
                                    float _25816;
                                    float _25817;
                                    float2 _25819;
                                    _25819 = float2(cos(_19899), sin(_19899));
                                    _25817 = 0.0;
                                    _25816 = 0.0;
                                    for (int _25815 = 0; _25815 < _19863; )
                                    {
                                        float _19918 = (float(_25815) + 0.5) * _19907;
                                        float2 _19922 = _25819 * sqrt(_19918);
                                        float _19925 = 1.0 - (0.5 * _19918);
                                        _25819 = float2((_25819.x * (-0.7373688220977783203125)) - (_25819.y * 0.675490319728851318359375), (_25819.x * 0.675490319728851318359375) + (_25819.y * (-0.7373688220977783203125)));
                                        _25817 += _19925;
                                        _25816 += (_19925 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19820 + (_19922 * _19897), _19846.xy, _19846.zw), _19407).xy, _19407));
                                        _25815++;
                                        continue;
                                    }
                                    _25818 = _25816 / _25817;
                                    break;
                                }
                                float _25814;
                                do
                                {
                                    int _20011 = int(_396._m22.z);
                                    if (_20011 <= 0)
                                    {
                                        _25814 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_19820, _19846.xy, _19846.zw), _19407).xy, _19407);
                                        break;
                                    }
                                    float2 _20034 = (_19820 / _396._m22.xy) + float2(0.5);
                                    float2 _20035 = floor(_20034);
                                    float2 _20040 = _20034 - _20035;
                                    float2 _20043 = _20035 - float2(0.5);
                                    bool _20047 = _20011 == 1;
                                    if (_20047)
                                    {
                                        float2 _20050 = _20040 * 2.0;
                                        _19995[0] = float2(3.0) - _20050;
                                        _19995[1] = float2(1.0) + _20050;
                                        _19996[0] = ((float2(2.0) - _20040) / _19995[0]) - float2(1.0);
                                        _19996[1] = (_20040 / _19995[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20077 = _20040 * 3.0;
                                        _19995[0] = float2(4.0) - _20077;
                                        _19995[1] = float2(7.0);
                                        _19995[2] = float2(1.0) + _20077;
                                        _19996[0] = ((float2(3.0) - (_20040 * 2.0)) / _19995[0]) - float2(2.0);
                                        _19996[1] = (float2(3.0) + _20040) / _19995[1];
                                        _19996[2] = (_20040 / _19995[2]) + float2(2.0);
                                    }
                                    int _27298 = _20047 ? 2 : 3;
                                    int _25804;
                                    float _25807;
                                    _25807 = 0.0;
                                    _25804 = 0;
                                    float _25813;
                                    for (; _25804 < _27298; _25807 = _25813, _25804++)
                                    {
                                        _25813 = _25807;
                                        for (int _25810 = 0; _25810 < _27298; )
                                        {
                                            _25813 += ((_19995[_25810].x * _19995[_25804].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_20043 + float2(_19996[_25810].x, _19996[_25804].y)), _19846.xy, _19846.zw), _19407).xy, _19407));
                                            _25810++;
                                            continue;
                                        }
                                    }
                                    _25814 = _25807 * (_20047 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25818 = _25814;
                                break;
                            } while(false);
                            _25836 = _25818;
                            break;
                        } while(false);
                        _25837 = _25836;
                    }
                    else
                    {
                        _25837 = 1.0;
                    }
                    float _16162 = dot(_25562, _19121);
                    float3 _16166 = float3(dot(_25560, _19121), _16162, dot(_25564, _19121));
                    float3 _25840;
                    if (_15967)
                    {
                        float3 _20181 = fast::clamp(_16166, float3(-1.0), float3(1.0));
                        float3 _20188 = sqrt(fast::max(float3(1.0) - (_20181 * _20181), float3(0.0)));
                        float3 _25839;
                        _25839 = float3(0.0);
                        for (int _25838 = 0; _25838 < 2; )
                        {
                            _25839 += ((((fast::max(_20181, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_20181 * _3951[_25838]) - (_20188 * _3958[_25838]), float3(0.0)) + fast::max((_20181 * _3951[_25838]) + (_20188 * _3958[_25838]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_20181 * _3964[_25838]) - (_20188 * _3971[_25838]), float3(0.0)) + fast::max((_20181 * _3964[_25838]) + (_20188 * _3971[_25838]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_25838 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _25838++;
                            continue;
                        }
                        _25840 = mix(fast::max(_16166, float3(0.0)), _25839, _15951);
                    }
                    else
                    {
                        _25840 = float3(fast::max(_16162, 0.0));
                    }
                    float3 _16185 = _25758 + ((_25840 * _19152) * _25837);
                    float3 _25888;
                    do
                    {
                        float3 _20298 = fast::normalize(_19121 + _6299);
                        float _20302 = fast::clamp(dot(_25551, _19121), 0.0, 1.0);
                        if (_20302 <= 0.0)
                        {
                            _25888 = float3(0.0);
                            break;
                        }
                        float _20310 = fast::clamp(dot(_25551, _20298), 0.0, 1.0);
                        float _20321 = fast::clamp(_25549 * _3699._m2.x, 0.04500000178813934326171875, 1.0);
                        float _20324 = _20321 * _20321;
                        float _20384 = _20324 * _20324;
                        float _20387 = _20310 * _20310;
                        float _20391 = (_20387 * (_20384 - 1.0)) + 1.0;
                        float _20409 = _15937 * _15937;
                        float _20411 = 1.0 - _20384;
                        float _20420 = _20302 * _20302;
                        float _20332 = (_20384 / ((3.1415927410125732421875 * _20391) * _20391)) * (0.5 / fast::max((_20302 * sqrt((_20409 * _20411) + _20384)) + (_15937 * sqrt((_20420 * _20411) + _20384)), 9.9999997473787516355514526367188e-06));
                        float _25887;
                        if (_3699._m2.w > 0.5)
                        {
                            float _20341 = fast::clamp(_25549 * _3699._m2.y, 0.04500000178813934326171875, 1.0);
                            float _20344 = _20341 * _20341;
                            float _20439 = _20344 * _20344;
                            float _20446 = (_20387 * (_20439 - 1.0)) + 1.0;
                            float _20466 = 1.0 - _20439;
                            _25887 = mix(_20332, (_20439 / ((3.1415927410125732421875 * _20446) * _20446)) * (0.5 / fast::max((_20302 * sqrt((_20409 * _20466) + _20439)) + (_15937 * sqrt((_20420 * _20466) + _20439)), 9.9999997473787516355514526367188e-06)), _3699._m2.z);
                        }
                        else
                        {
                            _25887 = _20332;
                        }
                        _25888 = (_15945 + ((float3(1.0) - _15945) * powr(1.0 - fast::clamp(dot(_6299, _20298), 0.0, 1.0), 5.0))) * ((_25887 * 3.1415927410125732421875) * _20302);
                        break;
                    } while(false);
                    _16198 = _25799 + ((_25888 * _19152) * _25837);
                    bool _16207;
                    if (_15977)
                    {
                        _16207 = dot(_6310, _19121) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _16207 = _15977;
                    }
                    if (_16207)
                    {
                        float3 _26032;
                        if (_6315)
                        {
                            float3 _26031;
                            do
                            {
                                if (_19087 >= uint(_396._m21.z + _396._m21.w))
                                {
                                    float _20583 = (1200.0 / _15991) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                                    float _20590 = (-_20583) * _20583;
                                    _26031 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20590 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20590 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20590 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20590 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20590 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20590 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _20657;
                                bool _20660;
                                float3 _20528 = in.m_3456 - (_6310 * 0.0040000001899898052215576171875);
                                float3 _20532 = _20528 + (_19121 * 0.0199999995529651641845703125);
                                float _25950;
                                do
                                {
                                    _20657 = uint(_396._m21.z);
                                    _20660 = _19087 < _20657;
                                    if (_20660)
                                    {
                                        float _20679 = _396._m26[_19087].z * fast::max((_396._m15[_19087] * float4(_20532, 1.0)).w, 0.0);
                                        float4 _20703 = _396._m15[_19087] * float4((_20532 + (_6310 * (_20679 * _396._m25.x))) + (_19121 * (_20679 * _396._m25.y)), 1.0);
                                        float _20705 = _20703.w;
                                        if (_20705 <= 0.0)
                                        {
                                            _25950 = 1.0;
                                            break;
                                        }
                                        float3 _20714 = _20703.xyz / float3(_20705);
                                        float _20716 = _20714.x;
                                        bool _20717 = _20716 < 0.0;
                                        bool _20724;
                                        if (!_20717)
                                        {
                                            _20724 = _20716 > 1.0;
                                        }
                                        else
                                        {
                                            _20724 = _20717;
                                        }
                                        bool _20731;
                                        if (!_20724)
                                        {
                                            _20731 = _20714.y < 0.0;
                                        }
                                        else
                                        {
                                            _20731 = _20724;
                                        }
                                        bool _20738;
                                        if (!_20731)
                                        {
                                            _20738 = _20714.y > 1.0;
                                        }
                                        else
                                        {
                                            _20738 = _20731;
                                        }
                                        bool _20745;
                                        if (!_20738)
                                        {
                                            _20745 = _20714.z > 1.0;
                                        }
                                        else
                                        {
                                            _20745 = _20738;
                                        }
                                        if (_20745)
                                        {
                                            _25950 = 1.0;
                                            break;
                                        }
                                        float _20751 = _20714.z;
                                        float2 _20924 = _396._m26[_19087].xy + (_20714.xy * _396._m23.zw);
                                        float2 _20937 = _396._m22.xy * 0.5;
                                        float4 _20950 = float4(_396._m26[_19087].xy + _20937, (_396._m26[_19087].xy + _396._m23.zw) - _20937);
                                        float _25948;
                                        do
                                        {
                                            int _20967 = int(_396._m25.z);
                                            if (_20967 > 0)
                                            {
                                                float2 _21001 = _396._m22.xy * _396._m25.w;
                                                float _21003 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21011 = 1.0 / float(_20967);
                                                float _25946;
                                                float _25947;
                                                float2 _25949;
                                                _25949 = float2(cos(_21003), sin(_21003));
                                                _25947 = 0.0;
                                                _25946 = 0.0;
                                                for (int _25945 = 0; _25945 < _20967; )
                                                {
                                                    float _21022 = (float(_25945) + 0.5) * _21011;
                                                    float2 _21026 = _25949 * sqrt(_21022);
                                                    float _21029 = 1.0 - (0.5 * _21022);
                                                    _25949 = float2((_25949.x * (-0.7373688220977783203125)) - (_25949.y * 0.675490319728851318359375), (_25949.x * 0.675490319728851318359375) + (_25949.y * (-0.7373688220977783203125)));
                                                    _25947 += _21029;
                                                    _25946 += (_21029 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_20924 + (_21026 * _21001), _20950.xy, _20950.zw), _20751).xy, _20751));
                                                    _25945++;
                                                    continue;
                                                }
                                                _25948 = _25946 / _25947;
                                                break;
                                            }
                                            float _25944;
                                            do
                                            {
                                                int _21115 = int(_396._m22.z);
                                                if (_21115 <= 0)
                                                {
                                                    _25944 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_20924, _20950.xy, _20950.zw), _20751).xy, _20751);
                                                    break;
                                                }
                                                float2 _21138 = (_20924 / _396._m22.xy) + float2(0.5);
                                                float2 _21139 = floor(_21138);
                                                float2 _21144 = _21138 - _21139;
                                                float2 _21147 = _21139 - float2(0.5);
                                                bool _21151 = _21115 == 1;
                                                if (_21151)
                                                {
                                                    float2 _21154 = _21144 * 2.0;
                                                    _21099[0] = float2(3.0) - _21154;
                                                    _21099[1] = float2(1.0) + _21154;
                                                    _21100[0] = ((float2(2.0) - _21144) / _21099[0]) - float2(1.0);
                                                    _21100[1] = (_21144 / _21099[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21181 = _21144 * 3.0;
                                                    _21099[0] = float2(4.0) - _21181;
                                                    _21099[1] = float2(7.0);
                                                    _21099[2] = float2(1.0) + _21181;
                                                    _21100[0] = ((float2(3.0) - (_21144 * 2.0)) / _21099[0]) - float2(2.0);
                                                    _21100[1] = (float2(3.0) + _21144) / _21099[1];
                                                    _21100[2] = (_21144 / _21099[2]) + float2(2.0);
                                                }
                                                int _27300 = _21151 ? 2 : 3;
                                                int _25934;
                                                float _25937;
                                                _25937 = 0.0;
                                                _25934 = 0;
                                                float _25943;
                                                for (; _25934 < _27300; _25937 = _25943, _25934++)
                                                {
                                                    _25943 = _25937;
                                                    for (int _25940 = 0; _25940 < _27300; )
                                                    {
                                                        _25943 += ((_21099[_25940].x * _21099[_25934].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_21147 + float2(_21100[_25940].x, _21100[_25934].y)), _20950.xy, _20950.zw), _20751).xy, _20751));
                                                        _25940++;
                                                        continue;
                                                    }
                                                }
                                                _25944 = _25937 * (_21151 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _25948 = _25944;
                                            break;
                                        } while(false);
                                        _25950 = _25948;
                                        break;
                                    }
                                    uint _20763 = _19087 - _20657;
                                    if (_20763 >= uint(_396._m21.w))
                                    {
                                        _25950 = 1.0;
                                        break;
                                    }
                                    float _20784 = _396._m27[_20763].w * length(_20532 - _396._m27[_20763].xyz);
                                    float3 _20802 = ((_20532 + (_6310 * (_20784 * _396._m25.x))) + (_19121 * (_20784 * _396._m25.y))) - _396._m27[_20763].xyz;
                                    float3 _20804 = abs(_20802);
                                    float _20806 = _20804.x;
                                    float _20808 = _20804.y;
                                    bool _20809 = _20806 >= _20808;
                                    bool _20817;
                                    if (_20809)
                                    {
                                        _20817 = _20806 >= _20804.z;
                                    }
                                    else
                                    {
                                        _20817 = _20809;
                                    }
                                    float _25914;
                                    int _25916;
                                    if (_20817)
                                    {
                                        _25916 = (_20802.x > 0.0) ? 0 : 1;
                                        _25914 = _20806;
                                    }
                                    else
                                    {
                                        float _20829 = _20804.z;
                                        bool _20830 = _20808 >= _20829;
                                        int _25917;
                                        if (_20830)
                                        {
                                            _25917 = (_20802.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _25917 = (_20802.z > 0.0) ? 4 : 5;
                                        }
                                        _25916 = _25917;
                                        _25914 = _20830 ? _20808 : _20829;
                                    }
                                    if (_25914 <= 0.0)
                                    {
                                        _25950 = 1.0;
                                        break;
                                    }
                                    float2 _20867 = float2(dot(_20802, _1387[_25916]), dot(_20802, _1396[_25916])) / float2(_25914 * _396._m24.z);
                                    float _20874 = _396._m28[_20763].z + (_396._m28[_20763].w / _25914);
                                    if (_20874 > 1.0)
                                    {
                                        _25950 = 1.0;
                                        break;
                                    }
                                    float2 _20892 = _396._m28[_20763].xy + (float2(float(spvSMod(_25916, 3)), float(_25916 / 3)) * _396._m24.xy);
                                    float2 _21287 = _20892 + (float2(0.5 + (0.5 * _20867.x), 0.5 - (0.5 * _20867.y)) * _396._m24.xy);
                                    float2 _21300 = _396._m22.xy * 0.5;
                                    float4 _21313 = float4(_20892 + _21300, (_20892 + _396._m24.xy) - _21300);
                                    float _25932;
                                    do
                                    {
                                        int _21330 = int(_396._m25.z);
                                        if (_21330 > 0)
                                        {
                                            float2 _21364 = _396._m22.xy * _396._m25.w;
                                            float _21366 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _21374 = 1.0 / float(_21330);
                                            float _25930;
                                            float _25931;
                                            float2 _25933;
                                            _25933 = float2(cos(_21366), sin(_21366));
                                            _25931 = 0.0;
                                            _25930 = 0.0;
                                            for (int _25929 = 0; _25929 < _21330; )
                                            {
                                                float _21385 = (float(_25929) + 0.5) * _21374;
                                                float2 _21389 = _25933 * sqrt(_21385);
                                                float _21392 = 1.0 - (0.5 * _21385);
                                                _25933 = float2((_25933.x * (-0.7373688220977783203125)) - (_25933.y * 0.675490319728851318359375), (_25933.x * 0.675490319728851318359375) + (_25933.y * (-0.7373688220977783203125)));
                                                _25931 += _21392;
                                                _25930 += (_21392 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21287 + (_21389 * _21364), _21313.xy, _21313.zw), _20874).xy, _20874));
                                                _25929++;
                                                continue;
                                            }
                                            _25932 = _25930 / _25931;
                                            break;
                                        }
                                        float _25928;
                                        do
                                        {
                                            int _21478 = int(_396._m22.z);
                                            if (_21478 <= 0)
                                            {
                                                _25928 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21287, _21313.xy, _21313.zw), _20874).xy, _20874);
                                                break;
                                            }
                                            float2 _21501 = (_21287 / _396._m22.xy) + float2(0.5);
                                            float2 _21502 = floor(_21501);
                                            float2 _21507 = _21501 - _21502;
                                            float2 _21510 = _21502 - float2(0.5);
                                            bool _21514 = _21478 == 1;
                                            if (_21514)
                                            {
                                                float2 _21517 = _21507 * 2.0;
                                                _21462[0] = float2(3.0) - _21517;
                                                _21462[1] = float2(1.0) + _21517;
                                                _21463[0] = ((float2(2.0) - _21507) / _21462[0]) - float2(1.0);
                                                _21463[1] = (_21507 / _21462[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _21544 = _21507 * 3.0;
                                                _21462[0] = float2(4.0) - _21544;
                                                _21462[1] = float2(7.0);
                                                _21462[2] = float2(1.0) + _21544;
                                                _21463[0] = ((float2(3.0) - (_21507 * 2.0)) / _21462[0]) - float2(2.0);
                                                _21463[1] = (float2(3.0) + _21507) / _21462[1];
                                                _21463[2] = (_21507 / _21462[2]) + float2(2.0);
                                            }
                                            int _27303 = _21514 ? 2 : 3;
                                            int _25918;
                                            float _25921;
                                            _25921 = 0.0;
                                            _25918 = 0;
                                            float _25927;
                                            for (; _25918 < _27303; _25921 = _25927, _25918++)
                                            {
                                                _25927 = _25921;
                                                for (int _25924 = 0; _25924 < _27303; )
                                                {
                                                    _25927 += ((_21462[_25924].x * _21462[_25918].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_21510 + float2(_21463[_25924].x, _21463[_25918].y)), _21313.xy, _21313.zw), _20874).xy, _20874));
                                                    _25924++;
                                                    continue;
                                                }
                                            }
                                            _25928 = _25921 * (_21514 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _25932 = _25928;
                                        break;
                                    } while(false);
                                    _25950 = _25932;
                                    break;
                                } while(false);
                                if (_25950 <= 0.0)
                                {
                                    _26031 = float3(0.0);
                                    break;
                                }
                                float3 _25952;
                                float3 _25953;
                                _25953 = float3(1.0);
                                _25952 = float3(0.0);
                                float3 _20566;
                                float3 _21682;
                                for (int _25951 = 0; _25951 < 4; _25953 = _21682, _25952 = _20566, _25951++)
                                {
                                    float _21646 = (_3804[_25951] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                                    float _21653 = (-_21646) * _21646;
                                    _21682 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21653 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21653 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21653 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21653 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21653 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21653 * 0.13495276868343353271484375));
                                    float3 _20559 = _20528 + (_19121 * _3804[_25951]);
                                    float _25990;
                                    do
                                    {
                                        if (_20660)
                                        {
                                            float _21742 = _396._m26[_19087].z * fast::max((_396._m15[_19087] * float4(_20559, 1.0)).w, 0.0);
                                            float4 _21766 = _396._m15[_19087] * float4((_20559 + (_6310 * (_21742 * _396._m25.x))) + (_19121 * (_21742 * _396._m25.y)), 1.0);
                                            float _21768 = _21766.w;
                                            if (_21768 <= 0.0)
                                            {
                                                _25990 = 1.0;
                                                break;
                                            }
                                            float3 _21777 = _21766.xyz / float3(_21768);
                                            float _21779 = _21777.x;
                                            bool _21780 = _21779 < 0.0;
                                            bool _21787;
                                            if (!_21780)
                                            {
                                                _21787 = _21779 > 1.0;
                                            }
                                            else
                                            {
                                                _21787 = _21780;
                                            }
                                            bool _21794;
                                            if (!_21787)
                                            {
                                                _21794 = _21777.y < 0.0;
                                            }
                                            else
                                            {
                                                _21794 = _21787;
                                            }
                                            bool _21801;
                                            if (!_21794)
                                            {
                                                _21801 = _21777.y > 1.0;
                                            }
                                            else
                                            {
                                                _21801 = _21794;
                                            }
                                            bool _21808;
                                            if (!_21801)
                                            {
                                                _21808 = _21777.z > 1.0;
                                            }
                                            else
                                            {
                                                _21808 = _21801;
                                            }
                                            if (_21808)
                                            {
                                                _25990 = 1.0;
                                                break;
                                            }
                                            float _21814 = _21777.z;
                                            float2 _21987 = _396._m26[_19087].xy + (_21777.xy * _396._m23.zw);
                                            float2 _22000 = _396._m22.xy * 0.5;
                                            float4 _22013 = float4(_396._m26[_19087].xy + _22000, (_396._m26[_19087].xy + _396._m23.zw) - _22000);
                                            float _25988;
                                            do
                                            {
                                                int _22030 = int(_396._m25.z);
                                                if (_22030 > 0)
                                                {
                                                    float2 _22064 = _396._m22.xy * _396._m25.w;
                                                    float _22066 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _22074 = 1.0 / float(_22030);
                                                    float _25986;
                                                    float _25987;
                                                    float2 _25989;
                                                    _25989 = float2(cos(_22066), sin(_22066));
                                                    _25987 = 0.0;
                                                    _25986 = 0.0;
                                                    for (int _25985 = 0; _25985 < _22030; )
                                                    {
                                                        float _22085 = (float(_25985) + 0.5) * _22074;
                                                        float2 _22089 = _25989 * sqrt(_22085);
                                                        float _22092 = 1.0 - (0.5 * _22085);
                                                        _25989 = float2((_25989.x * (-0.7373688220977783203125)) - (_25989.y * 0.675490319728851318359375), (_25989.x * 0.675490319728851318359375) + (_25989.y * (-0.7373688220977783203125)));
                                                        _25987 += _22092;
                                                        _25986 += (_22092 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21987 + (_22089 * _22064), _22013.xy, _22013.zw), _21814).xy, _21814));
                                                        _25985++;
                                                        continue;
                                                    }
                                                    _25988 = _25986 / _25987;
                                                    break;
                                                }
                                                float _25984;
                                                do
                                                {
                                                    int _22178 = int(_396._m22.z);
                                                    if (_22178 <= 0)
                                                    {
                                                        _25984 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_21987, _22013.xy, _22013.zw), _21814).xy, _21814);
                                                        break;
                                                    }
                                                    float2 _22201 = (_21987 / _396._m22.xy) + float2(0.5);
                                                    float2 _22202 = floor(_22201);
                                                    float2 _22207 = _22201 - _22202;
                                                    float2 _22210 = _22202 - float2(0.5);
                                                    bool _22214 = _22178 == 1;
                                                    if (_22214)
                                                    {
                                                        float2 _22217 = _22207 * 2.0;
                                                        _22162[0] = float2(3.0) - _22217;
                                                        _22162[1] = float2(1.0) + _22217;
                                                        _22163[0] = ((float2(2.0) - _22207) / _22162[0]) - float2(1.0);
                                                        _22163[1] = (_22207 / _22162[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _22244 = _22207 * 3.0;
                                                        _22162[0] = float2(4.0) - _22244;
                                                        _22162[1] = float2(7.0);
                                                        _22162[2] = float2(1.0) + _22244;
                                                        _22163[0] = ((float2(3.0) - (_22207 * 2.0)) / _22162[0]) - float2(2.0);
                                                        _22163[1] = (float2(3.0) + _22207) / _22162[1];
                                                        _22163[2] = (_22207 / _22162[2]) + float2(2.0);
                                                    }
                                                    int _27305 = _22214 ? 2 : 3;
                                                    int _25974;
                                                    float _25977;
                                                    _25977 = 0.0;
                                                    _25974 = 0;
                                                    float _25983;
                                                    for (; _25974 < _27305; _25977 = _25983, _25974++)
                                                    {
                                                        _25983 = _25977;
                                                        for (int _25980 = 0; _25980 < _27305; )
                                                        {
                                                            _25983 += ((_22162[_25980].x * _22162[_25974].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_22210 + float2(_22163[_25980].x, _22163[_25974].y)), _22013.xy, _22013.zw), _21814).xy, _21814));
                                                            _25980++;
                                                            continue;
                                                        }
                                                    }
                                                    _25984 = _25977 * (_22214 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _25988 = _25984;
                                                break;
                                            } while(false);
                                            _25990 = _25988;
                                            break;
                                        }
                                        uint _21826 = _19087 - _20657;
                                        if (_21826 >= uint(_396._m21.w))
                                        {
                                            _25990 = 1.0;
                                            break;
                                        }
                                        float _21847 = _396._m27[_21826].w * length(_20559 - _396._m27[_21826].xyz);
                                        float3 _21865 = ((_20559 + (_6310 * (_21847 * _396._m25.x))) + (_19121 * (_21847 * _396._m25.y))) - _396._m27[_21826].xyz;
                                        float3 _21867 = abs(_21865);
                                        float _21869 = _21867.x;
                                        float _21871 = _21867.y;
                                        bool _21872 = _21869 >= _21871;
                                        bool _21880;
                                        if (_21872)
                                        {
                                            _21880 = _21869 >= _21867.z;
                                        }
                                        else
                                        {
                                            _21880 = _21872;
                                        }
                                        float _25954;
                                        int _25956;
                                        if (_21880)
                                        {
                                            _25956 = (_21865.x > 0.0) ? 0 : 1;
                                            _25954 = _21869;
                                        }
                                        else
                                        {
                                            float _21892 = _21867.z;
                                            bool _21893 = _21871 >= _21892;
                                            int _25957;
                                            if (_21893)
                                            {
                                                _25957 = (_21865.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _25957 = (_21865.z > 0.0) ? 4 : 5;
                                            }
                                            _25956 = _25957;
                                            _25954 = _21893 ? _21871 : _21892;
                                        }
                                        if (_25954 <= 0.0)
                                        {
                                            _25990 = 1.0;
                                            break;
                                        }
                                        float2 _21930 = float2(dot(_21865, _1387[_25956]), dot(_21865, _1396[_25956])) / float2(_25954 * _396._m24.z);
                                        float _21937 = _396._m28[_21826].z + (_396._m28[_21826].w / _25954);
                                        if (_21937 > 1.0)
                                        {
                                            _25990 = 1.0;
                                            break;
                                        }
                                        float2 _21955 = _396._m28[_21826].xy + (float2(float(spvSMod(_25956, 3)), float(_25956 / 3)) * _396._m24.xy);
                                        float2 _22350 = _21955 + (float2(0.5 + (0.5 * _21930.x), 0.5 - (0.5 * _21930.y)) * _396._m24.xy);
                                        float2 _22363 = _396._m22.xy * 0.5;
                                        float4 _22376 = float4(_21955 + _22363, (_21955 + _396._m24.xy) - _22363);
                                        float _25972;
                                        do
                                        {
                                            int _22393 = int(_396._m25.z);
                                            if (_22393 > 0)
                                            {
                                                float2 _22427 = _396._m22.xy * _396._m25.w;
                                                float _22429 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _396._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _22437 = 1.0 / float(_22393);
                                                float _25970;
                                                float _25971;
                                                float2 _25973;
                                                _25973 = float2(cos(_22429), sin(_22429));
                                                _25971 = 0.0;
                                                _25970 = 0.0;
                                                for (int _25969 = 0; _25969 < _22393; )
                                                {
                                                    float _22448 = (float(_25969) + 0.5) * _22437;
                                                    float2 _22452 = _25973 * sqrt(_22448);
                                                    float _22455 = 1.0 - (0.5 * _22448);
                                                    _25973 = float2((_25973.x * (-0.7373688220977783203125)) - (_25973.y * 0.675490319728851318359375), (_25973.x * 0.675490319728851318359375) + (_25973.y * (-0.7373688220977783203125)));
                                                    _25971 += _22455;
                                                    _25970 += (_22455 * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22350 + (_22452 * _22427), _22376.xy, _22376.zw), _21937).xy, _21937));
                                                    _25969++;
                                                    continue;
                                                }
                                                _25972 = _25970 / _25971;
                                                break;
                                            }
                                            float _25968;
                                            do
                                            {
                                                int _22541 = int(_396._m22.z);
                                                if (_22541 <= 0)
                                                {
                                                    _25968 = spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_22350, _22376.xy, _22376.zw), _21937).xy, _21937);
                                                    break;
                                                }
                                                float2 _22564 = (_22350 / _396._m22.xy) + float2(0.5);
                                                float2 _22565 = floor(_22564);
                                                float2 _22570 = _22564 - _22565;
                                                float2 _22573 = _22565 - float2(0.5);
                                                bool _22577 = _22541 == 1;
                                                if (_22577)
                                                {
                                                    float2 _22580 = _22570 * 2.0;
                                                    _22525[0] = float2(3.0) - _22580;
                                                    _22525[1] = float2(1.0) + _22580;
                                                    _22526[0] = ((float2(2.0) - _22570) / _22525[0]) - float2(1.0);
                                                    _22526[1] = (_22570 / _22525[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _22607 = _22570 * 3.0;
                                                    _22525[0] = float2(4.0) - _22607;
                                                    _22525[1] = float2(7.0);
                                                    _22525[2] = float2(1.0) + _22607;
                                                    _22526[0] = ((float2(3.0) - (_22570 * 2.0)) / _22525[0]) - float2(2.0);
                                                    _22526[1] = (float2(3.0) + _22570) / _22525[1];
                                                    _22526[2] = (_22570 / _22525[2]) + float2(2.0);
                                                }
                                                int _27308 = _22577 ? 2 : 3;
                                                int _25958;
                                                float _25961;
                                                _25961 = 0.0;
                                                _25958 = 0;
                                                float _25967;
                                                for (; _25958 < _27308; _25961 = _25967, _25958++)
                                                {
                                                    _25967 = _25961;
                                                    for (int _25964 = 0; _25964 < _27308; )
                                                    {
                                                        _25967 += ((_22525[_25964].x * _22525[_25958].y) * spvDepthCast(_416).sample_compare(_416Smplr, float3(fast::clamp(_396._m22.xy * (_22573 + float2(_22526[_25964].x, _22526[_25958].y)), _22376.xy, _22376.zw), _21937).xy, _21937));
                                                        _25964++;
                                                        continue;
                                                    }
                                                }
                                                _25968 = _25961 * (_22577 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _25972 = _25968;
                                            break;
                                        } while(false);
                                        _25990 = _25972;
                                        break;
                                    } while(false);
                                    _20566 = _25952 + ((_25953 - _21682) * _25990);
                                }
                                _26031 = _25952;
                                break;
                            } while(false);
                            _26032 = _26031;
                        }
                        else
                        {
                            float _22709 = (1200.0 / _15991) / (0.60000002384185791015625 + (6.0 * _3699._m1.y));
                            float _22716 = (-_22709) * _22709;
                            _26032 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_22716 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_22716 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_22716 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_22716 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_22716 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_22716 * 0.13495276868343353271484375));
                        }
                        float _16225 = dot(_6310, _19121);
                        _27061 = _16185 + ((_26032 * _19152) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _16225) * fast::clamp(0.300000011920928955078125 - _16225, 0.0, 1.0)) * _25552) * 2.0));
                    }
                    else
                    {
                        _27061 = _16185;
                    }
                }
                _25768 = _25799;
                _25756 = _25758;
            }
            else
            {
                _25768 = _16078;
                _25756 = _25757;
            }
            float _16252 = fast::clamp(_25549 * mix(_3699._m2.x, _3699._m2.y, _3699._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _16256 = reflect(-_6299, _25551);
            bool _22762 = _396._m29.x > 0.5;
            float3 _25738;
            float3 _25745;
            if (_22762)
            {
                float _22836 = (_396._m29.z * _25551.x) - (_396._m29.w * _25551.z);
                float _22849 = (_396._m29.w * _25551.x) + (_396._m29.z * _25551.z);
                float _22867 = 1.09254801273345947265625 * _22836;
                spvUnsafeArray<float, 9> _23409 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25551.y, 0.48860299587249755859375 * _22849, 0.48860299587249755859375 * _22836, _22867 * _25551.y, (1.09254801273345947265625 * _25551.y) * _22849, 0.3153919875621795654296875 * (((3.0 * _22849) * _22849) - 1.0), _22867 * _22849, 0.546274006366729736328125 * ((_22836 * _22836) - (_25551.y * _25551.y)) });
                spvUnsafeArray<float, 9> _22781 = _23409;
                float3 _25723;
                _25723 = float3(0.0);
                for (int _25722 = 0; _25722 < 9; )
                {
                    _25723 += (_2416.read(uint2((int2(496, 256) + int2(_25722, 0))), 0).xyz * _22781[_25722]);
                    _25722++;
                    continue;
                }
                float _22962 = _16256.x;
                float _22967 = _16256.z;
                float2 _22999 = float2((precise::atan2((_396._m29.z * _22962) - (_396._m29.w * _22967), -((_396._m29.w * _22962) + (_396._m29.z * _22967))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_16256.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _22931 = _16252 * 5.0;
                int _22934 = min(int(_22931), 4);
                float2 _23020 = (_22999 * float2(_2478[_22934].zw)) - float2(0.5);
                float2 _23022 = floor(_23020);
                float2 _23025 = _23020 - _23022;
                int _23028 = int(_23022.x);
                int _23031 = int(_23022.y);
                int _25724;
                if (_23028 < 0)
                {
                    _25724 = _23028 + _2478[_22934].z;
                }
                else
                {
                    _25724 = _23028;
                }
                int _25725;
                if (_25724 >= _2478[_22934].z)
                {
                    _25725 = _25724 - _2478[_22934].z;
                }
                else
                {
                    _25725 = _25724;
                }
                int _23051 = _25725 + 1;
                int _27309 = (_23051 == _2478[_22934].z) ? 0 : _23051;
                int _23066 = min((_23031 + 1), (_2478[_22934].w - 1));
                int _23068 = max(_23031, 0);
                float3 _23121 = float3(_23025.x);
                int _22941 = _22934 + 1;
                float2 _23153 = (_22999 * float2(_2478[_22941].zw)) - float2(0.5);
                float2 _23155 = floor(_23153);
                float2 _23158 = _23153 - _23155;
                int _23161 = int(_23155.x);
                int _23164 = int(_23155.y);
                int _25731;
                if (_23161 < 0)
                {
                    _25731 = _23161 + _2478[_22941].z;
                }
                else
                {
                    _25731 = _23161;
                }
                int _25732;
                if (_25731 >= _2478[_22941].z)
                {
                    _25732 = _25731 - _2478[_22941].z;
                }
                else
                {
                    _25732 = _25731;
                }
                int _23184 = _25732 + 1;
                int _27310 = (_23184 == _2478[_22941].z) ? 0 : _23184;
                int _23199 = min((_23164 + 1), (_2478[_22941].w - 1));
                int _23201 = max(_23164, 0);
                float3 _23254 = float3(_23158.x);
                float3 _22956 = mix(mix(mix(_2416.read(uint2((_2478[_22934].xy + int2(_25725, _23068))), 0).xyz, _2416.read(uint2((_2478[_22934].xy + int2(_27309, _23068))), 0).xyz, _23121), mix(_2416.read(uint2((_2478[_22934].xy + int2(_25725, _23066))), 0).xyz, _2416.read(uint2((_2478[_22934].xy + int2(_27309, _23066))), 0).xyz, _23121), float3(_23025.y)), mix(mix(_2416.read(uint2((_2478[_22941].xy + int2(_25732, _23201))), 0).xyz, _2416.read(uint2((_2478[_22941].xy + int2(_27310, _23201))), 0).xyz, _23254), mix(_2416.read(uint2((_2478[_22941].xy + int2(_25732, _23199))), 0).xyz, _2416.read(uint2((_2478[_22941].xy + int2(_27310, _23199))), 0).xyz, _23254), float3(_23158.y)), float3(_22931 - float(_22934))) * _396._m29.y;
                _25745 = _22956;
                _25738 = fast::max(_25723, float3(0.0)) * _396._m29.y;
            }
            else
            {
                float3 _23282 = mix(_396._m9.xyz, _396._m8.xyz, float3((_25551.y * 0.5) + 0.5)) * _396._m8.w;
                _25745 = mix(mix(_396._m9.xyz, _396._m8.xyz, float3((_16256.y * 0.5) + 0.5)) * _396._m8.w, _23282, float3(_16252));
                _25738 = _23282;
            }
            float2 _25746;
            if (_22762)
            {
                _25746 = _2522.sample(_2524, (((float2(_15937, _16252) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _23343 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _16252) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _23345 = _23343.x;
                _25746 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_23345 * _23345, exp2((-9.27999973297119140625) * _15937)) * _23345) + _23343.y)) + _23343.zw;
            }
            float3 _16273 = (_15945 * _25746.x) + float3(_25746.y);
            float3 _16291 = _25768 + ((_16273 * _25745) * _25548);
            _26576 = _16291;
            _26400 = ((_25490 * (1.0 - _25550)) * ((_25756 * (float3(1.0) - _15945)) + (((float3(1.0) - _16273) * _25738) * _25548))) + _16291;
        }
        _26558 = _26576;
        _26396 = _26400;
    }
    float4 _6688 = _6683.sample(_2418, _5974);
    float _6706 = -length(_6298);
    float _26554;
    if (_396._m9.w != 0.0)
    {
        float _6730 = _396._m9.w * (in.m_3456 - _396._m6.xyz).y;
        float _26551;
        if (abs(_6730) < 9.9999997473787516355514526367188e-05)
        {
            _26551 = 1.0 - (0.5 * _6730);
        }
        else
        {
            _26551 = (1.0 - exp(fast::min(-_6730, 60.0))) / _6730;
        }
        _26554 = 1.0 - exp((_6706 * (_396._m7.w * exp(fast::min((-_396._m9.w) * (_396._m6.y - _396._m6.w), 30.0)))) * _26551);
    }
    else
    {
        _26554 = 1.0 - exp(_6706 * _396._m7.w);
    }
    float3 _6780 = mix(mix(_26396, _25490, float3(_2767._m1.y)) + ((_2767._m5.xyz * _6688.xyz) * (float3(1.0) + in.m_6312.yzw)), _396._m7.xyz, float3(_26554));
    float3 _26582;
    if (_396._m33.w > 0.5)
    {
        _26582 = _6780 / (float3(1.0) + _6780);
    }
    else
    {
        _26582 = _6780;
    }
    bool _6794 = _3699._m1.w > 0.5;
    bool _6800;
    if (_6794)
    {
        _6800 = _396._m33.w < 0.5;
    }
    else
    {
        _6800 = _6794;
    }
    float _26583;
    if (_6800)
    {
        _26583 = (-1.0) - fast::max(dot(_26558 * (1.0 - _26554), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _26583 = (in.m_5993.w * _2767._m0.w) * _24386.w;
    }
    out.m_6817 = float4(_26582, _26583);
    float2 _26827;
    do
    {
        if (in.m_6827.w <= 0.0)
        {
            _26827 = float2(0.0);
            break;
        }
        _26827 = ((in.m_6827.xy / float2(in.m_6827.w)) - (in.m_6826.xy / float2(in.m_6826.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6825 = _26827;
    return out;
}

