// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: e2e98f23a6d34ccf
// glsl-fnv1a64: 1435de29f742ccf0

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

struct _294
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

struct _1419
{
    uint _m0[1];
};

struct _1681
{
    uint _m0[1];
};

struct _2673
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

struct _3356
{
    float4 _m0[1024];
};

struct _3390
{
    float4 _m0[1024];
};

struct _3398
{
    float4 _m0[1024];
};

struct _3491
{
    uint4 _m0[1024];
};

struct _3512
{
    uint4 _m0[1024];
};

constant float3 _13176 = {};
constant float2 _13214 = {};
constant float4 _13229 = {};

constant spvUnsafeArray<float3, 4> _900 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1217 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1226 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2386 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4932 [[color(0)]];
    float2 m_4940 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3365 [[user(locn0)]];
    float3 m_2744 [[user(locn1)]];
    float2 m_3731 [[user(locn2)]];
    float4 m_3764 [[user(locn3)]];
    float3 m_2778 [[user(locn4)]];
    float4 m_4094 [[user(locn5)]];
    float4 m_4941 [[user(locn6)]];
    float4 m_4942 [[user(locn7)]];
    float4 m_2749 [[user(locn8)]];
    float4 m_3784 [[user(locn9)]];
    float4 m_4387 [[user(locn10)]];
    float3 m_2884 [[user(locn11)]];
    float3 m_2886 [[user(locn12)]];
    float3 m_2888 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2673& _2675 [[buffer(2)]], constant _3356& _3358 [[buffer(3)]], constant _3390& _3392 [[buffer(4)]], constant _3398& _3400 [[buffer(5)]], constant _3491& _3493 [[buffer(6)]], constant _3512& _3514 [[buffer(7)]], constant _294& _296 [[buffer(15)]], const device _1419& _1421 [[buffer(22)]], const device _1681& _1683 [[buffer(24)]], texture2d<float> _316 [[texture(0)]], texture2d<float> _3755 [[texture(1)]], texture2d<float> _4173 [[texture(2)]], texture2d<float> _3140 [[texture(3)]], texture2d<float> _3678 [[texture(4)]], texture2d<float> _4819 [[texture(5)]], texture2d<float> _2324 [[texture(6)]], texture2d<float> _2430 [[texture(7)]], sampler _316Smplr [[sampler(0)]], sampler _2326 [[sampler(1)]], sampler _2432 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3745 = float2(dot(_2675._m2.xy, in.m_3731) + _2675._m2.z, dot(_2675._m3.xy, in.m_3731) + _2675._m3.z);
    bool _3749 = _2675._m7.x > 0.0;
    float4 _13145;
    float3 _13163;
    float3 _13183;
    float2 _13202;
    float4 _13221;
    float2 _13246;
    float4 _13266;
    float2 _13293;
    float4 _13315;
    if (_3749)
    {
        float3 _5082 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * fast::normalize(in.m_2744));
        float3 _5088 = fast::max(abs(_5082) - float3(0.5), float3(0.0));
        float3 _5091 = _5088 * _5088;
        float3 _5103 = _5091 / float3(fast::max((_5091.x + _5091.y) + _5091.z, 9.9999999392252902907785028219223e-09));
        float3 _5106 = in.m_2778 * _2675._m7.x;
        float3 _5108 = dfdx(in.m_2778);
        float3 _5110 = _5108 * _2675._m7.x;
        float3 _5112 = dfdy(in.m_2778);
        float3 _5114 = _5112 * _2675._m7.x;
        bool _5173 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float2 _13133;
        if (_5173)
        {
            _13133 = _5106.yz;
        }
        else
        {
            _13133 = float2(_5106.z, -_5106.y);
        }
        float2 _5122 = _13133 + _2675._m7.zw;
        bool _5190 = _2675._m7.y > 1.5;
        float2 _13134;
        if (_5190)
        {
            _13134 = _5106.zx;
        }
        else
        {
            _13134 = _5106.xz;
        }
        float2 _5127 = _13134 + _2675._m7.zw;
        float2 _13135;
        if (_5173)
        {
            _13135 = _5106.yx;
        }
        else
        {
            _13135 = float2(_5106.x, -_5106.y);
        }
        float2 _5132 = _13135 + _2675._m7.zw;
        float2 _13136;
        if (_5173)
        {
            _13136 = _5110.yz;
        }
        else
        {
            _13136 = float2(_5110.z, -_5110.y);
        }
        float2 _13137;
        if (_5173)
        {
            _13137 = _5114.yz;
        }
        else
        {
            _13137 = float2(_5114.z, -_5114.y);
        }
        float4 _5143 = float4(_13136, _13137);
        float2 _13138;
        if (_5190)
        {
            _13138 = _5110.zx;
        }
        else
        {
            _13138 = _5110.xz;
        }
        float2 _13139;
        if (_5190)
        {
            _13139 = _5114.zx;
        }
        else
        {
            _13139 = _5114.xz;
        }
        float4 _5154 = float4(_13138, _13139);
        float2 _13140;
        if (_5173)
        {
            _13140 = _5110.yx;
        }
        else
        {
            _13140 = float2(_5110.x, -_5110.y);
        }
        float2 _13141;
        if (_5173)
        {
            _13141 = _5114.yx;
        }
        else
        {
            _13141 = float2(_5114.x, -_5114.y);
        }
        float4 _5165 = float4(_13140, _13141);
        float _5329 = _5103.x;
        float4 _13142;
        if (_5329 > 0.0)
        {
            _13142 = _3755.sample(_2326, _5122, gradient2d(_5143.xy, _5143.zw)) * _5329;
        }
        else
        {
            _13142 = float4(0.0);
        }
        float _5348 = _5103.y;
        float4 _13143;
        if (_5348 > 0.0)
        {
            _13143 = _13142 + (_3755.sample(_2326, _5127, gradient2d(_5154.xy, _5154.zw)) * _5348);
        }
        else
        {
            _13143 = _13142;
        }
        float _5367 = _5103.z;
        float4 _13144;
        if (_5367 > 0.0)
        {
            _13144 = _13143 + (_3755.sample(_2326, _5132, gradient2d(_5165.xy, _5165.zw)) * _5367);
        }
        else
        {
            _13144 = _13143;
        }
        _13315 = _5165;
        _13293 = _5132;
        _13266 = _5154;
        _13246 = _5127;
        _13221 = _5143;
        _13202 = _5122;
        _13183 = _5103;
        _13163 = _5082;
        _13145 = _13144;
    }
    else
    {
        _13315 = _13229;
        _13293 = _13214;
        _13266 = _13229;
        _13246 = _13214;
        _13221 = _13229;
        _13202 = _13214;
        _13183 = _13176;
        _13163 = _13176;
        _13145 = _3755.sample(_2326, _3745);
    }
    float3 _3788 = ((in.m_3764.xyz * _2675._m0.xyz) * _13145.xyz) * in.m_3784.xyz;
    float3 _13148;
    if (_2675._m1.x > 0.5)
    {
        float2 _3803 = floor(in.m_3365.xz * float2(0.5));
        _13148 = _3788 * ((mod(abs(_3803.x + _3803.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _13148 = _3788;
    }
    float3 _13520;
    float _14109;
    float2 _14183;
    if (_2675._m3.w > 0.5)
    {
        float3 _5444;
        float2 _5451;
        float _13146;
        do
        {
            float3 _5415 = float4(_2675._m2.w, _2675._m3.w, 0.0, 0.0).xyy;
            float3 _5418 = floor(_5415 * float3(1.52587890625e-05));
            float3 _5423 = _5415 - (_5418 * 65536.0);
            float3 _5426 = floor(_5423 * float3(0.00390625));
            float3 _5434 = _5423 - (_5426 * 256.0);
            _5444 = (float3(_5434.x, _5426.x, _5418.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5451 = float2(_5434.y, _5426.y) * float2(0.0039215688593685626983642578125);
            float _5454 = _5418.y - 128.0;
            float _5460 = floor(_5454 * 0.03125) * 0.3333333432674407958984375;
            float3 _5466 = fast::normalize(in.m_2744);
            float _5470 = dot(_5466, in.m_2749.xyz);
            float _5482 = (_5470 / fast::max(length(in.m_2749.xyz - (_5466 * _5470)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5482) < (-2.0))
            {
                _13146 = 0.0;
                break;
            }
            float3 _5490 = in.m_2778 * (4.0 * exp2(mod(_5454, 32.0) * 0.3333333432674407958984375));
            float3 _5534 = floor(_5490);
            float3 _5537 = _5490 - _5534;
            float3 _5545 = (_5537 * _5537) * (float3(3.0) - (_5537 * 2.0));
            uint3 _5612 = uint3(int3(_5534));
            uint _5625 = (((_5612.x * 1597334677u) ^ (_5612.y * 3812015801u)) ^ (_5612.z * 2798796415u)) * 1597334677u;
            uint3 _5640 = uint3(int3(_5534 + float3(1.0, 0.0, 0.0)));
            uint _5653 = (((_5640.x * 1597334677u) ^ (_5640.y * 3812015801u)) ^ (_5640.z * 2798796415u)) * 1597334677u;
            float _5554 = _5545.x;
            uint3 _5668 = uint3(int3(_5534 + float3(0.0, 1.0, 0.0)));
            uint _5681 = (((_5668.x * 1597334677u) ^ (_5668.y * 3812015801u)) ^ (_5668.z * 2798796415u)) * 1597334677u;
            uint3 _5696 = uint3(int3(_5534 + float3(1.0, 1.0, 0.0)));
            uint _5709 = (((_5696.x * 1597334677u) ^ (_5696.y * 3812015801u)) ^ (_5696.z * 2798796415u)) * 1597334677u;
            float _5570 = _5545.y;
            uint3 _5724 = uint3(int3(_5534 + float3(0.0, 0.0, 1.0)));
            uint _5737 = (((_5724.x * 1597334677u) ^ (_5724.y * 3812015801u)) ^ (_5724.z * 2798796415u)) * 1597334677u;
            uint3 _5752 = uint3(int3(_5534 + float3(1.0, 0.0, 1.0)));
            uint _5765 = (((_5752.x * 1597334677u) ^ (_5752.y * 3812015801u)) ^ (_5752.z * 2798796415u)) * 1597334677u;
            uint3 _5780 = uint3(int3(_5534 + float3(0.0, 1.0, 1.0)));
            uint _5793 = (((_5780.x * 1597334677u) ^ (_5780.y * 3812015801u)) ^ (_5780.z * 2798796415u)) * 1597334677u;
            uint3 _5808 = uint3(int3(_5534 + float3(1.0)));
            uint _5821 = (((_5808.x * 1597334677u) ^ (_5808.y * 3812015801u)) ^ (_5808.z * 2798796415u)) * 1597334677u;
            float3 _5496 = (_5490 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5847 = floor(_5496);
            float3 _5850 = _5496 - _5847;
            float3 _5858 = (_5850 * _5850) * (float3(3.0) - (_5850 * 2.0));
            uint3 _5925 = uint3(int3(_5847));
            uint _5938 = (((_5925.x * 1597334677u) ^ (_5925.y * 3812015801u)) ^ (_5925.z * 2798796415u)) * 1597334677u;
            uint3 _5953 = uint3(int3(_5847 + float3(1.0, 0.0, 0.0)));
            uint _5966 = (((_5953.x * 1597334677u) ^ (_5953.y * 3812015801u)) ^ (_5953.z * 2798796415u)) * 1597334677u;
            float _5867 = _5858.x;
            uint3 _5981 = uint3(int3(_5847 + float3(0.0, 1.0, 0.0)));
            uint _5994 = (((_5981.x * 1597334677u) ^ (_5981.y * 3812015801u)) ^ (_5981.z * 2798796415u)) * 1597334677u;
            uint3 _6009 = uint3(int3(_5847 + float3(1.0, 1.0, 0.0)));
            uint _6022 = (((_6009.x * 1597334677u) ^ (_6009.y * 3812015801u)) ^ (_6009.z * 2798796415u)) * 1597334677u;
            float _5883 = _5858.y;
            uint3 _6037 = uint3(int3(_5847 + float3(0.0, 0.0, 1.0)));
            uint _6050 = (((_6037.x * 1597334677u) ^ (_6037.y * 3812015801u)) ^ (_6037.z * 2798796415u)) * 1597334677u;
            uint3 _6065 = uint3(int3(_5847 + float3(1.0, 0.0, 1.0)));
            uint _6078 = (((_6065.x * 1597334677u) ^ (_6065.y * 3812015801u)) ^ (_6065.z * 2798796415u)) * 1597334677u;
            uint3 _6093 = uint3(int3(_5847 + float3(0.0, 1.0, 1.0)));
            uint _6106 = (((_6093.x * 1597334677u) ^ (_6093.y * 3812015801u)) ^ (_6093.z * 2798796415u)) * 1597334677u;
            uint3 _6121 = uint3(int3(_5847 + float3(1.0)));
            uint _6134 = (((_6121.x * 1597334677u) ^ (_6121.y * 3812015801u)) ^ (_6121.z * 2798796415u)) * 1597334677u;
            float _5501 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5460);
            float _5505 = ((mix(mix(mix(float((_5625 ^ (_5625 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5653 ^ (_5653 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5554), mix(float((_5681 ^ (_5681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5709 ^ (_5709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5554), _5570), mix(mix(float((_5737 ^ (_5737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5765 ^ (_5765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5554), mix(float((_5793 ^ (_5793 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5821 ^ (_5821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5554), _5570), _5545.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5938 ^ (_5938 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5966 ^ (_5966 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5867), mix(float((_5994 ^ (_5994 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6022 ^ (_6022 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5867), _5883), mix(mix(float((_6050 ^ (_6050 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6078 ^ (_6078 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5867), mix(float((_6106 ^ (_6106 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6134 ^ (_6134 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5867), _5883), _5858.z) * 0.3499999940395355224609375)) - 0.5;
            _13146 = smoothstep(-_5501, _5501, (_5482 + (-24.450000762939453125)) + (_5505 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5460)));
            break;
        } while(false);
        _14183 = _5451;
        _14109 = _13146;
        _13520 = mix(_13148, (in.m_3764.xyz * _5444) * mix(float3(1.0), _13145.xyz * 2.0, float3(0.5)), float3(_13146));
    }
    else
    {
        _14183 = float2(0.0);
        _14109 = 0.0;
        _13520 = _13148;
    }
    float3 _3845 = fast::normalize(in.m_2744);
    bool _3849 = _2675._m6.w < (-0.5);
    float3 _13152;
    float3 _13160;
    float4 _13992;
    if (_3849)
    {
        float4 _3859 = _3678.sample(_2326, in.m_3731);
        float3 _3869 = in.m_2749.xyz - (_3845 * dot(_3845, in.m_2749.xyz));
        float3 _13151;
        if (dot(_3869, _3869) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3878 = fast::normalize(_3869);
            _13151 = fast::normalize(((_3878 * ((_3859.x * 2.0) - 1.0)) + ((cross(_3845, _3878) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * ((_3859.y * 2.0) - 1.0))) + (_3845 * ((_3859.z * 2.0) - 1.0)));
        }
        else
        {
            _13151 = _3845;
        }
        float3 _13178;
        if (_3749)
        {
            _13178 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * _13151);
        }
        else
        {
            _13178 = _13163;
        }
        _13992 = _3859;
        _13160 = _13178;
        _13152 = _13151;
    }
    else
    {
        _13992 = float4(0.5, 0.5, 1.0, 1.0);
        _13160 = _13163;
        _13152 = _3845;
    }
    bool _3934 = _2675._m6.y > 0.5;
    float3 _13338;
    if (_3934 && _3749)
    {
        bool _6181 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float3 _6184 = sign(_13160 + float3(9.9999999747524270787835121154785e-07));
        float3 _13284;
        if (_13183.x > 0.0)
        {
            bool3 _6190 = bool3(_6181);
            float3 _6191 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6190);
            float3 _6194 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6190);
            float3 _6199 = float3(_6184.x, 0.0, 0.0);
            float4 _6312 = _3140.sample(_2326, _13202, gradient2d(_13221.xy, _13221.zw));
            float3 _13234;
            if (_2675._m6.z > 0.5)
            {
                float2 _13233;
                if (_2675._m6.z > 1.5)
                {
                    _13233 = _6312.xw;
                }
                else
                {
                    _13233 = _6312.xy;
                }
                float2 _6374 = (_13233 * 2.0) - float2(1.0);
                _13234 = float3(_6374, sqrt(fast::clamp(1.0 - dot(_6374, _6374), 0.0, 1.0)));
            }
            else
            {
                _13234 = (_6312.xyz * 2.0) - float3(1.0);
            }
            float2 _6396 = _13234.xy * _2675._m4.z;
            float3 _12810 = _13234;
            _12810.x = _6396.x;
            _12810.y = _6396.y;
            float3 _6324 = float3(dot(_13160, _6191), dot(_13160, _6194), dot(_13160, _6199)) + float3(0.0, 0.0, 1.0);
            float3 _6326 = _12810 * float3(-1.0, -1.0, 1.0);
            float3 _6337 = ((_6324 * dot(_6324, _6326)) / float3(_6324.z)) - _6326;
            _13284 = (((_6191 * _6337.x) + (_6194 * _6337.y)) + (_6199 * _6337.z)) * _13183.x;
        }
        else
        {
            _13284 = float3(0.0);
        }
        float3 _13333;
        if (_13183.y > 0.0)
        {
            bool3 _6215 = bool3(_2675._m7.y > 1.5);
            float3 _6216 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6215);
            float3 _6220 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6215);
            float3 _6225 = float3(0.0, _6184.y, 0.0);
            float4 _6417 = _3140.sample(_2326, _13246, gradient2d(_13266.xy, _13266.zw));
            float3 _13278;
            if (_2675._m6.z > 0.5)
            {
                float2 _13277;
                if (_2675._m6.z > 1.5)
                {
                    _13277 = _6417.xw;
                }
                else
                {
                    _13277 = _6417.xy;
                }
                float2 _6479 = (_13277 * 2.0) - float2(1.0);
                _13278 = float3(_6479, sqrt(fast::clamp(1.0 - dot(_6479, _6479), 0.0, 1.0)));
            }
            else
            {
                _13278 = (_6417.xyz * 2.0) - float3(1.0);
            }
            float2 _6501 = _13278.xy * _2675._m4.z;
            float3 _12821 = _13278;
            _12821.x = _6501.x;
            _12821.y = _6501.y;
            float3 _6429 = float3(dot(_13160, _6216), dot(_13160, _6220), dot(_13160, _6225)) + float3(0.0, 0.0, 1.0);
            float3 _6431 = _12821 * float3(-1.0, -1.0, 1.0);
            float3 _6442 = ((_6429 * dot(_6429, _6431)) / float3(_6429.z)) - _6431;
            _13333 = _13284 + ((((_6216 * _6442.x) + (_6220 * _6442.y)) + (_6225 * _6442.z)) * _13183.y);
        }
        else
        {
            _13333 = _13284;
        }
        float3 _13334;
        if (_13183.z > 0.0)
        {
            bool3 _6240 = bool3(_6181);
            float3 _6241 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6240);
            float3 _6244 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6240);
            float3 _6249 = float3(0.0, 0.0, _6184.z);
            float4 _6522 = _3140.sample(_2326, _13293, gradient2d(_13315.xy, _13315.zw));
            float3 _13327;
            if (_2675._m6.z > 0.5)
            {
                float2 _13326;
                if (_2675._m6.z > 1.5)
                {
                    _13326 = _6522.xw;
                }
                else
                {
                    _13326 = _6522.xy;
                }
                float2 _6584 = (_13326 * 2.0) - float2(1.0);
                _13327 = float3(_6584, sqrt(fast::clamp(1.0 - dot(_6584, _6584), 0.0, 1.0)));
            }
            else
            {
                _13327 = (_6522.xyz * 2.0) - float3(1.0);
            }
            float2 _6606 = _13327.xy * _2675._m4.z;
            float3 _12832 = _13327;
            _12832.x = _6606.x;
            _12832.y = _6606.y;
            float3 _6534 = float3(dot(_13160, _6241), dot(_13160, _6244), dot(_13160, _6249)) + float3(0.0, 0.0, 1.0);
            float3 _6536 = _12832 * float3(-1.0, -1.0, 1.0);
            float3 _6547 = ((_6534 * dot(_6534, _6536)) / float3(_6534.z)) - _6536;
            _13334 = _13333 + ((((_6241 * _6547.x) + (_6244 * _6547.y)) + (_6249 * _6547.z)) * _13183.z);
        }
        else
        {
            _13334 = _13333;
        }
        float3 _6270 = cross(in.m_2884, in.m_2886);
        _13338 = fast::normalize((float3x3(cross(in.m_2886, in.m_2888), cross(in.m_2888, in.m_2884), _6270) * _13334) * ((dot(_6270, in.m_2888) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _13339;
        if (_3934)
        {
            float3 _3955 = in.m_2749.xyz - (_13152 * dot(_13152, in.m_2749.xyz));
            float3 _13340;
            if (dot(_3955, _3955) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3963 = fast::normalize(_3955);
                float4 _3978 = _3140.sample(_2326, _3745);
                float3 _13155;
                if (_2675._m6.z > 0.5)
                {
                    float2 _13154;
                    if (_2675._m6.z > 1.5)
                    {
                        _13154 = _3978.xw;
                    }
                    else
                    {
                        _13154 = _3978.xy;
                    }
                    float2 _3999 = (_13154 * 2.0) - float2(1.0);
                    _13155 = float3(_3999, sqrt(fast::clamp(1.0 - dot(_3999, _3999), 0.0, 1.0)));
                }
                else
                {
                    _13155 = (_3978.xyz * 2.0) - float3(1.0);
                }
                float2 _4021 = _13155.xy * _2675._m4.z;
                _13340 = fast::normalize(((_3963 * _4021.x) + ((cross(_13152, _3963) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * _4021.y)) + (_13152 * _13155.z));
            }
            else
            {
                _13340 = _13152;
            }
            _13339 = _13340;
        }
        else
        {
            _13339 = _13152;
        }
        _13338 = _13339;
    }
    bool _4044 = _2675._m5.w > 0.5;
    float _13335;
    if (_4044)
    {
        _13335 = fast::clamp(_2675._m1.z, 0.0, 1.0);
    }
    else
    {
        _13335 = 0.0;
    }
    bool _4062;
    if (_4044)
    {
        _4062 = !gl_FrontFacing;
    }
    else
    {
        _4062 = _4044;
    }
    float3 _13450;
    if (_4062 && (_13335 <= 0.0))
    {
        _13450 = -_13338;
    }
    else
    {
        _13450 = _13338;
    }
    float3 _4074 = fast::normalize(_296._m4.xyz);
    float3 _4080 = _296._m6.xyz - in.m_3365;
    float3 _4081 = fast::normalize(_4080);
    float3 _4086 = fast::normalize(_4074 + _4081);
    float3 _4092 = _3845 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4097 = in.m_4094.x > 0.5;
    float3 _14250;
    float _14302;
    if ((_296._m5.w > 0.5) && _4097)
    {
        float _6648;
        float _13418;
        float3 _13419;
        do
        {
            int _6640 = int(_296._m21.x);
            _6648 = dot(_296._m20.xyz, in.m_3365) + _296._m20.w;
            int _13341;
            _13341 = 0;
            for (;;)
            {
                bool _6654 = _13341 < (_6640 - 1);
                bool _6662;
                if (_6654)
                {
                    _6662 = _6648 > _296._m16[_13341];
                }
                else
                {
                    _6662 = _6654;
                }
                if (_6662)
                {
                    _13341++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6648 > _296._m16[_13341])
            {
                _13419 = float3(1.0);
                _13418 = 1.0;
                break;
            }
            float _6783;
            bool _6784;
            float _6680 = dot(_4092, _4074);
            float _6686 = sqrt(fast::max(1.0 - (_6680 * _6680), 0.0));
            float _13343;
            do
            {
                _6783 = _296._m25.z;
                _6784 = _6783 <= 0.0;
                if (_6784)
                {
                    _13343 = _296._m22.z;
                    break;
                }
                _13343 = fast::max(_296._m25.w * (length(float3(_296._m14[_13341][0].x, _296._m14[_13341][1].x, _296._m14[_13341][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                break;
            } while(false);
            float _13361;
            do
            {
                float4 _6841 = _296._m14[_13341] * float4(in.m_3365 + (_4092 * (_296._m18[_13341] * (1.0 + (_13343 * _6686)))), 1.0);
                float _6844 = _6841.x;
                bool _6845 = _6844 < 0.0;
                bool _6852;
                if (!_6845)
                {
                    _6852 = _6844 > 1.0;
                }
                else
                {
                    _6852 = _6845;
                }
                bool _6859;
                if (!_6852)
                {
                    _6859 = _6841.y < 0.0;
                }
                else
                {
                    _6859 = _6852;
                }
                bool _6866;
                if (!_6859)
                {
                    _6866 = _6841.y > 1.0;
                }
                else
                {
                    _6866 = _6859;
                }
                if (_6866)
                {
                    _13361 = 1.0;
                    break;
                }
                float2 _6879 = float2(float(_13341 & 1), float(_13341 >> 1)) * _296._m23.xy;
                float _6886 = fast::min(_6841.z, 1.0) - _296._m19[_13341];
                float2 _6909 = _6879 + (_6841.xy * _296._m23.xy);
                float2 _6922 = _296._m22.xy * 0.5;
                float4 _6935 = float4(_6879 + _6922, (_6879 + _296._m23.xy) - _6922);
                float _13359;
                do
                {
                    int _6952 = int(_6783);
                    if (_6952 > 0)
                    {
                        float2 _6986 = _296._m22.xy * _13343;
                        float _6988 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6996 = 1.0 / float(_6952);
                        float _13357;
                        float _13358;
                        float2 _13360;
                        _13360 = float2(cos(_6988), sin(_6988));
                        _13358 = 0.0;
                        _13357 = 0.0;
                        for (int _13356 = 0; _13356 < _6952; )
                        {
                            float _7007 = (float(_13356) + 0.5) * _6996;
                            float _7014 = 1.0 - (0.5 * _7007);
                            float2 _7024 = fast::clamp(_6909 + ((_13360 * sqrt(_7007)) * _6986), _6935.xy, _6935.zw);
                            _13360 = float2((_13360.x * (-0.7373688220977783203125)) - (_13360.y * 0.675490319728851318359375), (_13360.x * 0.675490319728851318359375) + (_13360.y * (-0.7373688220977783203125)));
                            _13358 += _7014;
                            _13357 += (_7014 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7024, _6886).xy, _6886));
                            _13356++;
                            continue;
                        }
                        _13359 = _13357 / _13358;
                        break;
                    }
                    float _13355;
                    do
                    {
                        int _7100 = int(_296._m22.z);
                        if (_7100 <= 0)
                        {
                            _13355 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_6909, _6935.xy, _6935.zw), _6886).xy, _6886);
                            break;
                        }
                        float2 _7123 = (_6909 / _296._m22.xy) + float2(0.5);
                        float2 _7124 = floor(_7123);
                        float2 _7129 = _7123 - _7124;
                        float2 _7132 = _7124 - float2(0.5);
                        bool _7136 = _7100 == 1;
                        spvUnsafeArray<float2, 3> _7084;
                        spvUnsafeArray<float2, 3> _7085;
                        if (_7136)
                        {
                            float2 _7139 = _7129 * 2.0;
                            _7084[0] = float2(3.0) - _7139;
                            _7084[1] = float2(1.0) + _7139;
                            _7085[0] = ((float2(2.0) - _7129) / _7084[0]) - float2(1.0);
                            _7085[1] = (_7129 / _7084[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7166 = _7129 * 3.0;
                            _7084[0] = float2(4.0) - _7166;
                            _7084[1] = float2(7.0);
                            _7084[2] = float2(1.0) + _7166;
                            _7085[0] = ((float2(3.0) - (_7129 * 2.0)) / _7084[0]) - float2(2.0);
                            _7085[1] = (float2(3.0) + _7129) / _7084[1];
                            _7085[2] = (_7129 / _7084[2]) + float2(2.0);
                        }
                        int _15282 = _7136 ? 2 : 3;
                        int _13345;
                        float _13348;
                        _13348 = 0.0;
                        _13345 = 0;
                        float _13354;
                        for (; _13345 < _15282; _13348 = _13354, _13345++)
                        {
                            _13354 = _13348;
                            for (int _13351 = 0; _13351 < _15282; )
                            {
                                float2 _7228 = fast::clamp(_296._m22.xy * (_7132 + float2(_7085[_13351].x, _7085[_13345].y)), _6935.xy, _6935.zw);
                                _13354 += ((_7084[_13351].x * _7084[_13345].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7228, _6886).xy, _6886));
                                _13351++;
                                continue;
                            }
                        }
                        _13355 = _13348 * (_7136 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13359 = _13355;
                    break;
                } while(false);
                _13361 = _13359;
                break;
            } while(false);
            float3 _13413;
            float _13416;
            if (_6648 > _296._m17[_13341])
            {
                float _6722 = (_6648 - _296._m17[_13341]) / (_296._m16[_13341] - _296._m17[_13341]);
                int _6724 = _13341 + 1;
                float3 _13414;
                float _13417;
                if (_6724 < _6640)
                {
                    float _13372;
                    do
                    {
                        if (_6784)
                        {
                            _13372 = _296._m22.z;
                            break;
                        }
                        _13372 = fast::max(_296._m25.w * (length(float3(_296._m14[_6724][0].x, _296._m14[_6724][1].x, _296._m14[_6724][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13391;
                    do
                    {
                        float4 _7327 = _296._m14[_6724] * float4(in.m_3365 + (_4092 * (_296._m18[_6724] * (1.0 + (_13372 * _6686)))), 1.0);
                        float _7330 = _7327.x;
                        bool _7331 = _7330 < 0.0;
                        bool _7338;
                        if (!_7331)
                        {
                            _7338 = _7330 > 1.0;
                        }
                        else
                        {
                            _7338 = _7331;
                        }
                        bool _7345;
                        if (!_7338)
                        {
                            _7345 = _7327.y < 0.0;
                        }
                        else
                        {
                            _7345 = _7338;
                        }
                        bool _7352;
                        if (!_7345)
                        {
                            _7352 = _7327.y > 1.0;
                        }
                        else
                        {
                            _7352 = _7345;
                        }
                        if (_7352)
                        {
                            _13391 = 1.0;
                            break;
                        }
                        float2 _7365 = float2(float(_6724 & 1), float(_6724 >> 1)) * _296._m23.xy;
                        float _7372 = fast::min(_7327.z, 1.0) - _296._m19[_6724];
                        float2 _7395 = _7365 + (_7327.xy * _296._m23.xy);
                        float2 _7408 = _296._m22.xy * 0.5;
                        float4 _7421 = float4(_7365 + _7408, (_7365 + _296._m23.xy) - _7408);
                        float _13389;
                        do
                        {
                            int _7438 = int(_6783);
                            if (_7438 > 0)
                            {
                                float2 _7472 = _296._m22.xy * _13372;
                                float _7474 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7482 = 1.0 / float(_7438);
                                float _13387;
                                float _13388;
                                float2 _13390;
                                _13390 = float2(cos(_7474), sin(_7474));
                                _13388 = 0.0;
                                _13387 = 0.0;
                                for (int _13386 = 0; _13386 < _7438; )
                                {
                                    float _7493 = (float(_13386) + 0.5) * _7482;
                                    float _7500 = 1.0 - (0.5 * _7493);
                                    float2 _7510 = fast::clamp(_7395 + ((_13390 * sqrt(_7493)) * _7472), _7421.xy, _7421.zw);
                                    _13390 = float2((_13390.x * (-0.7373688220977783203125)) - (_13390.y * 0.675490319728851318359375), (_13390.x * 0.675490319728851318359375) + (_13390.y * (-0.7373688220977783203125)));
                                    _13388 += _7500;
                                    _13387 += (_7500 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7510, _7372).xy, _7372));
                                    _13386++;
                                    continue;
                                }
                                _13389 = _13387 / _13388;
                                break;
                            }
                            float _13385;
                            do
                            {
                                int _7586 = int(_296._m22.z);
                                if (_7586 <= 0)
                                {
                                    _13385 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_7395, _7421.xy, _7421.zw), _7372).xy, _7372);
                                    break;
                                }
                                float2 _7609 = (_7395 / _296._m22.xy) + float2(0.5);
                                float2 _7610 = floor(_7609);
                                float2 _7615 = _7609 - _7610;
                                float2 _7618 = _7610 - float2(0.5);
                                bool _7622 = _7586 == 1;
                                spvUnsafeArray<float2, 3> _7570;
                                spvUnsafeArray<float2, 3> _7571;
                                if (_7622)
                                {
                                    float2 _7625 = _7615 * 2.0;
                                    _7570[0] = float2(3.0) - _7625;
                                    _7570[1] = float2(1.0) + _7625;
                                    _7571[0] = ((float2(2.0) - _7615) / _7570[0]) - float2(1.0);
                                    _7571[1] = (_7615 / _7570[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7652 = _7615 * 3.0;
                                    _7570[0] = float2(4.0) - _7652;
                                    _7570[1] = float2(7.0);
                                    _7570[2] = float2(1.0) + _7652;
                                    _7571[0] = ((float2(3.0) - (_7615 * 2.0)) / _7570[0]) - float2(2.0);
                                    _7571[1] = (float2(3.0) + _7615) / _7570[1];
                                    _7571[2] = (_7615 / _7570[2]) + float2(2.0);
                                }
                                int _15284 = _7622 ? 2 : 3;
                                int _13375;
                                float _13378;
                                _13378 = 0.0;
                                _13375 = 0;
                                float _13384;
                                for (; _13375 < _15284; _13378 = _13384, _13375++)
                                {
                                    _13384 = _13378;
                                    for (int _13381 = 0; _13381 < _15284; )
                                    {
                                        float2 _7714 = fast::clamp(_296._m22.xy * (_7618 + float2(_7571[_13381].x, _7571[_13375].y)), _7421.xy, _7421.zw);
                                        _13384 += ((_7570[_13381].x * _7570[_13375].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7714, _7372).xy, _7372));
                                        _13381++;
                                        continue;
                                    }
                                }
                                _13385 = _13378 * (_7622 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13389 = _13385;
                            break;
                        } while(false);
                        _13391 = _13389;
                        break;
                    } while(false);
                    _13417 = mix(_13361, _13391, _6722);
                    _13414 = mix(_900[_13341], _900[_6724], float3(_6722));
                }
                else
                {
                    _13417 = mix(_13361, 1.0, _6722);
                    _13414 = _900[_13341];
                }
                _13416 = _13417;
                _13413 = _13414;
            }
            else
            {
                _13416 = _13361;
                _13413 = _900[_13341];
            }
            _13419 = select(float3(1.0), _13413, bool3(_296._m22.w > 0.5));
            _13418 = _13416;
            break;
        } while(false);
        float _14303;
        if (_13418 > 0.0)
        {
            float _13499;
            do
            {
                float _7775 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13450, _4074));
                if ((_296._m21.y < 0.5) || (_7775 <= 0.0))
                {
                    _13499 = 1.0;
                    break;
                }
                int _7786 = int(_296._m24.w);
                int2 _7789 = int2(gl_FragCoord.xy);
                float2 _7796 = float2(_7789) / float2(float(1 << _7786));
                int2 _7800 = _7789 >> int2(_7786);
                int _7803 = int(_296._m21.y);
                float _7814 = (0.004999999888241291046142578125 * _6648) + 0.001000000047497451305389404296875;
                float _7816 = 0.100000001490116119384765625 * _6648;
                float _13477;
                float _13478;
                float _13479;
                _13479 = 0.0;
                _13478 = 255.0;
                _13477 = 0.0;
                float _13485;
                float _13490;
                float _13494;
                float _15167;
                int _13476 = -1;
                float _13486 = _7816;
                for (; _13476 <= 1; _13479 = _13490, _13478 = _15167, _13477 = _13494, _13476++, _13486 = _13485)
                {
                    _13494 = _13477;
                    _13490 = _13479;
                    _13485 = _13486;
                    _15167 = _13478;
                    float _15168;
                    float _15176;
                    float _15178;
                    float _15179;
                    for (int _13481 = -1; _13481 <= 1; _13494 = _15179, _13490 = _15178, _13485 = _15176, _13481++, _15167 = _15168)
                    {
                        int2 _7831 = _7800 + int2(_13481, _13476);
                        int _7833 = _7831.x;
                        bool _7834 = _7833 < 0;
                        bool _7841;
                        if (!_7834)
                        {
                            _7841 = _7831.y < 0;
                        }
                        else
                        {
                            _7841 = _7834;
                        }
                        bool _7849;
                        if (!_7841)
                        {
                            _7849 = _7833 >= _7803;
                        }
                        else
                        {
                            _7849 = _7841;
                        }
                        if (_7849)
                        {
                            _15179 = _13494;
                            _15178 = _13490;
                            _15176 = _13485;
                            _15168 = _15167;
                            continue;
                        }
                        float2 _7858 = fast::max(float2(1.5) - abs(_7796 - float2(_7831)), float2(0.0));
                        float _7863 = _7858.x * _7858.y;
                        int _7870 = (_7831.y * _7803) + _7833;
                        float _7878 = abs(as_type<float>(_1421._m0[_7870] & 4294967040u) - _6648);
                        bool _7881 = _7878 < _13485;
                        float _15171;
                        if (_7881)
                        {
                            _15171 = float(_1421._m0[_7870] & 255u);
                        }
                        else
                        {
                            _15171 = _15167;
                        }
                        float _15287 = _7881 ? _7878 : _13485;
                        if ((_7863 <= 0.0) || (_7878 > _7814))
                        {
                            _15179 = _13494;
                            _15178 = _13490;
                            _15176 = _15287;
                            _15168 = _15171;
                            continue;
                        }
                        _15179 = _13494 + _7863;
                        _15178 = _13490 + (_7863 * float(_1421._m0[_7870] & 255u));
                        _15176 = _15287;
                        _15168 = _15171;
                    }
                }
                float _13480;
                if (_13477 > 0.0)
                {
                    _13480 = _13479 / (255.0 * _13477);
                }
                else
                {
                    _13480 = _13478 * 0.0039215688593685626983642578125;
                }
                _13499 = mix(1.0, _13480, _7775);
                break;
            } while(false);
            _14303 = _13418 * _13499;
        }
        else
        {
            _14303 = _13418;
        }
        _14302 = _14303;
        _14250 = _13520 * _13419;
    }
    else
    {
        _14302 = 1.0;
        _14250 = _13520;
    }
    float3 _4136 = _296._m5.xyz * _296._m4.w;
    bool _4140 = _2675._m6.w > 0.5;
    float _13939;
    if (_4140)
    {
        _13939 = 1.0;
    }
    else
    {
        float4 _13938;
        if (_3749)
        {
            float4 _13832;
            if (_13183.x > 0.0)
            {
                _13832 = _3678.sample(_2326, _13202, gradient2d(_13221.xy, _13221.zw)) * _13183.x;
            }
            else
            {
                _13832 = float4(0.0);
            }
            float4 _13936;
            if (_13183.y > 0.0)
            {
                _13936 = _13832 + (_3678.sample(_2326, _13246, gradient2d(_13266.xy, _13266.zw)) * _13183.y);
            }
            else
            {
                _13936 = _13832;
            }
            float4 _13937;
            if (_13183.z > 0.0)
            {
                _13937 = _13936 + (_3678.sample(_2326, _13293, gradient2d(_13315.xy, _13315.zw)) * _13183.z);
            }
            else
            {
                _13937 = _13936;
            }
            _13938 = _13937;
        }
        else
        {
            _13938 = _3678.sample(_2326, _3745);
        }
        _13939 = 1.0 + (_2675._m4.w * (_13938.x - 1.0));
    }
    float _14046;
    if (_3849)
    {
        float4 _13978;
        if (_3749)
        {
            float4 _13964;
            if (_13183.x > 0.0)
            {
                _13964 = _4173.sample(_2326, _13202, gradient2d(_13221.xy, _13221.zw)) * _13183.x;
            }
            else
            {
                _13964 = float4(0.0);
            }
            float4 _13976;
            if (_13183.y > 0.0)
            {
                _13976 = _13964 + (_4173.sample(_2326, _13246, gradient2d(_13266.xy, _13266.zw)) * _13183.y);
            }
            else
            {
                _13976 = _13964;
            }
            float4 _13977;
            if (_13183.z > 0.0)
            {
                _13977 = _13976 + (_4173.sample(_2326, _13293, gradient2d(_13315.xy, _13315.zw)) * _13183.z);
            }
            else
            {
                _13977 = _13976;
            }
            _13978 = _13977;
        }
        else
        {
            _13978 = _4173.sample(_2326, _3745);
        }
        _14046 = (1.0 + (_2675._m4.w * (_13978.x - 1.0))) * _13992.w;
    }
    else
    {
        _14046 = _13939;
    }
    float _4192 = abs(in.m_2749.w);
    float _14405;
    if (_4192 > 0.0)
    {
        _14405 = _14046 * fast::min(_4192, 1.0);
    }
    else
    {
        _14405 = _14046;
    }
    float3 _14936;
    if (!_4044)
    {
        float _4208 = dot(_13450, _4074);
        float3 _14789;
        if (_296._m29.x > 0.5)
        {
            float _8110 = (_296._m29.z * _13450.x) - (_296._m29.w * _13450.z);
            float _8123 = (_296._m29.w * _13450.x) + (_296._m29.z * _13450.z);
            float _8141 = 1.09254801273345947265625 * _8110;
            spvUnsafeArray<float, 9> _12653 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13450.y, 0.48860299587249755859375 * _8123, 0.48860299587249755859375 * _8110, _8141 * _13450.y, (1.09254801273345947265625 * _13450.y) * _8123, 0.3153919875621795654296875 * (((3.0 * _8123) * _8123) - 1.0), _8141 * _8123, 0.546274006366729736328125 * ((_8110 * _8110) - (_13450.y * _13450.y)) });
            spvUnsafeArray<float, 9> _8055 = _12653;
            float3 _14788;
            _14788 = float3(0.0);
            for (int _14787 = 0; _14787 < 9; )
            {
                _14788 += (_2324.read(uint2((int2(496, 256) + int2(_14787, 0))), 0).xyz * _8055[_14787]);
                _14787++;
                continue;
            }
            _14789 = fast::max(_14788, float3(0.0)) * _296._m29.y;
        }
        else
        {
            _14789 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13450.y * 0.5) + 0.5)) * _296._m8.w;
        }
        float3 _4258 = (_14250 * ((_14789 * _14405) + ((_4136 * fast::max(_4208, 0.0)) * _14302))) + ((_4136 * ((powr(fast::max(dot(_13450, _4086), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4208))) * _14302);
        bool _14838;
        float _14861;
        float3 _14870;
        float _14889;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14889 = 1.0;
                _14870 = float3(0.0);
                _14861 = 1.0;
                _14838 = false;
                break;
            }
            int _8249 = int(_296._m35.x);
            int _8252 = int(_296._m35.y);
            int _8255 = _8249 * _8252;
            int _8512 = int(_296._m35.w + 0.5);
            float _8265 = float(1 << int(_296._m35.z));
            float2 _8267 = float2(int2(gl_FragCoord.xy)) / float2(_8265);
            int2 _8270 = int2(floor(_8267));
            float2 _8274 = _8267 - float2(_8270);
            float _8280 = length(_4080);
            float _8285 = fwidth(_8280);
            float _8293 = ((0.00999999977648258209228515625 * _8280) + 0.00999999977648258209228515625) + ((1.5 * _8285) * _8265);
            float _14797;
            float _14798;
            float3 _14801;
            float _14804;
            _14804 = 0.0;
            _14801 = float3(0.0);
            _14798 = 0.0;
            _14797 = 0.0;
            float _15208;
            float _15213;
            float3 _15222;
            float _15225;
            for (int _14796 = 0; _14796 < 4; _14804 = _15225, _14801 = _15222, _14798 = _15213, _14797 = _15208, _14796++)
            {
                int2 _8303 = int2(_14796 & 1, _14796 >> 1);
                int2 _8312 = min((_8270 + _8303), int2(_8249 - 1, _8252 - 1));
                int _8319 = (_8312.y * _8249) + _8312.x;
                if (abs(as_type<float>(_1683._m0[_8319] & 4294967040u) - _8280) > _8293)
                {
                    _15225 = _14804;
                    _15222 = _14801;
                    _15213 = _14798;
                    _15208 = _14797;
                    continue;
                }
                float2 _8338 = mix(float2(1.0) - _8274, _8274, float2(_8303));
                float _8344 = fast::max(_8338.x * _8338.y, 0.00999999977648258209228515625);
                float3 _15224;
                float _15227;
                if ((_8512 & 2) != 0)
                {
                    int _8379 = (2 * _8255) + _8319;
                    _15227 = _14804 + (_8344 * as_type<float>(_1683._m0[(3 * _8255) + _8319]));
                    _15224 = _14801 + ((float3(float(_1683._m0[_8379] & 511u), float((_1683._m0[_8379] >> uint(9)) & 511u), float((_1683._m0[_8379] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_8379] >> uint(27)) - 24))) * _8344);
                }
                else
                {
                    _15227 = _14804;
                    _15224 = _14801;
                }
                _15225 = _15227;
                _15222 = _15224;
                _15213 = _14798 + (_8344 * float(_1683._m0[_8319] & 255u));
                _15208 = _14797 + _8344;
            }
            if (_14797 < 9.9999997473787516355514526367188e-05)
            {
                _14889 = 1.0;
                _14870 = float3(0.0);
                _14861 = 1.0;
                _14838 = false;
                break;
            }
            _14889 = _14798 / (255.0 * _14797);
            _14870 = _14801 / float3(_14797);
            _14861 = _14804 / _14797;
            _14838 = true;
            break;
        } while(false);
        float3 _14938;
        if (_14838)
        {
            float3 _14910;
            do
            {
                int _8677 = int(_296._m35.w + 0.5);
                float3 _14909;
                if ((_8677 & 1) != 0)
                {
                    _14909 = fast::max(float3(_14889), ((((((_14250 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14889) + ((_14250 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14889) + ((_14250 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14889);
                }
                else
                {
                    _14909 = float3(1.0);
                }
                float3 _8651 = _14789 * _14909;
                if ((_8677 & 2) == 0)
                {
                    _14910 = _8651;
                    break;
                }
                _14910 = mix(_8651, _14870 + (_8651 * _14861), float3(_296._m36.y));
                break;
            } while(false);
            _14938 = _4258 + ((_14250 * (_14910 - _14789)) * _14405);
        }
        else
        {
            _14938 = _4258;
        }
        float3 _14937;
        if (_296._m13.w > 0.5)
        {
            float2 _8736 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _8764 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _8736.y) * _296._m13.x) + _8736.x);
            uint _8766 = _8764 >> uint(2);
            uint _8768 = _8764 & 3u;
            uint _8772 = _3493._m0[_8766][_8768] & 65535u;
            uint _8774 = _3493._m0[_8766][_8768] >> uint(16);
            float3 _14939;
            _14939 = _14938;
            float3 _4364;
            spvUnsafeArray<float2, 3> _9338;
            spvUnsafeArray<float2, 3> _9339;
            spvUnsafeArray<float2, 3> _9701;
            spvUnsafeArray<float2, 3> _9702;
            for (uint _14935 = _8772; _14935 < (_8772 + _8774); _14939 = _4364, _14935++)
            {
                uint _8780 = _14935 / 3u;
                uint _8793 = (_3514._m0[_8780 >> uint(2)][_8780 & 3u] >> ((_14935 - (_8780 * 3u)) * 10u)) & 1023u;
                float3 _8810 = _3358._m0[_8793].xyz - in.m_3365;
                float _8813 = dot(_8810, _8810);
                float _8817 = _8813 * _3358._m0[_8793].w;
                float _8822 = fast::clamp(1.0 - (_8817 * _8817), 0.0, 1.0);
                float3 _8827 = _8810 * rsqrt(fast::max(_8813, 9.9999999392252902907785028219223e-09));
                float _8845 = fast::clamp((dot(-_8827, _3400._m0[_8793].xyz) * _3392._m0[_8793].w) + _3400._m0[_8793].w, 0.0, 1.0);
                float3 _8858 = _3392._m0[_8793].xyz * ((((_8822 * _8822) * _8845) * _8845) / fast::max(_8813, 9.9999997473787516355514526367188e-05));
                float3 _15122;
                if (_4097)
                {
                    float _15043;
                    do
                    {
                        uint _8896 = uint(_296._m21.z);
                        if (_8793 < _8896)
                        {
                            float _8918 = _296._m26[_8793].z * fast::max((_296._m15[_8793] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _8942 = _296._m15[_8793] * float4((in.m_3365 + (_4092 * (_8918 * _296._m25.x))) + (_8827 * (_8918 * _296._m25.y)), 1.0);
                            float _8944 = _8942.w;
                            if (_8944 <= 0.0)
                            {
                                _15043 = 1.0;
                                break;
                            }
                            float3 _8953 = _8942.xyz / float3(_8944);
                            float _8955 = _8953.x;
                            bool _8956 = _8955 < 0.0;
                            bool _8963;
                            if (!_8956)
                            {
                                _8963 = _8955 > 1.0;
                            }
                            else
                            {
                                _8963 = _8956;
                            }
                            bool _8970;
                            if (!_8963)
                            {
                                _8970 = _8953.y < 0.0;
                            }
                            else
                            {
                                _8970 = _8963;
                            }
                            bool _8977;
                            if (!_8970)
                            {
                                _8977 = _8953.y > 1.0;
                            }
                            else
                            {
                                _8977 = _8970;
                            }
                            bool _8984;
                            if (!_8977)
                            {
                                _8984 = _8953.z > 1.0;
                            }
                            else
                            {
                                _8984 = _8977;
                            }
                            if (_8984)
                            {
                                _15043 = 1.0;
                                break;
                            }
                            float _8990 = _8953.z;
                            float2 _9163 = _296._m26[_8793].xy + (_8953.xy * _296._m23.zw);
                            float2 _9176 = _296._m22.xy * 0.5;
                            float4 _9189 = float4(_296._m26[_8793].xy + _9176, (_296._m26[_8793].xy + _296._m23.zw) - _9176);
                            float _15041;
                            do
                            {
                                int _9206 = int(_296._m25.z);
                                if (_9206 > 0)
                                {
                                    float2 _9240 = _296._m22.xy * _296._m25.w;
                                    float _9242 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9250 = 1.0 / float(_9206);
                                    float _15039;
                                    float _15040;
                                    float2 _15042;
                                    _15042 = float2(cos(_9242), sin(_9242));
                                    _15040 = 0.0;
                                    _15039 = 0.0;
                                    for (int _15038 = 0; _15038 < _9206; )
                                    {
                                        float _9261 = (float(_15038) + 0.5) * _9250;
                                        float2 _9265 = _15042 * sqrt(_9261);
                                        float _9268 = 1.0 - (0.5 * _9261);
                                        _15042 = float2((_15042.x * (-0.7373688220977783203125)) - (_15042.y * 0.675490319728851318359375), (_15042.x * 0.675490319728851318359375) + (_15042.y * (-0.7373688220977783203125)));
                                        _15040 += _9268;
                                        _15039 += (_9268 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9163 + (_9265 * _9240), _9189.xy, _9189.zw), _8990).xy, _8990));
                                        _15038++;
                                        continue;
                                    }
                                    _15041 = _15039 / _15040;
                                    break;
                                }
                                float _15037;
                                do
                                {
                                    int _9354 = int(_296._m22.z);
                                    if (_9354 <= 0)
                                    {
                                        float2 _9364 = fast::clamp(_9163, _9189.xy, _9189.zw);
                                        _15037 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_9364, _8990).xy, _8990);
                                        break;
                                    }
                                    float2 _9377 = (_9163 / _296._m22.xy) + float2(0.5);
                                    float2 _9378 = floor(_9377);
                                    float2 _9383 = _9377 - _9378;
                                    float2 _9386 = _9378 - float2(0.5);
                                    bool _9390 = _9354 == 1;
                                    if (_9390)
                                    {
                                        float2 _9393 = _9383 * 2.0;
                                        _9338[0] = float2(3.0) - _9393;
                                        _9338[1] = float2(1.0) + _9393;
                                        _9339[0] = ((float2(2.0) - _9383) / _9338[0]) - float2(1.0);
                                        _9339[1] = (_9383 / _9338[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9420 = _9383 * 3.0;
                                        _9338[0] = float2(4.0) - _9420;
                                        _9338[1] = float2(7.0);
                                        _9338[2] = float2(1.0) + _9420;
                                        _9339[0] = ((float2(3.0) - (_9383 * 2.0)) / _9338[0]) - float2(2.0);
                                        _9339[1] = (float2(3.0) + _9383) / _9338[1];
                                        _9339[2] = (_9383 / _9338[2]) + float2(2.0);
                                    }
                                    int _15289 = _9390 ? 2 : 3;
                                    int _15027;
                                    float _15030;
                                    _15030 = 0.0;
                                    _15027 = 0;
                                    float _15036;
                                    for (; _15027 < _15289; _15030 = _15036, _15027++)
                                    {
                                        _15036 = _15030;
                                        for (int _15033 = 0; _15033 < _15289; )
                                        {
                                            _15036 += ((_9338[_15033].x * _9338[_15027].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9386 + float2(_9339[_15033].x, _9339[_15027].y)), _9189.xy, _9189.zw), _8990).xy, _8990));
                                            _15033++;
                                            continue;
                                        }
                                    }
                                    _15037 = _15030 * (_9390 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _15041 = _15037;
                                break;
                            } while(false);
                            _15043 = _15041;
                            break;
                        }
                        uint _9002 = _8793 - _8896;
                        if (_9002 >= uint(_296._m21.w))
                        {
                            _15043 = 1.0;
                            break;
                        }
                        float _9023 = _296._m27[_9002].w * length(in.m_3365 - _296._m27[_9002].xyz);
                        float3 _9041 = ((in.m_3365 + (_4092 * (_9023 * _296._m25.x))) + (_8827 * (_9023 * _296._m25.y))) - _296._m27[_9002].xyz;
                        float3 _9043 = abs(_9041);
                        float _9045 = _9043.x;
                        float _9047 = _9043.y;
                        bool _9048 = _9045 >= _9047;
                        bool _9056;
                        if (_9048)
                        {
                            _9056 = _9045 >= _9043.z;
                        }
                        else
                        {
                            _9056 = _9048;
                        }
                        float _15007;
                        int _15009;
                        if (_9056)
                        {
                            _15009 = (_9041.x > 0.0) ? 0 : 1;
                            _15007 = _9045;
                        }
                        else
                        {
                            float _9068 = _9043.z;
                            bool _9069 = _9047 >= _9068;
                            int _15010;
                            if (_9069)
                            {
                                _15010 = (_9041.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _15010 = (_9041.z > 0.0) ? 4 : 5;
                            }
                            _15009 = _15010;
                            _15007 = _9069 ? _9047 : _9068;
                        }
                        if (_15007 <= 0.0)
                        {
                            _15043 = 1.0;
                            break;
                        }
                        float2 _9106 = float2(dot(_9041, _1217[_15009]), dot(_9041, _1226[_15009])) / float2(_15007 * _296._m24.z);
                        float _9113 = _296._m28[_9002].z + (_296._m28[_9002].w / _15007);
                        if (_9113 > 1.0)
                        {
                            _15043 = 1.0;
                            break;
                        }
                        float2 _9131 = _296._m28[_9002].xy + (float2(float(spvSMod(_15009, 3)), float(_15009 / 3)) * _296._m24.xy);
                        float2 _9526 = _9131 + (float2(0.5 + (0.5 * _9106.x), 0.5 - (0.5 * _9106.y)) * _296._m24.xy);
                        float2 _9539 = _296._m22.xy * 0.5;
                        float4 _9552 = float4(_9131 + _9539, (_9131 + _296._m24.xy) - _9539);
                        float _15025;
                        do
                        {
                            int _9569 = int(_296._m25.z);
                            if (_9569 > 0)
                            {
                                float2 _9603 = _296._m22.xy * _296._m25.w;
                                float _9605 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9613 = 1.0 / float(_9569);
                                float _15023;
                                float _15024;
                                float2 _15026;
                                _15026 = float2(cos(_9605), sin(_9605));
                                _15024 = 0.0;
                                _15023 = 0.0;
                                for (int _15022 = 0; _15022 < _9569; )
                                {
                                    float _9624 = (float(_15022) + 0.5) * _9613;
                                    float2 _9628 = _15026 * sqrt(_9624);
                                    float _9631 = 1.0 - (0.5 * _9624);
                                    _15026 = float2((_15026.x * (-0.7373688220977783203125)) - (_15026.y * 0.675490319728851318359375), (_15026.x * 0.675490319728851318359375) + (_15026.y * (-0.7373688220977783203125)));
                                    _15024 += _9631;
                                    _15023 += (_9631 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9526 + (_9628 * _9603), _9552.xy, _9552.zw), _9113).xy, _9113));
                                    _15022++;
                                    continue;
                                }
                                _15025 = _15023 / _15024;
                                break;
                            }
                            float _15021;
                            do
                            {
                                int _9717 = int(_296._m22.z);
                                if (_9717 <= 0)
                                {
                                    _15021 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9526, _9552.xy, _9552.zw), _9113).xy, _9113);
                                    break;
                                }
                                float2 _9740 = (_9526 / _296._m22.xy) + float2(0.5);
                                float2 _9741 = floor(_9740);
                                float2 _9746 = _9740 - _9741;
                                float2 _9749 = _9741 - float2(0.5);
                                bool _9753 = _9717 == 1;
                                if (_9753)
                                {
                                    float2 _9756 = _9746 * 2.0;
                                    _9701[0] = float2(3.0) - _9756;
                                    _9701[1] = float2(1.0) + _9756;
                                    _9702[0] = ((float2(2.0) - _9746) / _9701[0]) - float2(1.0);
                                    _9702[1] = (_9746 / _9701[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9783 = _9746 * 3.0;
                                    _9701[0] = float2(4.0) - _9783;
                                    _9701[1] = float2(7.0);
                                    _9701[2] = float2(1.0) + _9783;
                                    _9702[0] = ((float2(3.0) - (_9746 * 2.0)) / _9701[0]) - float2(2.0);
                                    _9702[1] = (float2(3.0) + _9746) / _9701[1];
                                    _9702[2] = (_9746 / _9701[2]) + float2(2.0);
                                }
                                int _15292 = _9753 ? 2 : 3;
                                int _15011;
                                float _15014;
                                _15014 = 0.0;
                                _15011 = 0;
                                float _15020;
                                for (; _15011 < _15292; _15014 = _15020, _15011++)
                                {
                                    _15020 = _15014;
                                    for (int _15017 = 0; _15017 < _15292; )
                                    {
                                        _15020 += ((_9701[_15017].x * _9701[_15011].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9749 + float2(_9702[_15017].x, _9702[_15011].y)), _9552.xy, _9552.zw), _9113).xy, _9113));
                                        _15017++;
                                        continue;
                                    }
                                }
                                _15021 = _15014 * (_9753 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _15025 = _15021;
                            break;
                        } while(false);
                        _15043 = _15025;
                        break;
                    } while(false);
                    _15122 = _8858 * _15043;
                }
                else
                {
                    _15122 = _8858;
                }
                float _4335 = dot(_13450, _8827);
                _4364 = _14939 + (((_14250 * fast::max(_4335, 0.0)) * _15122) + (_15122 * ((powr(fast::max(dot(_13450, fast::normalize(_8827 + _4081)), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4335))));
            }
            _14937 = _14939;
        }
        else
        {
            _14937 = _14938;
        }
        _14936 = _14937;
    }
    else
    {
        float4 _14092;
        if (_3749)
        {
            float4 _14076;
            if (_13183.x > 0.0)
            {
                _14076 = _4173.sample(_2326, _13202, gradient2d(_13221.xy, _13221.zw)) * _13183.x;
            }
            else
            {
                _14076 = float4(0.0);
            }
            float4 _14090;
            if (_13183.y > 0.0)
            {
                _14090 = _14076 + (_4173.sample(_2326, _13246, gradient2d(_13266.xy, _13266.zw)) * _13183.y);
            }
            else
            {
                _14090 = _14076;
            }
            float4 _14091;
            if (_13183.z > 0.0)
            {
                _14091 = _14090 + (_4173.sample(_2326, _13293, gradient2d(_13315.xy, _13315.zw)) * _13183.z);
            }
            else
            {
                _14091 = _14090;
            }
            _14092 = _14091;
        }
        else
        {
            _14092 = _4173.sample(_2326, _3745);
        }
        float _4391 = fast::clamp((_2675._m4.x * _14092.z) * in.m_4387.y, 0.0, 1.0);
        float _4402 = fast::clamp((_2675._m4.y * _14092.y) * in.m_4387.x, 0.04500000178813934326171875, 1.0);
        float _14241;
        float _14259;
        if (_14109 > 0.0)
        {
            _14259 = mix(_4391, _14183.y, _14109);
            _14241 = mix(_4402, fast::max(_14183.x, 0.04500000178813934326171875), _14109);
        }
        else
        {
            _14259 = _4391;
            _14241 = _4402;
        }
        float _4421 = _14241 * _14241;
        float3 _4426 = _14250 * (1.0 - _14259);
        float3 _4432 = mix(float3(0.039999999105930328369140625), _14250, float3(_14259));
        bool _4436 = _13335 > 0.0;
        float3 _14286;
        if (_4436)
        {
            float3 _4441 = dfdx(in.m_3365);
            float3 _4443 = dfdy(in.m_3365);
            float3 _4444 = cross(_4441, _4443);
            float3 _14287;
            if (dot(_4444, _4444) > 9.9999996826552253889678874634872e-21)
            {
                _14287 = fast::normalize((fast::normalize(_4444) * ((dot(_4444, _4081) < 0.0) ? (-1.0) : 1.0)) + (_13450 - _3845));
            }
            else
            {
                _14287 = _13450;
            }
            _14286 = _14287;
        }
        else
        {
            _14286 = _13450;
        }
        float _4470 = fast::max(dot(_14286, _4081), 9.9999997473787516355514526367188e-05);
        float _4479 = dot(_14286, _4074);
        float _4480 = fast::clamp(_4479, 0.0, 1.0);
        float _4485 = fast::clamp(dot(_14286, _4086), 0.0, 1.0);
        float _4490 = fast::clamp(dot(_4081, _4086), 0.0, 1.0);
        float _14290;
        float _14291;
        if (_4436)
        {
            _14291 = fast::max(_4470, 0.5);
            _14290 = fast::max(_4490, 0.5);
        }
        else
        {
            _14291 = _4470;
            _14290 = _4490;
        }
        float3 _9946 = float3(1.0) - _4432;
        float3 _9949 = _4432 + (_9946 * powr(1.0 - _14290, 5.0));
        float _9956 = _4421 * _4421;
        float _9961 = _9956 - 1.0;
        float _9963 = ((_4485 * _4485) * _9961) + 1.0;
        float _9983 = 1.0 - _9956;
        float _9987 = sqrt(((_14291 * _14291) * _9983) + _9956);
        float3 _4536 = (((((float3(1.0) - _9949) * _4426) * fast::clamp(dot(_13450, _4074), 0.0, 1.0)) + (((_9949 * ((_9956 / ((3.1415927410125732421875 * _9963) * _9963)) * (0.5 / fast::max((_4480 * _9987) + (_14291 * sqrt(((_4480 * _4480) * _9983) + _9956)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4480)) * _4136) * _14302;
        float3 _14419;
        if (_4436)
        {
            _14419 = _4536 + (((((_4426 * _4136) * _14302) * _13335) * fast::clamp(-_4479, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4081, _4074), 0.0, 1.0), 3.0))));
        }
        else
        {
            _14419 = _4536;
        }
        float3 _14341;
        float2 _14365;
        float3 _14377;
        if (_296._m29.x > 0.5)
        {
            float4 _10020 = _2430.sample(_2432, (((float2(_14291, _14241) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _10079 = (_296._m29.z * _13450.x) - (_296._m29.w * _13450.z);
            float _10092 = (_296._m29.w * _13450.x) + (_296._m29.z * _13450.z);
            float _10110 = 1.09254801273345947265625 * _10079;
            spvUnsafeArray<float, 9> _12634 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13450.y, 0.48860299587249755859375 * _10092, 0.48860299587249755859375 * _10079, _10110 * _13450.y, (1.09254801273345947265625 * _13450.y) * _10092, 0.3153919875621795654296875 * (((3.0 * _10092) * _10092) - 1.0), _10110 * _10092, 0.546274006366729736328125 * ((_10079 * _10079) - (_13450.y * _13450.y)) });
            spvUnsafeArray<float, 9> _10024 = _12634;
            float3 _14323;
            _14323 = float3(0.0);
            for (int _14322 = 0; _14322 < 9; )
            {
                _14323 += (_2324.read(uint2((int2(496, 256) + int2(_14322, 0))), 0).xyz * _10024[_14322]);
                _14322++;
                continue;
            }
            float3 _4588 = reflect(-_4081, _14286);
            float _10205 = _4588.x;
            float _10210 = _4588.z;
            float2 _10242 = float2((precise::atan2((_296._m29.z * _10205) - (_296._m29.w * _10210), -((_296._m29.w * _10205) + (_296._m29.z * _10210))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4588.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _10174 = _14241 * 5.0;
            int _10177 = min(int(_10174), 4);
            float2 _10263 = (_10242 * float2(_2386[_10177].zw)) - float2(0.5);
            float2 _10265 = floor(_10263);
            float2 _10268 = _10263 - _10265;
            int _10271 = int(_10265.x);
            int _10274 = int(_10265.y);
            int _14326;
            if (_10271 < 0)
            {
                _14326 = _10271 + _2386[_10177].z;
            }
            else
            {
                _14326 = _10271;
            }
            int _14327;
            if (_14326 >= _2386[_10177].z)
            {
                _14327 = _14326 - _2386[_10177].z;
            }
            else
            {
                _14327 = _14326;
            }
            int _10294 = _14327 + 1;
            int _15293 = (_10294 == _2386[_10177].z) ? 0 : _10294;
            int _10309 = min((_10274 + 1), (_2386[_10177].w - 1));
            int _10311 = max(_10274, 0);
            float3 _10364 = float3(_10268.x);
            int _10184 = _10177 + 1;
            float2 _10396 = (_10242 * float2(_2386[_10184].zw)) - float2(0.5);
            float2 _10398 = floor(_10396);
            float2 _10401 = _10396 - _10398;
            int _10404 = int(_10398.x);
            int _10407 = int(_10398.y);
            int _14333;
            if (_10404 < 0)
            {
                _14333 = _10404 + _2386[_10184].z;
            }
            else
            {
                _14333 = _10404;
            }
            int _14334;
            if (_14333 >= _2386[_10184].z)
            {
                _14334 = _14333 - _2386[_10184].z;
            }
            else
            {
                _14334 = _14333;
            }
            int _10427 = _14334 + 1;
            int _15294 = (_10427 == _2386[_10184].z) ? 0 : _10427;
            int _10442 = min((_10407 + 1), (_2386[_10184].w - 1));
            int _10444 = max(_10407, 0);
            float3 _10497 = float3(_10401.x);
            float3 _10199 = mix(mix(mix(_2324.read(uint2((_2386[_10177].xy + int2(_14327, _10311))), 0).xyz, _2324.read(uint2((_2386[_10177].xy + int2(_15293, _10311))), 0).xyz, _10364), mix(_2324.read(uint2((_2386[_10177].xy + int2(_14327, _10309))), 0).xyz, _2324.read(uint2((_2386[_10177].xy + int2(_15293, _10309))), 0).xyz, _10364), float3(_10268.y)), mix(mix(_2324.read(uint2((_2386[_10184].xy + int2(_14334, _10444))), 0).xyz, _2324.read(uint2((_2386[_10184].xy + int2(_15294, _10444))), 0).xyz, _10497), mix(_2324.read(uint2((_2386[_10184].xy + int2(_14334, _10442))), 0).xyz, _2324.read(uint2((_2386[_10184].xy + int2(_15294, _10442))), 0).xyz, _10497), float3(_10401.y)), float3(_10174 - float(_10177))) * _296._m29.y;
            _14377 = fast::max(_14323, float3(0.0)) * _296._m29.y;
            _14365 = _10020.xy;
            _14341 = _10199;
        }
        else
        {
            float4 _10515 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14241) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10517 = _10515.x;
            float3 _10552 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13450.y * 0.5) + 0.5)) * _296._m8.w;
            _14377 = _10552;
            _14365 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10517 * _10517, exp2((-9.27999973297119140625) * _14291)) * _10517) + _10515.y)) + _10515.zw;
            _14341 = mix(mix(_296._m9.xyz, _296._m8.xyz, float3((reflect(-_4081, _14286).y * 0.5) + 0.5)) * _296._m8.w, _10552, float3(_14241));
        }
        bool _4620;
        if (_4140)
        {
            _4620 = _296._m33.z > 0.5;
        }
        else
        {
            _4620 = _4140;
        }
        float3 _14386;
        if (_4620)
        {
            float3 _14362;
            do
            {
                float _10631 = ((_296._m32.x * (1.0 - smoothstep(_296._m33.x * 0.5, _296._m33.x, abs(dot(_296._m31.xyz, in.m_3365) - _296._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4092, _296._m31.xyz))) * (1.0 - smoothstep(_296._m32.y * 0.5, _296._m32.y, _14241));
                if (_10631 <= 0.0)
                {
                    _14362 = _14341;
                    break;
                }
                float4 _10656 = _296._m30 * float4(in.m_3365 + ((_13450 - (_296._m31.xyz * dot(_13450, _296._m31.xyz))) * _296._m32.w), 1.0);
                float2 _10669 = ((float2(_10656.x, -_10656.y) / float2(_10656.w)) * 0.5) + float2(0.5);
                float _10673 = _296._m32.z * _14241;
                float3 _14360;
                float _14361;
                _14361 = 0.0;
                _14360 = float3(0.0);
                for (int _14359 = 0; _14359 < 12; )
                {
                    float _10680 = float(_14359);
                    float _10688 = _10680 * 2.3999631404876708984375;
                    float2 _10700 = _10669 + (float2(cos(_10688) * _296._m33.y, sin(_10688)) * (sqrt((_10680 + 0.5) * 0.083333335816860198974609375) * _10673));
                    float2 _10705 = fast::min(_10700, float2(1.0) - _10700);
                    float _10711 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10705.x, _10705.y));
                    float4 _10719 = _3678.sample(_2326, fast::clamp(_10700, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10721 = _10719.xyz;
                    _14361 += (_10719.w * _10711);
                    _14360 += ((_10721 / (float3(1.0) - fast::min(_10721, float3(0.99500000476837158203125)))) * _10711);
                    _14359++;
                    continue;
                }
                _14362 = mix(_14341, (_14360 * float3(0.083333335816860198974609375)) + (_14341 * (1.0 - (_14361 * 0.083333335816860198974609375))), float3(_10631));
                break;
            } while(false);
            _14386 = _14362;
        }
        else
        {
            _14386 = _14341;
        }
        float3 _4640 = (_4432 * _14365.x) + float3(_14365.y);
        float3 _4645 = (float3(1.0) - _4640) * _4426;
        float3 _4656 = _14419 + (((_4645 * _14377) + (_4640 * _14386)) * _14405);
        bool _14464;
        float2 _14465;
        float3 _14472;
        float3 _14479;
        float _14487;
        float3 _14496;
        float3 _14505;
        float _14515;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14515 = 1.0;
                _14505 = float3(0.0, 1.0, 0.0);
                _14496 = float3(0.0);
                _14487 = 1.0;
                _14479 = float3(0.0);
                _14472 = float3(0.0);
                _14465 = float2(0.0);
                _14464 = false;
                break;
            }
            int _10808 = int(_296._m35.x);
            int _10811 = int(_296._m35.y);
            int _10814 = _10808 * _10811;
            int _11071 = int(_296._m35.w + 0.5);
            float _10824 = float(1 << int(_296._m35.z));
            float2 _10826 = float2(int2(gl_FragCoord.xy)) / float2(_10824);
            int2 _10829 = int2(floor(_10826));
            float2 _10833 = _10826 - float2(_10829);
            float _10839 = length(_4080);
            float _10844 = fwidth(_10839);
            float _10852 = ((0.00999999977648258209228515625 * _10839) + 0.00999999977648258209228515625) + ((1.5 * _10844) * _10824);
            float _14423;
            float _14424;
            float3 _14425;
            float3 _14427;
            float _14430;
            float2 _14432;
            float3 _14434;
            float3 _14439;
            _14439 = float3(0.0);
            _14434 = float3(0.0);
            _14432 = float2(0.0);
            _14430 = 0.0;
            _14427 = float3(0.0);
            _14425 = float3(0.0);
            _14424 = 0.0;
            _14423 = 0.0;
            float _15180;
            float _15185;
            float3 _15190;
            float3 _15194;
            float _15197;
            float2 _15200;
            float3 _15202;
            float3 _15204;
            for (int _14422 = 0; _14422 < 4; _14439 = _15204, _14434 = _15202, _14432 = _15200, _14430 = _15197, _14427 = _15194, _14425 = _15190, _14424 = _15185, _14423 = _15180, _14422++)
            {
                int2 _10862 = int2(_14422 & 1, _14422 >> 1);
                int2 _10871 = min((_10829 + _10862), int2(_10808 - 1, _10811 - 1));
                int _10878 = (_10871.y * _10808) + _10871.x;
                if (abs(as_type<float>(_1683._m0[_10878] & 4294967040u) - _10839) > _10852)
                {
                    _15204 = _14439;
                    _15202 = _14434;
                    _15200 = _14432;
                    _15197 = _14430;
                    _15194 = _14427;
                    _15190 = _14425;
                    _15185 = _14424;
                    _15180 = _14423;
                    continue;
                }
                float2 _10897 = mix(float2(1.0) - _10833, _10833, float2(_10862));
                float _10903 = fast::max(_10897.x * _10897.y, 0.00999999977648258209228515625);
                float3 _15193;
                if ((_11071 & 1) != 0)
                {
                    float2 _10924 = unpack_snorm2x16_to_float(_1683._m0[_10814 + _10878]);
                    float _11077 = _10924.x;
                    float _11081 = _10924.y;
                    float _11083 = (1.0 - abs(_11077)) - abs(_11081);
                    float3 _11086 = float3(_11077, _11081, _11083);
                    float3 _14444;
                    if (_11083 < 0.0)
                    {
                        float2 _11105 = (float2(1.0) - abs(_11086.yx)) * float2((_11077 >= 0.0) ? 1.0 : (-1.0), (_11081 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13075 = _11086;
                        _13075.x = _11105.x;
                        _13075.y = _11105.y;
                        _14444 = _13075;
                    }
                    else
                    {
                        _14444 = _11086;
                    }
                    _15193 = _14425 + (fast::normalize(_14444) * _10903);
                }
                else
                {
                    _15193 = _14425;
                }
                float3 _15196;
                float _15199;
                if ((_11071 & 2) != 0)
                {
                    int _10938 = (2 * _10814) + _10878;
                    _15199 = _14430 + (_10903 * as_type<float>(_1683._m0[(3 * _10814) + _10878]));
                    _15196 = _14427 + ((float3(float(_1683._m0[_10938] & 511u), float((_1683._m0[_10938] >> uint(9)) & 511u), float((_1683._m0[_10938] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10938] >> uint(27)) - 24))) * _10903);
                }
                else
                {
                    _15199 = _14430;
                    _15196 = _14427;
                }
                float2 _15201;
                float3 _15203;
                float3 _15205;
                if ((_11071 & 4) != 0)
                {
                    float2 _10967 = float2(as_type<half2>(_1683._m0[(5 * _10814) + _10878]));
                    int _10975 = (4 * _10814) + _10878;
                    int _10989 = (6 * _10814) + _10878;
                    _15205 = _14439 + ((float3(float(_1683._m0[_10989] & 511u), float((_1683._m0[_10989] >> uint(9)) & 511u), float((_1683._m0[_10989] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10989] >> uint(27)) - 24))) * (_10903 * _10967.y));
                    _15203 = _14434 + ((float3(float(_1683._m0[_10975] & 511u), float((_1683._m0[_10975] >> uint(9)) & 511u), float((_1683._m0[_10975] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10975] >> uint(27)) - 24))) * (_10903 * _10967.x));
                    _15201 = _14432 + (_10967 * _10903);
                }
                else
                {
                    _15205 = _14439;
                    _15203 = _14434;
                    _15201 = _14432;
                }
                _15204 = _15205;
                _15202 = _15203;
                _15200 = _15201;
                _15197 = _15199;
                _15194 = _15196;
                _15190 = _15193;
                _15185 = _14424 + (_10903 * float(_1683._m0[_10878] & 255u));
                _15180 = _14423 + _10903;
            }
            if (_14423 < 9.9999997473787516355514526367188e-05)
            {
                _14515 = 1.0;
                _14505 = float3(0.0, 1.0, 0.0);
                _14496 = float3(0.0);
                _14487 = 1.0;
                _14479 = float3(0.0);
                _14472 = float3(0.0);
                _14465 = float2(0.0);
                _14464 = false;
                break;
            }
            float3 _14514;
            if (dot(_14425, _14425) > 9.9999999392252902907785028219223e-09)
            {
                _14514 = fast::normalize(_14425);
            }
            else
            {
                _14514 = float3(0.0, 1.0, 0.0);
            }
            float3 _14435;
            if (_14432.x > 9.9999997473787516355514526367188e-06)
            {
                _14435 = _14434 / float3(_14432.x);
            }
            else
            {
                _14435 = float3(0.0);
            }
            float3 _14440;
            if (_14432.y > 9.9999997473787516355514526367188e-06)
            {
                _14440 = _14439 / float3(_14432.y);
            }
            else
            {
                _14440 = float3(0.0);
            }
            _14515 = _14424 / (255.0 * _14423);
            _14505 = _14514;
            _14496 = _14427 / float3(_14423);
            _14487 = _14430 / _14423;
            _14479 = _14435;
            _14472 = _14440;
            _14465 = _14432 / float2(_14423);
            _14464 = true;
            break;
        } while(false);
        float3 _14745;
        if (_14464)
        {
            bool _11199;
            int _11236;
            float3 _14526;
            do
            {
                _11236 = int(_296._m35.w + 0.5);
                _11199 = (_11236 & 1) != 0;
                float3 _14525;
                if (_11199)
                {
                    _14525 = fast::max(float3(_14515), ((((((_4426 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14515) + ((_4426 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14515) + ((_4426 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14515);
                }
                else
                {
                    _14525 = float3(1.0);
                }
                float3 _11210 = _14377 * _14525;
                if ((_11236 & 2) == 0)
                {
                    _14526 = _11210;
                    break;
                }
                _14526 = mix(_11210, _14496 + (_11210 * _14487), float3(_296._m36.y));
                break;
            } while(false);
            float3 _14566;
            do
            {
                float3 _14565;
                if (_11199)
                {
                    float _11290 = sqrt(fast::clamp(1.0 - _14515, 0.0, 1.0));
                    _14565 = _14386 * smoothstep((_11290 - 0.20000000298023223876953125) - _14241, _11290, dot(_14505, reflect(-_4081, _14286)));
                }
                else
                {
                    _14565 = _14386;
                }
                if ((_11236 & 4) == 0)
                {
                    _14566 = _14565;
                    break;
                }
                float _11312 = fast::max(_296._m36.w, 0.00999999977648258209228515625);
                float _11317 = fast::clamp(_14241 / (0.5 * _11312), 0.0, 1.0);
                _14566 = mix(_14565, mix(_14479, _14472, float3(_11317)), float3(fast::clamp((mix(_14465.x, _14465.y, _11317) * (1.0 - smoothstep(0.60000002384185791015625 * _11312, _11312, _14241))) * _296._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _14745 = _4656 + (((_4645 * (_14526 - _14377)) + (_4640 * (_14566 - _14386))) * _14405);
        }
        else
        {
            _14745 = _4656;
        }
        float3 _14940;
        if (_296._m13.w > 0.5)
        {
            float2 _11382 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _11410 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _11382.y) * _296._m13.x) + _11382.x);
            uint _11412 = _11410 >> uint(2);
            uint _11414 = _11410 & 3u;
            uint _11418 = _3493._m0[_11412][_11414] & 65535u;
            uint _11420 = _3493._m0[_11412][_11414] >> uint(16);
            float3 _14744;
            _14744 = _14745;
            float3 _4807;
            spvUnsafeArray<float2, 3> _11984;
            spvUnsafeArray<float2, 3> _11985;
            spvUnsafeArray<float2, 3> _12347;
            spvUnsafeArray<float2, 3> _12348;
            for (uint _14595 = _11418; _14595 < (_11418 + _11420); _14744 = _4807, _14595++)
            {
                uint _11426 = _14595 / 3u;
                uint _11439 = (_3514._m0[_11426 >> uint(2)][_11426 & 3u] >> ((_14595 - (_11426 * 3u)) * 10u)) & 1023u;
                float3 _11456 = _3358._m0[_11439].xyz - in.m_3365;
                float _11459 = dot(_11456, _11456);
                float _11463 = _11459 * _3358._m0[_11439].w;
                float _11468 = fast::clamp(1.0 - (_11463 * _11463), 0.0, 1.0);
                float3 _11473 = _11456 * rsqrt(fast::max(_11459, 9.9999999392252902907785028219223e-09));
                float _11491 = fast::clamp((dot(-_11473, _3400._m0[_11439].xyz) * _3392._m0[_11439].w) + _3400._m0[_11439].w, 0.0, 1.0);
                float3 _11504 = _3392._m0[_11439].xyz * ((((_11468 * _11468) * _11491) * _11491) / fast::max(_11459, 9.9999997473787516355514526367188e-05));
                float3 _14742;
                if (_4097)
                {
                    float _14632;
                    do
                    {
                        uint _11542 = uint(_296._m21.z);
                        if (_11439 < _11542)
                        {
                            float _11564 = _296._m26[_11439].z * fast::max((_296._m15[_11439] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _11588 = _296._m15[_11439] * float4((in.m_3365 + (_4092 * (_11564 * _296._m25.x))) + (_11473 * (_11564 * _296._m25.y)), 1.0);
                            float _11590 = _11588.w;
                            if (_11590 <= 0.0)
                            {
                                _14632 = 1.0;
                                break;
                            }
                            float3 _11599 = _11588.xyz / float3(_11590);
                            float _11601 = _11599.x;
                            bool _11602 = _11601 < 0.0;
                            bool _11609;
                            if (!_11602)
                            {
                                _11609 = _11601 > 1.0;
                            }
                            else
                            {
                                _11609 = _11602;
                            }
                            bool _11616;
                            if (!_11609)
                            {
                                _11616 = _11599.y < 0.0;
                            }
                            else
                            {
                                _11616 = _11609;
                            }
                            bool _11623;
                            if (!_11616)
                            {
                                _11623 = _11599.y > 1.0;
                            }
                            else
                            {
                                _11623 = _11616;
                            }
                            bool _11630;
                            if (!_11623)
                            {
                                _11630 = _11599.z > 1.0;
                            }
                            else
                            {
                                _11630 = _11623;
                            }
                            if (_11630)
                            {
                                _14632 = 1.0;
                                break;
                            }
                            float _11636 = _11599.z;
                            float2 _11809 = _296._m26[_11439].xy + (_11599.xy * _296._m23.zw);
                            float2 _11822 = _296._m22.xy * 0.5;
                            float4 _11835 = float4(_296._m26[_11439].xy + _11822, (_296._m26[_11439].xy + _296._m23.zw) - _11822);
                            float _14630;
                            do
                            {
                                int _11852 = int(_296._m25.z);
                                if (_11852 > 0)
                                {
                                    float2 _11886 = _296._m22.xy * _296._m25.w;
                                    float _11888 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11896 = 1.0 / float(_11852);
                                    float _14628;
                                    float _14629;
                                    float2 _14631;
                                    _14631 = float2(cos(_11888), sin(_11888));
                                    _14629 = 0.0;
                                    _14628 = 0.0;
                                    for (int _14627 = 0; _14627 < _11852; )
                                    {
                                        float _11907 = (float(_14627) + 0.5) * _11896;
                                        float2 _11911 = _14631 * sqrt(_11907);
                                        float _11914 = 1.0 - (0.5 * _11907);
                                        _14631 = float2((_14631.x * (-0.7373688220977783203125)) - (_14631.y * 0.675490319728851318359375), (_14631.x * 0.675490319728851318359375) + (_14631.y * (-0.7373688220977783203125)));
                                        _14629 += _11914;
                                        _14628 += (_11914 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_11809 + (_11911 * _11886), _11835.xy, _11835.zw), _11636).xy, _11636));
                                        _14627++;
                                        continue;
                                    }
                                    _14630 = _14628 / _14629;
                                    break;
                                }
                                float _14626;
                                do
                                {
                                    int _12000 = int(_296._m22.z);
                                    if (_12000 <= 0)
                                    {
                                        float2 _12010 = fast::clamp(_11809, _11835.xy, _11835.zw);
                                        _14626 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_12010, _11636).xy, _11636);
                                        break;
                                    }
                                    float2 _12023 = (_11809 / _296._m22.xy) + float2(0.5);
                                    float2 _12024 = floor(_12023);
                                    float2 _12029 = _12023 - _12024;
                                    float2 _12032 = _12024 - float2(0.5);
                                    bool _12036 = _12000 == 1;
                                    if (_12036)
                                    {
                                        float2 _12039 = _12029 * 2.0;
                                        _11984[0] = float2(3.0) - _12039;
                                        _11984[1] = float2(1.0) + _12039;
                                        _11985[0] = ((float2(2.0) - _12029) / _11984[0]) - float2(1.0);
                                        _11985[1] = (_12029 / _11984[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12066 = _12029 * 3.0;
                                        _11984[0] = float2(4.0) - _12066;
                                        _11984[1] = float2(7.0);
                                        _11984[2] = float2(1.0) + _12066;
                                        _11985[0] = ((float2(3.0) - (_12029 * 2.0)) / _11984[0]) - float2(2.0);
                                        _11985[1] = (float2(3.0) + _12029) / _11984[1];
                                        _11985[2] = (_12029 / _11984[2]) + float2(2.0);
                                    }
                                    int _15296 = _12036 ? 2 : 3;
                                    int _14616;
                                    float _14619;
                                    _14619 = 0.0;
                                    _14616 = 0;
                                    float _14625;
                                    for (; _14616 < _15296; _14619 = _14625, _14616++)
                                    {
                                        _14625 = _14619;
                                        for (int _14622 = 0; _14622 < _15296; )
                                        {
                                            _14625 += ((_11984[_14622].x * _11984[_14616].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12032 + float2(_11985[_14622].x, _11985[_14616].y)), _11835.xy, _11835.zw), _11636).xy, _11636));
                                            _14622++;
                                            continue;
                                        }
                                    }
                                    _14626 = _14619 * (_12036 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14630 = _14626;
                                break;
                            } while(false);
                            _14632 = _14630;
                            break;
                        }
                        uint _11648 = _11439 - _11542;
                        if (_11648 >= uint(_296._m21.w))
                        {
                            _14632 = 1.0;
                            break;
                        }
                        float _11669 = _296._m27[_11648].w * length(in.m_3365 - _296._m27[_11648].xyz);
                        float3 _11687 = ((in.m_3365 + (_4092 * (_11669 * _296._m25.x))) + (_11473 * (_11669 * _296._m25.y))) - _296._m27[_11648].xyz;
                        float3 _11689 = abs(_11687);
                        float _11691 = _11689.x;
                        float _11693 = _11689.y;
                        bool _11694 = _11691 >= _11693;
                        bool _11702;
                        if (_11694)
                        {
                            _11702 = _11691 >= _11689.z;
                        }
                        else
                        {
                            _11702 = _11694;
                        }
                        float _14596;
                        int _14598;
                        if (_11702)
                        {
                            _14598 = (_11687.x > 0.0) ? 0 : 1;
                            _14596 = _11691;
                        }
                        else
                        {
                            float _11714 = _11689.z;
                            bool _11715 = _11693 >= _11714;
                            int _14599;
                            if (_11715)
                            {
                                _14599 = (_11687.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14599 = (_11687.z > 0.0) ? 4 : 5;
                            }
                            _14598 = _14599;
                            _14596 = _11715 ? _11693 : _11714;
                        }
                        if (_14596 <= 0.0)
                        {
                            _14632 = 1.0;
                            break;
                        }
                        float2 _11752 = float2(dot(_11687, _1217[_14598]), dot(_11687, _1226[_14598])) / float2(_14596 * _296._m24.z);
                        float _11759 = _296._m28[_11648].z + (_296._m28[_11648].w / _14596);
                        if (_11759 > 1.0)
                        {
                            _14632 = 1.0;
                            break;
                        }
                        float2 _11777 = _296._m28[_11648].xy + (float2(float(spvSMod(_14598, 3)), float(_14598 / 3)) * _296._m24.xy);
                        float2 _12172 = _11777 + (float2(0.5 + (0.5 * _11752.x), 0.5 - (0.5 * _11752.y)) * _296._m24.xy);
                        float2 _12185 = _296._m22.xy * 0.5;
                        float4 _12198 = float4(_11777 + _12185, (_11777 + _296._m24.xy) - _12185);
                        float _14614;
                        do
                        {
                            int _12215 = int(_296._m25.z);
                            if (_12215 > 0)
                            {
                                float2 _12249 = _296._m22.xy * _296._m25.w;
                                float _12251 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12259 = 1.0 / float(_12215);
                                float _14612;
                                float _14613;
                                float2 _14615;
                                _14615 = float2(cos(_12251), sin(_12251));
                                _14613 = 0.0;
                                _14612 = 0.0;
                                for (int _14611 = 0; _14611 < _12215; )
                                {
                                    float _12270 = (float(_14611) + 0.5) * _12259;
                                    float2 _12274 = _14615 * sqrt(_12270);
                                    float _12277 = 1.0 - (0.5 * _12270);
                                    _14615 = float2((_14615.x * (-0.7373688220977783203125)) - (_14615.y * 0.675490319728851318359375), (_14615.x * 0.675490319728851318359375) + (_14615.y * (-0.7373688220977783203125)));
                                    _14613 += _12277;
                                    _14612 += (_12277 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12172 + (_12274 * _12249), _12198.xy, _12198.zw), _11759).xy, _11759));
                                    _14611++;
                                    continue;
                                }
                                _14614 = _14612 / _14613;
                                break;
                            }
                            float _14610;
                            do
                            {
                                int _12363 = int(_296._m22.z);
                                if (_12363 <= 0)
                                {
                                    _14610 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12172, _12198.xy, _12198.zw), _11759).xy, _11759);
                                    break;
                                }
                                float2 _12386 = (_12172 / _296._m22.xy) + float2(0.5);
                                float2 _12387 = floor(_12386);
                                float2 _12392 = _12386 - _12387;
                                float2 _12395 = _12387 - float2(0.5);
                                bool _12399 = _12363 == 1;
                                if (_12399)
                                {
                                    float2 _12402 = _12392 * 2.0;
                                    _12347[0] = float2(3.0) - _12402;
                                    _12347[1] = float2(1.0) + _12402;
                                    _12348[0] = ((float2(2.0) - _12392) / _12347[0]) - float2(1.0);
                                    _12348[1] = (_12392 / _12347[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12429 = _12392 * 3.0;
                                    _12347[0] = float2(4.0) - _12429;
                                    _12347[1] = float2(7.0);
                                    _12347[2] = float2(1.0) + _12429;
                                    _12348[0] = ((float2(3.0) - (_12392 * 2.0)) / _12347[0]) - float2(2.0);
                                    _12348[1] = (float2(3.0) + _12392) / _12347[1];
                                    _12348[2] = (_12392 / _12347[2]) + float2(2.0);
                                }
                                int _15299 = _12399 ? 2 : 3;
                                int _14600;
                                float _14603;
                                _14603 = 0.0;
                                _14600 = 0;
                                float _14609;
                                for (; _14600 < _15299; _14603 = _14609, _14600++)
                                {
                                    _14609 = _14603;
                                    for (int _14606 = 0; _14606 < _15299; )
                                    {
                                        _14609 += ((_12347[_14606].x * _12347[_14600].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12395 + float2(_12348[_14606].x, _12348[_14600].y)), _12198.xy, _12198.zw), _11759).xy, _11759));
                                        _14606++;
                                        continue;
                                    }
                                }
                                _14610 = _14603 * (_12399 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14614 = _14610;
                            break;
                        } while(false);
                        _14632 = _14614;
                        break;
                    } while(false);
                    _14742 = _11504 * _14632;
                }
                else
                {
                    _14742 = _11504;
                }
                float3 _4759 = fast::normalize(_11473 + _4081);
                float _4764 = fast::clamp(dot(_13450, _11473), 0.0, 1.0);
                float _4769 = fast::clamp(dot(_13450, _4759), 0.0, 1.0);
                float3 _12534 = _4432 + (_9946 * powr(1.0 - fast::clamp(dot(_4081, _4759), 0.0, 1.0), 5.0));
                float _12548 = ((_4769 * _4769) * _9961) + 1.0;
                _4807 = _14744 + (((((float3(1.0) - _12534) * _4426) + ((_12534 * ((_9956 / ((3.1415927410125732421875 * _12548) * _12548)) * (0.5 / fast::max((_4764 * _9987) + (_14291 * sqrt(((_4764 * _4764) * _9983) + _9956)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4764) * _14742);
            }
            _14940 = _14744;
        }
        else
        {
            _14940 = _14745;
        }
        _14936 = _14940;
    }
    float4 _4824 = _4819.sample(_2326, _3745);
    float _4845 = -length(_4080);
    float _15004;
    if (_296._m9.w != 0.0)
    {
        float _4869 = _296._m9.w * (in.m_3365 - _296._m6.xyz).y;
        float _15001;
        if (abs(_4869) < 9.9999997473787516355514526367188e-05)
        {
            _15001 = 1.0 - (0.5 * _4869);
        }
        else
        {
            _15001 = (1.0 - exp(fast::min(-_4869, 60.0))) / _4869;
        }
        _15004 = 1.0 - exp((_4845 * (_296._m7.w * exp(fast::min((-_296._m9.w) * (_296._m6.y - _296._m6.w), 30.0)))) * _15001);
    }
    else
    {
        _15004 = 1.0 - exp(_4845 * _296._m7.w);
    }
    float3 _4920 = mix(mix(_14936, _14250, float3(_2675._m1.y)) + (((_2675._m5.xyz * _4824.xyz) * (float3(1.0) + in.m_4094.yzw)) * in.m_4387.z), _296._m7.xyz, float3(_15004));
    float3 _15005;
    if (_296._m33.w > 0.5)
    {
        _15005 = _4920 / (float3(1.0) + _4920);
    }
    else
    {
        _15005 = _4920;
    }
    out.m_4932 = float4(_15005, ((in.m_3764.w * _2675._m0.w) * _13145.w) * in.m_3784.w);
    float2 _15006;
    do
    {
        if (in.m_4942.w <= 0.0)
        {
            _15006 = float2(0.0);
            break;
        }
        _15006 = ((in.m_4942.xy / float2(in.m_4942.w)) - (in.m_4941.xy / float2(in.m_4941.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4940 = _15006;
    return out;
}

