// Generated from mesh_skin_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 911725ff96444a78
// glsl-fnv1a64: 3764ee957f1819d4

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

struct _524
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
    float4x4 _m37;
    float4 _m38;
    float4 _m39;
};

struct _1719
{
    uint _m0[1];
};

struct _1981
{
    uint _m0[1];
};

struct _2509
{
    uint4 _m0[1];
};

struct _3884
{
    float _m0[1];
};

struct _4728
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

struct _5400
{
    float4 _m0[1024];
};

struct _5433
{
    float4 _m0[1024];
};

struct _5441
{
    float4 _m0[1024];
};

struct _5533
{
    uint4 _m0[1024];
};

struct _5554
{
    uint4 _m0[1024];
};

struct _5647
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _43030 = {};
constant float2 _43068 = {};
constant float4 _43083 = {};
constant float _47456 = {};

constant spvUnsafeArray<float3, 4> _1200 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1517 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1526 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2582 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _4448 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _5753 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_8860 [[color(0)]];
    float2 m_8868 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4086 [[user(locn0)]];
    float3 m_4074 [[user(locn1)]];
    float2 m_7357 [[user(locn2)]];
    float4 m_7951 [[user(locn3)]];
    float3 m_4830 [[user(locn4)]];
    float4 m_8281 [[user(locn5)]];
    float4 m_8869 [[user(locn6)]];
    float4 m_8870 [[user(locn7)]];
    float4 m_4802 [[user(locn8)]];
    float3 m_4933 [[user(locn11)]];
    float3 m_4935 [[user(locn12)]];
    float3 m_4937 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _4728& _4730 [[buffer(2)]], constant _5400& _5402 [[buffer(3)]], constant _5433& _5435 [[buffer(4)]], constant _5441& _5443 [[buffer(5)]], constant _5533& _5535 [[buffer(6)]], constant _5554& _5556 [[buffer(7)]], constant _524& _526 [[buffer(15)]], constant _5647& _5649 [[buffer(16)]], const device _2509& _2511 [[buffer(21)]], const device _1719& _1721 [[buffer(22)]], const device _3884& _3886 [[buffer(23)]], const device _1981& _1983 [[buffer(24)]], texture2d<float> _546 [[texture(0)]], texture2d<float> _7942 [[texture(1)]], texture2d<float> _8360 [[texture(2)]], texture2d<float> _5186 [[texture(3)]], texture2d<float> _8032 [[texture(4)]], texture2d<float> _8689 [[texture(5)]], texture2d<float> _4391 [[texture(6)]], texture2d<float> _4492 [[texture(7)]], sampler _546Smplr [[sampler(0)]], sampler _4393 [[sampler(1)]], sampler _4494 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _7932 = float2(dot(_4730._m2.xy, in.m_7357) + _4730._m2.z, dot(_4730._m3.xy, in.m_7357) + _4730._m3.z);
    bool _7936 = _4730._m7.x > 0.0;
    float4 _42999;
    float3 _43017;
    float3 _43037;
    float2 _43056;
    float4 _43075;
    float2 _43100;
    float4 _43120;
    float2 _43147;
    float4 _43169;
    if (_7936)
    {
        float3 _9029 = fast::normalize(transpose(float3x3(in.m_4933, in.m_4935, in.m_4937)) * fast::normalize(in.m_4074));
        float3 _9035 = fast::max(abs(_9029) - float3(0.5), float3(0.0));
        float3 _9038 = _9035 * _9035;
        float3 _9050 = _9038 / float3(fast::max((_9038.x + _9038.y) + _9038.z, 9.9999999392252902907785028219223e-09));
        float3 _9053 = in.m_4830 * _4730._m7.x;
        float3 _9055 = dfdx(in.m_4830);
        float3 _9057 = _9055 * _4730._m7.x;
        float3 _9059 = dfdy(in.m_4830);
        float3 _9061 = _9059 * _4730._m7.x;
        bool _9120 = (_4730._m7.y > 0.5) && (_4730._m7.y < 1.5);
        float2 _42987;
        if (_9120)
        {
            _42987 = _9053.yz;
        }
        else
        {
            _42987 = float2(_9053.z, -_9053.y);
        }
        float2 _9069 = _42987 + _4730._m7.zw;
        bool _9137 = _4730._m7.y > 1.5;
        float2 _42988;
        if (_9137)
        {
            _42988 = _9053.zx;
        }
        else
        {
            _42988 = _9053.xz;
        }
        float2 _9074 = _42988 + _4730._m7.zw;
        float2 _42989;
        if (_9120)
        {
            _42989 = _9053.yx;
        }
        else
        {
            _42989 = float2(_9053.x, -_9053.y);
        }
        float2 _9079 = _42989 + _4730._m7.zw;
        float2 _42990;
        if (_9120)
        {
            _42990 = _9057.yz;
        }
        else
        {
            _42990 = float2(_9057.z, -_9057.y);
        }
        float2 _42991;
        if (_9120)
        {
            _42991 = _9061.yz;
        }
        else
        {
            _42991 = float2(_9061.z, -_9061.y);
        }
        float4 _9090 = float4(_42990, _42991);
        float2 _42992;
        if (_9137)
        {
            _42992 = _9057.zx;
        }
        else
        {
            _42992 = _9057.xz;
        }
        float2 _42993;
        if (_9137)
        {
            _42993 = _9061.zx;
        }
        else
        {
            _42993 = _9061.xz;
        }
        float4 _9101 = float4(_42992, _42993);
        float2 _42994;
        if (_9120)
        {
            _42994 = _9057.yx;
        }
        else
        {
            _42994 = float2(_9057.x, -_9057.y);
        }
        float2 _42995;
        if (_9120)
        {
            _42995 = _9061.yx;
        }
        else
        {
            _42995 = float2(_9061.x, -_9061.y);
        }
        float4 _9112 = float4(_42994, _42995);
        float _9276 = _9050.x;
        float4 _42996;
        if (_9276 > 0.0)
        {
            _42996 = _7942.sample(_4393, _9069, gradient2d(_9090.xy, _9090.zw)) * _9276;
        }
        else
        {
            _42996 = float4(0.0);
        }
        float _9295 = _9050.y;
        float4 _42997;
        if (_9295 > 0.0)
        {
            _42997 = _42996 + (_7942.sample(_4393, _9074, gradient2d(_9101.xy, _9101.zw)) * _9295);
        }
        else
        {
            _42997 = _42996;
        }
        float _9314 = _9050.z;
        float4 _42998;
        if (_9314 > 0.0)
        {
            _42998 = _42997 + (_7942.sample(_4393, _9079, gradient2d(_9112.xy, _9112.zw)) * _9314);
        }
        else
        {
            _42998 = _42997;
        }
        _43169 = _9112;
        _43147 = _9079;
        _43120 = _9101;
        _43100 = _9074;
        _43075 = _9090;
        _43056 = _9069;
        _43037 = _9050;
        _43017 = _9029;
        _42999 = _42998;
    }
    else
    {
        _43169 = _43083;
        _43147 = _43068;
        _43120 = _43083;
        _43100 = _43068;
        _43075 = _43083;
        _43056 = _43068;
        _43037 = _43030;
        _43017 = _43030;
        _42999 = _7942.sample(_4393, _7932);
    }
    float3 _7960 = (in.m_7951.xyz * _4730._m0.xyz) * _42999.xyz;
    float3 _43002;
    if (_4730._m1.x > 0.5)
    {
        float2 _7981 = floor(in.m_4086.xz * float2(0.5));
        _43002 = _7960 * ((mod(abs(_7981.x + _7981.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _43002 = _7960;
    }
    float3 _43197;
    float _44096;
    float2 _44182;
    if (_4730._m3.w > 0.5)
    {
        float3 _9391;
        float2 _9398;
        float _43000;
        do
        {
            float3 _9362 = float4(_4730._m2.w, _4730._m3.w, 0.0, 0.0).xyy;
            float3 _9365 = floor(_9362 * float3(1.52587890625e-05));
            float3 _9370 = _9362 - (_9365 * 65536.0);
            float3 _9373 = floor(_9370 * float3(0.00390625));
            float3 _9381 = _9370 - (_9373 * 256.0);
            _9391 = (float3(_9381.x, _9373.x, _9365.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _9398 = float2(_9381.y, _9373.y) * float2(0.0039215688593685626983642578125);
            float _9401 = _9365.y - 128.0;
            float _9407 = floor(_9401 * 0.03125) * 0.3333333432674407958984375;
            float3 _9413 = fast::normalize(in.m_4074);
            float _9417 = dot(_9413, in.m_4802.xyz);
            float _9429 = (_9417 / fast::max(length(in.m_4802.xyz - (_9413 * _9417)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _9429) < (-2.0))
            {
                _43000 = 0.0;
                break;
            }
            float3 _9437 = in.m_4830 * (4.0 * exp2(mod(_9401, 32.0) * 0.3333333432674407958984375));
            float3 _9481 = floor(_9437);
            float3 _9484 = _9437 - _9481;
            float3 _9492 = (_9484 * _9484) * (float3(3.0) - (_9484 * 2.0));
            uint3 _9559 = uint3(int3(_9481));
            uint _9572 = (((_9559.x * 1597334677u) ^ (_9559.y * 3812015801u)) ^ (_9559.z * 2798796415u)) * 1597334677u;
            uint3 _9587 = uint3(int3(_9481 + float3(1.0, 0.0, 0.0)));
            uint _9600 = (((_9587.x * 1597334677u) ^ (_9587.y * 3812015801u)) ^ (_9587.z * 2798796415u)) * 1597334677u;
            float _9501 = _9492.x;
            uint3 _9615 = uint3(int3(_9481 + float3(0.0, 1.0, 0.0)));
            uint _9628 = (((_9615.x * 1597334677u) ^ (_9615.y * 3812015801u)) ^ (_9615.z * 2798796415u)) * 1597334677u;
            uint3 _9643 = uint3(int3(_9481 + float3(1.0, 1.0, 0.0)));
            uint _9656 = (((_9643.x * 1597334677u) ^ (_9643.y * 3812015801u)) ^ (_9643.z * 2798796415u)) * 1597334677u;
            float _9517 = _9492.y;
            uint3 _9671 = uint3(int3(_9481 + float3(0.0, 0.0, 1.0)));
            uint _9684 = (((_9671.x * 1597334677u) ^ (_9671.y * 3812015801u)) ^ (_9671.z * 2798796415u)) * 1597334677u;
            uint3 _9699 = uint3(int3(_9481 + float3(1.0, 0.0, 1.0)));
            uint _9712 = (((_9699.x * 1597334677u) ^ (_9699.y * 3812015801u)) ^ (_9699.z * 2798796415u)) * 1597334677u;
            uint3 _9727 = uint3(int3(_9481 + float3(0.0, 1.0, 1.0)));
            uint _9740 = (((_9727.x * 1597334677u) ^ (_9727.y * 3812015801u)) ^ (_9727.z * 2798796415u)) * 1597334677u;
            uint3 _9755 = uint3(int3(_9481 + float3(1.0)));
            uint _9768 = (((_9755.x * 1597334677u) ^ (_9755.y * 3812015801u)) ^ (_9755.z * 2798796415u)) * 1597334677u;
            float3 _9443 = (_9437 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _9794 = floor(_9443);
            float3 _9797 = _9443 - _9794;
            float3 _9805 = (_9797 * _9797) * (float3(3.0) - (_9797 * 2.0));
            uint3 _9872 = uint3(int3(_9794));
            uint _9885 = (((_9872.x * 1597334677u) ^ (_9872.y * 3812015801u)) ^ (_9872.z * 2798796415u)) * 1597334677u;
            uint3 _9900 = uint3(int3(_9794 + float3(1.0, 0.0, 0.0)));
            uint _9913 = (((_9900.x * 1597334677u) ^ (_9900.y * 3812015801u)) ^ (_9900.z * 2798796415u)) * 1597334677u;
            float _9814 = _9805.x;
            uint3 _9928 = uint3(int3(_9794 + float3(0.0, 1.0, 0.0)));
            uint _9941 = (((_9928.x * 1597334677u) ^ (_9928.y * 3812015801u)) ^ (_9928.z * 2798796415u)) * 1597334677u;
            uint3 _9956 = uint3(int3(_9794 + float3(1.0, 1.0, 0.0)));
            uint _9969 = (((_9956.x * 1597334677u) ^ (_9956.y * 3812015801u)) ^ (_9956.z * 2798796415u)) * 1597334677u;
            float _9830 = _9805.y;
            uint3 _9984 = uint3(int3(_9794 + float3(0.0, 0.0, 1.0)));
            uint _9997 = (((_9984.x * 1597334677u) ^ (_9984.y * 3812015801u)) ^ (_9984.z * 2798796415u)) * 1597334677u;
            uint3 _10012 = uint3(int3(_9794 + float3(1.0, 0.0, 1.0)));
            uint _10025 = (((_10012.x * 1597334677u) ^ (_10012.y * 3812015801u)) ^ (_10012.z * 2798796415u)) * 1597334677u;
            uint3 _10040 = uint3(int3(_9794 + float3(0.0, 1.0, 1.0)));
            uint _10053 = (((_10040.x * 1597334677u) ^ (_10040.y * 3812015801u)) ^ (_10040.z * 2798796415u)) * 1597334677u;
            uint3 _10068 = uint3(int3(_9794 + float3(1.0)));
            uint _10081 = (((_10068.x * 1597334677u) ^ (_10068.y * 3812015801u)) ^ (_10068.z * 2798796415u)) * 1597334677u;
            float _9448 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _9407);
            float _9452 = ((mix(mix(mix(float((_9572 ^ (_9572 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9600 ^ (_9600 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9501), mix(float((_9628 ^ (_9628 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9656 ^ (_9656 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9501), _9517), mix(mix(float((_9684 ^ (_9684 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9712 ^ (_9712 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9501), mix(float((_9740 ^ (_9740 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9768 ^ (_9768 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9501), _9517), _9492.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_9885 ^ (_9885 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9913 ^ (_9913 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9814), mix(float((_9941 ^ (_9941 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9969 ^ (_9969 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9814), _9830), mix(mix(float((_9997 ^ (_9997 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10025 ^ (_10025 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9814), mix(float((_10053 ^ (_10053 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10081 ^ (_10081 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9814), _9830), _9805.z) * 0.3499999940395355224609375)) - 0.5;
            _43000 = smoothstep(-_9448, _9448, (_9429 + (-24.450000762939453125)) + (_9452 * mix(0.800000011920928955078125, 2.2000000476837158203125, _9407)));
            break;
        } while(false);
        _44182 = _9398;
        _44096 = _43000;
        _43197 = mix(_43002, (in.m_7951.xyz * _9391) * mix(float3(1.0), _42999.xyz * 2.0, float3(0.5)), float3(_43000));
    }
    else
    {
        _44182 = float2(0.0);
        _44096 = 0.0;
        _43197 = _43002;
    }
    float3 _8022 = fast::normalize(in.m_4074);
    bool _8026 = _4730._m6.w < (-0.5);
    float3 _43006;
    float3 _43014;
    float4 _43967;
    if (_8026)
    {
        float4 _8037 = _8032.sample(_4393, in.m_7357);
        float3 _8047 = in.m_4802.xyz - (_8022 * dot(_8022, in.m_4802.xyz));
        float3 _43005;
        if (dot(_8047, _8047) > 9.9999999600419720025001879548654e-13)
        {
            float3 _8055 = fast::normalize(_8047);
            _43005 = fast::normalize(((_8055 * ((_8037.x * 2.0) - 1.0)) + ((cross(_8022, _8055) * ((in.m_4802.w < 0.0) ? (-1.0) : 1.0)) * ((_8037.y * 2.0) - 1.0))) + (_8022 * ((_8037.z * 2.0) - 1.0)));
        }
        else
        {
            _43005 = _8022;
        }
        float3 _43032;
        if (_7936)
        {
            _43032 = fast::normalize(transpose(float3x3(in.m_4933, in.m_4935, in.m_4937)) * _43005);
        }
        else
        {
            _43032 = _43017;
        }
        _43967 = _8037;
        _43014 = _43032;
        _43006 = _43005;
    }
    else
    {
        _43967 = float4(0.5, 0.5, 1.0, 1.0);
        _43014 = _43017;
        _43006 = _8022;
    }
    bool _8111 = _4730._m6.y > 0.5;
    float3 _43189;
    if (_8111 && _7936)
    {
        bool _10128 = (_4730._m7.y > 0.5) && (_4730._m7.y < 1.5);
        float3 _10131 = sign(_43014 + float3(9.9999999747524270787835121154785e-07));
        float3 _43138;
        if (_43037.x > 0.0)
        {
            bool3 _10137 = bool3(_10128);
            float3 _10138 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _10137);
            float3 _10141 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _10137);
            float3 _10146 = float3(_10131.x, 0.0, 0.0);
            float4 _10259 = _5186.sample(_4393, _43056, gradient2d(_43075.xy, _43075.zw));
            float3 _43088;
            if (_4730._m6.z > 0.5)
            {
                float2 _43087;
                if (_4730._m6.z > 1.5)
                {
                    _43087 = _10259.xw;
                }
                else
                {
                    _43087 = _10259.xy;
                }
                float2 _10321 = (_43087 * 2.0) - float2(1.0);
                _43088 = float3(_10321, sqrt(fast::clamp(1.0 - dot(_10321, _10321), 0.0, 1.0)));
            }
            else
            {
                _43088 = (_10259.xyz * 2.0) - float3(1.0);
            }
            float2 _10343 = _43088.xy * _4730._m4.z;
            float3 _40619 = _43088;
            _40619.x = _10343.x;
            _40619.y = _10343.y;
            float3 _10271 = float3(dot(_43014, _10138), dot(_43014, _10141), dot(_43014, _10146)) + float3(0.0, 0.0, 1.0);
            float3 _10273 = _40619 * float3(-1.0, -1.0, 1.0);
            float3 _10284 = ((_10271 * dot(_10271, _10273)) / float3(_10271.z)) - _10273;
            _43138 = (((_10138 * _10284.x) + (_10141 * _10284.y)) + (_10146 * _10284.z)) * _43037.x;
        }
        else
        {
            _43138 = float3(0.0);
        }
        float3 _43187;
        if (_43037.y > 0.0)
        {
            bool3 _10162 = bool3(_4730._m7.y > 1.5);
            float3 _10163 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _10162);
            float3 _10167 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _10162);
            float3 _10172 = float3(0.0, _10131.y, 0.0);
            float4 _10364 = _5186.sample(_4393, _43100, gradient2d(_43120.xy, _43120.zw));
            float3 _43132;
            if (_4730._m6.z > 0.5)
            {
                float2 _43131;
                if (_4730._m6.z > 1.5)
                {
                    _43131 = _10364.xw;
                }
                else
                {
                    _43131 = _10364.xy;
                }
                float2 _10426 = (_43131 * 2.0) - float2(1.0);
                _43132 = float3(_10426, sqrt(fast::clamp(1.0 - dot(_10426, _10426), 0.0, 1.0)));
            }
            else
            {
                _43132 = (_10364.xyz * 2.0) - float3(1.0);
            }
            float2 _10448 = _43132.xy * _4730._m4.z;
            float3 _40630 = _43132;
            _40630.x = _10448.x;
            _40630.y = _10448.y;
            float3 _10376 = float3(dot(_43014, _10163), dot(_43014, _10167), dot(_43014, _10172)) + float3(0.0, 0.0, 1.0);
            float3 _10378 = _40630 * float3(-1.0, -1.0, 1.0);
            float3 _10389 = ((_10376 * dot(_10376, _10378)) / float3(_10376.z)) - _10378;
            _43187 = _43138 + ((((_10163 * _10389.x) + (_10167 * _10389.y)) + (_10172 * _10389.z)) * _43037.y);
        }
        else
        {
            _43187 = _43138;
        }
        float3 _43188;
        if (_43037.z > 0.0)
        {
            bool3 _10187 = bool3(_10128);
            float3 _10188 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _10187);
            float3 _10191 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _10187);
            float3 _10196 = float3(0.0, 0.0, _10131.z);
            float4 _10469 = _5186.sample(_4393, _43147, gradient2d(_43169.xy, _43169.zw));
            float3 _43181;
            if (_4730._m6.z > 0.5)
            {
                float2 _43180;
                if (_4730._m6.z > 1.5)
                {
                    _43180 = _10469.xw;
                }
                else
                {
                    _43180 = _10469.xy;
                }
                float2 _10531 = (_43180 * 2.0) - float2(1.0);
                _43181 = float3(_10531, sqrt(fast::clamp(1.0 - dot(_10531, _10531), 0.0, 1.0)));
            }
            else
            {
                _43181 = (_10469.xyz * 2.0) - float3(1.0);
            }
            float2 _10553 = _43181.xy * _4730._m4.z;
            float3 _40641 = _43181;
            _40641.x = _10553.x;
            _40641.y = _10553.y;
            float3 _10481 = float3(dot(_43014, _10188), dot(_43014, _10191), dot(_43014, _10196)) + float3(0.0, 0.0, 1.0);
            float3 _10483 = _40641 * float3(-1.0, -1.0, 1.0);
            float3 _10494 = ((_10481 * dot(_10481, _10483)) / float3(_10481.z)) - _10483;
            _43188 = _43187 + ((((_10188 * _10494.x) + (_10191 * _10494.y)) + (_10196 * _10494.z)) * _43037.z);
        }
        else
        {
            _43188 = _43187;
        }
        float3 _10217 = cross(in.m_4933, in.m_4935);
        _43189 = fast::normalize((float3x3(cross(in.m_4935, in.m_4937), cross(in.m_4937, in.m_4933), _10217) * _43188) * ((dot(_10217, in.m_4937) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _43190;
        if (_8111)
        {
            float3 _8132 = in.m_4802.xyz - (_43006 * dot(_43006, in.m_4802.xyz));
            float3 _43191;
            if (dot(_8132, _8132) > 9.9999999600419720025001879548654e-13)
            {
                float3 _8140 = fast::normalize(_8132);
                float4 _8155 = _5186.sample(_4393, _7932);
                float3 _43009;
                if (_4730._m6.z > 0.5)
                {
                    float2 _43008;
                    if (_4730._m6.z > 1.5)
                    {
                        _43008 = _8155.xw;
                    }
                    else
                    {
                        _43008 = _8155.xy;
                    }
                    float2 _8176 = (_43008 * 2.0) - float2(1.0);
                    _43009 = float3(_8176, sqrt(fast::clamp(1.0 - dot(_8176, _8176), 0.0, 1.0)));
                }
                else
                {
                    _43009 = (_8155.xyz * 2.0) - float3(1.0);
                }
                float2 _8198 = _43009.xy * _4730._m4.z;
                _43191 = fast::normalize(((_8140 * _8198.x) + ((cross(_43006, _8140) * ((in.m_4802.w < 0.0) ? (-1.0) : 1.0)) * _8198.y)) + (_43006 * _43009.z));
            }
            else
            {
                _43191 = _43006;
            }
            _43190 = _43191;
        }
        else
        {
            _43190 = _43006;
        }
        _43189 = _43190;
    }
    float3 _43247;
    float3 _43422;
    float _44282;
    float _44384;
    if (_5649._m1.z < 0.5)
    {
        float3 _43239;
        float3 _43242;
        float _44316;
        float _44418;
        do
        {
            if (((_526._m38.x + _526._m38.y) + _526._m38.z) <= 0.0)
            {
                _44418 = 0.0;
                _44316 = 0.0;
                _43242 = _43197;
                _43239 = _43189;
                break;
            }
            float3 _10606 = _8022 * (gl_FrontFacing ? 1.0 : (-1.0));
            float _43211;
            do
            {
                if (_526._m39.x < 0.5)
                {
                    _43211 = 1.0;
                    break;
                }
                float4 _10799 = _526._m37 * float4(in.m_4086 + (_10606 * 0.039999999105930328369140625), 1.0);
                float _10801 = _10799.x;
                bool _10802 = _10801 <= 0.0;
                bool _10809;
                if (!_10802)
                {
                    _10809 = _10799.y <= 0.0;
                }
                else
                {
                    _10809 = _10802;
                }
                bool _10816;
                if (!_10809)
                {
                    _10816 = _10801 >= 1.0;
                }
                else
                {
                    _10816 = _10809;
                }
                bool _10823;
                if (!_10816)
                {
                    _10823 = _10799.y >= 1.0;
                }
                else
                {
                    _10823 = _10816;
                }
                if (_10823)
                {
                    _43211 = 1.0;
                    break;
                }
                float2 _10831 = (_10799.xy * _526._m39.x) - float2(0.5);
                float2 _10833 = floor(_10831);
                float2 _10836 = _10831 - _10833;
                int _10838 = int(_526._m39.x);
                spvUnsafeArray<float, 4> _10779;
                for (int _43210 = 0; _43210 < 4; )
                {
                    int2 _10855 = clamp(int2(_10833) + int2(_43210 & 1, _43210 >> 1), int2(0), int2(_10838 - 1));
                    _10779[_43210] = float(_10799.z <= (_3886._m0[(_10855.y * _10838) + _10855.x] + _526._m39.w));
                    _43210++;
                    continue;
                }
                float _10884 = _10836.x;
                _43211 = mix(mix(_10779[0], _10779[1], _10884), mix(_10779[2], _10779[3], _10884), _10836.y);
                break;
            } while(false);
            if (_43211 <= 0.0)
            {
                _44418 = 0.0;
                _44316 = 0.0;
                _43242 = _43197;
                _43239 = _43189;
                break;
            }
            float _10623 = _10606.y;
            float2 _10627 = in.m_4086.xz * 1.2999999523162841796875;
            float2 _10908 = floor(_10627);
            float2 _10911 = _10627 - _10908;
            float2 _10919 = (_10911 * _10911) * (float2(3.0) - (_10911 * 2.0));
            uint2 _10948 = uint2(int2(floor(_10908)) + int2(32768));
            uint _10957 = ((_10948.x * 1597334677u) ^ (_10948.y * 3812015801u)) * 1597334677u;
            uint2 _10974 = uint2(int2(floor(_10908 + float2(1.0, 0.0))) + int2(32768));
            uint _10983 = ((_10974.x * 1597334677u) ^ (_10974.y * 3812015801u)) * 1597334677u;
            float _10926 = _10919.x;
            uint2 _11000 = uint2(int2(floor(_10908 + float2(0.0, 1.0))) + int2(32768));
            uint _11009 = ((_11000.x * 1597334677u) ^ (_11000.y * 3812015801u)) * 1597334677u;
            uint2 _11026 = uint2(int2(floor(_10908 + float2(1.0))) + int2(32768));
            uint _11035 = ((_11026.x * 1597334677u) ^ (_11026.y * 3812015801u)) * 1597334677u;
            float2 _10631 = in.m_4086.xz * 6.099999904632568359375;
            float2 _11054 = floor(_10631);
            float2 _11057 = _10631 - _11054;
            float2 _11065 = (_11057 * _11057) * (float2(3.0) - (_11057 * 2.0));
            uint2 _11094 = uint2(int2(floor(_11054)) + int2(32768));
            uint _11103 = ((_11094.x * 1597334677u) ^ (_11094.y * 3812015801u)) * 1597334677u;
            uint2 _11120 = uint2(int2(floor(_11054 + float2(1.0, 0.0))) + int2(32768));
            uint _11129 = ((_11120.x * 1597334677u) ^ (_11120.y * 3812015801u)) * 1597334677u;
            float _11072 = _11065.x;
            uint2 _11146 = uint2(int2(floor(_11054 + float2(0.0, 1.0))) + int2(32768));
            uint _11155 = ((_11146.x * 1597334677u) ^ (_11146.y * 3812015801u)) * 1597334677u;
            uint2 _11172 = uint2(int2(floor(_11054 + float2(1.0))) + int2(32768));
            uint _11181 = ((_11172.x * 1597334677u) ^ (_11172.y * 3812015801u)) * 1597334677u;
            float _10640 = ((mix(mix(float((_10957 ^ (_10957 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10983 ^ (_10983 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10926), mix(float((_11009 ^ (_11009 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11035 ^ (_11035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10926), _10919.y) * 0.64999997615814208984375) + (mix(mix(float((_11103 ^ (_11103 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11129 ^ (_11129 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11072), mix(float((_11155 ^ (_11155 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11181 ^ (_11181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11072), _11065.y) * 0.3499999940395355224609375)) - 0.5;
            float _10651 = (_526._m38.z * _43211) * smoothstep(0.0, 0.180000007152557373046875, (mix(_10623, _43189.y, 0.3499999940395355224609375) + (_10640 * 0.4000000059604644775390625)) - mix(1.0499999523162841796875, 0.0500000007450580596923828125, _526._m38.z));
            float3 _43240;
            float3 _43243;
            if (_10651 > 0.0)
            {
                float2 _10736 = _10631 + float2(7.0);
                float2 _11676 = floor(_10736);
                float2 _11679 = _10736 - _11676;
                float2 _11687 = (_11679 * _11679) * (float2(3.0) - (_11679 * 2.0));
                uint2 _11716 = uint2(int2(floor(_11676)) + int2(32768));
                uint _11725 = ((_11716.x * 1597334677u) ^ (_11716.y * 3812015801u)) * 1597334677u;
                uint2 _11742 = uint2(int2(floor(_11676 + float2(1.0, 0.0))) + int2(32768));
                uint _11751 = ((_11742.x * 1597334677u) ^ (_11742.y * 3812015801u)) * 1597334677u;
                float _11694 = _11687.x;
                uint2 _11768 = uint2(int2(floor(_11676 + float2(0.0, 1.0))) + int2(32768));
                uint _11777 = ((_11768.x * 1597334677u) ^ (_11768.y * 3812015801u)) * 1597334677u;
                uint2 _11794 = uint2(int2(floor(_11676 + float2(1.0))) + int2(32768));
                uint _11803 = ((_11794.x * 1597334677u) ^ (_11794.y * 3812015801u)) * 1597334677u;
                float3 _43228;
                if (_526._m39.z > 0.0)
                {
                    _43228 = float3(_526._m39.z) * float3(1.0, 0.949999988079071044921875, 0.89999997615814208984375);
                }
                else
                {
                    _43228 = float3(0.86000001430511474609375, 0.87999999523162841796875, 0.920000016689300537109375);
                }
                _43243 = mix(_43197, _43228, float3(_10651));
                _43240 = fast::normalize(mix(_43189, fast::normalize(float3(0.0, 1.0, 0.0) + (float3(_10640, 0.0, mix(mix(float((_11725 ^ (_11725 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11751 ^ (_11751 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11694), mix(float((_11777 ^ (_11777 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11803 ^ (_11803 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11694), _11687.y) - 0.5) * 0.25)), float3(_10651 * 0.85000002384185791015625)));
            }
            else
            {
                _43243 = _43197;
                _43240 = _43189;
            }
            _44418 = _10651;
            _44316 = fast::max(((_526._m38.x * _43211) * mix(0.550000011920928955078125, 1.0, fast::clamp(_10623, 0.0, 1.0))) * (1.0 - _10651), 0.0);
            _43242 = _43243;
            _43239 = _43240;
            break;
        } while(false);
        _44384 = _44418;
        _44282 = _44316;
        _43422 = _43242;
        _43247 = _43239;
    }
    else
    {
        _44384 = 0.0;
        _44282 = 0.0;
        _43422 = _43197;
        _43247 = _43189;
    }
    bool _8233 = _4730._m5.w > 0.5;
    float _43244;
    if (_8233)
    {
        _43244 = fast::clamp(_4730._m1.z, 0.0, 1.0);
    }
    else
    {
        _43244 = 0.0;
    }
    bool _8249;
    if (_8233)
    {
        _8249 = !gl_FrontFacing;
    }
    else
    {
        _8249 = _8233;
    }
    float3 _43357;
    if (_8249 && (_43244 <= 0.0))
    {
        _43357 = -_43247;
    }
    else
    {
        _43357 = _43247;
    }
    float3 _8261 = fast::normalize(_526._m4.xyz);
    float3 _8267 = _526._m6.xyz - in.m_4086;
    float3 _8268 = fast::normalize(_8267);
    float3 _8273 = fast::normalize(_8261 + _8268);
    float3 _8279 = _8022 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _8284 = in.m_8281.x > 0.5;
    float3 _44259;
    float _44609;
    if ((_526._m5.w > 0.5) && _8284)
    {
        float _11848;
        float _43325;
        float3 _43326;
        do
        {
            int _11840 = int(_526._m21.x);
            _11848 = dot(_526._m20.xyz, in.m_4086) + _526._m20.w;
            int _43248;
            _43248 = 0;
            for (;;)
            {
                bool _11854 = _43248 < (_11840 - 1);
                bool _11862;
                if (_11854)
                {
                    _11862 = _11848 > _526._m16[_43248];
                }
                else
                {
                    _11862 = _11854;
                }
                if (_11862)
                {
                    _43248++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_11848 > _526._m16[_43248])
            {
                _43326 = float3(1.0);
                _43325 = 1.0;
                break;
            }
            float _11983;
            bool _11984;
            float _11880 = dot(_8279, _8261);
            float _11886 = sqrt(fast::max(1.0 - (_11880 * _11880), 0.0));
            float _43250;
            do
            {
                _11983 = _526._m25.z;
                _11984 = _11983 <= 0.0;
                if (_11984)
                {
                    _43250 = _526._m22.z;
                    break;
                }
                _43250 = fast::max(_526._m25.w * (length(float3(_526._m14[_43248][0].x, _526._m14[_43248][1].x, _526._m14[_43248][2].x)) / length(float3(_526._m14[0][0].x, _526._m14[0][1].x, _526._m14[0][2].x))), fast::min(_526._m25.w, 1.0));
                break;
            } while(false);
            float _43268;
            do
            {
                float4 _12041 = _526._m14[_43248] * float4(in.m_4086 + (_8279 * (_526._m18[_43248] * (1.0 + (_43250 * _11886)))), 1.0);
                float _12044 = _12041.x;
                bool _12045 = _12044 < 0.0;
                bool _12052;
                if (!_12045)
                {
                    _12052 = _12044 > 1.0;
                }
                else
                {
                    _12052 = _12045;
                }
                bool _12059;
                if (!_12052)
                {
                    _12059 = _12041.y < 0.0;
                }
                else
                {
                    _12059 = _12052;
                }
                bool _12066;
                if (!_12059)
                {
                    _12066 = _12041.y > 1.0;
                }
                else
                {
                    _12066 = _12059;
                }
                if (_12066)
                {
                    _43268 = 1.0;
                    break;
                }
                float2 _12079 = float2(float(_43248 & 1), float(_43248 >> 1)) * _526._m23.xy;
                float _12086 = fast::min(_12041.z, 1.0) - _526._m19[_43248];
                float2 _12109 = _12079 + (_12041.xy * _526._m23.xy);
                float2 _12122 = _526._m22.xy * 0.5;
                float4 _12135 = float4(_12079 + _12122, (_12079 + _526._m23.xy) - _12122);
                float _43266;
                do
                {
                    int _12152 = int(_11983);
                    if (_12152 > 0)
                    {
                        float2 _12186 = _526._m22.xy * _43250;
                        float _12188 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _12196 = 1.0 / float(_12152);
                        float _43264;
                        float _43265;
                        float2 _43267;
                        _43267 = float2(cos(_12188), sin(_12188));
                        _43265 = 0.0;
                        _43264 = 0.0;
                        for (int _43263 = 0; _43263 < _12152; )
                        {
                            float _12207 = (float(_43263) + 0.5) * _12196;
                            float _12214 = 1.0 - (0.5 * _12207);
                            float2 _12224 = fast::clamp(_12109 + ((_43267 * sqrt(_12207)) * _12186), _12135.xy, _12135.zw);
                            _43267 = float2((_43267.x * (-0.7373688220977783203125)) - (_43267.y * 0.675490319728851318359375), (_43267.x * 0.675490319728851318359375) + (_43267.y * (-0.7373688220977783203125)));
                            _43265 += _12214;
                            _43264 += (_12214 * spvDepthCast(_546).sample_compare(_546Smplr, float3(_12224, _12086).xy, _12086));
                            _43263++;
                            continue;
                        }
                        _43266 = _43264 / _43265;
                        break;
                    }
                    float _43262;
                    do
                    {
                        int _12300 = int(_526._m22.z);
                        if (_12300 <= 0)
                        {
                            _43262 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_12109, _12135.xy, _12135.zw), _12086).xy, _12086);
                            break;
                        }
                        float2 _12323 = (_12109 / _526._m22.xy) + float2(0.5);
                        float2 _12324 = floor(_12323);
                        float2 _12329 = _12323 - _12324;
                        float2 _12332 = _12324 - float2(0.5);
                        bool _12336 = _12300 == 1;
                        spvUnsafeArray<float2, 3> _12284;
                        spvUnsafeArray<float2, 3> _12285;
                        if (_12336)
                        {
                            float2 _12339 = _12329 * 2.0;
                            _12284[0] = float2(3.0) - _12339;
                            _12284[1] = float2(1.0) + _12339;
                            _12285[0] = ((float2(2.0) - _12329) / _12284[0]) - float2(1.0);
                            _12285[1] = (_12329 / _12284[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _12366 = _12329 * 3.0;
                            _12284[0] = float2(4.0) - _12366;
                            _12284[1] = float2(7.0);
                            _12284[2] = float2(1.0) + _12366;
                            _12285[0] = ((float2(3.0) - (_12329 * 2.0)) / _12284[0]) - float2(2.0);
                            _12285[1] = (float2(3.0) + _12329) / _12284[1];
                            _12285[2] = (_12329 / _12284[2]) + float2(2.0);
                        }
                        int _47470 = _12336 ? 2 : 3;
                        int _43252;
                        float _43255;
                        _43255 = 0.0;
                        _43252 = 0;
                        float _43261;
                        for (; _43252 < _47470; _43255 = _43261, _43252++)
                        {
                            _43261 = _43255;
                            for (int _43258 = 0; _43258 < _47470; )
                            {
                                float2 _12428 = fast::clamp(_526._m22.xy * (_12332 + float2(_12285[_43258].x, _12285[_43252].y)), _12135.xy, _12135.zw);
                                _43261 += ((_12284[_43258].x * _12284[_43252].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(_12428, _12086).xy, _12086));
                                _43258++;
                                continue;
                            }
                        }
                        _43262 = _43255 * (_12336 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _43266 = _43262;
                    break;
                } while(false);
                _43268 = _43266;
                break;
            } while(false);
            float3 _43320;
            float _43323;
            if (_11848 > _526._m17[_43248])
            {
                float _11922 = (_11848 - _526._m17[_43248]) / (_526._m16[_43248] - _526._m17[_43248]);
                int _11924 = _43248 + 1;
                float3 _43321;
                float _43324;
                if (_11924 < _11840)
                {
                    float _43279;
                    do
                    {
                        if (_11984)
                        {
                            _43279 = _526._m22.z;
                            break;
                        }
                        _43279 = fast::max(_526._m25.w * (length(float3(_526._m14[_11924][0].x, _526._m14[_11924][1].x, _526._m14[_11924][2].x)) / length(float3(_526._m14[0][0].x, _526._m14[0][1].x, _526._m14[0][2].x))), fast::min(_526._m25.w, 1.0));
                        break;
                    } while(false);
                    float _43298;
                    do
                    {
                        float4 _12527 = _526._m14[_11924] * float4(in.m_4086 + (_8279 * (_526._m18[_11924] * (1.0 + (_43279 * _11886)))), 1.0);
                        float _12530 = _12527.x;
                        bool _12531 = _12530 < 0.0;
                        bool _12538;
                        if (!_12531)
                        {
                            _12538 = _12530 > 1.0;
                        }
                        else
                        {
                            _12538 = _12531;
                        }
                        bool _12545;
                        if (!_12538)
                        {
                            _12545 = _12527.y < 0.0;
                        }
                        else
                        {
                            _12545 = _12538;
                        }
                        bool _12552;
                        if (!_12545)
                        {
                            _12552 = _12527.y > 1.0;
                        }
                        else
                        {
                            _12552 = _12545;
                        }
                        if (_12552)
                        {
                            _43298 = 1.0;
                            break;
                        }
                        float2 _12565 = float2(float(_11924 & 1), float(_11924 >> 1)) * _526._m23.xy;
                        float _12572 = fast::min(_12527.z, 1.0) - _526._m19[_11924];
                        float2 _12595 = _12565 + (_12527.xy * _526._m23.xy);
                        float2 _12608 = _526._m22.xy * 0.5;
                        float4 _12621 = float4(_12565 + _12608, (_12565 + _526._m23.xy) - _12608);
                        float _43296;
                        do
                        {
                            int _12638 = int(_11983);
                            if (_12638 > 0)
                            {
                                float2 _12672 = _526._m22.xy * _43279;
                                float _12674 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12682 = 1.0 / float(_12638);
                                float _43294;
                                float _43295;
                                float2 _43297;
                                _43297 = float2(cos(_12674), sin(_12674));
                                _43295 = 0.0;
                                _43294 = 0.0;
                                for (int _43293 = 0; _43293 < _12638; )
                                {
                                    float _12693 = (float(_43293) + 0.5) * _12682;
                                    float _12700 = 1.0 - (0.5 * _12693);
                                    float2 _12710 = fast::clamp(_12595 + ((_43297 * sqrt(_12693)) * _12672), _12621.xy, _12621.zw);
                                    _43297 = float2((_43297.x * (-0.7373688220977783203125)) - (_43297.y * 0.675490319728851318359375), (_43297.x * 0.675490319728851318359375) + (_43297.y * (-0.7373688220977783203125)));
                                    _43295 += _12700;
                                    _43294 += (_12700 * spvDepthCast(_546).sample_compare(_546Smplr, float3(_12710, _12572).xy, _12572));
                                    _43293++;
                                    continue;
                                }
                                _43296 = _43294 / _43295;
                                break;
                            }
                            float _43292;
                            do
                            {
                                int _12786 = int(_526._m22.z);
                                if (_12786 <= 0)
                                {
                                    _43292 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_12595, _12621.xy, _12621.zw), _12572).xy, _12572);
                                    break;
                                }
                                float2 _12809 = (_12595 / _526._m22.xy) + float2(0.5);
                                float2 _12810 = floor(_12809);
                                float2 _12815 = _12809 - _12810;
                                float2 _12818 = _12810 - float2(0.5);
                                bool _12822 = _12786 == 1;
                                spvUnsafeArray<float2, 3> _12770;
                                spvUnsafeArray<float2, 3> _12771;
                                if (_12822)
                                {
                                    float2 _12825 = _12815 * 2.0;
                                    _12770[0] = float2(3.0) - _12825;
                                    _12770[1] = float2(1.0) + _12825;
                                    _12771[0] = ((float2(2.0) - _12815) / _12770[0]) - float2(1.0);
                                    _12771[1] = (_12815 / _12770[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12852 = _12815 * 3.0;
                                    _12770[0] = float2(4.0) - _12852;
                                    _12770[1] = float2(7.0);
                                    _12770[2] = float2(1.0) + _12852;
                                    _12771[0] = ((float2(3.0) - (_12815 * 2.0)) / _12770[0]) - float2(2.0);
                                    _12771[1] = (float2(3.0) + _12815) / _12770[1];
                                    _12771[2] = (_12815 / _12770[2]) + float2(2.0);
                                }
                                int _47472 = _12822 ? 2 : 3;
                                int _43282;
                                float _43285;
                                _43285 = 0.0;
                                _43282 = 0;
                                float _43291;
                                for (; _43282 < _47472; _43285 = _43291, _43282++)
                                {
                                    _43291 = _43285;
                                    for (int _43288 = 0; _43288 < _47472; )
                                    {
                                        float2 _12914 = fast::clamp(_526._m22.xy * (_12818 + float2(_12771[_43288].x, _12771[_43282].y)), _12621.xy, _12621.zw);
                                        _43291 += ((_12770[_43288].x * _12770[_43282].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(_12914, _12572).xy, _12572));
                                        _43288++;
                                        continue;
                                    }
                                }
                                _43292 = _43285 * (_12822 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _43296 = _43292;
                            break;
                        } while(false);
                        _43298 = _43296;
                        break;
                    } while(false);
                    _43324 = mix(_43268, _43298, _11922);
                    _43321 = mix(_1200[_43248], _1200[_11924], float3(_11922));
                }
                else
                {
                    _43324 = mix(_43268, 1.0, _11922);
                    _43321 = _1200[_43248];
                }
                _43323 = _43324;
                _43320 = _43321;
            }
            else
            {
                _43323 = _43268;
                _43320 = _1200[_43248];
            }
            _43326 = select(float3(1.0), _43320, bool3(_526._m22.w > 0.5));
            _43325 = _43323;
            break;
        } while(false);
        float _44610;
        if (_43325 > 0.0)
        {
            float _43406;
            do
            {
                float _12975 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_43357, _8261));
                if ((_526._m21.y < 0.5) || (_12975 <= 0.0))
                {
                    _43406 = 1.0;
                    break;
                }
                int _12986 = int(_526._m24.w);
                int2 _12989 = int2(gl_FragCoord.xy);
                float2 _12996 = float2(_12989) / float2(float(1 << _12986));
                int2 _13000 = _12989 >> int2(_12986);
                int _13003 = int(_526._m21.y);
                float _13014 = (0.004999999888241291046142578125 * _11848) + 0.001000000047497451305389404296875;
                float _13016 = 0.100000001490116119384765625 * _11848;
                float _43384;
                float _43385;
                float _43386;
                _43386 = 0.0;
                _43385 = 255.0;
                _43384 = 0.0;
                float _43392;
                float _43397;
                float _43401;
                float _47048;
                int _43383 = -1;
                float _43393 = _13016;
                for (; _43383 <= 1; _43386 = _43397, _43385 = _47048, _43384 = _43401, _43383++, _43393 = _43392)
                {
                    _43401 = _43384;
                    _43397 = _43386;
                    _43392 = _43393;
                    _47048 = _43385;
                    float _47049;
                    float _47057;
                    float _47059;
                    float _47060;
                    for (int _43388 = -1; _43388 <= 1; _43401 = _47060, _43397 = _47059, _43392 = _47057, _43388++, _47048 = _47049)
                    {
                        int2 _13031 = _13000 + int2(_43388, _43383);
                        int _13033 = _13031.x;
                        bool _13034 = _13033 < 0;
                        bool _13041;
                        if (!_13034)
                        {
                            _13041 = _13031.y < 0;
                        }
                        else
                        {
                            _13041 = _13034;
                        }
                        bool _13049;
                        if (!_13041)
                        {
                            _13049 = _13033 >= _13003;
                        }
                        else
                        {
                            _13049 = _13041;
                        }
                        if (_13049)
                        {
                            _47060 = _43401;
                            _47059 = _43397;
                            _47057 = _43392;
                            _47049 = _47048;
                            continue;
                        }
                        float2 _13058 = fast::max(float2(1.5) - abs(_12996 - float2(_13031)), float2(0.0));
                        float _13063 = _13058.x * _13058.y;
                        int _13070 = (_13031.y * _13003) + _13033;
                        float _13078 = abs(as_type<float>(_1721._m0[_13070] & 4294967040u) - _11848);
                        bool _13081 = _13078 < _43392;
                        float _47052;
                        if (_13081)
                        {
                            _47052 = float(_1721._m0[_13070] & 255u);
                        }
                        else
                        {
                            _47052 = _47048;
                        }
                        float _47475 = _13081 ? _13078 : _43392;
                        if ((_13063 <= 0.0) || (_13078 > _13014))
                        {
                            _47060 = _43401;
                            _47059 = _43397;
                            _47057 = _47475;
                            _47049 = _47052;
                            continue;
                        }
                        _47060 = _43401 + _13063;
                        _47059 = _43397 + (_13063 * float(_1721._m0[_13070] & 255u));
                        _47057 = _47475;
                        _47049 = _47052;
                    }
                }
                float _43387;
                if (_43384 > 0.0)
                {
                    _43387 = _43386 / (255.0 * _43384);
                }
                else
                {
                    _43387 = _43385 * 0.0039215688593685626983642578125;
                }
                _43406 = mix(1.0, _43387, _12975);
                break;
            } while(false);
            _44610 = _43325 * _43406;
        }
        else
        {
            _44610 = _43325;
        }
        _44609 = _44610;
        _44259 = _43422 * _43326;
    }
    else
    {
        _44609 = 1.0;
        _44259 = _43422;
    }
    float3 _8323 = _526._m5.xyz * _526._m4.w;
    float _43913;
    if (_4730._m6.w > 0.5)
    {
        _43913 = 1.0;
    }
    else
    {
        float4 _43912;
        if (_7936)
        {
            float4 _43782;
            if (_43037.x > 0.0)
            {
                _43782 = _8032.sample(_4393, _43056, gradient2d(_43075.xy, _43075.zw)) * _43037.x;
            }
            else
            {
                _43782 = float4(0.0);
            }
            float4 _43910;
            if (_43037.y > 0.0)
            {
                _43910 = _43782 + (_8032.sample(_4393, _43100, gradient2d(_43120.xy, _43120.zw)) * _43037.y);
            }
            else
            {
                _43910 = _43782;
            }
            float4 _43911;
            if (_43037.z > 0.0)
            {
                _43911 = _43910 + (_8032.sample(_4393, _43147, gradient2d(_43169.xy, _43169.zw)) * _43037.z);
            }
            else
            {
                _43911 = _43910;
            }
            _43912 = _43911;
        }
        else
        {
            _43912 = _8032.sample(_4393, _7932);
        }
        _43913 = 1.0 + (_4730._m4.w * (_43912.x - 1.0));
    }
    float _44032;
    if (_8026)
    {
        float4 _43952;
        if (_7936)
        {
            float4 _43938;
            if (_43037.x > 0.0)
            {
                _43938 = _8360.sample(_4393, _43056, gradient2d(_43075.xy, _43075.zw)) * _43037.x;
            }
            else
            {
                _43938 = float4(0.0);
            }
            float4 _43950;
            if (_43037.y > 0.0)
            {
                _43950 = _43938 + (_8360.sample(_4393, _43100, gradient2d(_43120.xy, _43120.zw)) * _43037.y);
            }
            else
            {
                _43950 = _43938;
            }
            float4 _43951;
            if (_43037.z > 0.0)
            {
                _43951 = _43950 + (_8360.sample(_4393, _43147, gradient2d(_43169.xy, _43169.zw)) * _43037.z);
            }
            else
            {
                _43951 = _43950;
            }
            _43952 = _43951;
        }
        else
        {
            _43952 = _8360.sample(_4393, _7932);
        }
        _44032 = (1.0 + (_4730._m4.w * (_43952.x - 1.0))) * _43967.w;
    }
    else
    {
        _44032 = _43913;
    }
    float _8379 = abs(in.m_4802.w);
    float _44625;
    if (_8379 > 0.0)
    {
        _44625 = _44032 * fast::min(_8379, 1.0);
    }
    else
    {
        _44625 = _44032;
    }
    float3 _45895;
    float3 _45900;
    float3 _46541;
    if (!_8233)
    {
        float3 _13257 = _44259 * mix(1.0, 0.550000011920928955078125, _44282);
        float _8400 = dot(_43357, _8261);
        float3 _45725;
        if (_526._m29.x > 0.5)
        {
            float _13315 = (_526._m29.z * _43357.x) - (_526._m29.w * _43357.z);
            float _13328 = (_526._m29.w * _43357.x) + (_526._m29.z * _43357.z);
            float _13346 = 1.09254801273345947265625 * _13315;
            spvUnsafeArray<float, 9> _40496 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _43357.y, 0.48860299587249755859375 * _13328, 0.48860299587249755859375 * _13315, _13346 * _43357.y, (1.09254801273345947265625 * _43357.y) * _13328, 0.3153919875621795654296875 * (((3.0 * _13328) * _13328) - 1.0), _13346 * _13328, 0.546274006366729736328125 * ((_13315 * _13315) - (_43357.y * _43357.y)) });
            spvUnsafeArray<float, 9> _13260 = _40496;
            float3 _45724;
            _45724 = float3(0.0);
            for (int _45723 = 0; _45723 < 9; )
            {
                _45724 += (_4391.read(uint2((int2(496, 256) + int2(_45723, 0))), 0).xyz * _13260[_45723]);
                _45723++;
                continue;
            }
            _45725 = fast::max(_45724, float3(0.0)) * _526._m29.y;
        }
        else
        {
            _45725 = mix(_526._m9.xyz, _526._m8.xyz, float3((_43357.y * 0.5) + 0.5)) * _526._m8.w;
        }
        float3 _8450 = (_13257 * ((_45725 * _44625) + ((_8323 * fast::max(_8400, 0.0)) * _44609))) + ((_8323 * ((powr(fast::max(dot(_43357, _8273), 0.0), _4730._m1.w) * _4730._m1.z) * step(0.0, _8400))) * _44609);
        float3 _45854;
        float3 _45884;
        if (_526._m34.y > 0.5)
        {
            int _13523 = int(_526._m34.y);
            int _13526 = int(_526._m34.x);
            float3 _45735;
            _45735 = _45725;
            float3 _47208;
            for (int _45734 = 0; _45734 < _13523; _45735 = _47208, _45734++)
            {
                int _13538 = 8 * (_13526 + _45734);
                float4 _13747 = as_type<float4>(_2511._m0[_13538 + 3]);
                float4 _13791 = as_type<float4>(_2511._m0[_13538]);
                float4 _13797 = as_type<float4>(_2511._m0[_13538 + 1]);
                float4 _13803 = as_type<float4>(_2511._m0[_13538 + 2]);
                float3 _13765 = _13791.xyz;
                float _13769 = _13791.w;
                float3 _13772 = _13797.xyz;
                float _13776 = _13797.w;
                float3 _13779 = _13803.xyz;
                float _13783 = _13803.w;
                float3 _13785 = float3(dot(_13765, in.m_4086) + _13769, dot(_13772, in.m_4086) + _13776, dot(_13779, in.m_4086) + _13783);
                float3 _13547 = _13747.xyz;
                float _13549 = _13747.w;
                float _47041;
                do
                {
                    float3 _13815 = _13547 - abs(_13785);
                    float _13823 = fast::min(_13815.x, fast::min(_13815.y, _13815.z));
                    if (_13823 <= 0.0)
                    {
                        _47041 = 0.0;
                        break;
                    }
                    if (_13549 <= 0.0)
                    {
                        _47041 = 1.0;
                        break;
                    }
                    float _13835 = fast::min(_13823 / _13549, 1.0);
                    _47041 = (_13835 * _13835) * (3.0 - (2.0 * _13835));
                    break;
                } while(false);
                if (_47041 <= 0.0)
                {
                    _47208 = _45735;
                    continue;
                }
                float3 _13558 = as_type<float4>(_2511._m0[_13538 + 4]).xyz;
                float4 _13856 = as_type<float4>(_2511._m0[_13538 + 5]);
                int _13862 = int(((device uint*)&_2511._m0[_13538 + 6])[0u]);
                float _13872 = dot(_13765, _43357);
                float _13878 = dot(_13772, _43357);
                float _13884 = dot(_13779, _43357);
                float3 _13885 = float3(_13872, _13878, _13884);
                float3 _13578 = (in.m_4086 + (_43357 * _13856.x)) + (_8268 * _13856.y);
                float3 _13597 = fast::clamp((((float3(dot(_13765, _13578) + _13769, dot(_13772, _13578) + _13776, dot(_13779, _13578) + _13783) + _13547) / fast::max(_13547 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _13558) - float3(0.5), float3(0.0), _13558 - float3(1.0));
                int3 _13599 = int3(_13558);
                int3 _13606 = min(int3(_13597), max((_13599 - int3(2)), int3(0)));
                float3 _13610 = _13597 - float3(_13606);
                float _13965 = 0.48860299587249755859375 * _13878;
                float _13968 = 0.48860299587249755859375 * _13884;
                float _13971 = 0.48860299587249755859375 * _13872;
                float _13976 = 1.09254801273345947265625 * _13872;
                float _13979 = _13976 * _13878;
                float _13985 = (1.09254801273345947265625 * _13878) * _13884;
                float _13993 = 0.3153919875621795654296875 * (((3.0 * _13884) * _13884) - 1.0);
                float _13999 = _13976 * _13884;
                float _14013 = 0.546274006366729736328125 * ((_13872 * _13872) - (_13878 * _13878));
                int3 _14032 = _13599 - int3(1);
                int3 _14033 = min(_13606, _14032);
                int _14038 = _13599.x;
                int _14042 = _13599.y;
                int _14050 = _13862 + ((_14033.x + (_14038 * (_14033.y + (_14042 * _14033.z)))) * 4);
                float3 _14053 = float3(1.0) - _13610;
                float3 _14071 = (((((float3(_14033) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _14081 = dot(_14071 * rsqrt(fast::max(dot(_14071, _14071), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                float _14084 = _14053.x;
                float _14086 = _14053.y;
                float _14087 = _14084 * _14086;
                float _14089 = _14053.z;
                int _14113 = _14050 + 3;
                float _14099 = ((_14087 * _14089) * ((0.25 * (_14081 * _14081)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_14113])[1u])).y > 0.5);
                int _14143 = _14050 + 1;
                int _14147 = _14050 + 2;
                float2 _14159 = float2(as_type<half2>(_2511._m0[_14050].y));
                float2 _14168 = float2(as_type<half2>(_2511._m0[_14143].x));
                float2 _14177 = float2(as_type<half2>(_2511._m0[_14143].w));
                float2 _14186 = float2(as_type<half2>(_2511._m0[_14147].z));
                float3 _14274 = (((((((float3(float2(as_type<half2>(_2511._m0[_14050].x)), _14159.x) * 0.2820949852466583251953125) + (float3(_14159.y, float2(as_type<half2>(_2511._m0[_14050].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_14050].w)), _14168.x) * _13968)) + (float3(_14168.y, float2(as_type<half2>(_2511._m0[_14143].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_14143].z)), _14177.x) * _13979)) + (float3(_14177.y, float2(as_type<half2>(_2511._m0[_14147].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_14147].y)), _14186.x) * _13993)) + (float3(_14186.y, float2(as_type<half2>(_2511._m0[_14147].w))) * _13999);
                int3 _14302 = min((_13606 + int3(1, 0, 0)), _14032);
                int _14319 = _13862 + ((_14302.x + (_14038 * (_14302.y + (_14042 * _14302.z)))) * 4);
                float3 _14340 = (((((float3(_14302) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _14350 = dot(_14340 * rsqrt(fast::max(dot(_14340, _14340), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                float _14356 = _13610.x * _14086;
                int _14382 = _14319 + 3;
                float _14368 = ((_14356 * _14089) * ((0.25 * (_14350 * _14350)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_14382])[1u])).y > 0.5);
                int _14412 = _14319 + 1;
                int _14416 = _14319 + 2;
                float2 _14428 = float2(as_type<half2>(_2511._m0[_14319].y));
                float2 _14437 = float2(as_type<half2>(_2511._m0[_14412].x));
                float2 _14446 = float2(as_type<half2>(_2511._m0[_14412].w));
                float2 _14455 = float2(as_type<half2>(_2511._m0[_14416].z));
                float3 _14543 = (((((((float3(float2(as_type<half2>(_2511._m0[_14319].x)), _14428.x) * 0.2820949852466583251953125) + (float3(_14428.y, float2(as_type<half2>(_2511._m0[_14319].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_14319].w)), _14437.x) * _13968)) + (float3(_14437.y, float2(as_type<half2>(_2511._m0[_14412].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_14412].z)), _14446.x) * _13979)) + (float3(_14446.y, float2(as_type<half2>(_2511._m0[_14416].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_14416].y)), _14455.x) * _13993)) + (float3(_14455.y, float2(as_type<half2>(_2511._m0[_14416].w))) * _13999);
                int3 _14571 = min((_13606 + int3(0, 1, 0)), _14032);
                int _14588 = _13862 + ((_14571.x + (_14038 * (_14571.y + (_14042 * _14571.z)))) * 4);
                float3 _14609 = (((((float3(_14571) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _14619 = dot(_14609 * rsqrt(fast::max(dot(_14609, _14609), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                float _14625 = _14084 * _13610.y;
                int _14651 = _14588 + 3;
                float _14637 = ((_14625 * _14089) * ((0.25 * (_14619 * _14619)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_14651])[1u])).y > 0.5);
                int _14681 = _14588 + 1;
                int _14685 = _14588 + 2;
                float2 _14697 = float2(as_type<half2>(_2511._m0[_14588].y));
                float2 _14706 = float2(as_type<half2>(_2511._m0[_14681].x));
                float2 _14715 = float2(as_type<half2>(_2511._m0[_14681].w));
                float2 _14724 = float2(as_type<half2>(_2511._m0[_14685].z));
                float3 _14812 = (((((((float3(float2(as_type<half2>(_2511._m0[_14588].x)), _14697.x) * 0.2820949852466583251953125) + (float3(_14697.y, float2(as_type<half2>(_2511._m0[_14588].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_14588].w)), _14706.x) * _13968)) + (float3(_14706.y, float2(as_type<half2>(_2511._m0[_14681].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_14681].z)), _14715.x) * _13979)) + (float3(_14715.y, float2(as_type<half2>(_2511._m0[_14685].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_14685].y)), _14724.x) * _13993)) + (float3(_14724.y, float2(as_type<half2>(_2511._m0[_14685].w))) * _13999);
                int3 _14840 = min((_13606 + int3(1, 1, 0)), _14032);
                int _14857 = _13862 + ((_14840.x + (_14038 * (_14840.y + (_14042 * _14840.z)))) * 4);
                float3 _14878 = (((((float3(_14840) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _14888 = dot(_14878 * rsqrt(fast::max(dot(_14878, _14878), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                float _14894 = _13610.x * _13610.y;
                int _14920 = _14857 + 3;
                float _14906 = ((_14894 * _14089) * ((0.25 * (_14888 * _14888)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_14920])[1u])).y > 0.5);
                int _14950 = _14857 + 1;
                int _14954 = _14857 + 2;
                float2 _14966 = float2(as_type<half2>(_2511._m0[_14857].y));
                float2 _14975 = float2(as_type<half2>(_2511._m0[_14950].x));
                float2 _14984 = float2(as_type<half2>(_2511._m0[_14950].w));
                float2 _14993 = float2(as_type<half2>(_2511._m0[_14954].z));
                float3 _15081 = (((((((float3(float2(as_type<half2>(_2511._m0[_14857].x)), _14966.x) * 0.2820949852466583251953125) + (float3(_14966.y, float2(as_type<half2>(_2511._m0[_14857].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_14857].w)), _14975.x) * _13968)) + (float3(_14975.y, float2(as_type<half2>(_2511._m0[_14950].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_14950].z)), _14984.x) * _13979)) + (float3(_14984.y, float2(as_type<half2>(_2511._m0[_14954].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_14954].y)), _14993.x) * _13993)) + (float3(_14993.y, float2(as_type<half2>(_2511._m0[_14954].w))) * _13999);
                int3 _15109 = min((_13606 + int3(0, 0, 1)), _14032);
                int _15126 = _13862 + ((_15109.x + (_14038 * (_15109.y + (_14042 * _15109.z)))) * 4);
                float3 _15147 = (((((float3(_15109) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _15157 = dot(_15147 * rsqrt(fast::max(dot(_15147, _15147), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                int _15189 = _15126 + 3;
                float _15175 = ((_14087 * _13610.z) * ((0.25 * (_15157 * _15157)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_15189])[1u])).y > 0.5);
                int _15219 = _15126 + 1;
                int _15223 = _15126 + 2;
                float2 _15235 = float2(as_type<half2>(_2511._m0[_15126].y));
                float2 _15244 = float2(as_type<half2>(_2511._m0[_15219].x));
                float2 _15253 = float2(as_type<half2>(_2511._m0[_15219].w));
                float2 _15262 = float2(as_type<half2>(_2511._m0[_15223].z));
                float3 _15350 = (((((((float3(float2(as_type<half2>(_2511._m0[_15126].x)), _15235.x) * 0.2820949852466583251953125) + (float3(_15235.y, float2(as_type<half2>(_2511._m0[_15126].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_15126].w)), _15244.x) * _13968)) + (float3(_15244.y, float2(as_type<half2>(_2511._m0[_15219].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_15219].z)), _15253.x) * _13979)) + (float3(_15253.y, float2(as_type<half2>(_2511._m0[_15223].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_15223].y)), _15262.x) * _13993)) + (float3(_15262.y, float2(as_type<half2>(_2511._m0[_15223].w))) * _13999);
                float4 _13677 = (((float4((_14274 + (float3(float2(as_type<half2>(_2511._m0[_14113].x)), float2(as_type<half2>(_2511._m0[_14113].y)).x) * _14013)) * _14099, _14099) + float4((_14543 + (float3(float2(as_type<half2>(_2511._m0[_14382].x)), float2(as_type<half2>(_2511._m0[_14382].y)).x) * _14013)) * _14368, _14368)) + float4((_14812 + (float3(float2(as_type<half2>(_2511._m0[_14651].x)), float2(as_type<half2>(_2511._m0[_14651].y)).x) * _14013)) * _14637, _14637)) + float4((_15081 + (float3(float2(as_type<half2>(_2511._m0[_14920].x)), float2(as_type<half2>(_2511._m0[_14920].y)).x) * _14013)) * _14906, _14906)) + float4((_15350 + (float3(float2(as_type<half2>(_2511._m0[_15189].x)), float2(as_type<half2>(_2511._m0[_15189].y)).x) * _14013)) * _15175, _15175);
                int3 _15378 = min((_13606 + int3(1, 0, 1)), _14032);
                int _15395 = _13862 + ((_15378.x + (_14038 * (_15378.y + (_14042 * _15378.z)))) * 4);
                float3 _15416 = (((((float3(_15378) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _15426 = dot(_15416 * rsqrt(fast::max(dot(_15416, _15416), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                int _15458 = _15395 + 3;
                float _15444 = ((_14356 * _13610.z) * ((0.25 * (_15426 * _15426)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_15458])[1u])).y > 0.5);
                int _15488 = _15395 + 1;
                int _15492 = _15395 + 2;
                float2 _15504 = float2(as_type<half2>(_2511._m0[_15395].y));
                float2 _15513 = float2(as_type<half2>(_2511._m0[_15488].x));
                float2 _15522 = float2(as_type<half2>(_2511._m0[_15488].w));
                float2 _15531 = float2(as_type<half2>(_2511._m0[_15492].z));
                float3 _15619 = (((((((float3(float2(as_type<half2>(_2511._m0[_15395].x)), _15504.x) * 0.2820949852466583251953125) + (float3(_15504.y, float2(as_type<half2>(_2511._m0[_15395].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_15395].w)), _15513.x) * _13968)) + (float3(_15513.y, float2(as_type<half2>(_2511._m0[_15488].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_15488].z)), _15522.x) * _13979)) + (float3(_15522.y, float2(as_type<half2>(_2511._m0[_15492].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_15492].y)), _15531.x) * _13993)) + (float3(_15531.y, float2(as_type<half2>(_2511._m0[_15492].w))) * _13999);
                int3 _15647 = min((_13606 + int3(0, 1, 1)), _14032);
                int _15664 = _13862 + ((_15647.x + (_14038 * (_15647.y + (_14042 * _15647.z)))) * 4);
                float3 _15685 = (((((float3(_15647) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _15695 = dot(_15685 * rsqrt(fast::max(dot(_15685, _15685), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                int _15727 = _15664 + 3;
                float _15713 = ((_14625 * _13610.z) * ((0.25 * (_15695 * _15695)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_15727])[1u])).y > 0.5);
                int _15757 = _15664 + 1;
                int _15761 = _15664 + 2;
                float2 _15773 = float2(as_type<half2>(_2511._m0[_15664].y));
                float2 _15782 = float2(as_type<half2>(_2511._m0[_15757].x));
                float2 _15791 = float2(as_type<half2>(_2511._m0[_15757].w));
                float2 _15800 = float2(as_type<half2>(_2511._m0[_15761].z));
                float3 _15888 = (((((((float3(float2(as_type<half2>(_2511._m0[_15664].x)), _15773.x) * 0.2820949852466583251953125) + (float3(_15773.y, float2(as_type<half2>(_2511._m0[_15664].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_15664].w)), _15782.x) * _13968)) + (float3(_15782.y, float2(as_type<half2>(_2511._m0[_15757].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_15757].z)), _15791.x) * _13979)) + (float3(_15791.y, float2(as_type<half2>(_2511._m0[_15761].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_15761].y)), _15800.x) * _13993)) + (float3(_15800.y, float2(as_type<half2>(_2511._m0[_15761].w))) * _13999);
                int3 _15916 = min((_13606 + int3(1)), _14032);
                int _15933 = _13862 + ((_15916.x + (_14038 * (_15916.y + (_14042 * _15916.z)))) * 4);
                float3 _15954 = (((((float3(_15916) + float3(0.5)) / _13558) * _13547) * 2.0) - _13547) - _13785;
                float _15964 = dot(_15954 * rsqrt(fast::max(dot(_15954, _15954), 1.0000000133514319600180897396058e-10)), _13885) + 1.0;
                int _15996 = _15933 + 3;
                float _15982 = ((_14894 * _13610.z) * ((0.25 * (_15964 * _15964)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_15996])[1u])).y > 0.5);
                int _16026 = _15933 + 1;
                int _16030 = _15933 + 2;
                float2 _16042 = float2(as_type<half2>(_2511._m0[_15933].y));
                float2 _16051 = float2(as_type<half2>(_2511._m0[_16026].x));
                float2 _16060 = float2(as_type<half2>(_2511._m0[_16026].w));
                float2 _16069 = float2(as_type<half2>(_2511._m0[_16030].z));
                float3 _16157 = (((((((float3(float2(as_type<half2>(_2511._m0[_15933].x)), _16042.x) * 0.2820949852466583251953125) + (float3(_16042.y, float2(as_type<half2>(_2511._m0[_15933].z))) * _13965)) + (float3(float2(as_type<half2>(_2511._m0[_15933].w)), _16051.x) * _13968)) + (float3(_16051.y, float2(as_type<half2>(_2511._m0[_16026].y))) * _13971)) + (float3(float2(as_type<half2>(_2511._m0[_16026].z)), _16060.x) * _13979)) + (float3(_16060.y, float2(as_type<half2>(_2511._m0[_16030].x))) * _13985)) + (float3(float2(as_type<half2>(_2511._m0[_16030].y)), _16069.x) * _13993)) + (float3(_16069.y, float2(as_type<half2>(_2511._m0[_16030].w))) * _13999);
                float4 _13716 = ((_13677 + float4((_15619 + (float3(float2(as_type<half2>(_2511._m0[_15458].x)), float2(as_type<half2>(_2511._m0[_15458].y)).x) * _14013)) * _15444, _15444)) + float4((_15888 + (float3(float2(as_type<half2>(_2511._m0[_15727].x)), float2(as_type<half2>(_2511._m0[_15727].y)).x) * _14013)) * _15713, _15713)) + float4((_16157 + (float3(float2(as_type<half2>(_2511._m0[_15996].x)), float2(as_type<half2>(_2511._m0[_15996].y)).x) * _14013)) * _15982, _15982);
                float _13720 = _13716.w;
                float3 _47209;
                if (_13720 > 9.9999997473787516355514526367188e-06)
                {
                    _47209 = mix(_45735, (fast::max(_13716.xyz, float3(0.0)) / float3(_13720)) * _13856.z, float3(_47041));
                }
                else
                {
                    _47209 = _45735;
                }
                _47208 = _47209;
            }
            _45884 = _8450 + ((_13257 * (_45735 - _45725)) * _44625);
            _45854 = _45735;
        }
        else
        {
            _45884 = _8450;
            _45854 = _45725;
        }
        bool _45781;
        float _45804;
        float3 _45813;
        float _45832;
        do
        {
            if (_526._m35.x < 0.5)
            {
                _45832 = 1.0;
                _45813 = float3(0.0);
                _45804 = 1.0;
                _45781 = false;
                break;
            }
            int _16218 = int(_526._m35.x);
            int _16221 = int(_526._m35.y);
            int _16224 = _16218 * _16221;
            int _16481 = int(_526._m35.w + 0.5);
            float _16234 = float(1 << int(_526._m35.z));
            float2 _16236 = float2(int2(gl_FragCoord.xy)) / float2(_16234);
            int2 _16239 = int2(floor(_16236));
            float2 _16243 = _16236 - float2(_16239);
            float _16249 = length(_8267);
            float _16254 = fwidth(_16249);
            float _16262 = ((0.00999999977648258209228515625 * _16249) + 0.00999999977648258209228515625) + ((1.5 * _16254) * _16234);
            float _45740;
            float _45741;
            float3 _45744;
            float _45747;
            _45747 = 0.0;
            _45744 = float3(0.0);
            _45741 = 0.0;
            _45740 = 0.0;
            float _47219;
            float _47224;
            float3 _47233;
            float _47236;
            for (int _45739 = 0; _45739 < 4; _45747 = _47236, _45744 = _47233, _45741 = _47224, _45740 = _47219, _45739++)
            {
                int2 _16272 = int2(_45739 & 1, _45739 >> 1);
                int2 _16281 = min((_16239 + _16272), int2(_16218 - 1, _16221 - 1));
                int _16288 = (_16281.y * _16218) + _16281.x;
                if (abs(as_type<float>(_1983._m0[_16288] & 4294967040u) - _16249) > _16262)
                {
                    _47236 = _45747;
                    _47233 = _45744;
                    _47224 = _45741;
                    _47219 = _45740;
                    continue;
                }
                float2 _16307 = mix(float2(1.0) - _16243, _16243, float2(_16272));
                float _16313 = fast::max(_16307.x * _16307.y, 0.00999999977648258209228515625);
                float3 _47235;
                float _47238;
                if ((_16481 & 2) != 0)
                {
                    int _16348 = (2 * _16224) + _16288;
                    _47238 = _45747 + (_16313 * as_type<float>(_1983._m0[(3 * _16224) + _16288]));
                    _47235 = _45744 + ((float3(float(_1983._m0[_16348] & 511u), float((_1983._m0[_16348] >> uint(9)) & 511u), float((_1983._m0[_16348] >> uint(18)) & 511u)) * exp2(float(int(_1983._m0[_16348] >> uint(27)) - 24))) * _16313);
                }
                else
                {
                    _47238 = _45747;
                    _47235 = _45744;
                }
                _47236 = _47238;
                _47233 = _47235;
                _47224 = _45741 + (_16313 * float(_1983._m0[_16288] & 255u));
                _47219 = _45740 + _16313;
            }
            if (_45740 < 9.9999997473787516355514526367188e-05)
            {
                _45832 = 1.0;
                _45813 = float3(0.0);
                _45804 = 1.0;
                _45781 = false;
                break;
            }
            _45832 = _45741 / (255.0 * _45740);
            _45813 = _45744 / float3(_45740);
            _45804 = _45747 / _45740;
            _45781 = true;
            break;
        } while(false);
        float3 _45897;
        if (_45781)
        {
            float3 _45865;
            do
            {
                int _16646 = int(_526._m35.w + 0.5);
                float3 _45864;
                if ((_16646 & 1) != 0)
                {
                    _45864 = fast::max(float3(_45832), ((((((_13257 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _45832) + ((_13257 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _45832) + ((_13257 * 2.755199909210205078125) + float3(0.69029998779296875))) * _45832);
                }
                else
                {
                    _45864 = float3(1.0);
                }
                float3 _16620 = _45854 * _45864;
                if ((_16646 & 2) == 0)
                {
                    _45865 = _16620;
                    break;
                }
                _45865 = mix(_16620, _45813 + (_16620 * _45804), float3(_526._m36.y));
                break;
            } while(false);
            _45897 = _45884 + ((_13257 * (_45865 - _45854)) * _44625);
        }
        else
        {
            _45897 = _45884;
        }
        float3 _45896;
        if (_526._m13.w > 0.5)
        {
            float2 _16705 = fast::clamp(floor(gl_FragCoord.xy * _526._m12.xy), float2(0.0), _526._m13.xy - float2(1.0));
            uint _16733 = uint((((fast::clamp(floor((log2(fast::max(dot(_526._m11.xyz, in.m_4086) + _526._m11.w, 9.9999999747524270787835121154785e-07)) * _526._m12.z) + _526._m12.w), 0.0, _526._m13.z - 1.0) * _526._m13.y) + _16705.y) * _526._m13.x) + _16705.x);
            uint _16735 = _16733 >> uint(2);
            uint _16737 = _16733 & 3u;
            uint _16741 = _5535._m0[_16735][_16737] & 65535u;
            uint _16743 = _5535._m0[_16735][_16737] >> uint(16);
            float3 _45898;
            _45898 = _45897;
            float3 _8578;
            spvUnsafeArray<float2, 3> _17307;
            spvUnsafeArray<float2, 3> _17308;
            spvUnsafeArray<float2, 3> _17670;
            spvUnsafeArray<float2, 3> _17671;
            for (uint _45894 = _16741; _45894 < (_16741 + _16743); _45898 = _8578, _45894++)
            {
                uint _16749 = _45894 / 3u;
                uint _16762 = (_5556._m0[_16749 >> uint(2)][_16749 & 3u] >> ((_45894 - (_16749 * 3u)) * 10u)) & 1023u;
                float3 _16779 = _5402._m0[_16762].xyz - in.m_4086;
                float _16782 = dot(_16779, _16779);
                float _16786 = _16782 * _5402._m0[_16762].w;
                float _16791 = fast::clamp(1.0 - (_16786 * _16786), 0.0, 1.0);
                float3 _16796 = _16779 * rsqrt(fast::max(_16782, 9.9999999392252902907785028219223e-09));
                float _16814 = fast::clamp((dot(-_16796, _5443._m0[_16762].xyz) * _5435._m0[_16762].w) + _5443._m0[_16762].w, 0.0, 1.0);
                float3 _16827 = _5435._m0[_16762].xyz * ((((_16791 * _16791) * _16814) * _16814) / fast::max(_16782, 9.9999997473787516355514526367188e-05));
                float3 _46998;
                if (_8284)
                {
                    float _46935;
                    do
                    {
                        uint _16865 = uint(_526._m21.z);
                        if (_16762 < _16865)
                        {
                            float _16887 = _526._m26[_16762].z * fast::max((_526._m15[_16762] * float4(in.m_4086, 1.0)).w, 0.0);
                            float4 _16911 = _526._m15[_16762] * float4((in.m_4086 + (_8279 * (_16887 * _526._m25.x))) + (_16796 * (_16887 * _526._m25.y)), 1.0);
                            float _16913 = _16911.w;
                            if (_16913 <= 0.0)
                            {
                                _46935 = 1.0;
                                break;
                            }
                            float3 _16922 = _16911.xyz / float3(_16913);
                            float _16924 = _16922.x;
                            bool _16925 = _16924 < 0.0;
                            bool _16932;
                            if (!_16925)
                            {
                                _16932 = _16924 > 1.0;
                            }
                            else
                            {
                                _16932 = _16925;
                            }
                            bool _16939;
                            if (!_16932)
                            {
                                _16939 = _16922.y < 0.0;
                            }
                            else
                            {
                                _16939 = _16932;
                            }
                            bool _16946;
                            if (!_16939)
                            {
                                _16946 = _16922.y > 1.0;
                            }
                            else
                            {
                                _16946 = _16939;
                            }
                            bool _16953;
                            if (!_16946)
                            {
                                _16953 = _16922.z > 1.0;
                            }
                            else
                            {
                                _16953 = _16946;
                            }
                            if (_16953)
                            {
                                _46935 = 1.0;
                                break;
                            }
                            float _16959 = _16922.z;
                            float2 _17132 = _526._m26[_16762].xy + (_16922.xy * _526._m23.zw);
                            float2 _17145 = _526._m22.xy * 0.5;
                            float4 _17158 = float4(_526._m26[_16762].xy + _17145, (_526._m26[_16762].xy + _526._m23.zw) - _17145);
                            float _46933;
                            do
                            {
                                int _17175 = int(_526._m25.z);
                                if (_17175 > 0)
                                {
                                    float2 _17209 = _526._m22.xy * _526._m25.w;
                                    float _17211 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _17219 = 1.0 / float(_17175);
                                    float _46931;
                                    float _46932;
                                    float2 _46934;
                                    _46934 = float2(cos(_17211), sin(_17211));
                                    _46932 = 0.0;
                                    _46931 = 0.0;
                                    for (int _46930 = 0; _46930 < _17175; )
                                    {
                                        float _17230 = (float(_46930) + 0.5) * _17219;
                                        float2 _17234 = _46934 * sqrt(_17230);
                                        float _17237 = 1.0 - (0.5 * _17230);
                                        _46934 = float2((_46934.x * (-0.7373688220977783203125)) - (_46934.y * 0.675490319728851318359375), (_46934.x * 0.675490319728851318359375) + (_46934.y * (-0.7373688220977783203125)));
                                        _46932 += _17237;
                                        _46931 += (_17237 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_17132 + (_17234 * _17209), _17158.xy, _17158.zw), _16959).xy, _16959));
                                        _46930++;
                                        continue;
                                    }
                                    _46933 = _46931 / _46932;
                                    break;
                                }
                                float _46929;
                                do
                                {
                                    int _17323 = int(_526._m22.z);
                                    if (_17323 <= 0)
                                    {
                                        float2 _17333 = fast::clamp(_17132, _17158.xy, _17158.zw);
                                        _46929 = spvDepthCast(_546).sample_compare(_546Smplr, float3(_17333, _16959).xy, _16959);
                                        break;
                                    }
                                    float2 _17346 = (_17132 / _526._m22.xy) + float2(0.5);
                                    float2 _17347 = floor(_17346);
                                    float2 _17352 = _17346 - _17347;
                                    float2 _17355 = _17347 - float2(0.5);
                                    bool _17359 = _17323 == 1;
                                    if (_17359)
                                    {
                                        float2 _17362 = _17352 * 2.0;
                                        _17307[0] = float2(3.0) - _17362;
                                        _17307[1] = float2(1.0) + _17362;
                                        _17308[0] = ((float2(2.0) - _17352) / _17307[0]) - float2(1.0);
                                        _17308[1] = (_17352 / _17307[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _17389 = _17352 * 3.0;
                                        _17307[0] = float2(4.0) - _17389;
                                        _17307[1] = float2(7.0);
                                        _17307[2] = float2(1.0) + _17389;
                                        _17308[0] = ((float2(3.0) - (_17352 * 2.0)) / _17307[0]) - float2(2.0);
                                        _17308[1] = (float2(3.0) + _17352) / _17307[1];
                                        _17308[2] = (_17352 / _17307[2]) + float2(2.0);
                                    }
                                    int _47504 = _17359 ? 2 : 3;
                                    int _46919;
                                    float _46922;
                                    _46922 = 0.0;
                                    _46919 = 0;
                                    float _46928;
                                    for (; _46919 < _47504; _46922 = _46928, _46919++)
                                    {
                                        _46928 = _46922;
                                        for (int _46925 = 0; _46925 < _47504; )
                                        {
                                            _46928 += ((_17307[_46925].x * _17307[_46919].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_17355 + float2(_17308[_46925].x, _17308[_46919].y)), _17158.xy, _17158.zw), _16959).xy, _16959));
                                            _46925++;
                                            continue;
                                        }
                                    }
                                    _46929 = _46922 * (_17359 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _46933 = _46929;
                                break;
                            } while(false);
                            _46935 = _46933;
                            break;
                        }
                        uint _16971 = _16762 - _16865;
                        if (_16971 >= uint(_526._m21.w))
                        {
                            _46935 = 1.0;
                            break;
                        }
                        float _16992 = _526._m27[_16971].w * length(in.m_4086 - _526._m27[_16971].xyz);
                        float3 _17010 = ((in.m_4086 + (_8279 * (_16992 * _526._m25.x))) + (_16796 * (_16992 * _526._m25.y))) - _526._m27[_16971].xyz;
                        float3 _17012 = abs(_17010);
                        float _17014 = _17012.x;
                        float _17016 = _17012.y;
                        bool _17017 = _17014 >= _17016;
                        bool _17025;
                        if (_17017)
                        {
                            _17025 = _17014 >= _17012.z;
                        }
                        else
                        {
                            _17025 = _17017;
                        }
                        float _46899;
                        int _46901;
                        if (_17025)
                        {
                            _46901 = (_17010.x > 0.0) ? 0 : 1;
                            _46899 = _17014;
                        }
                        else
                        {
                            float _17037 = _17012.z;
                            bool _17038 = _17016 >= _17037;
                            int _46902;
                            if (_17038)
                            {
                                _46902 = (_17010.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _46902 = (_17010.z > 0.0) ? 4 : 5;
                            }
                            _46901 = _46902;
                            _46899 = _17038 ? _17016 : _17037;
                        }
                        if (_46899 <= 0.0)
                        {
                            _46935 = 1.0;
                            break;
                        }
                        float2 _17075 = float2(dot(_17010, _1517[_46901]), dot(_17010, _1526[_46901])) / float2(_46899 * _526._m24.z);
                        float _17082 = _526._m28[_16971].z + (_526._m28[_16971].w / _46899);
                        if (_17082 > 1.0)
                        {
                            _46935 = 1.0;
                            break;
                        }
                        float2 _17100 = _526._m28[_16971].xy + (float2(float(spvSMod(_46901, 3)), float(_46901 / 3)) * _526._m24.xy);
                        float2 _17495 = _17100 + (float2(0.5 + (0.5 * _17075.x), 0.5 - (0.5 * _17075.y)) * _526._m24.xy);
                        float2 _17508 = _526._m22.xy * 0.5;
                        float4 _17521 = float4(_17100 + _17508, (_17100 + _526._m24.xy) - _17508);
                        float _46917;
                        do
                        {
                            int _17538 = int(_526._m25.z);
                            if (_17538 > 0)
                            {
                                float2 _17572 = _526._m22.xy * _526._m25.w;
                                float _17574 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _17582 = 1.0 / float(_17538);
                                float _46915;
                                float _46916;
                                float2 _46918;
                                _46918 = float2(cos(_17574), sin(_17574));
                                _46916 = 0.0;
                                _46915 = 0.0;
                                for (int _46914 = 0; _46914 < _17538; )
                                {
                                    float _17593 = (float(_46914) + 0.5) * _17582;
                                    float2 _17597 = _46918 * sqrt(_17593);
                                    float _17600 = 1.0 - (0.5 * _17593);
                                    _46918 = float2((_46918.x * (-0.7373688220977783203125)) - (_46918.y * 0.675490319728851318359375), (_46918.x * 0.675490319728851318359375) + (_46918.y * (-0.7373688220977783203125)));
                                    _46916 += _17600;
                                    _46915 += (_17600 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_17495 + (_17597 * _17572), _17521.xy, _17521.zw), _17082).xy, _17082));
                                    _46914++;
                                    continue;
                                }
                                _46917 = _46915 / _46916;
                                break;
                            }
                            float _46913;
                            do
                            {
                                int _17686 = int(_526._m22.z);
                                if (_17686 <= 0)
                                {
                                    _46913 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_17495, _17521.xy, _17521.zw), _17082).xy, _17082);
                                    break;
                                }
                                float2 _17709 = (_17495 / _526._m22.xy) + float2(0.5);
                                float2 _17710 = floor(_17709);
                                float2 _17715 = _17709 - _17710;
                                float2 _17718 = _17710 - float2(0.5);
                                bool _17722 = _17686 == 1;
                                if (_17722)
                                {
                                    float2 _17725 = _17715 * 2.0;
                                    _17670[0] = float2(3.0) - _17725;
                                    _17670[1] = float2(1.0) + _17725;
                                    _17671[0] = ((float2(2.0) - _17715) / _17670[0]) - float2(1.0);
                                    _17671[1] = (_17715 / _17670[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17752 = _17715 * 3.0;
                                    _17670[0] = float2(4.0) - _17752;
                                    _17670[1] = float2(7.0);
                                    _17670[2] = float2(1.0) + _17752;
                                    _17671[0] = ((float2(3.0) - (_17715 * 2.0)) / _17670[0]) - float2(2.0);
                                    _17671[1] = (float2(3.0) + _17715) / _17670[1];
                                    _17671[2] = (_17715 / _17670[2]) + float2(2.0);
                                }
                                int _47507 = _17722 ? 2 : 3;
                                int _46903;
                                float _46906;
                                _46906 = 0.0;
                                _46903 = 0;
                                float _46912;
                                for (; _46903 < _47507; _46906 = _46912, _46903++)
                                {
                                    _46912 = _46906;
                                    for (int _46909 = 0; _46909 < _47507; )
                                    {
                                        _46912 += ((_17670[_46909].x * _17670[_46903].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_17718 + float2(_17671[_46909].x, _17671[_46903].y)), _17521.xy, _17521.zw), _17082).xy, _17082));
                                        _46909++;
                                        continue;
                                    }
                                }
                                _46913 = _46906 * (_17722 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _46917 = _46913;
                            break;
                        } while(false);
                        _46935 = _46917;
                        break;
                    } while(false);
                    _46998 = _16827 * _46935;
                }
                else
                {
                    _46998 = _16827;
                }
                float _8549 = dot(_43357, _16796);
                _8578 = _45898 + (((_13257 * fast::max(_8549, 0.0)) * _46998) + (_46998 * ((powr(fast::max(dot(_43357, fast::normalize(_16796 + _8268)), 0.0), _4730._m1.w) * _4730._m1.z) * step(0.0, _8549))));
            }
            _45896 = _45898;
        }
        else
        {
            _45896 = _45897;
        }
        _46541 = float3(0.0);
        _45900 = _13257;
        _45895 = _45896;
    }
    else
    {
        float4 _44078;
        if (_7936)
        {
            float4 _44062;
            if (_43037.x > 0.0)
            {
                _44062 = _8360.sample(_4393, _43056, gradient2d(_43075.xy, _43075.zw)) * _43037.x;
            }
            else
            {
                _44062 = float4(0.0);
            }
            float4 _44076;
            if (_43037.y > 0.0)
            {
                _44076 = _44062 + (_8360.sample(_4393, _43100, gradient2d(_43120.xy, _43120.zw)) * _43037.y);
            }
            else
            {
                _44076 = _44062;
            }
            float4 _44077;
            if (_43037.z > 0.0)
            {
                _44077 = _44076 + (_8360.sample(_4393, _43147, gradient2d(_43169.xy, _43169.zw)) * _43037.z);
            }
            else
            {
                _44077 = _44076;
            }
            _44078 = _44077;
        }
        else
        {
            _44078 = _8360.sample(_4393, _7932);
        }
        float _8601 = fast::clamp(_4730._m4.x * _44078.z, 0.0, 1.0);
        float _8608 = fast::clamp(_4730._m4.y * _44078.y, 0.04500000178813934326171875, 1.0);
        float _44268;
        float _44269;
        if (_44096 > 0.0)
        {
            _44269 = mix(_8608, fast::max(_44182.x, 0.04500000178813934326171875), _44096);
            _44268 = mix(_8601, _44182.y, _44096);
        }
        else
        {
            _44269 = _8608;
            _44268 = _8601;
        }
        float3 _44570;
        float _44571;
        float _44572;
        do
        {
            if ((_44282 + _44384) <= 0.0)
            {
                _44572 = _44269;
                _44571 = _44268;
                _44570 = _44259;
                break;
            }
            float _17926 = mix(1.0, 0.20000000298023223876953125, (1.0 - _44268) * fast::clamp((_44269 - 0.5) * 2.5, 0.0, 1.0));
            float _17937 = _44269 * mix(1.0, _17926, 0.5 * _44282);
            _44572 = fast::clamp(mix(mix(_17937, fast::min(_17937, 0.300000011920928955078125), _44282 * 0.60000002384185791015625), 0.75, _44384), 0.04500000178813934326171875, 1.0);
            _44571 = mix(_44268, 0.0, _44384);
            _44570 = ((_44259 * mix(1.0, _17926, _44282)) * 1.0) * mix(1.0, 0.85000002384185791015625, _44282);
            break;
        } while(false);
        float3 _45899;
        float3 _46561;
        if (_5649._m1.z > 0.5)
        {
            float2 _18076 = (in.m_7357 - float2(0.5)) * 2.0;
            float _18078 = length(_18076);
            bool _18084 = _18078 > 1.0;
            float2 _45390;
            if (_18084)
            {
                _45390 = _18076 / float2(_18078);
            }
            else
            {
                _45390 = _18076;
            }
            float3 _18583;
            float3 _45391;
            do
            {
                float _18543 = asin(fast::min(length(_45390), 1.0));
                float _18546 = asin(fast::clamp(_5649._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _18550 = fast::min(_18543 / _18546, 1.0);
                float _18554 = 1.0 - (_18550 * _18550);
                float _18566 = precise::atan2(_45390.y, _45390.x + 9.999999717180685365747194737196e-10);
                float _18568 = sin(_18543);
                float _18570 = cos(_18566);
                float _18575 = sin(_18566);
                float _18578 = cos(_18543);
                float3 _18579 = float3(_18568 * _18570, _18568 * _18575, _18578);
                float _18582 = 1.0 + ((0.07999999821186065673828125 * _18554) * _18554);
                _18583 = _18579 * _18582;
                if (_18543 >= _18546)
                {
                    _45391 = _18579;
                    break;
                }
                _45391 = fast::normalize(_18579 + ((float3(_18578 * _18570, _18578 * _18575, -_18568) * (((0.319999992847442626953125 * _18550) * _18554) / _18546)) / float3(_18582)));
                break;
            } while(false);
            float3 _45392;
            if (_18084)
            {
                _45392 = float3(_45391.xy, -_45391.z);
            }
            else
            {
                _45392 = _45391;
            }
            float3 _45395;
            float3 _45396;
            float3 _45397;
            if (dot(in.m_4802.xyz, in.m_4802.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _18120 = fast::normalize(cross(_8279, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _45397 = _8279;
                _45396 = _18120;
                _45395 = cross(_18120, _8279);
            }
            else
            {
                float3 _18126 = fast::normalize(in.m_4802.xyz);
                float3 _18132 = _8279 - (_18126 * _45392.x);
                float _18134 = length(_18132);
                float2 _18142 = _45392.yz / float2(fast::max(length(_45392.yz), 9.9999999747524270787835121154785e-07));
                float3 _45393;
                if (_18134 > 9.9999999747524270787835121154785e-07)
                {
                    _45393 = _18132 / float3(_18134);
                }
                else
                {
                    _45393 = _8279;
                }
                float3 _18156 = cross(_18126, _45393);
                float _18158 = _18142.x;
                float _18162 = _18142.y;
                _45397 = (_45393 * _18162) + (_18156 * _18158);
                _45396 = (_45393 * _18158) - (_18156 * _18162);
                _45395 = _18126;
            }
            float _18188 = 1.08000004291534423828125 - _5649._m6.z;
            bool _18190 = _18078 < 1.0;
            bool _18197;
            if (_18190)
            {
                _18197 = _18583.z > _18188;
            }
            else
            {
                _18197 = _18190;
            }
            float3 _45402;
            float _45406;
            float _45408;
            if (_18197)
            {
                float3 _18202 = refract(-float3(dot(_8268, _45395), dot(_8268, _45396), dot(_8268, _45397)), _45392, 0.7485029697418212890625);
                float _18205 = _18202.z;
                float2 _45401;
                if (_18205 < (-0.001000000047497451305389404296875))
                {
                    _45401 = _18583.xy + (_18202.xy * ((_18188 - _18583.z) / _18205));
                }
                else
                {
                    _45401 = _18076;
                }
                float _18227 = length(_45401);
                float _18228 = smoothstep(_5649._m4.w - 0.0350000001490116119384765625, _5649._m4.w + 0.014999999664723873138427734375, _18227);
                float _18640 = _18227 / _5649._m4.w;
                float _18646 = precise::atan2(_45401.y, _45401.x + 9.999999717180685365747194737196e-10);
                float2 _18651 = float2(cos(_18646), sin(_18646));
                float3 _18658 = float3(_18651 * 26.0, _18640 * 2.2000000476837158203125);
                float3 _18743 = floor(_18658);
                float3 _18746 = _18658 - _18743;
                float3 _18754 = (_18746 * _18746) * (float3(3.0) - (_18746 * 2.0));
                uint3 _18821 = uint3(int3(_18743));
                uint _18834 = (((_18821.x * 1597334677u) ^ (_18821.y * 3812015801u)) ^ (_18821.z * 2798796415u)) * 1597334677u;
                uint3 _18849 = uint3(int3(_18743 + float3(1.0, 0.0, 0.0)));
                uint _18862 = (((_18849.x * 1597334677u) ^ (_18849.y * 3812015801u)) ^ (_18849.z * 2798796415u)) * 1597334677u;
                float _18763 = _18754.x;
                uint3 _18877 = uint3(int3(_18743 + float3(0.0, 1.0, 0.0)));
                uint _18890 = (((_18877.x * 1597334677u) ^ (_18877.y * 3812015801u)) ^ (_18877.z * 2798796415u)) * 1597334677u;
                uint3 _18905 = uint3(int3(_18743 + float3(1.0, 1.0, 0.0)));
                uint _18918 = (((_18905.x * 1597334677u) ^ (_18905.y * 3812015801u)) ^ (_18905.z * 2798796415u)) * 1597334677u;
                float _18779 = _18754.y;
                uint3 _18933 = uint3(int3(_18743 + float3(0.0, 0.0, 1.0)));
                uint _18946 = (((_18933.x * 1597334677u) ^ (_18933.y * 3812015801u)) ^ (_18933.z * 2798796415u)) * 1597334677u;
                uint3 _18961 = uint3(int3(_18743 + float3(1.0, 0.0, 1.0)));
                uint _18974 = (((_18961.x * 1597334677u) ^ (_18961.y * 3812015801u)) ^ (_18961.z * 2798796415u)) * 1597334677u;
                uint3 _18989 = uint3(int3(_18743 + float3(0.0, 1.0, 1.0)));
                uint _19002 = (((_18989.x * 1597334677u) ^ (_18989.y * 3812015801u)) ^ (_18989.z * 2798796415u)) * 1597334677u;
                uint3 _19017 = uint3(int3(_18743 + float3(1.0)));
                uint _19030 = (((_19017.x * 1597334677u) ^ (_19017.y * 3812015801u)) ^ (_19017.z * 2798796415u)) * 1597334677u;
                float3 _18668 = float3(_18651 * 61.0, (_18640 * 4.0) + 7.0);
                float3 _19056 = floor(_18668);
                float3 _19059 = _18668 - _19056;
                float3 _19067 = (_19059 * _19059) * (float3(3.0) - (_19059 * 2.0));
                uint3 _19134 = uint3(int3(_19056));
                uint _19147 = (((_19134.x * 1597334677u) ^ (_19134.y * 3812015801u)) ^ (_19134.z * 2798796415u)) * 1597334677u;
                uint3 _19162 = uint3(int3(_19056 + float3(1.0, 0.0, 0.0)));
                uint _19175 = (((_19162.x * 1597334677u) ^ (_19162.y * 3812015801u)) ^ (_19162.z * 2798796415u)) * 1597334677u;
                float _19076 = _19067.x;
                uint3 _19190 = uint3(int3(_19056 + float3(0.0, 1.0, 0.0)));
                uint _19203 = (((_19190.x * 1597334677u) ^ (_19190.y * 3812015801u)) ^ (_19190.z * 2798796415u)) * 1597334677u;
                uint3 _19218 = uint3(int3(_19056 + float3(1.0, 1.0, 0.0)));
                uint _19231 = (((_19218.x * 1597334677u) ^ (_19218.y * 3812015801u)) ^ (_19218.z * 2798796415u)) * 1597334677u;
                float _19092 = _19067.y;
                uint3 _19246 = uint3(int3(_19056 + float3(0.0, 0.0, 1.0)));
                uint _19259 = (((_19246.x * 1597334677u) ^ (_19246.y * 3812015801u)) ^ (_19246.z * 2798796415u)) * 1597334677u;
                uint3 _19274 = uint3(int3(_19056 + float3(1.0, 0.0, 1.0)));
                uint _19287 = (((_19274.x * 1597334677u) ^ (_19274.y * 3812015801u)) ^ (_19274.z * 2798796415u)) * 1597334677u;
                uint3 _19302 = uint3(int3(_19056 + float3(0.0, 1.0, 1.0)));
                uint _19315 = (((_19302.x * 1597334677u) ^ (_19302.y * 3812015801u)) ^ (_19302.z * 2798796415u)) * 1597334677u;
                uint3 _19330 = uint3(int3(_19056 + float3(1.0)));
                uint _19343 = (((_19330.x * 1597334677u) ^ (_19330.y * 3812015801u)) ^ (_19330.z * 2798796415u)) * 1597334677u;
                float3 _18679 = float3(_18651 * 9.0, (_18640 * 7.0) + 3.0);
                float3 _19369 = floor(_18679);
                float3 _19372 = _18679 - _19369;
                float3 _19380 = (_19372 * _19372) * (float3(3.0) - (_19372 * 2.0));
                uint3 _19447 = uint3(int3(_19369));
                uint _19460 = (((_19447.x * 1597334677u) ^ (_19447.y * 3812015801u)) ^ (_19447.z * 2798796415u)) * 1597334677u;
                uint3 _19475 = uint3(int3(_19369 + float3(1.0, 0.0, 0.0)));
                uint _19488 = (((_19475.x * 1597334677u) ^ (_19475.y * 3812015801u)) ^ (_19475.z * 2798796415u)) * 1597334677u;
                float _19389 = _19380.x;
                uint3 _19503 = uint3(int3(_19369 + float3(0.0, 1.0, 0.0)));
                uint _19516 = (((_19503.x * 1597334677u) ^ (_19503.y * 3812015801u)) ^ (_19503.z * 2798796415u)) * 1597334677u;
                uint3 _19531 = uint3(int3(_19369 + float3(1.0, 1.0, 0.0)));
                uint _19544 = (((_19531.x * 1597334677u) ^ (_19531.y * 3812015801u)) ^ (_19531.z * 2798796415u)) * 1597334677u;
                float _19405 = _19380.y;
                uint3 _19559 = uint3(int3(_19369 + float3(0.0, 0.0, 1.0)));
                uint _19572 = (((_19559.x * 1597334677u) ^ (_19559.y * 3812015801u)) ^ (_19559.z * 2798796415u)) * 1597334677u;
                uint3 _19587 = uint3(int3(_19369 + float3(1.0, 0.0, 1.0)));
                uint _19600 = (((_19587.x * 1597334677u) ^ (_19587.y * 3812015801u)) ^ (_19587.z * 2798796415u)) * 1597334677u;
                uint3 _19615 = uint3(int3(_19369 + float3(0.0, 1.0, 1.0)));
                uint _19628 = (((_19615.x * 1597334677u) ^ (_19615.y * 3812015801u)) ^ (_19615.z * 2798796415u)) * 1597334677u;
                uint3 _19643 = uint3(int3(_19369 + float3(1.0)));
                uint _19656 = (((_19643.x * 1597334677u) ^ (_19643.y * 3812015801u)) ^ (_19643.z * 2798796415u)) * 1597334677u;
                float _18683 = 1.10000002384185791015625 * ((mix(mix(mix(float((_18834 ^ (_18834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18862 ^ (_18862 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18763), mix(float((_18890 ^ (_18890 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18918 ^ (_18918 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18763), _18779), mix(mix(float((_18946 ^ (_18946 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18974 ^ (_18974 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18763), mix(float((_19002 ^ (_19002 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19030 ^ (_19030 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18763), _18779), _18754.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_19147 ^ (_19147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19175 ^ (_19175 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19076), mix(float((_19203 ^ (_19203 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19231 ^ (_19231 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19076), _19092), mix(mix(float((_19259 ^ (_19259 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19287 ^ (_19287 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19076), mix(float((_19315 ^ (_19315 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19343 ^ (_19343 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19076), _19092), _19067.z) * 0.3499999940395355224609375));
                float3 _18706 = mix((_5649._m4.xyz * (0.449999988079071044921875 + _18683)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_19460 ^ (_19460 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19488 ^ (_19488 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19389), mix(float((_19516 ^ (_19516 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19544 ^ (_19544 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19389), _19405), mix(mix(float((_19572 ^ (_19572 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19600 ^ (_19600 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19389), mix(float((_19628 ^ (_19628 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19656 ^ (_19656 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19389), _19405), _19380.z))), (_5649._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_18640 - (_5649._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _19686 = _18076 / float2(fast::max(_18078, 9.9999997473787516355514526367188e-05));
                float3 _19694 = float3(_19686 * 6.0, (_18078 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _19755 = floor(_19694);
                float3 _19758 = _19694 - _19755;
                float3 _19766 = (_19758 * _19758) * (float3(3.0) - (_19758 * 2.0));
                uint3 _19833 = uint3(int3(_19755));
                uint _19846 = (((_19833.x * 1597334677u) ^ (_19833.y * 3812015801u)) ^ (_19833.z * 2798796415u)) * 1597334677u;
                uint3 _19861 = uint3(int3(_19755 + float3(1.0, 0.0, 0.0)));
                uint _19874 = (((_19861.x * 1597334677u) ^ (_19861.y * 3812015801u)) ^ (_19861.z * 2798796415u)) * 1597334677u;
                float _19775 = _19766.x;
                uint3 _19889 = uint3(int3(_19755 + float3(0.0, 1.0, 0.0)));
                uint _19902 = (((_19889.x * 1597334677u) ^ (_19889.y * 3812015801u)) ^ (_19889.z * 2798796415u)) * 1597334677u;
                uint3 _19917 = uint3(int3(_19755 + float3(1.0, 1.0, 0.0)));
                uint _19930 = (((_19917.x * 1597334677u) ^ (_19917.y * 3812015801u)) ^ (_19917.z * 2798796415u)) * 1597334677u;
                float _19791 = _19766.y;
                uint3 _19945 = uint3(int3(_19755 + float3(0.0, 0.0, 1.0)));
                uint _19958 = (((_19945.x * 1597334677u) ^ (_19945.y * 3812015801u)) ^ (_19945.z * 2798796415u)) * 1597334677u;
                uint3 _19973 = uint3(int3(_19755 + float3(1.0, 0.0, 1.0)));
                uint _19986 = (((_19973.x * 1597334677u) ^ (_19973.y * 3812015801u)) ^ (_19973.z * 2798796415u)) * 1597334677u;
                uint3 _20001 = uint3(int3(_19755 + float3(0.0, 1.0, 1.0)));
                uint _20014 = (((_20001.x * 1597334677u) ^ (_20001.y * 3812015801u)) ^ (_20001.z * 2798796415u)) * 1597334677u;
                uint3 _20029 = uint3(int3(_19755 + float3(1.0)));
                uint _20042 = (((_20029.x * 1597334677u) ^ (_20029.y * 3812015801u)) ^ (_20029.z * 2798796415u)) * 1597334677u;
                float3 _19703 = float3(_19686 * 15.0, (_18078 * 5.0) + 9.30000019073486328125);
                float3 _20068 = floor(_19703);
                float3 _20071 = _19703 - _20068;
                float3 _20079 = (_20071 * _20071) * (float3(3.0) - (_20071 * 2.0));
                uint3 _20146 = uint3(int3(_20068));
                uint _20159 = (((_20146.x * 1597334677u) ^ (_20146.y * 3812015801u)) ^ (_20146.z * 2798796415u)) * 1597334677u;
                uint3 _20174 = uint3(int3(_20068 + float3(1.0, 0.0, 0.0)));
                uint _20187 = (((_20174.x * 1597334677u) ^ (_20174.y * 3812015801u)) ^ (_20174.z * 2798796415u)) * 1597334677u;
                float _20088 = _20079.x;
                uint3 _20202 = uint3(int3(_20068 + float3(0.0, 1.0, 0.0)));
                uint _20215 = (((_20202.x * 1597334677u) ^ (_20202.y * 3812015801u)) ^ (_20202.z * 2798796415u)) * 1597334677u;
                uint3 _20230 = uint3(int3(_20068 + float3(1.0, 1.0, 0.0)));
                uint _20243 = (((_20230.x * 1597334677u) ^ (_20230.y * 3812015801u)) ^ (_20230.z * 2798796415u)) * 1597334677u;
                float _20104 = _20079.y;
                uint3 _20258 = uint3(int3(_20068 + float3(0.0, 0.0, 1.0)));
                uint _20271 = (((_20258.x * 1597334677u) ^ (_20258.y * 3812015801u)) ^ (_20258.z * 2798796415u)) * 1597334677u;
                uint3 _20286 = uint3(int3(_20068 + float3(1.0, 0.0, 1.0)));
                uint _20299 = (((_20286.x * 1597334677u) ^ (_20286.y * 3812015801u)) ^ (_20286.z * 2798796415u)) * 1597334677u;
                uint3 _20314 = uint3(int3(_20068 + float3(0.0, 1.0, 1.0)));
                uint _20327 = (((_20314.x * 1597334677u) ^ (_20314.y * 3812015801u)) ^ (_20314.z * 2798796415u)) * 1597334677u;
                uint3 _20342 = uint3(int3(_20068 + float3(1.0)));
                uint _20355 = (((_20342.x * 1597334677u) ^ (_20342.y * 3812015801u)) ^ (_20342.z * 2798796415u)) * 1597334677u;
                float _19720 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_20159 ^ (_20159 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20187 ^ (_20187 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20088), mix(float((_20215 ^ (_20215 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20243 ^ (_20243 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20088), _20104), mix(mix(float((_20271 ^ (_20271 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20299 ^ (_20299 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20088), mix(float((_20327 ^ (_20327 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20355 ^ (_20355 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20088), _20104), _20079.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _18078);
                float _19729 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_19846 ^ (_19846 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19874 ^ (_19874 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19775), mix(float((_19902 ^ (_19902 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19930 ^ (_19930 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19775), _19791), mix(mix(float((_19958 ^ (_19958 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19986 ^ (_19986 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19775), mix(float((_20014 ^ (_20014 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20042 ^ (_20042 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _19775), _19791), _19766.z)) - 1.0), 24.0) + _19720) * smoothstep(_5649._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _18078);
                _45408 = _18228;
                _45406 = 1.0 - _18228;
                _45402 = mix(mix(float3(0.0040000001899898052215576171875), _18706 * (1.0 - ((_5649._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _18640))), float3(smoothstep(_5649._m5.w - 0.02500000037252902984619140625, _5649._m5.w + 0.02500000037252902984619140625, _18640))), mix(_5649._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _18078))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_19729 * _5649._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _5649._m6.x)), float3(_18228));
            }
            else
            {
                float2 _20385 = _18076 / float2(fast::max(_18078, 9.9999997473787516355514526367188e-05));
                float3 _20393 = float3(_20385 * 6.0, (_18078 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _20454 = floor(_20393);
                float3 _20457 = _20393 - _20454;
                float3 _20465 = (_20457 * _20457) * (float3(3.0) - (_20457 * 2.0));
                uint3 _20532 = uint3(int3(_20454));
                uint _20545 = (((_20532.x * 1597334677u) ^ (_20532.y * 3812015801u)) ^ (_20532.z * 2798796415u)) * 1597334677u;
                uint3 _20560 = uint3(int3(_20454 + float3(1.0, 0.0, 0.0)));
                uint _20573 = (((_20560.x * 1597334677u) ^ (_20560.y * 3812015801u)) ^ (_20560.z * 2798796415u)) * 1597334677u;
                float _20474 = _20465.x;
                uint3 _20588 = uint3(int3(_20454 + float3(0.0, 1.0, 0.0)));
                uint _20601 = (((_20588.x * 1597334677u) ^ (_20588.y * 3812015801u)) ^ (_20588.z * 2798796415u)) * 1597334677u;
                uint3 _20616 = uint3(int3(_20454 + float3(1.0, 1.0, 0.0)));
                uint _20629 = (((_20616.x * 1597334677u) ^ (_20616.y * 3812015801u)) ^ (_20616.z * 2798796415u)) * 1597334677u;
                float _20490 = _20465.y;
                uint3 _20644 = uint3(int3(_20454 + float3(0.0, 0.0, 1.0)));
                uint _20657 = (((_20644.x * 1597334677u) ^ (_20644.y * 3812015801u)) ^ (_20644.z * 2798796415u)) * 1597334677u;
                uint3 _20672 = uint3(int3(_20454 + float3(1.0, 0.0, 1.0)));
                uint _20685 = (((_20672.x * 1597334677u) ^ (_20672.y * 3812015801u)) ^ (_20672.z * 2798796415u)) * 1597334677u;
                uint3 _20700 = uint3(int3(_20454 + float3(0.0, 1.0, 1.0)));
                uint _20713 = (((_20700.x * 1597334677u) ^ (_20700.y * 3812015801u)) ^ (_20700.z * 2798796415u)) * 1597334677u;
                uint3 _20728 = uint3(int3(_20454 + float3(1.0)));
                uint _20741 = (((_20728.x * 1597334677u) ^ (_20728.y * 3812015801u)) ^ (_20728.z * 2798796415u)) * 1597334677u;
                float3 _20402 = float3(_20385 * 15.0, (_18078 * 5.0) + 9.30000019073486328125);
                float3 _20767 = floor(_20402);
                float3 _20770 = _20402 - _20767;
                float3 _20778 = (_20770 * _20770) * (float3(3.0) - (_20770 * 2.0));
                uint3 _20845 = uint3(int3(_20767));
                uint _20858 = (((_20845.x * 1597334677u) ^ (_20845.y * 3812015801u)) ^ (_20845.z * 2798796415u)) * 1597334677u;
                uint3 _20873 = uint3(int3(_20767 + float3(1.0, 0.0, 0.0)));
                uint _20886 = (((_20873.x * 1597334677u) ^ (_20873.y * 3812015801u)) ^ (_20873.z * 2798796415u)) * 1597334677u;
                float _20787 = _20778.x;
                uint3 _20901 = uint3(int3(_20767 + float3(0.0, 1.0, 0.0)));
                uint _20914 = (((_20901.x * 1597334677u) ^ (_20901.y * 3812015801u)) ^ (_20901.z * 2798796415u)) * 1597334677u;
                uint3 _20929 = uint3(int3(_20767 + float3(1.0, 1.0, 0.0)));
                uint _20942 = (((_20929.x * 1597334677u) ^ (_20929.y * 3812015801u)) ^ (_20929.z * 2798796415u)) * 1597334677u;
                float _20803 = _20778.y;
                uint3 _20957 = uint3(int3(_20767 + float3(0.0, 0.0, 1.0)));
                uint _20970 = (((_20957.x * 1597334677u) ^ (_20957.y * 3812015801u)) ^ (_20957.z * 2798796415u)) * 1597334677u;
                uint3 _20985 = uint3(int3(_20767 + float3(1.0, 0.0, 1.0)));
                uint _20998 = (((_20985.x * 1597334677u) ^ (_20985.y * 3812015801u)) ^ (_20985.z * 2798796415u)) * 1597334677u;
                uint3 _21013 = uint3(int3(_20767 + float3(0.0, 1.0, 1.0)));
                uint _21026 = (((_21013.x * 1597334677u) ^ (_21013.y * 3812015801u)) ^ (_21013.z * 2798796415u)) * 1597334677u;
                uint3 _21041 = uint3(int3(_20767 + float3(1.0)));
                uint _21054 = (((_21041.x * 1597334677u) ^ (_21041.y * 3812015801u)) ^ (_21041.z * 2798796415u)) * 1597334677u;
                float _20419 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_20858 ^ (_20858 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20886 ^ (_20886 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20787), mix(float((_20914 ^ (_20914 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20942 ^ (_20942 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20787), _20803), mix(mix(float((_20970 ^ (_20970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20998 ^ (_20998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20787), mix(float((_21026 ^ (_21026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_21054 ^ (_21054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20787), _20803), _20778.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _18078);
                float _20428 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_20545 ^ (_20545 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20573 ^ (_20573 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20474), mix(float((_20601 ^ (_20601 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20629 ^ (_20629 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20474), _20490), mix(mix(float((_20657 ^ (_20657 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20685 ^ (_20685 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20474), mix(float((_20713 ^ (_20713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_20741 ^ (_20741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _20474), _20490), _20465.z)) - 1.0), 24.0) + _20419) * smoothstep(_5649._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _18078);
                _45408 = 1.0;
                _45406 = 0.0;
                _45402 = mix(_5649._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _18078))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_20428 * _5649._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_5649._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_5649._m4.w, _5649._m4.w + 0.070000000298023223876953125, _18078))));
            }
            float _18288 = _18076.y;
            float _18303 = _18084 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_18076.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _18288)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_18288))));
            float _18305 = mix(1.0, _18303, 0.60000002384185791015625);
            float _18308 = dot(_8279, _8261);
            float3 _18342 = mix(_8279, _45397, float3(_45406));
            float3 _18346 = reflect(-_8268, _8279);
            bool _21079 = _526._m29.x > 0.5;
            float3 _45426;
            float3 _45436;
            if (_21079)
            {
                float _21166 = _18342.x;
                float _21171 = _18342.z;
                float _21173 = (_526._m29.z * _21166) - (_526._m29.w * _21171);
                float _21175 = _18342.y;
                float _21186 = (_526._m29.w * _21166) + (_526._m29.z * _21171);
                float _21204 = 1.09254801273345947265625 * _21173;
                spvUnsafeArray<float, 9> _40358 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _21175, 0.48860299587249755859375 * _21186, 0.48860299587249755859375 * _21173, _21204 * _21175, (1.09254801273345947265625 * _21175) * _21186, 0.3153919875621795654296875 * (((3.0 * _21186) * _21186) - 1.0), _21204 * _21186, 0.546274006366729736328125 * ((_21173 * _21173) - (_21175 * _21175)) });
                spvUnsafeArray<float, 9> _21118 = _40358;
                float3 _45411;
                _45411 = float3(0.0);
                for (int _45410 = 0; _45410 < 9; )
                {
                    _45411 += (_4391.read(uint2((int2(496, 256) + int2(_45410, 0))), 0).xyz * _21118[_45410]);
                    _45410++;
                    continue;
                }
                float _21299 = _18346.x;
                float _21304 = _18346.z;
                float2 _21336 = float2((precise::atan2((_526._m29.z * _21299) - (_526._m29.w * _21304), -((_526._m29.w * _21299) + (_526._m29.z * _21304))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_18346.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _21357 = (_21336 * float2(512.0, 256.0)) - float2(0.5);
                float2 _21359 = floor(_21357);
                float2 _21362 = _21357 - _21359;
                int _21365 = int(_21359.x);
                int _21368 = int(_21359.y);
                int _45412;
                if (_21365 < 0)
                {
                    _45412 = _21365 + 512;
                }
                else
                {
                    _45412 = _21365;
                }
                int _45413;
                if (_45412 >= 512)
                {
                    _45413 = _45412 - 512;
                }
                else
                {
                    _45413 = _45412;
                }
                int _21388 = _45413 + 1;
                int _47499 = (_21388 == 512) ? 0 : _21388;
                int _21403 = min((_21368 + 1), 255);
                int _21405 = max(_21368, 0);
                float3 _21458 = float3(_21362.x);
                float2 _21490 = (_21336 * float2(256.0, 128.0)) - float2(0.5);
                float2 _21492 = floor(_21490);
                float2 _21495 = _21490 - _21492;
                int _21498 = int(_21492.x);
                int _21501 = int(_21492.y);
                int _45419;
                if (_21498 < 0)
                {
                    _45419 = _21498 + 256;
                }
                else
                {
                    _45419 = _21498;
                }
                int _45420;
                if (_45419 >= 256)
                {
                    _45420 = _45419 - 256;
                }
                else
                {
                    _45420 = _45419;
                }
                int _21521 = _45420 + 1;
                int _47500 = (_21521 == 256) ? 0 : _21521;
                int _21536 = min((_21501 + 1), 127);
                int _21538 = max(_21501, 0);
                float3 _21591 = float3(_21495.x);
                _45436 = mix(mix(mix(_4391.read(uint2(int2(_45413, _21405)), 0).xyz, _4391.read(uint2(int2(_47499, _21405)), 0).xyz, _21458), mix(_4391.read(uint2(int2(_45413, _21403)), 0).xyz, _4391.read(uint2(int2(_47499, _21403)), 0).xyz, _21458), float3(_21362.y)), mix(mix(_4391.read(uint2((int2(0, 256) + int2(_45420, _21538))), 0).xyz, _4391.read(uint2((int2(0, 256) + int2(_47500, _21538))), 0).xyz, _21591), mix(_4391.read(uint2((int2(0, 256) + int2(_45420, _21536))), 0).xyz, _4391.read(uint2((int2(0, 256) + int2(_47500, _21536))), 0).xyz, _21591), float3(_21495.y)), float3(0.3499999940395355224609375)) * _526._m29.y;
                _45426 = fast::max(_45411, float3(0.0)) * _526._m29.y;
            }
            else
            {
                float3 _21619 = mix(_526._m9.xyz, _526._m8.xyz, float3((_18342.y * 0.5) + 0.5)) * _526._m8.w;
                _45436 = mix(mix(_526._m9.xyz, _526._m8.xyz, float3((_18346.y * 0.5) + 0.5)) * _526._m8.w, _21619, float3(0.070000000298023223876953125));
                _45426 = _21619;
            }
            float3 _45527;
            if (_526._m34.y > 0.5)
            {
                int _21756 = int(_526._m34.y);
                int _21759 = int(_526._m34.x);
                float3 _45434;
                _45434 = _45426;
                float3 _47186;
                for (int _45433 = 0; _45433 < _21756; _45434 = _47186, _45433++)
                {
                    int _21771 = 8 * (_21759 + _45433);
                    float4 _21980 = as_type<float4>(_2511._m0[_21771 + 3]);
                    float4 _22024 = as_type<float4>(_2511._m0[_21771]);
                    float4 _22030 = as_type<float4>(_2511._m0[_21771 + 1]);
                    float4 _22036 = as_type<float4>(_2511._m0[_21771 + 2]);
                    float3 _21998 = _22024.xyz;
                    float _22002 = _22024.w;
                    float3 _22005 = _22030.xyz;
                    float _22009 = _22030.w;
                    float3 _22012 = _22036.xyz;
                    float _22016 = _22036.w;
                    float3 _22018 = float3(dot(_21998, in.m_4086) + _22002, dot(_22005, in.m_4086) + _22009, dot(_22012, in.m_4086) + _22016);
                    float3 _21780 = _21980.xyz;
                    float _21782 = _21980.w;
                    float _45718;
                    do
                    {
                        float3 _22048 = _21780 - abs(_22018);
                        float _22056 = fast::min(_22048.x, fast::min(_22048.y, _22048.z));
                        if (_22056 <= 0.0)
                        {
                            _45718 = 0.0;
                            break;
                        }
                        if (_21782 <= 0.0)
                        {
                            _45718 = 1.0;
                            break;
                        }
                        float _22068 = fast::min(_22056 / _21782, 1.0);
                        _45718 = (_22068 * _22068) * (3.0 - (2.0 * _22068));
                        break;
                    } while(false);
                    if (_45718 <= 0.0)
                    {
                        _47186 = _45434;
                        continue;
                    }
                    float3 _21791 = as_type<float4>(_2511._m0[_21771 + 4]).xyz;
                    float4 _22089 = as_type<float4>(_2511._m0[_21771 + 5]);
                    int _22095 = int(((device uint*)&_2511._m0[_21771 + 6])[0u]);
                    float _22105 = dot(_21998, _18342);
                    float _22111 = dot(_22005, _18342);
                    float _22117 = dot(_22012, _18342);
                    float3 _22118 = float3(_22105, _22111, _22117);
                    float3 _21811 = (in.m_4086 + (_18342 * _22089.x)) + (_8268 * _22089.y);
                    float3 _21830 = fast::clamp((((float3(dot(_21998, _21811) + _22002, dot(_22005, _21811) + _22009, dot(_22012, _21811) + _22016) + _21780) / fast::max(_21780 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _21791) - float3(0.5), float3(0.0), _21791 - float3(1.0));
                    int3 _21832 = int3(_21791);
                    int3 _21839 = min(int3(_21830), max((_21832 - int3(2)), int3(0)));
                    float3 _21843 = _21830 - float3(_21839);
                    float _22198 = 0.48860299587249755859375 * _22111;
                    float _22201 = 0.48860299587249755859375 * _22117;
                    float _22204 = 0.48860299587249755859375 * _22105;
                    float _22209 = 1.09254801273345947265625 * _22105;
                    float _22212 = _22209 * _22111;
                    float _22218 = (1.09254801273345947265625 * _22111) * _22117;
                    float _22226 = 0.3153919875621795654296875 * (((3.0 * _22117) * _22117) - 1.0);
                    float _22232 = _22209 * _22117;
                    float _22246 = 0.546274006366729736328125 * ((_22105 * _22105) - (_22111 * _22111));
                    int3 _22265 = _21832 - int3(1);
                    int3 _22266 = min(_21839, _22265);
                    int _22271 = _21832.x;
                    int _22275 = _21832.y;
                    int _22283 = _22095 + ((_22266.x + (_22271 * (_22266.y + (_22275 * _22266.z)))) * 4);
                    float3 _22286 = float3(1.0) - _21843;
                    float3 _22304 = (((((float3(_22266) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _22314 = dot(_22304 * rsqrt(fast::max(dot(_22304, _22304), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    float _22317 = _22286.x;
                    float _22319 = _22286.y;
                    float _22320 = _22317 * _22319;
                    float _22322 = _22286.z;
                    int _22346 = _22283 + 3;
                    float _22332 = ((_22320 * _22322) * ((0.25 * (_22314 * _22314)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_22346])[1u])).y > 0.5);
                    int _22376 = _22283 + 1;
                    int _22380 = _22283 + 2;
                    float2 _22392 = float2(as_type<half2>(_2511._m0[_22283].y));
                    float2 _22401 = float2(as_type<half2>(_2511._m0[_22376].x));
                    float2 _22410 = float2(as_type<half2>(_2511._m0[_22376].w));
                    float2 _22419 = float2(as_type<half2>(_2511._m0[_22380].z));
                    float3 _22507 = (((((((float3(float2(as_type<half2>(_2511._m0[_22283].x)), _22392.x) * 0.2820949852466583251953125) + (float3(_22392.y, float2(as_type<half2>(_2511._m0[_22283].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_22283].w)), _22401.x) * _22201)) + (float3(_22401.y, float2(as_type<half2>(_2511._m0[_22376].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_22376].z)), _22410.x) * _22212)) + (float3(_22410.y, float2(as_type<half2>(_2511._m0[_22380].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_22380].y)), _22419.x) * _22226)) + (float3(_22419.y, float2(as_type<half2>(_2511._m0[_22380].w))) * _22232);
                    int3 _22535 = min((_21839 + int3(1, 0, 0)), _22265);
                    int _22552 = _22095 + ((_22535.x + (_22271 * (_22535.y + (_22275 * _22535.z)))) * 4);
                    float3 _22573 = (((((float3(_22535) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _22583 = dot(_22573 * rsqrt(fast::max(dot(_22573, _22573), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    float _22586 = _21843.x;
                    float _22589 = _22586 * _22319;
                    int _22615 = _22552 + 3;
                    float _22601 = ((_22589 * _22322) * ((0.25 * (_22583 * _22583)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_22615])[1u])).y > 0.5);
                    int _22645 = _22552 + 1;
                    int _22649 = _22552 + 2;
                    float2 _22661 = float2(as_type<half2>(_2511._m0[_22552].y));
                    float2 _22670 = float2(as_type<half2>(_2511._m0[_22645].x));
                    float2 _22679 = float2(as_type<half2>(_2511._m0[_22645].w));
                    float2 _22688 = float2(as_type<half2>(_2511._m0[_22649].z));
                    float3 _22776 = (((((((float3(float2(as_type<half2>(_2511._m0[_22552].x)), _22661.x) * 0.2820949852466583251953125) + (float3(_22661.y, float2(as_type<half2>(_2511._m0[_22552].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_22552].w)), _22670.x) * _22201)) + (float3(_22670.y, float2(as_type<half2>(_2511._m0[_22645].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_22645].z)), _22679.x) * _22212)) + (float3(_22679.y, float2(as_type<half2>(_2511._m0[_22649].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_22649].y)), _22688.x) * _22226)) + (float3(_22688.y, float2(as_type<half2>(_2511._m0[_22649].w))) * _22232);
                    int3 _22804 = min((_21839 + int3(0, 1, 0)), _22265);
                    int _22821 = _22095 + ((_22804.x + (_22271 * (_22804.y + (_22275 * _22804.z)))) * 4);
                    float3 _22842 = (((((float3(_22804) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _22852 = dot(_22842 * rsqrt(fast::max(dot(_22842, _22842), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    float _22857 = _21843.y;
                    float _22858 = _22317 * _22857;
                    int _22884 = _22821 + 3;
                    float _22870 = ((_22858 * _22322) * ((0.25 * (_22852 * _22852)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_22884])[1u])).y > 0.5);
                    int _22914 = _22821 + 1;
                    int _22918 = _22821 + 2;
                    float2 _22930 = float2(as_type<half2>(_2511._m0[_22821].y));
                    float2 _22939 = float2(as_type<half2>(_2511._m0[_22914].x));
                    float2 _22948 = float2(as_type<half2>(_2511._m0[_22914].w));
                    float2 _22957 = float2(as_type<half2>(_2511._m0[_22918].z));
                    float3 _23045 = (((((((float3(float2(as_type<half2>(_2511._m0[_22821].x)), _22930.x) * 0.2820949852466583251953125) + (float3(_22930.y, float2(as_type<half2>(_2511._m0[_22821].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_22821].w)), _22939.x) * _22201)) + (float3(_22939.y, float2(as_type<half2>(_2511._m0[_22914].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_22914].z)), _22948.x) * _22212)) + (float3(_22948.y, float2(as_type<half2>(_2511._m0[_22918].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_22918].y)), _22957.x) * _22226)) + (float3(_22957.y, float2(as_type<half2>(_2511._m0[_22918].w))) * _22232);
                    int3 _23073 = min((_21839 + int3(1, 1, 0)), _22265);
                    int _23090 = _22095 + ((_23073.x + (_22271 * (_23073.y + (_22275 * _23073.z)))) * 4);
                    float3 _23111 = (((((float3(_23073) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _23121 = dot(_23111 * rsqrt(fast::max(dot(_23111, _23111), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    float _23127 = _22586 * _22857;
                    int _23153 = _23090 + 3;
                    float _23139 = ((_23127 * _22322) * ((0.25 * (_23121 * _23121)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_23153])[1u])).y > 0.5);
                    int _23183 = _23090 + 1;
                    int _23187 = _23090 + 2;
                    float2 _23199 = float2(as_type<half2>(_2511._m0[_23090].y));
                    float2 _23208 = float2(as_type<half2>(_2511._m0[_23183].x));
                    float2 _23217 = float2(as_type<half2>(_2511._m0[_23183].w));
                    float2 _23226 = float2(as_type<half2>(_2511._m0[_23187].z));
                    float3 _23314 = (((((((float3(float2(as_type<half2>(_2511._m0[_23090].x)), _23199.x) * 0.2820949852466583251953125) + (float3(_23199.y, float2(as_type<half2>(_2511._m0[_23090].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_23090].w)), _23208.x) * _22201)) + (float3(_23208.y, float2(as_type<half2>(_2511._m0[_23183].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_23183].z)), _23217.x) * _22212)) + (float3(_23217.y, float2(as_type<half2>(_2511._m0[_23187].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_23187].y)), _23226.x) * _22226)) + (float3(_23226.y, float2(as_type<half2>(_2511._m0[_23187].w))) * _22232);
                    int3 _23342 = min((_21839 + int3(0, 0, 1)), _22265);
                    int _23359 = _22095 + ((_23342.x + (_22271 * (_23342.y + (_22275 * _23342.z)))) * 4);
                    float3 _23380 = (((((float3(_23342) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _23390 = dot(_23380 * rsqrt(fast::max(dot(_23380, _23380), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    float _23398 = _21843.z;
                    int _23422 = _23359 + 3;
                    float _23408 = ((_22320 * _23398) * ((0.25 * (_23390 * _23390)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_23422])[1u])).y > 0.5);
                    int _23452 = _23359 + 1;
                    int _23456 = _23359 + 2;
                    float2 _23468 = float2(as_type<half2>(_2511._m0[_23359].y));
                    float2 _23477 = float2(as_type<half2>(_2511._m0[_23452].x));
                    float2 _23486 = float2(as_type<half2>(_2511._m0[_23452].w));
                    float2 _23495 = float2(as_type<half2>(_2511._m0[_23456].z));
                    float3 _23583 = (((((((float3(float2(as_type<half2>(_2511._m0[_23359].x)), _23468.x) * 0.2820949852466583251953125) + (float3(_23468.y, float2(as_type<half2>(_2511._m0[_23359].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_23359].w)), _23477.x) * _22201)) + (float3(_23477.y, float2(as_type<half2>(_2511._m0[_23452].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_23452].z)), _23486.x) * _22212)) + (float3(_23486.y, float2(as_type<half2>(_2511._m0[_23456].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_23456].y)), _23495.x) * _22226)) + (float3(_23495.y, float2(as_type<half2>(_2511._m0[_23456].w))) * _22232);
                    float4 _21910 = (((float4((_22507 + (float3(float2(as_type<half2>(_2511._m0[_22346].x)), float2(as_type<half2>(_2511._m0[_22346].y)).x) * _22246)) * _22332, _22332) + float4((_22776 + (float3(float2(as_type<half2>(_2511._m0[_22615].x)), float2(as_type<half2>(_2511._m0[_22615].y)).x) * _22246)) * _22601, _22601)) + float4((_23045 + (float3(float2(as_type<half2>(_2511._m0[_22884].x)), float2(as_type<half2>(_2511._m0[_22884].y)).x) * _22246)) * _22870, _22870)) + float4((_23314 + (float3(float2(as_type<half2>(_2511._m0[_23153].x)), float2(as_type<half2>(_2511._m0[_23153].y)).x) * _22246)) * _23139, _23139)) + float4((_23583 + (float3(float2(as_type<half2>(_2511._m0[_23422].x)), float2(as_type<half2>(_2511._m0[_23422].y)).x) * _22246)) * _23408, _23408);
                    int3 _23611 = min((_21839 + int3(1, 0, 1)), _22265);
                    int _23628 = _22095 + ((_23611.x + (_22271 * (_23611.y + (_22275 * _23611.z)))) * 4);
                    float3 _23649 = (((((float3(_23611) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _23659 = dot(_23649 * rsqrt(fast::max(dot(_23649, _23649), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    int _23691 = _23628 + 3;
                    float _23677 = ((_22589 * _23398) * ((0.25 * (_23659 * _23659)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_23691])[1u])).y > 0.5);
                    int _23721 = _23628 + 1;
                    int _23725 = _23628 + 2;
                    float2 _23737 = float2(as_type<half2>(_2511._m0[_23628].y));
                    float2 _23746 = float2(as_type<half2>(_2511._m0[_23721].x));
                    float2 _23755 = float2(as_type<half2>(_2511._m0[_23721].w));
                    float2 _23764 = float2(as_type<half2>(_2511._m0[_23725].z));
                    float3 _23852 = (((((((float3(float2(as_type<half2>(_2511._m0[_23628].x)), _23737.x) * 0.2820949852466583251953125) + (float3(_23737.y, float2(as_type<half2>(_2511._m0[_23628].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_23628].w)), _23746.x) * _22201)) + (float3(_23746.y, float2(as_type<half2>(_2511._m0[_23721].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_23721].z)), _23755.x) * _22212)) + (float3(_23755.y, float2(as_type<half2>(_2511._m0[_23725].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_23725].y)), _23764.x) * _22226)) + (float3(_23764.y, float2(as_type<half2>(_2511._m0[_23725].w))) * _22232);
                    int3 _23880 = min((_21839 + int3(0, 1, 1)), _22265);
                    int _23897 = _22095 + ((_23880.x + (_22271 * (_23880.y + (_22275 * _23880.z)))) * 4);
                    float3 _23918 = (((((float3(_23880) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _23928 = dot(_23918 * rsqrt(fast::max(dot(_23918, _23918), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    int _23960 = _23897 + 3;
                    float _23946 = ((_22858 * _23398) * ((0.25 * (_23928 * _23928)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_23960])[1u])).y > 0.5);
                    int _23990 = _23897 + 1;
                    int _23994 = _23897 + 2;
                    float2 _24006 = float2(as_type<half2>(_2511._m0[_23897].y));
                    float2 _24015 = float2(as_type<half2>(_2511._m0[_23990].x));
                    float2 _24024 = float2(as_type<half2>(_2511._m0[_23990].w));
                    float2 _24033 = float2(as_type<half2>(_2511._m0[_23994].z));
                    float3 _24121 = (((((((float3(float2(as_type<half2>(_2511._m0[_23897].x)), _24006.x) * 0.2820949852466583251953125) + (float3(_24006.y, float2(as_type<half2>(_2511._m0[_23897].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_23897].w)), _24015.x) * _22201)) + (float3(_24015.y, float2(as_type<half2>(_2511._m0[_23990].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_23990].z)), _24024.x) * _22212)) + (float3(_24024.y, float2(as_type<half2>(_2511._m0[_23994].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_23994].y)), _24033.x) * _22226)) + (float3(_24033.y, float2(as_type<half2>(_2511._m0[_23994].w))) * _22232);
                    int3 _24149 = min((_21839 + int3(1)), _22265);
                    int _24166 = _22095 + ((_24149.x + (_22271 * (_24149.y + (_22275 * _24149.z)))) * 4);
                    float3 _24187 = (((((float3(_24149) + float3(0.5)) / _21791) * _21780) * 2.0) - _21780) - _22018;
                    float _24197 = dot(_24187 * rsqrt(fast::max(dot(_24187, _24187), 1.0000000133514319600180897396058e-10)), _22118) + 1.0;
                    int _24229 = _24166 + 3;
                    float _24215 = ((_23127 * _23398) * ((0.25 * (_24197 * _24197)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_24229])[1u])).y > 0.5);
                    int _24259 = _24166 + 1;
                    int _24263 = _24166 + 2;
                    float2 _24275 = float2(as_type<half2>(_2511._m0[_24166].y));
                    float2 _24284 = float2(as_type<half2>(_2511._m0[_24259].x));
                    float2 _24293 = float2(as_type<half2>(_2511._m0[_24259].w));
                    float2 _24302 = float2(as_type<half2>(_2511._m0[_24263].z));
                    float3 _24390 = (((((((float3(float2(as_type<half2>(_2511._m0[_24166].x)), _24275.x) * 0.2820949852466583251953125) + (float3(_24275.y, float2(as_type<half2>(_2511._m0[_24166].z))) * _22198)) + (float3(float2(as_type<half2>(_2511._m0[_24166].w)), _24284.x) * _22201)) + (float3(_24284.y, float2(as_type<half2>(_2511._m0[_24259].y))) * _22204)) + (float3(float2(as_type<half2>(_2511._m0[_24259].z)), _24293.x) * _22212)) + (float3(_24293.y, float2(as_type<half2>(_2511._m0[_24263].x))) * _22218)) + (float3(float2(as_type<half2>(_2511._m0[_24263].y)), _24302.x) * _22226)) + (float3(_24302.y, float2(as_type<half2>(_2511._m0[_24263].w))) * _22232);
                    float4 _21949 = ((_21910 + float4((_23852 + (float3(float2(as_type<half2>(_2511._m0[_23691].x)), float2(as_type<half2>(_2511._m0[_23691].y)).x) * _22246)) * _23677, _23677)) + float4((_24121 + (float3(float2(as_type<half2>(_2511._m0[_23960].x)), float2(as_type<half2>(_2511._m0[_23960].y)).x) * _22246)) * _23946, _23946)) + float4((_24390 + (float3(float2(as_type<half2>(_2511._m0[_24229].x)), float2(as_type<half2>(_2511._m0[_24229].y)).x) * _22246)) * _24215, _24215);
                    float _21953 = _21949.w;
                    float3 _47187;
                    if (_21953 > 9.9999997473787516355514526367188e-06)
                    {
                        _47187 = mix(_45434, (fast::max(_21949.xyz, float3(0.0)) / float3(_21953)) * _22089.z, float3(_45718));
                    }
                    else
                    {
                        _47187 = _45434;
                    }
                    _47186 = _47187;
                }
                _45527 = _45434;
            }
            else
            {
                _45527 = _45426;
            }
            float3 _45548;
            if (_526._m34.x > 0.5)
            {
                int _24438 = int(_526._m34.x);
                float _45439;
                float3 _45505;
                _45505 = float3(0.0);
                _45439 = 0.0;
                float _47191;
                float3 _47192;
                for (int _45438 = 0; _45438 < _24438; _45505 = _47192, _45439 = _47191, _45438++)
                {
                    if (_45439 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _24450 = _45438 * 8;
                    float4 _24565 = as_type<float4>(_2511._m0[_24450]);
                    float4 _24571 = as_type<float4>(_2511._m0[_24450 + 1]);
                    float4 _24577 = as_type<float4>(_2511._m0[_24450 + 2]);
                    float3 _24539 = _24565.xyz;
                    float3 _24546 = _24571.xyz;
                    float3 _24553 = _24577.xyz;
                    float3 _24559 = float3(dot(_24539, in.m_4086) + _24565.w, dot(_24546, in.m_4086) + _24571.w, dot(_24553, in.m_4086) + _24577.w);
                    float4 _24583 = as_type<float4>(_2511._m0[_24450 + 3]);
                    float _24461 = _24583.w;
                    float _45440;
                    do
                    {
                        float3 _24595 = _24583.xyz - abs(_24559);
                        float _24603 = fast::min(_24595.x, fast::min(_24595.y, _24595.z));
                        if (_24603 <= 0.0)
                        {
                            _45440 = 0.0;
                            break;
                        }
                        if (_24461 <= 0.0)
                        {
                            _45440 = 1.0;
                            break;
                        }
                        float _24615 = fast::min(_24603 / _24461, 1.0);
                        _45440 = (_24615 * _24615) * (3.0 - (2.0 * _24615));
                        break;
                    } while(false);
                    if (_45440 <= 0.0)
                    {
                        _47192 = _45505;
                        _47191 = _45439;
                        continue;
                    }
                    float4 _24630 = as_type<float4>(_2511._m0[_24450 + 4]);
                    float4 _24636 = as_type<float4>(_2511._m0[_24450 + 5]);
                    float3 _24659 = float3(dot(_24539, _18346), dot(_24546, _18346), dot(_24553, _18346));
                    float3 _45442;
                    if (_24630.w > 0.5)
                    {
                        float3 _24483 = _24630.xyz;
                        float3 _24689 = -_24483;
                        float3 _24691 = fast::clamp(_24559, _24689, _24483);
                        float3 _24701 = step(float3(9.9999999747524270787835121154785e-07), abs(_24659));
                        float3 _24711 = mix(float3(1000000015047466219876688855040.0), (mix(_24689, _24483, step(float3(0.0), _24659)) - _24691) / mix(float3(9.9999999747524270787835121154785e-07), _24659, _24701), _24701);
                        float3 _24727 = (_24691 + (_24659 * fast::max(fast::min(_24711.x, fast::min(_24711.y, _24711.z)), 0.0))) - _24636.xyz;
                        float3 _45441;
                        if (dot(_24727, _24727) > 9.9999999600419720025001879548654e-13)
                        {
                            _45441 = fast::normalize(_24727);
                        }
                        else
                        {
                            _45441 = _24659;
                        }
                        _45442 = _45441;
                    }
                    else
                    {
                        _45442 = _24659;
                    }
                    int _24744 = int(((device uint*)&_2511._m0[_24450 + 6])[0u]);
                    float2 _24794 = float2((precise::atan2(_45442.x, -_45442.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_45442.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _24841 = (_24794 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _24843 = floor(_24841);
                    float2 _24846 = _24841 - _24843;
                    int _24849 = int(_24843.x);
                    int _24852 = int(_24843.y);
                    int _45443;
                    if (_24849 < 0)
                    {
                        _45443 = _24849 + 256;
                    }
                    else
                    {
                        _45443 = _24849;
                    }
                    int _45444;
                    if (_45443 >= 256)
                    {
                        _45444 = _45443 - 256;
                    }
                    else
                    {
                        _45444 = _45443;
                    }
                    int _24872 = _45444 + 1;
                    int _47501 = (_24872 == 256) ? 0 : _24872;
                    int _24940 = _24744 + (max(_24852, 0) * 256);
                    int _24942 = _24940 + _45444;
                    int _24944 = _24942 >> 1;
                    uint2 _45450;
                    if ((_24942 & 1) == 0)
                    {
                        _45450 = _2511._m0[_24944].xy;
                    }
                    else
                    {
                        _45450 = _2511._m0[_24944].zw;
                    }
                    int _24980 = _24940 + _47501;
                    int _24982 = _24980 >> 1;
                    uint2 _45452;
                    if ((_24980 & 1) == 0)
                    {
                        _45452 = _2511._m0[_24982].xy;
                    }
                    else
                    {
                        _45452 = _2511._m0[_24982].zw;
                    }
                    int _25016 = _24744 + (min((_24852 + 1), 127) * 256);
                    int _25018 = _25016 + _45444;
                    int _25020 = _25018 >> 1;
                    uint2 _45455;
                    if ((_25018 & 1) == 0)
                    {
                        _45455 = _2511._m0[_25020].xy;
                    }
                    else
                    {
                        _45455 = _2511._m0[_25020].zw;
                    }
                    int _25056 = _25016 + _47501;
                    int _25058 = _25056 >> 1;
                    uint2 _45456;
                    if ((_25056 & 1) == 0)
                    {
                        _45456 = _2511._m0[_25058].xy;
                    }
                    else
                    {
                        _45456 = _2511._m0[_25058].zw;
                    }
                    float3 _24918 = float3(_24846.x);
                    int _25121 = _24744 + 32768;
                    float2 _25128 = (_24794 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _25130 = floor(_25128);
                    float2 _25133 = _25128 - _25130;
                    int _25136 = int(_25130.x);
                    int _25139 = int(_25130.y);
                    int _45457;
                    if (_25136 < 0)
                    {
                        _45457 = _25136 + 128;
                    }
                    else
                    {
                        _45457 = _25136;
                    }
                    int _45458;
                    if (_45457 >= 128)
                    {
                        _45458 = _45457 - 128;
                    }
                    else
                    {
                        _45458 = _45457;
                    }
                    int _25159 = _45458 + 1;
                    int _47502 = (_25159 == 128) ? 0 : _25159;
                    int _25227 = _25121 + (max(_25139, 0) * 128);
                    int _25229 = _25227 + _45458;
                    int _25231 = _25229 >> 1;
                    uint2 _45464;
                    if ((_25229 & 1) == 0)
                    {
                        _45464 = _2511._m0[_25231].xy;
                    }
                    else
                    {
                        _45464 = _2511._m0[_25231].zw;
                    }
                    int _25267 = _25227 + _47502;
                    int _25269 = _25267 >> 1;
                    uint2 _45466;
                    if ((_25267 & 1) == 0)
                    {
                        _45466 = _2511._m0[_25269].xy;
                    }
                    else
                    {
                        _45466 = _2511._m0[_25269].zw;
                    }
                    int _25303 = _25121 + (min((_25139 + 1), 63) * 128);
                    int _25305 = _25303 + _45458;
                    int _25307 = _25305 >> 1;
                    uint2 _45469;
                    if ((_25305 & 1) == 0)
                    {
                        _45469 = _2511._m0[_25307].xy;
                    }
                    else
                    {
                        _45469 = _2511._m0[_25307].zw;
                    }
                    int _25343 = _25303 + _47502;
                    int _25345 = _25343 >> 1;
                    uint2 _45470;
                    if ((_25343 & 1) == 0)
                    {
                        _45470 = _2511._m0[_25345].xy;
                    }
                    else
                    {
                        _45470 = _2511._m0[_25345].zw;
                    }
                    float3 _25205 = float3(_25133.x);
                    float3 _24499 = mix(mix(mix(float3(float2(as_type<half2>(_45450.x)), float2(as_type<half2>(_45450.y)).x), float3(float2(as_type<half2>(_45452.x)), float2(as_type<half2>(_45452.y)).x), _24918), mix(float3(float2(as_type<half2>(_45455.x)), float2(as_type<half2>(_45455.y)).x), float3(float2(as_type<half2>(_45456.x)), float2(as_type<half2>(_45456.y)).x), _24918), float3(_24846.y)), mix(mix(float3(float2(as_type<half2>(_45464.x)), float2(as_type<half2>(_45464.y)).x), float3(float2(as_type<half2>(_45466.x)), float2(as_type<half2>(_45466.y)).x), _25205), mix(float3(float2(as_type<half2>(_45469.x)), float2(as_type<half2>(_45469.y)).x), float3(float2(as_type<half2>(_45470.x)), float2(as_type<half2>(_45470.y)).x), _25205), float3(_25133.y)), float3(0.3499999940395355224609375)) * _24636.w;
                    float _24503 = _45440 * (1.0 - _45439);
                    _47192 = _45505 + (_24499 * _24503);
                    _47191 = _45439 + _24503;
                }
                _45548 = _45505 + (_45436 * (1.0 - _45439));
            }
            else
            {
                _45548 = _45436;
            }
            float3 _18358 = (((float3((fast::max((dot(_45397, _8261) * 0.64999997615814208984375) + (_18308 * 0.3499999940395355224609375), 0.0) * _45406) + (fast::max((_18308 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _45408)) * _8323) * _44609) * _18305) + ((_45527 * _44625) * _18303);
            float _18362 = fast::max(dot(_8279, _8268), 9.9999997473787516355514526367188e-05);
            float _18368 = fast::clamp(_18308, 0.0, 1.0);
            float _18381 = fast::clamp(dot(_8279, _8273), 0.0, 1.0);
            float _25394 = ((_18381 * _18381) * (-0.999975979328155517578125)) + 1.0;
            float _25418 = sqrt(((_18362 * _18362) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _18399 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_8268, _8273), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _25394) * _25394) * fast::max((_18368 * _25418) + (_18362 * sqrt(((_18368 * _18368) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _18368) * _8323) * _44609) * _18305;
            float3 _45583;
            float3 _45620;
            if (_526._m13.w > 0.5)
            {
                float2 _25463 = fast::clamp(floor(gl_FragCoord.xy * _526._m12.xy), float2(0.0), _526._m13.xy - float2(1.0));
                uint _25491 = uint((((fast::clamp(floor((log2(fast::max(dot(_526._m11.xyz, in.m_4086) + _526._m11.w, 9.9999999747524270787835121154785e-07)) * _526._m12.z) + _526._m12.w), 0.0, _526._m13.z - 1.0) * _526._m13.y) + _25463.y) * _526._m13.x) + _25463.x);
                uint _25493 = _25491 >> uint(2);
                uint _25495 = _25491 & 3u;
                uint _25499 = _5535._m0[_25493][_25495] & 65535u;
                uint _25501 = _5535._m0[_25493][_25495] >> uint(16);
                float3 _45584;
                float3 _45621;
                _45621 = _18358;
                _45584 = _18399;
                for (uint _45580 = _25499; _45580 < (_25499 + _25501); )
                {
                    uint _25507 = _45580 / 3u;
                    uint _25520 = (_5556._m0[_25507 >> uint(2)][_25507 & 3u] >> ((_45580 - (_25507 * 3u)) * 10u)) & 1023u;
                    float3 _25537 = _5402._m0[_25520].xyz - in.m_4086;
                    float _25540 = dot(_25537, _25537);
                    float _25544 = _25540 * _5402._m0[_25520].w;
                    float _25549 = fast::clamp(1.0 - (_25544 * _25544), 0.0, 1.0);
                    float3 _25554 = _25537 * rsqrt(fast::max(_25540, 9.9999999392252902907785028219223e-09));
                    float _25572 = fast::clamp((dot(-_25554, _5443._m0[_25520].xyz) * _5435._m0[_25520].w) + _5443._m0[_25520].w, 0.0, 1.0);
                    float3 _18425 = (_5435._m0[_25520].xyz * ((((_25549 * _25549) * _25572) * _25572) / fast::max(_25540, 9.9999997473787516355514526367188e-05))) * _18305;
                    float _18429 = dot(_8279, _25554);
                    float3 _18460 = fast::normalize(_25554 + _8268);
                    float _18462 = fast::clamp(_18429, 0.0, 1.0);
                    float _18475 = fast::clamp(dot(_8279, _18460), 0.0, 1.0);
                    float _25611 = ((_18475 * _18475) * (-0.999975979328155517578125)) + 1.0;
                    _45621 += (float3((fast::max((dot(_45397, _25554) * 0.64999997615814208984375) + (_18429 * 0.3499999940395355224609375), 0.0) * _45406) + (fast::max((_18429 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _45408)) * _18425);
                    _45584 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_8268, _18460), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _25611) * _25611) * fast::max((_18462 * _25418) + (_18362 * sqrt(((_18462 * _18462) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _18462) * _18425);
                    _45580++;
                    continue;
                }
                _45620 = _45621;
                _45583 = _45584;
            }
            else
            {
                _45620 = _18358;
                _45583 = _18399;
            }
            float2 _45581;
            if (_21079)
            {
                _45581 = _4492.sample(_4494, (((float2(_18362, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _45581 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _18362)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _18507 = (float3(0.02500000037252902984619140625) * _45581.x) + float3(_45581.y);
            float3 _18515 = _45583 + ((_18507 * _45548) * mix(1.0, _18303, 0.699999988079071044921875));
            _46561 = _18515;
            _45899 = (((_45402 * _44570) * _45620) * (float3(1.0) - _18507)) + _18515;
        }
        else
        {
            float3 _44626;
            do
            {
                if ((_5649._m3.x <= 0.0) || (_5649._m3.y <= 0.0))
                {
                    _44626 = _43357;
                    break;
                }
                float3 _26221 = dfdx(in.m_4830);
                float3 _26223 = dfdy(in.m_4830);
                float _26230 = fast::max(length(_26221), length(_26223)) * _5649._m3.y;
                float _26233 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _26230);
                if (_26233 <= 0.0)
                {
                    _44626 = _43357;
                    break;
                }
                float3 _26241 = in.m_4830 * _5649._m3.y;
                float3 _26352 = floor(_26241);
                float3 _26355 = _26241 - _26352;
                float3 _26363 = (_26355 * _26355) * (float3(3.0) - (_26355 * 2.0));
                uint3 _26562 = uint3(int3(_26352));
                uint _26575 = (((_26562.x * 1597334677u) ^ (_26562.y * 3812015801u)) ^ (_26562.z * 2798796415u)) * 1597334677u;
                float _26582 = float((_26575 ^ (_26575 >> uint(16))) & 65535u);
                float _26583 = _26582 * 1.525902189314365386962890625e-05;
                uint3 _26590 = uint3(int3(_26352 + float3(1.0, 0.0, 0.0)));
                uint _26603 = (((_26590.x * 1597334677u) ^ (_26590.y * 3812015801u)) ^ (_26590.z * 2798796415u)) * 1597334677u;
                float _26611 = float((_26603 ^ (_26603 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26618 = uint3(int3(_26352 + float3(0.0, 1.0, 0.0)));
                uint _26631 = (((_26618.x * 1597334677u) ^ (_26618.y * 3812015801u)) ^ (_26618.z * 2798796415u)) * 1597334677u;
                float _26639 = float((_26631 ^ (_26631 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26646 = uint3(int3(_26352 + float3(1.0, 1.0, 0.0)));
                uint _26659 = (((_26646.x * 1597334677u) ^ (_26646.y * 3812015801u)) ^ (_26646.z * 2798796415u)) * 1597334677u;
                float _26667 = float((_26659 ^ (_26659 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26674 = uint3(int3(_26352 + float3(0.0, 0.0, 1.0)));
                uint _26687 = (((_26674.x * 1597334677u) ^ (_26674.y * 3812015801u)) ^ (_26674.z * 2798796415u)) * 1597334677u;
                float _26695 = float((_26687 ^ (_26687 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26702 = uint3(int3(_26352 + float3(1.0, 0.0, 1.0)));
                uint _26715 = (((_26702.x * 1597334677u) ^ (_26702.y * 3812015801u)) ^ (_26702.z * 2798796415u)) * 1597334677u;
                float _26723 = float((_26715 ^ (_26715 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26730 = uint3(int3(_26352 + float3(0.0, 1.0, 1.0)));
                uint _26743 = (((_26730.x * 1597334677u) ^ (_26730.y * 3812015801u)) ^ (_26730.z * 2798796415u)) * 1597334677u;
                float _26751 = float((_26743 ^ (_26743 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _26758 = uint3(int3(_26352 + float3(1.0)));
                uint _26771 = (((_26758.x * 1597334677u) ^ (_26758.y * 3812015801u)) ^ (_26758.z * 2798796415u)) * 1597334677u;
                float _26395 = _26611 - _26583;
                float _26398 = _26639 - _26583;
                float _26401 = _26695 - _26583;
                float _26404 = _26583 - _26611;
                float _26408 = (_26404 - _26639) + _26667;
                float _26415 = ((_26583 - _26639) - _26695) + _26751;
                float _26422 = (_26404 - _26695) + _26723;
                float _26438 = (((((((_26582 * (-1.525902189314365386962890625e-05)) + _26611) + _26639) - _26667) + _26695) - _26723) - _26751) + (float((_26771 ^ (_26771 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _26442 = _26363.x;
                float _26447 = _26363.y;
                float _26452 = _26363.z;
                float _26458 = _26408 * _26442;
                float _26466 = _26415 * _26447;
                float _26474 = _26422 * _26452;
                float _26485 = (_26438 * _26442) * _26447;
                float _26489 = ((((((_26583 + (_26395 * _26442)) + (_26398 * _26447)) + (_26401 * _26452)) + (_26458 * _26447)) + (_26466 * _26452)) + (_26474 * _26442)) + (_26485 * _26452);
                float _26246 = 1.0 - _26489;
                float3 _26258 = (_26241 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _26812 = floor(_26258);
                float3 _26815 = _26258 - _26812;
                float3 _26823 = (_26815 * _26815) * (float3(3.0) - (_26815 * 2.0));
                uint3 _27022 = uint3(int3(_26812));
                uint _27035 = (((_27022.x * 1597334677u) ^ (_27022.y * 3812015801u)) ^ (_27022.z * 2798796415u)) * 1597334677u;
                float _27042 = float((_27035 ^ (_27035 >> uint(16))) & 65535u);
                float _27043 = _27042 * 1.525902189314365386962890625e-05;
                uint3 _27050 = uint3(int3(_26812 + float3(1.0, 0.0, 0.0)));
                uint _27063 = (((_27050.x * 1597334677u) ^ (_27050.y * 3812015801u)) ^ (_27050.z * 2798796415u)) * 1597334677u;
                float _27071 = float((_27063 ^ (_27063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27078 = uint3(int3(_26812 + float3(0.0, 1.0, 0.0)));
                uint _27091 = (((_27078.x * 1597334677u) ^ (_27078.y * 3812015801u)) ^ (_27078.z * 2798796415u)) * 1597334677u;
                float _27099 = float((_27091 ^ (_27091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27106 = uint3(int3(_26812 + float3(1.0, 1.0, 0.0)));
                uint _27119 = (((_27106.x * 1597334677u) ^ (_27106.y * 3812015801u)) ^ (_27106.z * 2798796415u)) * 1597334677u;
                float _27127 = float((_27119 ^ (_27119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27134 = uint3(int3(_26812 + float3(0.0, 0.0, 1.0)));
                uint _27147 = (((_27134.x * 1597334677u) ^ (_27134.y * 3812015801u)) ^ (_27134.z * 2798796415u)) * 1597334677u;
                float _27155 = float((_27147 ^ (_27147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27162 = uint3(int3(_26812 + float3(1.0, 0.0, 1.0)));
                uint _27175 = (((_27162.x * 1597334677u) ^ (_27162.y * 3812015801u)) ^ (_27162.z * 2798796415u)) * 1597334677u;
                float _27183 = float((_27175 ^ (_27175 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27190 = uint3(int3(_26812 + float3(0.0, 1.0, 1.0)));
                uint _27203 = (((_27190.x * 1597334677u) ^ (_27190.y * 3812015801u)) ^ (_27190.z * 2798796415u)) * 1597334677u;
                float _27211 = float((_27203 ^ (_27203 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _27218 = uint3(int3(_26812 + float3(1.0)));
                uint _27231 = (((_27218.x * 1597334677u) ^ (_27218.y * 3812015801u)) ^ (_27218.z * 2798796415u)) * 1597334677u;
                float _26864 = _27043 - _27071;
                float _26868 = (_26864 - _27099) + _27127;
                float _26875 = ((_27043 - _27099) - _27155) + _27211;
                float _26882 = (_26864 - _27155) + _27183;
                float _26898 = (((((((_27042 * (-1.525902189314365386962890625e-05)) + _27071) + _27099) - _27127) + _27155) - _27183) - _27211) + (float((_27231 ^ (_27231 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _26902 = _26823.x;
                float _26907 = _26823.y;
                float _26912 = _26823.z;
                float3 _26275 = ((float4(_26489, ((_26355 * 6.0) * (float3(1.0) - _26355)) * float3(((_26395 + (_26408 * _26447)) + _26474) + ((_26438 * _26447) * _26452), ((_26398 + (_26415 * _26452)) + _26458) + ((_26438 * _26452) * _26442), ((_26401 + (_26422 * _26442)) + _26466) + _26485)).yzw * (((4.0 * _26246) * _26246) * _26246)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_47456, ((_26815 * 6.0) * (float3(1.0) - _26815)) * float3((((_27071 - _27043) + (_26868 * _26907)) + (_26882 * _26912)) + ((_26898 * _26907) * _26912), (((_27099 - _27043) + (_26875 * _26912)) + (_26868 * _26902)) + ((_26898 * _26912) * _26902), (((_27155 - _27043) + (_26882 * _26902)) + (_26875 * _26907)) + ((_26898 * _26902) * _26907))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _26230 * 2.900000095367431640625)))) * ((0.25 * _5649._m3.x) * _26233);
                float3 _26283 = dfdx(in.m_4086);
                float3 _26285 = dfdy(in.m_4086);
                float3 _26288 = cross(_26285, _43357);
                float _26294 = dot(_26283, _26288);
                float _26296 = abs(_26294);
                if (_26296 < 9.9999996826552253889678874634872e-21)
                {
                    _44626 = _43357;
                    break;
                }
                _44626 = fast::normalize((_43357 * _26296) - (((_26288 * dot(_26275, _26221)) + (cross(_43357, _26283) * dot(_26275, _26223))) * sign(_26294)));
                break;
            } while(false);
            float _25821 = fast::max(dot(_44626, _8268), 9.9999997473787516355514526367188e-05);
            float3 _25829 = mix(float3(0.0280000008642673492431640625), _44570, float3(_44571));
            float3 _25835 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _5649._m0.w, float3(0.0), float3(1.0));
            bool _25838 = _5649._m0.w > 0.0;
            bool _25844;
            if (_25838)
            {
                _25844 = _5649._m1.x > 0.0;
            }
            else
            {
                _25844 = _25838;
            }
            bool _25851 = _25844 && (isunordered(_5649._m1.w, 0.5) || _5649._m1.w <= 0.5);
            float _44627;
            if (_25844)
            {
                _44627 = _5649._m1.y;
            }
            else
            {
                _44627 = 0.0;
            }
            bool _25861 = _44627 > 0.0;
            float _44628;
            if (_25851 || _25861)
            {
                _44628 = fast::clamp(length(fwidth(_8279)) / fast::max(length(fwidth(in.m_4086)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _44628 = 0.0;
            }
            float _25875 = fast::max(_44628, 2.0);
            spvUnsafeArray<float3, 2> _5899;
            spvUnsafeArray<float3, 2> _5906;
            spvUnsafeArray<float3, 2> _5912;
            spvUnsafeArray<float3, 2> _5919;
            if (_25851)
            {
                float3 _27252 = (_5649._m0.xyz * (_5649._m1.x * 0.5)) * _44628;
                for (int _44629 = 0; _44629 < 2; )
                {
                    float3 _27262 = _27252 * ((_44629 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _27265 = _27262 * 1.35562622547149658203125;
                    _5899[_44629] = cos(_27265);
                    _5906[_44629] = sin(_27265);
                    float3 _27275 = _27262 * 2.8569700717926025390625;
                    _5912[_44629] = cos(_27275);
                    _5919[_44629] = sin(_27275);
                    _44629++;
                    continue;
                }
            }
            float3 _44635;
            if (_25851)
            {
                _44635 = fast::normalize(mix(_44626, _8279, float3(_25835.x)));
            }
            else
            {
                _44635 = _44626;
            }
            float3 _44637;
            if (_25851)
            {
                _44637 = fast::normalize(mix(_44626, _8279, float3(_25835.y * 0.60000002384185791015625)));
            }
            else
            {
                _44637 = _44626;
            }
            float3 _44639;
            if (_25851)
            {
                _44639 = fast::normalize(mix(_44626, _8279, float3(_25835.z * 0.4000000059604644775390625)));
            }
            else
            {
                _44639 = _44626;
            }
            float _25928 = dot(_44637, _8261);
            float3 _25932 = float3(dot(_44635, _8261), _25928, dot(_44639, _8261));
            float3 _44642;
            if (_25851)
            {
                float3 _27297 = fast::clamp(_25932, float3(-1.0), float3(1.0));
                float3 _27304 = sqrt(fast::max(float3(1.0) - (_27297 * _27297), float3(0.0)));
                float3 _44641;
                _44641 = float3(0.0);
                for (int _44640 = 0; _44640 < 2; )
                {
                    _44641 += ((((fast::max(_27297, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_27297 * _5899[_44640]) - (_27304 * _5906[_44640]), float3(0.0)) + fast::max((_27297 * _5899[_44640]) + (_27304 * _5906[_44640]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_27297 * _5912[_44640]) - (_27304 * _5919[_44640]), float3(0.0)) + fast::max((_27297 * _5912[_44640]) + (_27304 * _5919[_44640]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_44640 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _44640++;
                    continue;
                }
                _44642 = mix(fast::max(_25932, float3(0.0)), _44641, _25835);
            }
            else
            {
                _44642 = float3(fast::max(_25928, 0.0));
            }
            float3 _25949 = (_44642 * _8323) * _44609;
            float3 _44649;
            do
            {
                float _27418 = fast::clamp(dot(_44626, _8261), 0.0, 1.0);
                if (_27418 <= 0.0)
                {
                    _44649 = float3(0.0);
                    break;
                }
                float _27426 = fast::clamp(dot(_44626, _8273), 0.0, 1.0);
                float _27437 = fast::clamp(_44572 * _5649._m2.x, 0.04500000178813934326171875, 1.0);
                float _27440 = _27437 * _27437;
                float _27500 = _27440 * _27440;
                float _27503 = _27426 * _27426;
                float _27507 = (_27503 * (_27500 - 1.0)) + 1.0;
                float _27525 = _25821 * _25821;
                float _27527 = 1.0 - _27500;
                float _27536 = _27418 * _27418;
                float _27448 = (_27500 / ((3.1415927410125732421875 * _27507) * _27507)) * (0.5 / fast::max((_27418 * sqrt((_27525 * _27527) + _27500)) + (_25821 * sqrt((_27536 * _27527) + _27500)), 9.9999997473787516355514526367188e-06));
                float _44648;
                if (_5649._m2.w > 0.5)
                {
                    float _27457 = fast::clamp(_44572 * _5649._m2.y, 0.04500000178813934326171875, 1.0);
                    float _27460 = _27457 * _27457;
                    float _27555 = _27460 * _27460;
                    float _27562 = (_27503 * (_27555 - 1.0)) + 1.0;
                    float _27582 = 1.0 - _27555;
                    _44648 = mix(_27448, (_27555 / ((3.1415927410125732421875 * _27562) * _27562)) * (0.5 / fast::max((_27418 * sqrt((_27525 * _27582) + _27555)) + (_25821 * sqrt((_27536 * _27582) + _27555)), 9.9999997473787516355514526367188e-06)), _5649._m2.z);
                }
                else
                {
                    _44648 = _27448;
                }
                _44649 = (_25829 + ((float3(1.0) - _25829) * powr(1.0 - fast::clamp(dot(_8268, _8273), 0.0, 1.0), 5.0))) * ((_44648 * 3.1415927410125732421875) * _27418);
                break;
            } while(false);
            float3 _25962 = (_44649 * _8323) * _44609;
            bool _25973;
            if (_25861)
            {
                _25973 = dot(_8279, _8261) < 0.100000001490116119384765625;
            }
            else
            {
                _25973 = _25861;
            }
            bool _25979;
            if (_25973)
            {
                _25979 = _526._m4.w > 0.0;
            }
            else
            {
                _25979 = _25973;
            }
            float3 _44949;
            if (_25979)
            {
                float3 _44730;
                if (_8284)
                {
                    float3 _44729;
                    do
                    {
                        int _27631 = int(_526._m21.x);
                        if ((_526._m5.w < 0.5) || (_27631 == 0))
                        {
                            float _27739 = (1200.0 / _25875) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                            float _27746 = (-_27739) * _27739;
                            _44729 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27746 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27746 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27746 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27746 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27746 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27746 * 0.13495276868343353271484375));
                            break;
                        }
                        float _27650 = dot(_526._m20.xyz, in.m_4086) + _526._m20.w;
                        int _44654;
                        _44654 = 0;
                        for (;;)
                        {
                            bool _27656 = _44654 < (_27631 - 1);
                            bool _27664;
                            if (_27656)
                            {
                                _27664 = _27650 > _526._m16[_44654];
                            }
                            else
                            {
                                _27664 = _27656;
                            }
                            if (_27664)
                            {
                                _44654++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_27650 > _526._m16[_44654])
                        {
                            float _27784 = (1200.0 / _25875) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                            float _27791 = (-_27784) * _27784;
                            _44729 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27791 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27791 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27791 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27791 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27791 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27791 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _27836;
                        float3 _27688 = in.m_4086 - (_8279 * fast::max(_526._m18[_44654] * 2.0, 0.0040000001899898052215576171875));
                        float _44673;
                        do
                        {
                            _27836 = _526._m14[_44654];
                            float4 _27842 = _27836 * float4(_27688 + (_8261 * 0.0199999995529651641845703125), 1.0);
                            float _27845 = _27842.x;
                            bool _27846 = _27845 < 0.0;
                            bool _27853;
                            if (!_27846)
                            {
                                _27853 = _27845 > 1.0;
                            }
                            else
                            {
                                _27853 = _27846;
                            }
                            bool _27860;
                            if (!_27853)
                            {
                                _27860 = _27842.y < 0.0;
                            }
                            else
                            {
                                _27860 = _27853;
                            }
                            bool _27867;
                            if (!_27860)
                            {
                                _27867 = _27842.y > 1.0;
                            }
                            else
                            {
                                _27867 = _27860;
                            }
                            if (_27867)
                            {
                                _44673 = 1.0;
                                break;
                            }
                            float _27904;
                            float2 _27880 = float2(float(_44654 & 1), float(_44654 >> 1)) * _526._m23.xy;
                            float _27883 = fast::min(_27842.z, 1.0);
                            float _44656;
                            do
                            {
                                _27904 = _526._m25.z;
                                if (_27904 <= 0.0)
                                {
                                    _44656 = _526._m22.z;
                                    break;
                                }
                                _44656 = fast::max(_526._m25.w * (length(float3(_27836[0].x, _27836[1].x, _27836[2].x)) / length(float3(_526._m14[0][0].x, _526._m14[0][1].x, _526._m14[0][2].x))), fast::min(_526._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _27954 = _27880 + (_27842.xy * _526._m23.xy);
                            float2 _27967 = _526._m22.xy * 0.5;
                            float4 _27980 = float4(_27880 + _27967, (_27880 + _526._m23.xy) - _27967);
                            float _44671;
                            do
                            {
                                int _27997 = int(_27904);
                                if (_27997 > 0)
                                {
                                    float2 _28031 = _526._m22.xy * _44656;
                                    float _28033 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _28041 = 1.0 / float(_27997);
                                    float _44669;
                                    float _44670;
                                    float2 _44672;
                                    _44672 = float2(cos(_28033), sin(_28033));
                                    _44670 = 0.0;
                                    _44669 = 0.0;
                                    for (int _44668 = 0; _44668 < _27997; )
                                    {
                                        float _28052 = (float(_44668) + 0.5) * _28041;
                                        float2 _28056 = _44672 * sqrt(_28052);
                                        float _28059 = 1.0 - (0.5 * _28052);
                                        _44672 = float2((_44672.x * (-0.7373688220977783203125)) - (_44672.y * 0.675490319728851318359375), (_44672.x * 0.675490319728851318359375) + (_44672.y * (-0.7373688220977783203125)));
                                        _44670 += _28059;
                                        _44669 += (_28059 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_27954 + (_28056 * _28031), _27980.xy, _27980.zw), _27883).xy, _27883));
                                        _44668++;
                                        continue;
                                    }
                                    _44671 = _44669 / _44670;
                                    break;
                                }
                                float _44667;
                                do
                                {
                                    int _28145 = int(_526._m22.z);
                                    if (_28145 <= 0)
                                    {
                                        _44667 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_27954, _27980.xy, _27980.zw), _27883).xy, _27883);
                                        break;
                                    }
                                    float2 _28168 = (_27954 / _526._m22.xy) + float2(0.5);
                                    float2 _28169 = floor(_28168);
                                    float2 _28174 = _28168 - _28169;
                                    float2 _28177 = _28169 - float2(0.5);
                                    bool _28181 = _28145 == 1;
                                    spvUnsafeArray<float2, 3> _28129;
                                    spvUnsafeArray<float2, 3> _28130;
                                    if (_28181)
                                    {
                                        float2 _28184 = _28174 * 2.0;
                                        _28129[0] = float2(3.0) - _28184;
                                        _28129[1] = float2(1.0) + _28184;
                                        _28130[0] = ((float2(2.0) - _28174) / _28129[0]) - float2(1.0);
                                        _28130[1] = (_28174 / _28129[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _28211 = _28174 * 3.0;
                                        _28129[0] = float2(4.0) - _28211;
                                        _28129[1] = float2(7.0);
                                        _28129[2] = float2(1.0) + _28211;
                                        _28130[0] = ((float2(3.0) - (_28174 * 2.0)) / _28129[0]) - float2(2.0);
                                        _28130[1] = (float2(3.0) + _28174) / _28129[1];
                                        _28130[2] = (_28174 / _28129[2]) + float2(2.0);
                                    }
                                    int _47477 = _28181 ? 2 : 3;
                                    int _44657;
                                    float _44660;
                                    _44660 = 0.0;
                                    _44657 = 0;
                                    float _44666;
                                    for (; _44657 < _47477; _44660 = _44666, _44657++)
                                    {
                                        _44666 = _44660;
                                        for (int _44663 = 0; _44663 < _47477; )
                                        {
                                            _44666 += ((_28129[_44663].x * _28129[_44657].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_28177 + float2(_28130[_44663].x, _28130[_44657].y)), _27980.xy, _27980.zw), _27883).xy, _27883));
                                            _44663++;
                                            continue;
                                        }
                                    }
                                    _44667 = _44660 * (_28181 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _44671 = _44667;
                                break;
                            } while(false);
                            _44673 = _44671;
                            break;
                        } while(false);
                        if (_44673 <= 0.0)
                        {
                            _44729 = float3(0.0);
                            break;
                        }
                        float3 _44675;
                        float3 _44676;
                        _44676 = float3(1.0);
                        _44675 = float3(0.0);
                        float3 _27722;
                        float3 _28349;
                        spvUnsafeArray<float2, 3> _28658;
                        spvUnsafeArray<float2, 3> _28659;
                        for (int _44674 = 0; _44674 < 4; _44676 = _28349, _44675 = _27722, _44674++)
                        {
                            float _28313 = (_5753[_44674] * 1000.0) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                            float _28320 = (-_28313) * _28313;
                            _28349 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28320 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28320 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28320 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28320 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28320 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28320 * 0.13495276868343353271484375));
                            float _44706;
                            do
                            {
                                float4 _28371 = _27836 * float4(_27688 + (_8261 * _5753[_44674]), 1.0);
                                float _28374 = _28371.x;
                                bool _28375 = _28374 < 0.0;
                                bool _28382;
                                if (!_28375)
                                {
                                    _28382 = _28374 > 1.0;
                                }
                                else
                                {
                                    _28382 = _28375;
                                }
                                bool _28389;
                                if (!_28382)
                                {
                                    _28389 = _28371.y < 0.0;
                                }
                                else
                                {
                                    _28389 = _28382;
                                }
                                bool _28396;
                                if (!_28389)
                                {
                                    _28396 = _28371.y > 1.0;
                                }
                                else
                                {
                                    _28396 = _28389;
                                }
                                if (_28396)
                                {
                                    _44706 = 1.0;
                                    break;
                                }
                                float _28433;
                                float2 _28409 = float2(float(_44654 & 1), float(_44654 >> 1)) * _526._m23.xy;
                                float _28412 = fast::min(_28371.z, 1.0);
                                float _44689;
                                do
                                {
                                    _28433 = _526._m25.z;
                                    if (_28433 <= 0.0)
                                    {
                                        _44689 = _526._m22.z;
                                        break;
                                    }
                                    _44689 = fast::max(_526._m25.w * (length(float3(_27836[0].x, _27836[1].x, _27836[2].x)) / length(float3(_526._m14[0][0].x, _526._m14[0][1].x, _526._m14[0][2].x))), fast::min(_526._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _28483 = _28409 + (_28371.xy * _526._m23.xy);
                                float2 _28496 = _526._m22.xy * 0.5;
                                float4 _28509 = float4(_28409 + _28496, (_28409 + _526._m23.xy) - _28496);
                                float _44704;
                                do
                                {
                                    int _28526 = int(_28433);
                                    if (_28526 > 0)
                                    {
                                        float2 _28560 = _526._m22.xy * _44689;
                                        float _28562 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _28570 = 1.0 / float(_28526);
                                        float _44702;
                                        float _44703;
                                        float2 _44705;
                                        _44705 = float2(cos(_28562), sin(_28562));
                                        _44703 = 0.0;
                                        _44702 = 0.0;
                                        for (int _44701 = 0; _44701 < _28526; )
                                        {
                                            float _28581 = (float(_44701) + 0.5) * _28570;
                                            float _28588 = 1.0 - (0.5 * _28581);
                                            float2 _28598 = fast::clamp(_28483 + ((_44705 * sqrt(_28581)) * _28560), _28509.xy, _28509.zw);
                                            _44705 = float2((_44705.x * (-0.7373688220977783203125)) - (_44705.y * 0.675490319728851318359375), (_44705.x * 0.675490319728851318359375) + (_44705.y * (-0.7373688220977783203125)));
                                            _44703 += _28588;
                                            _44702 += (_28588 * spvDepthCast(_546).sample_compare(_546Smplr, float3(_28598, _28412).xy, _28412));
                                            _44701++;
                                            continue;
                                        }
                                        _44704 = _44702 / _44703;
                                        break;
                                    }
                                    float _44700;
                                    do
                                    {
                                        int _28674 = int(_526._m22.z);
                                        if (_28674 <= 0)
                                        {
                                            _44700 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_28483, _28509.xy, _28509.zw), _28412).xy, _28412);
                                            break;
                                        }
                                        float2 _28697 = (_28483 / _526._m22.xy) + float2(0.5);
                                        float2 _28698 = floor(_28697);
                                        float2 _28703 = _28697 - _28698;
                                        float2 _28706 = _28698 - float2(0.5);
                                        bool _28710 = _28674 == 1;
                                        if (_28710)
                                        {
                                            float2 _28713 = _28703 * 2.0;
                                            _28658[0] = float2(3.0) - _28713;
                                            _28658[1] = float2(1.0) + _28713;
                                            _28659[0] = ((float2(2.0) - _28703) / _28658[0]) - float2(1.0);
                                            _28659[1] = (_28703 / _28658[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _28740 = _28703 * 3.0;
                                            _28658[0] = float2(4.0) - _28740;
                                            _28658[1] = float2(7.0);
                                            _28658[2] = float2(1.0) + _28740;
                                            _28659[0] = ((float2(3.0) - (_28703 * 2.0)) / _28658[0]) - float2(2.0);
                                            _28659[1] = (float2(3.0) + _28703) / _28658[1];
                                            _28659[2] = (_28703 / _28658[2]) + float2(2.0);
                                        }
                                        int _47479 = _28710 ? 2 : 3;
                                        int _44690;
                                        float _44693;
                                        _44693 = 0.0;
                                        _44690 = 0;
                                        float _44699;
                                        for (; _44690 < _47479; _44693 = _44699, _44690++)
                                        {
                                            _44699 = _44693;
                                            for (int _44696 = 0; _44696 < _47479; )
                                            {
                                                _44699 += ((_28658[_44696].x * _28658[_44690].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_28706 + float2(_28659[_44696].x, _28659[_44690].y)), _28509.xy, _28509.zw), _28412).xy, _28412));
                                                _44696++;
                                                continue;
                                            }
                                        }
                                        _44700 = _44693 * (_28710 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _44704 = _44700;
                                    break;
                                } while(false);
                                _44706 = _44704;
                                break;
                            } while(false);
                            _27722 = _44675 + ((_44676 - _28349) * _44706);
                        }
                        _44729 = _44675;
                        break;
                    } while(false);
                    _44730 = _44729;
                }
                else
                {
                    float _28842 = (1200.0 / _25875) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                    float _28849 = (-_28842) * _28842;
                    _44730 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28849 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28849 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28849 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28849 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28849 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28849 * 0.13495276868343353271484375));
                }
                float _25996 = dot(_8279, _8261);
                _44949 = _25949 + ((_44730 * _8323) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _25996) * fast::clamp(0.300000011920928955078125 - _25996, 0.0, 1.0)) * _44627) * 2.0));
            }
            else
            {
                _44949 = _25949;
            }
            float3 _44948;
            float3 _44983;
            if (_526._m13.w > 0.5)
            {
                float2 _28914 = fast::clamp(floor(gl_FragCoord.xy * _526._m12.xy), float2(0.0), _526._m13.xy - float2(1.0));
                uint _28942 = uint((((fast::clamp(floor((log2(fast::max(dot(_526._m11.xyz, in.m_4086) + _526._m11.w, 9.9999999747524270787835121154785e-07)) * _526._m12.z) + _526._m12.w), 0.0, _526._m13.z - 1.0) * _526._m13.y) + _28914.y) * _526._m13.x) + _28914.x);
                uint _28944 = _28942 >> uint(2);
                uint _28946 = _28942 & 3u;
                uint _28950 = _5535._m0[_28944][_28946] & 65535u;
                uint _28952 = _5535._m0[_28944][_28946] >> uint(16);
                float3 _44950;
                float3 _45014;
                _45014 = _25962;
                _44950 = _44949;
                float3 _26082;
                spvUnsafeArray<float2, 3> _29516;
                spvUnsafeArray<float2, 3> _29517;
                spvUnsafeArray<float2, 3> _29879;
                spvUnsafeArray<float2, 3> _29880;
                spvUnsafeArray<float2, 3> _30983;
                spvUnsafeArray<float2, 3> _30984;
                spvUnsafeArray<float2, 3> _31346;
                spvUnsafeArray<float2, 3> _31347;
                spvUnsafeArray<float2, 3> _32046;
                spvUnsafeArray<float2, 3> _32047;
                spvUnsafeArray<float2, 3> _32409;
                spvUnsafeArray<float2, 3> _32410;
                float3 _47128;
                for (uint _44762 = _28950; _44762 < (_28950 + _28952); _45014 = _26082, _44950 = _47128, _44762++)
                {
                    uint _28958 = _44762 / 3u;
                    uint _28971 = (_5556._m0[_28958 >> uint(2)][_28958 & 3u] >> ((_44762 - (_28958 * 3u)) * 10u)) & 1023u;
                    float3 _28988 = _5402._m0[_28971].xyz - in.m_4086;
                    float _28991 = dot(_28988, _28988);
                    float _28995 = _28991 * _5402._m0[_28971].w;
                    float _29000 = fast::clamp(1.0 - (_28995 * _28995), 0.0, 1.0);
                    float3 _29005 = _28988 * rsqrt(fast::max(_28991, 9.9999999392252902907785028219223e-09));
                    float _29023 = fast::clamp((dot(-_29005, _5443._m0[_28971].xyz) * _5435._m0[_28971].w) + _5443._m0[_28971].w, 0.0, 1.0);
                    float3 _29036 = _5435._m0[_28971].xyz * ((((_29000 * _29000) * _29023) * _29023) / fast::max(_28991, 9.9999997473787516355514526367188e-05));
                    float _45078;
                    if (_8284)
                    {
                        float _45077;
                        do
                        {
                            uint _29074 = uint(_526._m21.z);
                            if (_28971 < _29074)
                            {
                                float _29096 = _526._m26[_28971].z * fast::max((_526._m15[_28971] * float4(in.m_4086, 1.0)).w, 0.0);
                                float4 _29120 = _526._m15[_28971] * float4((in.m_4086 + (_8279 * (_29096 * _526._m25.x))) + (_29005 * (_29096 * _526._m25.y)), 1.0);
                                float _29122 = _29120.w;
                                if (_29122 <= 0.0)
                                {
                                    _45077 = 1.0;
                                    break;
                                }
                                float3 _29131 = _29120.xyz / float3(_29122);
                                float _29133 = _29131.x;
                                bool _29134 = _29133 < 0.0;
                                bool _29141;
                                if (!_29134)
                                {
                                    _29141 = _29133 > 1.0;
                                }
                                else
                                {
                                    _29141 = _29134;
                                }
                                bool _29148;
                                if (!_29141)
                                {
                                    _29148 = _29131.y < 0.0;
                                }
                                else
                                {
                                    _29148 = _29141;
                                }
                                bool _29155;
                                if (!_29148)
                                {
                                    _29155 = _29131.y > 1.0;
                                }
                                else
                                {
                                    _29155 = _29148;
                                }
                                bool _29162;
                                if (!_29155)
                                {
                                    _29162 = _29131.z > 1.0;
                                }
                                else
                                {
                                    _29162 = _29155;
                                }
                                if (_29162)
                                {
                                    _45077 = 1.0;
                                    break;
                                }
                                float _29168 = _29131.z;
                                float2 _29341 = _526._m26[_28971].xy + (_29131.xy * _526._m23.zw);
                                float2 _29354 = _526._m22.xy * 0.5;
                                float4 _29367 = float4(_526._m26[_28971].xy + _29354, (_526._m26[_28971].xy + _526._m23.zw) - _29354);
                                float _45075;
                                do
                                {
                                    int _29384 = int(_526._m25.z);
                                    if (_29384 > 0)
                                    {
                                        float2 _29418 = _526._m22.xy * _526._m25.w;
                                        float _29420 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _29428 = 1.0 / float(_29384);
                                        float _45073;
                                        float _45074;
                                        float2 _45076;
                                        _45076 = float2(cos(_29420), sin(_29420));
                                        _45074 = 0.0;
                                        _45073 = 0.0;
                                        for (int _45072 = 0; _45072 < _29384; )
                                        {
                                            float _29439 = (float(_45072) + 0.5) * _29428;
                                            float2 _29443 = _45076 * sqrt(_29439);
                                            float _29446 = 1.0 - (0.5 * _29439);
                                            _45076 = float2((_45076.x * (-0.7373688220977783203125)) - (_45076.y * 0.675490319728851318359375), (_45076.x * 0.675490319728851318359375) + (_45076.y * (-0.7373688220977783203125)));
                                            _45074 += _29446;
                                            _45073 += (_29446 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_29341 + (_29443 * _29418), _29367.xy, _29367.zw), _29168).xy, _29168));
                                            _45072++;
                                            continue;
                                        }
                                        _45075 = _45073 / _45074;
                                        break;
                                    }
                                    float _45071;
                                    do
                                    {
                                        int _29532 = int(_526._m22.z);
                                        if (_29532 <= 0)
                                        {
                                            float2 _29542 = fast::clamp(_29341, _29367.xy, _29367.zw);
                                            _45071 = spvDepthCast(_546).sample_compare(_546Smplr, float3(_29542, _29168).xy, _29168);
                                            break;
                                        }
                                        float2 _29555 = (_29341 / _526._m22.xy) + float2(0.5);
                                        float2 _29556 = floor(_29555);
                                        float2 _29561 = _29555 - _29556;
                                        float2 _29564 = _29556 - float2(0.5);
                                        bool _29568 = _29532 == 1;
                                        if (_29568)
                                        {
                                            float2 _29571 = _29561 * 2.0;
                                            _29516[0] = float2(3.0) - _29571;
                                            _29516[1] = float2(1.0) + _29571;
                                            _29517[0] = ((float2(2.0) - _29561) / _29516[0]) - float2(1.0);
                                            _29517[1] = (_29561 / _29516[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _29598 = _29561 * 3.0;
                                            _29516[0] = float2(4.0) - _29598;
                                            _29516[1] = float2(7.0);
                                            _29516[2] = float2(1.0) + _29598;
                                            _29517[0] = ((float2(3.0) - (_29561 * 2.0)) / _29516[0]) - float2(2.0);
                                            _29517[1] = (float2(3.0) + _29561) / _29516[1];
                                            _29517[2] = (_29561 / _29516[2]) + float2(2.0);
                                        }
                                        int _47481 = _29568 ? 2 : 3;
                                        int _45061;
                                        float _45064;
                                        _45064 = 0.0;
                                        _45061 = 0;
                                        float _45070;
                                        for (; _45061 < _47481; _45064 = _45070, _45061++)
                                        {
                                            _45070 = _45064;
                                            for (int _45067 = 0; _45067 < _47481; )
                                            {
                                                _45070 += ((_29516[_45067].x * _29516[_45061].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_29564 + float2(_29517[_45067].x, _29517[_45061].y)), _29367.xy, _29367.zw), _29168).xy, _29168));
                                                _45067++;
                                                continue;
                                            }
                                        }
                                        _45071 = _45064 * (_29568 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _45075 = _45071;
                                    break;
                                } while(false);
                                _45077 = _45075;
                                break;
                            }
                            uint _29180 = _28971 - _29074;
                            if (_29180 >= uint(_526._m21.w))
                            {
                                _45077 = 1.0;
                                break;
                            }
                            float _29201 = _526._m27[_29180].w * length(in.m_4086 - _526._m27[_29180].xyz);
                            float3 _29219 = ((in.m_4086 + (_8279 * (_29201 * _526._m25.x))) + (_29005 * (_29201 * _526._m25.y))) - _526._m27[_29180].xyz;
                            float3 _29221 = abs(_29219);
                            float _29223 = _29221.x;
                            float _29225 = _29221.y;
                            bool _29226 = _29223 >= _29225;
                            bool _29234;
                            if (_29226)
                            {
                                _29234 = _29223 >= _29221.z;
                            }
                            else
                            {
                                _29234 = _29226;
                            }
                            float _45041;
                            int _45043;
                            if (_29234)
                            {
                                _45043 = (_29219.x > 0.0) ? 0 : 1;
                                _45041 = _29223;
                            }
                            else
                            {
                                float _29246 = _29221.z;
                                bool _29247 = _29225 >= _29246;
                                int _45044;
                                if (_29247)
                                {
                                    _45044 = (_29219.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _45044 = (_29219.z > 0.0) ? 4 : 5;
                                }
                                _45043 = _45044;
                                _45041 = _29247 ? _29225 : _29246;
                            }
                            if (_45041 <= 0.0)
                            {
                                _45077 = 1.0;
                                break;
                            }
                            float2 _29284 = float2(dot(_29219, _1517[_45043]), dot(_29219, _1526[_45043])) / float2(_45041 * _526._m24.z);
                            float _29291 = _526._m28[_29180].z + (_526._m28[_29180].w / _45041);
                            if (_29291 > 1.0)
                            {
                                _45077 = 1.0;
                                break;
                            }
                            float2 _29309 = _526._m28[_29180].xy + (float2(float(spvSMod(_45043, 3)), float(_45043 / 3)) * _526._m24.xy);
                            float2 _29704 = _29309 + (float2(0.5 + (0.5 * _29284.x), 0.5 - (0.5 * _29284.y)) * _526._m24.xy);
                            float2 _29717 = _526._m22.xy * 0.5;
                            float4 _29730 = float4(_29309 + _29717, (_29309 + _526._m24.xy) - _29717);
                            float _45059;
                            do
                            {
                                int _29747 = int(_526._m25.z);
                                if (_29747 > 0)
                                {
                                    float2 _29781 = _526._m22.xy * _526._m25.w;
                                    float _29783 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _29791 = 1.0 / float(_29747);
                                    float _45057;
                                    float _45058;
                                    float2 _45060;
                                    _45060 = float2(cos(_29783), sin(_29783));
                                    _45058 = 0.0;
                                    _45057 = 0.0;
                                    for (int _45056 = 0; _45056 < _29747; )
                                    {
                                        float _29802 = (float(_45056) + 0.5) * _29791;
                                        float2 _29806 = _45060 * sqrt(_29802);
                                        float _29809 = 1.0 - (0.5 * _29802);
                                        _45060 = float2((_45060.x * (-0.7373688220977783203125)) - (_45060.y * 0.675490319728851318359375), (_45060.x * 0.675490319728851318359375) + (_45060.y * (-0.7373688220977783203125)));
                                        _45058 += _29809;
                                        _45057 += (_29809 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_29704 + (_29806 * _29781), _29730.xy, _29730.zw), _29291).xy, _29291));
                                        _45056++;
                                        continue;
                                    }
                                    _45059 = _45057 / _45058;
                                    break;
                                }
                                float _45055;
                                do
                                {
                                    int _29895 = int(_526._m22.z);
                                    if (_29895 <= 0)
                                    {
                                        _45055 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_29704, _29730.xy, _29730.zw), _29291).xy, _29291);
                                        break;
                                    }
                                    float2 _29918 = (_29704 / _526._m22.xy) + float2(0.5);
                                    float2 _29919 = floor(_29918);
                                    float2 _29924 = _29918 - _29919;
                                    float2 _29927 = _29919 - float2(0.5);
                                    bool _29931 = _29895 == 1;
                                    if (_29931)
                                    {
                                        float2 _29934 = _29924 * 2.0;
                                        _29879[0] = float2(3.0) - _29934;
                                        _29879[1] = float2(1.0) + _29934;
                                        _29880[0] = ((float2(2.0) - _29924) / _29879[0]) - float2(1.0);
                                        _29880[1] = (_29924 / _29879[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _29961 = _29924 * 3.0;
                                        _29879[0] = float2(4.0) - _29961;
                                        _29879[1] = float2(7.0);
                                        _29879[2] = float2(1.0) + _29961;
                                        _29880[0] = ((float2(3.0) - (_29924 * 2.0)) / _29879[0]) - float2(2.0);
                                        _29880[1] = (float2(3.0) + _29924) / _29879[1];
                                        _29880[2] = (_29924 / _29879[2]) + float2(2.0);
                                    }
                                    int _47484 = _29931 ? 2 : 3;
                                    int _45045;
                                    float _45048;
                                    _45048 = 0.0;
                                    _45045 = 0;
                                    float _45054;
                                    for (; _45045 < _47484; _45048 = _45054, _45045++)
                                    {
                                        _45054 = _45048;
                                        for (int _45051 = 0; _45051 < _47484; )
                                        {
                                            _45054 += ((_29879[_45051].x * _29879[_45045].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_29927 + float2(_29880[_45051].x, _29880[_45045].y)), _29730.xy, _29730.zw), _29291).xy, _29291));
                                            _45051++;
                                            continue;
                                        }
                                    }
                                    _45055 = _45048 * (_29931 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _45059 = _45055;
                                break;
                            } while(false);
                            _45077 = _45059;
                            break;
                        } while(false);
                        _45078 = _45077;
                    }
                    else
                    {
                        _45078 = 1.0;
                    }
                    float _26046 = dot(_44637, _29005);
                    float3 _26050 = float3(dot(_44635, _29005), _26046, dot(_44639, _29005));
                    float3 _45081;
                    if (_25851)
                    {
                        float3 _30065 = fast::clamp(_26050, float3(-1.0), float3(1.0));
                        float3 _30072 = sqrt(fast::max(float3(1.0) - (_30065 * _30065), float3(0.0)));
                        float3 _45080;
                        _45080 = float3(0.0);
                        for (int _45079 = 0; _45079 < 2; )
                        {
                            _45080 += ((((fast::max(_30065, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_30065 * _5899[_45079]) - (_30072 * _5906[_45079]), float3(0.0)) + fast::max((_30065 * _5899[_45079]) + (_30072 * _5906[_45079]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_30065 * _5912[_45079]) - (_30072 * _5919[_45079]), float3(0.0)) + fast::max((_30065 * _5912[_45079]) + (_30072 * _5919[_45079]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_45079 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _45079++;
                            continue;
                        }
                        _45081 = mix(fast::max(_26050, float3(0.0)), _45080, _25835);
                    }
                    else
                    {
                        _45081 = float3(fast::max(_26046, 0.0));
                    }
                    float3 _26069 = _44950 + ((_45081 * _29036) * _45078);
                    float3 _45129;
                    do
                    {
                        float3 _30182 = fast::normalize(_29005 + _8268);
                        float _30186 = fast::clamp(dot(_44626, _29005), 0.0, 1.0);
                        if (_30186 <= 0.0)
                        {
                            _45129 = float3(0.0);
                            break;
                        }
                        float _30194 = fast::clamp(dot(_44626, _30182), 0.0, 1.0);
                        float _30205 = fast::clamp(_44572 * _5649._m2.x, 0.04500000178813934326171875, 1.0);
                        float _30208 = _30205 * _30205;
                        float _30268 = _30208 * _30208;
                        float _30271 = _30194 * _30194;
                        float _30275 = (_30271 * (_30268 - 1.0)) + 1.0;
                        float _30293 = _25821 * _25821;
                        float _30295 = 1.0 - _30268;
                        float _30304 = _30186 * _30186;
                        float _30216 = (_30268 / ((3.1415927410125732421875 * _30275) * _30275)) * (0.5 / fast::max((_30186 * sqrt((_30293 * _30295) + _30268)) + (_25821 * sqrt((_30304 * _30295) + _30268)), 9.9999997473787516355514526367188e-06));
                        float _45128;
                        if (_5649._m2.w > 0.5)
                        {
                            float _30225 = fast::clamp(_44572 * _5649._m2.y, 0.04500000178813934326171875, 1.0);
                            float _30228 = _30225 * _30225;
                            float _30323 = _30228 * _30228;
                            float _30330 = (_30271 * (_30323 - 1.0)) + 1.0;
                            float _30350 = 1.0 - _30323;
                            _45128 = mix(_30216, (_30323 / ((3.1415927410125732421875 * _30330) * _30330)) * (0.5 / fast::max((_30186 * sqrt((_30293 * _30350) + _30323)) + (_25821 * sqrt((_30304 * _30350) + _30323)), 9.9999997473787516355514526367188e-06)), _5649._m2.z);
                        }
                        else
                        {
                            _45128 = _30216;
                        }
                        _45129 = (_25829 + ((float3(1.0) - _25829) * powr(1.0 - fast::clamp(dot(_8268, _30182), 0.0, 1.0), 5.0))) * ((_45128 * 3.1415927410125732421875) * _30186);
                        break;
                    } while(false);
                    _26082 = _45014 + ((_45129 * _29036) * _45078);
                    bool _26091;
                    if (_25861)
                    {
                        _26091 = dot(_8279, _29005) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _26091 = _25861;
                    }
                    if (_26091)
                    {
                        float3 _45273;
                        if (_8284)
                        {
                            float3 _45272;
                            do
                            {
                                if (_28971 >= uint(_526._m21.z + _526._m21.w))
                                {
                                    float _30467 = (1200.0 / _25875) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                                    float _30474 = (-_30467) * _30467;
                                    _45272 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_30474 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_30474 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_30474 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_30474 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_30474 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_30474 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _30541;
                                bool _30544;
                                float3 _30412 = in.m_4086 - (_8279 * 0.0040000001899898052215576171875);
                                float3 _30416 = _30412 + (_29005 * 0.0199999995529651641845703125);
                                float _45191;
                                do
                                {
                                    _30541 = uint(_526._m21.z);
                                    _30544 = _28971 < _30541;
                                    if (_30544)
                                    {
                                        float _30563 = _526._m26[_28971].z * fast::max((_526._m15[_28971] * float4(_30416, 1.0)).w, 0.0);
                                        float4 _30587 = _526._m15[_28971] * float4((_30416 + (_8279 * (_30563 * _526._m25.x))) + (_29005 * (_30563 * _526._m25.y)), 1.0);
                                        float _30589 = _30587.w;
                                        if (_30589 <= 0.0)
                                        {
                                            _45191 = 1.0;
                                            break;
                                        }
                                        float3 _30598 = _30587.xyz / float3(_30589);
                                        float _30600 = _30598.x;
                                        bool _30601 = _30600 < 0.0;
                                        bool _30608;
                                        if (!_30601)
                                        {
                                            _30608 = _30600 > 1.0;
                                        }
                                        else
                                        {
                                            _30608 = _30601;
                                        }
                                        bool _30615;
                                        if (!_30608)
                                        {
                                            _30615 = _30598.y < 0.0;
                                        }
                                        else
                                        {
                                            _30615 = _30608;
                                        }
                                        bool _30622;
                                        if (!_30615)
                                        {
                                            _30622 = _30598.y > 1.0;
                                        }
                                        else
                                        {
                                            _30622 = _30615;
                                        }
                                        bool _30629;
                                        if (!_30622)
                                        {
                                            _30629 = _30598.z > 1.0;
                                        }
                                        else
                                        {
                                            _30629 = _30622;
                                        }
                                        if (_30629)
                                        {
                                            _45191 = 1.0;
                                            break;
                                        }
                                        float _30635 = _30598.z;
                                        float2 _30808 = _526._m26[_28971].xy + (_30598.xy * _526._m23.zw);
                                        float2 _30821 = _526._m22.xy * 0.5;
                                        float4 _30834 = float4(_526._m26[_28971].xy + _30821, (_526._m26[_28971].xy + _526._m23.zw) - _30821);
                                        float _45189;
                                        do
                                        {
                                            int _30851 = int(_526._m25.z);
                                            if (_30851 > 0)
                                            {
                                                float2 _30885 = _526._m22.xy * _526._m25.w;
                                                float _30887 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _30895 = 1.0 / float(_30851);
                                                float _45187;
                                                float _45188;
                                                float2 _45190;
                                                _45190 = float2(cos(_30887), sin(_30887));
                                                _45188 = 0.0;
                                                _45187 = 0.0;
                                                for (int _45186 = 0; _45186 < _30851; )
                                                {
                                                    float _30906 = (float(_45186) + 0.5) * _30895;
                                                    float2 _30910 = _45190 * sqrt(_30906);
                                                    float _30913 = 1.0 - (0.5 * _30906);
                                                    _45190 = float2((_45190.x * (-0.7373688220977783203125)) - (_45190.y * 0.675490319728851318359375), (_45190.x * 0.675490319728851318359375) + (_45190.y * (-0.7373688220977783203125)));
                                                    _45188 += _30913;
                                                    _45187 += (_30913 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_30808 + (_30910 * _30885), _30834.xy, _30834.zw), _30635).xy, _30635));
                                                    _45186++;
                                                    continue;
                                                }
                                                _45189 = _45187 / _45188;
                                                break;
                                            }
                                            float _45185;
                                            do
                                            {
                                                int _30999 = int(_526._m22.z);
                                                if (_30999 <= 0)
                                                {
                                                    _45185 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_30808, _30834.xy, _30834.zw), _30635).xy, _30635);
                                                    break;
                                                }
                                                float2 _31022 = (_30808 / _526._m22.xy) + float2(0.5);
                                                float2 _31023 = floor(_31022);
                                                float2 _31028 = _31022 - _31023;
                                                float2 _31031 = _31023 - float2(0.5);
                                                bool _31035 = _30999 == 1;
                                                if (_31035)
                                                {
                                                    float2 _31038 = _31028 * 2.0;
                                                    _30983[0] = float2(3.0) - _31038;
                                                    _30983[1] = float2(1.0) + _31038;
                                                    _30984[0] = ((float2(2.0) - _31028) / _30983[0]) - float2(1.0);
                                                    _30984[1] = (_31028 / _30983[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _31065 = _31028 * 3.0;
                                                    _30983[0] = float2(4.0) - _31065;
                                                    _30983[1] = float2(7.0);
                                                    _30983[2] = float2(1.0) + _31065;
                                                    _30984[0] = ((float2(3.0) - (_31028 * 2.0)) / _30983[0]) - float2(2.0);
                                                    _30984[1] = (float2(3.0) + _31028) / _30983[1];
                                                    _30984[2] = (_31028 / _30983[2]) + float2(2.0);
                                                }
                                                int _47486 = _31035 ? 2 : 3;
                                                int _45175;
                                                float _45178;
                                                _45178 = 0.0;
                                                _45175 = 0;
                                                float _45184;
                                                for (; _45175 < _47486; _45178 = _45184, _45175++)
                                                {
                                                    _45184 = _45178;
                                                    for (int _45181 = 0; _45181 < _47486; )
                                                    {
                                                        _45184 += ((_30983[_45181].x * _30983[_45175].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_31031 + float2(_30984[_45181].x, _30984[_45175].y)), _30834.xy, _30834.zw), _30635).xy, _30635));
                                                        _45181++;
                                                        continue;
                                                    }
                                                }
                                                _45185 = _45178 * (_31035 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _45189 = _45185;
                                            break;
                                        } while(false);
                                        _45191 = _45189;
                                        break;
                                    }
                                    uint _30647 = _28971 - _30541;
                                    if (_30647 >= uint(_526._m21.w))
                                    {
                                        _45191 = 1.0;
                                        break;
                                    }
                                    float _30668 = _526._m27[_30647].w * length(_30416 - _526._m27[_30647].xyz);
                                    float3 _30686 = ((_30416 + (_8279 * (_30668 * _526._m25.x))) + (_29005 * (_30668 * _526._m25.y))) - _526._m27[_30647].xyz;
                                    float3 _30688 = abs(_30686);
                                    float _30690 = _30688.x;
                                    float _30692 = _30688.y;
                                    bool _30693 = _30690 >= _30692;
                                    bool _30701;
                                    if (_30693)
                                    {
                                        _30701 = _30690 >= _30688.z;
                                    }
                                    else
                                    {
                                        _30701 = _30693;
                                    }
                                    float _45155;
                                    int _45157;
                                    if (_30701)
                                    {
                                        _45157 = (_30686.x > 0.0) ? 0 : 1;
                                        _45155 = _30690;
                                    }
                                    else
                                    {
                                        float _30713 = _30688.z;
                                        bool _30714 = _30692 >= _30713;
                                        int _45158;
                                        if (_30714)
                                        {
                                            _45158 = (_30686.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _45158 = (_30686.z > 0.0) ? 4 : 5;
                                        }
                                        _45157 = _45158;
                                        _45155 = _30714 ? _30692 : _30713;
                                    }
                                    if (_45155 <= 0.0)
                                    {
                                        _45191 = 1.0;
                                        break;
                                    }
                                    float2 _30751 = float2(dot(_30686, _1517[_45157]), dot(_30686, _1526[_45157])) / float2(_45155 * _526._m24.z);
                                    float _30758 = _526._m28[_30647].z + (_526._m28[_30647].w / _45155);
                                    if (_30758 > 1.0)
                                    {
                                        _45191 = 1.0;
                                        break;
                                    }
                                    float2 _30776 = _526._m28[_30647].xy + (float2(float(spvSMod(_45157, 3)), float(_45157 / 3)) * _526._m24.xy);
                                    float2 _31171 = _30776 + (float2(0.5 + (0.5 * _30751.x), 0.5 - (0.5 * _30751.y)) * _526._m24.xy);
                                    float2 _31184 = _526._m22.xy * 0.5;
                                    float4 _31197 = float4(_30776 + _31184, (_30776 + _526._m24.xy) - _31184);
                                    float _45173;
                                    do
                                    {
                                        int _31214 = int(_526._m25.z);
                                        if (_31214 > 0)
                                        {
                                            float2 _31248 = _526._m22.xy * _526._m25.w;
                                            float _31250 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _31258 = 1.0 / float(_31214);
                                            float _45171;
                                            float _45172;
                                            float2 _45174;
                                            _45174 = float2(cos(_31250), sin(_31250));
                                            _45172 = 0.0;
                                            _45171 = 0.0;
                                            for (int _45170 = 0; _45170 < _31214; )
                                            {
                                                float _31269 = (float(_45170) + 0.5) * _31258;
                                                float2 _31273 = _45174 * sqrt(_31269);
                                                float _31276 = 1.0 - (0.5 * _31269);
                                                _45174 = float2((_45174.x * (-0.7373688220977783203125)) - (_45174.y * 0.675490319728851318359375), (_45174.x * 0.675490319728851318359375) + (_45174.y * (-0.7373688220977783203125)));
                                                _45172 += _31276;
                                                _45171 += (_31276 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_31171 + (_31273 * _31248), _31197.xy, _31197.zw), _30758).xy, _30758));
                                                _45170++;
                                                continue;
                                            }
                                            _45173 = _45171 / _45172;
                                            break;
                                        }
                                        float _45169;
                                        do
                                        {
                                            int _31362 = int(_526._m22.z);
                                            if (_31362 <= 0)
                                            {
                                                _45169 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_31171, _31197.xy, _31197.zw), _30758).xy, _30758);
                                                break;
                                            }
                                            float2 _31385 = (_31171 / _526._m22.xy) + float2(0.5);
                                            float2 _31386 = floor(_31385);
                                            float2 _31391 = _31385 - _31386;
                                            float2 _31394 = _31386 - float2(0.5);
                                            bool _31398 = _31362 == 1;
                                            if (_31398)
                                            {
                                                float2 _31401 = _31391 * 2.0;
                                                _31346[0] = float2(3.0) - _31401;
                                                _31346[1] = float2(1.0) + _31401;
                                                _31347[0] = ((float2(2.0) - _31391) / _31346[0]) - float2(1.0);
                                                _31347[1] = (_31391 / _31346[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _31428 = _31391 * 3.0;
                                                _31346[0] = float2(4.0) - _31428;
                                                _31346[1] = float2(7.0);
                                                _31346[2] = float2(1.0) + _31428;
                                                _31347[0] = ((float2(3.0) - (_31391 * 2.0)) / _31346[0]) - float2(2.0);
                                                _31347[1] = (float2(3.0) + _31391) / _31346[1];
                                                _31347[2] = (_31391 / _31346[2]) + float2(2.0);
                                            }
                                            int _47489 = _31398 ? 2 : 3;
                                            int _45159;
                                            float _45162;
                                            _45162 = 0.0;
                                            _45159 = 0;
                                            float _45168;
                                            for (; _45159 < _47489; _45162 = _45168, _45159++)
                                            {
                                                _45168 = _45162;
                                                for (int _45165 = 0; _45165 < _47489; )
                                                {
                                                    _45168 += ((_31346[_45165].x * _31346[_45159].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_31394 + float2(_31347[_45165].x, _31347[_45159].y)), _31197.xy, _31197.zw), _30758).xy, _30758));
                                                    _45165++;
                                                    continue;
                                                }
                                            }
                                            _45169 = _45162 * (_31398 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _45173 = _45169;
                                        break;
                                    } while(false);
                                    _45191 = _45173;
                                    break;
                                } while(false);
                                if (_45191 <= 0.0)
                                {
                                    _45272 = float3(0.0);
                                    break;
                                }
                                float3 _45193;
                                float3 _45194;
                                _45194 = float3(1.0);
                                _45193 = float3(0.0);
                                float3 _30450;
                                float3 _31566;
                                for (int _45192 = 0; _45192 < 4; _45194 = _31566, _45193 = _30450, _45192++)
                                {
                                    float _31530 = (_5753[_45192] * 1000.0) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                                    float _31537 = (-_31530) * _31530;
                                    _31566 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_31537 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_31537 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_31537 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_31537 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_31537 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_31537 * 0.13495276868343353271484375));
                                    float3 _30443 = _30412 + (_29005 * _5753[_45192]);
                                    float _45231;
                                    do
                                    {
                                        if (_30544)
                                        {
                                            float _31626 = _526._m26[_28971].z * fast::max((_526._m15[_28971] * float4(_30443, 1.0)).w, 0.0);
                                            float4 _31650 = _526._m15[_28971] * float4((_30443 + (_8279 * (_31626 * _526._m25.x))) + (_29005 * (_31626 * _526._m25.y)), 1.0);
                                            float _31652 = _31650.w;
                                            if (_31652 <= 0.0)
                                            {
                                                _45231 = 1.0;
                                                break;
                                            }
                                            float3 _31661 = _31650.xyz / float3(_31652);
                                            float _31663 = _31661.x;
                                            bool _31664 = _31663 < 0.0;
                                            bool _31671;
                                            if (!_31664)
                                            {
                                                _31671 = _31663 > 1.0;
                                            }
                                            else
                                            {
                                                _31671 = _31664;
                                            }
                                            bool _31678;
                                            if (!_31671)
                                            {
                                                _31678 = _31661.y < 0.0;
                                            }
                                            else
                                            {
                                                _31678 = _31671;
                                            }
                                            bool _31685;
                                            if (!_31678)
                                            {
                                                _31685 = _31661.y > 1.0;
                                            }
                                            else
                                            {
                                                _31685 = _31678;
                                            }
                                            bool _31692;
                                            if (!_31685)
                                            {
                                                _31692 = _31661.z > 1.0;
                                            }
                                            else
                                            {
                                                _31692 = _31685;
                                            }
                                            if (_31692)
                                            {
                                                _45231 = 1.0;
                                                break;
                                            }
                                            float _31698 = _31661.z;
                                            float2 _31871 = _526._m26[_28971].xy + (_31661.xy * _526._m23.zw);
                                            float2 _31884 = _526._m22.xy * 0.5;
                                            float4 _31897 = float4(_526._m26[_28971].xy + _31884, (_526._m26[_28971].xy + _526._m23.zw) - _31884);
                                            float _45229;
                                            do
                                            {
                                                int _31914 = int(_526._m25.z);
                                                if (_31914 > 0)
                                                {
                                                    float2 _31948 = _526._m22.xy * _526._m25.w;
                                                    float _31950 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _31958 = 1.0 / float(_31914);
                                                    float _45227;
                                                    float _45228;
                                                    float2 _45230;
                                                    _45230 = float2(cos(_31950), sin(_31950));
                                                    _45228 = 0.0;
                                                    _45227 = 0.0;
                                                    for (int _45226 = 0; _45226 < _31914; )
                                                    {
                                                        float _31969 = (float(_45226) + 0.5) * _31958;
                                                        float2 _31973 = _45230 * sqrt(_31969);
                                                        float _31976 = 1.0 - (0.5 * _31969);
                                                        _45230 = float2((_45230.x * (-0.7373688220977783203125)) - (_45230.y * 0.675490319728851318359375), (_45230.x * 0.675490319728851318359375) + (_45230.y * (-0.7373688220977783203125)));
                                                        _45228 += _31976;
                                                        _45227 += (_31976 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_31871 + (_31973 * _31948), _31897.xy, _31897.zw), _31698).xy, _31698));
                                                        _45226++;
                                                        continue;
                                                    }
                                                    _45229 = _45227 / _45228;
                                                    break;
                                                }
                                                float _45225;
                                                do
                                                {
                                                    int _32062 = int(_526._m22.z);
                                                    if (_32062 <= 0)
                                                    {
                                                        _45225 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_31871, _31897.xy, _31897.zw), _31698).xy, _31698);
                                                        break;
                                                    }
                                                    float2 _32085 = (_31871 / _526._m22.xy) + float2(0.5);
                                                    float2 _32086 = floor(_32085);
                                                    float2 _32091 = _32085 - _32086;
                                                    float2 _32094 = _32086 - float2(0.5);
                                                    bool _32098 = _32062 == 1;
                                                    if (_32098)
                                                    {
                                                        float2 _32101 = _32091 * 2.0;
                                                        _32046[0] = float2(3.0) - _32101;
                                                        _32046[1] = float2(1.0) + _32101;
                                                        _32047[0] = ((float2(2.0) - _32091) / _32046[0]) - float2(1.0);
                                                        _32047[1] = (_32091 / _32046[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _32128 = _32091 * 3.0;
                                                        _32046[0] = float2(4.0) - _32128;
                                                        _32046[1] = float2(7.0);
                                                        _32046[2] = float2(1.0) + _32128;
                                                        _32047[0] = ((float2(3.0) - (_32091 * 2.0)) / _32046[0]) - float2(2.0);
                                                        _32047[1] = (float2(3.0) + _32091) / _32046[1];
                                                        _32047[2] = (_32091 / _32046[2]) + float2(2.0);
                                                    }
                                                    int _47491 = _32098 ? 2 : 3;
                                                    int _45215;
                                                    float _45218;
                                                    _45218 = 0.0;
                                                    _45215 = 0;
                                                    float _45224;
                                                    for (; _45215 < _47491; _45218 = _45224, _45215++)
                                                    {
                                                        _45224 = _45218;
                                                        for (int _45221 = 0; _45221 < _47491; )
                                                        {
                                                            _45224 += ((_32046[_45221].x * _32046[_45215].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_32094 + float2(_32047[_45221].x, _32047[_45215].y)), _31897.xy, _31897.zw), _31698).xy, _31698));
                                                            _45221++;
                                                            continue;
                                                        }
                                                    }
                                                    _45225 = _45218 * (_32098 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _45229 = _45225;
                                                break;
                                            } while(false);
                                            _45231 = _45229;
                                            break;
                                        }
                                        uint _31710 = _28971 - _30541;
                                        if (_31710 >= uint(_526._m21.w))
                                        {
                                            _45231 = 1.0;
                                            break;
                                        }
                                        float _31731 = _526._m27[_31710].w * length(_30443 - _526._m27[_31710].xyz);
                                        float3 _31749 = ((_30443 + (_8279 * (_31731 * _526._m25.x))) + (_29005 * (_31731 * _526._m25.y))) - _526._m27[_31710].xyz;
                                        float3 _31751 = abs(_31749);
                                        float _31753 = _31751.x;
                                        float _31755 = _31751.y;
                                        bool _31756 = _31753 >= _31755;
                                        bool _31764;
                                        if (_31756)
                                        {
                                            _31764 = _31753 >= _31751.z;
                                        }
                                        else
                                        {
                                            _31764 = _31756;
                                        }
                                        float _45195;
                                        int _45197;
                                        if (_31764)
                                        {
                                            _45197 = (_31749.x > 0.0) ? 0 : 1;
                                            _45195 = _31753;
                                        }
                                        else
                                        {
                                            float _31776 = _31751.z;
                                            bool _31777 = _31755 >= _31776;
                                            int _45198;
                                            if (_31777)
                                            {
                                                _45198 = (_31749.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _45198 = (_31749.z > 0.0) ? 4 : 5;
                                            }
                                            _45197 = _45198;
                                            _45195 = _31777 ? _31755 : _31776;
                                        }
                                        if (_45195 <= 0.0)
                                        {
                                            _45231 = 1.0;
                                            break;
                                        }
                                        float2 _31814 = float2(dot(_31749, _1517[_45197]), dot(_31749, _1526[_45197])) / float2(_45195 * _526._m24.z);
                                        float _31821 = _526._m28[_31710].z + (_526._m28[_31710].w / _45195);
                                        if (_31821 > 1.0)
                                        {
                                            _45231 = 1.0;
                                            break;
                                        }
                                        float2 _31839 = _526._m28[_31710].xy + (float2(float(spvSMod(_45197, 3)), float(_45197 / 3)) * _526._m24.xy);
                                        float2 _32234 = _31839 + (float2(0.5 + (0.5 * _31814.x), 0.5 - (0.5 * _31814.y)) * _526._m24.xy);
                                        float2 _32247 = _526._m22.xy * 0.5;
                                        float4 _32260 = float4(_31839 + _32247, (_31839 + _526._m24.xy) - _32247);
                                        float _45213;
                                        do
                                        {
                                            int _32277 = int(_526._m25.z);
                                            if (_32277 > 0)
                                            {
                                                float2 _32311 = _526._m22.xy * _526._m25.w;
                                                float _32313 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _526._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _32321 = 1.0 / float(_32277);
                                                float _45211;
                                                float _45212;
                                                float2 _45214;
                                                _45214 = float2(cos(_32313), sin(_32313));
                                                _45212 = 0.0;
                                                _45211 = 0.0;
                                                for (int _45210 = 0; _45210 < _32277; )
                                                {
                                                    float _32332 = (float(_45210) + 0.5) * _32321;
                                                    float2 _32336 = _45214 * sqrt(_32332);
                                                    float _32339 = 1.0 - (0.5 * _32332);
                                                    _45214 = float2((_45214.x * (-0.7373688220977783203125)) - (_45214.y * 0.675490319728851318359375), (_45214.x * 0.675490319728851318359375) + (_45214.y * (-0.7373688220977783203125)));
                                                    _45212 += _32339;
                                                    _45211 += (_32339 * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_32234 + (_32336 * _32311), _32260.xy, _32260.zw), _31821).xy, _31821));
                                                    _45210++;
                                                    continue;
                                                }
                                                _45213 = _45211 / _45212;
                                                break;
                                            }
                                            float _45209;
                                            do
                                            {
                                                int _32425 = int(_526._m22.z);
                                                if (_32425 <= 0)
                                                {
                                                    _45209 = spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_32234, _32260.xy, _32260.zw), _31821).xy, _31821);
                                                    break;
                                                }
                                                float2 _32448 = (_32234 / _526._m22.xy) + float2(0.5);
                                                float2 _32449 = floor(_32448);
                                                float2 _32454 = _32448 - _32449;
                                                float2 _32457 = _32449 - float2(0.5);
                                                bool _32461 = _32425 == 1;
                                                if (_32461)
                                                {
                                                    float2 _32464 = _32454 * 2.0;
                                                    _32409[0] = float2(3.0) - _32464;
                                                    _32409[1] = float2(1.0) + _32464;
                                                    _32410[0] = ((float2(2.0) - _32454) / _32409[0]) - float2(1.0);
                                                    _32410[1] = (_32454 / _32409[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _32491 = _32454 * 3.0;
                                                    _32409[0] = float2(4.0) - _32491;
                                                    _32409[1] = float2(7.0);
                                                    _32409[2] = float2(1.0) + _32491;
                                                    _32410[0] = ((float2(3.0) - (_32454 * 2.0)) / _32409[0]) - float2(2.0);
                                                    _32410[1] = (float2(3.0) + _32454) / _32409[1];
                                                    _32410[2] = (_32454 / _32409[2]) + float2(2.0);
                                                }
                                                int _47494 = _32461 ? 2 : 3;
                                                int _45199;
                                                float _45202;
                                                _45202 = 0.0;
                                                _45199 = 0;
                                                float _45208;
                                                for (; _45199 < _47494; _45202 = _45208, _45199++)
                                                {
                                                    _45208 = _45202;
                                                    for (int _45205 = 0; _45205 < _47494; )
                                                    {
                                                        _45208 += ((_32409[_45205].x * _32409[_45199].y) * spvDepthCast(_546).sample_compare(_546Smplr, float3(fast::clamp(_526._m22.xy * (_32457 + float2(_32410[_45205].x, _32410[_45199].y)), _32260.xy, _32260.zw), _31821).xy, _31821));
                                                        _45205++;
                                                        continue;
                                                    }
                                                }
                                                _45209 = _45202 * (_32461 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _45213 = _45209;
                                            break;
                                        } while(false);
                                        _45231 = _45213;
                                        break;
                                    } while(false);
                                    _30450 = _45193 + ((_45194 - _31566) * _45231);
                                }
                                _45272 = _45193;
                                break;
                            } while(false);
                            _45273 = _45272;
                        }
                        else
                        {
                            float _32593 = (1200.0 / _25875) / (0.60000002384185791015625 + (6.0 * _5649._m1.y));
                            float _32600 = (-_32593) * _32593;
                            _45273 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_32600 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_32600 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_32600 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_32600 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_32600 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_32600 * 0.13495276868343353271484375));
                        }
                        float _26109 = dot(_8279, _29005);
                        _47128 = _26069 + ((_45273 * _29036) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _26109) * fast::clamp(0.300000011920928955078125 - _26109, 0.0, 1.0)) * _44627) * 2.0));
                    }
                    else
                    {
                        _47128 = _26069;
                    }
                }
                _44983 = _45014;
                _44948 = _44950;
            }
            else
            {
                _44983 = _25962;
                _44948 = _44949;
            }
            float _26136 = fast::clamp(_44572 * mix(_5649._m2.x, _5649._m2.y, _5649._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _26140 = reflect(-_8268, _44626);
            bool _32654 = _526._m29.x > 0.5;
            float3 _44813;
            float3 _44823;
            if (_32654)
            {
                float _32748 = (_526._m29.z * _44626.x) - (_526._m29.w * _44626.z);
                float _32761 = (_526._m29.w * _44626.x) + (_526._m29.z * _44626.z);
                float _32779 = 1.09254801273345947265625 * _32748;
                spvUnsafeArray<float, 9> _40220 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _44626.y, 0.48860299587249755859375 * _32761, 0.48860299587249755859375 * _32748, _32779 * _44626.y, (1.09254801273345947265625 * _44626.y) * _32761, 0.3153919875621795654296875 * (((3.0 * _32761) * _32761) - 1.0), _32779 * _32761, 0.546274006366729736328125 * ((_32748 * _32748) - (_44626.y * _44626.y)) });
                spvUnsafeArray<float, 9> _32693 = _40220;
                float3 _44798;
                _44798 = float3(0.0);
                for (int _44797 = 0; _44797 < 9; )
                {
                    _44798 += (_4391.read(uint2((int2(496, 256) + int2(_44797, 0))), 0).xyz * _32693[_44797]);
                    _44797++;
                    continue;
                }
                float _32874 = _26140.x;
                float _32879 = _26140.z;
                float2 _32911 = float2((precise::atan2((_526._m29.z * _32874) - (_526._m29.w * _32879), -((_526._m29.w * _32874) + (_526._m29.z * _32879))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_26140.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _32843 = _26136 * 5.0;
                int _32846 = min(int(_32843), 4);
                float2 _32932 = (_32911 * float2(_4448[_32846].zw)) - float2(0.5);
                float2 _32934 = floor(_32932);
                float2 _32937 = _32932 - _32934;
                int _32940 = int(_32934.x);
                int _32943 = int(_32934.y);
                int _44799;
                if (_32940 < 0)
                {
                    _44799 = _32940 + _4448[_32846].z;
                }
                else
                {
                    _44799 = _32940;
                }
                int _44800;
                if (_44799 >= _4448[_32846].z)
                {
                    _44800 = _44799 - _4448[_32846].z;
                }
                else
                {
                    _44800 = _44799;
                }
                int _32963 = _44800 + 1;
                int _47495 = (_32963 == _4448[_32846].z) ? 0 : _32963;
                int _32978 = min((_32943 + 1), (_4448[_32846].w - 1));
                int _32980 = max(_32943, 0);
                float3 _33033 = float3(_32937.x);
                int _32853 = _32846 + 1;
                float2 _33065 = (_32911 * float2(_4448[_32853].zw)) - float2(0.5);
                float2 _33067 = floor(_33065);
                float2 _33070 = _33065 - _33067;
                int _33073 = int(_33067.x);
                int _33076 = int(_33067.y);
                int _44806;
                if (_33073 < 0)
                {
                    _44806 = _33073 + _4448[_32853].z;
                }
                else
                {
                    _44806 = _33073;
                }
                int _44807;
                if (_44806 >= _4448[_32853].z)
                {
                    _44807 = _44806 - _4448[_32853].z;
                }
                else
                {
                    _44807 = _44806;
                }
                int _33096 = _44807 + 1;
                int _47496 = (_33096 == _4448[_32853].z) ? 0 : _33096;
                int _33111 = min((_33076 + 1), (_4448[_32853].w - 1));
                int _33113 = max(_33076, 0);
                float3 _33166 = float3(_33070.x);
                float3 _32868 = mix(mix(mix(_4391.read(uint2((_4448[_32846].xy + int2(_44800, _32980))), 0).xyz, _4391.read(uint2((_4448[_32846].xy + int2(_47495, _32980))), 0).xyz, _33033), mix(_4391.read(uint2((_4448[_32846].xy + int2(_44800, _32978))), 0).xyz, _4391.read(uint2((_4448[_32846].xy + int2(_47495, _32978))), 0).xyz, _33033), float3(_32937.y)), mix(mix(_4391.read(uint2((_4448[_32853].xy + int2(_44807, _33113))), 0).xyz, _4391.read(uint2((_4448[_32853].xy + int2(_47496, _33113))), 0).xyz, _33166), mix(_4391.read(uint2((_4448[_32853].xy + int2(_44807, _33111))), 0).xyz, _4391.read(uint2((_4448[_32853].xy + int2(_47496, _33111))), 0).xyz, _33166), float3(_33070.y)), float3(_32843 - float(_32846))) * _526._m29.y;
                _44823 = _32868;
                _44813 = fast::max(_44798, float3(0.0)) * _526._m29.y;
            }
            else
            {
                float3 _33194 = mix(_526._m9.xyz, _526._m8.xyz, float3((_44626.y * 0.5) + 0.5)) * _526._m8.w;
                _44823 = mix(mix(_526._m9.xyz, _526._m8.xyz, float3((_26140.y * 0.5) + 0.5)) * _526._m8.w, _33194, float3(_26136));
                _44813 = _33194;
            }
            float3 _44914;
            if (_526._m34.y > 0.5)
            {
                int _33331 = int(_526._m34.y);
                int _33334 = int(_526._m34.x);
                float3 _44821;
                _44821 = _44813;
                float3 _47121;
                for (int _44820 = 0; _44820 < _33331; _44821 = _47121, _44820++)
                {
                    int _33346 = 8 * (_33334 + _44820);
                    float4 _33555 = as_type<float4>(_2511._m0[_33346 + 3]);
                    float4 _33599 = as_type<float4>(_2511._m0[_33346]);
                    float4 _33605 = as_type<float4>(_2511._m0[_33346 + 1]);
                    float4 _33611 = as_type<float4>(_2511._m0[_33346 + 2]);
                    float3 _33573 = _33599.xyz;
                    float _33577 = _33599.w;
                    float3 _33580 = _33605.xyz;
                    float _33584 = _33605.w;
                    float3 _33587 = _33611.xyz;
                    float _33591 = _33611.w;
                    float3 _33593 = float3(dot(_33573, in.m_4086) + _33577, dot(_33580, in.m_4086) + _33584, dot(_33587, in.m_4086) + _33591);
                    float3 _33355 = _33555.xyz;
                    float _33357 = _33555.w;
                    float _45036;
                    do
                    {
                        float3 _33623 = _33355 - abs(_33593);
                        float _33631 = fast::min(_33623.x, fast::min(_33623.y, _33623.z));
                        if (_33631 <= 0.0)
                        {
                            _45036 = 0.0;
                            break;
                        }
                        if (_33357 <= 0.0)
                        {
                            _45036 = 1.0;
                            break;
                        }
                        float _33643 = fast::min(_33631 / _33357, 1.0);
                        _45036 = (_33643 * _33643) * (3.0 - (2.0 * _33643));
                        break;
                    } while(false);
                    if (_45036 <= 0.0)
                    {
                        _47121 = _44821;
                        continue;
                    }
                    float3 _33366 = as_type<float4>(_2511._m0[_33346 + 4]).xyz;
                    float4 _33664 = as_type<float4>(_2511._m0[_33346 + 5]);
                    int _33670 = int(((device uint*)&_2511._m0[_33346 + 6])[0u]);
                    float _33680 = dot(_33573, _44626);
                    float _33686 = dot(_33580, _44626);
                    float _33692 = dot(_33587, _44626);
                    float3 _33693 = float3(_33680, _33686, _33692);
                    float3 _33386 = (in.m_4086 + (_44626 * _33664.x)) + (_8268 * _33664.y);
                    float3 _33405 = fast::clamp((((float3(dot(_33573, _33386) + _33577, dot(_33580, _33386) + _33584, dot(_33587, _33386) + _33591) + _33355) / fast::max(_33355 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _33366) - float3(0.5), float3(0.0), _33366 - float3(1.0));
                    int3 _33407 = int3(_33366);
                    int3 _33414 = min(int3(_33405), max((_33407 - int3(2)), int3(0)));
                    float3 _33418 = _33405 - float3(_33414);
                    float _33773 = 0.48860299587249755859375 * _33686;
                    float _33776 = 0.48860299587249755859375 * _33692;
                    float _33779 = 0.48860299587249755859375 * _33680;
                    float _33784 = 1.09254801273345947265625 * _33680;
                    float _33787 = _33784 * _33686;
                    float _33793 = (1.09254801273345947265625 * _33686) * _33692;
                    float _33801 = 0.3153919875621795654296875 * (((3.0 * _33692) * _33692) - 1.0);
                    float _33807 = _33784 * _33692;
                    float _33821 = 0.546274006366729736328125 * ((_33680 * _33680) - (_33686 * _33686));
                    int3 _33840 = _33407 - int3(1);
                    int3 _33841 = min(_33414, _33840);
                    int _33846 = _33407.x;
                    int _33850 = _33407.y;
                    int _33858 = _33670 + ((_33841.x + (_33846 * (_33841.y + (_33850 * _33841.z)))) * 4);
                    float3 _33861 = float3(1.0) - _33418;
                    float3 _33879 = (((((float3(_33841) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _33889 = dot(_33879 * rsqrt(fast::max(dot(_33879, _33879), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    float _33892 = _33861.x;
                    float _33894 = _33861.y;
                    float _33895 = _33892 * _33894;
                    float _33897 = _33861.z;
                    int _33921 = _33858 + 3;
                    float _33907 = ((_33895 * _33897) * ((0.25 * (_33889 * _33889)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_33921])[1u])).y > 0.5);
                    int _33951 = _33858 + 1;
                    int _33955 = _33858 + 2;
                    float2 _33967 = float2(as_type<half2>(_2511._m0[_33858].y));
                    float2 _33976 = float2(as_type<half2>(_2511._m0[_33951].x));
                    float2 _33985 = float2(as_type<half2>(_2511._m0[_33951].w));
                    float2 _33994 = float2(as_type<half2>(_2511._m0[_33955].z));
                    float3 _34082 = (((((((float3(float2(as_type<half2>(_2511._m0[_33858].x)), _33967.x) * 0.2820949852466583251953125) + (float3(_33967.y, float2(as_type<half2>(_2511._m0[_33858].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_33858].w)), _33976.x) * _33776)) + (float3(_33976.y, float2(as_type<half2>(_2511._m0[_33951].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_33951].z)), _33985.x) * _33787)) + (float3(_33985.y, float2(as_type<half2>(_2511._m0[_33955].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_33955].y)), _33994.x) * _33801)) + (float3(_33994.y, float2(as_type<half2>(_2511._m0[_33955].w))) * _33807);
                    int3 _34110 = min((_33414 + int3(1, 0, 0)), _33840);
                    int _34127 = _33670 + ((_34110.x + (_33846 * (_34110.y + (_33850 * _34110.z)))) * 4);
                    float3 _34148 = (((((float3(_34110) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _34158 = dot(_34148 * rsqrt(fast::max(dot(_34148, _34148), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    float _34164 = _33418.x * _33894;
                    int _34190 = _34127 + 3;
                    float _34176 = ((_34164 * _33897) * ((0.25 * (_34158 * _34158)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_34190])[1u])).y > 0.5);
                    int _34220 = _34127 + 1;
                    int _34224 = _34127 + 2;
                    float2 _34236 = float2(as_type<half2>(_2511._m0[_34127].y));
                    float2 _34245 = float2(as_type<half2>(_2511._m0[_34220].x));
                    float2 _34254 = float2(as_type<half2>(_2511._m0[_34220].w));
                    float2 _34263 = float2(as_type<half2>(_2511._m0[_34224].z));
                    float3 _34351 = (((((((float3(float2(as_type<half2>(_2511._m0[_34127].x)), _34236.x) * 0.2820949852466583251953125) + (float3(_34236.y, float2(as_type<half2>(_2511._m0[_34127].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_34127].w)), _34245.x) * _33776)) + (float3(_34245.y, float2(as_type<half2>(_2511._m0[_34220].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_34220].z)), _34254.x) * _33787)) + (float3(_34254.y, float2(as_type<half2>(_2511._m0[_34224].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_34224].y)), _34263.x) * _33801)) + (float3(_34263.y, float2(as_type<half2>(_2511._m0[_34224].w))) * _33807);
                    int3 _34379 = min((_33414 + int3(0, 1, 0)), _33840);
                    int _34396 = _33670 + ((_34379.x + (_33846 * (_34379.y + (_33850 * _34379.z)))) * 4);
                    float3 _34417 = (((((float3(_34379) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _34427 = dot(_34417 * rsqrt(fast::max(dot(_34417, _34417), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    float _34433 = _33892 * _33418.y;
                    int _34459 = _34396 + 3;
                    float _34445 = ((_34433 * _33897) * ((0.25 * (_34427 * _34427)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_34459])[1u])).y > 0.5);
                    int _34489 = _34396 + 1;
                    int _34493 = _34396 + 2;
                    float2 _34505 = float2(as_type<half2>(_2511._m0[_34396].y));
                    float2 _34514 = float2(as_type<half2>(_2511._m0[_34489].x));
                    float2 _34523 = float2(as_type<half2>(_2511._m0[_34489].w));
                    float2 _34532 = float2(as_type<half2>(_2511._m0[_34493].z));
                    float3 _34620 = (((((((float3(float2(as_type<half2>(_2511._m0[_34396].x)), _34505.x) * 0.2820949852466583251953125) + (float3(_34505.y, float2(as_type<half2>(_2511._m0[_34396].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_34396].w)), _34514.x) * _33776)) + (float3(_34514.y, float2(as_type<half2>(_2511._m0[_34489].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_34489].z)), _34523.x) * _33787)) + (float3(_34523.y, float2(as_type<half2>(_2511._m0[_34493].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_34493].y)), _34532.x) * _33801)) + (float3(_34532.y, float2(as_type<half2>(_2511._m0[_34493].w))) * _33807);
                    int3 _34648 = min((_33414 + int3(1, 1, 0)), _33840);
                    int _34665 = _33670 + ((_34648.x + (_33846 * (_34648.y + (_33850 * _34648.z)))) * 4);
                    float3 _34686 = (((((float3(_34648) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _34696 = dot(_34686 * rsqrt(fast::max(dot(_34686, _34686), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    float _34702 = _33418.x * _33418.y;
                    int _34728 = _34665 + 3;
                    float _34714 = ((_34702 * _33897) * ((0.25 * (_34696 * _34696)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_34728])[1u])).y > 0.5);
                    int _34758 = _34665 + 1;
                    int _34762 = _34665 + 2;
                    float2 _34774 = float2(as_type<half2>(_2511._m0[_34665].y));
                    float2 _34783 = float2(as_type<half2>(_2511._m0[_34758].x));
                    float2 _34792 = float2(as_type<half2>(_2511._m0[_34758].w));
                    float2 _34801 = float2(as_type<half2>(_2511._m0[_34762].z));
                    float3 _34889 = (((((((float3(float2(as_type<half2>(_2511._m0[_34665].x)), _34774.x) * 0.2820949852466583251953125) + (float3(_34774.y, float2(as_type<half2>(_2511._m0[_34665].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_34665].w)), _34783.x) * _33776)) + (float3(_34783.y, float2(as_type<half2>(_2511._m0[_34758].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_34758].z)), _34792.x) * _33787)) + (float3(_34792.y, float2(as_type<half2>(_2511._m0[_34762].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_34762].y)), _34801.x) * _33801)) + (float3(_34801.y, float2(as_type<half2>(_2511._m0[_34762].w))) * _33807);
                    int3 _34917 = min((_33414 + int3(0, 0, 1)), _33840);
                    int _34934 = _33670 + ((_34917.x + (_33846 * (_34917.y + (_33850 * _34917.z)))) * 4);
                    float3 _34955 = (((((float3(_34917) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _34965 = dot(_34955 * rsqrt(fast::max(dot(_34955, _34955), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    int _34997 = _34934 + 3;
                    float _34983 = ((_33895 * _33418.z) * ((0.25 * (_34965 * _34965)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_34997])[1u])).y > 0.5);
                    int _35027 = _34934 + 1;
                    int _35031 = _34934 + 2;
                    float2 _35043 = float2(as_type<half2>(_2511._m0[_34934].y));
                    float2 _35052 = float2(as_type<half2>(_2511._m0[_35027].x));
                    float2 _35061 = float2(as_type<half2>(_2511._m0[_35027].w));
                    float2 _35070 = float2(as_type<half2>(_2511._m0[_35031].z));
                    float3 _35158 = (((((((float3(float2(as_type<half2>(_2511._m0[_34934].x)), _35043.x) * 0.2820949852466583251953125) + (float3(_35043.y, float2(as_type<half2>(_2511._m0[_34934].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_34934].w)), _35052.x) * _33776)) + (float3(_35052.y, float2(as_type<half2>(_2511._m0[_35027].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_35027].z)), _35061.x) * _33787)) + (float3(_35061.y, float2(as_type<half2>(_2511._m0[_35031].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_35031].y)), _35070.x) * _33801)) + (float3(_35070.y, float2(as_type<half2>(_2511._m0[_35031].w))) * _33807);
                    float4 _33485 = (((float4((_34082 + (float3(float2(as_type<half2>(_2511._m0[_33921].x)), float2(as_type<half2>(_2511._m0[_33921].y)).x) * _33821)) * _33907, _33907) + float4((_34351 + (float3(float2(as_type<half2>(_2511._m0[_34190].x)), float2(as_type<half2>(_2511._m0[_34190].y)).x) * _33821)) * _34176, _34176)) + float4((_34620 + (float3(float2(as_type<half2>(_2511._m0[_34459].x)), float2(as_type<half2>(_2511._m0[_34459].y)).x) * _33821)) * _34445, _34445)) + float4((_34889 + (float3(float2(as_type<half2>(_2511._m0[_34728].x)), float2(as_type<half2>(_2511._m0[_34728].y)).x) * _33821)) * _34714, _34714)) + float4((_35158 + (float3(float2(as_type<half2>(_2511._m0[_34997].x)), float2(as_type<half2>(_2511._m0[_34997].y)).x) * _33821)) * _34983, _34983);
                    int3 _35186 = min((_33414 + int3(1, 0, 1)), _33840);
                    int _35203 = _33670 + ((_35186.x + (_33846 * (_35186.y + (_33850 * _35186.z)))) * 4);
                    float3 _35224 = (((((float3(_35186) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _35234 = dot(_35224 * rsqrt(fast::max(dot(_35224, _35224), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    int _35266 = _35203 + 3;
                    float _35252 = ((_34164 * _33418.z) * ((0.25 * (_35234 * _35234)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_35266])[1u])).y > 0.5);
                    int _35296 = _35203 + 1;
                    int _35300 = _35203 + 2;
                    float2 _35312 = float2(as_type<half2>(_2511._m0[_35203].y));
                    float2 _35321 = float2(as_type<half2>(_2511._m0[_35296].x));
                    float2 _35330 = float2(as_type<half2>(_2511._m0[_35296].w));
                    float2 _35339 = float2(as_type<half2>(_2511._m0[_35300].z));
                    float3 _35427 = (((((((float3(float2(as_type<half2>(_2511._m0[_35203].x)), _35312.x) * 0.2820949852466583251953125) + (float3(_35312.y, float2(as_type<half2>(_2511._m0[_35203].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_35203].w)), _35321.x) * _33776)) + (float3(_35321.y, float2(as_type<half2>(_2511._m0[_35296].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_35296].z)), _35330.x) * _33787)) + (float3(_35330.y, float2(as_type<half2>(_2511._m0[_35300].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_35300].y)), _35339.x) * _33801)) + (float3(_35339.y, float2(as_type<half2>(_2511._m0[_35300].w))) * _33807);
                    int3 _35455 = min((_33414 + int3(0, 1, 1)), _33840);
                    int _35472 = _33670 + ((_35455.x + (_33846 * (_35455.y + (_33850 * _35455.z)))) * 4);
                    float3 _35493 = (((((float3(_35455) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _35503 = dot(_35493 * rsqrt(fast::max(dot(_35493, _35493), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    int _35535 = _35472 + 3;
                    float _35521 = ((_34433 * _33418.z) * ((0.25 * (_35503 * _35503)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_35535])[1u])).y > 0.5);
                    int _35565 = _35472 + 1;
                    int _35569 = _35472 + 2;
                    float2 _35581 = float2(as_type<half2>(_2511._m0[_35472].y));
                    float2 _35590 = float2(as_type<half2>(_2511._m0[_35565].x));
                    float2 _35599 = float2(as_type<half2>(_2511._m0[_35565].w));
                    float2 _35608 = float2(as_type<half2>(_2511._m0[_35569].z));
                    float3 _35696 = (((((((float3(float2(as_type<half2>(_2511._m0[_35472].x)), _35581.x) * 0.2820949852466583251953125) + (float3(_35581.y, float2(as_type<half2>(_2511._m0[_35472].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_35472].w)), _35590.x) * _33776)) + (float3(_35590.y, float2(as_type<half2>(_2511._m0[_35565].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_35565].z)), _35599.x) * _33787)) + (float3(_35599.y, float2(as_type<half2>(_2511._m0[_35569].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_35569].y)), _35608.x) * _33801)) + (float3(_35608.y, float2(as_type<half2>(_2511._m0[_35569].w))) * _33807);
                    int3 _35724 = min((_33414 + int3(1)), _33840);
                    int _35741 = _33670 + ((_35724.x + (_33846 * (_35724.y + (_33850 * _35724.z)))) * 4);
                    float3 _35762 = (((((float3(_35724) + float3(0.5)) / _33366) * _33355) * 2.0) - _33355) - _33593;
                    float _35772 = dot(_35762 * rsqrt(fast::max(dot(_35762, _35762), 1.0000000133514319600180897396058e-10)), _33693) + 1.0;
                    int _35804 = _35741 + 3;
                    float _35790 = ((_34702 * _33418.z) * ((0.25 * (_35772 * _35772)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_35804])[1u])).y > 0.5);
                    int _35834 = _35741 + 1;
                    int _35838 = _35741 + 2;
                    float2 _35850 = float2(as_type<half2>(_2511._m0[_35741].y));
                    float2 _35859 = float2(as_type<half2>(_2511._m0[_35834].x));
                    float2 _35868 = float2(as_type<half2>(_2511._m0[_35834].w));
                    float2 _35877 = float2(as_type<half2>(_2511._m0[_35838].z));
                    float3 _35965 = (((((((float3(float2(as_type<half2>(_2511._m0[_35741].x)), _35850.x) * 0.2820949852466583251953125) + (float3(_35850.y, float2(as_type<half2>(_2511._m0[_35741].z))) * _33773)) + (float3(float2(as_type<half2>(_2511._m0[_35741].w)), _35859.x) * _33776)) + (float3(_35859.y, float2(as_type<half2>(_2511._m0[_35834].y))) * _33779)) + (float3(float2(as_type<half2>(_2511._m0[_35834].z)), _35868.x) * _33787)) + (float3(_35868.y, float2(as_type<half2>(_2511._m0[_35838].x))) * _33793)) + (float3(float2(as_type<half2>(_2511._m0[_35838].y)), _35877.x) * _33801)) + (float3(_35877.y, float2(as_type<half2>(_2511._m0[_35838].w))) * _33807);
                    float4 _33524 = ((_33485 + float4((_35427 + (float3(float2(as_type<half2>(_2511._m0[_35266].x)), float2(as_type<half2>(_2511._m0[_35266].y)).x) * _33821)) * _35252, _35252)) + float4((_35696 + (float3(float2(as_type<half2>(_2511._m0[_35535].x)), float2(as_type<half2>(_2511._m0[_35535].y)).x) * _33821)) * _35521, _35521)) + float4((_35965 + (float3(float2(as_type<half2>(_2511._m0[_35804].x)), float2(as_type<half2>(_2511._m0[_35804].y)).x) * _33821)) * _35790, _35790);
                    float _33528 = _33524.w;
                    float3 _47122;
                    if (_33528 > 9.9999997473787516355514526367188e-06)
                    {
                        _47122 = mix(_44821, (fast::max(_33524.xyz, float3(0.0)) / float3(_33528)) * _33664.z, float3(_45036));
                    }
                    else
                    {
                        _47122 = _44821;
                    }
                    _47121 = _47122;
                }
                _44914 = _44821;
            }
            else
            {
                _44914 = _44813;
            }
            float3 _44935;
            if (_526._m34.x > 0.5)
            {
                int _36013 = int(_526._m34.x);
                float _44826;
                float3 _44892;
                _44892 = float3(0.0);
                _44826 = 0.0;
                float _47126;
                float3 _47127;
                for (int _44825 = 0; _44825 < _36013; _44892 = _47127, _44826 = _47126, _44825++)
                {
                    if (_44826 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _36025 = _44825 * 8;
                    float4 _36140 = as_type<float4>(_2511._m0[_36025]);
                    float4 _36146 = as_type<float4>(_2511._m0[_36025 + 1]);
                    float4 _36152 = as_type<float4>(_2511._m0[_36025 + 2]);
                    float3 _36114 = _36140.xyz;
                    float3 _36121 = _36146.xyz;
                    float3 _36128 = _36152.xyz;
                    float3 _36134 = float3(dot(_36114, in.m_4086) + _36140.w, dot(_36121, in.m_4086) + _36146.w, dot(_36128, in.m_4086) + _36152.w);
                    float4 _36158 = as_type<float4>(_2511._m0[_36025 + 3]);
                    float _36036 = _36158.w;
                    float _44827;
                    do
                    {
                        float3 _36170 = _36158.xyz - abs(_36134);
                        float _36178 = fast::min(_36170.x, fast::min(_36170.y, _36170.z));
                        if (_36178 <= 0.0)
                        {
                            _44827 = 0.0;
                            break;
                        }
                        if (_36036 <= 0.0)
                        {
                            _44827 = 1.0;
                            break;
                        }
                        float _36190 = fast::min(_36178 / _36036, 1.0);
                        _44827 = (_36190 * _36190) * (3.0 - (2.0 * _36190));
                        break;
                    } while(false);
                    if (_44827 <= 0.0)
                    {
                        _47127 = _44892;
                        _47126 = _44826;
                        continue;
                    }
                    float4 _36205 = as_type<float4>(_2511._m0[_36025 + 4]);
                    float4 _36211 = as_type<float4>(_2511._m0[_36025 + 5]);
                    float3 _36234 = float3(dot(_36114, _26140), dot(_36121, _26140), dot(_36128, _26140));
                    float3 _44829;
                    if (_36205.w > 0.5)
                    {
                        float3 _36058 = _36205.xyz;
                        float3 _36264 = -_36058;
                        float3 _36266 = fast::clamp(_36134, _36264, _36058);
                        float3 _36276 = step(float3(9.9999999747524270787835121154785e-07), abs(_36234));
                        float3 _36286 = mix(float3(1000000015047466219876688855040.0), (mix(_36264, _36058, step(float3(0.0), _36234)) - _36266) / mix(float3(9.9999999747524270787835121154785e-07), _36234, _36276), _36276);
                        float3 _36302 = (_36266 + (_36234 * fast::max(fast::min(_36286.x, fast::min(_36286.y, _36286.z)), 0.0))) - _36211.xyz;
                        float3 _44828;
                        if (dot(_36302, _36302) > 9.9999999600419720025001879548654e-13)
                        {
                            _44828 = fast::normalize(_36302);
                        }
                        else
                        {
                            _44828 = _36234;
                        }
                        _44829 = _44828;
                    }
                    else
                    {
                        _44829 = _36234;
                    }
                    int _36319 = int(((device uint*)&_2511._m0[_36025 + 6])[0u]);
                    float2 _36369 = float2((precise::atan2(_44829.x, -_44829.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_44829.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _36335 = _26136 * 5.0;
                    int _36338 = min(int(_36335), 4);
                    int _36409 = _36319 + _2582[_36338].x;
                    float2 _36416 = (_36369 * float2(_2582[_36338].yz)) - float2(0.5);
                    float2 _36418 = floor(_36416);
                    float2 _36421 = _36416 - _36418;
                    int _36424 = int(_36418.x);
                    int _36427 = int(_36418.y);
                    int _44830;
                    if (_36424 < 0)
                    {
                        _44830 = _36424 + _2582[_36338].y;
                    }
                    else
                    {
                        _44830 = _36424;
                    }
                    int _44831;
                    if (_44830 >= _2582[_36338].y)
                    {
                        _44831 = _44830 - _2582[_36338].y;
                    }
                    else
                    {
                        _44831 = _44830;
                    }
                    int _36447 = _44831 + 1;
                    int _47497 = (_36447 == _2582[_36338].y) ? 0 : _36447;
                    int _36515 = _36409 + (max(_36427, 0) * _2582[_36338].y);
                    int _36517 = _36515 + _44831;
                    int _36519 = _36517 >> 1;
                    uint2 _44837;
                    if ((_36517 & 1) == 0)
                    {
                        _44837 = _2511._m0[_36519].xy;
                    }
                    else
                    {
                        _44837 = _2511._m0[_36519].zw;
                    }
                    int _36555 = _36515 + _47497;
                    int _36557 = _36555 >> 1;
                    uint2 _44839;
                    if ((_36555 & 1) == 0)
                    {
                        _44839 = _2511._m0[_36557].xy;
                    }
                    else
                    {
                        _44839 = _2511._m0[_36557].zw;
                    }
                    int _36591 = _36409 + (min((_36427 + 1), (_2582[_36338].z - 1)) * _2582[_36338].y);
                    int _36593 = _36591 + _44831;
                    int _36595 = _36593 >> 1;
                    uint2 _44842;
                    if ((_36593 & 1) == 0)
                    {
                        _44842 = _2511._m0[_36595].xy;
                    }
                    else
                    {
                        _44842 = _2511._m0[_36595].zw;
                    }
                    int _36631 = _36591 + _47497;
                    int _36633 = _36631 >> 1;
                    uint2 _44843;
                    if ((_36631 & 1) == 0)
                    {
                        _44843 = _2511._m0[_36633].xy;
                    }
                    else
                    {
                        _44843 = _2511._m0[_36633].zw;
                    }
                    float3 _36493 = float3(_36421.x);
                    int _36344 = _36338 + 1;
                    int _36696 = _36319 + _2582[_36344].x;
                    float2 _36703 = (_36369 * float2(_2582[_36344].yz)) - float2(0.5);
                    float2 _36705 = floor(_36703);
                    float2 _36708 = _36703 - _36705;
                    int _36711 = int(_36705.x);
                    int _36714 = int(_36705.y);
                    int _44844;
                    if (_36711 < 0)
                    {
                        _44844 = _36711 + _2582[_36344].y;
                    }
                    else
                    {
                        _44844 = _36711;
                    }
                    int _44845;
                    if (_44844 >= _2582[_36344].y)
                    {
                        _44845 = _44844 - _2582[_36344].y;
                    }
                    else
                    {
                        _44845 = _44844;
                    }
                    int _36734 = _44845 + 1;
                    int _47498 = (_36734 == _2582[_36344].y) ? 0 : _36734;
                    int _36802 = _36696 + (max(_36714, 0) * _2582[_36344].y);
                    int _36804 = _36802 + _44845;
                    int _36806 = _36804 >> 1;
                    uint2 _44851;
                    if ((_36804 & 1) == 0)
                    {
                        _44851 = _2511._m0[_36806].xy;
                    }
                    else
                    {
                        _44851 = _2511._m0[_36806].zw;
                    }
                    int _36842 = _36802 + _47498;
                    int _36844 = _36842 >> 1;
                    uint2 _44853;
                    if ((_36842 & 1) == 0)
                    {
                        _44853 = _2511._m0[_36844].xy;
                    }
                    else
                    {
                        _44853 = _2511._m0[_36844].zw;
                    }
                    int _36878 = _36696 + (min((_36714 + 1), (_2582[_36344].z - 1)) * _2582[_36344].y);
                    int _36880 = _36878 + _44845;
                    int _36882 = _36880 >> 1;
                    uint2 _44856;
                    if ((_36880 & 1) == 0)
                    {
                        _44856 = _2511._m0[_36882].xy;
                    }
                    else
                    {
                        _44856 = _2511._m0[_36882].zw;
                    }
                    int _36918 = _36878 + _47498;
                    int _36920 = _36918 >> 1;
                    uint2 _44857;
                    if ((_36918 & 1) == 0)
                    {
                        _44857 = _2511._m0[_36920].xy;
                    }
                    else
                    {
                        _44857 = _2511._m0[_36920].zw;
                    }
                    float3 _36780 = float3(_36708.x);
                    float3 _36074 = mix(mix(mix(float3(float2(as_type<half2>(_44837.x)), float2(as_type<half2>(_44837.y)).x), float3(float2(as_type<half2>(_44839.x)), float2(as_type<half2>(_44839.y)).x), _36493), mix(float3(float2(as_type<half2>(_44842.x)), float2(as_type<half2>(_44842.y)).x), float3(float2(as_type<half2>(_44843.x)), float2(as_type<half2>(_44843.y)).x), _36493), float3(_36421.y)), mix(mix(float3(float2(as_type<half2>(_44851.x)), float2(as_type<half2>(_44851.y)).x), float3(float2(as_type<half2>(_44853.x)), float2(as_type<half2>(_44853.y)).x), _36780), mix(float3(float2(as_type<half2>(_44856.x)), float2(as_type<half2>(_44856.y)).x), float3(float2(as_type<half2>(_44857.x)), float2(as_type<half2>(_44857.y)).x), _36780), float3(_36708.y)), float3(_36335 - float(_36338))) * _36211.w;
                    float _36078 = _44827 * (1.0 - _44826);
                    _47127 = _44892 + (_36074 * _36078);
                    _47126 = _44826 + _36078;
                }
                _44935 = _44892 + (_44823 * (1.0 - _44826));
            }
            else
            {
                _44935 = _44823;
            }
            float2 _44936;
            if (_32654)
            {
                _44936 = _4492.sample(_4494, (((float2(_25821, _26136) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _36987 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _26136) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _36989 = _36987.x;
                _44936 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_36989 * _36989, exp2((-9.27999973297119140625) * _25821)) * _36989) + _36987.y)) + _36987.zw;
            }
            float3 _26157 = (_25829 * _44936.x) + float3(_44936.y);
            float3 _26175 = _44983 + ((_26157 * _44935) * _44625);
            _46561 = _26175;
            _45899 = ((_44570 * (1.0 - _44571)) * ((_44948 * (float3(1.0) - _25829)) + (((float3(1.0) - _26157) * _44914) * _44625))) + _26175;
        }
        _46541 = _46561;
        _45900 = _44570;
        _45895 = _45899;
    }
    float4 _8694 = _8689.sample(_4393, _7932);
    float _8712 = -length(_8267);
    float _46105;
    if (_526._m9.w != 0.0)
    {
        float _8736 = _526._m9.w * (in.m_4086 - _526._m6.xyz).y;
        float _46102;
        if (abs(_8736) < 9.9999997473787516355514526367188e-05)
        {
            _46102 = 1.0 - (0.5 * _8736);
        }
        else
        {
            _46102 = (1.0 - exp(fast::min(-_8736, 60.0))) / _8736;
        }
        _46105 = 1.0 - exp((_8712 * (_526._m7.w * exp(fast::min((-_526._m9.w) * (_526._m6.y - _526._m6.w), 30.0)))) * _46102);
    }
    else
    {
        _46105 = 1.0 - exp(_8712 * _526._m7.w);
    }
    float3 _46536;
    if (_526._m34.z > 0.5)
    {
        float3 _46324;
        if (_526._m29.x > 0.5)
        {
            float _37065 = (_526._m29.z * _43357.x) - (_526._m29.w * _43357.z);
            float _37078 = (_526._m29.w * _43357.x) + (_526._m29.z * _43357.z);
            float _37096 = 1.09254801273345947265625 * _37065;
            spvUnsafeArray<float, 9> _40082 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _43357.y, 0.48860299587249755859375 * _37078, 0.48860299587249755859375 * _37065, _37096 * _43357.y, (1.09254801273345947265625 * _43357.y) * _37078, 0.3153919875621795654296875 * (((3.0 * _37078) * _37078) - 1.0), _37096 * _37078, 0.546274006366729736328125 * ((_37065 * _37065) - (_43357.y * _43357.y)) });
            spvUnsafeArray<float, 9> _37010 = _40082;
            float3 _46323;
            _46323 = float3(0.0);
            for (int _46322 = 0; _46322 < 9; )
            {
                _46323 += (_4391.read(uint2((int2(496, 256) + int2(_46322, 0))), 0).xyz * _37010[_46322]);
                _46322++;
                continue;
            }
            _46324 = fast::max(_46323, float3(0.0)) * _526._m29.y;
        }
        else
        {
            _46324 = mix(_526._m9.xyz, _526._m8.xyz, float3((_43357.y * 0.5) + 0.5)) * _526._m8.w;
        }
        float3 _46329;
        if (_526._m34.y > 0.5)
        {
            int _37273 = int(_526._m34.y);
            int _37276 = int(_526._m34.x);
            float3 _46328;
            _46328 = _46324;
            float3 _47248;
            for (int _46327 = 0; _46327 < _37273; _46328 = _47248, _46327++)
            {
                int _37288 = 8 * (_37276 + _46327);
                float4 _37497 = as_type<float4>(_2511._m0[_37288 + 3]);
                float4 _37541 = as_type<float4>(_2511._m0[_37288]);
                float4 _37547 = as_type<float4>(_2511._m0[_37288 + 1]);
                float4 _37553 = as_type<float4>(_2511._m0[_37288 + 2]);
                float3 _37515 = _37541.xyz;
                float _37519 = _37541.w;
                float3 _37522 = _37547.xyz;
                float _37526 = _37547.w;
                float3 _37529 = _37553.xyz;
                float _37533 = _37553.w;
                float3 _37535 = float3(dot(_37515, in.m_4086) + _37519, dot(_37522, in.m_4086) + _37526, dot(_37529, in.m_4086) + _37533);
                float3 _37297 = _37497.xyz;
                float _37299 = _37497.w;
                float _46894;
                do
                {
                    float3 _37565 = _37297 - abs(_37535);
                    float _37573 = fast::min(_37565.x, fast::min(_37565.y, _37565.z));
                    if (_37573 <= 0.0)
                    {
                        _46894 = 0.0;
                        break;
                    }
                    if (_37299 <= 0.0)
                    {
                        _46894 = 1.0;
                        break;
                    }
                    float _37585 = fast::min(_37573 / _37299, 1.0);
                    _46894 = (_37585 * _37585) * (3.0 - (2.0 * _37585));
                    break;
                } while(false);
                if (_46894 <= 0.0)
                {
                    _47248 = _46328;
                    continue;
                }
                float3 _37308 = as_type<float4>(_2511._m0[_37288 + 4]).xyz;
                float4 _37606 = as_type<float4>(_2511._m0[_37288 + 5]);
                int _37612 = int(((device uint*)&_2511._m0[_37288 + 6])[0u]);
                float _37622 = dot(_37515, _43357);
                float _37628 = dot(_37522, _43357);
                float _37634 = dot(_37529, _43357);
                float3 _37635 = float3(_37622, _37628, _37634);
                float3 _37328 = (in.m_4086 + (_43357 * _37606.x)) + (_8268 * _37606.y);
                float3 _37347 = fast::clamp((((float3(dot(_37515, _37328) + _37519, dot(_37522, _37328) + _37526, dot(_37529, _37328) + _37533) + _37297) / fast::max(_37297 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _37308) - float3(0.5), float3(0.0), _37308 - float3(1.0));
                int3 _37349 = int3(_37308);
                int3 _37356 = min(int3(_37347), max((_37349 - int3(2)), int3(0)));
                float3 _37360 = _37347 - float3(_37356);
                float _37715 = 0.48860299587249755859375 * _37628;
                float _37718 = 0.48860299587249755859375 * _37634;
                float _37721 = 0.48860299587249755859375 * _37622;
                float _37726 = 1.09254801273345947265625 * _37622;
                float _37729 = _37726 * _37628;
                float _37735 = (1.09254801273345947265625 * _37628) * _37634;
                float _37743 = 0.3153919875621795654296875 * (((3.0 * _37634) * _37634) - 1.0);
                float _37749 = _37726 * _37634;
                float _37763 = 0.546274006366729736328125 * ((_37622 * _37622) - (_37628 * _37628));
                int3 _37782 = _37349 - int3(1);
                int3 _37783 = min(_37356, _37782);
                int _37788 = _37349.x;
                int _37792 = _37349.y;
                int _37800 = _37612 + ((_37783.x + (_37788 * (_37783.y + (_37792 * _37783.z)))) * 4);
                float3 _37803 = float3(1.0) - _37360;
                float3 _37821 = (((((float3(_37783) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _37831 = dot(_37821 * rsqrt(fast::max(dot(_37821, _37821), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                float _37834 = _37803.x;
                float _37836 = _37803.y;
                float _37837 = _37834 * _37836;
                float _37839 = _37803.z;
                int _37863 = _37800 + 3;
                float _37849 = ((_37837 * _37839) * ((0.25 * (_37831 * _37831)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_37863])[1u])).y > 0.5);
                int _37893 = _37800 + 1;
                int _37897 = _37800 + 2;
                float2 _37909 = float2(as_type<half2>(_2511._m0[_37800].y));
                float2 _37918 = float2(as_type<half2>(_2511._m0[_37893].x));
                float2 _37927 = float2(as_type<half2>(_2511._m0[_37893].w));
                float2 _37936 = float2(as_type<half2>(_2511._m0[_37897].z));
                float3 _38024 = (((((((float3(float2(as_type<half2>(_2511._m0[_37800].x)), _37909.x) * 0.2820949852466583251953125) + (float3(_37909.y, float2(as_type<half2>(_2511._m0[_37800].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_37800].w)), _37918.x) * _37718)) + (float3(_37918.y, float2(as_type<half2>(_2511._m0[_37893].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_37893].z)), _37927.x) * _37729)) + (float3(_37927.y, float2(as_type<half2>(_2511._m0[_37897].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_37897].y)), _37936.x) * _37743)) + (float3(_37936.y, float2(as_type<half2>(_2511._m0[_37897].w))) * _37749);
                int3 _38052 = min((_37356 + int3(1, 0, 0)), _37782);
                int _38069 = _37612 + ((_38052.x + (_37788 * (_38052.y + (_37792 * _38052.z)))) * 4);
                float3 _38090 = (((((float3(_38052) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _38100 = dot(_38090 * rsqrt(fast::max(dot(_38090, _38090), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                float _38106 = _37360.x * _37836;
                int _38132 = _38069 + 3;
                float _38118 = ((_38106 * _37839) * ((0.25 * (_38100 * _38100)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_38132])[1u])).y > 0.5);
                int _38162 = _38069 + 1;
                int _38166 = _38069 + 2;
                float2 _38178 = float2(as_type<half2>(_2511._m0[_38069].y));
                float2 _38187 = float2(as_type<half2>(_2511._m0[_38162].x));
                float2 _38196 = float2(as_type<half2>(_2511._m0[_38162].w));
                float2 _38205 = float2(as_type<half2>(_2511._m0[_38166].z));
                float3 _38293 = (((((((float3(float2(as_type<half2>(_2511._m0[_38069].x)), _38178.x) * 0.2820949852466583251953125) + (float3(_38178.y, float2(as_type<half2>(_2511._m0[_38069].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_38069].w)), _38187.x) * _37718)) + (float3(_38187.y, float2(as_type<half2>(_2511._m0[_38162].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_38162].z)), _38196.x) * _37729)) + (float3(_38196.y, float2(as_type<half2>(_2511._m0[_38166].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_38166].y)), _38205.x) * _37743)) + (float3(_38205.y, float2(as_type<half2>(_2511._m0[_38166].w))) * _37749);
                int3 _38321 = min((_37356 + int3(0, 1, 0)), _37782);
                int _38338 = _37612 + ((_38321.x + (_37788 * (_38321.y + (_37792 * _38321.z)))) * 4);
                float3 _38359 = (((((float3(_38321) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _38369 = dot(_38359 * rsqrt(fast::max(dot(_38359, _38359), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                float _38375 = _37834 * _37360.y;
                int _38401 = _38338 + 3;
                float _38387 = ((_38375 * _37839) * ((0.25 * (_38369 * _38369)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_38401])[1u])).y > 0.5);
                int _38431 = _38338 + 1;
                int _38435 = _38338 + 2;
                float2 _38447 = float2(as_type<half2>(_2511._m0[_38338].y));
                float2 _38456 = float2(as_type<half2>(_2511._m0[_38431].x));
                float2 _38465 = float2(as_type<half2>(_2511._m0[_38431].w));
                float2 _38474 = float2(as_type<half2>(_2511._m0[_38435].z));
                float3 _38562 = (((((((float3(float2(as_type<half2>(_2511._m0[_38338].x)), _38447.x) * 0.2820949852466583251953125) + (float3(_38447.y, float2(as_type<half2>(_2511._m0[_38338].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_38338].w)), _38456.x) * _37718)) + (float3(_38456.y, float2(as_type<half2>(_2511._m0[_38431].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_38431].z)), _38465.x) * _37729)) + (float3(_38465.y, float2(as_type<half2>(_2511._m0[_38435].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_38435].y)), _38474.x) * _37743)) + (float3(_38474.y, float2(as_type<half2>(_2511._m0[_38435].w))) * _37749);
                int3 _38590 = min((_37356 + int3(1, 1, 0)), _37782);
                int _38607 = _37612 + ((_38590.x + (_37788 * (_38590.y + (_37792 * _38590.z)))) * 4);
                float3 _38628 = (((((float3(_38590) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _38638 = dot(_38628 * rsqrt(fast::max(dot(_38628, _38628), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                float _38644 = _37360.x * _37360.y;
                int _38670 = _38607 + 3;
                float _38656 = ((_38644 * _37839) * ((0.25 * (_38638 * _38638)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_38670])[1u])).y > 0.5);
                int _38700 = _38607 + 1;
                int _38704 = _38607 + 2;
                float2 _38716 = float2(as_type<half2>(_2511._m0[_38607].y));
                float2 _38725 = float2(as_type<half2>(_2511._m0[_38700].x));
                float2 _38734 = float2(as_type<half2>(_2511._m0[_38700].w));
                float2 _38743 = float2(as_type<half2>(_2511._m0[_38704].z));
                float3 _38831 = (((((((float3(float2(as_type<half2>(_2511._m0[_38607].x)), _38716.x) * 0.2820949852466583251953125) + (float3(_38716.y, float2(as_type<half2>(_2511._m0[_38607].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_38607].w)), _38725.x) * _37718)) + (float3(_38725.y, float2(as_type<half2>(_2511._m0[_38700].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_38700].z)), _38734.x) * _37729)) + (float3(_38734.y, float2(as_type<half2>(_2511._m0[_38704].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_38704].y)), _38743.x) * _37743)) + (float3(_38743.y, float2(as_type<half2>(_2511._m0[_38704].w))) * _37749);
                int3 _38859 = min((_37356 + int3(0, 0, 1)), _37782);
                int _38876 = _37612 + ((_38859.x + (_37788 * (_38859.y + (_37792 * _38859.z)))) * 4);
                float3 _38897 = (((((float3(_38859) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _38907 = dot(_38897 * rsqrt(fast::max(dot(_38897, _38897), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                int _38939 = _38876 + 3;
                float _38925 = ((_37837 * _37360.z) * ((0.25 * (_38907 * _38907)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_38939])[1u])).y > 0.5);
                int _38969 = _38876 + 1;
                int _38973 = _38876 + 2;
                float2 _38985 = float2(as_type<half2>(_2511._m0[_38876].y));
                float2 _38994 = float2(as_type<half2>(_2511._m0[_38969].x));
                float2 _39003 = float2(as_type<half2>(_2511._m0[_38969].w));
                float2 _39012 = float2(as_type<half2>(_2511._m0[_38973].z));
                float3 _39100 = (((((((float3(float2(as_type<half2>(_2511._m0[_38876].x)), _38985.x) * 0.2820949852466583251953125) + (float3(_38985.y, float2(as_type<half2>(_2511._m0[_38876].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_38876].w)), _38994.x) * _37718)) + (float3(_38994.y, float2(as_type<half2>(_2511._m0[_38969].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_38969].z)), _39003.x) * _37729)) + (float3(_39003.y, float2(as_type<half2>(_2511._m0[_38973].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_38973].y)), _39012.x) * _37743)) + (float3(_39012.y, float2(as_type<half2>(_2511._m0[_38973].w))) * _37749);
                float4 _37427 = (((float4((_38024 + (float3(float2(as_type<half2>(_2511._m0[_37863].x)), float2(as_type<half2>(_2511._m0[_37863].y)).x) * _37763)) * _37849, _37849) + float4((_38293 + (float3(float2(as_type<half2>(_2511._m0[_38132].x)), float2(as_type<half2>(_2511._m0[_38132].y)).x) * _37763)) * _38118, _38118)) + float4((_38562 + (float3(float2(as_type<half2>(_2511._m0[_38401].x)), float2(as_type<half2>(_2511._m0[_38401].y)).x) * _37763)) * _38387, _38387)) + float4((_38831 + (float3(float2(as_type<half2>(_2511._m0[_38670].x)), float2(as_type<half2>(_2511._m0[_38670].y)).x) * _37763)) * _38656, _38656)) + float4((_39100 + (float3(float2(as_type<half2>(_2511._m0[_38939].x)), float2(as_type<half2>(_2511._m0[_38939].y)).x) * _37763)) * _38925, _38925);
                int3 _39128 = min((_37356 + int3(1, 0, 1)), _37782);
                int _39145 = _37612 + ((_39128.x + (_37788 * (_39128.y + (_37792 * _39128.z)))) * 4);
                float3 _39166 = (((((float3(_39128) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _39176 = dot(_39166 * rsqrt(fast::max(dot(_39166, _39166), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                int _39208 = _39145 + 3;
                float _39194 = ((_38106 * _37360.z) * ((0.25 * (_39176 * _39176)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_39208])[1u])).y > 0.5);
                int _39238 = _39145 + 1;
                int _39242 = _39145 + 2;
                float2 _39254 = float2(as_type<half2>(_2511._m0[_39145].y));
                float2 _39263 = float2(as_type<half2>(_2511._m0[_39238].x));
                float2 _39272 = float2(as_type<half2>(_2511._m0[_39238].w));
                float2 _39281 = float2(as_type<half2>(_2511._m0[_39242].z));
                float3 _39369 = (((((((float3(float2(as_type<half2>(_2511._m0[_39145].x)), _39254.x) * 0.2820949852466583251953125) + (float3(_39254.y, float2(as_type<half2>(_2511._m0[_39145].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_39145].w)), _39263.x) * _37718)) + (float3(_39263.y, float2(as_type<half2>(_2511._m0[_39238].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_39238].z)), _39272.x) * _37729)) + (float3(_39272.y, float2(as_type<half2>(_2511._m0[_39242].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_39242].y)), _39281.x) * _37743)) + (float3(_39281.y, float2(as_type<half2>(_2511._m0[_39242].w))) * _37749);
                int3 _39397 = min((_37356 + int3(0, 1, 1)), _37782);
                int _39414 = _37612 + ((_39397.x + (_37788 * (_39397.y + (_37792 * _39397.z)))) * 4);
                float3 _39435 = (((((float3(_39397) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _39445 = dot(_39435 * rsqrt(fast::max(dot(_39435, _39435), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                int _39477 = _39414 + 3;
                float _39463 = ((_38375 * _37360.z) * ((0.25 * (_39445 * _39445)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_39477])[1u])).y > 0.5);
                int _39507 = _39414 + 1;
                int _39511 = _39414 + 2;
                float2 _39523 = float2(as_type<half2>(_2511._m0[_39414].y));
                float2 _39532 = float2(as_type<half2>(_2511._m0[_39507].x));
                float2 _39541 = float2(as_type<half2>(_2511._m0[_39507].w));
                float2 _39550 = float2(as_type<half2>(_2511._m0[_39511].z));
                float3 _39638 = (((((((float3(float2(as_type<half2>(_2511._m0[_39414].x)), _39523.x) * 0.2820949852466583251953125) + (float3(_39523.y, float2(as_type<half2>(_2511._m0[_39414].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_39414].w)), _39532.x) * _37718)) + (float3(_39532.y, float2(as_type<half2>(_2511._m0[_39507].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_39507].z)), _39541.x) * _37729)) + (float3(_39541.y, float2(as_type<half2>(_2511._m0[_39511].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_39511].y)), _39550.x) * _37743)) + (float3(_39550.y, float2(as_type<half2>(_2511._m0[_39511].w))) * _37749);
                int3 _39666 = min((_37356 + int3(1)), _37782);
                int _39683 = _37612 + ((_39666.x + (_37788 * (_39666.y + (_37792 * _39666.z)))) * 4);
                float3 _39704 = (((((float3(_39666) + float3(0.5)) / _37308) * _37297) * 2.0) - _37297) - _37535;
                float _39714 = dot(_39704 * rsqrt(fast::max(dot(_39704, _39704), 1.0000000133514319600180897396058e-10)), _37635) + 1.0;
                int _39746 = _39683 + 3;
                float _39732 = ((_38644 * _37360.z) * ((0.25 * (_39714 * _39714)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2511._m0[_39746])[1u])).y > 0.5);
                int _39776 = _39683 + 1;
                int _39780 = _39683 + 2;
                float2 _39792 = float2(as_type<half2>(_2511._m0[_39683].y));
                float2 _39801 = float2(as_type<half2>(_2511._m0[_39776].x));
                float2 _39810 = float2(as_type<half2>(_2511._m0[_39776].w));
                float2 _39819 = float2(as_type<half2>(_2511._m0[_39780].z));
                float3 _39907 = (((((((float3(float2(as_type<half2>(_2511._m0[_39683].x)), _39792.x) * 0.2820949852466583251953125) + (float3(_39792.y, float2(as_type<half2>(_2511._m0[_39683].z))) * _37715)) + (float3(float2(as_type<half2>(_2511._m0[_39683].w)), _39801.x) * _37718)) + (float3(_39801.y, float2(as_type<half2>(_2511._m0[_39776].y))) * _37721)) + (float3(float2(as_type<half2>(_2511._m0[_39776].z)), _39810.x) * _37729)) + (float3(_39810.y, float2(as_type<half2>(_2511._m0[_39780].x))) * _37735)) + (float3(float2(as_type<half2>(_2511._m0[_39780].y)), _39819.x) * _37743)) + (float3(_39819.y, float2(as_type<half2>(_2511._m0[_39780].w))) * _37749);
                float4 _37466 = ((_37427 + float4((_39369 + (float3(float2(as_type<half2>(_2511._m0[_39208].x)), float2(as_type<half2>(_2511._m0[_39208].y)).x) * _37763)) * _39194, _39194)) + float4((_39638 + (float3(float2(as_type<half2>(_2511._m0[_39477].x)), float2(as_type<half2>(_2511._m0[_39477].y)).x) * _37763)) * _39463, _39463)) + float4((_39907 + (float3(float2(as_type<half2>(_2511._m0[_39746].x)), float2(as_type<half2>(_2511._m0[_39746].y)).x) * _37763)) * _39732, _39732);
                float _37470 = _37466.w;
                float3 _47249;
                if (_37470 > 9.9999997473787516355514526367188e-06)
                {
                    _47249 = mix(_46328, (fast::max(_37466.xyz, float3(0.0)) / float3(_37470)) * _37606.z, float3(_46894));
                }
                else
                {
                    _47249 = _46328;
                }
                _47248 = _47249;
            }
            _46329 = _46328;
        }
        else
        {
            _46329 = _46324;
        }
        _46536 = _46329 * _44625;
    }
    else
    {
        _46536 = mix(mix(_45895, _45900, float3(_4730._m1.y)) + ((_4730._m5.xyz * _8694.xyz) * (float3(1.0) + in.m_8281.yzw)), _526._m7.xyz, float3(_46105));
    }
    float3 _46576;
    if (_526._m33.w > 0.5)
    {
        _46576 = _46536 / (float3(1.0) + _46536);
    }
    else
    {
        _46576 = _46536;
    }
    bool _8837 = _5649._m1.w > 0.5;
    bool _8843;
    if (_8837)
    {
        _8843 = _526._m33.w < 0.5;
    }
    else
    {
        _8843 = _8837;
    }
    float _46577;
    if (_8843)
    {
        _46577 = (-1.0) - fast::max(dot(_46541 * (1.0 - _46105), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _46577 = (in.m_7951.w * _4730._m0.w) * _42999.w;
    }
    out.m_8860 = float4(_46576, _46577);
    float2 _46893;
    do
    {
        if (in.m_8870.w <= 0.0)
        {
            _46893 = float2(0.0);
            break;
        }
        _46893 = ((in.m_8870.xy / float2(in.m_8870.w)) - (in.m_8869.xy / float2(in.m_8869.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_8868 = _46893;
    return out;
}

