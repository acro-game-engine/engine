// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 98f47708a1809643
// glsl-fnv1a64: 2d33f3637186cf8f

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

struct _385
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

struct _1510
{
    uint _m0[1];
};

struct _1772
{
    uint _m0[1];
};

struct _2378
{
    uint4 _m0[1];
};

struct _3968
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

struct _4648
{
    float4 _m0[1024];
};

struct _4682
{
    float4 _m0[1024];
};

struct _4690
{
    float4 _m0[1024];
};

struct _4782
{
    uint4 _m0[1024];
};

struct _4803
{
    uint4 _m0[1024];
};

constant float3 _26119 = {};
constant float2 _26157 = {};
constant float4 _26172 = {};

constant spvUnsafeArray<float3, 4> _991 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1308 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1317 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2451 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3682 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_6394 [[color(0)]];
    float2 m_6402 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4657 [[user(locn0)]];
    float3 m_4039 [[user(locn1)]];
    float2 m_5022 [[user(locn2)]];
    float4 m_5055 [[user(locn3)]];
    float3 m_4072 [[user(locn4)]];
    float4 m_5384 [[user(locn5)]];
    float4 m_6403 [[user(locn6)]];
    float4 m_6404 [[user(locn7)]];
    float4 m_4044 [[user(locn8)]];
    float4 m_5075 [[user(locn9)]];
    float4 m_5699 [[user(locn10)]];
    float3 m_4178 [[user(locn11)]];
    float3 m_4180 [[user(locn12)]];
    float3 m_4182 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3968& _3970 [[buffer(2)]], constant _4648& _4650 [[buffer(3)]], constant _4682& _4684 [[buffer(4)]], constant _4690& _4692 [[buffer(5)]], constant _4782& _4784 [[buffer(6)]], constant _4803& _4805 [[buffer(7)]], constant _385& _387 [[buffer(15)]], const device _2378& _2380 [[buffer(21)]], const device _1510& _1512 [[buffer(22)]], const device _1772& _1774 [[buffer(24)]], texture2d<float> _407 [[texture(0)]], texture2d<float> _5046 [[texture(1)]], texture2d<float> _5463 [[texture(2)]], texture2d<float> _4433 [[texture(3)]], texture2d<float> _4969 [[texture(4)]], texture2d<float> _6244 [[texture(5)]], texture2d<float> _3625 [[texture(6)]], texture2d<float> _3726 [[texture(7)]], sampler _407Smplr [[sampler(0)]], sampler _3627 [[sampler(1)]], sampler _3728 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5036 = float2(dot(_3970._m2.xy, in.m_5022) + _3970._m2.z, dot(_3970._m3.xy, in.m_5022) + _3970._m3.z);
    bool _5040 = _3970._m7.x > 0.0;
    float4 _26088;
    float3 _26106;
    float3 _26126;
    float2 _26145;
    float4 _26164;
    float2 _26189;
    float4 _26209;
    float2 _26236;
    float4 _26258;
    if (_5040)
    {
        float3 _6532 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * fast::normalize(in.m_4039));
        float3 _6538 = fast::max(abs(_6532) - float3(0.5), float3(0.0));
        float3 _6541 = _6538 * _6538;
        float3 _6553 = _6541 / float3(fast::max((_6541.x + _6541.y) + _6541.z, 9.9999999392252902907785028219223e-09));
        float3 _6556 = in.m_4072 * _3970._m7.x;
        float3 _6558 = dfdx(in.m_4072);
        float3 _6560 = _6558 * _3970._m7.x;
        float3 _6562 = dfdy(in.m_4072);
        float3 _6564 = _6562 * _3970._m7.x;
        bool _6623 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float2 _26076;
        if (_6623)
        {
            _26076 = _6556.yz;
        }
        else
        {
            _26076 = float2(_6556.z, -_6556.y);
        }
        float2 _6572 = _26076 + _3970._m7.zw;
        bool _6640 = _3970._m7.y > 1.5;
        float2 _26077;
        if (_6640)
        {
            _26077 = _6556.zx;
        }
        else
        {
            _26077 = _6556.xz;
        }
        float2 _6577 = _26077 + _3970._m7.zw;
        float2 _26078;
        if (_6623)
        {
            _26078 = _6556.yx;
        }
        else
        {
            _26078 = float2(_6556.x, -_6556.y);
        }
        float2 _6582 = _26078 + _3970._m7.zw;
        float2 _26079;
        if (_6623)
        {
            _26079 = _6560.yz;
        }
        else
        {
            _26079 = float2(_6560.z, -_6560.y);
        }
        float2 _26080;
        if (_6623)
        {
            _26080 = _6564.yz;
        }
        else
        {
            _26080 = float2(_6564.z, -_6564.y);
        }
        float4 _6593 = float4(_26079, _26080);
        float2 _26081;
        if (_6640)
        {
            _26081 = _6560.zx;
        }
        else
        {
            _26081 = _6560.xz;
        }
        float2 _26082;
        if (_6640)
        {
            _26082 = _6564.zx;
        }
        else
        {
            _26082 = _6564.xz;
        }
        float4 _6604 = float4(_26081, _26082);
        float2 _26083;
        if (_6623)
        {
            _26083 = _6560.yx;
        }
        else
        {
            _26083 = float2(_6560.x, -_6560.y);
        }
        float2 _26084;
        if (_6623)
        {
            _26084 = _6564.yx;
        }
        else
        {
            _26084 = float2(_6564.x, -_6564.y);
        }
        float4 _6615 = float4(_26083, _26084);
        float _6779 = _6553.x;
        float4 _26085;
        if (_6779 > 0.0)
        {
            _26085 = _5046.sample(_3627, _6572, gradient2d(_6593.xy, _6593.zw)) * _6779;
        }
        else
        {
            _26085 = float4(0.0);
        }
        float _6798 = _6553.y;
        float4 _26086;
        if (_6798 > 0.0)
        {
            _26086 = _26085 + (_5046.sample(_3627, _6577, gradient2d(_6604.xy, _6604.zw)) * _6798);
        }
        else
        {
            _26086 = _26085;
        }
        float _6817 = _6553.z;
        float4 _26087;
        if (_6817 > 0.0)
        {
            _26087 = _26086 + (_5046.sample(_3627, _6582, gradient2d(_6615.xy, _6615.zw)) * _6817);
        }
        else
        {
            _26087 = _26086;
        }
        _26258 = _6615;
        _26236 = _6582;
        _26209 = _6604;
        _26189 = _6577;
        _26164 = _6593;
        _26145 = _6572;
        _26126 = _6553;
        _26106 = _6532;
        _26088 = _26087;
    }
    else
    {
        _26258 = _26172;
        _26236 = _26157;
        _26209 = _26172;
        _26189 = _26157;
        _26164 = _26172;
        _26145 = _26157;
        _26126 = _26119;
        _26106 = _26119;
        _26088 = _5046.sample(_3627, _5036);
    }
    float3 _5079 = ((in.m_5055.xyz * _3970._m0.xyz) * _26088.xyz) * in.m_5075.xyz;
    float3 _26091;
    if (_3970._m1.x > 0.5)
    {
        float2 _5094 = floor(in.m_4657.xz * float2(0.5));
        _26091 = _5079 * ((mod(abs(_5094.x + _5094.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _26091 = _5079;
    }
    float3 _26463;
    float _27052;
    float2 _27126;
    if (_3970._m3.w > 0.5)
    {
        float3 _6894;
        float2 _6901;
        float _26089;
        do
        {
            float3 _6865 = float4(_3970._m2.w, _3970._m3.w, 0.0, 0.0).xyy;
            float3 _6868 = floor(_6865 * float3(1.52587890625e-05));
            float3 _6873 = _6865 - (_6868 * 65536.0);
            float3 _6876 = floor(_6873 * float3(0.00390625));
            float3 _6884 = _6873 - (_6876 * 256.0);
            _6894 = (float3(_6884.x, _6876.x, _6868.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6901 = float2(_6884.y, _6876.y) * float2(0.0039215688593685626983642578125);
            float _6904 = _6868.y - 128.0;
            float _6910 = floor(_6904 * 0.03125) * 0.3333333432674407958984375;
            float3 _6916 = fast::normalize(in.m_4039);
            float _6920 = dot(_6916, in.m_4044.xyz);
            float _6932 = (_6920 / fast::max(length(in.m_4044.xyz - (_6916 * _6920)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6932) < (-2.0))
            {
                _26089 = 0.0;
                break;
            }
            float3 _6940 = in.m_4072 * (4.0 * exp2(mod(_6904, 32.0) * 0.3333333432674407958984375));
            float3 _6984 = floor(_6940);
            float3 _6987 = _6940 - _6984;
            float3 _6995 = (_6987 * _6987) * (float3(3.0) - (_6987 * 2.0));
            uint3 _7062 = uint3(int3(_6984));
            uint _7075 = (((_7062.x * 1597334677u) ^ (_7062.y * 3812015801u)) ^ (_7062.z * 2798796415u)) * 1597334677u;
            uint3 _7090 = uint3(int3(_6984 + float3(1.0, 0.0, 0.0)));
            uint _7103 = (((_7090.x * 1597334677u) ^ (_7090.y * 3812015801u)) ^ (_7090.z * 2798796415u)) * 1597334677u;
            float _7004 = _6995.x;
            uint3 _7118 = uint3(int3(_6984 + float3(0.0, 1.0, 0.0)));
            uint _7131 = (((_7118.x * 1597334677u) ^ (_7118.y * 3812015801u)) ^ (_7118.z * 2798796415u)) * 1597334677u;
            uint3 _7146 = uint3(int3(_6984 + float3(1.0, 1.0, 0.0)));
            uint _7159 = (((_7146.x * 1597334677u) ^ (_7146.y * 3812015801u)) ^ (_7146.z * 2798796415u)) * 1597334677u;
            float _7020 = _6995.y;
            uint3 _7174 = uint3(int3(_6984 + float3(0.0, 0.0, 1.0)));
            uint _7187 = (((_7174.x * 1597334677u) ^ (_7174.y * 3812015801u)) ^ (_7174.z * 2798796415u)) * 1597334677u;
            uint3 _7202 = uint3(int3(_6984 + float3(1.0, 0.0, 1.0)));
            uint _7215 = (((_7202.x * 1597334677u) ^ (_7202.y * 3812015801u)) ^ (_7202.z * 2798796415u)) * 1597334677u;
            uint3 _7230 = uint3(int3(_6984 + float3(0.0, 1.0, 1.0)));
            uint _7243 = (((_7230.x * 1597334677u) ^ (_7230.y * 3812015801u)) ^ (_7230.z * 2798796415u)) * 1597334677u;
            uint3 _7258 = uint3(int3(_6984 + float3(1.0)));
            uint _7271 = (((_7258.x * 1597334677u) ^ (_7258.y * 3812015801u)) ^ (_7258.z * 2798796415u)) * 1597334677u;
            float3 _6946 = (_6940 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7297 = floor(_6946);
            float3 _7300 = _6946 - _7297;
            float3 _7308 = (_7300 * _7300) * (float3(3.0) - (_7300 * 2.0));
            uint3 _7375 = uint3(int3(_7297));
            uint _7388 = (((_7375.x * 1597334677u) ^ (_7375.y * 3812015801u)) ^ (_7375.z * 2798796415u)) * 1597334677u;
            uint3 _7403 = uint3(int3(_7297 + float3(1.0, 0.0, 0.0)));
            uint _7416 = (((_7403.x * 1597334677u) ^ (_7403.y * 3812015801u)) ^ (_7403.z * 2798796415u)) * 1597334677u;
            float _7317 = _7308.x;
            uint3 _7431 = uint3(int3(_7297 + float3(0.0, 1.0, 0.0)));
            uint _7444 = (((_7431.x * 1597334677u) ^ (_7431.y * 3812015801u)) ^ (_7431.z * 2798796415u)) * 1597334677u;
            uint3 _7459 = uint3(int3(_7297 + float3(1.0, 1.0, 0.0)));
            uint _7472 = (((_7459.x * 1597334677u) ^ (_7459.y * 3812015801u)) ^ (_7459.z * 2798796415u)) * 1597334677u;
            float _7333 = _7308.y;
            uint3 _7487 = uint3(int3(_7297 + float3(0.0, 0.0, 1.0)));
            uint _7500 = (((_7487.x * 1597334677u) ^ (_7487.y * 3812015801u)) ^ (_7487.z * 2798796415u)) * 1597334677u;
            uint3 _7515 = uint3(int3(_7297 + float3(1.0, 0.0, 1.0)));
            uint _7528 = (((_7515.x * 1597334677u) ^ (_7515.y * 3812015801u)) ^ (_7515.z * 2798796415u)) * 1597334677u;
            uint3 _7543 = uint3(int3(_7297 + float3(0.0, 1.0, 1.0)));
            uint _7556 = (((_7543.x * 1597334677u) ^ (_7543.y * 3812015801u)) ^ (_7543.z * 2798796415u)) * 1597334677u;
            uint3 _7571 = uint3(int3(_7297 + float3(1.0)));
            uint _7584 = (((_7571.x * 1597334677u) ^ (_7571.y * 3812015801u)) ^ (_7571.z * 2798796415u)) * 1597334677u;
            float _6951 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6910);
            float _6955 = ((mix(mix(mix(float((_7075 ^ (_7075 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7103 ^ (_7103 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7004), mix(float((_7131 ^ (_7131 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7159 ^ (_7159 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7004), _7020), mix(mix(float((_7187 ^ (_7187 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7215 ^ (_7215 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7004), mix(float((_7243 ^ (_7243 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7271 ^ (_7271 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7004), _7020), _6995.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7388 ^ (_7388 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7416 ^ (_7416 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7317), mix(float((_7444 ^ (_7444 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7472 ^ (_7472 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7317), _7333), mix(mix(float((_7500 ^ (_7500 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7528 ^ (_7528 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7317), mix(float((_7556 ^ (_7556 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7584 ^ (_7584 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7317), _7333), _7308.z) * 0.3499999940395355224609375)) - 0.5;
            _26089 = smoothstep(-_6951, _6951, (_6932 + (-24.450000762939453125)) + (_6955 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6910)));
            break;
        } while(false);
        _27126 = _6901;
        _27052 = _26089;
        _26463 = mix(_26091, (in.m_5055.xyz * _6894) * mix(float3(1.0), _26088.xyz * 2.0, float3(0.5)), float3(_26089));
    }
    else
    {
        _27126 = float2(0.0);
        _27052 = 0.0;
        _26463 = _26091;
    }
    float3 _5136 = fast::normalize(in.m_4039);
    bool _5140 = _3970._m6.w < (-0.5);
    float3 _26095;
    float3 _26103;
    float4 _26935;
    if (_5140)
    {
        float4 _5150 = _4969.sample(_3627, in.m_5022);
        float3 _5160 = in.m_4044.xyz - (_5136 * dot(_5136, in.m_4044.xyz));
        float3 _26094;
        if (dot(_5160, _5160) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5168 = fast::normalize(_5160);
            _26094 = fast::normalize(((_5168 * ((_5150.x * 2.0) - 1.0)) + ((cross(_5136, _5168) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * ((_5150.y * 2.0) - 1.0))) + (_5136 * ((_5150.z * 2.0) - 1.0)));
        }
        else
        {
            _26094 = _5136;
        }
        float3 _26121;
        if (_5040)
        {
            _26121 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * _26094);
        }
        else
        {
            _26121 = _26106;
        }
        _26935 = _5150;
        _26103 = _26121;
        _26095 = _26094;
    }
    else
    {
        _26935 = float4(0.5, 0.5, 1.0, 1.0);
        _26103 = _26106;
        _26095 = _5136;
    }
    bool _5224 = _3970._m6.y > 0.5;
    float3 _26281;
    if (_5224 && _5040)
    {
        bool _7631 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float3 _7634 = sign(_26103 + float3(9.9999999747524270787835121154785e-07));
        float3 _26227;
        if (_26126.x > 0.0)
        {
            bool3 _7640 = bool3(_7631);
            float3 _7641 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7640);
            float3 _7644 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7640);
            float3 _7649 = float3(_7634.x, 0.0, 0.0);
            float4 _7762 = _4433.sample(_3627, _26145, gradient2d(_26164.xy, _26164.zw));
            float3 _26177;
            if (_3970._m6.z > 0.5)
            {
                float2 _26176;
                if (_3970._m6.z > 1.5)
                {
                    _26176 = _7762.xw;
                }
                else
                {
                    _26176 = _7762.xy;
                }
                float2 _7824 = (_26176 * 2.0) - float2(1.0);
                _26177 = float3(_7824, sqrt(fast::clamp(1.0 - dot(_7824, _7824), 0.0, 1.0)));
            }
            else
            {
                _26177 = (_7762.xyz * 2.0) - float3(1.0);
            }
            float2 _7846 = _26177.xy * _3970._m4.z;
            float3 _24605 = _26177;
            _24605.x = _7846.x;
            _24605.y = _7846.y;
            float3 _7774 = float3(dot(_26103, _7641), dot(_26103, _7644), dot(_26103, _7649)) + float3(0.0, 0.0, 1.0);
            float3 _7776 = _24605 * float3(-1.0, -1.0, 1.0);
            float3 _7787 = ((_7774 * dot(_7774, _7776)) / float3(_7774.z)) - _7776;
            _26227 = (((_7641 * _7787.x) + (_7644 * _7787.y)) + (_7649 * _7787.z)) * _26126.x;
        }
        else
        {
            _26227 = float3(0.0);
        }
        float3 _26276;
        if (_26126.y > 0.0)
        {
            bool3 _7665 = bool3(_3970._m7.y > 1.5);
            float3 _7666 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7665);
            float3 _7670 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7665);
            float3 _7675 = float3(0.0, _7634.y, 0.0);
            float4 _7867 = _4433.sample(_3627, _26189, gradient2d(_26209.xy, _26209.zw));
            float3 _26221;
            if (_3970._m6.z > 0.5)
            {
                float2 _26220;
                if (_3970._m6.z > 1.5)
                {
                    _26220 = _7867.xw;
                }
                else
                {
                    _26220 = _7867.xy;
                }
                float2 _7929 = (_26220 * 2.0) - float2(1.0);
                _26221 = float3(_7929, sqrt(fast::clamp(1.0 - dot(_7929, _7929), 0.0, 1.0)));
            }
            else
            {
                _26221 = (_7867.xyz * 2.0) - float3(1.0);
            }
            float2 _7951 = _26221.xy * _3970._m4.z;
            float3 _24616 = _26221;
            _24616.x = _7951.x;
            _24616.y = _7951.y;
            float3 _7879 = float3(dot(_26103, _7666), dot(_26103, _7670), dot(_26103, _7675)) + float3(0.0, 0.0, 1.0);
            float3 _7881 = _24616 * float3(-1.0, -1.0, 1.0);
            float3 _7892 = ((_7879 * dot(_7879, _7881)) / float3(_7879.z)) - _7881;
            _26276 = _26227 + ((((_7666 * _7892.x) + (_7670 * _7892.y)) + (_7675 * _7892.z)) * _26126.y);
        }
        else
        {
            _26276 = _26227;
        }
        float3 _26277;
        if (_26126.z > 0.0)
        {
            bool3 _7690 = bool3(_7631);
            float3 _7691 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7690);
            float3 _7694 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7690);
            float3 _7699 = float3(0.0, 0.0, _7634.z);
            float4 _7972 = _4433.sample(_3627, _26236, gradient2d(_26258.xy, _26258.zw));
            float3 _26270;
            if (_3970._m6.z > 0.5)
            {
                float2 _26269;
                if (_3970._m6.z > 1.5)
                {
                    _26269 = _7972.xw;
                }
                else
                {
                    _26269 = _7972.xy;
                }
                float2 _8034 = (_26269 * 2.0) - float2(1.0);
                _26270 = float3(_8034, sqrt(fast::clamp(1.0 - dot(_8034, _8034), 0.0, 1.0)));
            }
            else
            {
                _26270 = (_7972.xyz * 2.0) - float3(1.0);
            }
            float2 _8056 = _26270.xy * _3970._m4.z;
            float3 _24627 = _26270;
            _24627.x = _8056.x;
            _24627.y = _8056.y;
            float3 _7984 = float3(dot(_26103, _7691), dot(_26103, _7694), dot(_26103, _7699)) + float3(0.0, 0.0, 1.0);
            float3 _7986 = _24627 * float3(-1.0, -1.0, 1.0);
            float3 _7997 = ((_7984 * dot(_7984, _7986)) / float3(_7984.z)) - _7986;
            _26277 = _26276 + ((((_7691 * _7997.x) + (_7694 * _7997.y)) + (_7699 * _7997.z)) * _26126.z);
        }
        else
        {
            _26277 = _26276;
        }
        float3 _7720 = cross(in.m_4178, in.m_4180);
        _26281 = fast::normalize((float3x3(cross(in.m_4180, in.m_4182), cross(in.m_4182, in.m_4178), _7720) * _26277) * ((dot(_7720, in.m_4182) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _26282;
        if (_5224)
        {
            float3 _5245 = in.m_4044.xyz - (_26095 * dot(_26095, in.m_4044.xyz));
            float3 _26283;
            if (dot(_5245, _5245) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5253 = fast::normalize(_5245);
                float4 _5268 = _4433.sample(_3627, _5036);
                float3 _26098;
                if (_3970._m6.z > 0.5)
                {
                    float2 _26097;
                    if (_3970._m6.z > 1.5)
                    {
                        _26097 = _5268.xw;
                    }
                    else
                    {
                        _26097 = _5268.xy;
                    }
                    float2 _5289 = (_26097 * 2.0) - float2(1.0);
                    _26098 = float3(_5289, sqrt(fast::clamp(1.0 - dot(_5289, _5289), 0.0, 1.0)));
                }
                else
                {
                    _26098 = (_5268.xyz * 2.0) - float3(1.0);
                }
                float2 _5311 = _26098.xy * _3970._m4.z;
                _26283 = fast::normalize(((_5253 * _5311.x) + ((cross(_26095, _5253) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * _5311.y)) + (_26095 * _26098.z));
            }
            else
            {
                _26283 = _26095;
            }
            _26282 = _26283;
        }
        else
        {
            _26282 = _26095;
        }
        _26281 = _26282;
    }
    bool _5334 = _3970._m5.w > 0.5;
    float _26278;
    if (_5334)
    {
        _26278 = fast::clamp(_3970._m1.z, 0.0, 1.0);
    }
    else
    {
        _26278 = 0.0;
    }
    bool _5352;
    if (_5334)
    {
        _5352 = !gl_FrontFacing;
    }
    else
    {
        _5352 = _5334;
    }
    float3 _26393;
    if (_5352 && (_26278 <= 0.0))
    {
        _26393 = -_26281;
    }
    else
    {
        _26393 = _26281;
    }
    float3 _5364 = fast::normalize(_387._m4.xyz);
    float3 _5370 = _387._m6.xyz - in.m_4657;
    float3 _5371 = fast::normalize(_5370);
    float3 _5376 = fast::normalize(_5364 + _5371);
    float3 _5382 = _5136 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5387 = in.m_5384.x > 0.5;
    float3 _27193;
    float _27245;
    if ((_387._m5.w > 0.5) && _5387)
    {
        float _8098;
        float _26361;
        float3 _26362;
        do
        {
            int _8090 = int(_387._m21.x);
            _8098 = dot(_387._m20.xyz, in.m_4657) + _387._m20.w;
            int _26284;
            _26284 = 0;
            for (;;)
            {
                bool _8104 = _26284 < (_8090 - 1);
                bool _8112;
                if (_8104)
                {
                    _8112 = _8098 > _387._m16[_26284];
                }
                else
                {
                    _8112 = _8104;
                }
                if (_8112)
                {
                    _26284++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8098 > _387._m16[_26284])
            {
                _26362 = float3(1.0);
                _26361 = 1.0;
                break;
            }
            float _8233;
            bool _8234;
            float _8130 = dot(_5382, _5364);
            float _8136 = sqrt(fast::max(1.0 - (_8130 * _8130), 0.0));
            float _26286;
            do
            {
                _8233 = _387._m25.z;
                _8234 = _8233 <= 0.0;
                if (_8234)
                {
                    _26286 = _387._m22.z;
                    break;
                }
                _26286 = fast::max(_387._m25.w * (length(float3(_387._m14[_26284][0].x, _387._m14[_26284][1].x, _387._m14[_26284][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                break;
            } while(false);
            float _26304;
            do
            {
                float4 _8291 = _387._m14[_26284] * float4(in.m_4657 + (_5382 * (_387._m18[_26284] * (1.0 + (_26286 * _8136)))), 1.0);
                float _8294 = _8291.x;
                bool _8295 = _8294 < 0.0;
                bool _8302;
                if (!_8295)
                {
                    _8302 = _8294 > 1.0;
                }
                else
                {
                    _8302 = _8295;
                }
                bool _8309;
                if (!_8302)
                {
                    _8309 = _8291.y < 0.0;
                }
                else
                {
                    _8309 = _8302;
                }
                bool _8316;
                if (!_8309)
                {
                    _8316 = _8291.y > 1.0;
                }
                else
                {
                    _8316 = _8309;
                }
                if (_8316)
                {
                    _26304 = 1.0;
                    break;
                }
                float2 _8329 = float2(float(_26284 & 1), float(_26284 >> 1)) * _387._m23.xy;
                float _8336 = fast::min(_8291.z, 1.0) - _387._m19[_26284];
                float2 _8359 = _8329 + (_8291.xy * _387._m23.xy);
                float2 _8372 = _387._m22.xy * 0.5;
                float4 _8385 = float4(_8329 + _8372, (_8329 + _387._m23.xy) - _8372);
                float _26302;
                do
                {
                    int _8402 = int(_8233);
                    if (_8402 > 0)
                    {
                        float2 _8436 = _387._m22.xy * _26286;
                        float _8438 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8446 = 1.0 / float(_8402);
                        float _26300;
                        float _26301;
                        float2 _26303;
                        _26303 = float2(cos(_8438), sin(_8438));
                        _26301 = 0.0;
                        _26300 = 0.0;
                        for (int _26299 = 0; _26299 < _8402; )
                        {
                            float _8457 = (float(_26299) + 0.5) * _8446;
                            float _8464 = 1.0 - (0.5 * _8457);
                            float2 _8474 = fast::clamp(_8359 + ((_26303 * sqrt(_8457)) * _8436), _8385.xy, _8385.zw);
                            _26303 = float2((_26303.x * (-0.7373688220977783203125)) - (_26303.y * 0.675490319728851318359375), (_26303.x * 0.675490319728851318359375) + (_26303.y * (-0.7373688220977783203125)));
                            _26301 += _8464;
                            _26300 += (_8464 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8474, _8336).xy, _8336));
                            _26299++;
                            continue;
                        }
                        _26302 = _26300 / _26301;
                        break;
                    }
                    float _26298;
                    do
                    {
                        int _8550 = int(_387._m22.z);
                        if (_8550 <= 0)
                        {
                            _26298 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8359, _8385.xy, _8385.zw), _8336).xy, _8336);
                            break;
                        }
                        float2 _8573 = (_8359 / _387._m22.xy) + float2(0.5);
                        float2 _8574 = floor(_8573);
                        float2 _8579 = _8573 - _8574;
                        float2 _8582 = _8574 - float2(0.5);
                        bool _8586 = _8550 == 1;
                        spvUnsafeArray<float2, 3> _8534;
                        spvUnsafeArray<float2, 3> _8535;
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
                        int _28867 = _8586 ? 2 : 3;
                        int _26288;
                        float _26291;
                        _26291 = 0.0;
                        _26288 = 0;
                        float _26297;
                        for (; _26288 < _28867; _26291 = _26297, _26288++)
                        {
                            _26297 = _26291;
                            for (int _26294 = 0; _26294 < _28867; )
                            {
                                float2 _8678 = fast::clamp(_387._m22.xy * (_8582 + float2(_8535[_26294].x, _8535[_26288].y)), _8385.xy, _8385.zw);
                                _26297 += ((_8534[_26294].x * _8534[_26288].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8678, _8336).xy, _8336));
                                _26294++;
                                continue;
                            }
                        }
                        _26298 = _26291 * (_8586 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _26302 = _26298;
                    break;
                } while(false);
                _26304 = _26302;
                break;
            } while(false);
            float3 _26356;
            float _26359;
            if (_8098 > _387._m17[_26284])
            {
                float _8172 = (_8098 - _387._m17[_26284]) / (_387._m16[_26284] - _387._m17[_26284]);
                int _8174 = _26284 + 1;
                float3 _26357;
                float _26360;
                if (_8174 < _8090)
                {
                    float _26315;
                    do
                    {
                        if (_8234)
                        {
                            _26315 = _387._m22.z;
                            break;
                        }
                        _26315 = fast::max(_387._m25.w * (length(float3(_387._m14[_8174][0].x, _387._m14[_8174][1].x, _387._m14[_8174][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                        break;
                    } while(false);
                    float _26334;
                    do
                    {
                        float4 _8777 = _387._m14[_8174] * float4(in.m_4657 + (_5382 * (_387._m18[_8174] * (1.0 + (_26315 * _8136)))), 1.0);
                        float _8780 = _8777.x;
                        bool _8781 = _8780 < 0.0;
                        bool _8788;
                        if (!_8781)
                        {
                            _8788 = _8780 > 1.0;
                        }
                        else
                        {
                            _8788 = _8781;
                        }
                        bool _8795;
                        if (!_8788)
                        {
                            _8795 = _8777.y < 0.0;
                        }
                        else
                        {
                            _8795 = _8788;
                        }
                        bool _8802;
                        if (!_8795)
                        {
                            _8802 = _8777.y > 1.0;
                        }
                        else
                        {
                            _8802 = _8795;
                        }
                        if (_8802)
                        {
                            _26334 = 1.0;
                            break;
                        }
                        float2 _8815 = float2(float(_8174 & 1), float(_8174 >> 1)) * _387._m23.xy;
                        float _8822 = fast::min(_8777.z, 1.0) - _387._m19[_8174];
                        float2 _8845 = _8815 + (_8777.xy * _387._m23.xy);
                        float2 _8858 = _387._m22.xy * 0.5;
                        float4 _8871 = float4(_8815 + _8858, (_8815 + _387._m23.xy) - _8858);
                        float _26332;
                        do
                        {
                            int _8888 = int(_8233);
                            if (_8888 > 0)
                            {
                                float2 _8922 = _387._m22.xy * _26315;
                                float _8924 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8932 = 1.0 / float(_8888);
                                float _26330;
                                float _26331;
                                float2 _26333;
                                _26333 = float2(cos(_8924), sin(_8924));
                                _26331 = 0.0;
                                _26330 = 0.0;
                                for (int _26329 = 0; _26329 < _8888; )
                                {
                                    float _8943 = (float(_26329) + 0.5) * _8932;
                                    float _8950 = 1.0 - (0.5 * _8943);
                                    float2 _8960 = fast::clamp(_8845 + ((_26333 * sqrt(_8943)) * _8922), _8871.xy, _8871.zw);
                                    _26333 = float2((_26333.x * (-0.7373688220977783203125)) - (_26333.y * 0.675490319728851318359375), (_26333.x * 0.675490319728851318359375) + (_26333.y * (-0.7373688220977783203125)));
                                    _26331 += _8950;
                                    _26330 += (_8950 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8960, _8822).xy, _8822));
                                    _26329++;
                                    continue;
                                }
                                _26332 = _26330 / _26331;
                                break;
                            }
                            float _26328;
                            do
                            {
                                int _9036 = int(_387._m22.z);
                                if (_9036 <= 0)
                                {
                                    _26328 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8845, _8871.xy, _8871.zw), _8822).xy, _8822);
                                    break;
                                }
                                float2 _9059 = (_8845 / _387._m22.xy) + float2(0.5);
                                float2 _9060 = floor(_9059);
                                float2 _9065 = _9059 - _9060;
                                float2 _9068 = _9060 - float2(0.5);
                                bool _9072 = _9036 == 1;
                                spvUnsafeArray<float2, 3> _9020;
                                spvUnsafeArray<float2, 3> _9021;
                                if (_9072)
                                {
                                    float2 _9075 = _9065 * 2.0;
                                    _9020[0] = float2(3.0) - _9075;
                                    _9020[1] = float2(1.0) + _9075;
                                    _9021[0] = ((float2(2.0) - _9065) / _9020[0]) - float2(1.0);
                                    _9021[1] = (_9065 / _9020[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9102 = _9065 * 3.0;
                                    _9020[0] = float2(4.0) - _9102;
                                    _9020[1] = float2(7.0);
                                    _9020[2] = float2(1.0) + _9102;
                                    _9021[0] = ((float2(3.0) - (_9065 * 2.0)) / _9020[0]) - float2(2.0);
                                    _9021[1] = (float2(3.0) + _9065) / _9020[1];
                                    _9021[2] = (_9065 / _9020[2]) + float2(2.0);
                                }
                                int _28869 = _9072 ? 2 : 3;
                                int _26318;
                                float _26321;
                                _26321 = 0.0;
                                _26318 = 0;
                                float _26327;
                                for (; _26318 < _28869; _26321 = _26327, _26318++)
                                {
                                    _26327 = _26321;
                                    for (int _26324 = 0; _26324 < _28869; )
                                    {
                                        float2 _9164 = fast::clamp(_387._m22.xy * (_9068 + float2(_9021[_26324].x, _9021[_26318].y)), _8871.xy, _8871.zw);
                                        _26327 += ((_9020[_26324].x * _9020[_26318].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_9164, _8822).xy, _8822));
                                        _26324++;
                                        continue;
                                    }
                                }
                                _26328 = _26321 * (_9072 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26332 = _26328;
                            break;
                        } while(false);
                        _26334 = _26332;
                        break;
                    } while(false);
                    _26360 = mix(_26304, _26334, _8172);
                    _26357 = mix(_991[_26284], _991[_8174], float3(_8172));
                }
                else
                {
                    _26360 = mix(_26304, 1.0, _8172);
                    _26357 = _991[_26284];
                }
                _26359 = _26360;
                _26356 = _26357;
            }
            else
            {
                _26359 = _26304;
                _26356 = _991[_26284];
            }
            _26362 = select(float3(1.0), _26356, bool3(_387._m22.w > 0.5));
            _26361 = _26359;
            break;
        } while(false);
        float _27246;
        if (_26361 > 0.0)
        {
            float _26442;
            do
            {
                float _9225 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_26393, _5364));
                if ((_387._m21.y < 0.5) || (_9225 <= 0.0))
                {
                    _26442 = 1.0;
                    break;
                }
                int _9236 = int(_387._m24.w);
                int2 _9239 = int2(gl_FragCoord.xy);
                float2 _9246 = float2(_9239) / float2(float(1 << _9236));
                int2 _9250 = _9239 >> int2(_9236);
                int _9253 = int(_387._m21.y);
                float _9264 = (0.004999999888241291046142578125 * _8098) + 0.001000000047497451305389404296875;
                float _9266 = 0.100000001490116119384765625 * _8098;
                float _26420;
                float _26421;
                float _26422;
                _26422 = 0.0;
                _26421 = 255.0;
                _26420 = 0.0;
                float _26428;
                float _26433;
                float _26437;
                float _28655;
                int _26419 = -1;
                float _26429 = _9266;
                for (; _26419 <= 1; _26422 = _26433, _26421 = _28655, _26420 = _26437, _26419++, _26429 = _26428)
                {
                    _26437 = _26420;
                    _26433 = _26422;
                    _26428 = _26429;
                    _28655 = _26421;
                    float _28656;
                    float _28664;
                    float _28666;
                    float _28667;
                    for (int _26424 = -1; _26424 <= 1; _26437 = _28667, _26433 = _28666, _26428 = _28664, _26424++, _28655 = _28656)
                    {
                        int2 _9281 = _9250 + int2(_26424, _26419);
                        int _9283 = _9281.x;
                        bool _9284 = _9283 < 0;
                        bool _9291;
                        if (!_9284)
                        {
                            _9291 = _9281.y < 0;
                        }
                        else
                        {
                            _9291 = _9284;
                        }
                        bool _9299;
                        if (!_9291)
                        {
                            _9299 = _9283 >= _9253;
                        }
                        else
                        {
                            _9299 = _9291;
                        }
                        if (_9299)
                        {
                            _28667 = _26437;
                            _28666 = _26433;
                            _28664 = _26428;
                            _28656 = _28655;
                            continue;
                        }
                        float2 _9308 = fast::max(float2(1.5) - abs(_9246 - float2(_9281)), float2(0.0));
                        float _9313 = _9308.x * _9308.y;
                        int _9320 = (_9281.y * _9253) + _9283;
                        float _9328 = abs(as_type<float>(_1512._m0[_9320] & 4294967040u) - _8098);
                        bool _9331 = _9328 < _26428;
                        float _28659;
                        if (_9331)
                        {
                            _28659 = float(_1512._m0[_9320] & 255u);
                        }
                        else
                        {
                            _28659 = _28655;
                        }
                        float _28872 = _9331 ? _9328 : _26428;
                        if ((_9313 <= 0.0) || (_9328 > _9264))
                        {
                            _28667 = _26437;
                            _28666 = _26433;
                            _28664 = _28872;
                            _28656 = _28659;
                            continue;
                        }
                        _28667 = _26437 + _9313;
                        _28666 = _26433 + (_9313 * float(_1512._m0[_9320] & 255u));
                        _28664 = _28872;
                        _28656 = _28659;
                    }
                }
                float _26423;
                if (_26420 > 0.0)
                {
                    _26423 = _26422 / (255.0 * _26420);
                }
                else
                {
                    _26423 = _26421 * 0.0039215688593685626983642578125;
                }
                _26442 = mix(1.0, _26423, _9225);
                break;
            } while(false);
            _27246 = _26361 * _26442;
        }
        else
        {
            _27246 = _26361;
        }
        _27245 = _27246;
        _27193 = _26463 * _26362;
    }
    else
    {
        _27245 = 1.0;
        _27193 = _26463;
    }
    float3 _5426 = _387._m5.xyz * _387._m4.w;
    bool _5430 = _3970._m6.w > 0.5;
    float _26882;
    if (_5430)
    {
        _26882 = 1.0;
    }
    else
    {
        float4 _26881;
        if (_5040)
        {
            float4 _26775;
            if (_26126.x > 0.0)
            {
                _26775 = _4969.sample(_3627, _26145, gradient2d(_26164.xy, _26164.zw)) * _26126.x;
            }
            else
            {
                _26775 = float4(0.0);
            }
            float4 _26879;
            if (_26126.y > 0.0)
            {
                _26879 = _26775 + (_4969.sample(_3627, _26189, gradient2d(_26209.xy, _26209.zw)) * _26126.y);
            }
            else
            {
                _26879 = _26775;
            }
            float4 _26880;
            if (_26126.z > 0.0)
            {
                _26880 = _26879 + (_4969.sample(_3627, _26236, gradient2d(_26258.xy, _26258.zw)) * _26126.z);
            }
            else
            {
                _26880 = _26879;
            }
            _26881 = _26880;
        }
        else
        {
            _26881 = _4969.sample(_3627, _5036);
        }
        _26882 = 1.0 + (_3970._m4.w * (_26881.x - 1.0));
    }
    float _26989;
    if (_5140)
    {
        float4 _26921;
        if (_5040)
        {
            float4 _26907;
            if (_26126.x > 0.0)
            {
                _26907 = _5463.sample(_3627, _26145, gradient2d(_26164.xy, _26164.zw)) * _26126.x;
            }
            else
            {
                _26907 = float4(0.0);
            }
            float4 _26919;
            if (_26126.y > 0.0)
            {
                _26919 = _26907 + (_5463.sample(_3627, _26189, gradient2d(_26209.xy, _26209.zw)) * _26126.y);
            }
            else
            {
                _26919 = _26907;
            }
            float4 _26920;
            if (_26126.z > 0.0)
            {
                _26920 = _26919 + (_5463.sample(_3627, _26236, gradient2d(_26258.xy, _26258.zw)) * _26126.z);
            }
            else
            {
                _26920 = _26919;
            }
            _26921 = _26920;
        }
        else
        {
            _26921 = _5463.sample(_3627, _5036);
        }
        _26989 = (1.0 + (_3970._m4.w * (_26921.x - 1.0))) * _26935.w;
    }
    else
    {
        _26989 = _26882;
    }
    float _5482 = abs(in.m_4044.w);
    float _27348;
    if (_5482 > 0.0)
    {
        _27348 = _26989 * fast::min(_5482, 1.0);
    }
    else
    {
        _27348 = _26989;
    }
    float3 _28328;
    if (!_5334)
    {
        float _5498 = dot(_26393, _5364);
        float3 _28158;
        if (_387._m29.x > 0.5)
        {
            float _9560 = (_387._m29.z * _26393.x) - (_387._m29.w * _26393.z);
            float _9573 = (_387._m29.w * _26393.x) + (_387._m29.z * _26393.z);
            float _9591 = 1.09254801273345947265625 * _9560;
            spvUnsafeArray<float, 9> _24448 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26393.y, 0.48860299587249755859375 * _9573, 0.48860299587249755859375 * _9560, _9591 * _26393.y, (1.09254801273345947265625 * _26393.y) * _9573, 0.3153919875621795654296875 * (((3.0 * _9573) * _9573) - 1.0), _9591 * _9573, 0.546274006366729736328125 * ((_9560 * _9560) - (_26393.y * _26393.y)) });
            spvUnsafeArray<float, 9> _9505 = _24448;
            float3 _28157;
            _28157 = float3(0.0);
            for (int _28156 = 0; _28156 < 9; )
            {
                _28157 += (_3625.read(uint2((int2(496, 256) + int2(_28156, 0))), 0).xyz * _9505[_28156]);
                _28156++;
                continue;
            }
            _28158 = fast::max(_28157, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28158 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26393.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _5548 = (_27193 * ((_28158 * _27348) + ((_5426 * fast::max(_5498, 0.0)) * _27245))) + ((_5426 * ((powr(fast::max(dot(_26393, _5376), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5498))) * _27245);
        float3 _28287;
        float3 _28317;
        if (_387._m34.y > 0.5)
        {
            int _9768 = int(_387._m34.y);
            int _9771 = int(_387._m34.x);
            float3 _28168;
            _28168 = _28158;
            float3 _28724;
            for (int _28167 = 0; _28167 < _9768; _28168 = _28724, _28167++)
            {
                int _9783 = 8 * (_9771 + _28167);
                float4 _9992 = as_type<float4>(_2380._m0[_9783 + 3]);
                float4 _10036 = as_type<float4>(_2380._m0[_9783]);
                float4 _10042 = as_type<float4>(_2380._m0[_9783 + 1]);
                float4 _10048 = as_type<float4>(_2380._m0[_9783 + 2]);
                float3 _10010 = _10036.xyz;
                float _10014 = _10036.w;
                float3 _10017 = _10042.xyz;
                float _10021 = _10042.w;
                float3 _10024 = _10048.xyz;
                float _10028 = _10048.w;
                float3 _10030 = float3(dot(_10010, in.m_4657) + _10014, dot(_10017, in.m_4657) + _10021, dot(_10024, in.m_4657) + _10028);
                float3 _9792 = _9992.xyz;
                float _9794 = _9992.w;
                float _28648;
                do
                {
                    float3 _10060 = _9792 - abs(_10030);
                    float _10068 = fast::min(_10060.x, fast::min(_10060.y, _10060.z));
                    if (_10068 <= 0.0)
                    {
                        _28648 = 0.0;
                        break;
                    }
                    if (_9794 <= 0.0)
                    {
                        _28648 = 1.0;
                        break;
                    }
                    float _10080 = fast::min(_10068 / _9794, 1.0);
                    _28648 = (_10080 * _10080) * (3.0 - (2.0 * _10080));
                    break;
                } while(false);
                if (_28648 <= 0.0)
                {
                    _28724 = _28168;
                    continue;
                }
                float3 _9803 = as_type<float4>(_2380._m0[_9783 + 4]).xyz;
                float4 _10101 = as_type<float4>(_2380._m0[_9783 + 5]);
                int _10107 = int(((device uint*)&_2380._m0[_9783 + 6])[0u]);
                float _10117 = dot(_10010, _26393);
                float _10123 = dot(_10017, _26393);
                float _10129 = dot(_10024, _26393);
                float3 _10130 = float3(_10117, _10123, _10129);
                float3 _9823 = (in.m_4657 + (_26393 * _10101.x)) + (_5371 * _10101.y);
                float3 _9842 = fast::clamp((((float3(dot(_10010, _9823) + _10014, dot(_10017, _9823) + _10021, dot(_10024, _9823) + _10028) + _9792) / fast::max(_9792 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9803) - float3(0.5), float3(0.0), _9803 - float3(1.0));
                int3 _9844 = int3(_9803);
                int3 _9851 = min(int3(_9842), max((_9844 - int3(2)), int3(0)));
                float3 _9855 = _9842 - float3(_9851);
                float _10210 = 0.48860299587249755859375 * _10123;
                float _10213 = 0.48860299587249755859375 * _10129;
                float _10216 = 0.48860299587249755859375 * _10117;
                float _10221 = 1.09254801273345947265625 * _10117;
                float _10224 = _10221 * _10123;
                float _10230 = (1.09254801273345947265625 * _10123) * _10129;
                float _10238 = 0.3153919875621795654296875 * (((3.0 * _10129) * _10129) - 1.0);
                float _10244 = _10221 * _10129;
                float _10258 = 0.546274006366729736328125 * ((_10117 * _10117) - (_10123 * _10123));
                int3 _10277 = _9844 - int3(1);
                int3 _10278 = min(_9851, _10277);
                int _10283 = _9844.x;
                int _10287 = _9844.y;
                int _10295 = _10107 + ((_10278.x + (_10283 * (_10278.y + (_10287 * _10278.z)))) * 4);
                float3 _10298 = float3(1.0) - _9855;
                float3 _10316 = (((((float3(_10278) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _10326 = dot(_10316 * rsqrt(fast::max(dot(_10316, _10316), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                float _10329 = _10298.x;
                float _10331 = _10298.y;
                float _10332 = _10329 * _10331;
                float _10334 = _10298.z;
                int _10358 = _10295 + 3;
                float _10344 = ((_10332 * _10334) * ((0.25 * (_10326 * _10326)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10358])[1u])).y > 0.5);
                int _10388 = _10295 + 1;
                int _10392 = _10295 + 2;
                float2 _10404 = float2(as_type<half2>(_2380._m0[_10295].y));
                float2 _10413 = float2(as_type<half2>(_2380._m0[_10388].x));
                float2 _10422 = float2(as_type<half2>(_2380._m0[_10388].w));
                float2 _10431 = float2(as_type<half2>(_2380._m0[_10392].z));
                float3 _10519 = (((((((float3(float2(as_type<half2>(_2380._m0[_10295].x)), _10404.x) * 0.2820949852466583251953125) + (float3(_10404.y, float2(as_type<half2>(_2380._m0[_10295].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10295].w)), _10413.x) * _10213)) + (float3(_10413.y, float2(as_type<half2>(_2380._m0[_10388].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_10388].z)), _10422.x) * _10224)) + (float3(_10422.y, float2(as_type<half2>(_2380._m0[_10392].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_10392].y)), _10431.x) * _10238)) + (float3(_10431.y, float2(as_type<half2>(_2380._m0[_10392].w))) * _10244);
                int3 _10547 = min((_9851 + int3(1, 0, 0)), _10277);
                int _10564 = _10107 + ((_10547.x + (_10283 * (_10547.y + (_10287 * _10547.z)))) * 4);
                float3 _10585 = (((((float3(_10547) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _10595 = dot(_10585 * rsqrt(fast::max(dot(_10585, _10585), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                float _10601 = _9855.x * _10331;
                int _10627 = _10564 + 3;
                float _10613 = ((_10601 * _10334) * ((0.25 * (_10595 * _10595)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10627])[1u])).y > 0.5);
                int _10657 = _10564 + 1;
                int _10661 = _10564 + 2;
                float2 _10673 = float2(as_type<half2>(_2380._m0[_10564].y));
                float2 _10682 = float2(as_type<half2>(_2380._m0[_10657].x));
                float2 _10691 = float2(as_type<half2>(_2380._m0[_10657].w));
                float2 _10700 = float2(as_type<half2>(_2380._m0[_10661].z));
                float3 _10788 = (((((((float3(float2(as_type<half2>(_2380._m0[_10564].x)), _10673.x) * 0.2820949852466583251953125) + (float3(_10673.y, float2(as_type<half2>(_2380._m0[_10564].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10564].w)), _10682.x) * _10213)) + (float3(_10682.y, float2(as_type<half2>(_2380._m0[_10657].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_10657].z)), _10691.x) * _10224)) + (float3(_10691.y, float2(as_type<half2>(_2380._m0[_10661].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_10661].y)), _10700.x) * _10238)) + (float3(_10700.y, float2(as_type<half2>(_2380._m0[_10661].w))) * _10244);
                int3 _10816 = min((_9851 + int3(0, 1, 0)), _10277);
                int _10833 = _10107 + ((_10816.x + (_10283 * (_10816.y + (_10287 * _10816.z)))) * 4);
                float3 _10854 = (((((float3(_10816) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _10864 = dot(_10854 * rsqrt(fast::max(dot(_10854, _10854), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                float _10870 = _10329 * _9855.y;
                int _10896 = _10833 + 3;
                float _10882 = ((_10870 * _10334) * ((0.25 * (_10864 * _10864)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10896])[1u])).y > 0.5);
                int _10926 = _10833 + 1;
                int _10930 = _10833 + 2;
                float2 _10942 = float2(as_type<half2>(_2380._m0[_10833].y));
                float2 _10951 = float2(as_type<half2>(_2380._m0[_10926].x));
                float2 _10960 = float2(as_type<half2>(_2380._m0[_10926].w));
                float2 _10969 = float2(as_type<half2>(_2380._m0[_10930].z));
                float3 _11057 = (((((((float3(float2(as_type<half2>(_2380._m0[_10833].x)), _10942.x) * 0.2820949852466583251953125) + (float3(_10942.y, float2(as_type<half2>(_2380._m0[_10833].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10833].w)), _10951.x) * _10213)) + (float3(_10951.y, float2(as_type<half2>(_2380._m0[_10926].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_10926].z)), _10960.x) * _10224)) + (float3(_10960.y, float2(as_type<half2>(_2380._m0[_10930].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_10930].y)), _10969.x) * _10238)) + (float3(_10969.y, float2(as_type<half2>(_2380._m0[_10930].w))) * _10244);
                int3 _11085 = min((_9851 + int3(1, 1, 0)), _10277);
                int _11102 = _10107 + ((_11085.x + (_10283 * (_11085.y + (_10287 * _11085.z)))) * 4);
                float3 _11123 = (((((float3(_11085) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _11133 = dot(_11123 * rsqrt(fast::max(dot(_11123, _11123), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                float _11139 = _9855.x * _9855.y;
                int _11165 = _11102 + 3;
                float _11151 = ((_11139 * _10334) * ((0.25 * (_11133 * _11133)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11165])[1u])).y > 0.5);
                int _11195 = _11102 + 1;
                int _11199 = _11102 + 2;
                float2 _11211 = float2(as_type<half2>(_2380._m0[_11102].y));
                float2 _11220 = float2(as_type<half2>(_2380._m0[_11195].x));
                float2 _11229 = float2(as_type<half2>(_2380._m0[_11195].w));
                float2 _11238 = float2(as_type<half2>(_2380._m0[_11199].z));
                float3 _11326 = (((((((float3(float2(as_type<half2>(_2380._m0[_11102].x)), _11211.x) * 0.2820949852466583251953125) + (float3(_11211.y, float2(as_type<half2>(_2380._m0[_11102].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11102].w)), _11220.x) * _10213)) + (float3(_11220.y, float2(as_type<half2>(_2380._m0[_11195].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_11195].z)), _11229.x) * _10224)) + (float3(_11229.y, float2(as_type<half2>(_2380._m0[_11199].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_11199].y)), _11238.x) * _10238)) + (float3(_11238.y, float2(as_type<half2>(_2380._m0[_11199].w))) * _10244);
                int3 _11354 = min((_9851 + int3(0, 0, 1)), _10277);
                int _11371 = _10107 + ((_11354.x + (_10283 * (_11354.y + (_10287 * _11354.z)))) * 4);
                float3 _11392 = (((((float3(_11354) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _11402 = dot(_11392 * rsqrt(fast::max(dot(_11392, _11392), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                int _11434 = _11371 + 3;
                float _11420 = ((_10332 * _9855.z) * ((0.25 * (_11402 * _11402)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11434])[1u])).y > 0.5);
                int _11464 = _11371 + 1;
                int _11468 = _11371 + 2;
                float2 _11480 = float2(as_type<half2>(_2380._m0[_11371].y));
                float2 _11489 = float2(as_type<half2>(_2380._m0[_11464].x));
                float2 _11498 = float2(as_type<half2>(_2380._m0[_11464].w));
                float2 _11507 = float2(as_type<half2>(_2380._m0[_11468].z));
                float3 _11595 = (((((((float3(float2(as_type<half2>(_2380._m0[_11371].x)), _11480.x) * 0.2820949852466583251953125) + (float3(_11480.y, float2(as_type<half2>(_2380._m0[_11371].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11371].w)), _11489.x) * _10213)) + (float3(_11489.y, float2(as_type<half2>(_2380._m0[_11464].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_11464].z)), _11498.x) * _10224)) + (float3(_11498.y, float2(as_type<half2>(_2380._m0[_11468].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_11468].y)), _11507.x) * _10238)) + (float3(_11507.y, float2(as_type<half2>(_2380._m0[_11468].w))) * _10244);
                float4 _9922 = (((float4((_10519 + (float3(float2(as_type<half2>(_2380._m0[_10358].x)), float2(as_type<half2>(_2380._m0[_10358].y)).x) * _10258)) * _10344, _10344) + float4((_10788 + (float3(float2(as_type<half2>(_2380._m0[_10627].x)), float2(as_type<half2>(_2380._m0[_10627].y)).x) * _10258)) * _10613, _10613)) + float4((_11057 + (float3(float2(as_type<half2>(_2380._m0[_10896].x)), float2(as_type<half2>(_2380._m0[_10896].y)).x) * _10258)) * _10882, _10882)) + float4((_11326 + (float3(float2(as_type<half2>(_2380._m0[_11165].x)), float2(as_type<half2>(_2380._m0[_11165].y)).x) * _10258)) * _11151, _11151)) + float4((_11595 + (float3(float2(as_type<half2>(_2380._m0[_11434].x)), float2(as_type<half2>(_2380._m0[_11434].y)).x) * _10258)) * _11420, _11420);
                int3 _11623 = min((_9851 + int3(1, 0, 1)), _10277);
                int _11640 = _10107 + ((_11623.x + (_10283 * (_11623.y + (_10287 * _11623.z)))) * 4);
                float3 _11661 = (((((float3(_11623) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _11671 = dot(_11661 * rsqrt(fast::max(dot(_11661, _11661), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                int _11703 = _11640 + 3;
                float _11689 = ((_10601 * _9855.z) * ((0.25 * (_11671 * _11671)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11703])[1u])).y > 0.5);
                int _11733 = _11640 + 1;
                int _11737 = _11640 + 2;
                float2 _11749 = float2(as_type<half2>(_2380._m0[_11640].y));
                float2 _11758 = float2(as_type<half2>(_2380._m0[_11733].x));
                float2 _11767 = float2(as_type<half2>(_2380._m0[_11733].w));
                float2 _11776 = float2(as_type<half2>(_2380._m0[_11737].z));
                float3 _11864 = (((((((float3(float2(as_type<half2>(_2380._m0[_11640].x)), _11749.x) * 0.2820949852466583251953125) + (float3(_11749.y, float2(as_type<half2>(_2380._m0[_11640].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11640].w)), _11758.x) * _10213)) + (float3(_11758.y, float2(as_type<half2>(_2380._m0[_11733].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_11733].z)), _11767.x) * _10224)) + (float3(_11767.y, float2(as_type<half2>(_2380._m0[_11737].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_11737].y)), _11776.x) * _10238)) + (float3(_11776.y, float2(as_type<half2>(_2380._m0[_11737].w))) * _10244);
                int3 _11892 = min((_9851 + int3(0, 1, 1)), _10277);
                int _11909 = _10107 + ((_11892.x + (_10283 * (_11892.y + (_10287 * _11892.z)))) * 4);
                float3 _11930 = (((((float3(_11892) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _11940 = dot(_11930 * rsqrt(fast::max(dot(_11930, _11930), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                int _11972 = _11909 + 3;
                float _11958 = ((_10870 * _9855.z) * ((0.25 * (_11940 * _11940)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11972])[1u])).y > 0.5);
                int _12002 = _11909 + 1;
                int _12006 = _11909 + 2;
                float2 _12018 = float2(as_type<half2>(_2380._m0[_11909].y));
                float2 _12027 = float2(as_type<half2>(_2380._m0[_12002].x));
                float2 _12036 = float2(as_type<half2>(_2380._m0[_12002].w));
                float2 _12045 = float2(as_type<half2>(_2380._m0[_12006].z));
                float3 _12133 = (((((((float3(float2(as_type<half2>(_2380._m0[_11909].x)), _12018.x) * 0.2820949852466583251953125) + (float3(_12018.y, float2(as_type<half2>(_2380._m0[_11909].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11909].w)), _12027.x) * _10213)) + (float3(_12027.y, float2(as_type<half2>(_2380._m0[_12002].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_12002].z)), _12036.x) * _10224)) + (float3(_12036.y, float2(as_type<half2>(_2380._m0[_12006].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_12006].y)), _12045.x) * _10238)) + (float3(_12045.y, float2(as_type<half2>(_2380._m0[_12006].w))) * _10244);
                int3 _12161 = min((_9851 + int3(1)), _10277);
                int _12178 = _10107 + ((_12161.x + (_10283 * (_12161.y + (_10287 * _12161.z)))) * 4);
                float3 _12199 = (((((float3(_12161) + float3(0.5)) / _9803) * _9792) * 2.0) - _9792) - _10030;
                float _12209 = dot(_12199 * rsqrt(fast::max(dot(_12199, _12199), 1.0000000133514319600180897396058e-10)), _10130) + 1.0;
                int _12241 = _12178 + 3;
                float _12227 = ((_11139 * _9855.z) * ((0.25 * (_12209 * _12209)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_12241])[1u])).y > 0.5);
                int _12271 = _12178 + 1;
                int _12275 = _12178 + 2;
                float2 _12287 = float2(as_type<half2>(_2380._m0[_12178].y));
                float2 _12296 = float2(as_type<half2>(_2380._m0[_12271].x));
                float2 _12305 = float2(as_type<half2>(_2380._m0[_12271].w));
                float2 _12314 = float2(as_type<half2>(_2380._m0[_12275].z));
                float3 _12402 = (((((((float3(float2(as_type<half2>(_2380._m0[_12178].x)), _12287.x) * 0.2820949852466583251953125) + (float3(_12287.y, float2(as_type<half2>(_2380._m0[_12178].z))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_12178].w)), _12296.x) * _10213)) + (float3(_12296.y, float2(as_type<half2>(_2380._m0[_12271].y))) * _10216)) + (float3(float2(as_type<half2>(_2380._m0[_12271].z)), _12305.x) * _10224)) + (float3(_12305.y, float2(as_type<half2>(_2380._m0[_12275].x))) * _10230)) + (float3(float2(as_type<half2>(_2380._m0[_12275].y)), _12314.x) * _10238)) + (float3(_12314.y, float2(as_type<half2>(_2380._m0[_12275].w))) * _10244);
                float4 _9961 = ((_9922 + float4((_11864 + (float3(float2(as_type<half2>(_2380._m0[_11703].x)), float2(as_type<half2>(_2380._m0[_11703].y)).x) * _10258)) * _11689, _11689)) + float4((_12133 + (float3(float2(as_type<half2>(_2380._m0[_11972].x)), float2(as_type<half2>(_2380._m0[_11972].y)).x) * _10258)) * _11958, _11958)) + float4((_12402 + (float3(float2(as_type<half2>(_2380._m0[_12241].x)), float2(as_type<half2>(_2380._m0[_12241].y)).x) * _10258)) * _12227, _12227);
                float _9965 = _9961.w;
                float3 _28725;
                if (_9965 > 9.9999997473787516355514526367188e-06)
                {
                    _28725 = mix(_28168, (fast::max(_9961.xyz, float3(0.0)) / float3(_9965)) * _10101.z, float3(_28648));
                }
                else
                {
                    _28725 = _28168;
                }
                _28724 = _28725;
            }
            _28317 = _5548 + ((_27193 * (_28168 - _28158)) * _27348);
            _28287 = _28168;
        }
        else
        {
            _28317 = _5548;
            _28287 = _28158;
        }
        bool _28214;
        float _28237;
        float3 _28246;
        float _28265;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _28265 = 1.0;
                _28246 = float3(0.0);
                _28237 = 1.0;
                _28214 = false;
                break;
            }
            int _12463 = int(_387._m35.x);
            int _12466 = int(_387._m35.y);
            int _12469 = _12463 * _12466;
            int _12726 = int(_387._m35.w + 0.5);
            float _12479 = float(1 << int(_387._m35.z));
            float2 _12481 = float2(int2(gl_FragCoord.xy)) / float2(_12479);
            int2 _12484 = int2(floor(_12481));
            float2 _12488 = _12481 - float2(_12484);
            float _12494 = length(_5370);
            float _12499 = fwidth(_12494);
            float _12507 = ((0.00999999977648258209228515625 * _12494) + 0.00999999977648258209228515625) + ((1.5 * _12499) * _12479);
            float _28173;
            float _28174;
            float3 _28177;
            float _28180;
            _28180 = 0.0;
            _28177 = float3(0.0);
            _28174 = 0.0;
            _28173 = 0.0;
            float _28735;
            float _28740;
            float3 _28749;
            float _28752;
            for (int _28172 = 0; _28172 < 4; _28180 = _28752, _28177 = _28749, _28174 = _28740, _28173 = _28735, _28172++)
            {
                int2 _12517 = int2(_28172 & 1, _28172 >> 1);
                int2 _12526 = min((_12484 + _12517), int2(_12463 - 1, _12466 - 1));
                int _12533 = (_12526.y * _12463) + _12526.x;
                if (abs(as_type<float>(_1774._m0[_12533] & 4294967040u) - _12494) > _12507)
                {
                    _28752 = _28180;
                    _28749 = _28177;
                    _28740 = _28174;
                    _28735 = _28173;
                    continue;
                }
                float2 _12552 = mix(float2(1.0) - _12488, _12488, float2(_12517));
                float _12558 = fast::max(_12552.x * _12552.y, 0.00999999977648258209228515625);
                float3 _28751;
                float _28754;
                if ((_12726 & 2) != 0)
                {
                    int _12593 = (2 * _12469) + _12533;
                    _28754 = _28180 + (_12558 * as_type<float>(_1774._m0[(3 * _12469) + _12533]));
                    _28751 = _28177 + ((float3(float(_1774._m0[_12593] & 511u), float((_1774._m0[_12593] >> uint(9)) & 511u), float((_1774._m0[_12593] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_12593] >> uint(27)) - 24))) * _12558);
                }
                else
                {
                    _28754 = _28180;
                    _28751 = _28177;
                }
                _28752 = _28754;
                _28749 = _28751;
                _28740 = _28174 + (_12558 * float(_1774._m0[_12533] & 255u));
                _28735 = _28173 + _12558;
            }
            if (_28173 < 9.9999997473787516355514526367188e-05)
            {
                _28265 = 1.0;
                _28246 = float3(0.0);
                _28237 = 1.0;
                _28214 = false;
                break;
            }
            _28265 = _28174 / (255.0 * _28173);
            _28246 = _28177 / float3(_28173);
            _28237 = _28180 / _28173;
            _28214 = true;
            break;
        } while(false);
        float3 _28330;
        if (_28214)
        {
            float3 _28298;
            do
            {
                int _12891 = int(_387._m35.w + 0.5);
                float3 _28297;
                if ((_12891 & 1) != 0)
                {
                    _28297 = fast::max(float3(_28265), ((((((_27193 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _28265) + ((_27193 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _28265) + ((_27193 * 2.755199909210205078125) + float3(0.69029998779296875))) * _28265);
                }
                else
                {
                    _28297 = float3(1.0);
                }
                float3 _12865 = _28287 * _28297;
                if ((_12891 & 2) == 0)
                {
                    _28298 = _12865;
                    break;
                }
                _28298 = mix(_12865, _28246 + (_12865 * _28237), float3(_387._m36.y));
                break;
            } while(false);
            _28330 = _28317 + ((_27193 * (_28298 - _28287)) * _27348);
        }
        else
        {
            _28330 = _28317;
        }
        float3 _28329;
        if (_387._m13.w > 0.5)
        {
            float2 _12950 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _12978 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _12950.y) * _387._m13.x) + _12950.x);
            uint _12980 = _12978 >> uint(2);
            uint _12982 = _12978 & 3u;
            uint _12986 = _4784._m0[_12980][_12982] & 65535u;
            uint _12988 = _4784._m0[_12980][_12982] >> uint(16);
            float3 _28331;
            _28331 = _28330;
            float3 _5676;
            spvUnsafeArray<float2, 3> _13552;
            spvUnsafeArray<float2, 3> _13553;
            spvUnsafeArray<float2, 3> _13915;
            spvUnsafeArray<float2, 3> _13916;
            for (uint _28327 = _12986; _28327 < (_12986 + _12988); _28331 = _5676, _28327++)
            {
                uint _12994 = _28327 / 3u;
                uint _13007 = (_4805._m0[_12994 >> uint(2)][_12994 & 3u] >> ((_28327 - (_12994 * 3u)) * 10u)) & 1023u;
                float3 _13024 = _4650._m0[_13007].xyz - in.m_4657;
                float _13027 = dot(_13024, _13024);
                float _13031 = _13027 * _4650._m0[_13007].w;
                float _13036 = fast::clamp(1.0 - (_13031 * _13031), 0.0, 1.0);
                float3 _13041 = _13024 * rsqrt(fast::max(_13027, 9.9999999392252902907785028219223e-09));
                float _13059 = fast::clamp((dot(-_13041, _4692._m0[_13007].xyz) * _4684._m0[_13007].w) + _4692._m0[_13007].w, 0.0, 1.0);
                float3 _13072 = _4684._m0[_13007].xyz * ((((_13036 * _13036) * _13059) * _13059) / fast::max(_13027, 9.9999997473787516355514526367188e-05));
                float3 _28605;
                if (_5387)
                {
                    float _28542;
                    do
                    {
                        uint _13110 = uint(_387._m21.z);
                        if (_13007 < _13110)
                        {
                            float _13132 = _387._m26[_13007].z * fast::max((_387._m15[_13007] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _13156 = _387._m15[_13007] * float4((in.m_4657 + (_5382 * (_13132 * _387._m25.x))) + (_13041 * (_13132 * _387._m25.y)), 1.0);
                            float _13158 = _13156.w;
                            if (_13158 <= 0.0)
                            {
                                _28542 = 1.0;
                                break;
                            }
                            float3 _13167 = _13156.xyz / float3(_13158);
                            float _13169 = _13167.x;
                            bool _13170 = _13169 < 0.0;
                            bool _13177;
                            if (!_13170)
                            {
                                _13177 = _13169 > 1.0;
                            }
                            else
                            {
                                _13177 = _13170;
                            }
                            bool _13184;
                            if (!_13177)
                            {
                                _13184 = _13167.y < 0.0;
                            }
                            else
                            {
                                _13184 = _13177;
                            }
                            bool _13191;
                            if (!_13184)
                            {
                                _13191 = _13167.y > 1.0;
                            }
                            else
                            {
                                _13191 = _13184;
                            }
                            bool _13198;
                            if (!_13191)
                            {
                                _13198 = _13167.z > 1.0;
                            }
                            else
                            {
                                _13198 = _13191;
                            }
                            if (_13198)
                            {
                                _28542 = 1.0;
                                break;
                            }
                            float _13204 = _13167.z;
                            float2 _13377 = _387._m26[_13007].xy + (_13167.xy * _387._m23.zw);
                            float2 _13390 = _387._m22.xy * 0.5;
                            float4 _13403 = float4(_387._m26[_13007].xy + _13390, (_387._m26[_13007].xy + _387._m23.zw) - _13390);
                            float _28540;
                            do
                            {
                                int _13420 = int(_387._m25.z);
                                if (_13420 > 0)
                                {
                                    float2 _13454 = _387._m22.xy * _387._m25.w;
                                    float _13456 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _13464 = 1.0 / float(_13420);
                                    float _28538;
                                    float _28539;
                                    float2 _28541;
                                    _28541 = float2(cos(_13456), sin(_13456));
                                    _28539 = 0.0;
                                    _28538 = 0.0;
                                    for (int _28537 = 0; _28537 < _13420; )
                                    {
                                        float _13475 = (float(_28537) + 0.5) * _13464;
                                        float2 _13479 = _28541 * sqrt(_13475);
                                        float _13482 = 1.0 - (0.5 * _13475);
                                        _28541 = float2((_28541.x * (-0.7373688220977783203125)) - (_28541.y * 0.675490319728851318359375), (_28541.x * 0.675490319728851318359375) + (_28541.y * (-0.7373688220977783203125)));
                                        _28539 += _13482;
                                        _28538 += (_13482 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13377 + (_13479 * _13454), _13403.xy, _13403.zw), _13204).xy, _13204));
                                        _28537++;
                                        continue;
                                    }
                                    _28540 = _28538 / _28539;
                                    break;
                                }
                                float _28536;
                                do
                                {
                                    int _13568 = int(_387._m22.z);
                                    if (_13568 <= 0)
                                    {
                                        float2 _13578 = fast::clamp(_13377, _13403.xy, _13403.zw);
                                        _28536 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_13578, _13204).xy, _13204);
                                        break;
                                    }
                                    float2 _13591 = (_13377 / _387._m22.xy) + float2(0.5);
                                    float2 _13592 = floor(_13591);
                                    float2 _13597 = _13591 - _13592;
                                    float2 _13600 = _13592 - float2(0.5);
                                    bool _13604 = _13568 == 1;
                                    if (_13604)
                                    {
                                        float2 _13607 = _13597 * 2.0;
                                        _13552[0] = float2(3.0) - _13607;
                                        _13552[1] = float2(1.0) + _13607;
                                        _13553[0] = ((float2(2.0) - _13597) / _13552[0]) - float2(1.0);
                                        _13553[1] = (_13597 / _13552[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _13634 = _13597 * 3.0;
                                        _13552[0] = float2(4.0) - _13634;
                                        _13552[1] = float2(7.0);
                                        _13552[2] = float2(1.0) + _13634;
                                        _13553[0] = ((float2(3.0) - (_13597 * 2.0)) / _13552[0]) - float2(2.0);
                                        _13553[1] = (float2(3.0) + _13597) / _13552[1];
                                        _13553[2] = (_13597 / _13552[2]) + float2(2.0);
                                    }
                                    int _28874 = _13604 ? 2 : 3;
                                    int _28526;
                                    float _28529;
                                    _28529 = 0.0;
                                    _28526 = 0;
                                    float _28535;
                                    for (; _28526 < _28874; _28529 = _28535, _28526++)
                                    {
                                        _28535 = _28529;
                                        for (int _28532 = 0; _28532 < _28874; )
                                        {
                                            _28535 += ((_13552[_28532].x * _13552[_28526].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13600 + float2(_13553[_28532].x, _13553[_28526].y)), _13403.xy, _13403.zw), _13204).xy, _13204));
                                            _28532++;
                                            continue;
                                        }
                                    }
                                    _28536 = _28529 * (_13604 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _28540 = _28536;
                                break;
                            } while(false);
                            _28542 = _28540;
                            break;
                        }
                        uint _13216 = _13007 - _13110;
                        if (_13216 >= uint(_387._m21.w))
                        {
                            _28542 = 1.0;
                            break;
                        }
                        float _13237 = _387._m27[_13216].w * length(in.m_4657 - _387._m27[_13216].xyz);
                        float3 _13255 = ((in.m_4657 + (_5382 * (_13237 * _387._m25.x))) + (_13041 * (_13237 * _387._m25.y))) - _387._m27[_13216].xyz;
                        float3 _13257 = abs(_13255);
                        float _13259 = _13257.x;
                        float _13261 = _13257.y;
                        bool _13262 = _13259 >= _13261;
                        bool _13270;
                        if (_13262)
                        {
                            _13270 = _13259 >= _13257.z;
                        }
                        else
                        {
                            _13270 = _13262;
                        }
                        float _28506;
                        int _28508;
                        if (_13270)
                        {
                            _28508 = (_13255.x > 0.0) ? 0 : 1;
                            _28506 = _13259;
                        }
                        else
                        {
                            float _13282 = _13257.z;
                            bool _13283 = _13261 >= _13282;
                            int _28509;
                            if (_13283)
                            {
                                _28509 = (_13255.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _28509 = (_13255.z > 0.0) ? 4 : 5;
                            }
                            _28508 = _28509;
                            _28506 = _13283 ? _13261 : _13282;
                        }
                        if (_28506 <= 0.0)
                        {
                            _28542 = 1.0;
                            break;
                        }
                        float2 _13320 = float2(dot(_13255, _1308[_28508]), dot(_13255, _1317[_28508])) / float2(_28506 * _387._m24.z);
                        float _13327 = _387._m28[_13216].z + (_387._m28[_13216].w / _28506);
                        if (_13327 > 1.0)
                        {
                            _28542 = 1.0;
                            break;
                        }
                        float2 _13345 = _387._m28[_13216].xy + (float2(float(spvSMod(_28508, 3)), float(_28508 / 3)) * _387._m24.xy);
                        float2 _13740 = _13345 + (float2(0.5 + (0.5 * _13320.x), 0.5 - (0.5 * _13320.y)) * _387._m24.xy);
                        float2 _13753 = _387._m22.xy * 0.5;
                        float4 _13766 = float4(_13345 + _13753, (_13345 + _387._m24.xy) - _13753);
                        float _28524;
                        do
                        {
                            int _13783 = int(_387._m25.z);
                            if (_13783 > 0)
                            {
                                float2 _13817 = _387._m22.xy * _387._m25.w;
                                float _13819 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _13827 = 1.0 / float(_13783);
                                float _28522;
                                float _28523;
                                float2 _28525;
                                _28525 = float2(cos(_13819), sin(_13819));
                                _28523 = 0.0;
                                _28522 = 0.0;
                                for (int _28521 = 0; _28521 < _13783; )
                                {
                                    float _13838 = (float(_28521) + 0.5) * _13827;
                                    float2 _13842 = _28525 * sqrt(_13838);
                                    float _13845 = 1.0 - (0.5 * _13838);
                                    _28525 = float2((_28525.x * (-0.7373688220977783203125)) - (_28525.y * 0.675490319728851318359375), (_28525.x * 0.675490319728851318359375) + (_28525.y * (-0.7373688220977783203125)));
                                    _28523 += _13845;
                                    _28522 += (_13845 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13740 + (_13842 * _13817), _13766.xy, _13766.zw), _13327).xy, _13327));
                                    _28521++;
                                    continue;
                                }
                                _28524 = _28522 / _28523;
                                break;
                            }
                            float _28520;
                            do
                            {
                                int _13931 = int(_387._m22.z);
                                if (_13931 <= 0)
                                {
                                    _28520 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13740, _13766.xy, _13766.zw), _13327).xy, _13327);
                                    break;
                                }
                                float2 _13954 = (_13740 / _387._m22.xy) + float2(0.5);
                                float2 _13955 = floor(_13954);
                                float2 _13960 = _13954 - _13955;
                                float2 _13963 = _13955 - float2(0.5);
                                bool _13967 = _13931 == 1;
                                if (_13967)
                                {
                                    float2 _13970 = _13960 * 2.0;
                                    _13915[0] = float2(3.0) - _13970;
                                    _13915[1] = float2(1.0) + _13970;
                                    _13916[0] = ((float2(2.0) - _13960) / _13915[0]) - float2(1.0);
                                    _13916[1] = (_13960 / _13915[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _13997 = _13960 * 3.0;
                                    _13915[0] = float2(4.0) - _13997;
                                    _13915[1] = float2(7.0);
                                    _13915[2] = float2(1.0) + _13997;
                                    _13916[0] = ((float2(3.0) - (_13960 * 2.0)) / _13915[0]) - float2(2.0);
                                    _13916[1] = (float2(3.0) + _13960) / _13915[1];
                                    _13916[2] = (_13960 / _13915[2]) + float2(2.0);
                                }
                                int _28877 = _13967 ? 2 : 3;
                                int _28510;
                                float _28513;
                                _28513 = 0.0;
                                _28510 = 0;
                                float _28519;
                                for (; _28510 < _28877; _28513 = _28519, _28510++)
                                {
                                    _28519 = _28513;
                                    for (int _28516 = 0; _28516 < _28877; )
                                    {
                                        _28519 += ((_13915[_28516].x * _13915[_28510].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13963 + float2(_13916[_28516].x, _13916[_28510].y)), _13766.xy, _13766.zw), _13327).xy, _13327));
                                        _28516++;
                                        continue;
                                    }
                                }
                                _28520 = _28513 * (_13967 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _28524 = _28520;
                            break;
                        } while(false);
                        _28542 = _28524;
                        break;
                    } while(false);
                    _28605 = _13072 * _28542;
                }
                else
                {
                    _28605 = _13072;
                }
                float _5647 = dot(_26393, _13041);
                _5676 = _28331 + (((_27193 * fast::max(_5647, 0.0)) * _28605) + (_28605 * ((powr(fast::max(dot(_26393, fast::normalize(_13041 + _5371)), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5647))));
            }
            _28329 = _28331;
        }
        else
        {
            _28329 = _28330;
        }
        _28328 = _28329;
    }
    else
    {
        float4 _27035;
        if (_5040)
        {
            float4 _27019;
            if (_26126.x > 0.0)
            {
                _27019 = _5463.sample(_3627, _26145, gradient2d(_26164.xy, _26164.zw)) * _26126.x;
            }
            else
            {
                _27019 = float4(0.0);
            }
            float4 _27033;
            if (_26126.y > 0.0)
            {
                _27033 = _27019 + (_5463.sample(_3627, _26189, gradient2d(_26209.xy, _26209.zw)) * _26126.y);
            }
            else
            {
                _27033 = _27019;
            }
            float4 _27034;
            if (_26126.z > 0.0)
            {
                _27034 = _27033 + (_5463.sample(_3627, _26236, gradient2d(_26258.xy, _26258.zw)) * _26126.z);
            }
            else
            {
                _27034 = _27033;
            }
            _27035 = _27034;
        }
        else
        {
            _27035 = _5463.sample(_3627, _5036);
        }
        float _5703 = fast::clamp((_3970._m4.x * _27035.z) * in.m_5699.y, 0.0, 1.0);
        float _5714 = fast::clamp((_3970._m4.y * _27035.y) * in.m_5699.x, 0.04500000178813934326171875, 1.0);
        float _27184;
        float _27202;
        if (_27052 > 0.0)
        {
            _27202 = mix(_5703, _27126.y, _27052);
            _27184 = mix(_5714, fast::max(_27126.x, 0.04500000178813934326171875), _27052);
        }
        else
        {
            _27202 = _5703;
            _27184 = _5714;
        }
        float _5733 = _27184 * _27184;
        float3 _5738 = _27193 * (1.0 - _27202);
        float3 _5744 = mix(float3(0.039999999105930328369140625), _27193, float3(_27202));
        bool _5748 = _26278 > 0.0;
        float3 _27229;
        if (_5748)
        {
            float3 _5753 = dfdx(in.m_4657);
            float3 _5755 = dfdy(in.m_4657);
            float3 _5756 = cross(_5753, _5755);
            float3 _27230;
            if (dot(_5756, _5756) > 9.9999996826552253889678874634872e-21)
            {
                _27230 = fast::normalize((fast::normalize(_5756) * ((dot(_5756, _5371) < 0.0) ? (-1.0) : 1.0)) + (_26393 - _5136));
            }
            else
            {
                _27230 = _26393;
            }
            _27229 = _27230;
        }
        else
        {
            _27229 = _26393;
        }
        float _5782 = fast::max(dot(_27229, _5371), 9.9999997473787516355514526367188e-05);
        float _5791 = dot(_27229, _5364);
        float _5792 = fast::clamp(_5791, 0.0, 1.0);
        float _5797 = fast::clamp(dot(_27229, _5376), 0.0, 1.0);
        float _5802 = fast::clamp(dot(_5371, _5376), 0.0, 1.0);
        float _27233;
        float _27234;
        if (_5748)
        {
            _27234 = fast::max(_5782, 0.5);
            _27233 = fast::max(_5802, 0.5);
        }
        else
        {
            _27234 = _5782;
            _27233 = _5802;
        }
        float3 _14160 = float3(1.0) - _5744;
        float3 _14163 = _5744 + (_14160 * powr(1.0 - _27233, 5.0));
        float _14170 = _5733 * _5733;
        float _14175 = _14170 - 1.0;
        float _14177 = ((_5797 * _5797) * _14175) + 1.0;
        float _14197 = 1.0 - _14170;
        float _14201 = sqrt(((_27234 * _27234) * _14197) + _14170);
        float3 _5848 = (((((float3(1.0) - _14163) * _5738) * fast::clamp(dot(_26393, _5364), 0.0, 1.0)) + (((_14163 * ((_14170 / ((3.1415927410125732421875 * _14177) * _14177)) * (0.5 / fast::max((_5792 * _14201) + (_27234 * sqrt(((_5792 * _5792) * _14197) + _14170)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5792)) * _5426) * _27245;
        float3 _27362;
        if (_5748)
        {
            _27362 = _5848 + (((((_5738 * _5426) * _27245) * _26278) * fast::clamp(-_5791, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_5371, _5364), 0.0, 1.0), 3.0))));
        }
        else
        {
            _27362 = _5848;
        }
        bool _5883 = _387._m29.x > 0.5;
        float3 _27284;
        float2 _27308;
        float3 _27320;
        if (_5883)
        {
            float4 _14234 = _3726.sample(_3728, (((float2(_27234, _27184) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _14293 = (_387._m29.z * _26393.x) - (_387._m29.w * _26393.z);
            float _14306 = (_387._m29.w * _26393.x) + (_387._m29.z * _26393.z);
            float _14324 = 1.09254801273345947265625 * _14293;
            spvUnsafeArray<float, 9> _24310 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26393.y, 0.48860299587249755859375 * _14306, 0.48860299587249755859375 * _14293, _14324 * _26393.y, (1.09254801273345947265625 * _26393.y) * _14306, 0.3153919875621795654296875 * (((3.0 * _14306) * _14306) - 1.0), _14324 * _14306, 0.546274006366729736328125 * ((_14293 * _14293) - (_26393.y * _26393.y)) });
            spvUnsafeArray<float, 9> _14238 = _24310;
            float3 _27266;
            _27266 = float3(0.0);
            for (int _27265 = 0; _27265 < 9; )
            {
                _27266 += (_3625.read(uint2((int2(496, 256) + int2(_27265, 0))), 0).xyz * _14238[_27265]);
                _27265++;
                continue;
            }
            float3 _5900 = reflect(-_5371, _27229);
            float _14419 = _5900.x;
            float _14424 = _5900.z;
            float2 _14456 = float2((precise::atan2((_387._m29.z * _14419) - (_387._m29.w * _14424), -((_387._m29.w * _14419) + (_387._m29.z * _14424))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5900.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _14388 = _27184 * 5.0;
            int _14391 = min(int(_14388), 4);
            float2 _14477 = (_14456 * float2(_3682[_14391].zw)) - float2(0.5);
            float2 _14479 = floor(_14477);
            float2 _14482 = _14477 - _14479;
            int _14485 = int(_14479.x);
            int _14488 = int(_14479.y);
            int _27269;
            if (_14485 < 0)
            {
                _27269 = _14485 + _3682[_14391].z;
            }
            else
            {
                _27269 = _14485;
            }
            int _27270;
            if (_27269 >= _3682[_14391].z)
            {
                _27270 = _27269 - _3682[_14391].z;
            }
            else
            {
                _27270 = _27269;
            }
            int _14508 = _27270 + 1;
            int _28878 = (_14508 == _3682[_14391].z) ? 0 : _14508;
            int _14523 = min((_14488 + 1), (_3682[_14391].w - 1));
            int _14525 = max(_14488, 0);
            float3 _14578 = float3(_14482.x);
            int _14398 = _14391 + 1;
            float2 _14610 = (_14456 * float2(_3682[_14398].zw)) - float2(0.5);
            float2 _14612 = floor(_14610);
            float2 _14615 = _14610 - _14612;
            int _14618 = int(_14612.x);
            int _14621 = int(_14612.y);
            int _27276;
            if (_14618 < 0)
            {
                _27276 = _14618 + _3682[_14398].z;
            }
            else
            {
                _27276 = _14618;
            }
            int _27277;
            if (_27276 >= _3682[_14398].z)
            {
                _27277 = _27276 - _3682[_14398].z;
            }
            else
            {
                _27277 = _27276;
            }
            int _14641 = _27277 + 1;
            int _28879 = (_14641 == _3682[_14398].z) ? 0 : _14641;
            int _14656 = min((_14621 + 1), (_3682[_14398].w - 1));
            int _14658 = max(_14621, 0);
            float3 _14711 = float3(_14615.x);
            float3 _14413 = mix(mix(mix(_3625.read(uint2((_3682[_14391].xy + int2(_27270, _14525))), 0).xyz, _3625.read(uint2((_3682[_14391].xy + int2(_28878, _14525))), 0).xyz, _14578), mix(_3625.read(uint2((_3682[_14391].xy + int2(_27270, _14523))), 0).xyz, _3625.read(uint2((_3682[_14391].xy + int2(_28878, _14523))), 0).xyz, _14578), float3(_14482.y)), mix(mix(_3625.read(uint2((_3682[_14398].xy + int2(_27277, _14658))), 0).xyz, _3625.read(uint2((_3682[_14398].xy + int2(_28879, _14658))), 0).xyz, _14711), mix(_3625.read(uint2((_3682[_14398].xy + int2(_27277, _14656))), 0).xyz, _3625.read(uint2((_3682[_14398].xy + int2(_28879, _14656))), 0).xyz, _14711), float3(_14615.y)), float3(_14388 - float(_14391))) * _387._m29.y;
            _27320 = fast::max(_27266, float3(0.0)) * _387._m29.y;
            _27308 = _14234.xy;
            _27284 = _14413;
        }
        else
        {
            float4 _14729 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _27184) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _14731 = _14729.x;
            float3 _14766 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26393.y * 0.5) + 0.5)) * _387._m8.w;
            _27320 = _14766;
            _27308 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_14731 * _14731, exp2((-9.27999973297119140625) * _27234)) * _14731) + _14729.y)) + _14729.zw;
            _27284 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5371, _27229).y * 0.5) + 0.5)) * _387._m8.w, _14766, float3(_27184));
        }
        bool _5932;
        if (_5430)
        {
            _5932 = _387._m33.z > 0.5;
        }
        else
        {
            _5932 = _5430;
        }
        float3 _27329;
        if (_5932)
        {
            float3 _27305;
            do
            {
                float _14845 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5382, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27184));
                if (_14845 <= 0.0)
                {
                    _27305 = _27284;
                    break;
                }
                float4 _14870 = _387._m30 * float4(in.m_4657 + ((_26393 - (_387._m31.xyz * dot(_26393, _387._m31.xyz))) * _387._m32.w), 1.0);
                float2 _14883 = ((float2(_14870.x, -_14870.y) / float2(_14870.w)) * 0.5) + float2(0.5);
                float _14887 = _387._m32.z * _27184;
                float3 _27303;
                float _27304;
                _27304 = 0.0;
                _27303 = float3(0.0);
                for (int _27302 = 0; _27302 < 12; )
                {
                    float _14894 = float(_27302);
                    float _14902 = _14894 * 2.3999631404876708984375;
                    float2 _14914 = _14883 + (float2(cos(_14902) * _387._m33.y, sin(_14902)) * (sqrt((_14894 + 0.5) * 0.083333335816860198974609375) * _14887));
                    float2 _14919 = fast::min(_14914, float2(1.0) - _14914);
                    float _14925 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_14919.x, _14919.y));
                    float4 _14933 = _4969.sample(_3627, fast::clamp(_14914, float2(0.0), float2(1.0)), level(0.0));
                    float3 _14935 = _14933.xyz;
                    _27304 += (_14933.w * _14925);
                    _27303 += ((_14935 / (float3(1.0) - fast::min(_14935, float3(0.99500000476837158203125)))) * _14925);
                    _27302++;
                    continue;
                }
                _27305 = mix(_27284, (_27303 * float3(0.083333335816860198974609375)) + (_27284 * (1.0 - (_27304 * 0.083333335816860198974609375))), float3(_14845));
                break;
            } while(false);
            _27329 = _27305;
        }
        else
        {
            _27329 = _27284;
        }
        float3 _5952 = (_5744 * _27308.x) + float3(_27308.y);
        float3 _5957 = (float3(1.0) - _5952) * _5738;
        float3 _5968 = _27362 + (((_5957 * _27320) + (_5952 * _27329)) * _27348);
        float3 _27804;
        float3 _27857;
        float3 _27912;
        if ((_387._m34.x + _387._m34.y) > 0.5)
        {
            float3 _27370;
            if (_387._m34.y > 0.5)
            {
                int _15091 = int(_387._m34.y);
                int _15094 = int(_387._m34.x);
                float3 _27369;
                _27369 = _27320;
                float3 _28668;
                for (int _27368 = 0; _27368 < _15091; _27369 = _28668, _27368++)
                {
                    int _15106 = 8 * (_15094 + _27368);
                    float4 _15315 = as_type<float4>(_2380._m0[_15106 + 3]);
                    float4 _15359 = as_type<float4>(_2380._m0[_15106]);
                    float4 _15365 = as_type<float4>(_2380._m0[_15106 + 1]);
                    float4 _15371 = as_type<float4>(_2380._m0[_15106 + 2]);
                    float3 _15333 = _15359.xyz;
                    float _15337 = _15359.w;
                    float3 _15340 = _15365.xyz;
                    float _15344 = _15365.w;
                    float3 _15347 = _15371.xyz;
                    float _15351 = _15371.w;
                    float3 _15353 = float3(dot(_15333, in.m_4657) + _15337, dot(_15340, in.m_4657) + _15344, dot(_15347, in.m_4657) + _15351);
                    float3 _15115 = _15315.xyz;
                    float _15117 = _15315.w;
                    float _28151;
                    do
                    {
                        float3 _15383 = _15115 - abs(_15353);
                        float _15391 = fast::min(_15383.x, fast::min(_15383.y, _15383.z));
                        if (_15391 <= 0.0)
                        {
                            _28151 = 0.0;
                            break;
                        }
                        if (_15117 <= 0.0)
                        {
                            _28151 = 1.0;
                            break;
                        }
                        float _15403 = fast::min(_15391 / _15117, 1.0);
                        _28151 = (_15403 * _15403) * (3.0 - (2.0 * _15403));
                        break;
                    } while(false);
                    if (_28151 <= 0.0)
                    {
                        _28668 = _27369;
                        continue;
                    }
                    float3 _15126 = as_type<float4>(_2380._m0[_15106 + 4]).xyz;
                    float4 _15424 = as_type<float4>(_2380._m0[_15106 + 5]);
                    int _15430 = int(((device uint*)&_2380._m0[_15106 + 6])[0u]);
                    float _15440 = dot(_15333, _26393);
                    float _15446 = dot(_15340, _26393);
                    float _15452 = dot(_15347, _26393);
                    float3 _15453 = float3(_15440, _15446, _15452);
                    float3 _15146 = (in.m_4657 + (_26393 * _15424.x)) + (_5371 * _15424.y);
                    float3 _15165 = fast::clamp((((float3(dot(_15333, _15146) + _15337, dot(_15340, _15146) + _15344, dot(_15347, _15146) + _15351) + _15115) / fast::max(_15115 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _15126) - float3(0.5), float3(0.0), _15126 - float3(1.0));
                    int3 _15167 = int3(_15126);
                    int3 _15174 = min(int3(_15165), max((_15167 - int3(2)), int3(0)));
                    float3 _15178 = _15165 - float3(_15174);
                    float _15533 = 0.48860299587249755859375 * _15446;
                    float _15536 = 0.48860299587249755859375 * _15452;
                    float _15539 = 0.48860299587249755859375 * _15440;
                    float _15544 = 1.09254801273345947265625 * _15440;
                    float _15547 = _15544 * _15446;
                    float _15553 = (1.09254801273345947265625 * _15446) * _15452;
                    float _15561 = 0.3153919875621795654296875 * (((3.0 * _15452) * _15452) - 1.0);
                    float _15567 = _15544 * _15452;
                    float _15581 = 0.546274006366729736328125 * ((_15440 * _15440) - (_15446 * _15446));
                    int3 _15600 = _15167 - int3(1);
                    int3 _15601 = min(_15174, _15600);
                    int _15606 = _15167.x;
                    int _15610 = _15167.y;
                    int _15618 = _15430 + ((_15601.x + (_15606 * (_15601.y + (_15610 * _15601.z)))) * 4);
                    float3 _15621 = float3(1.0) - _15178;
                    float3 _15639 = (((((float3(_15601) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _15649 = dot(_15639 * rsqrt(fast::max(dot(_15639, _15639), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    float _15652 = _15621.x;
                    float _15654 = _15621.y;
                    float _15655 = _15652 * _15654;
                    float _15657 = _15621.z;
                    int _15681 = _15618 + 3;
                    float _15667 = ((_15655 * _15657) * ((0.25 * (_15649 * _15649)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15681])[1u])).y > 0.5);
                    int _15711 = _15618 + 1;
                    int _15715 = _15618 + 2;
                    float2 _15727 = float2(as_type<half2>(_2380._m0[_15618].y));
                    float2 _15736 = float2(as_type<half2>(_2380._m0[_15711].x));
                    float2 _15745 = float2(as_type<half2>(_2380._m0[_15711].w));
                    float2 _15754 = float2(as_type<half2>(_2380._m0[_15715].z));
                    float3 _15842 = (((((((float3(float2(as_type<half2>(_2380._m0[_15618].x)), _15727.x) * 0.2820949852466583251953125) + (float3(_15727.y, float2(as_type<half2>(_2380._m0[_15618].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_15618].w)), _15736.x) * _15536)) + (float3(_15736.y, float2(as_type<half2>(_2380._m0[_15711].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_15711].z)), _15745.x) * _15547)) + (float3(_15745.y, float2(as_type<half2>(_2380._m0[_15715].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_15715].y)), _15754.x) * _15561)) + (float3(_15754.y, float2(as_type<half2>(_2380._m0[_15715].w))) * _15567);
                    int3 _15870 = min((_15174 + int3(1, 0, 0)), _15600);
                    int _15887 = _15430 + ((_15870.x + (_15606 * (_15870.y + (_15610 * _15870.z)))) * 4);
                    float3 _15908 = (((((float3(_15870) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _15918 = dot(_15908 * rsqrt(fast::max(dot(_15908, _15908), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    float _15924 = _15178.x * _15654;
                    int _15950 = _15887 + 3;
                    float _15936 = ((_15924 * _15657) * ((0.25 * (_15918 * _15918)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15950])[1u])).y > 0.5);
                    int _15980 = _15887 + 1;
                    int _15984 = _15887 + 2;
                    float2 _15996 = float2(as_type<half2>(_2380._m0[_15887].y));
                    float2 _16005 = float2(as_type<half2>(_2380._m0[_15980].x));
                    float2 _16014 = float2(as_type<half2>(_2380._m0[_15980].w));
                    float2 _16023 = float2(as_type<half2>(_2380._m0[_15984].z));
                    float3 _16111 = (((((((float3(float2(as_type<half2>(_2380._m0[_15887].x)), _15996.x) * 0.2820949852466583251953125) + (float3(_15996.y, float2(as_type<half2>(_2380._m0[_15887].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_15887].w)), _16005.x) * _15536)) + (float3(_16005.y, float2(as_type<half2>(_2380._m0[_15980].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_15980].z)), _16014.x) * _15547)) + (float3(_16014.y, float2(as_type<half2>(_2380._m0[_15984].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_15984].y)), _16023.x) * _15561)) + (float3(_16023.y, float2(as_type<half2>(_2380._m0[_15984].w))) * _15567);
                    int3 _16139 = min((_15174 + int3(0, 1, 0)), _15600);
                    int _16156 = _15430 + ((_16139.x + (_15606 * (_16139.y + (_15610 * _16139.z)))) * 4);
                    float3 _16177 = (((((float3(_16139) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _16187 = dot(_16177 * rsqrt(fast::max(dot(_16177, _16177), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    float _16193 = _15652 * _15178.y;
                    int _16219 = _16156 + 3;
                    float _16205 = ((_16193 * _15657) * ((0.25 * (_16187 * _16187)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16219])[1u])).y > 0.5);
                    int _16249 = _16156 + 1;
                    int _16253 = _16156 + 2;
                    float2 _16265 = float2(as_type<half2>(_2380._m0[_16156].y));
                    float2 _16274 = float2(as_type<half2>(_2380._m0[_16249].x));
                    float2 _16283 = float2(as_type<half2>(_2380._m0[_16249].w));
                    float2 _16292 = float2(as_type<half2>(_2380._m0[_16253].z));
                    float3 _16380 = (((((((float3(float2(as_type<half2>(_2380._m0[_16156].x)), _16265.x) * 0.2820949852466583251953125) + (float3(_16265.y, float2(as_type<half2>(_2380._m0[_16156].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16156].w)), _16274.x) * _15536)) + (float3(_16274.y, float2(as_type<half2>(_2380._m0[_16249].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_16249].z)), _16283.x) * _15547)) + (float3(_16283.y, float2(as_type<half2>(_2380._m0[_16253].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_16253].y)), _16292.x) * _15561)) + (float3(_16292.y, float2(as_type<half2>(_2380._m0[_16253].w))) * _15567);
                    int3 _16408 = min((_15174 + int3(1, 1, 0)), _15600);
                    int _16425 = _15430 + ((_16408.x + (_15606 * (_16408.y + (_15610 * _16408.z)))) * 4);
                    float3 _16446 = (((((float3(_16408) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _16456 = dot(_16446 * rsqrt(fast::max(dot(_16446, _16446), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    float _16462 = _15178.x * _15178.y;
                    int _16488 = _16425 + 3;
                    float _16474 = ((_16462 * _15657) * ((0.25 * (_16456 * _16456)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16488])[1u])).y > 0.5);
                    int _16518 = _16425 + 1;
                    int _16522 = _16425 + 2;
                    float2 _16534 = float2(as_type<half2>(_2380._m0[_16425].y));
                    float2 _16543 = float2(as_type<half2>(_2380._m0[_16518].x));
                    float2 _16552 = float2(as_type<half2>(_2380._m0[_16518].w));
                    float2 _16561 = float2(as_type<half2>(_2380._m0[_16522].z));
                    float3 _16649 = (((((((float3(float2(as_type<half2>(_2380._m0[_16425].x)), _16534.x) * 0.2820949852466583251953125) + (float3(_16534.y, float2(as_type<half2>(_2380._m0[_16425].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16425].w)), _16543.x) * _15536)) + (float3(_16543.y, float2(as_type<half2>(_2380._m0[_16518].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_16518].z)), _16552.x) * _15547)) + (float3(_16552.y, float2(as_type<half2>(_2380._m0[_16522].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_16522].y)), _16561.x) * _15561)) + (float3(_16561.y, float2(as_type<half2>(_2380._m0[_16522].w))) * _15567);
                    int3 _16677 = min((_15174 + int3(0, 0, 1)), _15600);
                    int _16694 = _15430 + ((_16677.x + (_15606 * (_16677.y + (_15610 * _16677.z)))) * 4);
                    float3 _16715 = (((((float3(_16677) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _16725 = dot(_16715 * rsqrt(fast::max(dot(_16715, _16715), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    int _16757 = _16694 + 3;
                    float _16743 = ((_15655 * _15178.z) * ((0.25 * (_16725 * _16725)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16757])[1u])).y > 0.5);
                    int _16787 = _16694 + 1;
                    int _16791 = _16694 + 2;
                    float2 _16803 = float2(as_type<half2>(_2380._m0[_16694].y));
                    float2 _16812 = float2(as_type<half2>(_2380._m0[_16787].x));
                    float2 _16821 = float2(as_type<half2>(_2380._m0[_16787].w));
                    float2 _16830 = float2(as_type<half2>(_2380._m0[_16791].z));
                    float3 _16918 = (((((((float3(float2(as_type<half2>(_2380._m0[_16694].x)), _16803.x) * 0.2820949852466583251953125) + (float3(_16803.y, float2(as_type<half2>(_2380._m0[_16694].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16694].w)), _16812.x) * _15536)) + (float3(_16812.y, float2(as_type<half2>(_2380._m0[_16787].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_16787].z)), _16821.x) * _15547)) + (float3(_16821.y, float2(as_type<half2>(_2380._m0[_16791].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_16791].y)), _16830.x) * _15561)) + (float3(_16830.y, float2(as_type<half2>(_2380._m0[_16791].w))) * _15567);
                    float4 _15245 = (((float4((_15842 + (float3(float2(as_type<half2>(_2380._m0[_15681].x)), float2(as_type<half2>(_2380._m0[_15681].y)).x) * _15581)) * _15667, _15667) + float4((_16111 + (float3(float2(as_type<half2>(_2380._m0[_15950].x)), float2(as_type<half2>(_2380._m0[_15950].y)).x) * _15581)) * _15936, _15936)) + float4((_16380 + (float3(float2(as_type<half2>(_2380._m0[_16219].x)), float2(as_type<half2>(_2380._m0[_16219].y)).x) * _15581)) * _16205, _16205)) + float4((_16649 + (float3(float2(as_type<half2>(_2380._m0[_16488].x)), float2(as_type<half2>(_2380._m0[_16488].y)).x) * _15581)) * _16474, _16474)) + float4((_16918 + (float3(float2(as_type<half2>(_2380._m0[_16757].x)), float2(as_type<half2>(_2380._m0[_16757].y)).x) * _15581)) * _16743, _16743);
                    int3 _16946 = min((_15174 + int3(1, 0, 1)), _15600);
                    int _16963 = _15430 + ((_16946.x + (_15606 * (_16946.y + (_15610 * _16946.z)))) * 4);
                    float3 _16984 = (((((float3(_16946) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _16994 = dot(_16984 * rsqrt(fast::max(dot(_16984, _16984), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    int _17026 = _16963 + 3;
                    float _17012 = ((_15924 * _15178.z) * ((0.25 * (_16994 * _16994)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17026])[1u])).y > 0.5);
                    int _17056 = _16963 + 1;
                    int _17060 = _16963 + 2;
                    float2 _17072 = float2(as_type<half2>(_2380._m0[_16963].y));
                    float2 _17081 = float2(as_type<half2>(_2380._m0[_17056].x));
                    float2 _17090 = float2(as_type<half2>(_2380._m0[_17056].w));
                    float2 _17099 = float2(as_type<half2>(_2380._m0[_17060].z));
                    float3 _17187 = (((((((float3(float2(as_type<half2>(_2380._m0[_16963].x)), _17072.x) * 0.2820949852466583251953125) + (float3(_17072.y, float2(as_type<half2>(_2380._m0[_16963].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16963].w)), _17081.x) * _15536)) + (float3(_17081.y, float2(as_type<half2>(_2380._m0[_17056].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_17056].z)), _17090.x) * _15547)) + (float3(_17090.y, float2(as_type<half2>(_2380._m0[_17060].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_17060].y)), _17099.x) * _15561)) + (float3(_17099.y, float2(as_type<half2>(_2380._m0[_17060].w))) * _15567);
                    int3 _17215 = min((_15174 + int3(0, 1, 1)), _15600);
                    int _17232 = _15430 + ((_17215.x + (_15606 * (_17215.y + (_15610 * _17215.z)))) * 4);
                    float3 _17253 = (((((float3(_17215) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _17263 = dot(_17253 * rsqrt(fast::max(dot(_17253, _17253), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    int _17295 = _17232 + 3;
                    float _17281 = ((_16193 * _15178.z) * ((0.25 * (_17263 * _17263)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17295])[1u])).y > 0.5);
                    int _17325 = _17232 + 1;
                    int _17329 = _17232 + 2;
                    float2 _17341 = float2(as_type<half2>(_2380._m0[_17232].y));
                    float2 _17350 = float2(as_type<half2>(_2380._m0[_17325].x));
                    float2 _17359 = float2(as_type<half2>(_2380._m0[_17325].w));
                    float2 _17368 = float2(as_type<half2>(_2380._m0[_17329].z));
                    float3 _17456 = (((((((float3(float2(as_type<half2>(_2380._m0[_17232].x)), _17341.x) * 0.2820949852466583251953125) + (float3(_17341.y, float2(as_type<half2>(_2380._m0[_17232].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_17232].w)), _17350.x) * _15536)) + (float3(_17350.y, float2(as_type<half2>(_2380._m0[_17325].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_17325].z)), _17359.x) * _15547)) + (float3(_17359.y, float2(as_type<half2>(_2380._m0[_17329].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_17329].y)), _17368.x) * _15561)) + (float3(_17368.y, float2(as_type<half2>(_2380._m0[_17329].w))) * _15567);
                    int3 _17484 = min((_15174 + int3(1)), _15600);
                    int _17501 = _15430 + ((_17484.x + (_15606 * (_17484.y + (_15610 * _17484.z)))) * 4);
                    float3 _17522 = (((((float3(_17484) + float3(0.5)) / _15126) * _15115) * 2.0) - _15115) - _15353;
                    float _17532 = dot(_17522 * rsqrt(fast::max(dot(_17522, _17522), 1.0000000133514319600180897396058e-10)), _15453) + 1.0;
                    int _17564 = _17501 + 3;
                    float _17550 = ((_16462 * _15178.z) * ((0.25 * (_17532 * _17532)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17564])[1u])).y > 0.5);
                    int _17594 = _17501 + 1;
                    int _17598 = _17501 + 2;
                    float2 _17610 = float2(as_type<half2>(_2380._m0[_17501].y));
                    float2 _17619 = float2(as_type<half2>(_2380._m0[_17594].x));
                    float2 _17628 = float2(as_type<half2>(_2380._m0[_17594].w));
                    float2 _17637 = float2(as_type<half2>(_2380._m0[_17598].z));
                    float3 _17725 = (((((((float3(float2(as_type<half2>(_2380._m0[_17501].x)), _17610.x) * 0.2820949852466583251953125) + (float3(_17610.y, float2(as_type<half2>(_2380._m0[_17501].z))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_17501].w)), _17619.x) * _15536)) + (float3(_17619.y, float2(as_type<half2>(_2380._m0[_17594].y))) * _15539)) + (float3(float2(as_type<half2>(_2380._m0[_17594].z)), _17628.x) * _15547)) + (float3(_17628.y, float2(as_type<half2>(_2380._m0[_17598].x))) * _15553)) + (float3(float2(as_type<half2>(_2380._m0[_17598].y)), _17637.x) * _15561)) + (float3(_17637.y, float2(as_type<half2>(_2380._m0[_17598].w))) * _15567);
                    float4 _15284 = ((_15245 + float4((_17187 + (float3(float2(as_type<half2>(_2380._m0[_17026].x)), float2(as_type<half2>(_2380._m0[_17026].y)).x) * _15581)) * _17012, _17012)) + float4((_17456 + (float3(float2(as_type<half2>(_2380._m0[_17295].x)), float2(as_type<half2>(_2380._m0[_17295].y)).x) * _15581)) * _17281, _17281)) + float4((_17725 + (float3(float2(as_type<half2>(_2380._m0[_17564].x)), float2(as_type<half2>(_2380._m0[_17564].y)).x) * _15581)) * _17550, _17550);
                    float _15288 = _15284.w;
                    float3 _28669;
                    if (_15288 > 9.9999997473787516355514526367188e-06)
                    {
                        _28669 = mix(_27369, (fast::max(_15284.xyz, float3(0.0)) / float3(_15288)) * _15424.z, float3(_28151));
                    }
                    else
                    {
                        _28669 = _27369;
                    }
                    _28668 = _28669;
                }
                _27370 = _27369;
            }
            else
            {
                _27370 = _27320;
            }
            float3 _27598;
            if (_387._m34.x > 0.5)
            {
                float3 _27407;
                if (_5883)
                {
                    float3 _6017 = reflect(-_5371, _27229);
                    float _17790 = _6017.x;
                    float _17795 = _6017.z;
                    float2 _17827 = float2((precise::atan2((_387._m29.z * _17790) - (_387._m29.w * _17795), -((_387._m29.w * _17790) + (_387._m29.z * _17795))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_6017.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17759 = _27184 * 5.0;
                    int _17762 = min(int(_17759), 4);
                    float2 _17848 = (_17827 * float2(_3682[_17762].zw)) - float2(0.5);
                    float2 _17850 = floor(_17848);
                    float2 _17853 = _17848 - _17850;
                    int _17856 = int(_17850.x);
                    int _17859 = int(_17850.y);
                    int _27393;
                    if (_17856 < 0)
                    {
                        _27393 = _17856 + _3682[_17762].z;
                    }
                    else
                    {
                        _27393 = _17856;
                    }
                    int _27394;
                    if (_27393 >= _3682[_17762].z)
                    {
                        _27394 = _27393 - _3682[_17762].z;
                    }
                    else
                    {
                        _27394 = _27393;
                    }
                    int _17879 = _27394 + 1;
                    int _28880 = (_17879 == _3682[_17762].z) ? 0 : _17879;
                    int _17894 = min((_17859 + 1), (_3682[_17762].w - 1));
                    int _17896 = max(_17859, 0);
                    float3 _17949 = float3(_17853.x);
                    int _17769 = _17762 + 1;
                    float2 _17981 = (_17827 * float2(_3682[_17769].zw)) - float2(0.5);
                    float2 _17983 = floor(_17981);
                    float2 _17986 = _17981 - _17983;
                    int _17989 = int(_17983.x);
                    int _17992 = int(_17983.y);
                    int _27400;
                    if (_17989 < 0)
                    {
                        _27400 = _17989 + _3682[_17769].z;
                    }
                    else
                    {
                        _27400 = _17989;
                    }
                    int _27401;
                    if (_27400 >= _3682[_17769].z)
                    {
                        _27401 = _27400 - _3682[_17769].z;
                    }
                    else
                    {
                        _27401 = _27400;
                    }
                    int _18012 = _27401 + 1;
                    int _28881 = (_18012 == _3682[_17769].z) ? 0 : _18012;
                    int _18027 = min((_17992 + 1), (_3682[_17769].w - 1));
                    int _18029 = max(_17992, 0);
                    float3 _18082 = float3(_17986.x);
                    float3 _17784 = mix(mix(mix(_3625.read(uint2((_3682[_17762].xy + int2(_27394, _17896))), 0).xyz, _3625.read(uint2((_3682[_17762].xy + int2(_28880, _17896))), 0).xyz, _17949), mix(_3625.read(uint2((_3682[_17762].xy + int2(_27394, _17894))), 0).xyz, _3625.read(uint2((_3682[_17762].xy + int2(_28880, _17894))), 0).xyz, _17949), float3(_17853.y)), mix(mix(_3625.read(uint2((_3682[_17769].xy + int2(_27401, _18029))), 0).xyz, _3625.read(uint2((_3682[_17769].xy + int2(_28881, _18029))), 0).xyz, _18082), mix(_3625.read(uint2((_3682[_17769].xy + int2(_27401, _18027))), 0).xyz, _3625.read(uint2((_3682[_17769].xy + int2(_28881, _18027))), 0).xyz, _18082), float3(_17986.y)), float3(_17759 - float(_17762))) * _387._m29.y;
                    _27407 = _17784;
                }
                else
                {
                    _27407 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5371, _27229).y * 0.5) + 0.5)) * _387._m8.w, _27320, float3(_27184));
                }
                float3 _6037 = reflect(-_5371, _27229);
                int _18148 = int(_387._m34.x);
                float _27423;
                float3 _27489;
                _27489 = float3(0.0);
                _27423 = 0.0;
                float _28682;
                float3 _28683;
                for (int _27422 = 0; _27422 < _18148; _27489 = _28683, _27423 = _28682, _27422++)
                {
                    if (_27423 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _18160 = _27422 * 8;
                    float4 _18275 = as_type<float4>(_2380._m0[_18160]);
                    float4 _18281 = as_type<float4>(_2380._m0[_18160 + 1]);
                    float4 _18287 = as_type<float4>(_2380._m0[_18160 + 2]);
                    float3 _18249 = _18275.xyz;
                    float3 _18256 = _18281.xyz;
                    float3 _18263 = _18287.xyz;
                    float3 _18269 = float3(dot(_18249, in.m_4657) + _18275.w, dot(_18256, in.m_4657) + _18281.w, dot(_18263, in.m_4657) + _18287.w);
                    float4 _18293 = as_type<float4>(_2380._m0[_18160 + 3]);
                    float _18171 = _18293.w;
                    float _27424;
                    do
                    {
                        float3 _18305 = _18293.xyz - abs(_18269);
                        float _18313 = fast::min(_18305.x, fast::min(_18305.y, _18305.z));
                        if (_18313 <= 0.0)
                        {
                            _27424 = 0.0;
                            break;
                        }
                        if (_18171 <= 0.0)
                        {
                            _27424 = 1.0;
                            break;
                        }
                        float _18325 = fast::min(_18313 / _18171, 1.0);
                        _27424 = (_18325 * _18325) * (3.0 - (2.0 * _18325));
                        break;
                    } while(false);
                    if (_27424 <= 0.0)
                    {
                        _28683 = _27489;
                        _28682 = _27423;
                        continue;
                    }
                    float4 _18340 = as_type<float4>(_2380._m0[_18160 + 4]);
                    float4 _18346 = as_type<float4>(_2380._m0[_18160 + 5]);
                    float3 _18369 = float3(dot(_18249, _6037), dot(_18256, _6037), dot(_18263, _6037));
                    float3 _27426;
                    if (_18340.w > 0.5)
                    {
                        float3 _18193 = _18340.xyz;
                        float3 _18399 = -_18193;
                        float3 _18401 = fast::clamp(_18269, _18399, _18193);
                        float3 _18411 = step(float3(9.9999999747524270787835121154785e-07), abs(_18369));
                        float3 _18421 = mix(float3(1000000015047466219876688855040.0), (mix(_18399, _18193, step(float3(0.0), _18369)) - _18401) / mix(float3(9.9999999747524270787835121154785e-07), _18369, _18411), _18411);
                        float3 _18437 = (_18401 + (_18369 * fast::max(fast::min(_18421.x, fast::min(_18421.y, _18421.z)), 0.0))) - _18346.xyz;
                        float3 _27425;
                        if (dot(_18437, _18437) > 9.9999999600419720025001879548654e-13)
                        {
                            _27425 = fast::normalize(_18437);
                        }
                        else
                        {
                            _27425 = _18369;
                        }
                        _27426 = _27425;
                    }
                    else
                    {
                        _27426 = _18369;
                    }
                    int _18454 = int(((device uint*)&_2380._m0[_18160 + 6])[0u]);
                    float2 _18504 = float2((precise::atan2(_27426.x, -_27426.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_27426.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _18470 = _27184 * 5.0;
                    int _18473 = min(int(_18470), 4);
                    int _18544 = _18454 + _2451[_18473].x;
                    float2 _18551 = (_18504 * float2(_2451[_18473].yz)) - float2(0.5);
                    float2 _18553 = floor(_18551);
                    float2 _18556 = _18551 - _18553;
                    int _18559 = int(_18553.x);
                    int _18562 = int(_18553.y);
                    int _27427;
                    if (_18559 < 0)
                    {
                        _27427 = _18559 + _2451[_18473].y;
                    }
                    else
                    {
                        _27427 = _18559;
                    }
                    int _27428;
                    if (_27427 >= _2451[_18473].y)
                    {
                        _27428 = _27427 - _2451[_18473].y;
                    }
                    else
                    {
                        _27428 = _27427;
                    }
                    int _18582 = _27428 + 1;
                    int _28882 = (_18582 == _2451[_18473].y) ? 0 : _18582;
                    int _18650 = _18544 + (max(_18562, 0) * _2451[_18473].y);
                    int _18652 = _18650 + _27428;
                    int _18654 = _18652 >> 1;
                    uint2 _27434;
                    if ((_18652 & 1) == 0)
                    {
                        _27434 = _2380._m0[_18654].xy;
                    }
                    else
                    {
                        _27434 = _2380._m0[_18654].zw;
                    }
                    int _18690 = _18650 + _28882;
                    int _18692 = _18690 >> 1;
                    uint2 _27436;
                    if ((_18690 & 1) == 0)
                    {
                        _27436 = _2380._m0[_18692].xy;
                    }
                    else
                    {
                        _27436 = _2380._m0[_18692].zw;
                    }
                    int _18726 = _18544 + (min((_18562 + 1), (_2451[_18473].z - 1)) * _2451[_18473].y);
                    int _18728 = _18726 + _27428;
                    int _18730 = _18728 >> 1;
                    uint2 _27439;
                    if ((_18728 & 1) == 0)
                    {
                        _27439 = _2380._m0[_18730].xy;
                    }
                    else
                    {
                        _27439 = _2380._m0[_18730].zw;
                    }
                    int _18766 = _18726 + _28882;
                    int _18768 = _18766 >> 1;
                    uint2 _27440;
                    if ((_18766 & 1) == 0)
                    {
                        _27440 = _2380._m0[_18768].xy;
                    }
                    else
                    {
                        _27440 = _2380._m0[_18768].zw;
                    }
                    float3 _18628 = float3(_18556.x);
                    int _18479 = _18473 + 1;
                    int _18831 = _18454 + _2451[_18479].x;
                    float2 _18838 = (_18504 * float2(_2451[_18479].yz)) - float2(0.5);
                    float2 _18840 = floor(_18838);
                    float2 _18843 = _18838 - _18840;
                    int _18846 = int(_18840.x);
                    int _18849 = int(_18840.y);
                    int _27441;
                    if (_18846 < 0)
                    {
                        _27441 = _18846 + _2451[_18479].y;
                    }
                    else
                    {
                        _27441 = _18846;
                    }
                    int _27442;
                    if (_27441 >= _2451[_18479].y)
                    {
                        _27442 = _27441 - _2451[_18479].y;
                    }
                    else
                    {
                        _27442 = _27441;
                    }
                    int _18869 = _27442 + 1;
                    int _28883 = (_18869 == _2451[_18479].y) ? 0 : _18869;
                    int _18937 = _18831 + (max(_18849, 0) * _2451[_18479].y);
                    int _18939 = _18937 + _27442;
                    int _18941 = _18939 >> 1;
                    uint2 _27448;
                    if ((_18939 & 1) == 0)
                    {
                        _27448 = _2380._m0[_18941].xy;
                    }
                    else
                    {
                        _27448 = _2380._m0[_18941].zw;
                    }
                    int _18977 = _18937 + _28883;
                    int _18979 = _18977 >> 1;
                    uint2 _27450;
                    if ((_18977 & 1) == 0)
                    {
                        _27450 = _2380._m0[_18979].xy;
                    }
                    else
                    {
                        _27450 = _2380._m0[_18979].zw;
                    }
                    int _19013 = _18831 + (min((_18849 + 1), (_2451[_18479].z - 1)) * _2451[_18479].y);
                    int _19015 = _19013 + _27442;
                    int _19017 = _19015 >> 1;
                    uint2 _27453;
                    if ((_19015 & 1) == 0)
                    {
                        _27453 = _2380._m0[_19017].xy;
                    }
                    else
                    {
                        _27453 = _2380._m0[_19017].zw;
                    }
                    int _19053 = _19013 + _28883;
                    int _19055 = _19053 >> 1;
                    uint2 _27454;
                    if ((_19053 & 1) == 0)
                    {
                        _27454 = _2380._m0[_19055].xy;
                    }
                    else
                    {
                        _27454 = _2380._m0[_19055].zw;
                    }
                    float3 _18915 = float3(_18843.x);
                    float3 _18209 = mix(mix(mix(float3(float2(as_type<half2>(_27434.x)), float2(as_type<half2>(_27434.y)).x), float3(float2(as_type<half2>(_27436.x)), float2(as_type<half2>(_27436.y)).x), _18628), mix(float3(float2(as_type<half2>(_27439.x)), float2(as_type<half2>(_27439.y)).x), float3(float2(as_type<half2>(_27440.x)), float2(as_type<half2>(_27440.y)).x), _18628), float3(_18556.y)), mix(mix(float3(float2(as_type<half2>(_27448.x)), float2(as_type<half2>(_27448.y)).x), float3(float2(as_type<half2>(_27450.x)), float2(as_type<half2>(_27450.y)).x), _18915), mix(float3(float2(as_type<half2>(_27453.x)), float2(as_type<half2>(_27453.y)).x), float3(float2(as_type<half2>(_27454.x)), float2(as_type<half2>(_27454.y)).x), _18915), float3(_18843.y)), float3(_18470 - float(_18473))) * _18346.w;
                    float _18213 = _27424 * (1.0 - _27423);
                    _28683 = _27489 + (_18209 * _18213);
                    _28682 = _27423 + _18213;
                }
                float3 _18231 = _27489 + (_27407 * (1.0 - _27423));
                bool _6054;
                if (_5430)
                {
                    _6054 = _387._m33.z > 0.5;
                }
                else
                {
                    _6054 = _5430;
                }
                float3 _27599;
                if (_6054)
                {
                    float3 _27565;
                    do
                    {
                        float _19140 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5382, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27184));
                        if (_19140 <= 0.0)
                        {
                            _27565 = _18231;
                            break;
                        }
                        float4 _19165 = _387._m30 * float4(in.m_4657 + ((_26393 - (_387._m31.xyz * dot(_26393, _387._m31.xyz))) * _387._m32.w), 1.0);
                        float2 _19178 = ((float2(_19165.x, -_19165.y) / float2(_19165.w)) * 0.5) + float2(0.5);
                        float _19182 = _387._m32.z * _27184;
                        float3 _27563;
                        float _27564;
                        _27564 = 0.0;
                        _27563 = float3(0.0);
                        for (int _27562 = 0; _27562 < 12; )
                        {
                            float _19189 = float(_27562);
                            float _19197 = _19189 * 2.3999631404876708984375;
                            float2 _19209 = _19178 + (float2(cos(_19197) * _387._m33.y, sin(_19197)) * (sqrt((_19189 + 0.5) * 0.083333335816860198974609375) * _19182));
                            float2 _19214 = fast::min(_19209, float2(1.0) - _19209);
                            float _19220 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_19214.x, _19214.y));
                            float4 _19228 = _4969.sample(_3627, fast::clamp(_19209, float2(0.0), float2(1.0)), level(0.0));
                            float3 _19230 = _19228.xyz;
                            _27564 += (_19228.w * _19220);
                            _27563 += ((_19230 / (float3(1.0) - fast::min(_19230, float3(0.99500000476837158203125)))) * _19220);
                            _27562++;
                            continue;
                        }
                        _27565 = mix(_18231, (_27563 * float3(0.083333335816860198974609375)) + (_18231 * (1.0 - (_27564 * 0.083333335816860198974609375))), float3(_19140));
                        break;
                    } while(false);
                    _27599 = _27565;
                }
                else
                {
                    _27599 = _18231;
                }
                _27598 = _27599;
            }
            else
            {
                _27598 = _27329;
            }
            _27912 = _5968 + (((_5957 * (_27370 - _27320)) + (_5952 * (_27598 - _27329))) * _27348);
            _27857 = _27598;
            _27804 = _27370;
        }
        else
        {
            _27912 = _5968;
            _27857 = _27329;
            _27804 = _27320;
        }
        bool _27742;
        float2 _27743;
        float3 _27750;
        float3 _27757;
        float _27765;
        float3 _27774;
        float3 _27783;
        float _27793;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _27793 = 1.0;
                _27783 = float3(0.0, 1.0, 0.0);
                _27774 = float3(0.0);
                _27765 = 1.0;
                _27757 = float3(0.0);
                _27750 = float3(0.0);
                _27743 = float2(0.0);
                _27742 = false;
                break;
            }
            int _19317 = int(_387._m35.x);
            int _19320 = int(_387._m35.y);
            int _19323 = _19317 * _19320;
            int _19580 = int(_387._m35.w + 0.5);
            float _19333 = float(1 << int(_387._m35.z));
            float2 _19335 = float2(int2(gl_FragCoord.xy)) / float2(_19333);
            int2 _19338 = int2(floor(_19335));
            float2 _19342 = _19335 - float2(_19338);
            float _19348 = length(_5370);
            float _19353 = fwidth(_19348);
            float _19361 = ((0.00999999977648258209228515625 * _19348) + 0.00999999977648258209228515625) + ((1.5 * _19353) * _19333);
            float _27701;
            float _27702;
            float3 _27703;
            float3 _27705;
            float _27708;
            float2 _27710;
            float3 _27712;
            float3 _27717;
            _27717 = float3(0.0);
            _27712 = float3(0.0);
            _27710 = float2(0.0);
            _27708 = 0.0;
            _27705 = float3(0.0);
            _27703 = float3(0.0);
            _27702 = 0.0;
            _27701 = 0.0;
            float _28693;
            float _28698;
            float3 _28703;
            float3 _28707;
            float _28710;
            float2 _28713;
            float3 _28715;
            float3 _28717;
            for (int _27700 = 0; _27700 < 4; _27717 = _28717, _27712 = _28715, _27710 = _28713, _27708 = _28710, _27705 = _28707, _27703 = _28703, _27702 = _28698, _27701 = _28693, _27700++)
            {
                int2 _19371 = int2(_27700 & 1, _27700 >> 1);
                int2 _19380 = min((_19338 + _19371), int2(_19317 - 1, _19320 - 1));
                int _19387 = (_19380.y * _19317) + _19380.x;
                if (abs(as_type<float>(_1774._m0[_19387] & 4294967040u) - _19348) > _19361)
                {
                    _28717 = _27717;
                    _28715 = _27712;
                    _28713 = _27710;
                    _28710 = _27708;
                    _28707 = _27705;
                    _28703 = _27703;
                    _28698 = _27702;
                    _28693 = _27701;
                    continue;
                }
                float2 _19406 = mix(float2(1.0) - _19342, _19342, float2(_19371));
                float _19412 = fast::max(_19406.x * _19406.y, 0.00999999977648258209228515625);
                float3 _28706;
                if ((_19580 & 1) != 0)
                {
                    float2 _19433 = unpack_snorm2x16_to_float(_1774._m0[_19323 + _19387]);
                    float _19586 = _19433.x;
                    float _19590 = _19433.y;
                    float _19592 = (1.0 - abs(_19586)) - abs(_19590);
                    float3 _19595 = float3(_19586, _19590, _19592);
                    float3 _27722;
                    if (_19592 < 0.0)
                    {
                        float2 _19614 = (float2(1.0) - abs(_19595.yx)) * float2((_19586 >= 0.0) ? 1.0 : (-1.0), (_19590 >= 0.0) ? 1.0 : (-1.0));
                        float3 _25652 = _19595;
                        _25652.x = _19614.x;
                        _25652.y = _19614.y;
                        _27722 = _25652;
                    }
                    else
                    {
                        _27722 = _19595;
                    }
                    _28706 = _27703 + (fast::normalize(_27722) * _19412);
                }
                else
                {
                    _28706 = _27703;
                }
                float3 _28709;
                float _28712;
                if ((_19580 & 2) != 0)
                {
                    int _19447 = (2 * _19323) + _19387;
                    _28712 = _27708 + (_19412 * as_type<float>(_1774._m0[(3 * _19323) + _19387]));
                    _28709 = _27705 + ((float3(float(_1774._m0[_19447] & 511u), float((_1774._m0[_19447] >> uint(9)) & 511u), float((_1774._m0[_19447] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19447] >> uint(27)) - 24))) * _19412);
                }
                else
                {
                    _28712 = _27708;
                    _28709 = _27705;
                }
                float2 _28714;
                float3 _28716;
                float3 _28718;
                if ((_19580 & 4) != 0)
                {
                    float2 _19476 = float2(as_type<half2>(_1774._m0[(5 * _19323) + _19387]));
                    int _19484 = (4 * _19323) + _19387;
                    int _19498 = (6 * _19323) + _19387;
                    _28718 = _27717 + ((float3(float(_1774._m0[_19498] & 511u), float((_1774._m0[_19498] >> uint(9)) & 511u), float((_1774._m0[_19498] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19498] >> uint(27)) - 24))) * (_19412 * _19476.y));
                    _28716 = _27712 + ((float3(float(_1774._m0[_19484] & 511u), float((_1774._m0[_19484] >> uint(9)) & 511u), float((_1774._m0[_19484] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19484] >> uint(27)) - 24))) * (_19412 * _19476.x));
                    _28714 = _27710 + (_19476 * _19412);
                }
                else
                {
                    _28718 = _27717;
                    _28716 = _27712;
                    _28714 = _27710;
                }
                _28717 = _28718;
                _28715 = _28716;
                _28713 = _28714;
                _28710 = _28712;
                _28707 = _28709;
                _28703 = _28706;
                _28698 = _27702 + (_19412 * float(_1774._m0[_19387] & 255u));
                _28693 = _27701 + _19412;
            }
            if (_27701 < 9.9999997473787516355514526367188e-05)
            {
                _27793 = 1.0;
                _27783 = float3(0.0, 1.0, 0.0);
                _27774 = float3(0.0);
                _27765 = 1.0;
                _27757 = float3(0.0);
                _27750 = float3(0.0);
                _27743 = float2(0.0);
                _27742 = false;
                break;
            }
            float3 _27792;
            if (dot(_27703, _27703) > 9.9999999392252902907785028219223e-09)
            {
                _27792 = fast::normalize(_27703);
            }
            else
            {
                _27792 = float3(0.0, 1.0, 0.0);
            }
            float3 _27713;
            if (_27710.x > 9.9999997473787516355514526367188e-06)
            {
                _27713 = _27712 / float3(_27710.x);
            }
            else
            {
                _27713 = float3(0.0);
            }
            float3 _27718;
            if (_27710.y > 9.9999997473787516355514526367188e-06)
            {
                _27718 = _27717 / float3(_27710.y);
            }
            else
            {
                _27718 = float3(0.0);
            }
            _27793 = _27702 / (255.0 * _27701);
            _27783 = _27792;
            _27774 = _27705 / float3(_27701);
            _27765 = _27708 / _27701;
            _27757 = _27713;
            _27750 = _27718;
            _27743 = _27710 / float2(_27701);
            _27742 = true;
            break;
        } while(false);
        float3 _28109;
        if (_27742)
        {
            bool _19708;
            int _19745;
            float3 _27815;
            do
            {
                _19745 = int(_387._m35.w + 0.5);
                _19708 = (_19745 & 1) != 0;
                float3 _27814;
                if (_19708)
                {
                    _27814 = fast::max(float3(_27793), ((((((_5738 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _27793) + ((_5738 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _27793) + ((_5738 * 2.755199909210205078125) + float3(0.69029998779296875))) * _27793);
                }
                else
                {
                    _27814 = float3(1.0);
                }
                float3 _19719 = _27804 * _27814;
                if ((_19745 & 2) == 0)
                {
                    _27815 = _19719;
                    break;
                }
                _27815 = mix(_19719, _27774 + (_19719 * _27765), float3(_387._m36.y));
                break;
            } while(false);
            float3 _27885;
            do
            {
                float3 _27884;
                if (_19708)
                {
                    float _19799 = sqrt(fast::clamp(1.0 - _27793, 0.0, 1.0));
                    _27884 = _27857 * smoothstep((_19799 - 0.20000000298023223876953125) - _27184, _19799, dot(_27783, reflect(-_5371, _27229)));
                }
                else
                {
                    _27884 = _27857;
                }
                if ((_19745 & 4) == 0)
                {
                    _27885 = _27884;
                    break;
                }
                float _19821 = fast::max(_387._m36.w, 0.00999999977648258209228515625);
                float _19826 = fast::clamp(_27184 / (0.5 * _19821), 0.0, 1.0);
                _27885 = mix(_27884, mix(_27757, _27750, float3(_19826)), float3(fast::clamp((mix(_27743.x, _27743.y, _19826) * (1.0 - smoothstep(0.60000002384185791015625 * _19821, _19821, _27184))) * _387._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _28109 = _27912 + (((_5957 * (_27815 - _27804)) + (_5952 * (_27885 - _27857))) * _27348);
        }
        else
        {
            _28109 = _27912;
        }
        float3 _28332;
        if (_387._m13.w > 0.5)
        {
            float2 _19891 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _19919 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _19891.y) * _387._m13.x) + _19891.x);
            uint _19921 = _19919 >> uint(2);
            uint _19923 = _19919 & 3u;
            uint _19927 = _4784._m0[_19921][_19923] & 65535u;
            uint _19929 = _4784._m0[_19921][_19923] >> uint(16);
            float3 _28108;
            _28108 = _28109;
            float3 _6232;
            spvUnsafeArray<float2, 3> _20493;
            spvUnsafeArray<float2, 3> _20494;
            spvUnsafeArray<float2, 3> _20856;
            spvUnsafeArray<float2, 3> _20857;
            for (uint _27922 = _19927; _27922 < (_19927 + _19929); _28108 = _6232, _27922++)
            {
                uint _19935 = _27922 / 3u;
                uint _19948 = (_4805._m0[_19935 >> uint(2)][_19935 & 3u] >> ((_27922 - (_19935 * 3u)) * 10u)) & 1023u;
                float3 _19965 = _4650._m0[_19948].xyz - in.m_4657;
                float _19968 = dot(_19965, _19965);
                float _19972 = _19968 * _4650._m0[_19948].w;
                float _19977 = fast::clamp(1.0 - (_19972 * _19972), 0.0, 1.0);
                float3 _19982 = _19965 * rsqrt(fast::max(_19968, 9.9999999392252902907785028219223e-09));
                float _20000 = fast::clamp((dot(-_19982, _4692._m0[_19948].xyz) * _4684._m0[_19948].w) + _4692._m0[_19948].w, 0.0, 1.0);
                float3 _20013 = _4684._m0[_19948].xyz * ((((_19977 * _19977) * _20000) * _20000) / fast::max(_19968, 9.9999997473787516355514526367188e-05));
                float3 _28106;
                if (_5387)
                {
                    float _27959;
                    do
                    {
                        uint _20051 = uint(_387._m21.z);
                        if (_19948 < _20051)
                        {
                            float _20073 = _387._m26[_19948].z * fast::max((_387._m15[_19948] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _20097 = _387._m15[_19948] * float4((in.m_4657 + (_5382 * (_20073 * _387._m25.x))) + (_19982 * (_20073 * _387._m25.y)), 1.0);
                            float _20099 = _20097.w;
                            if (_20099 <= 0.0)
                            {
                                _27959 = 1.0;
                                break;
                            }
                            float3 _20108 = _20097.xyz / float3(_20099);
                            float _20110 = _20108.x;
                            bool _20111 = _20110 < 0.0;
                            bool _20118;
                            if (!_20111)
                            {
                                _20118 = _20110 > 1.0;
                            }
                            else
                            {
                                _20118 = _20111;
                            }
                            bool _20125;
                            if (!_20118)
                            {
                                _20125 = _20108.y < 0.0;
                            }
                            else
                            {
                                _20125 = _20118;
                            }
                            bool _20132;
                            if (!_20125)
                            {
                                _20132 = _20108.y > 1.0;
                            }
                            else
                            {
                                _20132 = _20125;
                            }
                            bool _20139;
                            if (!_20132)
                            {
                                _20139 = _20108.z > 1.0;
                            }
                            else
                            {
                                _20139 = _20132;
                            }
                            if (_20139)
                            {
                                _27959 = 1.0;
                                break;
                            }
                            float _20145 = _20108.z;
                            float2 _20318 = _387._m26[_19948].xy + (_20108.xy * _387._m23.zw);
                            float2 _20331 = _387._m22.xy * 0.5;
                            float4 _20344 = float4(_387._m26[_19948].xy + _20331, (_387._m26[_19948].xy + _387._m23.zw) - _20331);
                            float _27957;
                            do
                            {
                                int _20361 = int(_387._m25.z);
                                if (_20361 > 0)
                                {
                                    float2 _20395 = _387._m22.xy * _387._m25.w;
                                    float _20397 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _20405 = 1.0 / float(_20361);
                                    float _27955;
                                    float _27956;
                                    float2 _27958;
                                    _27958 = float2(cos(_20397), sin(_20397));
                                    _27956 = 0.0;
                                    _27955 = 0.0;
                                    for (int _27954 = 0; _27954 < _20361; )
                                    {
                                        float _20416 = (float(_27954) + 0.5) * _20405;
                                        float2 _20420 = _27958 * sqrt(_20416);
                                        float _20423 = 1.0 - (0.5 * _20416);
                                        _27958 = float2((_27958.x * (-0.7373688220977783203125)) - (_27958.y * 0.675490319728851318359375), (_27958.x * 0.675490319728851318359375) + (_27958.y * (-0.7373688220977783203125)));
                                        _27956 += _20423;
                                        _27955 += (_20423 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20318 + (_20420 * _20395), _20344.xy, _20344.zw), _20145).xy, _20145));
                                        _27954++;
                                        continue;
                                    }
                                    _27957 = _27955 / _27956;
                                    break;
                                }
                                float _27953;
                                do
                                {
                                    int _20509 = int(_387._m22.z);
                                    if (_20509 <= 0)
                                    {
                                        float2 _20519 = fast::clamp(_20318, _20344.xy, _20344.zw);
                                        _27953 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_20519, _20145).xy, _20145);
                                        break;
                                    }
                                    float2 _20532 = (_20318 / _387._m22.xy) + float2(0.5);
                                    float2 _20533 = floor(_20532);
                                    float2 _20538 = _20532 - _20533;
                                    float2 _20541 = _20533 - float2(0.5);
                                    bool _20545 = _20509 == 1;
                                    if (_20545)
                                    {
                                        float2 _20548 = _20538 * 2.0;
                                        _20493[0] = float2(3.0) - _20548;
                                        _20493[1] = float2(1.0) + _20548;
                                        _20494[0] = ((float2(2.0) - _20538) / _20493[0]) - float2(1.0);
                                        _20494[1] = (_20538 / _20493[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20575 = _20538 * 3.0;
                                        _20493[0] = float2(4.0) - _20575;
                                        _20493[1] = float2(7.0);
                                        _20493[2] = float2(1.0) + _20575;
                                        _20494[0] = ((float2(3.0) - (_20538 * 2.0)) / _20493[0]) - float2(2.0);
                                        _20494[1] = (float2(3.0) + _20538) / _20493[1];
                                        _20494[2] = (_20538 / _20493[2]) + float2(2.0);
                                    }
                                    int _28885 = _20545 ? 2 : 3;
                                    int _27943;
                                    float _27946;
                                    _27946 = 0.0;
                                    _27943 = 0;
                                    float _27952;
                                    for (; _27943 < _28885; _27946 = _27952, _27943++)
                                    {
                                        _27952 = _27946;
                                        for (int _27949 = 0; _27949 < _28885; )
                                        {
                                            _27952 += ((_20493[_27949].x * _20493[_27943].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20541 + float2(_20494[_27949].x, _20494[_27943].y)), _20344.xy, _20344.zw), _20145).xy, _20145));
                                            _27949++;
                                            continue;
                                        }
                                    }
                                    _27953 = _27946 * (_20545 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _27957 = _27953;
                                break;
                            } while(false);
                            _27959 = _27957;
                            break;
                        }
                        uint _20157 = _19948 - _20051;
                        if (_20157 >= uint(_387._m21.w))
                        {
                            _27959 = 1.0;
                            break;
                        }
                        float _20178 = _387._m27[_20157].w * length(in.m_4657 - _387._m27[_20157].xyz);
                        float3 _20196 = ((in.m_4657 + (_5382 * (_20178 * _387._m25.x))) + (_19982 * (_20178 * _387._m25.y))) - _387._m27[_20157].xyz;
                        float3 _20198 = abs(_20196);
                        float _20200 = _20198.x;
                        float _20202 = _20198.y;
                        bool _20203 = _20200 >= _20202;
                        bool _20211;
                        if (_20203)
                        {
                            _20211 = _20200 >= _20198.z;
                        }
                        else
                        {
                            _20211 = _20203;
                        }
                        float _27923;
                        int _27925;
                        if (_20211)
                        {
                            _27925 = (_20196.x > 0.0) ? 0 : 1;
                            _27923 = _20200;
                        }
                        else
                        {
                            float _20223 = _20198.z;
                            bool _20224 = _20202 >= _20223;
                            int _27926;
                            if (_20224)
                            {
                                _27926 = (_20196.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _27926 = (_20196.z > 0.0) ? 4 : 5;
                            }
                            _27925 = _27926;
                            _27923 = _20224 ? _20202 : _20223;
                        }
                        if (_27923 <= 0.0)
                        {
                            _27959 = 1.0;
                            break;
                        }
                        float2 _20261 = float2(dot(_20196, _1308[_27925]), dot(_20196, _1317[_27925])) / float2(_27923 * _387._m24.z);
                        float _20268 = _387._m28[_20157].z + (_387._m28[_20157].w / _27923);
                        if (_20268 > 1.0)
                        {
                            _27959 = 1.0;
                            break;
                        }
                        float2 _20286 = _387._m28[_20157].xy + (float2(float(spvSMod(_27925, 3)), float(_27925 / 3)) * _387._m24.xy);
                        float2 _20681 = _20286 + (float2(0.5 + (0.5 * _20261.x), 0.5 - (0.5 * _20261.y)) * _387._m24.xy);
                        float2 _20694 = _387._m22.xy * 0.5;
                        float4 _20707 = float4(_20286 + _20694, (_20286 + _387._m24.xy) - _20694);
                        float _27941;
                        do
                        {
                            int _20724 = int(_387._m25.z);
                            if (_20724 > 0)
                            {
                                float2 _20758 = _387._m22.xy * _387._m25.w;
                                float _20760 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _20768 = 1.0 / float(_20724);
                                float _27939;
                                float _27940;
                                float2 _27942;
                                _27942 = float2(cos(_20760), sin(_20760));
                                _27940 = 0.0;
                                _27939 = 0.0;
                                for (int _27938 = 0; _27938 < _20724; )
                                {
                                    float _20779 = (float(_27938) + 0.5) * _20768;
                                    float2 _20783 = _27942 * sqrt(_20779);
                                    float _20786 = 1.0 - (0.5 * _20779);
                                    _27942 = float2((_27942.x * (-0.7373688220977783203125)) - (_27942.y * 0.675490319728851318359375), (_27942.x * 0.675490319728851318359375) + (_27942.y * (-0.7373688220977783203125)));
                                    _27940 += _20786;
                                    _27939 += (_20786 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20681 + (_20783 * _20758), _20707.xy, _20707.zw), _20268).xy, _20268));
                                    _27938++;
                                    continue;
                                }
                                _27941 = _27939 / _27940;
                                break;
                            }
                            float _27937;
                            do
                            {
                                int _20872 = int(_387._m22.z);
                                if (_20872 <= 0)
                                {
                                    _27937 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20681, _20707.xy, _20707.zw), _20268).xy, _20268);
                                    break;
                                }
                                float2 _20895 = (_20681 / _387._m22.xy) + float2(0.5);
                                float2 _20896 = floor(_20895);
                                float2 _20901 = _20895 - _20896;
                                float2 _20904 = _20896 - float2(0.5);
                                bool _20908 = _20872 == 1;
                                if (_20908)
                                {
                                    float2 _20911 = _20901 * 2.0;
                                    _20856[0] = float2(3.0) - _20911;
                                    _20856[1] = float2(1.0) + _20911;
                                    _20857[0] = ((float2(2.0) - _20901) / _20856[0]) - float2(1.0);
                                    _20857[1] = (_20901 / _20856[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _20938 = _20901 * 3.0;
                                    _20856[0] = float2(4.0) - _20938;
                                    _20856[1] = float2(7.0);
                                    _20856[2] = float2(1.0) + _20938;
                                    _20857[0] = ((float2(3.0) - (_20901 * 2.0)) / _20856[0]) - float2(2.0);
                                    _20857[1] = (float2(3.0) + _20901) / _20856[1];
                                    _20857[2] = (_20901 / _20856[2]) + float2(2.0);
                                }
                                int _28888 = _20908 ? 2 : 3;
                                int _27927;
                                float _27930;
                                _27930 = 0.0;
                                _27927 = 0;
                                float _27936;
                                for (; _27927 < _28888; _27930 = _27936, _27927++)
                                {
                                    _27936 = _27930;
                                    for (int _27933 = 0; _27933 < _28888; )
                                    {
                                        _27936 += ((_20856[_27933].x * _20856[_27927].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20904 + float2(_20857[_27933].x, _20857[_27927].y)), _20707.xy, _20707.zw), _20268).xy, _20268));
                                        _27933++;
                                        continue;
                                    }
                                }
                                _27937 = _27930 * (_20908 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _27941 = _27937;
                            break;
                        } while(false);
                        _27959 = _27941;
                        break;
                    } while(false);
                    _28106 = _20013 * _27959;
                }
                else
                {
                    _28106 = _20013;
                }
                float3 _6184 = fast::normalize(_19982 + _5371);
                float _6189 = fast::clamp(dot(_26393, _19982), 0.0, 1.0);
                float _6194 = fast::clamp(dot(_26393, _6184), 0.0, 1.0);
                float3 _21043 = _5744 + (_14160 * powr(1.0 - fast::clamp(dot(_5371, _6184), 0.0, 1.0), 5.0));
                float _21057 = ((_6194 * _6194) * _14175) + 1.0;
                _6232 = _28108 + (((((float3(1.0) - _21043) * _5738) + ((_21043 * ((_14170 / ((3.1415927410125732421875 * _21057) * _21057)) * (0.5 / fast::max((_6189 * _14201) + (_27234 * sqrt(((_6189 * _6189) * _14197) + _14170)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _6189) * _28106);
            }
            _28332 = _28108;
        }
        else
        {
            _28332 = _28109;
        }
        _28328 = _28332;
    }
    float4 _6249 = _6244.sample(_3627, _5036);
    float _6270 = -length(_5370);
    float _28434;
    if (_387._m9.w != 0.0)
    {
        float _6294 = _387._m9.w * (in.m_4657 - _387._m6.xyz).y;
        float _28431;
        if (abs(_6294) < 9.9999997473787516355514526367188e-05)
        {
            _28431 = 1.0 - (0.5 * _6294);
        }
        else
        {
            _28431 = (1.0 - exp(fast::min(-_6294, 60.0))) / _6294;
        }
        _28434 = 1.0 - exp((_6270 * (_387._m7.w * exp(fast::min((-_387._m9.w) * (_387._m6.y - _387._m6.w), 30.0)))) * _28431);
    }
    else
    {
        _28434 = 1.0 - exp(_6270 * _387._m7.w);
    }
    float3 _28498;
    if (_387._m34.z > 0.5)
    {
        float3 _28458;
        if (_387._m29.x > 0.5)
        {
            float _21156 = (_387._m29.z * _26393.x) - (_387._m29.w * _26393.z);
            float _21169 = (_387._m29.w * _26393.x) + (_387._m29.z * _26393.z);
            float _21187 = 1.09254801273345947265625 * _21156;
            spvUnsafeArray<float, 9> _24172 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26393.y, 0.48860299587249755859375 * _21169, 0.48860299587249755859375 * _21156, _21187 * _26393.y, (1.09254801273345947265625 * _26393.y) * _21169, 0.3153919875621795654296875 * (((3.0 * _21169) * _21169) - 1.0), _21187 * _21169, 0.546274006366729736328125 * ((_21156 * _21156) - (_26393.y * _26393.y)) });
            spvUnsafeArray<float, 9> _21101 = _24172;
            float3 _28457;
            _28457 = float3(0.0);
            for (int _28456 = 0; _28456 < 9; )
            {
                _28457 += (_3625.read(uint2((int2(496, 256) + int2(_28456, 0))), 0).xyz * _21101[_28456]);
                _28456++;
                continue;
            }
            _28458 = fast::max(_28457, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28458 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26393.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _28463;
        if (_387._m34.y > 0.5)
        {
            int _21364 = int(_387._m34.y);
            int _21367 = int(_387._m34.x);
            float3 _28462;
            _28462 = _28458;
            float3 _28764;
            for (int _28461 = 0; _28461 < _21364; _28462 = _28764, _28461++)
            {
                int _21379 = 8 * (_21367 + _28461);
                float4 _21588 = as_type<float4>(_2380._m0[_21379 + 3]);
                float4 _21632 = as_type<float4>(_2380._m0[_21379]);
                float4 _21638 = as_type<float4>(_2380._m0[_21379 + 1]);
                float4 _21644 = as_type<float4>(_2380._m0[_21379 + 2]);
                float3 _21606 = _21632.xyz;
                float _21610 = _21632.w;
                float3 _21613 = _21638.xyz;
                float _21617 = _21638.w;
                float3 _21620 = _21644.xyz;
                float _21624 = _21644.w;
                float3 _21626 = float3(dot(_21606, in.m_4657) + _21610, dot(_21613, in.m_4657) + _21617, dot(_21620, in.m_4657) + _21624);
                float3 _21388 = _21588.xyz;
                float _21390 = _21588.w;
                float _28501;
                do
                {
                    float3 _21656 = _21388 - abs(_21626);
                    float _21664 = fast::min(_21656.x, fast::min(_21656.y, _21656.z));
                    if (_21664 <= 0.0)
                    {
                        _28501 = 0.0;
                        break;
                    }
                    if (_21390 <= 0.0)
                    {
                        _28501 = 1.0;
                        break;
                    }
                    float _21676 = fast::min(_21664 / _21390, 1.0);
                    _28501 = (_21676 * _21676) * (3.0 - (2.0 * _21676));
                    break;
                } while(false);
                if (_28501 <= 0.0)
                {
                    _28764 = _28462;
                    continue;
                }
                float3 _21399 = as_type<float4>(_2380._m0[_21379 + 4]).xyz;
                float4 _21697 = as_type<float4>(_2380._m0[_21379 + 5]);
                int _21703 = int(((device uint*)&_2380._m0[_21379 + 6])[0u]);
                float _21713 = dot(_21606, _26393);
                float _21719 = dot(_21613, _26393);
                float _21725 = dot(_21620, _26393);
                float3 _21726 = float3(_21713, _21719, _21725);
                float3 _21419 = (in.m_4657 + (_26393 * _21697.x)) + (_5371 * _21697.y);
                float3 _21438 = fast::clamp((((float3(dot(_21606, _21419) + _21610, dot(_21613, _21419) + _21617, dot(_21620, _21419) + _21624) + _21388) / fast::max(_21388 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _21399) - float3(0.5), float3(0.0), _21399 - float3(1.0));
                int3 _21440 = int3(_21399);
                int3 _21447 = min(int3(_21438), max((_21440 - int3(2)), int3(0)));
                float3 _21451 = _21438 - float3(_21447);
                float _21806 = 0.48860299587249755859375 * _21719;
                float _21809 = 0.48860299587249755859375 * _21725;
                float _21812 = 0.48860299587249755859375 * _21713;
                float _21817 = 1.09254801273345947265625 * _21713;
                float _21820 = _21817 * _21719;
                float _21826 = (1.09254801273345947265625 * _21719) * _21725;
                float _21834 = 0.3153919875621795654296875 * (((3.0 * _21725) * _21725) - 1.0);
                float _21840 = _21817 * _21725;
                float _21854 = 0.546274006366729736328125 * ((_21713 * _21713) - (_21719 * _21719));
                int3 _21873 = _21440 - int3(1);
                int3 _21874 = min(_21447, _21873);
                int _21879 = _21440.x;
                int _21883 = _21440.y;
                int _21891 = _21703 + ((_21874.x + (_21879 * (_21874.y + (_21883 * _21874.z)))) * 4);
                float3 _21894 = float3(1.0) - _21451;
                float3 _21912 = (((((float3(_21874) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _21922 = dot(_21912 * rsqrt(fast::max(dot(_21912, _21912), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                float _21925 = _21894.x;
                float _21927 = _21894.y;
                float _21928 = _21925 * _21927;
                float _21930 = _21894.z;
                int _21954 = _21891 + 3;
                float _21940 = ((_21928 * _21930) * ((0.25 * (_21922 * _21922)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_21954])[1u])).y > 0.5);
                int _21984 = _21891 + 1;
                int _21988 = _21891 + 2;
                float2 _22000 = float2(as_type<half2>(_2380._m0[_21891].y));
                float2 _22009 = float2(as_type<half2>(_2380._m0[_21984].x));
                float2 _22018 = float2(as_type<half2>(_2380._m0[_21984].w));
                float2 _22027 = float2(as_type<half2>(_2380._m0[_21988].z));
                float3 _22115 = (((((((float3(float2(as_type<half2>(_2380._m0[_21891].x)), _22000.x) * 0.2820949852466583251953125) + (float3(_22000.y, float2(as_type<half2>(_2380._m0[_21891].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_21891].w)), _22009.x) * _21809)) + (float3(_22009.y, float2(as_type<half2>(_2380._m0[_21984].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_21984].z)), _22018.x) * _21820)) + (float3(_22018.y, float2(as_type<half2>(_2380._m0[_21988].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_21988].y)), _22027.x) * _21834)) + (float3(_22027.y, float2(as_type<half2>(_2380._m0[_21988].w))) * _21840);
                int3 _22143 = min((_21447 + int3(1, 0, 0)), _21873);
                int _22160 = _21703 + ((_22143.x + (_21879 * (_22143.y + (_21883 * _22143.z)))) * 4);
                float3 _22181 = (((((float3(_22143) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _22191 = dot(_22181 * rsqrt(fast::max(dot(_22181, _22181), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                float _22197 = _21451.x * _21927;
                int _22223 = _22160 + 3;
                float _22209 = ((_22197 * _21930) * ((0.25 * (_22191 * _22191)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22223])[1u])).y > 0.5);
                int _22253 = _22160 + 1;
                int _22257 = _22160 + 2;
                float2 _22269 = float2(as_type<half2>(_2380._m0[_22160].y));
                float2 _22278 = float2(as_type<half2>(_2380._m0[_22253].x));
                float2 _22287 = float2(as_type<half2>(_2380._m0[_22253].w));
                float2 _22296 = float2(as_type<half2>(_2380._m0[_22257].z));
                float3 _22384 = (((((((float3(float2(as_type<half2>(_2380._m0[_22160].x)), _22269.x) * 0.2820949852466583251953125) + (float3(_22269.y, float2(as_type<half2>(_2380._m0[_22160].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22160].w)), _22278.x) * _21809)) + (float3(_22278.y, float2(as_type<half2>(_2380._m0[_22253].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_22253].z)), _22287.x) * _21820)) + (float3(_22287.y, float2(as_type<half2>(_2380._m0[_22257].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_22257].y)), _22296.x) * _21834)) + (float3(_22296.y, float2(as_type<half2>(_2380._m0[_22257].w))) * _21840);
                int3 _22412 = min((_21447 + int3(0, 1, 0)), _21873);
                int _22429 = _21703 + ((_22412.x + (_21879 * (_22412.y + (_21883 * _22412.z)))) * 4);
                float3 _22450 = (((((float3(_22412) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _22460 = dot(_22450 * rsqrt(fast::max(dot(_22450, _22450), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                float _22466 = _21925 * _21451.y;
                int _22492 = _22429 + 3;
                float _22478 = ((_22466 * _21930) * ((0.25 * (_22460 * _22460)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22492])[1u])).y > 0.5);
                int _22522 = _22429 + 1;
                int _22526 = _22429 + 2;
                float2 _22538 = float2(as_type<half2>(_2380._m0[_22429].y));
                float2 _22547 = float2(as_type<half2>(_2380._m0[_22522].x));
                float2 _22556 = float2(as_type<half2>(_2380._m0[_22522].w));
                float2 _22565 = float2(as_type<half2>(_2380._m0[_22526].z));
                float3 _22653 = (((((((float3(float2(as_type<half2>(_2380._m0[_22429].x)), _22538.x) * 0.2820949852466583251953125) + (float3(_22538.y, float2(as_type<half2>(_2380._m0[_22429].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22429].w)), _22547.x) * _21809)) + (float3(_22547.y, float2(as_type<half2>(_2380._m0[_22522].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_22522].z)), _22556.x) * _21820)) + (float3(_22556.y, float2(as_type<half2>(_2380._m0[_22526].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_22526].y)), _22565.x) * _21834)) + (float3(_22565.y, float2(as_type<half2>(_2380._m0[_22526].w))) * _21840);
                int3 _22681 = min((_21447 + int3(1, 1, 0)), _21873);
                int _22698 = _21703 + ((_22681.x + (_21879 * (_22681.y + (_21883 * _22681.z)))) * 4);
                float3 _22719 = (((((float3(_22681) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _22729 = dot(_22719 * rsqrt(fast::max(dot(_22719, _22719), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                float _22735 = _21451.x * _21451.y;
                int _22761 = _22698 + 3;
                float _22747 = ((_22735 * _21930) * ((0.25 * (_22729 * _22729)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22761])[1u])).y > 0.5);
                int _22791 = _22698 + 1;
                int _22795 = _22698 + 2;
                float2 _22807 = float2(as_type<half2>(_2380._m0[_22698].y));
                float2 _22816 = float2(as_type<half2>(_2380._m0[_22791].x));
                float2 _22825 = float2(as_type<half2>(_2380._m0[_22791].w));
                float2 _22834 = float2(as_type<half2>(_2380._m0[_22795].z));
                float3 _22922 = (((((((float3(float2(as_type<half2>(_2380._m0[_22698].x)), _22807.x) * 0.2820949852466583251953125) + (float3(_22807.y, float2(as_type<half2>(_2380._m0[_22698].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22698].w)), _22816.x) * _21809)) + (float3(_22816.y, float2(as_type<half2>(_2380._m0[_22791].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_22791].z)), _22825.x) * _21820)) + (float3(_22825.y, float2(as_type<half2>(_2380._m0[_22795].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_22795].y)), _22834.x) * _21834)) + (float3(_22834.y, float2(as_type<half2>(_2380._m0[_22795].w))) * _21840);
                int3 _22950 = min((_21447 + int3(0, 0, 1)), _21873);
                int _22967 = _21703 + ((_22950.x + (_21879 * (_22950.y + (_21883 * _22950.z)))) * 4);
                float3 _22988 = (((((float3(_22950) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _22998 = dot(_22988 * rsqrt(fast::max(dot(_22988, _22988), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                int _23030 = _22967 + 3;
                float _23016 = ((_21928 * _21451.z) * ((0.25 * (_22998 * _22998)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23030])[1u])).y > 0.5);
                int _23060 = _22967 + 1;
                int _23064 = _22967 + 2;
                float2 _23076 = float2(as_type<half2>(_2380._m0[_22967].y));
                float2 _23085 = float2(as_type<half2>(_2380._m0[_23060].x));
                float2 _23094 = float2(as_type<half2>(_2380._m0[_23060].w));
                float2 _23103 = float2(as_type<half2>(_2380._m0[_23064].z));
                float3 _23191 = (((((((float3(float2(as_type<half2>(_2380._m0[_22967].x)), _23076.x) * 0.2820949852466583251953125) + (float3(_23076.y, float2(as_type<half2>(_2380._m0[_22967].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22967].w)), _23085.x) * _21809)) + (float3(_23085.y, float2(as_type<half2>(_2380._m0[_23060].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_23060].z)), _23094.x) * _21820)) + (float3(_23094.y, float2(as_type<half2>(_2380._m0[_23064].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_23064].y)), _23103.x) * _21834)) + (float3(_23103.y, float2(as_type<half2>(_2380._m0[_23064].w))) * _21840);
                float4 _21518 = (((float4((_22115 + (float3(float2(as_type<half2>(_2380._m0[_21954].x)), float2(as_type<half2>(_2380._m0[_21954].y)).x) * _21854)) * _21940, _21940) + float4((_22384 + (float3(float2(as_type<half2>(_2380._m0[_22223].x)), float2(as_type<half2>(_2380._m0[_22223].y)).x) * _21854)) * _22209, _22209)) + float4((_22653 + (float3(float2(as_type<half2>(_2380._m0[_22492].x)), float2(as_type<half2>(_2380._m0[_22492].y)).x) * _21854)) * _22478, _22478)) + float4((_22922 + (float3(float2(as_type<half2>(_2380._m0[_22761].x)), float2(as_type<half2>(_2380._m0[_22761].y)).x) * _21854)) * _22747, _22747)) + float4((_23191 + (float3(float2(as_type<half2>(_2380._m0[_23030].x)), float2(as_type<half2>(_2380._m0[_23030].y)).x) * _21854)) * _23016, _23016);
                int3 _23219 = min((_21447 + int3(1, 0, 1)), _21873);
                int _23236 = _21703 + ((_23219.x + (_21879 * (_23219.y + (_21883 * _23219.z)))) * 4);
                float3 _23257 = (((((float3(_23219) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _23267 = dot(_23257 * rsqrt(fast::max(dot(_23257, _23257), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                int _23299 = _23236 + 3;
                float _23285 = ((_22197 * _21451.z) * ((0.25 * (_23267 * _23267)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23299])[1u])).y > 0.5);
                int _23329 = _23236 + 1;
                int _23333 = _23236 + 2;
                float2 _23345 = float2(as_type<half2>(_2380._m0[_23236].y));
                float2 _23354 = float2(as_type<half2>(_2380._m0[_23329].x));
                float2 _23363 = float2(as_type<half2>(_2380._m0[_23329].w));
                float2 _23372 = float2(as_type<half2>(_2380._m0[_23333].z));
                float3 _23460 = (((((((float3(float2(as_type<half2>(_2380._m0[_23236].x)), _23345.x) * 0.2820949852466583251953125) + (float3(_23345.y, float2(as_type<half2>(_2380._m0[_23236].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23236].w)), _23354.x) * _21809)) + (float3(_23354.y, float2(as_type<half2>(_2380._m0[_23329].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_23329].z)), _23363.x) * _21820)) + (float3(_23363.y, float2(as_type<half2>(_2380._m0[_23333].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_23333].y)), _23372.x) * _21834)) + (float3(_23372.y, float2(as_type<half2>(_2380._m0[_23333].w))) * _21840);
                int3 _23488 = min((_21447 + int3(0, 1, 1)), _21873);
                int _23505 = _21703 + ((_23488.x + (_21879 * (_23488.y + (_21883 * _23488.z)))) * 4);
                float3 _23526 = (((((float3(_23488) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _23536 = dot(_23526 * rsqrt(fast::max(dot(_23526, _23526), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                int _23568 = _23505 + 3;
                float _23554 = ((_22466 * _21451.z) * ((0.25 * (_23536 * _23536)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23568])[1u])).y > 0.5);
                int _23598 = _23505 + 1;
                int _23602 = _23505 + 2;
                float2 _23614 = float2(as_type<half2>(_2380._m0[_23505].y));
                float2 _23623 = float2(as_type<half2>(_2380._m0[_23598].x));
                float2 _23632 = float2(as_type<half2>(_2380._m0[_23598].w));
                float2 _23641 = float2(as_type<half2>(_2380._m0[_23602].z));
                float3 _23729 = (((((((float3(float2(as_type<half2>(_2380._m0[_23505].x)), _23614.x) * 0.2820949852466583251953125) + (float3(_23614.y, float2(as_type<half2>(_2380._m0[_23505].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23505].w)), _23623.x) * _21809)) + (float3(_23623.y, float2(as_type<half2>(_2380._m0[_23598].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_23598].z)), _23632.x) * _21820)) + (float3(_23632.y, float2(as_type<half2>(_2380._m0[_23602].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_23602].y)), _23641.x) * _21834)) + (float3(_23641.y, float2(as_type<half2>(_2380._m0[_23602].w))) * _21840);
                int3 _23757 = min((_21447 + int3(1)), _21873);
                int _23774 = _21703 + ((_23757.x + (_21879 * (_23757.y + (_21883 * _23757.z)))) * 4);
                float3 _23795 = (((((float3(_23757) + float3(0.5)) / _21399) * _21388) * 2.0) - _21388) - _21626;
                float _23805 = dot(_23795 * rsqrt(fast::max(dot(_23795, _23795), 1.0000000133514319600180897396058e-10)), _21726) + 1.0;
                int _23837 = _23774 + 3;
                float _23823 = ((_22735 * _21451.z) * ((0.25 * (_23805 * _23805)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23837])[1u])).y > 0.5);
                int _23867 = _23774 + 1;
                int _23871 = _23774 + 2;
                float2 _23883 = float2(as_type<half2>(_2380._m0[_23774].y));
                float2 _23892 = float2(as_type<half2>(_2380._m0[_23867].x));
                float2 _23901 = float2(as_type<half2>(_2380._m0[_23867].w));
                float2 _23910 = float2(as_type<half2>(_2380._m0[_23871].z));
                float3 _23998 = (((((((float3(float2(as_type<half2>(_2380._m0[_23774].x)), _23883.x) * 0.2820949852466583251953125) + (float3(_23883.y, float2(as_type<half2>(_2380._m0[_23774].z))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23774].w)), _23892.x) * _21809)) + (float3(_23892.y, float2(as_type<half2>(_2380._m0[_23867].y))) * _21812)) + (float3(float2(as_type<half2>(_2380._m0[_23867].z)), _23901.x) * _21820)) + (float3(_23901.y, float2(as_type<half2>(_2380._m0[_23871].x))) * _21826)) + (float3(float2(as_type<half2>(_2380._m0[_23871].y)), _23910.x) * _21834)) + (float3(_23910.y, float2(as_type<half2>(_2380._m0[_23871].w))) * _21840);
                float4 _21557 = ((_21518 + float4((_23460 + (float3(float2(as_type<half2>(_2380._m0[_23299].x)), float2(as_type<half2>(_2380._m0[_23299].y)).x) * _21854)) * _23285, _23285)) + float4((_23729 + (float3(float2(as_type<half2>(_2380._m0[_23568].x)), float2(as_type<half2>(_2380._m0[_23568].y)).x) * _21854)) * _23554, _23554)) + float4((_23998 + (float3(float2(as_type<half2>(_2380._m0[_23837].x)), float2(as_type<half2>(_2380._m0[_23837].y)).x) * _21854)) * _23823, _23823);
                float _21561 = _21557.w;
                float3 _28765;
                if (_21561 > 9.9999997473787516355514526367188e-06)
                {
                    _28765 = mix(_28462, (fast::max(_21557.xyz, float3(0.0)) / float3(_21561)) * _21697.z, float3(_28501));
                }
                else
                {
                    _28765 = _28462;
                }
                _28764 = _28765;
            }
            _28463 = _28462;
        }
        else
        {
            _28463 = _28458;
        }
        _28498 = _28463 * _27348;
    }
    else
    {
        _28498 = mix(mix(_28328, _27193, float3(_3970._m1.y)) + (((_3970._m5.xyz * _6249.xyz) * (float3(1.0) + in.m_5384.yzw)) * in.m_5699.z), _387._m7.xyz, float3(_28434));
    }
    float3 _28499;
    if (_387._m33.w > 0.5)
    {
        _28499 = _28498 / (float3(1.0) + _28498);
    }
    else
    {
        _28499 = _28498;
    }
    out.m_6394 = float4(_28499, ((in.m_5055.w * _3970._m0.w) * _26088.w) * in.m_5075.w);
    float2 _28500;
    do
    {
        if (in.m_6404.w <= 0.0)
        {
            _28500 = float2(0.0);
            break;
        }
        _28500 = ((in.m_6404.xy / float2(in.m_6404.w)) - (in.m_6403.xy / float2(in.m_6403.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6402 = _28500;
    return out;
}

