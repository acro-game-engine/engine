// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: fe49c71f2c8750f0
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

constant float3 _23337 = {};
constant float2 _23375 = {};
constant float4 _23390 = {};
constant float _25977 = {};

constant spvUnsafeArray<float3, 4> _1041 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1358 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1367 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1979 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3309 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6297 [[color(0)]];
    float2 m_6305 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2959 [[user(locn0)]];
    float3 m_2338 [[user(locn1)]];
    float2 m_4902 [[user(locn2)]];
    float4 m_5498 [[user(locn3)]];
    float3 m_2372 [[user(locn4)]];
    float4 m_5817 [[user(locn5)]];
    float4 m_6306 [[user(locn6)]];
    float4 m_6307 [[user(locn7)]];
    float4 m_2343 [[user(locn8)]];
    float3 m_2478 [[user(locn11)]];
    float3 m_2480 [[user(locn12)]];
    float3 m_2482 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2267& _2269 [[buffer(2)]], constant _2950& _2952 [[buffer(3)]], constant _2984& _2986 [[buffer(4)]], constant _2992& _2994 [[buffer(5)]], constant _3086& _3088 [[buffer(6)]], constant _3107& _3109 [[buffer(7)]], constant _365& _367 [[buffer(15)]], constant _3201& _3203 [[buffer(16)]], const device _1560& _1562 [[buffer(22)]], texture2d<float> _387 [[texture(0)]], texture2d<float> _5489 [[texture(1)]], texture2d<float> _5896 [[texture(2)]], texture2d<float> _2735 [[texture(3)]], texture2d<float> _5580 [[texture(4)]], texture2d<float> _6163 [[texture(5)]], texture2d<float> _1917 [[texture(6)]], texture2d<float> _2023 [[texture(7)]], sampler _387Smplr [[sampler(0)]], sampler _1919 [[sampler(1)]], sampler _2025 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5479 = float2(dot(_2269._m2.xy, in.m_4902) + _2269._m2.z, dot(_2269._m3.xy, in.m_4902) + _2269._m3.z);
    bool _5483 = _2269._m7.x > 0.0;
    float4 _23306;
    float3 _23324;
    float3 _23344;
    float2 _23363;
    float4 _23382;
    float2 _23407;
    float4 _23427;
    float2 _23454;
    float4 _23476;
    if (_5483)
    {
        float3 _6459 = fast::normalize(transpose(float3x3(in.m_2478, in.m_2480, in.m_2482)) * fast::normalize(in.m_2338));
        float3 _6465 = fast::max(abs(_6459) - float3(0.5), float3(0.0));
        float3 _6468 = _6465 * _6465;
        float3 _6480 = _6468 / float3(fast::max((_6468.x + _6468.y) + _6468.z, 9.9999999392252902907785028219223e-09));
        float3 _6483 = in.m_2372 * _2269._m7.x;
        float3 _6485 = dfdx(in.m_2372);
        float3 _6487 = _6485 * _2269._m7.x;
        float3 _6489 = dfdy(in.m_2372);
        float3 _6491 = _6489 * _2269._m7.x;
        bool _6550 = (_2269._m7.y > 0.5) && (_2269._m7.y < 1.5);
        float2 _23294;
        if (_6550)
        {
            _23294 = _6483.yz;
        }
        else
        {
            _23294 = float2(_6483.z, -_6483.y);
        }
        float2 _6499 = _23294 + _2269._m7.zw;
        bool _6567 = _2269._m7.y > 1.5;
        float2 _23295;
        if (_6567)
        {
            _23295 = _6483.zx;
        }
        else
        {
            _23295 = _6483.xz;
        }
        float2 _6504 = _23295 + _2269._m7.zw;
        float2 _23296;
        if (_6550)
        {
            _23296 = _6483.yx;
        }
        else
        {
            _23296 = float2(_6483.x, -_6483.y);
        }
        float2 _6509 = _23296 + _2269._m7.zw;
        float2 _23297;
        if (_6550)
        {
            _23297 = _6487.yz;
        }
        else
        {
            _23297 = float2(_6487.z, -_6487.y);
        }
        float2 _23298;
        if (_6550)
        {
            _23298 = _6491.yz;
        }
        else
        {
            _23298 = float2(_6491.z, -_6491.y);
        }
        float4 _6520 = float4(_23297, _23298);
        float2 _23299;
        if (_6567)
        {
            _23299 = _6487.zx;
        }
        else
        {
            _23299 = _6487.xz;
        }
        float2 _23300;
        if (_6567)
        {
            _23300 = _6491.zx;
        }
        else
        {
            _23300 = _6491.xz;
        }
        float4 _6531 = float4(_23299, _23300);
        float2 _23301;
        if (_6550)
        {
            _23301 = _6487.yx;
        }
        else
        {
            _23301 = float2(_6487.x, -_6487.y);
        }
        float2 _23302;
        if (_6550)
        {
            _23302 = _6491.yx;
        }
        else
        {
            _23302 = float2(_6491.x, -_6491.y);
        }
        float4 _6542 = float4(_23301, _23302);
        float _6706 = _6480.x;
        float4 _23303;
        if (_6706 > 0.0)
        {
            _23303 = _5489.sample(_1919, _6499, gradient2d(_6520.xy, _6520.zw)) * _6706;
        }
        else
        {
            _23303 = float4(0.0);
        }
        float _6725 = _6480.y;
        float4 _23304;
        if (_6725 > 0.0)
        {
            _23304 = _23303 + (_5489.sample(_1919, _6504, gradient2d(_6531.xy, _6531.zw)) * _6725);
        }
        else
        {
            _23304 = _23303;
        }
        float _6744 = _6480.z;
        float4 _23305;
        if (_6744 > 0.0)
        {
            _23305 = _23304 + (_5489.sample(_1919, _6509, gradient2d(_6542.xy, _6542.zw)) * _6744);
        }
        else
        {
            _23305 = _23304;
        }
        _23476 = _6542;
        _23454 = _6509;
        _23427 = _6531;
        _23407 = _6504;
        _23382 = _6520;
        _23363 = _6499;
        _23344 = _6480;
        _23324 = _6459;
        _23306 = _23305;
    }
    else
    {
        _23476 = _23390;
        _23454 = _23375;
        _23427 = _23390;
        _23407 = _23375;
        _23382 = _23390;
        _23363 = _23375;
        _23344 = _23337;
        _23324 = _23337;
        _23306 = _5489.sample(_1919, _5479);
    }
    float3 _5507 = (in.m_5498.xyz * _2269._m0.xyz) * _23306.xyz;
    float3 _23309;
    if (_2269._m1.x > 0.5)
    {
        float2 _5528 = floor(in.m_2959.xz * float2(0.5));
        _23309 = _5507 * ((mod(abs(_5528.x + _5528.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23309 = _5507;
    }
    float3 _23681;
    float _24270;
    float2 _24344;
    if (_2269._m3.w > 0.5)
    {
        float3 _6821;
        float2 _6828;
        float _23307;
        do
        {
            float3 _6792 = float4(_2269._m2.w, _2269._m3.w, 0.0, 0.0).xyy;
            float3 _6795 = floor(_6792 * float3(1.52587890625e-05));
            float3 _6800 = _6792 - (_6795 * 65536.0);
            float3 _6803 = floor(_6800 * float3(0.00390625));
            float3 _6811 = _6800 - (_6803 * 256.0);
            _6821 = (float3(_6811.x, _6803.x, _6795.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6828 = float2(_6811.y, _6803.y) * float2(0.0039215688593685626983642578125);
            float _6831 = _6795.y - 128.0;
            float _6837 = floor(_6831 * 0.03125) * 0.3333333432674407958984375;
            float3 _6843 = fast::normalize(in.m_2338);
            float _6847 = dot(_6843, in.m_2343.xyz);
            float _6859 = (_6847 / fast::max(length(in.m_2343.xyz - (_6843 * _6847)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6859) < (-2.0))
            {
                _23307 = 0.0;
                break;
            }
            float3 _6867 = in.m_2372 * (4.0 * exp2(mod(_6831, 32.0) * 0.3333333432674407958984375));
            float3 _6911 = floor(_6867);
            float3 _6914 = _6867 - _6911;
            float3 _6922 = (_6914 * _6914) * (float3(3.0) - (_6914 * 2.0));
            uint3 _6989 = uint3(int3(_6911));
            uint _7002 = (((_6989.x * 1597334677u) ^ (_6989.y * 3812015801u)) ^ (_6989.z * 2798796415u)) * 1597334677u;
            uint3 _7017 = uint3(int3(_6911 + float3(1.0, 0.0, 0.0)));
            uint _7030 = (((_7017.x * 1597334677u) ^ (_7017.y * 3812015801u)) ^ (_7017.z * 2798796415u)) * 1597334677u;
            float _6931 = _6922.x;
            uint3 _7045 = uint3(int3(_6911 + float3(0.0, 1.0, 0.0)));
            uint _7058 = (((_7045.x * 1597334677u) ^ (_7045.y * 3812015801u)) ^ (_7045.z * 2798796415u)) * 1597334677u;
            uint3 _7073 = uint3(int3(_6911 + float3(1.0, 1.0, 0.0)));
            uint _7086 = (((_7073.x * 1597334677u) ^ (_7073.y * 3812015801u)) ^ (_7073.z * 2798796415u)) * 1597334677u;
            float _6947 = _6922.y;
            uint3 _7101 = uint3(int3(_6911 + float3(0.0, 0.0, 1.0)));
            uint _7114 = (((_7101.x * 1597334677u) ^ (_7101.y * 3812015801u)) ^ (_7101.z * 2798796415u)) * 1597334677u;
            uint3 _7129 = uint3(int3(_6911 + float3(1.0, 0.0, 1.0)));
            uint _7142 = (((_7129.x * 1597334677u) ^ (_7129.y * 3812015801u)) ^ (_7129.z * 2798796415u)) * 1597334677u;
            uint3 _7157 = uint3(int3(_6911 + float3(0.0, 1.0, 1.0)));
            uint _7170 = (((_7157.x * 1597334677u) ^ (_7157.y * 3812015801u)) ^ (_7157.z * 2798796415u)) * 1597334677u;
            uint3 _7185 = uint3(int3(_6911 + float3(1.0)));
            uint _7198 = (((_7185.x * 1597334677u) ^ (_7185.y * 3812015801u)) ^ (_7185.z * 2798796415u)) * 1597334677u;
            float3 _6873 = (_6867 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7224 = floor(_6873);
            float3 _7227 = _6873 - _7224;
            float3 _7235 = (_7227 * _7227) * (float3(3.0) - (_7227 * 2.0));
            uint3 _7302 = uint3(int3(_7224));
            uint _7315 = (((_7302.x * 1597334677u) ^ (_7302.y * 3812015801u)) ^ (_7302.z * 2798796415u)) * 1597334677u;
            uint3 _7330 = uint3(int3(_7224 + float3(1.0, 0.0, 0.0)));
            uint _7343 = (((_7330.x * 1597334677u) ^ (_7330.y * 3812015801u)) ^ (_7330.z * 2798796415u)) * 1597334677u;
            float _7244 = _7235.x;
            uint3 _7358 = uint3(int3(_7224 + float3(0.0, 1.0, 0.0)));
            uint _7371 = (((_7358.x * 1597334677u) ^ (_7358.y * 3812015801u)) ^ (_7358.z * 2798796415u)) * 1597334677u;
            uint3 _7386 = uint3(int3(_7224 + float3(1.0, 1.0, 0.0)));
            uint _7399 = (((_7386.x * 1597334677u) ^ (_7386.y * 3812015801u)) ^ (_7386.z * 2798796415u)) * 1597334677u;
            float _7260 = _7235.y;
            uint3 _7414 = uint3(int3(_7224 + float3(0.0, 0.0, 1.0)));
            uint _7427 = (((_7414.x * 1597334677u) ^ (_7414.y * 3812015801u)) ^ (_7414.z * 2798796415u)) * 1597334677u;
            uint3 _7442 = uint3(int3(_7224 + float3(1.0, 0.0, 1.0)));
            uint _7455 = (((_7442.x * 1597334677u) ^ (_7442.y * 3812015801u)) ^ (_7442.z * 2798796415u)) * 1597334677u;
            uint3 _7470 = uint3(int3(_7224 + float3(0.0, 1.0, 1.0)));
            uint _7483 = (((_7470.x * 1597334677u) ^ (_7470.y * 3812015801u)) ^ (_7470.z * 2798796415u)) * 1597334677u;
            uint3 _7498 = uint3(int3(_7224 + float3(1.0)));
            uint _7511 = (((_7498.x * 1597334677u) ^ (_7498.y * 3812015801u)) ^ (_7498.z * 2798796415u)) * 1597334677u;
            float _6878 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6837);
            float _6882 = ((mix(mix(mix(float((_7002 ^ (_7002 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7030 ^ (_7030 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6931), mix(float((_7058 ^ (_7058 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7086 ^ (_7086 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6931), _6947), mix(mix(float((_7114 ^ (_7114 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7142 ^ (_7142 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6931), mix(float((_7170 ^ (_7170 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7198 ^ (_7198 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6931), _6947), _6922.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7315 ^ (_7315 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7343 ^ (_7343 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7244), mix(float((_7371 ^ (_7371 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7399 ^ (_7399 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7244), _7260), mix(mix(float((_7427 ^ (_7427 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7455 ^ (_7455 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7244), mix(float((_7483 ^ (_7483 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7511 ^ (_7511 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7244), _7260), _7235.z) * 0.3499999940395355224609375)) - 0.5;
            _23307 = smoothstep(-_6878, _6878, (_6859 + (-24.450000762939453125)) + (_6882 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6837)));
            break;
        } while(false);
        _24344 = _6828;
        _24270 = _23307;
        _23681 = mix(_23309, (in.m_5498.xyz * _6821) * mix(float3(1.0), _23306.xyz * 2.0, float3(0.5)), float3(_23307));
    }
    else
    {
        _24344 = float2(0.0);
        _24270 = 0.0;
        _23681 = _23309;
    }
    float3 _5570 = fast::normalize(in.m_2338);
    bool _5574 = _2269._m6.w < (-0.5);
    float3 _23313;
    float3 _23321;
    float4 _24153;
    if (_5574)
    {
        float4 _5585 = _5580.sample(_1919, in.m_4902);
        float3 _5595 = in.m_2343.xyz - (_5570 * dot(_5570, in.m_2343.xyz));
        float3 _23312;
        if (dot(_5595, _5595) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5603 = fast::normalize(_5595);
            _23312 = fast::normalize(((_5603 * ((_5585.x * 2.0) - 1.0)) + ((cross(_5570, _5603) * ((in.m_2343.w < 0.0) ? (-1.0) : 1.0)) * ((_5585.y * 2.0) - 1.0))) + (_5570 * ((_5585.z * 2.0) - 1.0)));
        }
        else
        {
            _23312 = _5570;
        }
        float3 _23339;
        if (_5483)
        {
            _23339 = fast::normalize(transpose(float3x3(in.m_2478, in.m_2480, in.m_2482)) * _23312);
        }
        else
        {
            _23339 = _23324;
        }
        _24153 = _5585;
        _23321 = _23339;
        _23313 = _23312;
    }
    else
    {
        _24153 = float4(0.5, 0.5, 1.0, 1.0);
        _23321 = _23324;
        _23313 = _5570;
    }
    bool _5659 = _2269._m6.y > 0.5;
    float3 _23499;
    if (_5659 && _5483)
    {
        bool _7558 = (_2269._m7.y > 0.5) && (_2269._m7.y < 1.5);
        float3 _7561 = sign(_23321 + float3(9.9999999747524270787835121154785e-07));
        float3 _23445;
        if (_23344.x > 0.0)
        {
            bool3 _7567 = bool3(_7558);
            float3 _7568 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7567);
            float3 _7571 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7567);
            float3 _7576 = float3(_7561.x, 0.0, 0.0);
            float4 _7689 = _2735.sample(_1919, _23363, gradient2d(_23382.xy, _23382.zw));
            float3 _23395;
            if (_2269._m6.z > 0.5)
            {
                float2 _23394;
                if (_2269._m6.z > 1.5)
                {
                    _23394 = _7689.xw;
                }
                else
                {
                    _23394 = _7689.xy;
                }
                float2 _7751 = (_23394 * 2.0) - float2(1.0);
                _23395 = float3(_7751, sqrt(fast::clamp(1.0 - dot(_7751, _7751), 0.0, 1.0)));
            }
            else
            {
                _23395 = (_7689.xyz * 2.0) - float3(1.0);
            }
            float2 _7773 = _23395.xy * _2269._m4.z;
            float3 _22509 = _23395;
            _22509.x = _7773.x;
            _22509.y = _7773.y;
            float3 _7701 = float3(dot(_23321, _7568), dot(_23321, _7571), dot(_23321, _7576)) + float3(0.0, 0.0, 1.0);
            float3 _7703 = _22509 * float3(-1.0, -1.0, 1.0);
            float3 _7714 = ((_7701 * dot(_7701, _7703)) / float3(_7701.z)) - _7703;
            _23445 = (((_7568 * _7714.x) + (_7571 * _7714.y)) + (_7576 * _7714.z)) * _23344.x;
        }
        else
        {
            _23445 = float3(0.0);
        }
        float3 _23494;
        if (_23344.y > 0.0)
        {
            bool3 _7592 = bool3(_2269._m7.y > 1.5);
            float3 _7593 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7592);
            float3 _7597 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7592);
            float3 _7602 = float3(0.0, _7561.y, 0.0);
            float4 _7794 = _2735.sample(_1919, _23407, gradient2d(_23427.xy, _23427.zw));
            float3 _23439;
            if (_2269._m6.z > 0.5)
            {
                float2 _23438;
                if (_2269._m6.z > 1.5)
                {
                    _23438 = _7794.xw;
                }
                else
                {
                    _23438 = _7794.xy;
                }
                float2 _7856 = (_23438 * 2.0) - float2(1.0);
                _23439 = float3(_7856, sqrt(fast::clamp(1.0 - dot(_7856, _7856), 0.0, 1.0)));
            }
            else
            {
                _23439 = (_7794.xyz * 2.0) - float3(1.0);
            }
            float2 _7878 = _23439.xy * _2269._m4.z;
            float3 _22520 = _23439;
            _22520.x = _7878.x;
            _22520.y = _7878.y;
            float3 _7806 = float3(dot(_23321, _7593), dot(_23321, _7597), dot(_23321, _7602)) + float3(0.0, 0.0, 1.0);
            float3 _7808 = _22520 * float3(-1.0, -1.0, 1.0);
            float3 _7819 = ((_7806 * dot(_7806, _7808)) / float3(_7806.z)) - _7808;
            _23494 = _23445 + ((((_7593 * _7819.x) + (_7597 * _7819.y)) + (_7602 * _7819.z)) * _23344.y);
        }
        else
        {
            _23494 = _23445;
        }
        float3 _23495;
        if (_23344.z > 0.0)
        {
            bool3 _7617 = bool3(_7558);
            float3 _7618 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7617);
            float3 _7621 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7617);
            float3 _7626 = float3(0.0, 0.0, _7561.z);
            float4 _7899 = _2735.sample(_1919, _23454, gradient2d(_23476.xy, _23476.zw));
            float3 _23488;
            if (_2269._m6.z > 0.5)
            {
                float2 _23487;
                if (_2269._m6.z > 1.5)
                {
                    _23487 = _7899.xw;
                }
                else
                {
                    _23487 = _7899.xy;
                }
                float2 _7961 = (_23487 * 2.0) - float2(1.0);
                _23488 = float3(_7961, sqrt(fast::clamp(1.0 - dot(_7961, _7961), 0.0, 1.0)));
            }
            else
            {
                _23488 = (_7899.xyz * 2.0) - float3(1.0);
            }
            float2 _7983 = _23488.xy * _2269._m4.z;
            float3 _22531 = _23488;
            _22531.x = _7983.x;
            _22531.y = _7983.y;
            float3 _7911 = float3(dot(_23321, _7618), dot(_23321, _7621), dot(_23321, _7626)) + float3(0.0, 0.0, 1.0);
            float3 _7913 = _22531 * float3(-1.0, -1.0, 1.0);
            float3 _7924 = ((_7911 * dot(_7911, _7913)) / float3(_7911.z)) - _7913;
            _23495 = _23494 + ((((_7618 * _7924.x) + (_7621 * _7924.y)) + (_7626 * _7924.z)) * _23344.z);
        }
        else
        {
            _23495 = _23494;
        }
        float3 _7647 = cross(in.m_2478, in.m_2480);
        _23499 = fast::normalize((float3x3(cross(in.m_2480, in.m_2482), cross(in.m_2482, in.m_2478), _7647) * _23495) * ((dot(_7647, in.m_2482) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _23500;
        if (_5659)
        {
            float3 _5680 = in.m_2343.xyz - (_23313 * dot(_23313, in.m_2343.xyz));
            float3 _23501;
            if (dot(_5680, _5680) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5688 = fast::normalize(_5680);
                float4 _5703 = _2735.sample(_1919, _5479);
                float3 _23316;
                if (_2269._m6.z > 0.5)
                {
                    float2 _23315;
                    if (_2269._m6.z > 1.5)
                    {
                        _23315 = _5703.xw;
                    }
                    else
                    {
                        _23315 = _5703.xy;
                    }
                    float2 _5724 = (_23315 * 2.0) - float2(1.0);
                    _23316 = float3(_5724, sqrt(fast::clamp(1.0 - dot(_5724, _5724), 0.0, 1.0)));
                }
                else
                {
                    _23316 = (_5703.xyz * 2.0) - float3(1.0);
                }
                float2 _5746 = _23316.xy * _2269._m4.z;
                _23501 = fast::normalize(((_5688 * _5746.x) + ((cross(_23313, _5688) * ((in.m_2343.w < 0.0) ? (-1.0) : 1.0)) * _5746.y)) + (_23313 * _23316.z));
            }
            else
            {
                _23501 = _23313;
            }
            _23500 = _23501;
        }
        else
        {
            _23500 = _23313;
        }
        _23499 = _23500;
    }
    bool _5769 = _2269._m5.w > 0.5;
    float _23496;
    if (_5769)
    {
        _23496 = fast::clamp(_2269._m1.z, 0.0, 1.0);
    }
    else
    {
        _23496 = 0.0;
    }
    bool _5785;
    if (_5769)
    {
        _5785 = !gl_FrontFacing;
    }
    else
    {
        _5785 = _5769;
    }
    float3 _23611;
    if (_5785 && (_23496 <= 0.0))
    {
        _23611 = -_23499;
    }
    else
    {
        _23611 = _23499;
    }
    float3 _5797 = fast::normalize(_367._m4.xyz);
    float3 _5803 = _367._m6.xyz - in.m_2959;
    float3 _5804 = fast::normalize(_5803);
    float3 _5809 = fast::normalize(_5797 + _5804);
    float3 _5815 = _5570 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5820 = in.m_5817.x > 0.5;
    float3 _24410;
    float _24453;
    if ((_367._m5.w > 0.5) && _5820)
    {
        float _8025;
        float _23579;
        float3 _23580;
        do
        {
            int _8017 = int(_367._m21.x);
            _8025 = dot(_367._m20.xyz, in.m_2959) + _367._m20.w;
            int _23502;
            _23502 = 0;
            for (;;)
            {
                bool _8031 = _23502 < (_8017 - 1);
                bool _8039;
                if (_8031)
                {
                    _8039 = _8025 > _367._m16[_23502];
                }
                else
                {
                    _8039 = _8031;
                }
                if (_8039)
                {
                    _23502++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8025 > _367._m16[_23502])
            {
                _23580 = float3(1.0);
                _23579 = 1.0;
                break;
            }
            float _8160;
            bool _8161;
            float _8057 = dot(_5815, _5797);
            float _8063 = sqrt(fast::max(1.0 - (_8057 * _8057), 0.0));
            float _23504;
            do
            {
                _8160 = _367._m25.z;
                _8161 = _8160 <= 0.0;
                if (_8161)
                {
                    _23504 = _367._m22.z;
                    break;
                }
                _23504 = fast::max(_367._m25.w * (length(float3(_367._m14[_23502][0].x, _367._m14[_23502][1].x, _367._m14[_23502][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                break;
            } while(false);
            float _23522;
            do
            {
                float4 _8218 = _367._m14[_23502] * float4(in.m_2959 + (_5815 * (_367._m18[_23502] * (1.0 + (_23504 * _8063)))), 1.0);
                float _8221 = _8218.x;
                bool _8222 = _8221 < 0.0;
                bool _8229;
                if (!_8222)
                {
                    _8229 = _8221 > 1.0;
                }
                else
                {
                    _8229 = _8222;
                }
                bool _8236;
                if (!_8229)
                {
                    _8236 = _8218.y < 0.0;
                }
                else
                {
                    _8236 = _8229;
                }
                bool _8243;
                if (!_8236)
                {
                    _8243 = _8218.y > 1.0;
                }
                else
                {
                    _8243 = _8236;
                }
                if (_8243)
                {
                    _23522 = 1.0;
                    break;
                }
                float2 _8256 = float2(float(_23502 & 1), float(_23502 >> 1)) * _367._m23.xy;
                float _8263 = fast::min(_8218.z, 1.0) - _367._m19[_23502];
                float2 _8286 = _8256 + (_8218.xy * _367._m23.xy);
                float2 _8299 = _367._m22.xy * 0.5;
                float4 _8312 = float4(_8256 + _8299, (_8256 + _367._m23.xy) - _8299);
                float _23520;
                do
                {
                    int _8329 = int(_8160);
                    if (_8329 > 0)
                    {
                        float2 _8363 = _367._m22.xy * _23504;
                        float _8365 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8373 = 1.0 / float(_8329);
                        float _23518;
                        float _23519;
                        float2 _23521;
                        _23521 = float2(cos(_8365), sin(_8365));
                        _23519 = 0.0;
                        _23518 = 0.0;
                        for (int _23517 = 0; _23517 < _8329; )
                        {
                            float _8384 = (float(_23517) + 0.5) * _8373;
                            float _8391 = 1.0 - (0.5 * _8384);
                            float2 _8401 = fast::clamp(_8286 + ((_23521 * sqrt(_8384)) * _8363), _8312.xy, _8312.zw);
                            _23521 = float2((_23521.x * (-0.7373688220977783203125)) - (_23521.y * 0.675490319728851318359375), (_23521.x * 0.675490319728851318359375) + (_23521.y * (-0.7373688220977783203125)));
                            _23519 += _8391;
                            _23518 += (_8391 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8401, _8263).xy, _8263));
                            _23517++;
                            continue;
                        }
                        _23520 = _23518 / _23519;
                        break;
                    }
                    float _23516;
                    do
                    {
                        int _8477 = int(_367._m22.z);
                        if (_8477 <= 0)
                        {
                            _23516 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8286, _8312.xy, _8312.zw), _8263).xy, _8263);
                            break;
                        }
                        float2 _8500 = (_8286 / _367._m22.xy) + float2(0.5);
                        float2 _8501 = floor(_8500);
                        float2 _8506 = _8500 - _8501;
                        float2 _8509 = _8501 - float2(0.5);
                        bool _8513 = _8477 == 1;
                        spvUnsafeArray<float2, 3> _8461;
                        spvUnsafeArray<float2, 3> _8462;
                        if (_8513)
                        {
                            float2 _8516 = _8506 * 2.0;
                            _8461[0] = float2(3.0) - _8516;
                            _8461[1] = float2(1.0) + _8516;
                            _8462[0] = ((float2(2.0) - _8506) / _8461[0]) - float2(1.0);
                            _8462[1] = (_8506 / _8461[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8543 = _8506 * 3.0;
                            _8461[0] = float2(4.0) - _8543;
                            _8461[1] = float2(7.0);
                            _8461[2] = float2(1.0) + _8543;
                            _8462[0] = ((float2(3.0) - (_8506 * 2.0)) / _8461[0]) - float2(2.0);
                            _8462[1] = (float2(3.0) + _8506) / _8461[1];
                            _8462[2] = (_8506 / _8461[2]) + float2(2.0);
                        }
                        int _25988 = _8513 ? 2 : 3;
                        int _23506;
                        float _23509;
                        _23509 = 0.0;
                        _23506 = 0;
                        float _23515;
                        for (; _23506 < _25988; _23509 = _23515, _23506++)
                        {
                            _23515 = _23509;
                            for (int _23512 = 0; _23512 < _25988; )
                            {
                                float2 _8605 = fast::clamp(_367._m22.xy * (_8509 + float2(_8462[_23512].x, _8462[_23506].y)), _8312.xy, _8312.zw);
                                _23515 += ((_8461[_23512].x * _8461[_23506].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8605, _8263).xy, _8263));
                                _23512++;
                                continue;
                            }
                        }
                        _23516 = _23509 * (_8513 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23520 = _23516;
                    break;
                } while(false);
                _23522 = _23520;
                break;
            } while(false);
            float3 _23574;
            float _23577;
            if (_8025 > _367._m17[_23502])
            {
                float _8099 = (_8025 - _367._m17[_23502]) / (_367._m16[_23502] - _367._m17[_23502]);
                int _8101 = _23502 + 1;
                float3 _23575;
                float _23578;
                if (_8101 < _8017)
                {
                    float _23533;
                    do
                    {
                        if (_8161)
                        {
                            _23533 = _367._m22.z;
                            break;
                        }
                        _23533 = fast::max(_367._m25.w * (length(float3(_367._m14[_8101][0].x, _367._m14[_8101][1].x, _367._m14[_8101][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23552;
                    do
                    {
                        float4 _8704 = _367._m14[_8101] * float4(in.m_2959 + (_5815 * (_367._m18[_8101] * (1.0 + (_23533 * _8063)))), 1.0);
                        float _8707 = _8704.x;
                        bool _8708 = _8707 < 0.0;
                        bool _8715;
                        if (!_8708)
                        {
                            _8715 = _8707 > 1.0;
                        }
                        else
                        {
                            _8715 = _8708;
                        }
                        bool _8722;
                        if (!_8715)
                        {
                            _8722 = _8704.y < 0.0;
                        }
                        else
                        {
                            _8722 = _8715;
                        }
                        bool _8729;
                        if (!_8722)
                        {
                            _8729 = _8704.y > 1.0;
                        }
                        else
                        {
                            _8729 = _8722;
                        }
                        if (_8729)
                        {
                            _23552 = 1.0;
                            break;
                        }
                        float2 _8742 = float2(float(_8101 & 1), float(_8101 >> 1)) * _367._m23.xy;
                        float _8749 = fast::min(_8704.z, 1.0) - _367._m19[_8101];
                        float2 _8772 = _8742 + (_8704.xy * _367._m23.xy);
                        float2 _8785 = _367._m22.xy * 0.5;
                        float4 _8798 = float4(_8742 + _8785, (_8742 + _367._m23.xy) - _8785);
                        float _23550;
                        do
                        {
                            int _8815 = int(_8160);
                            if (_8815 > 0)
                            {
                                float2 _8849 = _367._m22.xy * _23533;
                                float _8851 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8859 = 1.0 / float(_8815);
                                float _23548;
                                float _23549;
                                float2 _23551;
                                _23551 = float2(cos(_8851), sin(_8851));
                                _23549 = 0.0;
                                _23548 = 0.0;
                                for (int _23547 = 0; _23547 < _8815; )
                                {
                                    float _8870 = (float(_23547) + 0.5) * _8859;
                                    float _8877 = 1.0 - (0.5 * _8870);
                                    float2 _8887 = fast::clamp(_8772 + ((_23551 * sqrt(_8870)) * _8849), _8798.xy, _8798.zw);
                                    _23551 = float2((_23551.x * (-0.7373688220977783203125)) - (_23551.y * 0.675490319728851318359375), (_23551.x * 0.675490319728851318359375) + (_23551.y * (-0.7373688220977783203125)));
                                    _23549 += _8877;
                                    _23548 += (_8877 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8887, _8749).xy, _8749));
                                    _23547++;
                                    continue;
                                }
                                _23550 = _23548 / _23549;
                                break;
                            }
                            float _23546;
                            do
                            {
                                int _8963 = int(_367._m22.z);
                                if (_8963 <= 0)
                                {
                                    _23546 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8772, _8798.xy, _8798.zw), _8749).xy, _8749);
                                    break;
                                }
                                float2 _8986 = (_8772 / _367._m22.xy) + float2(0.5);
                                float2 _8987 = floor(_8986);
                                float2 _8992 = _8986 - _8987;
                                float2 _8995 = _8987 - float2(0.5);
                                bool _8999 = _8963 == 1;
                                spvUnsafeArray<float2, 3> _8947;
                                spvUnsafeArray<float2, 3> _8948;
                                if (_8999)
                                {
                                    float2 _9002 = _8992 * 2.0;
                                    _8947[0] = float2(3.0) - _9002;
                                    _8947[1] = float2(1.0) + _9002;
                                    _8948[0] = ((float2(2.0) - _8992) / _8947[0]) - float2(1.0);
                                    _8948[1] = (_8992 / _8947[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9029 = _8992 * 3.0;
                                    _8947[0] = float2(4.0) - _9029;
                                    _8947[1] = float2(7.0);
                                    _8947[2] = float2(1.0) + _9029;
                                    _8948[0] = ((float2(3.0) - (_8992 * 2.0)) / _8947[0]) - float2(2.0);
                                    _8948[1] = (float2(3.0) + _8992) / _8947[1];
                                    _8948[2] = (_8992 / _8947[2]) + float2(2.0);
                                }
                                int _25990 = _8999 ? 2 : 3;
                                int _23536;
                                float _23539;
                                _23539 = 0.0;
                                _23536 = 0;
                                float _23545;
                                for (; _23536 < _25990; _23539 = _23545, _23536++)
                                {
                                    _23545 = _23539;
                                    for (int _23542 = 0; _23542 < _25990; )
                                    {
                                        float2 _9091 = fast::clamp(_367._m22.xy * (_8995 + float2(_8948[_23542].x, _8948[_23536].y)), _8798.xy, _8798.zw);
                                        _23545 += ((_8947[_23542].x * _8947[_23536].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_9091, _8749).xy, _8749));
                                        _23542++;
                                        continue;
                                    }
                                }
                                _23546 = _23539 * (_8999 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23550 = _23546;
                            break;
                        } while(false);
                        _23552 = _23550;
                        break;
                    } while(false);
                    _23578 = mix(_23522, _23552, _8099);
                    _23575 = mix(_1041[_23502], _1041[_8101], float3(_8099));
                }
                else
                {
                    _23578 = mix(_23522, 1.0, _8099);
                    _23575 = _1041[_23502];
                }
                _23577 = _23578;
                _23574 = _23575;
            }
            else
            {
                _23577 = _23522;
                _23574 = _1041[_23502];
            }
            _23580 = select(float3(1.0), _23574, bool3(_367._m22.w > 0.5));
            _23579 = _23577;
            break;
        } while(false);
        float _24454;
        if (_23579 > 0.0)
        {
            float _23660;
            do
            {
                float _9152 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_23611, _5797));
                if ((_367._m21.y < 0.5) || (_9152 <= 0.0))
                {
                    _23660 = 1.0;
                    break;
                }
                int _9163 = int(_367._m24.w);
                int2 _9166 = int2(gl_FragCoord.xy);
                float2 _9173 = float2(_9166) / float2(float(1 << _9163));
                int2 _9177 = _9166 >> int2(_9163);
                int _9180 = int(_367._m21.y);
                float _9191 = (0.004999999888241291046142578125 * _8025) + 0.001000000047497451305389404296875;
                float _9193 = 0.100000001490116119384765625 * _8025;
                float _23638;
                float _23639;
                float _23640;
                _23640 = 0.0;
                _23639 = 255.0;
                _23638 = 0.0;
                float _23646;
                float _23651;
                float _23655;
                float _25726;
                int _23637 = -1;
                float _23647 = _9193;
                for (; _23637 <= 1; _23640 = _23651, _23639 = _25726, _23638 = _23655, _23637++, _23647 = _23646)
                {
                    _23655 = _23638;
                    _23651 = _23640;
                    _23646 = _23647;
                    _25726 = _23639;
                    float _25727;
                    float _25735;
                    float _25737;
                    float _25738;
                    for (int _23642 = -1; _23642 <= 1; _23655 = _25738, _23651 = _25737, _23646 = _25735, _23642++, _25726 = _25727)
                    {
                        int2 _9208 = _9177 + int2(_23642, _23637);
                        int _9210 = _9208.x;
                        bool _9211 = _9210 < 0;
                        bool _9218;
                        if (!_9211)
                        {
                            _9218 = _9208.y < 0;
                        }
                        else
                        {
                            _9218 = _9211;
                        }
                        bool _9226;
                        if (!_9218)
                        {
                            _9226 = _9210 >= _9180;
                        }
                        else
                        {
                            _9226 = _9218;
                        }
                        if (_9226)
                        {
                            _25738 = _23655;
                            _25737 = _23651;
                            _25735 = _23646;
                            _25727 = _25726;
                            continue;
                        }
                        float2 _9235 = fast::max(float2(1.5) - abs(_9173 - float2(_9208)), float2(0.0));
                        float _9240 = _9235.x * _9235.y;
                        int _9247 = (_9208.y * _9180) + _9210;
                        float _9255 = abs(as_type<float>(_1562._m0[_9247] & 4294967040u) - _8025);
                        bool _9258 = _9255 < _23646;
                        float _25730;
                        if (_9258)
                        {
                            _25730 = float(_1562._m0[_9247] & 255u);
                        }
                        else
                        {
                            _25730 = _25726;
                        }
                        float _25993 = _9258 ? _9255 : _23646;
                        if ((_9240 <= 0.0) || (_9255 > _9191))
                        {
                            _25738 = _23655;
                            _25737 = _23651;
                            _25735 = _25993;
                            _25727 = _25730;
                            continue;
                        }
                        _25738 = _23655 + _9240;
                        _25737 = _23651 + (_9240 * float(_1562._m0[_9247] & 255u));
                        _25735 = _25993;
                        _25727 = _25730;
                    }
                }
                float _23641;
                if (_23638 > 0.0)
                {
                    _23641 = _23640 / (255.0 * _23638);
                }
                else
                {
                    _23641 = _23639 * 0.0039215688593685626983642578125;
                }
                _23660 = mix(1.0, _23641, _9152);
                break;
            } while(false);
            _24454 = _23579 * _23660;
        }
        else
        {
            _24454 = _23579;
        }
        _24453 = _24454;
        _24410 = _23681 * _23580;
    }
    else
    {
        _24453 = 1.0;
        _24410 = _23681;
    }
    float3 _5859 = _367._m5.xyz * _367._m4.w;
    float _24100;
    if (_2269._m6.w > 0.5)
    {
        _24100 = 1.0;
    }
    else
    {
        float4 _24099;
        if (_5483)
        {
            float4 _23993;
            if (_23344.x > 0.0)
            {
                _23993 = _5580.sample(_1919, _23363, gradient2d(_23382.xy, _23382.zw)) * _23344.x;
            }
            else
            {
                _23993 = float4(0.0);
            }
            float4 _24097;
            if (_23344.y > 0.0)
            {
                _24097 = _23993 + (_5580.sample(_1919, _23407, gradient2d(_23427.xy, _23427.zw)) * _23344.y);
            }
            else
            {
                _24097 = _23993;
            }
            float4 _24098;
            if (_23344.z > 0.0)
            {
                _24098 = _24097 + (_5580.sample(_1919, _23454, gradient2d(_23476.xy, _23476.zw)) * _23344.z);
            }
            else
            {
                _24098 = _24097;
            }
            _24099 = _24098;
        }
        else
        {
            _24099 = _5580.sample(_1919, _5479);
        }
        _24100 = 1.0 + (_2269._m4.w * (_24099.x - 1.0));
    }
    float _24207;
    if (_5574)
    {
        float4 _24139;
        if (_5483)
        {
            float4 _24125;
            if (_23344.x > 0.0)
            {
                _24125 = _5896.sample(_1919, _23363, gradient2d(_23382.xy, _23382.zw)) * _23344.x;
            }
            else
            {
                _24125 = float4(0.0);
            }
            float4 _24137;
            if (_23344.y > 0.0)
            {
                _24137 = _24125 + (_5896.sample(_1919, _23407, gradient2d(_23427.xy, _23427.zw)) * _23344.y);
            }
            else
            {
                _24137 = _24125;
            }
            float4 _24138;
            if (_23344.z > 0.0)
            {
                _24138 = _24137 + (_5896.sample(_1919, _23454, gradient2d(_23476.xy, _23476.zw)) * _23344.z);
            }
            else
            {
                _24138 = _24137;
            }
            _24139 = _24138;
        }
        else
        {
            _24139 = _5896.sample(_1919, _5479);
        }
        _24207 = (1.0 + (_2269._m4.w * (_24139.x - 1.0))) * _24153.w;
    }
    else
    {
        _24207 = _24100;
    }
    float _5915 = abs(in.m_2343.w);
    float _24468;
    if (_5915 > 0.0)
    {
        _24468 = _24207 * fast::min(_5915, 1.0);
    }
    else
    {
        _24468 = _24207;
    }
    float3 _25177;
    float3 _25335;
    if (!_5769)
    {
        float _5932 = dot(_23611, _5797);
        float3 _25169;
        if (_367._m29.x > 0.5)
        {
            float _9487 = (_367._m29.z * _23611.x) - (_367._m29.w * _23611.z);
            float _9500 = (_367._m29.w * _23611.x) + (_367._m29.z * _23611.z);
            float _9518 = 1.09254801273345947265625 * _9487;
            spvUnsafeArray<float, 9> _22409 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23611.y, 0.48860299587249755859375 * _9500, 0.48860299587249755859375 * _9487, _9518 * _23611.y, (1.09254801273345947265625 * _23611.y) * _9500, 0.3153919875621795654296875 * (((3.0 * _9500) * _9500) - 1.0), _9518 * _9500, 0.546274006366729736328125 * ((_9487 * _9487) - (_23611.y * _23611.y)) });
            spvUnsafeArray<float, 9> _9432 = _22409;
            float3 _25168;
            _25168 = float3(0.0);
            for (int _25167 = 0; _25167 < 9; )
            {
                _25168 += (_1917.read(uint2((int2(496, 256) + int2(_25167, 0))), 0).xyz * _9432[_25167]);
                _25167++;
                continue;
            }
            _25169 = fast::max(_25168, float3(0.0)) * _367._m29.y;
        }
        else
        {
            _25169 = mix(_367._m9.xyz, _367._m8.xyz, float3((_23611.y * 0.5) + 0.5)) * _367._m8.w;
        }
        float3 _5982 = (_24410 * ((_25169 * _24468) + ((_5859 * fast::max(_5932, 0.0)) * _24453))) + ((_5859 * ((powr(fast::max(dot(_23611, _5809), 0.0), _2269._m1.w) * _2269._m1.z) * step(0.0, _5932))) * _24453);
        float3 _25178;
        if (_367._m13.w > 0.5)
        {
            float2 _9603 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
            uint _9631 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _9603.y) * _367._m13.x) + _9603.x);
            uint _9633 = _9631 >> uint(2);
            uint _9635 = _9631 & 3u;
            uint _9639 = _3088._m0[_9633][_9635] & 65535u;
            uint _9641 = _3088._m0[_9633][_9635] >> uint(16);
            float3 _25179;
            _25179 = _5982;
            float3 _6062;
            spvUnsafeArray<float2, 3> _10205;
            spvUnsafeArray<float2, 3> _10206;
            spvUnsafeArray<float2, 3> _10568;
            spvUnsafeArray<float2, 3> _10569;
            for (uint _25176 = _9639; _25176 < (_9639 + _9641); _25179 = _6062, _25176++)
            {
                uint _9647 = _25176 / 3u;
                uint _9660 = (_3109._m0[_9647 >> uint(2)][_9647 & 3u] >> ((_25176 - (_9647 * 3u)) * 10u)) & 1023u;
                float3 _9677 = _2952._m0[_9660].xyz - in.m_2959;
                float _9680 = dot(_9677, _9677);
                float _9684 = _9680 * _2952._m0[_9660].w;
                float _9689 = fast::clamp(1.0 - (_9684 * _9684), 0.0, 1.0);
                float3 _9694 = _9677 * rsqrt(fast::max(_9680, 9.9999999392252902907785028219223e-09));
                float _9712 = fast::clamp((dot(-_9694, _2994._m0[_9660].xyz) * _2986._m0[_9660].w) + _2994._m0[_9660].w, 0.0, 1.0);
                float3 _9725 = _2986._m0[_9660].xyz * ((((_9689 * _9689) * _9712) * _9712) / fast::max(_9680, 9.9999997473787516355514526367188e-05));
                float3 _25681;
                if (_5820)
                {
                    float _25615;
                    do
                    {
                        uint _9763 = uint(_367._m21.z);
                        if (_9660 < _9763)
                        {
                            float _9785 = _367._m26[_9660].z * fast::max((_367._m15[_9660] * float4(in.m_2959, 1.0)).w, 0.0);
                            float4 _9809 = _367._m15[_9660] * float4((in.m_2959 + (_5815 * (_9785 * _367._m25.x))) + (_9694 * (_9785 * _367._m25.y)), 1.0);
                            float _9811 = _9809.w;
                            if (_9811 <= 0.0)
                            {
                                _25615 = 1.0;
                                break;
                            }
                            float3 _9820 = _9809.xyz / float3(_9811);
                            float _9822 = _9820.x;
                            bool _9823 = _9822 < 0.0;
                            bool _9830;
                            if (!_9823)
                            {
                                _9830 = _9822 > 1.0;
                            }
                            else
                            {
                                _9830 = _9823;
                            }
                            bool _9837;
                            if (!_9830)
                            {
                                _9837 = _9820.y < 0.0;
                            }
                            else
                            {
                                _9837 = _9830;
                            }
                            bool _9844;
                            if (!_9837)
                            {
                                _9844 = _9820.y > 1.0;
                            }
                            else
                            {
                                _9844 = _9837;
                            }
                            bool _9851;
                            if (!_9844)
                            {
                                _9851 = _9820.z > 1.0;
                            }
                            else
                            {
                                _9851 = _9844;
                            }
                            if (_9851)
                            {
                                _25615 = 1.0;
                                break;
                            }
                            float _9857 = _9820.z;
                            float2 _10030 = _367._m26[_9660].xy + (_9820.xy * _367._m23.zw);
                            float2 _10043 = _367._m22.xy * 0.5;
                            float4 _10056 = float4(_367._m26[_9660].xy + _10043, (_367._m26[_9660].xy + _367._m23.zw) - _10043);
                            float _25613;
                            do
                            {
                                int _10073 = int(_367._m25.z);
                                if (_10073 > 0)
                                {
                                    float2 _10107 = _367._m22.xy * _367._m25.w;
                                    float _10109 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10117 = 1.0 / float(_10073);
                                    float _25611;
                                    float _25612;
                                    float2 _25614;
                                    _25614 = float2(cos(_10109), sin(_10109));
                                    _25612 = 0.0;
                                    _25611 = 0.0;
                                    for (int _25610 = 0; _25610 < _10073; )
                                    {
                                        float _10128 = (float(_25610) + 0.5) * _10117;
                                        float2 _10132 = _25614 * sqrt(_10128);
                                        float _10135 = 1.0 - (0.5 * _10128);
                                        _25614 = float2((_25614.x * (-0.7373688220977783203125)) - (_25614.y * 0.675490319728851318359375), (_25614.x * 0.675490319728851318359375) + (_25614.y * (-0.7373688220977783203125)));
                                        _25612 += _10135;
                                        _25611 += (_10135 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10030 + (_10132 * _10107), _10056.xy, _10056.zw), _9857).xy, _9857));
                                        _25610++;
                                        continue;
                                    }
                                    _25613 = _25611 / _25612;
                                    break;
                                }
                                float _25609;
                                do
                                {
                                    int _10221 = int(_367._m22.z);
                                    if (_10221 <= 0)
                                    {
                                        float2 _10231 = fast::clamp(_10030, _10056.xy, _10056.zw);
                                        _25609 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_10231, _9857).xy, _9857);
                                        break;
                                    }
                                    float2 _10244 = (_10030 / _367._m22.xy) + float2(0.5);
                                    float2 _10245 = floor(_10244);
                                    float2 _10250 = _10244 - _10245;
                                    float2 _10253 = _10245 - float2(0.5);
                                    bool _10257 = _10221 == 1;
                                    if (_10257)
                                    {
                                        float2 _10260 = _10250 * 2.0;
                                        _10205[0] = float2(3.0) - _10260;
                                        _10205[1] = float2(1.0) + _10260;
                                        _10206[0] = ((float2(2.0) - _10250) / _10205[0]) - float2(1.0);
                                        _10206[1] = (_10250 / _10205[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10287 = _10250 * 3.0;
                                        _10205[0] = float2(4.0) - _10287;
                                        _10205[1] = float2(7.0);
                                        _10205[2] = float2(1.0) + _10287;
                                        _10206[0] = ((float2(3.0) - (_10250 * 2.0)) / _10205[0]) - float2(2.0);
                                        _10206[1] = (float2(3.0) + _10250) / _10205[1];
                                        _10206[2] = (_10250 / _10205[2]) + float2(2.0);
                                    }
                                    int _25995 = _10257 ? 2 : 3;
                                    int _25599;
                                    float _25602;
                                    _25602 = 0.0;
                                    _25599 = 0;
                                    float _25608;
                                    for (; _25599 < _25995; _25602 = _25608, _25599++)
                                    {
                                        _25608 = _25602;
                                        for (int _25605 = 0; _25605 < _25995; )
                                        {
                                            _25608 += ((_10205[_25605].x * _10205[_25599].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10253 + float2(_10206[_25605].x, _10206[_25599].y)), _10056.xy, _10056.zw), _9857).xy, _9857));
                                            _25605++;
                                            continue;
                                        }
                                    }
                                    _25609 = _25602 * (_10257 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25613 = _25609;
                                break;
                            } while(false);
                            _25615 = _25613;
                            break;
                        }
                        uint _9869 = _9660 - _9763;
                        if (_9869 >= uint(_367._m21.w))
                        {
                            _25615 = 1.0;
                            break;
                        }
                        float _9890 = _367._m27[_9869].w * length(in.m_2959 - _367._m27[_9869].xyz);
                        float3 _9908 = ((in.m_2959 + (_5815 * (_9890 * _367._m25.x))) + (_9694 * (_9890 * _367._m25.y))) - _367._m27[_9869].xyz;
                        float3 _9910 = abs(_9908);
                        float _9912 = _9910.x;
                        float _9914 = _9910.y;
                        bool _9915 = _9912 >= _9914;
                        bool _9923;
                        if (_9915)
                        {
                            _9923 = _9912 >= _9910.z;
                        }
                        else
                        {
                            _9923 = _9915;
                        }
                        float _25579;
                        int _25581;
                        if (_9923)
                        {
                            _25581 = (_9908.x > 0.0) ? 0 : 1;
                            _25579 = _9912;
                        }
                        else
                        {
                            float _9935 = _9910.z;
                            bool _9936 = _9914 >= _9935;
                            int _25582;
                            if (_9936)
                            {
                                _25582 = (_9908.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25582 = (_9908.z > 0.0) ? 4 : 5;
                            }
                            _25581 = _25582;
                            _25579 = _9936 ? _9914 : _9935;
                        }
                        if (_25579 <= 0.0)
                        {
                            _25615 = 1.0;
                            break;
                        }
                        float2 _9973 = float2(dot(_9908, _1358[_25581]), dot(_9908, _1367[_25581])) / float2(_25579 * _367._m24.z);
                        float _9980 = _367._m28[_9869].z + (_367._m28[_9869].w / _25579);
                        if (_9980 > 1.0)
                        {
                            _25615 = 1.0;
                            break;
                        }
                        float2 _9998 = _367._m28[_9869].xy + (float2(float(spvSMod(_25581, 3)), float(_25581 / 3)) * _367._m24.xy);
                        float2 _10393 = _9998 + (float2(0.5 + (0.5 * _9973.x), 0.5 - (0.5 * _9973.y)) * _367._m24.xy);
                        float2 _10406 = _367._m22.xy * 0.5;
                        float4 _10419 = float4(_9998 + _10406, (_9998 + _367._m24.xy) - _10406);
                        float _25597;
                        do
                        {
                            int _10436 = int(_367._m25.z);
                            if (_10436 > 0)
                            {
                                float2 _10470 = _367._m22.xy * _367._m25.w;
                                float _10472 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10480 = 1.0 / float(_10436);
                                float _25595;
                                float _25596;
                                float2 _25598;
                                _25598 = float2(cos(_10472), sin(_10472));
                                _25596 = 0.0;
                                _25595 = 0.0;
                                for (int _25594 = 0; _25594 < _10436; )
                                {
                                    float _10491 = (float(_25594) + 0.5) * _10480;
                                    float2 _10495 = _25598 * sqrt(_10491);
                                    float _10498 = 1.0 - (0.5 * _10491);
                                    _25598 = float2((_25598.x * (-0.7373688220977783203125)) - (_25598.y * 0.675490319728851318359375), (_25598.x * 0.675490319728851318359375) + (_25598.y * (-0.7373688220977783203125)));
                                    _25596 += _10498;
                                    _25595 += (_10498 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10393 + (_10495 * _10470), _10419.xy, _10419.zw), _9980).xy, _9980));
                                    _25594++;
                                    continue;
                                }
                                _25597 = _25595 / _25596;
                                break;
                            }
                            float _25593;
                            do
                            {
                                int _10584 = int(_367._m22.z);
                                if (_10584 <= 0)
                                {
                                    _25593 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10393, _10419.xy, _10419.zw), _9980).xy, _9980);
                                    break;
                                }
                                float2 _10607 = (_10393 / _367._m22.xy) + float2(0.5);
                                float2 _10608 = floor(_10607);
                                float2 _10613 = _10607 - _10608;
                                float2 _10616 = _10608 - float2(0.5);
                                bool _10620 = _10584 == 1;
                                if (_10620)
                                {
                                    float2 _10623 = _10613 * 2.0;
                                    _10568[0] = float2(3.0) - _10623;
                                    _10568[1] = float2(1.0) + _10623;
                                    _10569[0] = ((float2(2.0) - _10613) / _10568[0]) - float2(1.0);
                                    _10569[1] = (_10613 / _10568[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10650 = _10613 * 3.0;
                                    _10568[0] = float2(4.0) - _10650;
                                    _10568[1] = float2(7.0);
                                    _10568[2] = float2(1.0) + _10650;
                                    _10569[0] = ((float2(3.0) - (_10613 * 2.0)) / _10568[0]) - float2(2.0);
                                    _10569[1] = (float2(3.0) + _10613) / _10568[1];
                                    _10569[2] = (_10613 / _10568[2]) + float2(2.0);
                                }
                                int _25998 = _10620 ? 2 : 3;
                                int _25583;
                                float _25586;
                                _25586 = 0.0;
                                _25583 = 0;
                                float _25592;
                                for (; _25583 < _25998; _25586 = _25592, _25583++)
                                {
                                    _25592 = _25586;
                                    for (int _25589 = 0; _25589 < _25998; )
                                    {
                                        _25592 += ((_10568[_25589].x * _10568[_25583].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10616 + float2(_10569[_25589].x, _10569[_25583].y)), _10419.xy, _10419.zw), _9980).xy, _9980));
                                        _25589++;
                                        continue;
                                    }
                                }
                                _25593 = _25586 * (_10620 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25597 = _25593;
                            break;
                        } while(false);
                        _25615 = _25597;
                        break;
                    } while(false);
                    _25681 = _9725 * _25615;
                }
                else
                {
                    _25681 = _9725;
                }
                float _6033 = dot(_23611, _9694);
                _6062 = _25179 + (((_24410 * fast::max(_6033, 0.0)) * _25681) + (_25681 * ((powr(fast::max(dot(_23611, fast::normalize(_9694 + _5804)), 0.0), _2269._m1.w) * _2269._m1.z) * step(0.0, _6033))));
            }
            _25178 = _25179;
        }
        else
        {
            _25178 = _5982;
        }
        _25335 = float3(0.0);
        _25177 = _25178;
    }
    else
    {
        float4 _24253;
        if (_5483)
        {
            float4 _24237;
            if (_23344.x > 0.0)
            {
                _24237 = _5896.sample(_1919, _23363, gradient2d(_23382.xy, _23382.zw)) * _23344.x;
            }
            else
            {
                _24237 = float4(0.0);
            }
            float4 _24251;
            if (_23344.y > 0.0)
            {
                _24251 = _24237 + (_5896.sample(_1919, _23407, gradient2d(_23427.xy, _23427.zw)) * _23344.y);
            }
            else
            {
                _24251 = _24237;
            }
            float4 _24252;
            if (_23344.z > 0.0)
            {
                _24252 = _24251 + (_5896.sample(_1919, _23454, gradient2d(_23476.xy, _23476.zw)) * _23344.z);
            }
            else
            {
                _24252 = _24251;
            }
            _24253 = _24252;
        }
        else
        {
            _24253 = _5896.sample(_1919, _5479);
        }
        float _6085 = fast::clamp(_2269._m4.x * _24253.z, 0.0, 1.0);
        float _6092 = fast::clamp(_2269._m4.y * _24253.y, 0.04500000178813934326171875, 1.0);
        float _24469;
        float _24470;
        if (_24270 > 0.0)
        {
            _24470 = mix(_6085, _24344.y, _24270);
            _24469 = mix(_6092, fast::max(_24344.x, 0.04500000178813934326171875), _24270);
        }
        else
        {
            _24470 = _6085;
            _24469 = _6092;
        }
        float3 _25180;
        float3 _25340;
        if (_3203._m1.z > 0.5)
        {
            float2 _10914 = (in.m_4902 - float2(0.5)) * 2.0;
            float _10916 = length(_10914);
            bool _10922 = _10916 > 1.0;
            float2 _25069;
            if (_10922)
            {
                _25069 = _10914 / float2(_10916);
            }
            else
            {
                _25069 = _10914;
            }
            float3 _11421;
            float3 _25070;
            do
            {
                float _11381 = asin(fast::min(length(_25069), 1.0));
                float _11384 = asin(fast::clamp(_3203._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _11388 = fast::min(_11381 / _11384, 1.0);
                float _11392 = 1.0 - (_11388 * _11388);
                float _11404 = precise::atan2(_25069.y, _25069.x + 9.999999717180685365747194737196e-10);
                float _11406 = sin(_11381);
                float _11408 = cos(_11404);
                float _11413 = sin(_11404);
                float _11416 = cos(_11381);
                float3 _11417 = float3(_11406 * _11408, _11406 * _11413, _11416);
                float _11420 = 1.0 + ((0.07999999821186065673828125 * _11392) * _11392);
                _11421 = _11417 * _11420;
                if (_11381 >= _11384)
                {
                    _25070 = _11417;
                    break;
                }
                _25070 = fast::normalize(_11417 + ((float3(_11416 * _11408, _11416 * _11413, -_11406) * (((0.319999992847442626953125 * _11388) * _11392) / _11384)) / float3(_11420)));
                break;
            } while(false);
            float3 _25071;
            if (_10922)
            {
                _25071 = float3(_25070.xy, -_25070.z);
            }
            else
            {
                _25071 = _25070;
            }
            float3 _25074;
            float3 _25075;
            float3 _25076;
            if (dot(in.m_2343.xyz, in.m_2343.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10958 = fast::normalize(cross(_5815, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _25076 = _5815;
                _25075 = _10958;
                _25074 = cross(_10958, _5815);
            }
            else
            {
                float3 _10964 = fast::normalize(in.m_2343.xyz);
                float3 _10970 = _5815 - (_10964 * _25071.x);
                float _10972 = length(_10970);
                float2 _10980 = _25071.yz / float2(fast::max(length(_25071.yz), 9.9999999747524270787835121154785e-07));
                float3 _25072;
                if (_10972 > 9.9999999747524270787835121154785e-07)
                {
                    _25072 = _10970 / float3(_10972);
                }
                else
                {
                    _25072 = _5815;
                }
                float3 _10994 = cross(_10964, _25072);
                float _10996 = _10980.x;
                float _11000 = _10980.y;
                _25076 = (_25072 * _11000) + (_10994 * _10996);
                _25075 = (_25072 * _10996) - (_10994 * _11000);
                _25074 = _10964;
            }
            float _11026 = 1.08000004291534423828125 - _3203._m6.z;
            bool _11028 = _10916 < 1.0;
            bool _11035;
            if (_11028)
            {
                _11035 = _11421.z > _11026;
            }
            else
            {
                _11035 = _11028;
            }
            float3 _25081;
            float _25085;
            float _25087;
            if (_11035)
            {
                float3 _11040 = refract(-float3(dot(_5804, _25074), dot(_5804, _25075), dot(_5804, _25076)), _25071, 0.7485029697418212890625);
                float _11043 = _11040.z;
                float2 _25080;
                if (_11043 < (-0.001000000047497451305389404296875))
                {
                    _25080 = _11421.xy + (_11040.xy * ((_11026 - _11421.z) / _11043));
                }
                else
                {
                    _25080 = _10914;
                }
                float _11065 = length(_25080);
                float _11066 = smoothstep(_3203._m4.w - 0.0350000001490116119384765625, _3203._m4.w + 0.014999999664723873138427734375, _11065);
                float _11478 = _11065 / _3203._m4.w;
                float _11484 = precise::atan2(_25080.y, _25080.x + 9.999999717180685365747194737196e-10);
                float2 _11489 = float2(cos(_11484), sin(_11484));
                float3 _11496 = float3(_11489 * 26.0, _11478 * 2.2000000476837158203125);
                float3 _11581 = floor(_11496);
                float3 _11584 = _11496 - _11581;
                float3 _11592 = (_11584 * _11584) * (float3(3.0) - (_11584 * 2.0));
                uint3 _11659 = uint3(int3(_11581));
                uint _11672 = (((_11659.x * 1597334677u) ^ (_11659.y * 3812015801u)) ^ (_11659.z * 2798796415u)) * 1597334677u;
                uint3 _11687 = uint3(int3(_11581 + float3(1.0, 0.0, 0.0)));
                uint _11700 = (((_11687.x * 1597334677u) ^ (_11687.y * 3812015801u)) ^ (_11687.z * 2798796415u)) * 1597334677u;
                float _11601 = _11592.x;
                uint3 _11715 = uint3(int3(_11581 + float3(0.0, 1.0, 0.0)));
                uint _11728 = (((_11715.x * 1597334677u) ^ (_11715.y * 3812015801u)) ^ (_11715.z * 2798796415u)) * 1597334677u;
                uint3 _11743 = uint3(int3(_11581 + float3(1.0, 1.0, 0.0)));
                uint _11756 = (((_11743.x * 1597334677u) ^ (_11743.y * 3812015801u)) ^ (_11743.z * 2798796415u)) * 1597334677u;
                float _11617 = _11592.y;
                uint3 _11771 = uint3(int3(_11581 + float3(0.0, 0.0, 1.0)));
                uint _11784 = (((_11771.x * 1597334677u) ^ (_11771.y * 3812015801u)) ^ (_11771.z * 2798796415u)) * 1597334677u;
                uint3 _11799 = uint3(int3(_11581 + float3(1.0, 0.0, 1.0)));
                uint _11812 = (((_11799.x * 1597334677u) ^ (_11799.y * 3812015801u)) ^ (_11799.z * 2798796415u)) * 1597334677u;
                uint3 _11827 = uint3(int3(_11581 + float3(0.0, 1.0, 1.0)));
                uint _11840 = (((_11827.x * 1597334677u) ^ (_11827.y * 3812015801u)) ^ (_11827.z * 2798796415u)) * 1597334677u;
                uint3 _11855 = uint3(int3(_11581 + float3(1.0)));
                uint _11868 = (((_11855.x * 1597334677u) ^ (_11855.y * 3812015801u)) ^ (_11855.z * 2798796415u)) * 1597334677u;
                float3 _11506 = float3(_11489 * 61.0, (_11478 * 4.0) + 7.0);
                float3 _11894 = floor(_11506);
                float3 _11897 = _11506 - _11894;
                float3 _11905 = (_11897 * _11897) * (float3(3.0) - (_11897 * 2.0));
                uint3 _11972 = uint3(int3(_11894));
                uint _11985 = (((_11972.x * 1597334677u) ^ (_11972.y * 3812015801u)) ^ (_11972.z * 2798796415u)) * 1597334677u;
                uint3 _12000 = uint3(int3(_11894 + float3(1.0, 0.0, 0.0)));
                uint _12013 = (((_12000.x * 1597334677u) ^ (_12000.y * 3812015801u)) ^ (_12000.z * 2798796415u)) * 1597334677u;
                float _11914 = _11905.x;
                uint3 _12028 = uint3(int3(_11894 + float3(0.0, 1.0, 0.0)));
                uint _12041 = (((_12028.x * 1597334677u) ^ (_12028.y * 3812015801u)) ^ (_12028.z * 2798796415u)) * 1597334677u;
                uint3 _12056 = uint3(int3(_11894 + float3(1.0, 1.0, 0.0)));
                uint _12069 = (((_12056.x * 1597334677u) ^ (_12056.y * 3812015801u)) ^ (_12056.z * 2798796415u)) * 1597334677u;
                float _11930 = _11905.y;
                uint3 _12084 = uint3(int3(_11894 + float3(0.0, 0.0, 1.0)));
                uint _12097 = (((_12084.x * 1597334677u) ^ (_12084.y * 3812015801u)) ^ (_12084.z * 2798796415u)) * 1597334677u;
                uint3 _12112 = uint3(int3(_11894 + float3(1.0, 0.0, 1.0)));
                uint _12125 = (((_12112.x * 1597334677u) ^ (_12112.y * 3812015801u)) ^ (_12112.z * 2798796415u)) * 1597334677u;
                uint3 _12140 = uint3(int3(_11894 + float3(0.0, 1.0, 1.0)));
                uint _12153 = (((_12140.x * 1597334677u) ^ (_12140.y * 3812015801u)) ^ (_12140.z * 2798796415u)) * 1597334677u;
                uint3 _12168 = uint3(int3(_11894 + float3(1.0)));
                uint _12181 = (((_12168.x * 1597334677u) ^ (_12168.y * 3812015801u)) ^ (_12168.z * 2798796415u)) * 1597334677u;
                float3 _11517 = float3(_11489 * 9.0, (_11478 * 7.0) + 3.0);
                float3 _12207 = floor(_11517);
                float3 _12210 = _11517 - _12207;
                float3 _12218 = (_12210 * _12210) * (float3(3.0) - (_12210 * 2.0));
                uint3 _12285 = uint3(int3(_12207));
                uint _12298 = (((_12285.x * 1597334677u) ^ (_12285.y * 3812015801u)) ^ (_12285.z * 2798796415u)) * 1597334677u;
                uint3 _12313 = uint3(int3(_12207 + float3(1.0, 0.0, 0.0)));
                uint _12326 = (((_12313.x * 1597334677u) ^ (_12313.y * 3812015801u)) ^ (_12313.z * 2798796415u)) * 1597334677u;
                float _12227 = _12218.x;
                uint3 _12341 = uint3(int3(_12207 + float3(0.0, 1.0, 0.0)));
                uint _12354 = (((_12341.x * 1597334677u) ^ (_12341.y * 3812015801u)) ^ (_12341.z * 2798796415u)) * 1597334677u;
                uint3 _12369 = uint3(int3(_12207 + float3(1.0, 1.0, 0.0)));
                uint _12382 = (((_12369.x * 1597334677u) ^ (_12369.y * 3812015801u)) ^ (_12369.z * 2798796415u)) * 1597334677u;
                float _12243 = _12218.y;
                uint3 _12397 = uint3(int3(_12207 + float3(0.0, 0.0, 1.0)));
                uint _12410 = (((_12397.x * 1597334677u) ^ (_12397.y * 3812015801u)) ^ (_12397.z * 2798796415u)) * 1597334677u;
                uint3 _12425 = uint3(int3(_12207 + float3(1.0, 0.0, 1.0)));
                uint _12438 = (((_12425.x * 1597334677u) ^ (_12425.y * 3812015801u)) ^ (_12425.z * 2798796415u)) * 1597334677u;
                uint3 _12453 = uint3(int3(_12207 + float3(0.0, 1.0, 1.0)));
                uint _12466 = (((_12453.x * 1597334677u) ^ (_12453.y * 3812015801u)) ^ (_12453.z * 2798796415u)) * 1597334677u;
                uint3 _12481 = uint3(int3(_12207 + float3(1.0)));
                uint _12494 = (((_12481.x * 1597334677u) ^ (_12481.y * 3812015801u)) ^ (_12481.z * 2798796415u)) * 1597334677u;
                float _11521 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11672 ^ (_11672 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11700 ^ (_11700 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11601), mix(float((_11728 ^ (_11728 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11756 ^ (_11756 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11601), _11617), mix(mix(float((_11784 ^ (_11784 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11812 ^ (_11812 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11601), mix(float((_11840 ^ (_11840 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11868 ^ (_11868 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11601), _11617), _11592.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_11985 ^ (_11985 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12013 ^ (_12013 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11914), mix(float((_12041 ^ (_12041 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12069 ^ (_12069 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11914), _11930), mix(mix(float((_12097 ^ (_12097 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12125 ^ (_12125 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11914), mix(float((_12153 ^ (_12153 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12181 ^ (_12181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11914), _11930), _11905.z) * 0.3499999940395355224609375));
                float3 _11544 = mix((_3203._m4.xyz * (0.449999988079071044921875 + _11521)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_12298 ^ (_12298 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12326 ^ (_12326 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12227), mix(float((_12354 ^ (_12354 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12382 ^ (_12382 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12227), _12243), mix(mix(float((_12410 ^ (_12410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12438 ^ (_12438 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12227), mix(float((_12466 ^ (_12466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12494 ^ (_12494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12227), _12243), _12218.z))), (_3203._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11478 - (_3203._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12524 = _10914 / float2(fast::max(_10916, 9.9999997473787516355514526367188e-05));
                float3 _12532 = float3(_12524 * 6.0, (_10916 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12593 = floor(_12532);
                float3 _12596 = _12532 - _12593;
                float3 _12604 = (_12596 * _12596) * (float3(3.0) - (_12596 * 2.0));
                uint3 _12671 = uint3(int3(_12593));
                uint _12684 = (((_12671.x * 1597334677u) ^ (_12671.y * 3812015801u)) ^ (_12671.z * 2798796415u)) * 1597334677u;
                uint3 _12699 = uint3(int3(_12593 + float3(1.0, 0.0, 0.0)));
                uint _12712 = (((_12699.x * 1597334677u) ^ (_12699.y * 3812015801u)) ^ (_12699.z * 2798796415u)) * 1597334677u;
                float _12613 = _12604.x;
                uint3 _12727 = uint3(int3(_12593 + float3(0.0, 1.0, 0.0)));
                uint _12740 = (((_12727.x * 1597334677u) ^ (_12727.y * 3812015801u)) ^ (_12727.z * 2798796415u)) * 1597334677u;
                uint3 _12755 = uint3(int3(_12593 + float3(1.0, 1.0, 0.0)));
                uint _12768 = (((_12755.x * 1597334677u) ^ (_12755.y * 3812015801u)) ^ (_12755.z * 2798796415u)) * 1597334677u;
                float _12629 = _12604.y;
                uint3 _12783 = uint3(int3(_12593 + float3(0.0, 0.0, 1.0)));
                uint _12796 = (((_12783.x * 1597334677u) ^ (_12783.y * 3812015801u)) ^ (_12783.z * 2798796415u)) * 1597334677u;
                uint3 _12811 = uint3(int3(_12593 + float3(1.0, 0.0, 1.0)));
                uint _12824 = (((_12811.x * 1597334677u) ^ (_12811.y * 3812015801u)) ^ (_12811.z * 2798796415u)) * 1597334677u;
                uint3 _12839 = uint3(int3(_12593 + float3(0.0, 1.0, 1.0)));
                uint _12852 = (((_12839.x * 1597334677u) ^ (_12839.y * 3812015801u)) ^ (_12839.z * 2798796415u)) * 1597334677u;
                uint3 _12867 = uint3(int3(_12593 + float3(1.0)));
                uint _12880 = (((_12867.x * 1597334677u) ^ (_12867.y * 3812015801u)) ^ (_12867.z * 2798796415u)) * 1597334677u;
                float3 _12541 = float3(_12524 * 15.0, (_10916 * 5.0) + 9.30000019073486328125);
                float3 _12906 = floor(_12541);
                float3 _12909 = _12541 - _12906;
                float3 _12917 = (_12909 * _12909) * (float3(3.0) - (_12909 * 2.0));
                uint3 _12984 = uint3(int3(_12906));
                uint _12997 = (((_12984.x * 1597334677u) ^ (_12984.y * 3812015801u)) ^ (_12984.z * 2798796415u)) * 1597334677u;
                uint3 _13012 = uint3(int3(_12906 + float3(1.0, 0.0, 0.0)));
                uint _13025 = (((_13012.x * 1597334677u) ^ (_13012.y * 3812015801u)) ^ (_13012.z * 2798796415u)) * 1597334677u;
                float _12926 = _12917.x;
                uint3 _13040 = uint3(int3(_12906 + float3(0.0, 1.0, 0.0)));
                uint _13053 = (((_13040.x * 1597334677u) ^ (_13040.y * 3812015801u)) ^ (_13040.z * 2798796415u)) * 1597334677u;
                uint3 _13068 = uint3(int3(_12906 + float3(1.0, 1.0, 0.0)));
                uint _13081 = (((_13068.x * 1597334677u) ^ (_13068.y * 3812015801u)) ^ (_13068.z * 2798796415u)) * 1597334677u;
                float _12942 = _12917.y;
                uint3 _13096 = uint3(int3(_12906 + float3(0.0, 0.0, 1.0)));
                uint _13109 = (((_13096.x * 1597334677u) ^ (_13096.y * 3812015801u)) ^ (_13096.z * 2798796415u)) * 1597334677u;
                uint3 _13124 = uint3(int3(_12906 + float3(1.0, 0.0, 1.0)));
                uint _13137 = (((_13124.x * 1597334677u) ^ (_13124.y * 3812015801u)) ^ (_13124.z * 2798796415u)) * 1597334677u;
                uint3 _13152 = uint3(int3(_12906 + float3(0.0, 1.0, 1.0)));
                uint _13165 = (((_13152.x * 1597334677u) ^ (_13152.y * 3812015801u)) ^ (_13152.z * 2798796415u)) * 1597334677u;
                uint3 _13180 = uint3(int3(_12906 + float3(1.0)));
                uint _13193 = (((_13180.x * 1597334677u) ^ (_13180.y * 3812015801u)) ^ (_13180.z * 2798796415u)) * 1597334677u;
                float _12558 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12997 ^ (_12997 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13025 ^ (_13025 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12926), mix(float((_13053 ^ (_13053 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13081 ^ (_13081 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12926), _12942), mix(mix(float((_13109 ^ (_13109 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13137 ^ (_13137 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12926), mix(float((_13165 ^ (_13165 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13193 ^ (_13193 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12926), _12942), _12917.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10916);
                float _12567 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12684 ^ (_12684 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12712 ^ (_12712 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12613), mix(float((_12740 ^ (_12740 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12768 ^ (_12768 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12613), _12629), mix(mix(float((_12796 ^ (_12796 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12824 ^ (_12824 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12613), mix(float((_12852 ^ (_12852 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12880 ^ (_12880 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12613), _12629), _12604.z)) - 1.0), 24.0) + _12558) * smoothstep(_3203._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10916);
                _25087 = _11066;
                _25085 = 1.0 - _11066;
                _25081 = mix(mix(float3(0.0040000001899898052215576171875), _11544 * (1.0 - ((_3203._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11478))), float3(smoothstep(_3203._m5.w - 0.02500000037252902984619140625, _3203._m5.w + 0.02500000037252902984619140625, _11478))), mix(_3203._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10916))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12567 * _3203._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3203._m6.x)), float3(_11066));
            }
            else
            {
                float2 _13223 = _10914 / float2(fast::max(_10916, 9.9999997473787516355514526367188e-05));
                float3 _13231 = float3(_13223 * 6.0, (_10916 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13292 = floor(_13231);
                float3 _13295 = _13231 - _13292;
                float3 _13303 = (_13295 * _13295) * (float3(3.0) - (_13295 * 2.0));
                uint3 _13370 = uint3(int3(_13292));
                uint _13383 = (((_13370.x * 1597334677u) ^ (_13370.y * 3812015801u)) ^ (_13370.z * 2798796415u)) * 1597334677u;
                uint3 _13398 = uint3(int3(_13292 + float3(1.0, 0.0, 0.0)));
                uint _13411 = (((_13398.x * 1597334677u) ^ (_13398.y * 3812015801u)) ^ (_13398.z * 2798796415u)) * 1597334677u;
                float _13312 = _13303.x;
                uint3 _13426 = uint3(int3(_13292 + float3(0.0, 1.0, 0.0)));
                uint _13439 = (((_13426.x * 1597334677u) ^ (_13426.y * 3812015801u)) ^ (_13426.z * 2798796415u)) * 1597334677u;
                uint3 _13454 = uint3(int3(_13292 + float3(1.0, 1.0, 0.0)));
                uint _13467 = (((_13454.x * 1597334677u) ^ (_13454.y * 3812015801u)) ^ (_13454.z * 2798796415u)) * 1597334677u;
                float _13328 = _13303.y;
                uint3 _13482 = uint3(int3(_13292 + float3(0.0, 0.0, 1.0)));
                uint _13495 = (((_13482.x * 1597334677u) ^ (_13482.y * 3812015801u)) ^ (_13482.z * 2798796415u)) * 1597334677u;
                uint3 _13510 = uint3(int3(_13292 + float3(1.0, 0.0, 1.0)));
                uint _13523 = (((_13510.x * 1597334677u) ^ (_13510.y * 3812015801u)) ^ (_13510.z * 2798796415u)) * 1597334677u;
                uint3 _13538 = uint3(int3(_13292 + float3(0.0, 1.0, 1.0)));
                uint _13551 = (((_13538.x * 1597334677u) ^ (_13538.y * 3812015801u)) ^ (_13538.z * 2798796415u)) * 1597334677u;
                uint3 _13566 = uint3(int3(_13292 + float3(1.0)));
                uint _13579 = (((_13566.x * 1597334677u) ^ (_13566.y * 3812015801u)) ^ (_13566.z * 2798796415u)) * 1597334677u;
                float3 _13240 = float3(_13223 * 15.0, (_10916 * 5.0) + 9.30000019073486328125);
                float3 _13605 = floor(_13240);
                float3 _13608 = _13240 - _13605;
                float3 _13616 = (_13608 * _13608) * (float3(3.0) - (_13608 * 2.0));
                uint3 _13683 = uint3(int3(_13605));
                uint _13696 = (((_13683.x * 1597334677u) ^ (_13683.y * 3812015801u)) ^ (_13683.z * 2798796415u)) * 1597334677u;
                uint3 _13711 = uint3(int3(_13605 + float3(1.0, 0.0, 0.0)));
                uint _13724 = (((_13711.x * 1597334677u) ^ (_13711.y * 3812015801u)) ^ (_13711.z * 2798796415u)) * 1597334677u;
                float _13625 = _13616.x;
                uint3 _13739 = uint3(int3(_13605 + float3(0.0, 1.0, 0.0)));
                uint _13752 = (((_13739.x * 1597334677u) ^ (_13739.y * 3812015801u)) ^ (_13739.z * 2798796415u)) * 1597334677u;
                uint3 _13767 = uint3(int3(_13605 + float3(1.0, 1.0, 0.0)));
                uint _13780 = (((_13767.x * 1597334677u) ^ (_13767.y * 3812015801u)) ^ (_13767.z * 2798796415u)) * 1597334677u;
                float _13641 = _13616.y;
                uint3 _13795 = uint3(int3(_13605 + float3(0.0, 0.0, 1.0)));
                uint _13808 = (((_13795.x * 1597334677u) ^ (_13795.y * 3812015801u)) ^ (_13795.z * 2798796415u)) * 1597334677u;
                uint3 _13823 = uint3(int3(_13605 + float3(1.0, 0.0, 1.0)));
                uint _13836 = (((_13823.x * 1597334677u) ^ (_13823.y * 3812015801u)) ^ (_13823.z * 2798796415u)) * 1597334677u;
                uint3 _13851 = uint3(int3(_13605 + float3(0.0, 1.0, 1.0)));
                uint _13864 = (((_13851.x * 1597334677u) ^ (_13851.y * 3812015801u)) ^ (_13851.z * 2798796415u)) * 1597334677u;
                uint3 _13879 = uint3(int3(_13605 + float3(1.0)));
                uint _13892 = (((_13879.x * 1597334677u) ^ (_13879.y * 3812015801u)) ^ (_13879.z * 2798796415u)) * 1597334677u;
                float _13257 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13696 ^ (_13696 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13724 ^ (_13724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13625), mix(float((_13752 ^ (_13752 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13780 ^ (_13780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13625), _13641), mix(mix(float((_13808 ^ (_13808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13836 ^ (_13836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13625), mix(float((_13864 ^ (_13864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13892 ^ (_13892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13625), _13641), _13616.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10916);
                float _13266 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13383 ^ (_13383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13411 ^ (_13411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13312), mix(float((_13439 ^ (_13439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13467 ^ (_13467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13312), _13328), mix(mix(float((_13495 ^ (_13495 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13523 ^ (_13523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13312), mix(float((_13551 ^ (_13551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13579 ^ (_13579 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13312), _13328), _13303.z)) - 1.0), 24.0) + _13257) * smoothstep(_3203._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10916);
                _25087 = 1.0;
                _25085 = 0.0;
                _25081 = mix(_3203._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10916))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13266 * _3203._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3203._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3203._m4.w, _3203._m4.w + 0.070000000298023223876953125, _10916))));
            }
            float _11126 = _10914.y;
            float _11141 = _10922 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10914.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _11126)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_11126))));
            float _11143 = mix(1.0, _11141, 0.60000002384185791015625);
            float _11146 = dot(_5815, _5797);
            float3 _11180 = mix(_5815, _25076, float3(_25085));
            float3 _11184 = reflect(-_5804, _5815);
            bool _13909 = _367._m29.x > 0.5;
            float3 _25105;
            float3 _25112;
            if (_13909)
            {
                float _13976 = _11180.x;
                float _13981 = _11180.z;
                float _13983 = (_367._m29.z * _13976) - (_367._m29.w * _13981);
                float _13985 = _11180.y;
                float _13996 = (_367._m29.w * _13976) + (_367._m29.z * _13981);
                float _14014 = 1.09254801273345947265625 * _13983;
                spvUnsafeArray<float, 9> _22390 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13985, 0.48860299587249755859375 * _13996, 0.48860299587249755859375 * _13983, _14014 * _13985, (1.09254801273345947265625 * _13985) * _13996, 0.3153919875621795654296875 * (((3.0 * _13996) * _13996) - 1.0), _14014 * _13996, 0.546274006366729736328125 * ((_13983 * _13983) - (_13985 * _13985)) });
                spvUnsafeArray<float, 9> _13928 = _22390;
                float3 _25090;
                _25090 = float3(0.0);
                for (int _25089 = 0; _25089 < 9; )
                {
                    _25090 += (_1917.read(uint2((int2(496, 256) + int2(_25089, 0))), 0).xyz * _13928[_25089]);
                    _25089++;
                    continue;
                }
                float _14109 = _11184.x;
                float _14114 = _11184.z;
                float2 _14146 = float2((precise::atan2((_367._m29.z * _14109) - (_367._m29.w * _14114), -((_367._m29.w * _14109) + (_367._m29.z * _14114))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_11184.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _14167 = (_14146 * float2(512.0, 256.0)) - float2(0.5);
                float2 _14169 = floor(_14167);
                float2 _14172 = _14167 - _14169;
                int _14175 = int(_14169.x);
                int _14178 = int(_14169.y);
                int _25091;
                if (_14175 < 0)
                {
                    _25091 = _14175 + 512;
                }
                else
                {
                    _25091 = _14175;
                }
                int _25092;
                if (_25091 >= 512)
                {
                    _25092 = _25091 - 512;
                }
                else
                {
                    _25092 = _25091;
                }
                int _14198 = _25092 + 1;
                int _25999 = (_14198 == 512) ? 0 : _14198;
                int _14213 = min((_14178 + 1), 255);
                int _14215 = max(_14178, 0);
                float3 _14268 = float3(_14172.x);
                float2 _14300 = (_14146 * float2(256.0, 128.0)) - float2(0.5);
                float2 _14302 = floor(_14300);
                float2 _14305 = _14300 - _14302;
                int _14308 = int(_14302.x);
                int _14311 = int(_14302.y);
                int _25098;
                if (_14308 < 0)
                {
                    _25098 = _14308 + 256;
                }
                else
                {
                    _25098 = _14308;
                }
                int _25099;
                if (_25098 >= 256)
                {
                    _25099 = _25098 - 256;
                }
                else
                {
                    _25099 = _25098;
                }
                int _14331 = _25099 + 1;
                int _26000 = (_14331 == 256) ? 0 : _14331;
                int _14346 = min((_14311 + 1), 127);
                int _14348 = max(_14311, 0);
                float3 _14401 = float3(_14305.x);
                _25112 = mix(mix(mix(_1917.read(uint2(int2(_25092, _14215)), 0).xyz, _1917.read(uint2(int2(_25999, _14215)), 0).xyz, _14268), mix(_1917.read(uint2(int2(_25092, _14213)), 0).xyz, _1917.read(uint2(int2(_25999, _14213)), 0).xyz, _14268), float3(_14172.y)), mix(mix(_1917.read(uint2((int2(0, 256) + int2(_25099, _14348))), 0).xyz, _1917.read(uint2((int2(0, 256) + int2(_26000, _14348))), 0).xyz, _14401), mix(_1917.read(uint2((int2(0, 256) + int2(_25099, _14346))), 0).xyz, _1917.read(uint2((int2(0, 256) + int2(_26000, _14346))), 0).xyz, _14401), float3(_14305.y)), float3(0.3499999940395355224609375)) * _367._m29.y;
                _25105 = fast::max(_25090, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _14429 = mix(_367._m9.xyz, _367._m8.xyz, float3((_11180.y * 0.5) + 0.5)) * _367._m8.w;
                _25112 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_11184.y * 0.5) + 0.5)) * _367._m8.w, _14429, float3(0.070000000298023223876953125));
                _25105 = _14429;
            }
            float3 _11196 = (((float3((fast::max((dot(_25076, _5797) * 0.64999997615814208984375) + (_11146 * 0.3499999940395355224609375), 0.0) * _25085) + (fast::max((_11146 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25087)) * _5859) * _24453) * _11143) + ((_25105 * _24468) * _11141);
            float _11200 = fast::max(dot(_5815, _5804), 9.9999997473787516355514526367188e-05);
            float _11206 = fast::clamp(_11146, 0.0, 1.0);
            float _11219 = fast::clamp(dot(_5815, _5809), 0.0, 1.0);
            float _14472 = ((_11219 * _11219) * (-0.999975979328155517578125)) + 1.0;
            float _14496 = sqrt(((_11200 * _11200) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _11237 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5804, _5809), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14472) * _14472) * fast::max((_11206 * _14496) + (_11200 * sqrt(((_11206 * _11206) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11206) * _5859) * _24453) * _11143;
            float3 _25124;
            float3 _25138;
            if (_367._m13.w > 0.5)
            {
                float2 _14541 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _14569 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _14541.y) * _367._m13.x) + _14541.x);
                uint _14571 = _14569 >> uint(2);
                uint _14573 = _14569 & 3u;
                uint _14577 = _3088._m0[_14571][_14573] & 65535u;
                uint _14579 = _3088._m0[_14571][_14573] >> uint(16);
                float3 _25125;
                float3 _25139;
                _25139 = _11196;
                _25125 = _11237;
                for (uint _25121 = _14577; _25121 < (_14577 + _14579); )
                {
                    uint _14585 = _25121 / 3u;
                    uint _14598 = (_3109._m0[_14585 >> uint(2)][_14585 & 3u] >> ((_25121 - (_14585 * 3u)) * 10u)) & 1023u;
                    float3 _14615 = _2952._m0[_14598].xyz - in.m_2959;
                    float _14618 = dot(_14615, _14615);
                    float _14622 = _14618 * _2952._m0[_14598].w;
                    float _14627 = fast::clamp(1.0 - (_14622 * _14622), 0.0, 1.0);
                    float3 _14632 = _14615 * rsqrt(fast::max(_14618, 9.9999999392252902907785028219223e-09));
                    float _14650 = fast::clamp((dot(-_14632, _2994._m0[_14598].xyz) * _2986._m0[_14598].w) + _2994._m0[_14598].w, 0.0, 1.0);
                    float3 _11263 = (_2986._m0[_14598].xyz * ((((_14627 * _14627) * _14650) * _14650) / fast::max(_14618, 9.9999997473787516355514526367188e-05))) * _11143;
                    float _11267 = dot(_5815, _14632);
                    float3 _11298 = fast::normalize(_14632 + _5804);
                    float _11300 = fast::clamp(_11267, 0.0, 1.0);
                    float _11313 = fast::clamp(dot(_5815, _11298), 0.0, 1.0);
                    float _14689 = ((_11313 * _11313) * (-0.999975979328155517578125)) + 1.0;
                    _25139 += (float3((fast::max((dot(_25076, _14632) * 0.64999997615814208984375) + (_11267 * 0.3499999940395355224609375), 0.0) * _25085) + (fast::max((_11267 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25087)) * _11263);
                    _25125 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5804, _11298), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14689) * _14689) * fast::max((_11300 * _14496) + (_11200 * sqrt(((_11300 * _11300) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11300) * _11263);
                    _25121++;
                    continue;
                }
                _25138 = _25139;
                _25124 = _25125;
            }
            else
            {
                _25138 = _11196;
                _25124 = _11237;
            }
            float2 _25122;
            if (_13909)
            {
                _25122 = _2023.sample(_2025, (((float2(_11200, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _25122 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _11200)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _11345 = (float3(0.02500000037252902984619140625) * _25122.x) + float3(_25122.y);
            float3 _11353 = _25124 + ((_11345 * _25112) * mix(1.0, _11141, 0.699999988079071044921875));
            _25340 = _11353;
            _25180 = (((_25081 * _24410) * _25138) * (float3(1.0) - _11345)) + _11353;
        }
        else
        {
            float3 _24471;
            do
            {
                if ((_3203._m3.x <= 0.0) || (_3203._m3.y <= 0.0))
                {
                    _24471 = _23611;
                    break;
                }
                float3 _15299 = dfdx(in.m_2372);
                float3 _15301 = dfdy(in.m_2372);
                float _15308 = fast::max(length(_15299), length(_15301)) * _3203._m3.y;
                float _15311 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _15308);
                if (_15311 <= 0.0)
                {
                    _24471 = _23611;
                    break;
                }
                float3 _15319 = in.m_2372 * _3203._m3.y;
                float3 _15430 = floor(_15319);
                float3 _15433 = _15319 - _15430;
                float3 _15441 = (_15433 * _15433) * (float3(3.0) - (_15433 * 2.0));
                uint3 _15640 = uint3(int3(_15430));
                uint _15653 = (((_15640.x * 1597334677u) ^ (_15640.y * 3812015801u)) ^ (_15640.z * 2798796415u)) * 1597334677u;
                float _15660 = float((_15653 ^ (_15653 >> uint(16))) & 65535u);
                float _15661 = _15660 * 1.525902189314365386962890625e-05;
                uint3 _15668 = uint3(int3(_15430 + float3(1.0, 0.0, 0.0)));
                uint _15681 = (((_15668.x * 1597334677u) ^ (_15668.y * 3812015801u)) ^ (_15668.z * 2798796415u)) * 1597334677u;
                float _15689 = float((_15681 ^ (_15681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15696 = uint3(int3(_15430 + float3(0.0, 1.0, 0.0)));
                uint _15709 = (((_15696.x * 1597334677u) ^ (_15696.y * 3812015801u)) ^ (_15696.z * 2798796415u)) * 1597334677u;
                float _15717 = float((_15709 ^ (_15709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15724 = uint3(int3(_15430 + float3(1.0, 1.0, 0.0)));
                uint _15737 = (((_15724.x * 1597334677u) ^ (_15724.y * 3812015801u)) ^ (_15724.z * 2798796415u)) * 1597334677u;
                float _15745 = float((_15737 ^ (_15737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15752 = uint3(int3(_15430 + float3(0.0, 0.0, 1.0)));
                uint _15765 = (((_15752.x * 1597334677u) ^ (_15752.y * 3812015801u)) ^ (_15752.z * 2798796415u)) * 1597334677u;
                float _15773 = float((_15765 ^ (_15765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15780 = uint3(int3(_15430 + float3(1.0, 0.0, 1.0)));
                uint _15793 = (((_15780.x * 1597334677u) ^ (_15780.y * 3812015801u)) ^ (_15780.z * 2798796415u)) * 1597334677u;
                float _15801 = float((_15793 ^ (_15793 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15808 = uint3(int3(_15430 + float3(0.0, 1.0, 1.0)));
                uint _15821 = (((_15808.x * 1597334677u) ^ (_15808.y * 3812015801u)) ^ (_15808.z * 2798796415u)) * 1597334677u;
                float _15829 = float((_15821 ^ (_15821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15836 = uint3(int3(_15430 + float3(1.0)));
                uint _15849 = (((_15836.x * 1597334677u) ^ (_15836.y * 3812015801u)) ^ (_15836.z * 2798796415u)) * 1597334677u;
                float _15473 = _15689 - _15661;
                float _15476 = _15717 - _15661;
                float _15479 = _15773 - _15661;
                float _15482 = _15661 - _15689;
                float _15486 = (_15482 - _15717) + _15745;
                float _15493 = ((_15661 - _15717) - _15773) + _15829;
                float _15500 = (_15482 - _15773) + _15801;
                float _15516 = (((((((_15660 * (-1.525902189314365386962890625e-05)) + _15689) + _15717) - _15745) + _15773) - _15801) - _15829) + (float((_15849 ^ (_15849 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15520 = _15441.x;
                float _15525 = _15441.y;
                float _15530 = _15441.z;
                float _15536 = _15486 * _15520;
                float _15544 = _15493 * _15525;
                float _15552 = _15500 * _15530;
                float _15563 = (_15516 * _15520) * _15525;
                float _15567 = ((((((_15661 + (_15473 * _15520)) + (_15476 * _15525)) + (_15479 * _15530)) + (_15536 * _15525)) + (_15544 * _15530)) + (_15552 * _15520)) + (_15563 * _15530);
                float _15324 = 1.0 - _15567;
                float3 _15336 = (_15319 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15890 = floor(_15336);
                float3 _15893 = _15336 - _15890;
                float3 _15901 = (_15893 * _15893) * (float3(3.0) - (_15893 * 2.0));
                uint3 _16100 = uint3(int3(_15890));
                uint _16113 = (((_16100.x * 1597334677u) ^ (_16100.y * 3812015801u)) ^ (_16100.z * 2798796415u)) * 1597334677u;
                float _16120 = float((_16113 ^ (_16113 >> uint(16))) & 65535u);
                float _16121 = _16120 * 1.525902189314365386962890625e-05;
                uint3 _16128 = uint3(int3(_15890 + float3(1.0, 0.0, 0.0)));
                uint _16141 = (((_16128.x * 1597334677u) ^ (_16128.y * 3812015801u)) ^ (_16128.z * 2798796415u)) * 1597334677u;
                float _16149 = float((_16141 ^ (_16141 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16156 = uint3(int3(_15890 + float3(0.0, 1.0, 0.0)));
                uint _16169 = (((_16156.x * 1597334677u) ^ (_16156.y * 3812015801u)) ^ (_16156.z * 2798796415u)) * 1597334677u;
                float _16177 = float((_16169 ^ (_16169 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16184 = uint3(int3(_15890 + float3(1.0, 1.0, 0.0)));
                uint _16197 = (((_16184.x * 1597334677u) ^ (_16184.y * 3812015801u)) ^ (_16184.z * 2798796415u)) * 1597334677u;
                float _16205 = float((_16197 ^ (_16197 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16212 = uint3(int3(_15890 + float3(0.0, 0.0, 1.0)));
                uint _16225 = (((_16212.x * 1597334677u) ^ (_16212.y * 3812015801u)) ^ (_16212.z * 2798796415u)) * 1597334677u;
                float _16233 = float((_16225 ^ (_16225 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16240 = uint3(int3(_15890 + float3(1.0, 0.0, 1.0)));
                uint _16253 = (((_16240.x * 1597334677u) ^ (_16240.y * 3812015801u)) ^ (_16240.z * 2798796415u)) * 1597334677u;
                float _16261 = float((_16253 ^ (_16253 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16268 = uint3(int3(_15890 + float3(0.0, 1.0, 1.0)));
                uint _16281 = (((_16268.x * 1597334677u) ^ (_16268.y * 3812015801u)) ^ (_16268.z * 2798796415u)) * 1597334677u;
                float _16289 = float((_16281 ^ (_16281 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16296 = uint3(int3(_15890 + float3(1.0)));
                uint _16309 = (((_16296.x * 1597334677u) ^ (_16296.y * 3812015801u)) ^ (_16296.z * 2798796415u)) * 1597334677u;
                float _15942 = _16121 - _16149;
                float _15946 = (_15942 - _16177) + _16205;
                float _15953 = ((_16121 - _16177) - _16233) + _16289;
                float _15960 = (_15942 - _16233) + _16261;
                float _15976 = (((((((_16120 * (-1.525902189314365386962890625e-05)) + _16149) + _16177) - _16205) + _16233) - _16261) - _16289) + (float((_16309 ^ (_16309 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15980 = _15901.x;
                float _15985 = _15901.y;
                float _15990 = _15901.z;
                float3 _15353 = ((float4(_15567, ((_15433 * 6.0) * (float3(1.0) - _15433)) * float3(((_15473 + (_15486 * _15525)) + _15552) + ((_15516 * _15525) * _15530), ((_15476 + (_15493 * _15530)) + _15536) + ((_15516 * _15530) * _15520), ((_15479 + (_15500 * _15520)) + _15544) + _15563)).yzw * (((4.0 * _15324) * _15324) * _15324)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25977, ((_15893 * 6.0) * (float3(1.0) - _15893)) * float3((((_16149 - _16121) + (_15946 * _15985)) + (_15960 * _15990)) + ((_15976 * _15985) * _15990), (((_16177 - _16121) + (_15953 * _15990)) + (_15946 * _15980)) + ((_15976 * _15990) * _15980), (((_16233 - _16121) + (_15960 * _15980)) + (_15953 * _15985)) + ((_15976 * _15980) * _15985))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _15308 * 2.900000095367431640625)))) * ((0.25 * _3203._m3.x) * _15311);
                float3 _15361 = dfdx(in.m_2959);
                float3 _15363 = dfdy(in.m_2959);
                float3 _15366 = cross(_15363, _23611);
                float _15372 = dot(_15361, _15366);
                float _15374 = abs(_15372);
                if (_15374 < 9.9999996826552253889678874634872e-21)
                {
                    _24471 = _23611;
                    break;
                }
                _24471 = fast::normalize((_23611 * _15374) - (((_15366 * dot(_15353, _15299)) + (cross(_23611, _15361) * dot(_15353, _15301))) * sign(_15372)));
                break;
            } while(false);
            float _14899 = fast::max(dot(_24471, _5804), 9.9999997473787516355514526367188e-05);
            float3 _14907 = mix(float3(0.0280000008642673492431640625), _24410, float3(_24470));
            float3 _14913 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3203._m0.w, float3(0.0), float3(1.0));
            bool _14916 = _3203._m0.w > 0.0;
            bool _14922;
            if (_14916)
            {
                _14922 = _3203._m1.x > 0.0;
            }
            else
            {
                _14922 = _14916;
            }
            bool _14929 = _14922 && (isunordered(_3203._m1.w, 0.5) || _3203._m1.w <= 0.5);
            float _24472;
            if (_14922)
            {
                _24472 = _3203._m1.y;
            }
            else
            {
                _24472 = 0.0;
            }
            bool _14939 = _24472 > 0.0;
            float _24473;
            if (_14929 || _14939)
            {
                _24473 = fast::clamp(length(fwidth(_5815)) / fast::max(length(fwidth(in.m_2959)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _24473 = 0.0;
            }
            float _14953 = fast::max(_24473, 2.0);
            spvUnsafeArray<float3, 2> _3456;
            spvUnsafeArray<float3, 2> _3463;
            spvUnsafeArray<float3, 2> _3469;
            spvUnsafeArray<float3, 2> _3476;
            if (_14929)
            {
                float3 _16330 = (_3203._m0.xyz * (_3203._m1.x * 0.5)) * _24473;
                for (int _24474 = 0; _24474 < 2; )
                {
                    float3 _16340 = _16330 * ((_24474 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _16343 = _16340 * 1.35562622547149658203125;
                    _3456[_24474] = cos(_16343);
                    _3463[_24474] = sin(_16343);
                    float3 _16353 = _16340 * 2.8569700717926025390625;
                    _3469[_24474] = cos(_16353);
                    _3476[_24474] = sin(_16353);
                    _24474++;
                    continue;
                }
            }
            float3 _24480;
            if (_14929)
            {
                _24480 = fast::normalize(mix(_24471, _5815, float3(_14913.x)));
            }
            else
            {
                _24480 = _24471;
            }
            float3 _24482;
            if (_14929)
            {
                _24482 = fast::normalize(mix(_24471, _5815, float3(_14913.y * 0.60000002384185791015625)));
            }
            else
            {
                _24482 = _24471;
            }
            float3 _24484;
            if (_14929)
            {
                _24484 = fast::normalize(mix(_24471, _5815, float3(_14913.z * 0.4000000059604644775390625)));
            }
            else
            {
                _24484 = _24471;
            }
            float _15006 = dot(_24482, _5797);
            float3 _15010 = float3(dot(_24480, _5797), _15006, dot(_24484, _5797));
            float3 _24487;
            if (_14929)
            {
                float3 _16375 = fast::clamp(_15010, float3(-1.0), float3(1.0));
                float3 _16382 = sqrt(fast::max(float3(1.0) - (_16375 * _16375), float3(0.0)));
                float3 _24486;
                _24486 = float3(0.0);
                for (int _24485 = 0; _24485 < 2; )
                {
                    _24486 += ((((fast::max(_16375, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16375 * _3456[_24485]) - (_16382 * _3463[_24485]), float3(0.0)) + fast::max((_16375 * _3456[_24485]) + (_16382 * _3463[_24485]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16375 * _3469[_24485]) - (_16382 * _3476[_24485]), float3(0.0)) + fast::max((_16375 * _3469[_24485]) + (_16382 * _3476[_24485]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24485 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _24485++;
                    continue;
                }
                _24487 = mix(fast::max(_15010, float3(0.0)), _24486, _14913);
            }
            else
            {
                _24487 = float3(fast::max(_15006, 0.0));
            }
            float3 _15027 = (_24487 * _5859) * _24453;
            float3 _24494;
            do
            {
                float _16496 = fast::clamp(dot(_24471, _5797), 0.0, 1.0);
                if (_16496 <= 0.0)
                {
                    _24494 = float3(0.0);
                    break;
                }
                float _16504 = fast::clamp(dot(_24471, _5809), 0.0, 1.0);
                float _16515 = fast::clamp(_24469 * _3203._m2.x, 0.04500000178813934326171875, 1.0);
                float _16518 = _16515 * _16515;
                float _16578 = _16518 * _16518;
                float _16581 = _16504 * _16504;
                float _16585 = (_16581 * (_16578 - 1.0)) + 1.0;
                float _16603 = _14899 * _14899;
                float _16605 = 1.0 - _16578;
                float _16614 = _16496 * _16496;
                float _16526 = (_16578 / ((3.1415927410125732421875 * _16585) * _16585)) * (0.5 / fast::max((_16496 * sqrt((_16603 * _16605) + _16578)) + (_14899 * sqrt((_16614 * _16605) + _16578)), 9.9999997473787516355514526367188e-06));
                float _24493;
                if (_3203._m2.w > 0.5)
                {
                    float _16535 = fast::clamp(_24469 * _3203._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16538 = _16535 * _16535;
                    float _16633 = _16538 * _16538;
                    float _16640 = (_16581 * (_16633 - 1.0)) + 1.0;
                    float _16660 = 1.0 - _16633;
                    _24493 = mix(_16526, (_16633 / ((3.1415927410125732421875 * _16640) * _16640)) * (0.5 / fast::max((_16496 * sqrt((_16603 * _16660) + _16633)) + (_14899 * sqrt((_16614 * _16660) + _16633)), 9.9999997473787516355514526367188e-06)), _3203._m2.z);
                }
                else
                {
                    _24493 = _16526;
                }
                _24494 = (_14907 + ((float3(1.0) - _14907) * powr(1.0 - fast::clamp(dot(_5804, _5809), 0.0, 1.0), 5.0))) * ((_24493 * 3.1415927410125732421875) * _16496);
                break;
            } while(false);
            float3 _15040 = (_24494 * _5859) * _24453;
            bool _15051;
            if (_14939)
            {
                _15051 = dot(_5815, _5797) < 0.100000001490116119384765625;
            }
            else
            {
                _15051 = _14939;
            }
            bool _15057;
            if (_15051)
            {
                _15057 = _367._m4.w > 0.0;
            }
            else
            {
                _15057 = _15051;
            }
            float3 _24677;
            if (_15057)
            {
                float3 _24575;
                if (_5820)
                {
                    float3 _24574;
                    do
                    {
                        int _16709 = int(_367._m21.x);
                        if ((_367._m5.w < 0.5) || (_16709 == 0))
                        {
                            float _16817 = (1200.0 / _14953) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _16824 = (-_16817) * _16817;
                            _24574 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16824 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16824 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16824 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16824 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16824 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16824 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16728 = dot(_367._m20.xyz, in.m_2959) + _367._m20.w;
                        int _24499;
                        _24499 = 0;
                        for (;;)
                        {
                            bool _16734 = _24499 < (_16709 - 1);
                            bool _16742;
                            if (_16734)
                            {
                                _16742 = _16728 > _367._m16[_24499];
                            }
                            else
                            {
                                _16742 = _16734;
                            }
                            if (_16742)
                            {
                                _24499++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16728 > _367._m16[_24499])
                        {
                            float _16862 = (1200.0 / _14953) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _16869 = (-_16862) * _16862;
                            _24574 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16869 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16869 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16869 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16869 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16869 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16869 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16914;
                        float3 _16766 = in.m_2959 - (_5815 * fast::max(_367._m18[_24499] * 2.0, 0.0040000001899898052215576171875));
                        float _24518;
                        do
                        {
                            _16914 = _367._m14[_24499];
                            float4 _16920 = _16914 * float4(_16766 + (_5797 * 0.0199999995529651641845703125), 1.0);
                            float _16923 = _16920.x;
                            bool _16924 = _16923 < 0.0;
                            bool _16931;
                            if (!_16924)
                            {
                                _16931 = _16923 > 1.0;
                            }
                            else
                            {
                                _16931 = _16924;
                            }
                            bool _16938;
                            if (!_16931)
                            {
                                _16938 = _16920.y < 0.0;
                            }
                            else
                            {
                                _16938 = _16931;
                            }
                            bool _16945;
                            if (!_16938)
                            {
                                _16945 = _16920.y > 1.0;
                            }
                            else
                            {
                                _16945 = _16938;
                            }
                            if (_16945)
                            {
                                _24518 = 1.0;
                                break;
                            }
                            float _16982;
                            float2 _16958 = float2(float(_24499 & 1), float(_24499 >> 1)) * _367._m23.xy;
                            float _16961 = fast::min(_16920.z, 1.0);
                            float _24501;
                            do
                            {
                                _16982 = _367._m25.z;
                                if (_16982 <= 0.0)
                                {
                                    _24501 = _367._m22.z;
                                    break;
                                }
                                _24501 = fast::max(_367._m25.w * (length(float3(_16914[0].x, _16914[1].x, _16914[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _17032 = _16958 + (_16920.xy * _367._m23.xy);
                            float2 _17045 = _367._m22.xy * 0.5;
                            float4 _17058 = float4(_16958 + _17045, (_16958 + _367._m23.xy) - _17045);
                            float _24516;
                            do
                            {
                                int _17075 = int(_16982);
                                if (_17075 > 0)
                                {
                                    float2 _17109 = _367._m22.xy * _24501;
                                    float _17111 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _17119 = 1.0 / float(_17075);
                                    float _24514;
                                    float _24515;
                                    float2 _24517;
                                    _24517 = float2(cos(_17111), sin(_17111));
                                    _24515 = 0.0;
                                    _24514 = 0.0;
                                    for (int _24513 = 0; _24513 < _17075; )
                                    {
                                        float _17130 = (float(_24513) + 0.5) * _17119;
                                        float2 _17134 = _24517 * sqrt(_17130);
                                        float _17137 = 1.0 - (0.5 * _17130);
                                        _24517 = float2((_24517.x * (-0.7373688220977783203125)) - (_24517.y * 0.675490319728851318359375), (_24517.x * 0.675490319728851318359375) + (_24517.y * (-0.7373688220977783203125)));
                                        _24515 += _17137;
                                        _24514 += (_17137 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17032 + (_17134 * _17109), _17058.xy, _17058.zw), _16961).xy, _16961));
                                        _24513++;
                                        continue;
                                    }
                                    _24516 = _24514 / _24515;
                                    break;
                                }
                                float _24512;
                                do
                                {
                                    int _17223 = int(_367._m22.z);
                                    if (_17223 <= 0)
                                    {
                                        _24512 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17032, _17058.xy, _17058.zw), _16961).xy, _16961);
                                        break;
                                    }
                                    float2 _17246 = (_17032 / _367._m22.xy) + float2(0.5);
                                    float2 _17247 = floor(_17246);
                                    float2 _17252 = _17246 - _17247;
                                    float2 _17255 = _17247 - float2(0.5);
                                    bool _17259 = _17223 == 1;
                                    spvUnsafeArray<float2, 3> _17207;
                                    spvUnsafeArray<float2, 3> _17208;
                                    if (_17259)
                                    {
                                        float2 _17262 = _17252 * 2.0;
                                        _17207[0] = float2(3.0) - _17262;
                                        _17207[1] = float2(1.0) + _17262;
                                        _17208[0] = ((float2(2.0) - _17252) / _17207[0]) - float2(1.0);
                                        _17208[1] = (_17252 / _17207[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _17289 = _17252 * 3.0;
                                        _17207[0] = float2(4.0) - _17289;
                                        _17207[1] = float2(7.0);
                                        _17207[2] = float2(1.0) + _17289;
                                        _17208[0] = ((float2(3.0) - (_17252 * 2.0)) / _17207[0]) - float2(2.0);
                                        _17208[1] = (float2(3.0) + _17252) / _17207[1];
                                        _17208[2] = (_17252 / _17207[2]) + float2(2.0);
                                    }
                                    int _26002 = _17259 ? 2 : 3;
                                    int _24502;
                                    float _24505;
                                    _24505 = 0.0;
                                    _24502 = 0;
                                    float _24511;
                                    for (; _24502 < _26002; _24505 = _24511, _24502++)
                                    {
                                        _24511 = _24505;
                                        for (int _24508 = 0; _24508 < _26002; )
                                        {
                                            _24511 += ((_17207[_24508].x * _17207[_24502].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17255 + float2(_17208[_24508].x, _17208[_24502].y)), _17058.xy, _17058.zw), _16961).xy, _16961));
                                            _24508++;
                                            continue;
                                        }
                                    }
                                    _24512 = _24505 * (_17259 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24516 = _24512;
                                break;
                            } while(false);
                            _24518 = _24516;
                            break;
                        } while(false);
                        if (_24518 <= 0.0)
                        {
                            _24574 = float3(0.0);
                            break;
                        }
                        float3 _24520;
                        float3 _24521;
                        _24521 = float3(1.0);
                        _24520 = float3(0.0);
                        float3 _16800;
                        float3 _17427;
                        spvUnsafeArray<float2, 3> _17736;
                        spvUnsafeArray<float2, 3> _17737;
                        for (int _24519 = 0; _24519 < 4; _24521 = _17427, _24520 = _16800, _24519++)
                        {
                            float _17391 = (_3309[_24519] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _17398 = (-_17391) * _17391;
                            _17427 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17398 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17398 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17398 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17398 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17398 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17398 * 0.13495276868343353271484375));
                            float _24551;
                            do
                            {
                                float4 _17449 = _16914 * float4(_16766 + (_5797 * _3309[_24519]), 1.0);
                                float _17452 = _17449.x;
                                bool _17453 = _17452 < 0.0;
                                bool _17460;
                                if (!_17453)
                                {
                                    _17460 = _17452 > 1.0;
                                }
                                else
                                {
                                    _17460 = _17453;
                                }
                                bool _17467;
                                if (!_17460)
                                {
                                    _17467 = _17449.y < 0.0;
                                }
                                else
                                {
                                    _17467 = _17460;
                                }
                                bool _17474;
                                if (!_17467)
                                {
                                    _17474 = _17449.y > 1.0;
                                }
                                else
                                {
                                    _17474 = _17467;
                                }
                                if (_17474)
                                {
                                    _24551 = 1.0;
                                    break;
                                }
                                float _17511;
                                float2 _17487 = float2(float(_24499 & 1), float(_24499 >> 1)) * _367._m23.xy;
                                float _17490 = fast::min(_17449.z, 1.0);
                                float _24534;
                                do
                                {
                                    _17511 = _367._m25.z;
                                    if (_17511 <= 0.0)
                                    {
                                        _24534 = _367._m22.z;
                                        break;
                                    }
                                    _24534 = fast::max(_367._m25.w * (length(float3(_16914[0].x, _16914[1].x, _16914[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17561 = _17487 + (_17449.xy * _367._m23.xy);
                                float2 _17574 = _367._m22.xy * 0.5;
                                float4 _17587 = float4(_17487 + _17574, (_17487 + _367._m23.xy) - _17574);
                                float _24549;
                                do
                                {
                                    int _17604 = int(_17511);
                                    if (_17604 > 0)
                                    {
                                        float2 _17638 = _367._m22.xy * _24534;
                                        float _17640 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17648 = 1.0 / float(_17604);
                                        float _24547;
                                        float _24548;
                                        float2 _24550;
                                        _24550 = float2(cos(_17640), sin(_17640));
                                        _24548 = 0.0;
                                        _24547 = 0.0;
                                        for (int _24546 = 0; _24546 < _17604; )
                                        {
                                            float _17659 = (float(_24546) + 0.5) * _17648;
                                            float _17666 = 1.0 - (0.5 * _17659);
                                            float2 _17676 = fast::clamp(_17561 + ((_24550 * sqrt(_17659)) * _17638), _17587.xy, _17587.zw);
                                            _24550 = float2((_24550.x * (-0.7373688220977783203125)) - (_24550.y * 0.675490319728851318359375), (_24550.x * 0.675490319728851318359375) + (_24550.y * (-0.7373688220977783203125)));
                                            _24548 += _17666;
                                            _24547 += (_17666 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_17676, _17490).xy, _17490));
                                            _24546++;
                                            continue;
                                        }
                                        _24549 = _24547 / _24548;
                                        break;
                                    }
                                    float _24545;
                                    do
                                    {
                                        int _17752 = int(_367._m22.z);
                                        if (_17752 <= 0)
                                        {
                                            _24545 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17561, _17587.xy, _17587.zw), _17490).xy, _17490);
                                            break;
                                        }
                                        float2 _17775 = (_17561 / _367._m22.xy) + float2(0.5);
                                        float2 _17776 = floor(_17775);
                                        float2 _17781 = _17775 - _17776;
                                        float2 _17784 = _17776 - float2(0.5);
                                        bool _17788 = _17752 == 1;
                                        if (_17788)
                                        {
                                            float2 _17791 = _17781 * 2.0;
                                            _17736[0] = float2(3.0) - _17791;
                                            _17736[1] = float2(1.0) + _17791;
                                            _17737[0] = ((float2(2.0) - _17781) / _17736[0]) - float2(1.0);
                                            _17737[1] = (_17781 / _17736[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17818 = _17781 * 3.0;
                                            _17736[0] = float2(4.0) - _17818;
                                            _17736[1] = float2(7.0);
                                            _17736[2] = float2(1.0) + _17818;
                                            _17737[0] = ((float2(3.0) - (_17781 * 2.0)) / _17736[0]) - float2(2.0);
                                            _17737[1] = (float2(3.0) + _17781) / _17736[1];
                                            _17737[2] = (_17781 / _17736[2]) + float2(2.0);
                                        }
                                        int _26004 = _17788 ? 2 : 3;
                                        int _24535;
                                        float _24538;
                                        _24538 = 0.0;
                                        _24535 = 0;
                                        float _24544;
                                        for (; _24535 < _26004; _24538 = _24544, _24535++)
                                        {
                                            _24544 = _24538;
                                            for (int _24541 = 0; _24541 < _26004; )
                                            {
                                                _24544 += ((_17736[_24541].x * _17736[_24535].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17784 + float2(_17737[_24541].x, _17737[_24535].y)), _17587.xy, _17587.zw), _17490).xy, _17490));
                                                _24541++;
                                                continue;
                                            }
                                        }
                                        _24545 = _24538 * (_17788 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24549 = _24545;
                                    break;
                                } while(false);
                                _24551 = _24549;
                                break;
                            } while(false);
                            _16800 = _24520 + ((_24521 - _17427) * _24551);
                        }
                        _24574 = _24520;
                        break;
                    } while(false);
                    _24575 = _24574;
                }
                else
                {
                    float _17920 = (1200.0 / _14953) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                    float _17927 = (-_17920) * _17920;
                    _24575 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17927 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17927 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17927 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17927 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17927 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17927 * 0.13495276868343353271484375));
                }
                float _15074 = dot(_5815, _5797);
                _24677 = _15027 + ((_24575 * _5859) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15074) * fast::clamp(0.300000011920928955078125 - _15074, 0.0, 1.0)) * _24472) * 2.0));
            }
            else
            {
                _24677 = _15027;
            }
            float3 _24676;
            float3 _24688;
            if (_367._m13.w > 0.5)
            {
                float2 _17992 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _18020 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _17992.y) * _367._m13.x) + _17992.x);
                uint _18022 = _18020 >> uint(2);
                uint _18024 = _18020 & 3u;
                uint _18028 = _3088._m0[_18022][_18024] & 65535u;
                uint _18030 = _3088._m0[_18022][_18024] >> uint(16);
                float3 _24678;
                float3 _24719;
                _24719 = _15040;
                _24678 = _24677;
                float3 _15160;
                spvUnsafeArray<float2, 3> _18594;
                spvUnsafeArray<float2, 3> _18595;
                spvUnsafeArray<float2, 3> _18957;
                spvUnsafeArray<float2, 3> _18958;
                spvUnsafeArray<float2, 3> _20061;
                spvUnsafeArray<float2, 3> _20062;
                spvUnsafeArray<float2, 3> _20424;
                spvUnsafeArray<float2, 3> _20425;
                spvUnsafeArray<float2, 3> _21124;
                spvUnsafeArray<float2, 3> _21125;
                spvUnsafeArray<float2, 3> _21487;
                spvUnsafeArray<float2, 3> _21488;
                float3 _25799;
                for (uint _24607 = _18028; _24607 < (_18028 + _18030); _24719 = _15160, _24678 = _25799, _24607++)
                {
                    uint _18036 = _24607 / 3u;
                    uint _18049 = (_3109._m0[_18036 >> uint(2)][_18036 & 3u] >> ((_24607 - (_18036 * 3u)) * 10u)) & 1023u;
                    float3 _18066 = _2952._m0[_18049].xyz - in.m_2959;
                    float _18069 = dot(_18066, _18066);
                    float _18073 = _18069 * _2952._m0[_18049].w;
                    float _18078 = fast::clamp(1.0 - (_18073 * _18073), 0.0, 1.0);
                    float3 _18083 = _18066 * rsqrt(fast::max(_18069, 9.9999999392252902907785028219223e-09));
                    float _18101 = fast::clamp((dot(-_18083, _2994._m0[_18049].xyz) * _2986._m0[_18049].w) + _2994._m0[_18049].w, 0.0, 1.0);
                    float3 _18114 = _2986._m0[_18049].xyz * ((((_18078 * _18078) * _18101) * _18101) / fast::max(_18069, 9.9999997473787516355514526367188e-05));
                    float _24757;
                    if (_5820)
                    {
                        float _24756;
                        do
                        {
                            uint _18152 = uint(_367._m21.z);
                            if (_18049 < _18152)
                            {
                                float _18174 = _367._m26[_18049].z * fast::max((_367._m15[_18049] * float4(in.m_2959, 1.0)).w, 0.0);
                                float4 _18198 = _367._m15[_18049] * float4((in.m_2959 + (_5815 * (_18174 * _367._m25.x))) + (_18083 * (_18174 * _367._m25.y)), 1.0);
                                float _18200 = _18198.w;
                                if (_18200 <= 0.0)
                                {
                                    _24756 = 1.0;
                                    break;
                                }
                                float3 _18209 = _18198.xyz / float3(_18200);
                                float _18211 = _18209.x;
                                bool _18212 = _18211 < 0.0;
                                bool _18219;
                                if (!_18212)
                                {
                                    _18219 = _18211 > 1.0;
                                }
                                else
                                {
                                    _18219 = _18212;
                                }
                                bool _18226;
                                if (!_18219)
                                {
                                    _18226 = _18209.y < 0.0;
                                }
                                else
                                {
                                    _18226 = _18219;
                                }
                                bool _18233;
                                if (!_18226)
                                {
                                    _18233 = _18209.y > 1.0;
                                }
                                else
                                {
                                    _18233 = _18226;
                                }
                                bool _18240;
                                if (!_18233)
                                {
                                    _18240 = _18209.z > 1.0;
                                }
                                else
                                {
                                    _18240 = _18233;
                                }
                                if (_18240)
                                {
                                    _24756 = 1.0;
                                    break;
                                }
                                float _18246 = _18209.z;
                                float2 _18419 = _367._m26[_18049].xy + (_18209.xy * _367._m23.zw);
                                float2 _18432 = _367._m22.xy * 0.5;
                                float4 _18445 = float4(_367._m26[_18049].xy + _18432, (_367._m26[_18049].xy + _367._m23.zw) - _18432);
                                float _24754;
                                do
                                {
                                    int _18462 = int(_367._m25.z);
                                    if (_18462 > 0)
                                    {
                                        float2 _18496 = _367._m22.xy * _367._m25.w;
                                        float _18498 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18506 = 1.0 / float(_18462);
                                        float _24752;
                                        float _24753;
                                        float2 _24755;
                                        _24755 = float2(cos(_18498), sin(_18498));
                                        _24753 = 0.0;
                                        _24752 = 0.0;
                                        for (int _24751 = 0; _24751 < _18462; )
                                        {
                                            float _18517 = (float(_24751) + 0.5) * _18506;
                                            float2 _18521 = _24755 * sqrt(_18517);
                                            float _18524 = 1.0 - (0.5 * _18517);
                                            _24755 = float2((_24755.x * (-0.7373688220977783203125)) - (_24755.y * 0.675490319728851318359375), (_24755.x * 0.675490319728851318359375) + (_24755.y * (-0.7373688220977783203125)));
                                            _24753 += _18524;
                                            _24752 += (_18524 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18419 + (_18521 * _18496), _18445.xy, _18445.zw), _18246).xy, _18246));
                                            _24751++;
                                            continue;
                                        }
                                        _24754 = _24752 / _24753;
                                        break;
                                    }
                                    float _24750;
                                    do
                                    {
                                        int _18610 = int(_367._m22.z);
                                        if (_18610 <= 0)
                                        {
                                            float2 _18620 = fast::clamp(_18419, _18445.xy, _18445.zw);
                                            _24750 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_18620, _18246).xy, _18246);
                                            break;
                                        }
                                        float2 _18633 = (_18419 / _367._m22.xy) + float2(0.5);
                                        float2 _18634 = floor(_18633);
                                        float2 _18639 = _18633 - _18634;
                                        float2 _18642 = _18634 - float2(0.5);
                                        bool _18646 = _18610 == 1;
                                        if (_18646)
                                        {
                                            float2 _18649 = _18639 * 2.0;
                                            _18594[0] = float2(3.0) - _18649;
                                            _18594[1] = float2(1.0) + _18649;
                                            _18595[0] = ((float2(2.0) - _18639) / _18594[0]) - float2(1.0);
                                            _18595[1] = (_18639 / _18594[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18676 = _18639 * 3.0;
                                            _18594[0] = float2(4.0) - _18676;
                                            _18594[1] = float2(7.0);
                                            _18594[2] = float2(1.0) + _18676;
                                            _18595[0] = ((float2(3.0) - (_18639 * 2.0)) / _18594[0]) - float2(2.0);
                                            _18595[1] = (float2(3.0) + _18639) / _18594[1];
                                            _18595[2] = (_18639 / _18594[2]) + float2(2.0);
                                        }
                                        int _26006 = _18646 ? 2 : 3;
                                        int _24740;
                                        float _24743;
                                        _24743 = 0.0;
                                        _24740 = 0;
                                        float _24749;
                                        for (; _24740 < _26006; _24743 = _24749, _24740++)
                                        {
                                            _24749 = _24743;
                                            for (int _24746 = 0; _24746 < _26006; )
                                            {
                                                _24749 += ((_18594[_24746].x * _18594[_24740].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18642 + float2(_18595[_24746].x, _18595[_24740].y)), _18445.xy, _18445.zw), _18246).xy, _18246));
                                                _24746++;
                                                continue;
                                            }
                                        }
                                        _24750 = _24743 * (_18646 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24754 = _24750;
                                    break;
                                } while(false);
                                _24756 = _24754;
                                break;
                            }
                            uint _18258 = _18049 - _18152;
                            if (_18258 >= uint(_367._m21.w))
                            {
                                _24756 = 1.0;
                                break;
                            }
                            float _18279 = _367._m27[_18258].w * length(in.m_2959 - _367._m27[_18258].xyz);
                            float3 _18297 = ((in.m_2959 + (_5815 * (_18279 * _367._m25.x))) + (_18083 * (_18279 * _367._m25.y))) - _367._m27[_18258].xyz;
                            float3 _18299 = abs(_18297);
                            float _18301 = _18299.x;
                            float _18303 = _18299.y;
                            bool _18304 = _18301 >= _18303;
                            bool _18312;
                            if (_18304)
                            {
                                _18312 = _18301 >= _18299.z;
                            }
                            else
                            {
                                _18312 = _18304;
                            }
                            float _24720;
                            int _24722;
                            if (_18312)
                            {
                                _24722 = (_18297.x > 0.0) ? 0 : 1;
                                _24720 = _18301;
                            }
                            else
                            {
                                float _18324 = _18299.z;
                                bool _18325 = _18303 >= _18324;
                                int _24723;
                                if (_18325)
                                {
                                    _24723 = (_18297.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24723 = (_18297.z > 0.0) ? 4 : 5;
                                }
                                _24722 = _24723;
                                _24720 = _18325 ? _18303 : _18324;
                            }
                            if (_24720 <= 0.0)
                            {
                                _24756 = 1.0;
                                break;
                            }
                            float2 _18362 = float2(dot(_18297, _1358[_24722]), dot(_18297, _1367[_24722])) / float2(_24720 * _367._m24.z);
                            float _18369 = _367._m28[_18258].z + (_367._m28[_18258].w / _24720);
                            if (_18369 > 1.0)
                            {
                                _24756 = 1.0;
                                break;
                            }
                            float2 _18387 = _367._m28[_18258].xy + (float2(float(spvSMod(_24722, 3)), float(_24722 / 3)) * _367._m24.xy);
                            float2 _18782 = _18387 + (float2(0.5 + (0.5 * _18362.x), 0.5 - (0.5 * _18362.y)) * _367._m24.xy);
                            float2 _18795 = _367._m22.xy * 0.5;
                            float4 _18808 = float4(_18387 + _18795, (_18387 + _367._m24.xy) - _18795);
                            float _24738;
                            do
                            {
                                int _18825 = int(_367._m25.z);
                                if (_18825 > 0)
                                {
                                    float2 _18859 = _367._m22.xy * _367._m25.w;
                                    float _18861 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18869 = 1.0 / float(_18825);
                                    float _24736;
                                    float _24737;
                                    float2 _24739;
                                    _24739 = float2(cos(_18861), sin(_18861));
                                    _24737 = 0.0;
                                    _24736 = 0.0;
                                    for (int _24735 = 0; _24735 < _18825; )
                                    {
                                        float _18880 = (float(_24735) + 0.5) * _18869;
                                        float2 _18884 = _24739 * sqrt(_18880);
                                        float _18887 = 1.0 - (0.5 * _18880);
                                        _24739 = float2((_24739.x * (-0.7373688220977783203125)) - (_24739.y * 0.675490319728851318359375), (_24739.x * 0.675490319728851318359375) + (_24739.y * (-0.7373688220977783203125)));
                                        _24737 += _18887;
                                        _24736 += (_18887 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18782 + (_18884 * _18859), _18808.xy, _18808.zw), _18369).xy, _18369));
                                        _24735++;
                                        continue;
                                    }
                                    _24738 = _24736 / _24737;
                                    break;
                                }
                                float _24734;
                                do
                                {
                                    int _18973 = int(_367._m22.z);
                                    if (_18973 <= 0)
                                    {
                                        _24734 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18782, _18808.xy, _18808.zw), _18369).xy, _18369);
                                        break;
                                    }
                                    float2 _18996 = (_18782 / _367._m22.xy) + float2(0.5);
                                    float2 _18997 = floor(_18996);
                                    float2 _19002 = _18996 - _18997;
                                    float2 _19005 = _18997 - float2(0.5);
                                    bool _19009 = _18973 == 1;
                                    if (_19009)
                                    {
                                        float2 _19012 = _19002 * 2.0;
                                        _18957[0] = float2(3.0) - _19012;
                                        _18957[1] = float2(1.0) + _19012;
                                        _18958[0] = ((float2(2.0) - _19002) / _18957[0]) - float2(1.0);
                                        _18958[1] = (_19002 / _18957[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _19039 = _19002 * 3.0;
                                        _18957[0] = float2(4.0) - _19039;
                                        _18957[1] = float2(7.0);
                                        _18957[2] = float2(1.0) + _19039;
                                        _18958[0] = ((float2(3.0) - (_19002 * 2.0)) / _18957[0]) - float2(2.0);
                                        _18958[1] = (float2(3.0) + _19002) / _18957[1];
                                        _18958[2] = (_19002 / _18957[2]) + float2(2.0);
                                    }
                                    int _26009 = _19009 ? 2 : 3;
                                    int _24724;
                                    float _24727;
                                    _24727 = 0.0;
                                    _24724 = 0;
                                    float _24733;
                                    for (; _24724 < _26009; _24727 = _24733, _24724++)
                                    {
                                        _24733 = _24727;
                                        for (int _24730 = 0; _24730 < _26009; )
                                        {
                                            _24733 += ((_18957[_24730].x * _18957[_24724].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_19005 + float2(_18958[_24730].x, _18958[_24724].y)), _18808.xy, _18808.zw), _18369).xy, _18369));
                                            _24730++;
                                            continue;
                                        }
                                    }
                                    _24734 = _24727 * (_19009 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24738 = _24734;
                                break;
                            } while(false);
                            _24756 = _24738;
                            break;
                        } while(false);
                        _24757 = _24756;
                    }
                    else
                    {
                        _24757 = 1.0;
                    }
                    float _15124 = dot(_24482, _18083);
                    float3 _15128 = float3(dot(_24480, _18083), _15124, dot(_24484, _18083));
                    float3 _24760;
                    if (_14929)
                    {
                        float3 _19143 = fast::clamp(_15128, float3(-1.0), float3(1.0));
                        float3 _19150 = sqrt(fast::max(float3(1.0) - (_19143 * _19143), float3(0.0)));
                        float3 _24759;
                        _24759 = float3(0.0);
                        for (int _24758 = 0; _24758 < 2; )
                        {
                            _24759 += ((((fast::max(_19143, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_19143 * _3456[_24758]) - (_19150 * _3463[_24758]), float3(0.0)) + fast::max((_19143 * _3456[_24758]) + (_19150 * _3463[_24758]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_19143 * _3469[_24758]) - (_19150 * _3476[_24758]), float3(0.0)) + fast::max((_19143 * _3469[_24758]) + (_19150 * _3476[_24758]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24758 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24758++;
                            continue;
                        }
                        _24760 = mix(fast::max(_15128, float3(0.0)), _24759, _14913);
                    }
                    else
                    {
                        _24760 = float3(fast::max(_15124, 0.0));
                    }
                    float3 _15147 = _24678 + ((_24760 * _18114) * _24757);
                    float3 _24808;
                    do
                    {
                        float3 _19260 = fast::normalize(_18083 + _5804);
                        float _19264 = fast::clamp(dot(_24471, _18083), 0.0, 1.0);
                        if (_19264 <= 0.0)
                        {
                            _24808 = float3(0.0);
                            break;
                        }
                        float _19272 = fast::clamp(dot(_24471, _19260), 0.0, 1.0);
                        float _19283 = fast::clamp(_24469 * _3203._m2.x, 0.04500000178813934326171875, 1.0);
                        float _19286 = _19283 * _19283;
                        float _19346 = _19286 * _19286;
                        float _19349 = _19272 * _19272;
                        float _19353 = (_19349 * (_19346 - 1.0)) + 1.0;
                        float _19371 = _14899 * _14899;
                        float _19373 = 1.0 - _19346;
                        float _19382 = _19264 * _19264;
                        float _19294 = (_19346 / ((3.1415927410125732421875 * _19353) * _19353)) * (0.5 / fast::max((_19264 * sqrt((_19371 * _19373) + _19346)) + (_14899 * sqrt((_19382 * _19373) + _19346)), 9.9999997473787516355514526367188e-06));
                        float _24807;
                        if (_3203._m2.w > 0.5)
                        {
                            float _19303 = fast::clamp(_24469 * _3203._m2.y, 0.04500000178813934326171875, 1.0);
                            float _19306 = _19303 * _19303;
                            float _19401 = _19306 * _19306;
                            float _19408 = (_19349 * (_19401 - 1.0)) + 1.0;
                            float _19428 = 1.0 - _19401;
                            _24807 = mix(_19294, (_19401 / ((3.1415927410125732421875 * _19408) * _19408)) * (0.5 / fast::max((_19264 * sqrt((_19371 * _19428) + _19401)) + (_14899 * sqrt((_19382 * _19428) + _19401)), 9.9999997473787516355514526367188e-06)), _3203._m2.z);
                        }
                        else
                        {
                            _24807 = _19294;
                        }
                        _24808 = (_14907 + ((float3(1.0) - _14907) * powr(1.0 - fast::clamp(dot(_5804, _19260), 0.0, 1.0), 5.0))) * ((_24807 * 3.1415927410125732421875) * _19264);
                        break;
                    } while(false);
                    _15160 = _24719 + ((_24808 * _18114) * _24757);
                    bool _15169;
                    if (_14939)
                    {
                        _15169 = dot(_5815, _18083) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _15169 = _14939;
                    }
                    if (_15169)
                    {
                        float3 _24952;
                        if (_5820)
                        {
                            float3 _24951;
                            do
                            {
                                if (_18049 >= uint(_367._m21.z + _367._m21.w))
                                {
                                    float _19545 = (1200.0 / _14953) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                                    float _19552 = (-_19545) * _19545;
                                    _24951 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19552 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19552 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19552 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19552 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19552 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19552 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19619;
                                bool _19622;
                                float3 _19490 = in.m_2959 - (_5815 * 0.0040000001899898052215576171875);
                                float3 _19494 = _19490 + (_18083 * 0.0199999995529651641845703125);
                                float _24870;
                                do
                                {
                                    _19619 = uint(_367._m21.z);
                                    _19622 = _18049 < _19619;
                                    if (_19622)
                                    {
                                        float _19641 = _367._m26[_18049].z * fast::max((_367._m15[_18049] * float4(_19494, 1.0)).w, 0.0);
                                        float4 _19665 = _367._m15[_18049] * float4((_19494 + (_5815 * (_19641 * _367._m25.x))) + (_18083 * (_19641 * _367._m25.y)), 1.0);
                                        float _19667 = _19665.w;
                                        if (_19667 <= 0.0)
                                        {
                                            _24870 = 1.0;
                                            break;
                                        }
                                        float3 _19676 = _19665.xyz / float3(_19667);
                                        float _19678 = _19676.x;
                                        bool _19679 = _19678 < 0.0;
                                        bool _19686;
                                        if (!_19679)
                                        {
                                            _19686 = _19678 > 1.0;
                                        }
                                        else
                                        {
                                            _19686 = _19679;
                                        }
                                        bool _19693;
                                        if (!_19686)
                                        {
                                            _19693 = _19676.y < 0.0;
                                        }
                                        else
                                        {
                                            _19693 = _19686;
                                        }
                                        bool _19700;
                                        if (!_19693)
                                        {
                                            _19700 = _19676.y > 1.0;
                                        }
                                        else
                                        {
                                            _19700 = _19693;
                                        }
                                        bool _19707;
                                        if (!_19700)
                                        {
                                            _19707 = _19676.z > 1.0;
                                        }
                                        else
                                        {
                                            _19707 = _19700;
                                        }
                                        if (_19707)
                                        {
                                            _24870 = 1.0;
                                            break;
                                        }
                                        float _19713 = _19676.z;
                                        float2 _19886 = _367._m26[_18049].xy + (_19676.xy * _367._m23.zw);
                                        float2 _19899 = _367._m22.xy * 0.5;
                                        float4 _19912 = float4(_367._m26[_18049].xy + _19899, (_367._m26[_18049].xy + _367._m23.zw) - _19899);
                                        float _24868;
                                        do
                                        {
                                            int _19929 = int(_367._m25.z);
                                            if (_19929 > 0)
                                            {
                                                float2 _19963 = _367._m22.xy * _367._m25.w;
                                                float _19965 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19973 = 1.0 / float(_19929);
                                                float _24866;
                                                float _24867;
                                                float2 _24869;
                                                _24869 = float2(cos(_19965), sin(_19965));
                                                _24867 = 0.0;
                                                _24866 = 0.0;
                                                for (int _24865 = 0; _24865 < _19929; )
                                                {
                                                    float _19984 = (float(_24865) + 0.5) * _19973;
                                                    float2 _19988 = _24869 * sqrt(_19984);
                                                    float _19991 = 1.0 - (0.5 * _19984);
                                                    _24869 = float2((_24869.x * (-0.7373688220977783203125)) - (_24869.y * 0.675490319728851318359375), (_24869.x * 0.675490319728851318359375) + (_24869.y * (-0.7373688220977783203125)));
                                                    _24867 += _19991;
                                                    _24866 += (_19991 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19886 + (_19988 * _19963), _19912.xy, _19912.zw), _19713).xy, _19713));
                                                    _24865++;
                                                    continue;
                                                }
                                                _24868 = _24866 / _24867;
                                                break;
                                            }
                                            float _24864;
                                            do
                                            {
                                                int _20077 = int(_367._m22.z);
                                                if (_20077 <= 0)
                                                {
                                                    _24864 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19886, _19912.xy, _19912.zw), _19713).xy, _19713);
                                                    break;
                                                }
                                                float2 _20100 = (_19886 / _367._m22.xy) + float2(0.5);
                                                float2 _20101 = floor(_20100);
                                                float2 _20106 = _20100 - _20101;
                                                float2 _20109 = _20101 - float2(0.5);
                                                bool _20113 = _20077 == 1;
                                                if (_20113)
                                                {
                                                    float2 _20116 = _20106 * 2.0;
                                                    _20061[0] = float2(3.0) - _20116;
                                                    _20061[1] = float2(1.0) + _20116;
                                                    _20062[0] = ((float2(2.0) - _20106) / _20061[0]) - float2(1.0);
                                                    _20062[1] = (_20106 / _20061[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _20143 = _20106 * 3.0;
                                                    _20061[0] = float2(4.0) - _20143;
                                                    _20061[1] = float2(7.0);
                                                    _20061[2] = float2(1.0) + _20143;
                                                    _20062[0] = ((float2(3.0) - (_20106 * 2.0)) / _20061[0]) - float2(2.0);
                                                    _20062[1] = (float2(3.0) + _20106) / _20061[1];
                                                    _20062[2] = (_20106 / _20061[2]) + float2(2.0);
                                                }
                                                int _26011 = _20113 ? 2 : 3;
                                                int _24854;
                                                float _24857;
                                                _24857 = 0.0;
                                                _24854 = 0;
                                                float _24863;
                                                for (; _24854 < _26011; _24857 = _24863, _24854++)
                                                {
                                                    _24863 = _24857;
                                                    for (int _24860 = 0; _24860 < _26011; )
                                                    {
                                                        _24863 += ((_20061[_24860].x * _20061[_24854].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20109 + float2(_20062[_24860].x, _20062[_24854].y)), _19912.xy, _19912.zw), _19713).xy, _19713));
                                                        _24860++;
                                                        continue;
                                                    }
                                                }
                                                _24864 = _24857 * (_20113 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24868 = _24864;
                                            break;
                                        } while(false);
                                        _24870 = _24868;
                                        break;
                                    }
                                    uint _19725 = _18049 - _19619;
                                    if (_19725 >= uint(_367._m21.w))
                                    {
                                        _24870 = 1.0;
                                        break;
                                    }
                                    float _19746 = _367._m27[_19725].w * length(_19494 - _367._m27[_19725].xyz);
                                    float3 _19764 = ((_19494 + (_5815 * (_19746 * _367._m25.x))) + (_18083 * (_19746 * _367._m25.y))) - _367._m27[_19725].xyz;
                                    float3 _19766 = abs(_19764);
                                    float _19768 = _19766.x;
                                    float _19770 = _19766.y;
                                    bool _19771 = _19768 >= _19770;
                                    bool _19779;
                                    if (_19771)
                                    {
                                        _19779 = _19768 >= _19766.z;
                                    }
                                    else
                                    {
                                        _19779 = _19771;
                                    }
                                    float _24834;
                                    int _24836;
                                    if (_19779)
                                    {
                                        _24836 = (_19764.x > 0.0) ? 0 : 1;
                                        _24834 = _19768;
                                    }
                                    else
                                    {
                                        float _19791 = _19766.z;
                                        bool _19792 = _19770 >= _19791;
                                        int _24837;
                                        if (_19792)
                                        {
                                            _24837 = (_19764.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24837 = (_19764.z > 0.0) ? 4 : 5;
                                        }
                                        _24836 = _24837;
                                        _24834 = _19792 ? _19770 : _19791;
                                    }
                                    if (_24834 <= 0.0)
                                    {
                                        _24870 = 1.0;
                                        break;
                                    }
                                    float2 _19829 = float2(dot(_19764, _1358[_24836]), dot(_19764, _1367[_24836])) / float2(_24834 * _367._m24.z);
                                    float _19836 = _367._m28[_19725].z + (_367._m28[_19725].w / _24834);
                                    if (_19836 > 1.0)
                                    {
                                        _24870 = 1.0;
                                        break;
                                    }
                                    float2 _19854 = _367._m28[_19725].xy + (float2(float(spvSMod(_24836, 3)), float(_24836 / 3)) * _367._m24.xy);
                                    float2 _20249 = _19854 + (float2(0.5 + (0.5 * _19829.x), 0.5 - (0.5 * _19829.y)) * _367._m24.xy);
                                    float2 _20262 = _367._m22.xy * 0.5;
                                    float4 _20275 = float4(_19854 + _20262, (_19854 + _367._m24.xy) - _20262);
                                    float _24852;
                                    do
                                    {
                                        int _20292 = int(_367._m25.z);
                                        if (_20292 > 0)
                                        {
                                            float2 _20326 = _367._m22.xy * _367._m25.w;
                                            float _20328 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _20336 = 1.0 / float(_20292);
                                            float _24850;
                                            float _24851;
                                            float2 _24853;
                                            _24853 = float2(cos(_20328), sin(_20328));
                                            _24851 = 0.0;
                                            _24850 = 0.0;
                                            for (int _24849 = 0; _24849 < _20292; )
                                            {
                                                float _20347 = (float(_24849) + 0.5) * _20336;
                                                float2 _20351 = _24853 * sqrt(_20347);
                                                float _20354 = 1.0 - (0.5 * _20347);
                                                _24853 = float2((_24853.x * (-0.7373688220977783203125)) - (_24853.y * 0.675490319728851318359375), (_24853.x * 0.675490319728851318359375) + (_24853.y * (-0.7373688220977783203125)));
                                                _24851 += _20354;
                                                _24850 += (_20354 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20249 + (_20351 * _20326), _20275.xy, _20275.zw), _19836).xy, _19836));
                                                _24849++;
                                                continue;
                                            }
                                            _24852 = _24850 / _24851;
                                            break;
                                        }
                                        float _24848;
                                        do
                                        {
                                            int _20440 = int(_367._m22.z);
                                            if (_20440 <= 0)
                                            {
                                                _24848 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20249, _20275.xy, _20275.zw), _19836).xy, _19836);
                                                break;
                                            }
                                            float2 _20463 = (_20249 / _367._m22.xy) + float2(0.5);
                                            float2 _20464 = floor(_20463);
                                            float2 _20469 = _20463 - _20464;
                                            float2 _20472 = _20464 - float2(0.5);
                                            bool _20476 = _20440 == 1;
                                            if (_20476)
                                            {
                                                float2 _20479 = _20469 * 2.0;
                                                _20424[0] = float2(3.0) - _20479;
                                                _20424[1] = float2(1.0) + _20479;
                                                _20425[0] = ((float2(2.0) - _20469) / _20424[0]) - float2(1.0);
                                                _20425[1] = (_20469 / _20424[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20506 = _20469 * 3.0;
                                                _20424[0] = float2(4.0) - _20506;
                                                _20424[1] = float2(7.0);
                                                _20424[2] = float2(1.0) + _20506;
                                                _20425[0] = ((float2(3.0) - (_20469 * 2.0)) / _20424[0]) - float2(2.0);
                                                _20425[1] = (float2(3.0) + _20469) / _20424[1];
                                                _20425[2] = (_20469 / _20424[2]) + float2(2.0);
                                            }
                                            int _26014 = _20476 ? 2 : 3;
                                            int _24838;
                                            float _24841;
                                            _24841 = 0.0;
                                            _24838 = 0;
                                            float _24847;
                                            for (; _24838 < _26014; _24841 = _24847, _24838++)
                                            {
                                                _24847 = _24841;
                                                for (int _24844 = 0; _24844 < _26014; )
                                                {
                                                    _24847 += ((_20424[_24844].x * _20424[_24838].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20472 + float2(_20425[_24844].x, _20425[_24838].y)), _20275.xy, _20275.zw), _19836).xy, _19836));
                                                    _24844++;
                                                    continue;
                                                }
                                            }
                                            _24848 = _24841 * (_20476 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24852 = _24848;
                                        break;
                                    } while(false);
                                    _24870 = _24852;
                                    break;
                                } while(false);
                                if (_24870 <= 0.0)
                                {
                                    _24951 = float3(0.0);
                                    break;
                                }
                                float3 _24872;
                                float3 _24873;
                                _24873 = float3(1.0);
                                _24872 = float3(0.0);
                                float3 _19528;
                                float3 _20644;
                                for (int _24871 = 0; _24871 < 4; _24873 = _20644, _24872 = _19528, _24871++)
                                {
                                    float _20608 = (_3309[_24871] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                                    float _20615 = (-_20608) * _20608;
                                    _20644 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20615 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20615 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20615 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20615 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20615 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20615 * 0.13495276868343353271484375));
                                    float3 _19521 = _19490 + (_18083 * _3309[_24871]);
                                    float _24910;
                                    do
                                    {
                                        if (_19622)
                                        {
                                            float _20704 = _367._m26[_18049].z * fast::max((_367._m15[_18049] * float4(_19521, 1.0)).w, 0.0);
                                            float4 _20728 = _367._m15[_18049] * float4((_19521 + (_5815 * (_20704 * _367._m25.x))) + (_18083 * (_20704 * _367._m25.y)), 1.0);
                                            float _20730 = _20728.w;
                                            if (_20730 <= 0.0)
                                            {
                                                _24910 = 1.0;
                                                break;
                                            }
                                            float3 _20739 = _20728.xyz / float3(_20730);
                                            float _20741 = _20739.x;
                                            bool _20742 = _20741 < 0.0;
                                            bool _20749;
                                            if (!_20742)
                                            {
                                                _20749 = _20741 > 1.0;
                                            }
                                            else
                                            {
                                                _20749 = _20742;
                                            }
                                            bool _20756;
                                            if (!_20749)
                                            {
                                                _20756 = _20739.y < 0.0;
                                            }
                                            else
                                            {
                                                _20756 = _20749;
                                            }
                                            bool _20763;
                                            if (!_20756)
                                            {
                                                _20763 = _20739.y > 1.0;
                                            }
                                            else
                                            {
                                                _20763 = _20756;
                                            }
                                            bool _20770;
                                            if (!_20763)
                                            {
                                                _20770 = _20739.z > 1.0;
                                            }
                                            else
                                            {
                                                _20770 = _20763;
                                            }
                                            if (_20770)
                                            {
                                                _24910 = 1.0;
                                                break;
                                            }
                                            float _20776 = _20739.z;
                                            float2 _20949 = _367._m26[_18049].xy + (_20739.xy * _367._m23.zw);
                                            float2 _20962 = _367._m22.xy * 0.5;
                                            float4 _20975 = float4(_367._m26[_18049].xy + _20962, (_367._m26[_18049].xy + _367._m23.zw) - _20962);
                                            float _24908;
                                            do
                                            {
                                                int _20992 = int(_367._m25.z);
                                                if (_20992 > 0)
                                                {
                                                    float2 _21026 = _367._m22.xy * _367._m25.w;
                                                    float _21028 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _21036 = 1.0 / float(_20992);
                                                    float _24906;
                                                    float _24907;
                                                    float2 _24909;
                                                    _24909 = float2(cos(_21028), sin(_21028));
                                                    _24907 = 0.0;
                                                    _24906 = 0.0;
                                                    for (int _24905 = 0; _24905 < _20992; )
                                                    {
                                                        float _21047 = (float(_24905) + 0.5) * _21036;
                                                        float2 _21051 = _24909 * sqrt(_21047);
                                                        float _21054 = 1.0 - (0.5 * _21047);
                                                        _24909 = float2((_24909.x * (-0.7373688220977783203125)) - (_24909.y * 0.675490319728851318359375), (_24909.x * 0.675490319728851318359375) + (_24909.y * (-0.7373688220977783203125)));
                                                        _24907 += _21054;
                                                        _24906 += (_21054 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20949 + (_21051 * _21026), _20975.xy, _20975.zw), _20776).xy, _20776));
                                                        _24905++;
                                                        continue;
                                                    }
                                                    _24908 = _24906 / _24907;
                                                    break;
                                                }
                                                float _24904;
                                                do
                                                {
                                                    int _21140 = int(_367._m22.z);
                                                    if (_21140 <= 0)
                                                    {
                                                        _24904 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20949, _20975.xy, _20975.zw), _20776).xy, _20776);
                                                        break;
                                                    }
                                                    float2 _21163 = (_20949 / _367._m22.xy) + float2(0.5);
                                                    float2 _21164 = floor(_21163);
                                                    float2 _21169 = _21163 - _21164;
                                                    float2 _21172 = _21164 - float2(0.5);
                                                    bool _21176 = _21140 == 1;
                                                    if (_21176)
                                                    {
                                                        float2 _21179 = _21169 * 2.0;
                                                        _21124[0] = float2(3.0) - _21179;
                                                        _21124[1] = float2(1.0) + _21179;
                                                        _21125[0] = ((float2(2.0) - _21169) / _21124[0]) - float2(1.0);
                                                        _21125[1] = (_21169 / _21124[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _21206 = _21169 * 3.0;
                                                        _21124[0] = float2(4.0) - _21206;
                                                        _21124[1] = float2(7.0);
                                                        _21124[2] = float2(1.0) + _21206;
                                                        _21125[0] = ((float2(3.0) - (_21169 * 2.0)) / _21124[0]) - float2(2.0);
                                                        _21125[1] = (float2(3.0) + _21169) / _21124[1];
                                                        _21125[2] = (_21169 / _21124[2]) + float2(2.0);
                                                    }
                                                    int _26016 = _21176 ? 2 : 3;
                                                    int _24894;
                                                    float _24897;
                                                    _24897 = 0.0;
                                                    _24894 = 0;
                                                    float _24903;
                                                    for (; _24894 < _26016; _24897 = _24903, _24894++)
                                                    {
                                                        _24903 = _24897;
                                                        for (int _24900 = 0; _24900 < _26016; )
                                                        {
                                                            _24903 += ((_21124[_24900].x * _21124[_24894].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21172 + float2(_21125[_24900].x, _21125[_24894].y)), _20975.xy, _20975.zw), _20776).xy, _20776));
                                                            _24900++;
                                                            continue;
                                                        }
                                                    }
                                                    _24904 = _24897 * (_21176 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24908 = _24904;
                                                break;
                                            } while(false);
                                            _24910 = _24908;
                                            break;
                                        }
                                        uint _20788 = _18049 - _19619;
                                        if (_20788 >= uint(_367._m21.w))
                                        {
                                            _24910 = 1.0;
                                            break;
                                        }
                                        float _20809 = _367._m27[_20788].w * length(_19521 - _367._m27[_20788].xyz);
                                        float3 _20827 = ((_19521 + (_5815 * (_20809 * _367._m25.x))) + (_18083 * (_20809 * _367._m25.y))) - _367._m27[_20788].xyz;
                                        float3 _20829 = abs(_20827);
                                        float _20831 = _20829.x;
                                        float _20833 = _20829.y;
                                        bool _20834 = _20831 >= _20833;
                                        bool _20842;
                                        if (_20834)
                                        {
                                            _20842 = _20831 >= _20829.z;
                                        }
                                        else
                                        {
                                            _20842 = _20834;
                                        }
                                        float _24874;
                                        int _24876;
                                        if (_20842)
                                        {
                                            _24876 = (_20827.x > 0.0) ? 0 : 1;
                                            _24874 = _20831;
                                        }
                                        else
                                        {
                                            float _20854 = _20829.z;
                                            bool _20855 = _20833 >= _20854;
                                            int _24877;
                                            if (_20855)
                                            {
                                                _24877 = (_20827.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24877 = (_20827.z > 0.0) ? 4 : 5;
                                            }
                                            _24876 = _24877;
                                            _24874 = _20855 ? _20833 : _20854;
                                        }
                                        if (_24874 <= 0.0)
                                        {
                                            _24910 = 1.0;
                                            break;
                                        }
                                        float2 _20892 = float2(dot(_20827, _1358[_24876]), dot(_20827, _1367[_24876])) / float2(_24874 * _367._m24.z);
                                        float _20899 = _367._m28[_20788].z + (_367._m28[_20788].w / _24874);
                                        if (_20899 > 1.0)
                                        {
                                            _24910 = 1.0;
                                            break;
                                        }
                                        float2 _20917 = _367._m28[_20788].xy + (float2(float(spvSMod(_24876, 3)), float(_24876 / 3)) * _367._m24.xy);
                                        float2 _21312 = _20917 + (float2(0.5 + (0.5 * _20892.x), 0.5 - (0.5 * _20892.y)) * _367._m24.xy);
                                        float2 _21325 = _367._m22.xy * 0.5;
                                        float4 _21338 = float4(_20917 + _21325, (_20917 + _367._m24.xy) - _21325);
                                        float _24892;
                                        do
                                        {
                                            int _21355 = int(_367._m25.z);
                                            if (_21355 > 0)
                                            {
                                                float2 _21389 = _367._m22.xy * _367._m25.w;
                                                float _21391 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21399 = 1.0 / float(_21355);
                                                float _24890;
                                                float _24891;
                                                float2 _24893;
                                                _24893 = float2(cos(_21391), sin(_21391));
                                                _24891 = 0.0;
                                                _24890 = 0.0;
                                                for (int _24889 = 0; _24889 < _21355; )
                                                {
                                                    float _21410 = (float(_24889) + 0.5) * _21399;
                                                    float2 _21414 = _24893 * sqrt(_21410);
                                                    float _21417 = 1.0 - (0.5 * _21410);
                                                    _24893 = float2((_24893.x * (-0.7373688220977783203125)) - (_24893.y * 0.675490319728851318359375), (_24893.x * 0.675490319728851318359375) + (_24893.y * (-0.7373688220977783203125)));
                                                    _24891 += _21417;
                                                    _24890 += (_21417 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21312 + (_21414 * _21389), _21338.xy, _21338.zw), _20899).xy, _20899));
                                                    _24889++;
                                                    continue;
                                                }
                                                _24892 = _24890 / _24891;
                                                break;
                                            }
                                            float _24888;
                                            do
                                            {
                                                int _21503 = int(_367._m22.z);
                                                if (_21503 <= 0)
                                                {
                                                    _24888 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21312, _21338.xy, _21338.zw), _20899).xy, _20899);
                                                    break;
                                                }
                                                float2 _21526 = (_21312 / _367._m22.xy) + float2(0.5);
                                                float2 _21527 = floor(_21526);
                                                float2 _21532 = _21526 - _21527;
                                                float2 _21535 = _21527 - float2(0.5);
                                                bool _21539 = _21503 == 1;
                                                if (_21539)
                                                {
                                                    float2 _21542 = _21532 * 2.0;
                                                    _21487[0] = float2(3.0) - _21542;
                                                    _21487[1] = float2(1.0) + _21542;
                                                    _21488[0] = ((float2(2.0) - _21532) / _21487[0]) - float2(1.0);
                                                    _21488[1] = (_21532 / _21487[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21569 = _21532 * 3.0;
                                                    _21487[0] = float2(4.0) - _21569;
                                                    _21487[1] = float2(7.0);
                                                    _21487[2] = float2(1.0) + _21569;
                                                    _21488[0] = ((float2(3.0) - (_21532 * 2.0)) / _21487[0]) - float2(2.0);
                                                    _21488[1] = (float2(3.0) + _21532) / _21487[1];
                                                    _21488[2] = (_21532 / _21487[2]) + float2(2.0);
                                                }
                                                int _26019 = _21539 ? 2 : 3;
                                                int _24878;
                                                float _24881;
                                                _24881 = 0.0;
                                                _24878 = 0;
                                                float _24887;
                                                for (; _24878 < _26019; _24881 = _24887, _24878++)
                                                {
                                                    _24887 = _24881;
                                                    for (int _24884 = 0; _24884 < _26019; )
                                                    {
                                                        _24887 += ((_21487[_24884].x * _21487[_24878].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21535 + float2(_21488[_24884].x, _21488[_24878].y)), _21338.xy, _21338.zw), _20899).xy, _20899));
                                                        _24884++;
                                                        continue;
                                                    }
                                                }
                                                _24888 = _24881 * (_21539 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24892 = _24888;
                                            break;
                                        } while(false);
                                        _24910 = _24892;
                                        break;
                                    } while(false);
                                    _19528 = _24872 + ((_24873 - _20644) * _24910);
                                }
                                _24951 = _24872;
                                break;
                            } while(false);
                            _24952 = _24951;
                        }
                        else
                        {
                            float _21671 = (1200.0 / _14953) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _21678 = (-_21671) * _21671;
                            _24952 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21678 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21678 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21678 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21678 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21678 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21678 * 0.13495276868343353271484375));
                        }
                        float _15187 = dot(_5815, _18083);
                        _25799 = _15147 + ((_24952 * _18114) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15187) * fast::clamp(0.300000011920928955078125 - _15187, 0.0, 1.0)) * _24472) * 2.0));
                    }
                    else
                    {
                        _25799 = _15147;
                    }
                }
                _24688 = _24719;
                _24676 = _24678;
            }
            else
            {
                _24688 = _15040;
                _24676 = _24677;
            }
            float _15214 = fast::clamp(_24469 * mix(_3203._m2.x, _3203._m2.y, _3203._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _15218 = reflect(-_5804, _24471);
            bool _21724 = _367._m29.x > 0.5;
            float3 _24658;
            float3 _24665;
            if (_21724)
            {
                float _21798 = (_367._m29.z * _24471.x) - (_367._m29.w * _24471.z);
                float _21811 = (_367._m29.w * _24471.x) + (_367._m29.z * _24471.z);
                float _21829 = 1.09254801273345947265625 * _21798;
                spvUnsafeArray<float, 9> _22371 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24471.y, 0.48860299587249755859375 * _21811, 0.48860299587249755859375 * _21798, _21829 * _24471.y, (1.09254801273345947265625 * _24471.y) * _21811, 0.3153919875621795654296875 * (((3.0 * _21811) * _21811) - 1.0), _21829 * _21811, 0.546274006366729736328125 * ((_21798 * _21798) - (_24471.y * _24471.y)) });
                spvUnsafeArray<float, 9> _21743 = _22371;
                float3 _24643;
                _24643 = float3(0.0);
                for (int _24642 = 0; _24642 < 9; )
                {
                    _24643 += (_1917.read(uint2((int2(496, 256) + int2(_24642, 0))), 0).xyz * _21743[_24642]);
                    _24642++;
                    continue;
                }
                float _21924 = _15218.x;
                float _21929 = _15218.z;
                float2 _21961 = float2((precise::atan2((_367._m29.z * _21924) - (_367._m29.w * _21929), -((_367._m29.w * _21924) + (_367._m29.z * _21929))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15218.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21893 = _15214 * 5.0;
                int _21896 = min(int(_21893), 4);
                float2 _21982 = (_21961 * float2(_1979[_21896].zw)) - float2(0.5);
                float2 _21984 = floor(_21982);
                float2 _21987 = _21982 - _21984;
                int _21990 = int(_21984.x);
                int _21993 = int(_21984.y);
                int _24644;
                if (_21990 < 0)
                {
                    _24644 = _21990 + _1979[_21896].z;
                }
                else
                {
                    _24644 = _21990;
                }
                int _24645;
                if (_24644 >= _1979[_21896].z)
                {
                    _24645 = _24644 - _1979[_21896].z;
                }
                else
                {
                    _24645 = _24644;
                }
                int _22013 = _24645 + 1;
                int _26020 = (_22013 == _1979[_21896].z) ? 0 : _22013;
                int _22028 = min((_21993 + 1), (_1979[_21896].w - 1));
                int _22030 = max(_21993, 0);
                float3 _22083 = float3(_21987.x);
                int _21903 = _21896 + 1;
                float2 _22115 = (_21961 * float2(_1979[_21903].zw)) - float2(0.5);
                float2 _22117 = floor(_22115);
                float2 _22120 = _22115 - _22117;
                int _22123 = int(_22117.x);
                int _22126 = int(_22117.y);
                int _24651;
                if (_22123 < 0)
                {
                    _24651 = _22123 + _1979[_21903].z;
                }
                else
                {
                    _24651 = _22123;
                }
                int _24652;
                if (_24651 >= _1979[_21903].z)
                {
                    _24652 = _24651 - _1979[_21903].z;
                }
                else
                {
                    _24652 = _24651;
                }
                int _22146 = _24652 + 1;
                int _26021 = (_22146 == _1979[_21903].z) ? 0 : _22146;
                int _22161 = min((_22126 + 1), (_1979[_21903].w - 1));
                int _22163 = max(_22126, 0);
                float3 _22216 = float3(_22120.x);
                float3 _21918 = mix(mix(mix(_1917.read(uint2((_1979[_21896].xy + int2(_24645, _22030))), 0).xyz, _1917.read(uint2((_1979[_21896].xy + int2(_26020, _22030))), 0).xyz, _22083), mix(_1917.read(uint2((_1979[_21896].xy + int2(_24645, _22028))), 0).xyz, _1917.read(uint2((_1979[_21896].xy + int2(_26020, _22028))), 0).xyz, _22083), float3(_21987.y)), mix(mix(_1917.read(uint2((_1979[_21903].xy + int2(_24652, _22163))), 0).xyz, _1917.read(uint2((_1979[_21903].xy + int2(_26021, _22163))), 0).xyz, _22216), mix(_1917.read(uint2((_1979[_21903].xy + int2(_24652, _22161))), 0).xyz, _1917.read(uint2((_1979[_21903].xy + int2(_26021, _22161))), 0).xyz, _22216), float3(_22120.y)), float3(_21893 - float(_21896))) * _367._m29.y;
                _24665 = _21918;
                _24658 = fast::max(_24643, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _22244 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24471.y * 0.5) + 0.5)) * _367._m8.w;
                _24665 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_15218.y * 0.5) + 0.5)) * _367._m8.w, _22244, float3(_15214));
                _24658 = _22244;
            }
            float2 _24666;
            if (_21724)
            {
                _24666 = _2023.sample(_2025, (((float2(_14899, _15214) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _22305 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _15214) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _22307 = _22305.x;
                _24666 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_22307 * _22307, exp2((-9.27999973297119140625) * _14899)) * _22307) + _22305.y)) + _22305.zw;
            }
            float3 _15235 = (_14907 * _24666.x) + float3(_24666.y);
            float3 _15253 = _24688 + ((_15235 * _24665) * _24468);
            _25340 = _15253;
            _25180 = ((_24410 * (1.0 - _24470)) * ((_24676 * (float3(1.0) - _14907)) + (((float3(1.0) - _15235) * _24658) * _24468))) + _15253;
        }
        _25335 = _25340;
        _25177 = _25180;
    }
    float4 _6168 = _6163.sample(_1919, _5479);
    float _6186 = -length(_5803);
    float _25331;
    if (_367._m9.w != 0.0)
    {
        float _6210 = _367._m9.w * (in.m_2959 - _367._m6.xyz).y;
        float _25328;
        if (abs(_6210) < 9.9999997473787516355514526367188e-05)
        {
            _25328 = 1.0 - (0.5 * _6210);
        }
        else
        {
            _25328 = (1.0 - exp(fast::min(-_6210, 60.0))) / _6210;
        }
        _25331 = 1.0 - exp((_6186 * (_367._m7.w * exp(fast::min((-_367._m9.w) * (_367._m6.y - _367._m6.w), 30.0)))) * _25328);
    }
    else
    {
        _25331 = 1.0 - exp(_6186 * _367._m7.w);
    }
    float3 _6260 = mix(mix(_25177, _24410, float3(_2269._m1.y)) + ((_2269._m5.xyz * _6168.xyz) * (float3(1.0) + in.m_5817.yzw)), _367._m7.xyz, float3(_25331));
    float3 _25346;
    if (_367._m33.w > 0.5)
    {
        _25346 = _6260 / (float3(1.0) + _6260);
    }
    else
    {
        _25346 = _6260;
    }
    bool _6274 = _3203._m1.w > 0.5;
    bool _6280;
    if (_6274)
    {
        _6280 = _367._m33.w < 0.5;
    }
    else
    {
        _6280 = _6274;
    }
    float _25347;
    if (_6280)
    {
        _25347 = (-1.0) - fast::max(dot(_25335 * (1.0 - _25331), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _25347 = (in.m_5498.w * _2269._m0.w) * _23306.w;
    }
    out.m_6297 = float4(_25346, _25347);
    float2 _25578;
    do
    {
        if (in.m_6307.w <= 0.0)
        {
            _25578 = float2(0.0);
            break;
        }
        _25578 = ((in.m_6307.xy / float2(in.m_6307.w)) - (in.m_6306.xy / float2(in.m_6306.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6305 = _25578;
    return out;
}

