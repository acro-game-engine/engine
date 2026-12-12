// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 401b6751a101c8ca
// glsl-fnv1a64: 508e69670ad04374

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

constant float3 _13157 = {};
constant float2 _13195 = {};
constant float4 _13210 = {};

constant spvUnsafeArray<float3, 4> _900 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1217 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1226 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2386 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4913 [[color(0)]];
    float2 m_4921 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3365 [[user(locn0)]];
    float3 m_2744 [[user(locn1)]];
    float2 m_3731 [[user(locn2)]];
    float4 m_3764 [[user(locn3)]];
    float3 m_2778 [[user(locn4)]];
    float4 m_4085 [[user(locn5)]];
    float4 m_4922 [[user(locn6)]];
    float4 m_4923 [[user(locn7)]];
    float4 m_2749 [[user(locn8)]];
    float3 m_2884 [[user(locn11)]];
    float3 m_2886 [[user(locn12)]];
    float3 m_2888 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2673& _2675 [[buffer(2)]], constant _3356& _3358 [[buffer(3)]], constant _3390& _3392 [[buffer(4)]], constant _3398& _3400 [[buffer(5)]], constant _3491& _3493 [[buffer(6)]], constant _3512& _3514 [[buffer(7)]], constant _294& _296 [[buffer(15)]], const device _1419& _1421 [[buffer(22)]], const device _1681& _1683 [[buffer(24)]], texture2d<float> _316 [[texture(0)]], texture2d<float> _3755 [[texture(1)]], texture2d<float> _4164 [[texture(2)]], texture2d<float> _3140 [[texture(3)]], texture2d<float> _3678 [[texture(4)]], texture2d<float> _4803 [[texture(5)]], texture2d<float> _2324 [[texture(6)]], texture2d<float> _2430 [[texture(7)]], sampler _316Smplr [[sampler(0)]], sampler _2326 [[sampler(1)]], sampler _2432 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3745 = float2(dot(_2675._m2.xy, in.m_3731) + _2675._m2.z, dot(_2675._m3.xy, in.m_3731) + _2675._m3.z);
    bool _3749 = _2675._m7.x > 0.0;
    float4 _13126;
    float3 _13144;
    float3 _13164;
    float2 _13183;
    float4 _13202;
    float2 _13227;
    float4 _13247;
    float2 _13274;
    float4 _13296;
    if (_3749)
    {
        float3 _5063 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * fast::normalize(in.m_2744));
        float3 _5069 = fast::max(abs(_5063) - float3(0.5), float3(0.0));
        float3 _5072 = _5069 * _5069;
        float3 _5084 = _5072 / float3(fast::max((_5072.x + _5072.y) + _5072.z, 9.9999999392252902907785028219223e-09));
        float3 _5087 = in.m_2778 * _2675._m7.x;
        float3 _5089 = dfdx(in.m_2778);
        float3 _5091 = _5089 * _2675._m7.x;
        float3 _5093 = dfdy(in.m_2778);
        float3 _5095 = _5093 * _2675._m7.x;
        bool _5154 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float2 _13114;
        if (_5154)
        {
            _13114 = _5087.yz;
        }
        else
        {
            _13114 = float2(_5087.z, -_5087.y);
        }
        float2 _5103 = _13114 + _2675._m7.zw;
        bool _5171 = _2675._m7.y > 1.5;
        float2 _13115;
        if (_5171)
        {
            _13115 = _5087.zx;
        }
        else
        {
            _13115 = _5087.xz;
        }
        float2 _5108 = _13115 + _2675._m7.zw;
        float2 _13116;
        if (_5154)
        {
            _13116 = _5087.yx;
        }
        else
        {
            _13116 = float2(_5087.x, -_5087.y);
        }
        float2 _5113 = _13116 + _2675._m7.zw;
        float2 _13117;
        if (_5154)
        {
            _13117 = _5091.yz;
        }
        else
        {
            _13117 = float2(_5091.z, -_5091.y);
        }
        float2 _13118;
        if (_5154)
        {
            _13118 = _5095.yz;
        }
        else
        {
            _13118 = float2(_5095.z, -_5095.y);
        }
        float4 _5124 = float4(_13117, _13118);
        float2 _13119;
        if (_5171)
        {
            _13119 = _5091.zx;
        }
        else
        {
            _13119 = _5091.xz;
        }
        float2 _13120;
        if (_5171)
        {
            _13120 = _5095.zx;
        }
        else
        {
            _13120 = _5095.xz;
        }
        float4 _5135 = float4(_13119, _13120);
        float2 _13121;
        if (_5154)
        {
            _13121 = _5091.yx;
        }
        else
        {
            _13121 = float2(_5091.x, -_5091.y);
        }
        float2 _13122;
        if (_5154)
        {
            _13122 = _5095.yx;
        }
        else
        {
            _13122 = float2(_5095.x, -_5095.y);
        }
        float4 _5146 = float4(_13121, _13122);
        float _5310 = _5084.x;
        float4 _13123;
        if (_5310 > 0.0)
        {
            _13123 = _3755.sample(_2326, _5103, gradient2d(_5124.xy, _5124.zw)) * _5310;
        }
        else
        {
            _13123 = float4(0.0);
        }
        float _5329 = _5084.y;
        float4 _13124;
        if (_5329 > 0.0)
        {
            _13124 = _13123 + (_3755.sample(_2326, _5108, gradient2d(_5135.xy, _5135.zw)) * _5329);
        }
        else
        {
            _13124 = _13123;
        }
        float _5348 = _5084.z;
        float4 _13125;
        if (_5348 > 0.0)
        {
            _13125 = _13124 + (_3755.sample(_2326, _5113, gradient2d(_5146.xy, _5146.zw)) * _5348);
        }
        else
        {
            _13125 = _13124;
        }
        _13296 = _5146;
        _13274 = _5113;
        _13247 = _5135;
        _13227 = _5108;
        _13202 = _5124;
        _13183 = _5103;
        _13164 = _5084;
        _13144 = _5063;
        _13126 = _13125;
    }
    else
    {
        _13296 = _13210;
        _13274 = _13195;
        _13247 = _13210;
        _13227 = _13195;
        _13202 = _13210;
        _13183 = _13195;
        _13164 = _13157;
        _13144 = _13157;
        _13126 = _3755.sample(_2326, _3745);
    }
    float3 _3773 = (in.m_3764.xyz * _2675._m0.xyz) * _13126.xyz;
    float3 _13129;
    if (_2675._m1.x > 0.5)
    {
        float2 _3794 = floor(in.m_3365.xz * float2(0.5));
        _13129 = _3773 * ((mod(abs(_3794.x + _3794.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _13129 = _3773;
    }
    float3 _13501;
    float _14090;
    float2 _14164;
    if (_2675._m3.w > 0.5)
    {
        float3 _5425;
        float2 _5432;
        float _13127;
        do
        {
            float3 _5396 = float4(_2675._m2.w, _2675._m3.w, 0.0, 0.0).xyy;
            float3 _5399 = floor(_5396 * float3(1.52587890625e-05));
            float3 _5404 = _5396 - (_5399 * 65536.0);
            float3 _5407 = floor(_5404 * float3(0.00390625));
            float3 _5415 = _5404 - (_5407 * 256.0);
            _5425 = (float3(_5415.x, _5407.x, _5399.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5432 = float2(_5415.y, _5407.y) * float2(0.0039215688593685626983642578125);
            float _5435 = _5399.y - 128.0;
            float _5441 = floor(_5435 * 0.03125) * 0.3333333432674407958984375;
            float3 _5447 = fast::normalize(in.m_2744);
            float _5451 = dot(_5447, in.m_2749.xyz);
            float _5463 = (_5451 / fast::max(length(in.m_2749.xyz - (_5447 * _5451)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5463) < (-2.0))
            {
                _13127 = 0.0;
                break;
            }
            float3 _5471 = in.m_2778 * (4.0 * exp2(mod(_5435, 32.0) * 0.3333333432674407958984375));
            float3 _5515 = floor(_5471);
            float3 _5518 = _5471 - _5515;
            float3 _5526 = (_5518 * _5518) * (float3(3.0) - (_5518 * 2.0));
            uint3 _5593 = uint3(int3(_5515));
            uint _5606 = (((_5593.x * 1597334677u) ^ (_5593.y * 3812015801u)) ^ (_5593.z * 2798796415u)) * 1597334677u;
            uint3 _5621 = uint3(int3(_5515 + float3(1.0, 0.0, 0.0)));
            uint _5634 = (((_5621.x * 1597334677u) ^ (_5621.y * 3812015801u)) ^ (_5621.z * 2798796415u)) * 1597334677u;
            float _5535 = _5526.x;
            uint3 _5649 = uint3(int3(_5515 + float3(0.0, 1.0, 0.0)));
            uint _5662 = (((_5649.x * 1597334677u) ^ (_5649.y * 3812015801u)) ^ (_5649.z * 2798796415u)) * 1597334677u;
            uint3 _5677 = uint3(int3(_5515 + float3(1.0, 1.0, 0.0)));
            uint _5690 = (((_5677.x * 1597334677u) ^ (_5677.y * 3812015801u)) ^ (_5677.z * 2798796415u)) * 1597334677u;
            float _5551 = _5526.y;
            uint3 _5705 = uint3(int3(_5515 + float3(0.0, 0.0, 1.0)));
            uint _5718 = (((_5705.x * 1597334677u) ^ (_5705.y * 3812015801u)) ^ (_5705.z * 2798796415u)) * 1597334677u;
            uint3 _5733 = uint3(int3(_5515 + float3(1.0, 0.0, 1.0)));
            uint _5746 = (((_5733.x * 1597334677u) ^ (_5733.y * 3812015801u)) ^ (_5733.z * 2798796415u)) * 1597334677u;
            uint3 _5761 = uint3(int3(_5515 + float3(0.0, 1.0, 1.0)));
            uint _5774 = (((_5761.x * 1597334677u) ^ (_5761.y * 3812015801u)) ^ (_5761.z * 2798796415u)) * 1597334677u;
            uint3 _5789 = uint3(int3(_5515 + float3(1.0)));
            uint _5802 = (((_5789.x * 1597334677u) ^ (_5789.y * 3812015801u)) ^ (_5789.z * 2798796415u)) * 1597334677u;
            float3 _5477 = (_5471 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5828 = floor(_5477);
            float3 _5831 = _5477 - _5828;
            float3 _5839 = (_5831 * _5831) * (float3(3.0) - (_5831 * 2.0));
            uint3 _5906 = uint3(int3(_5828));
            uint _5919 = (((_5906.x * 1597334677u) ^ (_5906.y * 3812015801u)) ^ (_5906.z * 2798796415u)) * 1597334677u;
            uint3 _5934 = uint3(int3(_5828 + float3(1.0, 0.0, 0.0)));
            uint _5947 = (((_5934.x * 1597334677u) ^ (_5934.y * 3812015801u)) ^ (_5934.z * 2798796415u)) * 1597334677u;
            float _5848 = _5839.x;
            uint3 _5962 = uint3(int3(_5828 + float3(0.0, 1.0, 0.0)));
            uint _5975 = (((_5962.x * 1597334677u) ^ (_5962.y * 3812015801u)) ^ (_5962.z * 2798796415u)) * 1597334677u;
            uint3 _5990 = uint3(int3(_5828 + float3(1.0, 1.0, 0.0)));
            uint _6003 = (((_5990.x * 1597334677u) ^ (_5990.y * 3812015801u)) ^ (_5990.z * 2798796415u)) * 1597334677u;
            float _5864 = _5839.y;
            uint3 _6018 = uint3(int3(_5828 + float3(0.0, 0.0, 1.0)));
            uint _6031 = (((_6018.x * 1597334677u) ^ (_6018.y * 3812015801u)) ^ (_6018.z * 2798796415u)) * 1597334677u;
            uint3 _6046 = uint3(int3(_5828 + float3(1.0, 0.0, 1.0)));
            uint _6059 = (((_6046.x * 1597334677u) ^ (_6046.y * 3812015801u)) ^ (_6046.z * 2798796415u)) * 1597334677u;
            uint3 _6074 = uint3(int3(_5828 + float3(0.0, 1.0, 1.0)));
            uint _6087 = (((_6074.x * 1597334677u) ^ (_6074.y * 3812015801u)) ^ (_6074.z * 2798796415u)) * 1597334677u;
            uint3 _6102 = uint3(int3(_5828 + float3(1.0)));
            uint _6115 = (((_6102.x * 1597334677u) ^ (_6102.y * 3812015801u)) ^ (_6102.z * 2798796415u)) * 1597334677u;
            float _5482 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5441);
            float _5486 = ((mix(mix(mix(float((_5606 ^ (_5606 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5634 ^ (_5634 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5535), mix(float((_5662 ^ (_5662 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5690 ^ (_5690 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5535), _5551), mix(mix(float((_5718 ^ (_5718 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5746 ^ (_5746 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5535), mix(float((_5774 ^ (_5774 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5802 ^ (_5802 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5535), _5551), _5526.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5919 ^ (_5919 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5947 ^ (_5947 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5848), mix(float((_5975 ^ (_5975 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6003 ^ (_6003 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5848), _5864), mix(mix(float((_6031 ^ (_6031 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6059 ^ (_6059 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5848), mix(float((_6087 ^ (_6087 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6115 ^ (_6115 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5848), _5864), _5839.z) * 0.3499999940395355224609375)) - 0.5;
            _13127 = smoothstep(-_5482, _5482, (_5463 + (-24.450000762939453125)) + (_5486 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5441)));
            break;
        } while(false);
        _14164 = _5432;
        _14090 = _13127;
        _13501 = mix(_13129, (in.m_3764.xyz * _5425) * mix(float3(1.0), _13126.xyz * 2.0, float3(0.5)), float3(_13127));
    }
    else
    {
        _14164 = float2(0.0);
        _14090 = 0.0;
        _13501 = _13129;
    }
    float3 _3836 = fast::normalize(in.m_2744);
    bool _3840 = _2675._m6.w < (-0.5);
    float3 _13133;
    float3 _13141;
    float4 _13973;
    if (_3840)
    {
        float4 _3850 = _3678.sample(_2326, in.m_3731);
        float3 _3860 = in.m_2749.xyz - (_3836 * dot(_3836, in.m_2749.xyz));
        float3 _13132;
        if (dot(_3860, _3860) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3869 = fast::normalize(_3860);
            _13132 = fast::normalize(((_3869 * ((_3850.x * 2.0) - 1.0)) + ((cross(_3836, _3869) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * ((_3850.y * 2.0) - 1.0))) + (_3836 * ((_3850.z * 2.0) - 1.0)));
        }
        else
        {
            _13132 = _3836;
        }
        float3 _13159;
        if (_3749)
        {
            _13159 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * _13132);
        }
        else
        {
            _13159 = _13144;
        }
        _13973 = _3850;
        _13141 = _13159;
        _13133 = _13132;
    }
    else
    {
        _13973 = float4(0.5, 0.5, 1.0, 1.0);
        _13141 = _13144;
        _13133 = _3836;
    }
    bool _3925 = _2675._m6.y > 0.5;
    float3 _13319;
    if (_3925 && _3749)
    {
        bool _6162 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float3 _6165 = sign(_13141 + float3(9.9999999747524270787835121154785e-07));
        float3 _13265;
        if (_13164.x > 0.0)
        {
            bool3 _6171 = bool3(_6162);
            float3 _6172 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6171);
            float3 _6175 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6171);
            float3 _6180 = float3(_6165.x, 0.0, 0.0);
            float4 _6293 = _3140.sample(_2326, _13183, gradient2d(_13202.xy, _13202.zw));
            float3 _13215;
            if (_2675._m6.z > 0.5)
            {
                float2 _13214;
                if (_2675._m6.z > 1.5)
                {
                    _13214 = _6293.xw;
                }
                else
                {
                    _13214 = _6293.xy;
                }
                float2 _6355 = (_13214 * 2.0) - float2(1.0);
                _13215 = float3(_6355, sqrt(fast::clamp(1.0 - dot(_6355, _6355), 0.0, 1.0)));
            }
            else
            {
                _13215 = (_6293.xyz * 2.0) - float3(1.0);
            }
            float2 _6377 = _13215.xy * _2675._m4.z;
            float3 _12791 = _13215;
            _12791.x = _6377.x;
            _12791.y = _6377.y;
            float3 _6305 = float3(dot(_13141, _6172), dot(_13141, _6175), dot(_13141, _6180)) + float3(0.0, 0.0, 1.0);
            float3 _6307 = _12791 * float3(-1.0, -1.0, 1.0);
            float3 _6318 = ((_6305 * dot(_6305, _6307)) / float3(_6305.z)) - _6307;
            _13265 = (((_6172 * _6318.x) + (_6175 * _6318.y)) + (_6180 * _6318.z)) * _13164.x;
        }
        else
        {
            _13265 = float3(0.0);
        }
        float3 _13314;
        if (_13164.y > 0.0)
        {
            bool3 _6196 = bool3(_2675._m7.y > 1.5);
            float3 _6197 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6196);
            float3 _6201 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6196);
            float3 _6206 = float3(0.0, _6165.y, 0.0);
            float4 _6398 = _3140.sample(_2326, _13227, gradient2d(_13247.xy, _13247.zw));
            float3 _13259;
            if (_2675._m6.z > 0.5)
            {
                float2 _13258;
                if (_2675._m6.z > 1.5)
                {
                    _13258 = _6398.xw;
                }
                else
                {
                    _13258 = _6398.xy;
                }
                float2 _6460 = (_13258 * 2.0) - float2(1.0);
                _13259 = float3(_6460, sqrt(fast::clamp(1.0 - dot(_6460, _6460), 0.0, 1.0)));
            }
            else
            {
                _13259 = (_6398.xyz * 2.0) - float3(1.0);
            }
            float2 _6482 = _13259.xy * _2675._m4.z;
            float3 _12802 = _13259;
            _12802.x = _6482.x;
            _12802.y = _6482.y;
            float3 _6410 = float3(dot(_13141, _6197), dot(_13141, _6201), dot(_13141, _6206)) + float3(0.0, 0.0, 1.0);
            float3 _6412 = _12802 * float3(-1.0, -1.0, 1.0);
            float3 _6423 = ((_6410 * dot(_6410, _6412)) / float3(_6410.z)) - _6412;
            _13314 = _13265 + ((((_6197 * _6423.x) + (_6201 * _6423.y)) + (_6206 * _6423.z)) * _13164.y);
        }
        else
        {
            _13314 = _13265;
        }
        float3 _13315;
        if (_13164.z > 0.0)
        {
            bool3 _6221 = bool3(_6162);
            float3 _6222 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6221);
            float3 _6225 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6221);
            float3 _6230 = float3(0.0, 0.0, _6165.z);
            float4 _6503 = _3140.sample(_2326, _13274, gradient2d(_13296.xy, _13296.zw));
            float3 _13308;
            if (_2675._m6.z > 0.5)
            {
                float2 _13307;
                if (_2675._m6.z > 1.5)
                {
                    _13307 = _6503.xw;
                }
                else
                {
                    _13307 = _6503.xy;
                }
                float2 _6565 = (_13307 * 2.0) - float2(1.0);
                _13308 = float3(_6565, sqrt(fast::clamp(1.0 - dot(_6565, _6565), 0.0, 1.0)));
            }
            else
            {
                _13308 = (_6503.xyz * 2.0) - float3(1.0);
            }
            float2 _6587 = _13308.xy * _2675._m4.z;
            float3 _12813 = _13308;
            _12813.x = _6587.x;
            _12813.y = _6587.y;
            float3 _6515 = float3(dot(_13141, _6222), dot(_13141, _6225), dot(_13141, _6230)) + float3(0.0, 0.0, 1.0);
            float3 _6517 = _12813 * float3(-1.0, -1.0, 1.0);
            float3 _6528 = ((_6515 * dot(_6515, _6517)) / float3(_6515.z)) - _6517;
            _13315 = _13314 + ((((_6222 * _6528.x) + (_6225 * _6528.y)) + (_6230 * _6528.z)) * _13164.z);
        }
        else
        {
            _13315 = _13314;
        }
        float3 _6251 = cross(in.m_2884, in.m_2886);
        _13319 = fast::normalize((float3x3(cross(in.m_2886, in.m_2888), cross(in.m_2888, in.m_2884), _6251) * _13315) * ((dot(_6251, in.m_2888) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _13320;
        if (_3925)
        {
            float3 _3946 = in.m_2749.xyz - (_13133 * dot(_13133, in.m_2749.xyz));
            float3 _13321;
            if (dot(_3946, _3946) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3954 = fast::normalize(_3946);
                float4 _3969 = _3140.sample(_2326, _3745);
                float3 _13136;
                if (_2675._m6.z > 0.5)
                {
                    float2 _13135;
                    if (_2675._m6.z > 1.5)
                    {
                        _13135 = _3969.xw;
                    }
                    else
                    {
                        _13135 = _3969.xy;
                    }
                    float2 _3990 = (_13135 * 2.0) - float2(1.0);
                    _13136 = float3(_3990, sqrt(fast::clamp(1.0 - dot(_3990, _3990), 0.0, 1.0)));
                }
                else
                {
                    _13136 = (_3969.xyz * 2.0) - float3(1.0);
                }
                float2 _4012 = _13136.xy * _2675._m4.z;
                _13321 = fast::normalize(((_3954 * _4012.x) + ((cross(_13133, _3954) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * _4012.y)) + (_13133 * _13136.z));
            }
            else
            {
                _13321 = _13133;
            }
            _13320 = _13321;
        }
        else
        {
            _13320 = _13133;
        }
        _13319 = _13320;
    }
    bool _4035 = _2675._m5.w > 0.5;
    float _13316;
    if (_4035)
    {
        _13316 = fast::clamp(_2675._m1.z, 0.0, 1.0);
    }
    else
    {
        _13316 = 0.0;
    }
    bool _4053;
    if (_4035)
    {
        _4053 = !gl_FrontFacing;
    }
    else
    {
        _4053 = _4035;
    }
    float3 _13431;
    if (_4053 && (_13316 <= 0.0))
    {
        _13431 = -_13319;
    }
    else
    {
        _13431 = _13319;
    }
    float3 _4065 = fast::normalize(_296._m4.xyz);
    float3 _4071 = _296._m6.xyz - in.m_3365;
    float3 _4072 = fast::normalize(_4071);
    float3 _4077 = fast::normalize(_4065 + _4072);
    float3 _4083 = _3836 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4088 = in.m_4085.x > 0.5;
    float3 _14231;
    float _14283;
    if ((_296._m5.w > 0.5) && _4088)
    {
        float _6629;
        float _13399;
        float3 _13400;
        do
        {
            int _6621 = int(_296._m21.x);
            _6629 = dot(_296._m20.xyz, in.m_3365) + _296._m20.w;
            int _13322;
            _13322 = 0;
            for (;;)
            {
                bool _6635 = _13322 < (_6621 - 1);
                bool _6643;
                if (_6635)
                {
                    _6643 = _6629 > _296._m16[_13322];
                }
                else
                {
                    _6643 = _6635;
                }
                if (_6643)
                {
                    _13322++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6629 > _296._m16[_13322])
            {
                _13400 = float3(1.0);
                _13399 = 1.0;
                break;
            }
            float _6764;
            bool _6765;
            float _6661 = dot(_4083, _4065);
            float _6667 = sqrt(fast::max(1.0 - (_6661 * _6661), 0.0));
            float _13324;
            do
            {
                _6764 = _296._m25.z;
                _6765 = _6764 <= 0.0;
                if (_6765)
                {
                    _13324 = _296._m22.z;
                    break;
                }
                _13324 = fast::max(_296._m25.w * (length(float3(_296._m14[_13322][0].x, _296._m14[_13322][1].x, _296._m14[_13322][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                break;
            } while(false);
            float _13342;
            do
            {
                float4 _6822 = _296._m14[_13322] * float4(in.m_3365 + (_4083 * (_296._m18[_13322] * (1.0 + (_13324 * _6667)))), 1.0);
                float _6825 = _6822.x;
                bool _6826 = _6825 < 0.0;
                bool _6833;
                if (!_6826)
                {
                    _6833 = _6825 > 1.0;
                }
                else
                {
                    _6833 = _6826;
                }
                bool _6840;
                if (!_6833)
                {
                    _6840 = _6822.y < 0.0;
                }
                else
                {
                    _6840 = _6833;
                }
                bool _6847;
                if (!_6840)
                {
                    _6847 = _6822.y > 1.0;
                }
                else
                {
                    _6847 = _6840;
                }
                if (_6847)
                {
                    _13342 = 1.0;
                    break;
                }
                float2 _6860 = float2(float(_13322 & 1), float(_13322 >> 1)) * _296._m23.xy;
                float _6867 = fast::min(_6822.z, 1.0) - _296._m19[_13322];
                float2 _6890 = _6860 + (_6822.xy * _296._m23.xy);
                float2 _6903 = _296._m22.xy * 0.5;
                float4 _6916 = float4(_6860 + _6903, (_6860 + _296._m23.xy) - _6903);
                float _13340;
                do
                {
                    int _6933 = int(_6764);
                    if (_6933 > 0)
                    {
                        float2 _6967 = _296._m22.xy * _13324;
                        float _6969 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6977 = 1.0 / float(_6933);
                        float _13338;
                        float _13339;
                        float2 _13341;
                        _13341 = float2(cos(_6969), sin(_6969));
                        _13339 = 0.0;
                        _13338 = 0.0;
                        for (int _13337 = 0; _13337 < _6933; )
                        {
                            float _6988 = (float(_13337) + 0.5) * _6977;
                            float _6995 = 1.0 - (0.5 * _6988);
                            float2 _7005 = fast::clamp(_6890 + ((_13341 * sqrt(_6988)) * _6967), _6916.xy, _6916.zw);
                            _13341 = float2((_13341.x * (-0.7373688220977783203125)) - (_13341.y * 0.675490319728851318359375), (_13341.x * 0.675490319728851318359375) + (_13341.y * (-0.7373688220977783203125)));
                            _13339 += _6995;
                            _13338 += (_6995 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7005, _6867).xy, _6867));
                            _13337++;
                            continue;
                        }
                        _13340 = _13338 / _13339;
                        break;
                    }
                    float _13336;
                    do
                    {
                        int _7081 = int(_296._m22.z);
                        if (_7081 <= 0)
                        {
                            _13336 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_6890, _6916.xy, _6916.zw), _6867).xy, _6867);
                            break;
                        }
                        float2 _7104 = (_6890 / _296._m22.xy) + float2(0.5);
                        float2 _7105 = floor(_7104);
                        float2 _7110 = _7104 - _7105;
                        float2 _7113 = _7105 - float2(0.5);
                        bool _7117 = _7081 == 1;
                        spvUnsafeArray<float2, 3> _7065;
                        spvUnsafeArray<float2, 3> _7066;
                        if (_7117)
                        {
                            float2 _7120 = _7110 * 2.0;
                            _7065[0] = float2(3.0) - _7120;
                            _7065[1] = float2(1.0) + _7120;
                            _7066[0] = ((float2(2.0) - _7110) / _7065[0]) - float2(1.0);
                            _7066[1] = (_7110 / _7065[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7147 = _7110 * 3.0;
                            _7065[0] = float2(4.0) - _7147;
                            _7065[1] = float2(7.0);
                            _7065[2] = float2(1.0) + _7147;
                            _7066[0] = ((float2(3.0) - (_7110 * 2.0)) / _7065[0]) - float2(2.0);
                            _7066[1] = (float2(3.0) + _7110) / _7065[1];
                            _7066[2] = (_7110 / _7065[2]) + float2(2.0);
                        }
                        int _15263 = _7117 ? 2 : 3;
                        int _13326;
                        float _13329;
                        _13329 = 0.0;
                        _13326 = 0;
                        float _13335;
                        for (; _13326 < _15263; _13329 = _13335, _13326++)
                        {
                            _13335 = _13329;
                            for (int _13332 = 0; _13332 < _15263; )
                            {
                                float2 _7209 = fast::clamp(_296._m22.xy * (_7113 + float2(_7066[_13332].x, _7066[_13326].y)), _6916.xy, _6916.zw);
                                _13335 += ((_7065[_13332].x * _7065[_13326].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7209, _6867).xy, _6867));
                                _13332++;
                                continue;
                            }
                        }
                        _13336 = _13329 * (_7117 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13340 = _13336;
                    break;
                } while(false);
                _13342 = _13340;
                break;
            } while(false);
            float3 _13394;
            float _13397;
            if (_6629 > _296._m17[_13322])
            {
                float _6703 = (_6629 - _296._m17[_13322]) / (_296._m16[_13322] - _296._m17[_13322]);
                int _6705 = _13322 + 1;
                float3 _13395;
                float _13398;
                if (_6705 < _6621)
                {
                    float _13353;
                    do
                    {
                        if (_6765)
                        {
                            _13353 = _296._m22.z;
                            break;
                        }
                        _13353 = fast::max(_296._m25.w * (length(float3(_296._m14[_6705][0].x, _296._m14[_6705][1].x, _296._m14[_6705][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13372;
                    do
                    {
                        float4 _7308 = _296._m14[_6705] * float4(in.m_3365 + (_4083 * (_296._m18[_6705] * (1.0 + (_13353 * _6667)))), 1.0);
                        float _7311 = _7308.x;
                        bool _7312 = _7311 < 0.0;
                        bool _7319;
                        if (!_7312)
                        {
                            _7319 = _7311 > 1.0;
                        }
                        else
                        {
                            _7319 = _7312;
                        }
                        bool _7326;
                        if (!_7319)
                        {
                            _7326 = _7308.y < 0.0;
                        }
                        else
                        {
                            _7326 = _7319;
                        }
                        bool _7333;
                        if (!_7326)
                        {
                            _7333 = _7308.y > 1.0;
                        }
                        else
                        {
                            _7333 = _7326;
                        }
                        if (_7333)
                        {
                            _13372 = 1.0;
                            break;
                        }
                        float2 _7346 = float2(float(_6705 & 1), float(_6705 >> 1)) * _296._m23.xy;
                        float _7353 = fast::min(_7308.z, 1.0) - _296._m19[_6705];
                        float2 _7376 = _7346 + (_7308.xy * _296._m23.xy);
                        float2 _7389 = _296._m22.xy * 0.5;
                        float4 _7402 = float4(_7346 + _7389, (_7346 + _296._m23.xy) - _7389);
                        float _13370;
                        do
                        {
                            int _7419 = int(_6764);
                            if (_7419 > 0)
                            {
                                float2 _7453 = _296._m22.xy * _13353;
                                float _7455 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7463 = 1.0 / float(_7419);
                                float _13368;
                                float _13369;
                                float2 _13371;
                                _13371 = float2(cos(_7455), sin(_7455));
                                _13369 = 0.0;
                                _13368 = 0.0;
                                for (int _13367 = 0; _13367 < _7419; )
                                {
                                    float _7474 = (float(_13367) + 0.5) * _7463;
                                    float _7481 = 1.0 - (0.5 * _7474);
                                    float2 _7491 = fast::clamp(_7376 + ((_13371 * sqrt(_7474)) * _7453), _7402.xy, _7402.zw);
                                    _13371 = float2((_13371.x * (-0.7373688220977783203125)) - (_13371.y * 0.675490319728851318359375), (_13371.x * 0.675490319728851318359375) + (_13371.y * (-0.7373688220977783203125)));
                                    _13369 += _7481;
                                    _13368 += (_7481 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7491, _7353).xy, _7353));
                                    _13367++;
                                    continue;
                                }
                                _13370 = _13368 / _13369;
                                break;
                            }
                            float _13366;
                            do
                            {
                                int _7567 = int(_296._m22.z);
                                if (_7567 <= 0)
                                {
                                    _13366 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_7376, _7402.xy, _7402.zw), _7353).xy, _7353);
                                    break;
                                }
                                float2 _7590 = (_7376 / _296._m22.xy) + float2(0.5);
                                float2 _7591 = floor(_7590);
                                float2 _7596 = _7590 - _7591;
                                float2 _7599 = _7591 - float2(0.5);
                                bool _7603 = _7567 == 1;
                                spvUnsafeArray<float2, 3> _7551;
                                spvUnsafeArray<float2, 3> _7552;
                                if (_7603)
                                {
                                    float2 _7606 = _7596 * 2.0;
                                    _7551[0] = float2(3.0) - _7606;
                                    _7551[1] = float2(1.0) + _7606;
                                    _7552[0] = ((float2(2.0) - _7596) / _7551[0]) - float2(1.0);
                                    _7552[1] = (_7596 / _7551[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7633 = _7596 * 3.0;
                                    _7551[0] = float2(4.0) - _7633;
                                    _7551[1] = float2(7.0);
                                    _7551[2] = float2(1.0) + _7633;
                                    _7552[0] = ((float2(3.0) - (_7596 * 2.0)) / _7551[0]) - float2(2.0);
                                    _7552[1] = (float2(3.0) + _7596) / _7551[1];
                                    _7552[2] = (_7596 / _7551[2]) + float2(2.0);
                                }
                                int _15265 = _7603 ? 2 : 3;
                                int _13356;
                                float _13359;
                                _13359 = 0.0;
                                _13356 = 0;
                                float _13365;
                                for (; _13356 < _15265; _13359 = _13365, _13356++)
                                {
                                    _13365 = _13359;
                                    for (int _13362 = 0; _13362 < _15265; )
                                    {
                                        float2 _7695 = fast::clamp(_296._m22.xy * (_7599 + float2(_7552[_13362].x, _7552[_13356].y)), _7402.xy, _7402.zw);
                                        _13365 += ((_7551[_13362].x * _7551[_13356].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7695, _7353).xy, _7353));
                                        _13362++;
                                        continue;
                                    }
                                }
                                _13366 = _13359 * (_7603 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13370 = _13366;
                            break;
                        } while(false);
                        _13372 = _13370;
                        break;
                    } while(false);
                    _13398 = mix(_13342, _13372, _6703);
                    _13395 = mix(_900[_13322], _900[_6705], float3(_6703));
                }
                else
                {
                    _13398 = mix(_13342, 1.0, _6703);
                    _13395 = _900[_13322];
                }
                _13397 = _13398;
                _13394 = _13395;
            }
            else
            {
                _13397 = _13342;
                _13394 = _900[_13322];
            }
            _13400 = select(float3(1.0), _13394, bool3(_296._m22.w > 0.5));
            _13399 = _13397;
            break;
        } while(false);
        float _14284;
        if (_13399 > 0.0)
        {
            float _13480;
            do
            {
                float _7756 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13431, _4065));
                if ((_296._m21.y < 0.5) || (_7756 <= 0.0))
                {
                    _13480 = 1.0;
                    break;
                }
                int _7767 = int(_296._m24.w);
                int2 _7770 = int2(gl_FragCoord.xy);
                float2 _7777 = float2(_7770) / float2(float(1 << _7767));
                int2 _7781 = _7770 >> int2(_7767);
                int _7784 = int(_296._m21.y);
                float _7795 = (0.004999999888241291046142578125 * _6629) + 0.001000000047497451305389404296875;
                float _7797 = 0.100000001490116119384765625 * _6629;
                float _13458;
                float _13459;
                float _13460;
                _13460 = 0.0;
                _13459 = 255.0;
                _13458 = 0.0;
                float _13466;
                float _13471;
                float _13475;
                float _15148;
                int _13457 = -1;
                float _13467 = _7797;
                for (; _13457 <= 1; _13460 = _13471, _13459 = _15148, _13458 = _13475, _13457++, _13467 = _13466)
                {
                    _13475 = _13458;
                    _13471 = _13460;
                    _13466 = _13467;
                    _15148 = _13459;
                    float _15149;
                    float _15157;
                    float _15159;
                    float _15160;
                    for (int _13462 = -1; _13462 <= 1; _13475 = _15160, _13471 = _15159, _13466 = _15157, _13462++, _15148 = _15149)
                    {
                        int2 _7812 = _7781 + int2(_13462, _13457);
                        int _7814 = _7812.x;
                        bool _7815 = _7814 < 0;
                        bool _7822;
                        if (!_7815)
                        {
                            _7822 = _7812.y < 0;
                        }
                        else
                        {
                            _7822 = _7815;
                        }
                        bool _7830;
                        if (!_7822)
                        {
                            _7830 = _7814 >= _7784;
                        }
                        else
                        {
                            _7830 = _7822;
                        }
                        if (_7830)
                        {
                            _15160 = _13475;
                            _15159 = _13471;
                            _15157 = _13466;
                            _15149 = _15148;
                            continue;
                        }
                        float2 _7839 = fast::max(float2(1.5) - abs(_7777 - float2(_7812)), float2(0.0));
                        float _7844 = _7839.x * _7839.y;
                        int _7851 = (_7812.y * _7784) + _7814;
                        float _7859 = abs(as_type<float>(_1421._m0[_7851] & 4294967040u) - _6629);
                        bool _7862 = _7859 < _13466;
                        float _15152;
                        if (_7862)
                        {
                            _15152 = float(_1421._m0[_7851] & 255u);
                        }
                        else
                        {
                            _15152 = _15148;
                        }
                        float _15268 = _7862 ? _7859 : _13466;
                        if ((_7844 <= 0.0) || (_7859 > _7795))
                        {
                            _15160 = _13475;
                            _15159 = _13471;
                            _15157 = _15268;
                            _15149 = _15152;
                            continue;
                        }
                        _15160 = _13475 + _7844;
                        _15159 = _13471 + (_7844 * float(_1421._m0[_7851] & 255u));
                        _15157 = _15268;
                        _15149 = _15152;
                    }
                }
                float _13461;
                if (_13458 > 0.0)
                {
                    _13461 = _13460 / (255.0 * _13458);
                }
                else
                {
                    _13461 = _13459 * 0.0039215688593685626983642578125;
                }
                _13480 = mix(1.0, _13461, _7756);
                break;
            } while(false);
            _14284 = _13399 * _13480;
        }
        else
        {
            _14284 = _13399;
        }
        _14283 = _14284;
        _14231 = _13501 * _13400;
    }
    else
    {
        _14283 = 1.0;
        _14231 = _13501;
    }
    float3 _4127 = _296._m5.xyz * _296._m4.w;
    bool _4131 = _2675._m6.w > 0.5;
    float _13920;
    if (_4131)
    {
        _13920 = 1.0;
    }
    else
    {
        float4 _13919;
        if (_3749)
        {
            float4 _13813;
            if (_13164.x > 0.0)
            {
                _13813 = _3678.sample(_2326, _13183, gradient2d(_13202.xy, _13202.zw)) * _13164.x;
            }
            else
            {
                _13813 = float4(0.0);
            }
            float4 _13917;
            if (_13164.y > 0.0)
            {
                _13917 = _13813 + (_3678.sample(_2326, _13227, gradient2d(_13247.xy, _13247.zw)) * _13164.y);
            }
            else
            {
                _13917 = _13813;
            }
            float4 _13918;
            if (_13164.z > 0.0)
            {
                _13918 = _13917 + (_3678.sample(_2326, _13274, gradient2d(_13296.xy, _13296.zw)) * _13164.z);
            }
            else
            {
                _13918 = _13917;
            }
            _13919 = _13918;
        }
        else
        {
            _13919 = _3678.sample(_2326, _3745);
        }
        _13920 = 1.0 + (_2675._m4.w * (_13919.x - 1.0));
    }
    float _14027;
    if (_3840)
    {
        float4 _13959;
        if (_3749)
        {
            float4 _13945;
            if (_13164.x > 0.0)
            {
                _13945 = _4164.sample(_2326, _13183, gradient2d(_13202.xy, _13202.zw)) * _13164.x;
            }
            else
            {
                _13945 = float4(0.0);
            }
            float4 _13957;
            if (_13164.y > 0.0)
            {
                _13957 = _13945 + (_4164.sample(_2326, _13227, gradient2d(_13247.xy, _13247.zw)) * _13164.y);
            }
            else
            {
                _13957 = _13945;
            }
            float4 _13958;
            if (_13164.z > 0.0)
            {
                _13958 = _13957 + (_4164.sample(_2326, _13274, gradient2d(_13296.xy, _13296.zw)) * _13164.z);
            }
            else
            {
                _13958 = _13957;
            }
            _13959 = _13958;
        }
        else
        {
            _13959 = _4164.sample(_2326, _3745);
        }
        _14027 = (1.0 + (_2675._m4.w * (_13959.x - 1.0))) * _13973.w;
    }
    else
    {
        _14027 = _13920;
    }
    float _4183 = abs(in.m_2749.w);
    float _14386;
    if (_4183 > 0.0)
    {
        _14386 = _14027 * fast::min(_4183, 1.0);
    }
    else
    {
        _14386 = _14027;
    }
    float3 _14917;
    if (!_4035)
    {
        float _4199 = dot(_13431, _4065);
        float3 _14770;
        if (_296._m29.x > 0.5)
        {
            float _8091 = (_296._m29.z * _13431.x) - (_296._m29.w * _13431.z);
            float _8104 = (_296._m29.w * _13431.x) + (_296._m29.z * _13431.z);
            float _8122 = 1.09254801273345947265625 * _8091;
            spvUnsafeArray<float, 9> _12634 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13431.y, 0.48860299587249755859375 * _8104, 0.48860299587249755859375 * _8091, _8122 * _13431.y, (1.09254801273345947265625 * _13431.y) * _8104, 0.3153919875621795654296875 * (((3.0 * _8104) * _8104) - 1.0), _8122 * _8104, 0.546274006366729736328125 * ((_8091 * _8091) - (_13431.y * _13431.y)) });
            spvUnsafeArray<float, 9> _8036 = _12634;
            float3 _14769;
            _14769 = float3(0.0);
            for (int _14768 = 0; _14768 < 9; )
            {
                _14769 += (_2324.read(uint2((int2(496, 256) + int2(_14768, 0))), 0).xyz * _8036[_14768]);
                _14768++;
                continue;
            }
            _14770 = fast::max(_14769, float3(0.0)) * _296._m29.y;
        }
        else
        {
            _14770 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13431.y * 0.5) + 0.5)) * _296._m8.w;
        }
        float3 _4249 = (_14231 * ((_14770 * _14386) + ((_4127 * fast::max(_4199, 0.0)) * _14283))) + ((_4127 * ((powr(fast::max(dot(_13431, _4077), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4199))) * _14283);
        bool _14819;
        float _14842;
        float3 _14851;
        float _14870;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14870 = 1.0;
                _14851 = float3(0.0);
                _14842 = 1.0;
                _14819 = false;
                break;
            }
            int _8230 = int(_296._m35.x);
            int _8233 = int(_296._m35.y);
            int _8236 = _8230 * _8233;
            int _8493 = int(_296._m35.w + 0.5);
            float _8246 = float(1 << int(_296._m35.z));
            float2 _8248 = float2(int2(gl_FragCoord.xy)) / float2(_8246);
            int2 _8251 = int2(floor(_8248));
            float2 _8255 = _8248 - float2(_8251);
            float _8261 = length(_4071);
            float _8266 = fwidth(_8261);
            float _8274 = ((0.00999999977648258209228515625 * _8261) + 0.00999999977648258209228515625) + ((1.5 * _8266) * _8246);
            float _14778;
            float _14779;
            float3 _14782;
            float _14785;
            _14785 = 0.0;
            _14782 = float3(0.0);
            _14779 = 0.0;
            _14778 = 0.0;
            float _15189;
            float _15194;
            float3 _15203;
            float _15206;
            for (int _14777 = 0; _14777 < 4; _14785 = _15206, _14782 = _15203, _14779 = _15194, _14778 = _15189, _14777++)
            {
                int2 _8284 = int2(_14777 & 1, _14777 >> 1);
                int2 _8293 = min((_8251 + _8284), int2(_8230 - 1, _8233 - 1));
                int _8300 = (_8293.y * _8230) + _8293.x;
                if (abs(as_type<float>(_1683._m0[_8300] & 4294967040u) - _8261) > _8274)
                {
                    _15206 = _14785;
                    _15203 = _14782;
                    _15194 = _14779;
                    _15189 = _14778;
                    continue;
                }
                float2 _8319 = mix(float2(1.0) - _8255, _8255, float2(_8284));
                float _8325 = fast::max(_8319.x * _8319.y, 0.00999999977648258209228515625);
                float3 _15205;
                float _15208;
                if ((_8493 & 2) != 0)
                {
                    int _8360 = (2 * _8236) + _8300;
                    _15208 = _14785 + (_8325 * as_type<float>(_1683._m0[(3 * _8236) + _8300]));
                    _15205 = _14782 + ((float3(float(_1683._m0[_8360] & 511u), float((_1683._m0[_8360] >> uint(9)) & 511u), float((_1683._m0[_8360] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_8360] >> uint(27)) - 24))) * _8325);
                }
                else
                {
                    _15208 = _14785;
                    _15205 = _14782;
                }
                _15206 = _15208;
                _15203 = _15205;
                _15194 = _14779 + (_8325 * float(_1683._m0[_8300] & 255u));
                _15189 = _14778 + _8325;
            }
            if (_14778 < 9.9999997473787516355514526367188e-05)
            {
                _14870 = 1.0;
                _14851 = float3(0.0);
                _14842 = 1.0;
                _14819 = false;
                break;
            }
            _14870 = _14779 / (255.0 * _14778);
            _14851 = _14782 / float3(_14778);
            _14842 = _14785 / _14778;
            _14819 = true;
            break;
        } while(false);
        float3 _14919;
        if (_14819)
        {
            float3 _14891;
            do
            {
                int _8658 = int(_296._m35.w + 0.5);
                float3 _14890;
                if ((_8658 & 1) != 0)
                {
                    _14890 = fast::max(float3(_14870), ((((((_14231 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14870) + ((_14231 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14870) + ((_14231 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14870);
                }
                else
                {
                    _14890 = float3(1.0);
                }
                float3 _8632 = _14770 * _14890;
                if ((_8658 & 2) == 0)
                {
                    _14891 = _8632;
                    break;
                }
                _14891 = mix(_8632, _14851 + (_8632 * _14842), float3(_296._m36.y));
                break;
            } while(false);
            _14919 = _4249 + ((_14231 * (_14891 - _14770)) * _14386);
        }
        else
        {
            _14919 = _4249;
        }
        float3 _14918;
        if (_296._m13.w > 0.5)
        {
            float2 _8717 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _8745 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _8717.y) * _296._m13.x) + _8717.x);
            uint _8747 = _8745 >> uint(2);
            uint _8749 = _8745 & 3u;
            uint _8753 = _3493._m0[_8747][_8749] & 65535u;
            uint _8755 = _3493._m0[_8747][_8749] >> uint(16);
            float3 _14920;
            _14920 = _14919;
            float3 _4355;
            spvUnsafeArray<float2, 3> _9319;
            spvUnsafeArray<float2, 3> _9320;
            spvUnsafeArray<float2, 3> _9682;
            spvUnsafeArray<float2, 3> _9683;
            for (uint _14916 = _8753; _14916 < (_8753 + _8755); _14920 = _4355, _14916++)
            {
                uint _8761 = _14916 / 3u;
                uint _8774 = (_3514._m0[_8761 >> uint(2)][_8761 & 3u] >> ((_14916 - (_8761 * 3u)) * 10u)) & 1023u;
                float3 _8791 = _3358._m0[_8774].xyz - in.m_3365;
                float _8794 = dot(_8791, _8791);
                float _8798 = _8794 * _3358._m0[_8774].w;
                float _8803 = fast::clamp(1.0 - (_8798 * _8798), 0.0, 1.0);
                float3 _8808 = _8791 * rsqrt(fast::max(_8794, 9.9999999392252902907785028219223e-09));
                float _8826 = fast::clamp((dot(-_8808, _3400._m0[_8774].xyz) * _3392._m0[_8774].w) + _3400._m0[_8774].w, 0.0, 1.0);
                float3 _8839 = _3392._m0[_8774].xyz * ((((_8803 * _8803) * _8826) * _8826) / fast::max(_8794, 9.9999997473787516355514526367188e-05));
                float3 _15103;
                if (_4088)
                {
                    float _15024;
                    do
                    {
                        uint _8877 = uint(_296._m21.z);
                        if (_8774 < _8877)
                        {
                            float _8899 = _296._m26[_8774].z * fast::max((_296._m15[_8774] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _8923 = _296._m15[_8774] * float4((in.m_3365 + (_4083 * (_8899 * _296._m25.x))) + (_8808 * (_8899 * _296._m25.y)), 1.0);
                            float _8925 = _8923.w;
                            if (_8925 <= 0.0)
                            {
                                _15024 = 1.0;
                                break;
                            }
                            float3 _8934 = _8923.xyz / float3(_8925);
                            float _8936 = _8934.x;
                            bool _8937 = _8936 < 0.0;
                            bool _8944;
                            if (!_8937)
                            {
                                _8944 = _8936 > 1.0;
                            }
                            else
                            {
                                _8944 = _8937;
                            }
                            bool _8951;
                            if (!_8944)
                            {
                                _8951 = _8934.y < 0.0;
                            }
                            else
                            {
                                _8951 = _8944;
                            }
                            bool _8958;
                            if (!_8951)
                            {
                                _8958 = _8934.y > 1.0;
                            }
                            else
                            {
                                _8958 = _8951;
                            }
                            bool _8965;
                            if (!_8958)
                            {
                                _8965 = _8934.z > 1.0;
                            }
                            else
                            {
                                _8965 = _8958;
                            }
                            if (_8965)
                            {
                                _15024 = 1.0;
                                break;
                            }
                            float _8971 = _8934.z;
                            float2 _9144 = _296._m26[_8774].xy + (_8934.xy * _296._m23.zw);
                            float2 _9157 = _296._m22.xy * 0.5;
                            float4 _9170 = float4(_296._m26[_8774].xy + _9157, (_296._m26[_8774].xy + _296._m23.zw) - _9157);
                            float _15022;
                            do
                            {
                                int _9187 = int(_296._m25.z);
                                if (_9187 > 0)
                                {
                                    float2 _9221 = _296._m22.xy * _296._m25.w;
                                    float _9223 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9231 = 1.0 / float(_9187);
                                    float _15020;
                                    float _15021;
                                    float2 _15023;
                                    _15023 = float2(cos(_9223), sin(_9223));
                                    _15021 = 0.0;
                                    _15020 = 0.0;
                                    for (int _15019 = 0; _15019 < _9187; )
                                    {
                                        float _9242 = (float(_15019) + 0.5) * _9231;
                                        float2 _9246 = _15023 * sqrt(_9242);
                                        float _9249 = 1.0 - (0.5 * _9242);
                                        _15023 = float2((_15023.x * (-0.7373688220977783203125)) - (_15023.y * 0.675490319728851318359375), (_15023.x * 0.675490319728851318359375) + (_15023.y * (-0.7373688220977783203125)));
                                        _15021 += _9249;
                                        _15020 += (_9249 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9144 + (_9246 * _9221), _9170.xy, _9170.zw), _8971).xy, _8971));
                                        _15019++;
                                        continue;
                                    }
                                    _15022 = _15020 / _15021;
                                    break;
                                }
                                float _15018;
                                do
                                {
                                    int _9335 = int(_296._m22.z);
                                    if (_9335 <= 0)
                                    {
                                        float2 _9345 = fast::clamp(_9144, _9170.xy, _9170.zw);
                                        _15018 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_9345, _8971).xy, _8971);
                                        break;
                                    }
                                    float2 _9358 = (_9144 / _296._m22.xy) + float2(0.5);
                                    float2 _9359 = floor(_9358);
                                    float2 _9364 = _9358 - _9359;
                                    float2 _9367 = _9359 - float2(0.5);
                                    bool _9371 = _9335 == 1;
                                    if (_9371)
                                    {
                                        float2 _9374 = _9364 * 2.0;
                                        _9319[0] = float2(3.0) - _9374;
                                        _9319[1] = float2(1.0) + _9374;
                                        _9320[0] = ((float2(2.0) - _9364) / _9319[0]) - float2(1.0);
                                        _9320[1] = (_9364 / _9319[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9401 = _9364 * 3.0;
                                        _9319[0] = float2(4.0) - _9401;
                                        _9319[1] = float2(7.0);
                                        _9319[2] = float2(1.0) + _9401;
                                        _9320[0] = ((float2(3.0) - (_9364 * 2.0)) / _9319[0]) - float2(2.0);
                                        _9320[1] = (float2(3.0) + _9364) / _9319[1];
                                        _9320[2] = (_9364 / _9319[2]) + float2(2.0);
                                    }
                                    int _15270 = _9371 ? 2 : 3;
                                    int _15008;
                                    float _15011;
                                    _15011 = 0.0;
                                    _15008 = 0;
                                    float _15017;
                                    for (; _15008 < _15270; _15011 = _15017, _15008++)
                                    {
                                        _15017 = _15011;
                                        for (int _15014 = 0; _15014 < _15270; )
                                        {
                                            _15017 += ((_9319[_15014].x * _9319[_15008].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9367 + float2(_9320[_15014].x, _9320[_15008].y)), _9170.xy, _9170.zw), _8971).xy, _8971));
                                            _15014++;
                                            continue;
                                        }
                                    }
                                    _15018 = _15011 * (_9371 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _15022 = _15018;
                                break;
                            } while(false);
                            _15024 = _15022;
                            break;
                        }
                        uint _8983 = _8774 - _8877;
                        if (_8983 >= uint(_296._m21.w))
                        {
                            _15024 = 1.0;
                            break;
                        }
                        float _9004 = _296._m27[_8983].w * length(in.m_3365 - _296._m27[_8983].xyz);
                        float3 _9022 = ((in.m_3365 + (_4083 * (_9004 * _296._m25.x))) + (_8808 * (_9004 * _296._m25.y))) - _296._m27[_8983].xyz;
                        float3 _9024 = abs(_9022);
                        float _9026 = _9024.x;
                        float _9028 = _9024.y;
                        bool _9029 = _9026 >= _9028;
                        bool _9037;
                        if (_9029)
                        {
                            _9037 = _9026 >= _9024.z;
                        }
                        else
                        {
                            _9037 = _9029;
                        }
                        float _14988;
                        int _14990;
                        if (_9037)
                        {
                            _14990 = (_9022.x > 0.0) ? 0 : 1;
                            _14988 = _9026;
                        }
                        else
                        {
                            float _9049 = _9024.z;
                            bool _9050 = _9028 >= _9049;
                            int _14991;
                            if (_9050)
                            {
                                _14991 = (_9022.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14991 = (_9022.z > 0.0) ? 4 : 5;
                            }
                            _14990 = _14991;
                            _14988 = _9050 ? _9028 : _9049;
                        }
                        if (_14988 <= 0.0)
                        {
                            _15024 = 1.0;
                            break;
                        }
                        float2 _9087 = float2(dot(_9022, _1217[_14990]), dot(_9022, _1226[_14990])) / float2(_14988 * _296._m24.z);
                        float _9094 = _296._m28[_8983].z + (_296._m28[_8983].w / _14988);
                        if (_9094 > 1.0)
                        {
                            _15024 = 1.0;
                            break;
                        }
                        float2 _9112 = _296._m28[_8983].xy + (float2(float(spvSMod(_14990, 3)), float(_14990 / 3)) * _296._m24.xy);
                        float2 _9507 = _9112 + (float2(0.5 + (0.5 * _9087.x), 0.5 - (0.5 * _9087.y)) * _296._m24.xy);
                        float2 _9520 = _296._m22.xy * 0.5;
                        float4 _9533 = float4(_9112 + _9520, (_9112 + _296._m24.xy) - _9520);
                        float _15006;
                        do
                        {
                            int _9550 = int(_296._m25.z);
                            if (_9550 > 0)
                            {
                                float2 _9584 = _296._m22.xy * _296._m25.w;
                                float _9586 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9594 = 1.0 / float(_9550);
                                float _15004;
                                float _15005;
                                float2 _15007;
                                _15007 = float2(cos(_9586), sin(_9586));
                                _15005 = 0.0;
                                _15004 = 0.0;
                                for (int _15003 = 0; _15003 < _9550; )
                                {
                                    float _9605 = (float(_15003) + 0.5) * _9594;
                                    float2 _9609 = _15007 * sqrt(_9605);
                                    float _9612 = 1.0 - (0.5 * _9605);
                                    _15007 = float2((_15007.x * (-0.7373688220977783203125)) - (_15007.y * 0.675490319728851318359375), (_15007.x * 0.675490319728851318359375) + (_15007.y * (-0.7373688220977783203125)));
                                    _15005 += _9612;
                                    _15004 += (_9612 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9507 + (_9609 * _9584), _9533.xy, _9533.zw), _9094).xy, _9094));
                                    _15003++;
                                    continue;
                                }
                                _15006 = _15004 / _15005;
                                break;
                            }
                            float _15002;
                            do
                            {
                                int _9698 = int(_296._m22.z);
                                if (_9698 <= 0)
                                {
                                    _15002 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9507, _9533.xy, _9533.zw), _9094).xy, _9094);
                                    break;
                                }
                                float2 _9721 = (_9507 / _296._m22.xy) + float2(0.5);
                                float2 _9722 = floor(_9721);
                                float2 _9727 = _9721 - _9722;
                                float2 _9730 = _9722 - float2(0.5);
                                bool _9734 = _9698 == 1;
                                if (_9734)
                                {
                                    float2 _9737 = _9727 * 2.0;
                                    _9682[0] = float2(3.0) - _9737;
                                    _9682[1] = float2(1.0) + _9737;
                                    _9683[0] = ((float2(2.0) - _9727) / _9682[0]) - float2(1.0);
                                    _9683[1] = (_9727 / _9682[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9764 = _9727 * 3.0;
                                    _9682[0] = float2(4.0) - _9764;
                                    _9682[1] = float2(7.0);
                                    _9682[2] = float2(1.0) + _9764;
                                    _9683[0] = ((float2(3.0) - (_9727 * 2.0)) / _9682[0]) - float2(2.0);
                                    _9683[1] = (float2(3.0) + _9727) / _9682[1];
                                    _9683[2] = (_9727 / _9682[2]) + float2(2.0);
                                }
                                int _15273 = _9734 ? 2 : 3;
                                int _14992;
                                float _14995;
                                _14995 = 0.0;
                                _14992 = 0;
                                float _15001;
                                for (; _14992 < _15273; _14995 = _15001, _14992++)
                                {
                                    _15001 = _14995;
                                    for (int _14998 = 0; _14998 < _15273; )
                                    {
                                        _15001 += ((_9682[_14998].x * _9682[_14992].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9730 + float2(_9683[_14998].x, _9683[_14992].y)), _9533.xy, _9533.zw), _9094).xy, _9094));
                                        _14998++;
                                        continue;
                                    }
                                }
                                _15002 = _14995 * (_9734 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _15006 = _15002;
                            break;
                        } while(false);
                        _15024 = _15006;
                        break;
                    } while(false);
                    _15103 = _8839 * _15024;
                }
                else
                {
                    _15103 = _8839;
                }
                float _4326 = dot(_13431, _8808);
                _4355 = _14920 + (((_14231 * fast::max(_4326, 0.0)) * _15103) + (_15103 * ((powr(fast::max(dot(_13431, fast::normalize(_8808 + _4072)), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4326))));
            }
            _14918 = _14920;
        }
        else
        {
            _14918 = _14919;
        }
        _14917 = _14918;
    }
    else
    {
        float4 _14073;
        if (_3749)
        {
            float4 _14057;
            if (_13164.x > 0.0)
            {
                _14057 = _4164.sample(_2326, _13183, gradient2d(_13202.xy, _13202.zw)) * _13164.x;
            }
            else
            {
                _14057 = float4(0.0);
            }
            float4 _14071;
            if (_13164.y > 0.0)
            {
                _14071 = _14057 + (_4164.sample(_2326, _13227, gradient2d(_13247.xy, _13247.zw)) * _13164.y);
            }
            else
            {
                _14071 = _14057;
            }
            float4 _14072;
            if (_13164.z > 0.0)
            {
                _14072 = _14071 + (_4164.sample(_2326, _13274, gradient2d(_13296.xy, _13296.zw)) * _13164.z);
            }
            else
            {
                _14072 = _14071;
            }
            _14073 = _14072;
        }
        else
        {
            _14073 = _4164.sample(_2326, _3745);
        }
        float _4378 = fast::clamp(_2675._m4.x * _14073.z, 0.0, 1.0);
        float _4386 = fast::clamp(_2675._m4.y * _14073.y, 0.04500000178813934326171875, 1.0);
        float _14222;
        float _14240;
        if (_14090 > 0.0)
        {
            _14240 = mix(_4378, _14164.y, _14090);
            _14222 = mix(_4386, fast::max(_14164.x, 0.04500000178813934326171875), _14090);
        }
        else
        {
            _14240 = _4378;
            _14222 = _4386;
        }
        float _4405 = _14222 * _14222;
        float3 _4410 = _14231 * (1.0 - _14240);
        float3 _4416 = mix(float3(0.039999999105930328369140625), _14231, float3(_14240));
        bool _4420 = _13316 > 0.0;
        float3 _14267;
        if (_4420)
        {
            float3 _4425 = dfdx(in.m_3365);
            float3 _4427 = dfdy(in.m_3365);
            float3 _4428 = cross(_4425, _4427);
            float3 _14268;
            if (dot(_4428, _4428) > 9.9999996826552253889678874634872e-21)
            {
                _14268 = fast::normalize((fast::normalize(_4428) * ((dot(_4428, _4072) < 0.0) ? (-1.0) : 1.0)) + (_13431 - _3836));
            }
            else
            {
                _14268 = _13431;
            }
            _14267 = _14268;
        }
        else
        {
            _14267 = _13431;
        }
        float _4454 = fast::max(dot(_14267, _4072), 9.9999997473787516355514526367188e-05);
        float _4463 = dot(_14267, _4065);
        float _4464 = fast::clamp(_4463, 0.0, 1.0);
        float _4469 = fast::clamp(dot(_14267, _4077), 0.0, 1.0);
        float _4474 = fast::clamp(dot(_4072, _4077), 0.0, 1.0);
        float _14271;
        float _14272;
        if (_4420)
        {
            _14272 = fast::max(_4454, 0.5);
            _14271 = fast::max(_4474, 0.5);
        }
        else
        {
            _14272 = _4454;
            _14271 = _4474;
        }
        float3 _9927 = float3(1.0) - _4416;
        float3 _9930 = _4416 + (_9927 * powr(1.0 - _14271, 5.0));
        float _9937 = _4405 * _4405;
        float _9942 = _9937 - 1.0;
        float _9944 = ((_4469 * _4469) * _9942) + 1.0;
        float _9964 = 1.0 - _9937;
        float _9968 = sqrt(((_14272 * _14272) * _9964) + _9937);
        float3 _4520 = (((((float3(1.0) - _9930) * _4410) * fast::clamp(dot(_13431, _4065), 0.0, 1.0)) + (((_9930 * ((_9937 / ((3.1415927410125732421875 * _9944) * _9944)) * (0.5 / fast::max((_4464 * _9968) + (_14272 * sqrt(((_4464 * _4464) * _9964) + _9937)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4464)) * _4127) * _14283;
        float3 _14400;
        if (_4420)
        {
            _14400 = _4520 + (((((_4410 * _4127) * _14283) * _13316) * fast::clamp(-_4463, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4072, _4065), 0.0, 1.0), 3.0))));
        }
        else
        {
            _14400 = _4520;
        }
        float3 _14322;
        float2 _14346;
        float3 _14358;
        if (_296._m29.x > 0.5)
        {
            float4 _10001 = _2430.sample(_2432, (((float2(_14272, _14222) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _10060 = (_296._m29.z * _13431.x) - (_296._m29.w * _13431.z);
            float _10073 = (_296._m29.w * _13431.x) + (_296._m29.z * _13431.z);
            float _10091 = 1.09254801273345947265625 * _10060;
            spvUnsafeArray<float, 9> _12615 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13431.y, 0.48860299587249755859375 * _10073, 0.48860299587249755859375 * _10060, _10091 * _13431.y, (1.09254801273345947265625 * _13431.y) * _10073, 0.3153919875621795654296875 * (((3.0 * _10073) * _10073) - 1.0), _10091 * _10073, 0.546274006366729736328125 * ((_10060 * _10060) - (_13431.y * _13431.y)) });
            spvUnsafeArray<float, 9> _10005 = _12615;
            float3 _14304;
            _14304 = float3(0.0);
            for (int _14303 = 0; _14303 < 9; )
            {
                _14304 += (_2324.read(uint2((int2(496, 256) + int2(_14303, 0))), 0).xyz * _10005[_14303]);
                _14303++;
                continue;
            }
            float3 _4572 = reflect(-_4072, _14267);
            float _10186 = _4572.x;
            float _10191 = _4572.z;
            float2 _10223 = float2((precise::atan2((_296._m29.z * _10186) - (_296._m29.w * _10191), -((_296._m29.w * _10186) + (_296._m29.z * _10191))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4572.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _10155 = _14222 * 5.0;
            int _10158 = min(int(_10155), 4);
            float2 _10244 = (_10223 * float2(_2386[_10158].zw)) - float2(0.5);
            float2 _10246 = floor(_10244);
            float2 _10249 = _10244 - _10246;
            int _10252 = int(_10246.x);
            int _10255 = int(_10246.y);
            int _14307;
            if (_10252 < 0)
            {
                _14307 = _10252 + _2386[_10158].z;
            }
            else
            {
                _14307 = _10252;
            }
            int _14308;
            if (_14307 >= _2386[_10158].z)
            {
                _14308 = _14307 - _2386[_10158].z;
            }
            else
            {
                _14308 = _14307;
            }
            int _10275 = _14308 + 1;
            int _15274 = (_10275 == _2386[_10158].z) ? 0 : _10275;
            int _10290 = min((_10255 + 1), (_2386[_10158].w - 1));
            int _10292 = max(_10255, 0);
            float3 _10345 = float3(_10249.x);
            int _10165 = _10158 + 1;
            float2 _10377 = (_10223 * float2(_2386[_10165].zw)) - float2(0.5);
            float2 _10379 = floor(_10377);
            float2 _10382 = _10377 - _10379;
            int _10385 = int(_10379.x);
            int _10388 = int(_10379.y);
            int _14314;
            if (_10385 < 0)
            {
                _14314 = _10385 + _2386[_10165].z;
            }
            else
            {
                _14314 = _10385;
            }
            int _14315;
            if (_14314 >= _2386[_10165].z)
            {
                _14315 = _14314 - _2386[_10165].z;
            }
            else
            {
                _14315 = _14314;
            }
            int _10408 = _14315 + 1;
            int _15275 = (_10408 == _2386[_10165].z) ? 0 : _10408;
            int _10423 = min((_10388 + 1), (_2386[_10165].w - 1));
            int _10425 = max(_10388, 0);
            float3 _10478 = float3(_10382.x);
            float3 _10180 = mix(mix(mix(_2324.read(uint2((_2386[_10158].xy + int2(_14308, _10292))), 0).xyz, _2324.read(uint2((_2386[_10158].xy + int2(_15274, _10292))), 0).xyz, _10345), mix(_2324.read(uint2((_2386[_10158].xy + int2(_14308, _10290))), 0).xyz, _2324.read(uint2((_2386[_10158].xy + int2(_15274, _10290))), 0).xyz, _10345), float3(_10249.y)), mix(mix(_2324.read(uint2((_2386[_10165].xy + int2(_14315, _10425))), 0).xyz, _2324.read(uint2((_2386[_10165].xy + int2(_15275, _10425))), 0).xyz, _10478), mix(_2324.read(uint2((_2386[_10165].xy + int2(_14315, _10423))), 0).xyz, _2324.read(uint2((_2386[_10165].xy + int2(_15275, _10423))), 0).xyz, _10478), float3(_10382.y)), float3(_10155 - float(_10158))) * _296._m29.y;
            _14358 = fast::max(_14304, float3(0.0)) * _296._m29.y;
            _14346 = _10001.xy;
            _14322 = _10180;
        }
        else
        {
            float4 _10496 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14222) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10498 = _10496.x;
            float3 _10533 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13431.y * 0.5) + 0.5)) * _296._m8.w;
            _14358 = _10533;
            _14346 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10498 * _10498, exp2((-9.27999973297119140625) * _14272)) * _10498) + _10496.y)) + _10496.zw;
            _14322 = mix(mix(_296._m9.xyz, _296._m8.xyz, float3((reflect(-_4072, _14267).y * 0.5) + 0.5)) * _296._m8.w, _10533, float3(_14222));
        }
        bool _4604;
        if (_4131)
        {
            _4604 = _296._m33.z > 0.5;
        }
        else
        {
            _4604 = _4131;
        }
        float3 _14367;
        if (_4604)
        {
            float3 _14343;
            do
            {
                float _10612 = ((_296._m32.x * (1.0 - smoothstep(_296._m33.x * 0.5, _296._m33.x, abs(dot(_296._m31.xyz, in.m_3365) - _296._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4083, _296._m31.xyz))) * (1.0 - smoothstep(_296._m32.y * 0.5, _296._m32.y, _14222));
                if (_10612 <= 0.0)
                {
                    _14343 = _14322;
                    break;
                }
                float4 _10637 = _296._m30 * float4(in.m_3365 + ((_13431 - (_296._m31.xyz * dot(_13431, _296._m31.xyz))) * _296._m32.w), 1.0);
                float2 _10650 = ((float2(_10637.x, -_10637.y) / float2(_10637.w)) * 0.5) + float2(0.5);
                float _10654 = _296._m32.z * _14222;
                float3 _14341;
                float _14342;
                _14342 = 0.0;
                _14341 = float3(0.0);
                for (int _14340 = 0; _14340 < 12; )
                {
                    float _10661 = float(_14340);
                    float _10669 = _10661 * 2.3999631404876708984375;
                    float2 _10681 = _10650 + (float2(cos(_10669) * _296._m33.y, sin(_10669)) * (sqrt((_10661 + 0.5) * 0.083333335816860198974609375) * _10654));
                    float2 _10686 = fast::min(_10681, float2(1.0) - _10681);
                    float _10692 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10686.x, _10686.y));
                    float4 _10700 = _3678.sample(_2326, fast::clamp(_10681, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10702 = _10700.xyz;
                    _14342 += (_10700.w * _10692);
                    _14341 += ((_10702 / (float3(1.0) - fast::min(_10702, float3(0.99500000476837158203125)))) * _10692);
                    _14340++;
                    continue;
                }
                _14343 = mix(_14322, (_14341 * float3(0.083333335816860198974609375)) + (_14322 * (1.0 - (_14342 * 0.083333335816860198974609375))), float3(_10612));
                break;
            } while(false);
            _14367 = _14343;
        }
        else
        {
            _14367 = _14322;
        }
        float3 _4624 = (_4416 * _14346.x) + float3(_14346.y);
        float3 _4629 = (float3(1.0) - _4624) * _4410;
        float3 _4640 = _14400 + (((_4629 * _14358) + (_4624 * _14367)) * _14386);
        bool _14445;
        float2 _14446;
        float3 _14453;
        float3 _14460;
        float _14468;
        float3 _14477;
        float3 _14486;
        float _14496;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14496 = 1.0;
                _14486 = float3(0.0, 1.0, 0.0);
                _14477 = float3(0.0);
                _14468 = 1.0;
                _14460 = float3(0.0);
                _14453 = float3(0.0);
                _14446 = float2(0.0);
                _14445 = false;
                break;
            }
            int _10789 = int(_296._m35.x);
            int _10792 = int(_296._m35.y);
            int _10795 = _10789 * _10792;
            int _11052 = int(_296._m35.w + 0.5);
            float _10805 = float(1 << int(_296._m35.z));
            float2 _10807 = float2(int2(gl_FragCoord.xy)) / float2(_10805);
            int2 _10810 = int2(floor(_10807));
            float2 _10814 = _10807 - float2(_10810);
            float _10820 = length(_4071);
            float _10825 = fwidth(_10820);
            float _10833 = ((0.00999999977648258209228515625 * _10820) + 0.00999999977648258209228515625) + ((1.5 * _10825) * _10805);
            float _14404;
            float _14405;
            float3 _14406;
            float3 _14408;
            float _14411;
            float2 _14413;
            float3 _14415;
            float3 _14420;
            _14420 = float3(0.0);
            _14415 = float3(0.0);
            _14413 = float2(0.0);
            _14411 = 0.0;
            _14408 = float3(0.0);
            _14406 = float3(0.0);
            _14405 = 0.0;
            _14404 = 0.0;
            float _15161;
            float _15166;
            float3 _15171;
            float3 _15175;
            float _15178;
            float2 _15181;
            float3 _15183;
            float3 _15185;
            for (int _14403 = 0; _14403 < 4; _14420 = _15185, _14415 = _15183, _14413 = _15181, _14411 = _15178, _14408 = _15175, _14406 = _15171, _14405 = _15166, _14404 = _15161, _14403++)
            {
                int2 _10843 = int2(_14403 & 1, _14403 >> 1);
                int2 _10852 = min((_10810 + _10843), int2(_10789 - 1, _10792 - 1));
                int _10859 = (_10852.y * _10789) + _10852.x;
                if (abs(as_type<float>(_1683._m0[_10859] & 4294967040u) - _10820) > _10833)
                {
                    _15185 = _14420;
                    _15183 = _14415;
                    _15181 = _14413;
                    _15178 = _14411;
                    _15175 = _14408;
                    _15171 = _14406;
                    _15166 = _14405;
                    _15161 = _14404;
                    continue;
                }
                float2 _10878 = mix(float2(1.0) - _10814, _10814, float2(_10843));
                float _10884 = fast::max(_10878.x * _10878.y, 0.00999999977648258209228515625);
                float3 _15174;
                if ((_11052 & 1) != 0)
                {
                    float2 _10905 = unpack_snorm2x16_to_float(_1683._m0[_10795 + _10859]);
                    float _11058 = _10905.x;
                    float _11062 = _10905.y;
                    float _11064 = (1.0 - abs(_11058)) - abs(_11062);
                    float3 _11067 = float3(_11058, _11062, _11064);
                    float3 _14425;
                    if (_11064 < 0.0)
                    {
                        float2 _11086 = (float2(1.0) - abs(_11067.yx)) * float2((_11058 >= 0.0) ? 1.0 : (-1.0), (_11062 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13056 = _11067;
                        _13056.x = _11086.x;
                        _13056.y = _11086.y;
                        _14425 = _13056;
                    }
                    else
                    {
                        _14425 = _11067;
                    }
                    _15174 = _14406 + (fast::normalize(_14425) * _10884);
                }
                else
                {
                    _15174 = _14406;
                }
                float3 _15177;
                float _15180;
                if ((_11052 & 2) != 0)
                {
                    int _10919 = (2 * _10795) + _10859;
                    _15180 = _14411 + (_10884 * as_type<float>(_1683._m0[(3 * _10795) + _10859]));
                    _15177 = _14408 + ((float3(float(_1683._m0[_10919] & 511u), float((_1683._m0[_10919] >> uint(9)) & 511u), float((_1683._m0[_10919] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10919] >> uint(27)) - 24))) * _10884);
                }
                else
                {
                    _15180 = _14411;
                    _15177 = _14408;
                }
                float2 _15182;
                float3 _15184;
                float3 _15186;
                if ((_11052 & 4) != 0)
                {
                    float2 _10948 = float2(as_type<half2>(_1683._m0[(5 * _10795) + _10859]));
                    int _10956 = (4 * _10795) + _10859;
                    int _10970 = (6 * _10795) + _10859;
                    _15186 = _14420 + ((float3(float(_1683._m0[_10970] & 511u), float((_1683._m0[_10970] >> uint(9)) & 511u), float((_1683._m0[_10970] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10970] >> uint(27)) - 24))) * (_10884 * _10948.y));
                    _15184 = _14415 + ((float3(float(_1683._m0[_10956] & 511u), float((_1683._m0[_10956] >> uint(9)) & 511u), float((_1683._m0[_10956] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10956] >> uint(27)) - 24))) * (_10884 * _10948.x));
                    _15182 = _14413 + (_10948 * _10884);
                }
                else
                {
                    _15186 = _14420;
                    _15184 = _14415;
                    _15182 = _14413;
                }
                _15185 = _15186;
                _15183 = _15184;
                _15181 = _15182;
                _15178 = _15180;
                _15175 = _15177;
                _15171 = _15174;
                _15166 = _14405 + (_10884 * float(_1683._m0[_10859] & 255u));
                _15161 = _14404 + _10884;
            }
            if (_14404 < 9.9999997473787516355514526367188e-05)
            {
                _14496 = 1.0;
                _14486 = float3(0.0, 1.0, 0.0);
                _14477 = float3(0.0);
                _14468 = 1.0;
                _14460 = float3(0.0);
                _14453 = float3(0.0);
                _14446 = float2(0.0);
                _14445 = false;
                break;
            }
            float3 _14495;
            if (dot(_14406, _14406) > 9.9999999392252902907785028219223e-09)
            {
                _14495 = fast::normalize(_14406);
            }
            else
            {
                _14495 = float3(0.0, 1.0, 0.0);
            }
            float3 _14416;
            if (_14413.x > 9.9999997473787516355514526367188e-06)
            {
                _14416 = _14415 / float3(_14413.x);
            }
            else
            {
                _14416 = float3(0.0);
            }
            float3 _14421;
            if (_14413.y > 9.9999997473787516355514526367188e-06)
            {
                _14421 = _14420 / float3(_14413.y);
            }
            else
            {
                _14421 = float3(0.0);
            }
            _14496 = _14405 / (255.0 * _14404);
            _14486 = _14495;
            _14477 = _14408 / float3(_14404);
            _14468 = _14411 / _14404;
            _14460 = _14416;
            _14453 = _14421;
            _14446 = _14413 / float2(_14404);
            _14445 = true;
            break;
        } while(false);
        float3 _14726;
        if (_14445)
        {
            bool _11180;
            int _11217;
            float3 _14507;
            do
            {
                _11217 = int(_296._m35.w + 0.5);
                _11180 = (_11217 & 1) != 0;
                float3 _14506;
                if (_11180)
                {
                    _14506 = fast::max(float3(_14496), ((((((_4410 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14496) + ((_4410 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14496) + ((_4410 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14496);
                }
                else
                {
                    _14506 = float3(1.0);
                }
                float3 _11191 = _14358 * _14506;
                if ((_11217 & 2) == 0)
                {
                    _14507 = _11191;
                    break;
                }
                _14507 = mix(_11191, _14477 + (_11191 * _14468), float3(_296._m36.y));
                break;
            } while(false);
            float3 _14547;
            do
            {
                float3 _14546;
                if (_11180)
                {
                    float _11271 = sqrt(fast::clamp(1.0 - _14496, 0.0, 1.0));
                    _14546 = _14367 * smoothstep((_11271 - 0.20000000298023223876953125) - _14222, _11271, dot(_14486, reflect(-_4072, _14267)));
                }
                else
                {
                    _14546 = _14367;
                }
                if ((_11217 & 4) == 0)
                {
                    _14547 = _14546;
                    break;
                }
                float _11293 = fast::max(_296._m36.w, 0.00999999977648258209228515625);
                float _11298 = fast::clamp(_14222 / (0.5 * _11293), 0.0, 1.0);
                _14547 = mix(_14546, mix(_14460, _14453, float3(_11298)), float3(fast::clamp((mix(_14446.x, _14446.y, _11298) * (1.0 - smoothstep(0.60000002384185791015625 * _11293, _11293, _14222))) * _296._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _14726 = _4640 + (((_4629 * (_14507 - _14358)) + (_4624 * (_14547 - _14367))) * _14386);
        }
        else
        {
            _14726 = _4640;
        }
        float3 _14921;
        if (_296._m13.w > 0.5)
        {
            float2 _11363 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _11391 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _11363.y) * _296._m13.x) + _11363.x);
            uint _11393 = _11391 >> uint(2);
            uint _11395 = _11391 & 3u;
            uint _11399 = _3493._m0[_11393][_11395] & 65535u;
            uint _11401 = _3493._m0[_11393][_11395] >> uint(16);
            float3 _14725;
            _14725 = _14726;
            float3 _4791;
            spvUnsafeArray<float2, 3> _11965;
            spvUnsafeArray<float2, 3> _11966;
            spvUnsafeArray<float2, 3> _12328;
            spvUnsafeArray<float2, 3> _12329;
            for (uint _14576 = _11399; _14576 < (_11399 + _11401); _14725 = _4791, _14576++)
            {
                uint _11407 = _14576 / 3u;
                uint _11420 = (_3514._m0[_11407 >> uint(2)][_11407 & 3u] >> ((_14576 - (_11407 * 3u)) * 10u)) & 1023u;
                float3 _11437 = _3358._m0[_11420].xyz - in.m_3365;
                float _11440 = dot(_11437, _11437);
                float _11444 = _11440 * _3358._m0[_11420].w;
                float _11449 = fast::clamp(1.0 - (_11444 * _11444), 0.0, 1.0);
                float3 _11454 = _11437 * rsqrt(fast::max(_11440, 9.9999999392252902907785028219223e-09));
                float _11472 = fast::clamp((dot(-_11454, _3400._m0[_11420].xyz) * _3392._m0[_11420].w) + _3400._m0[_11420].w, 0.0, 1.0);
                float3 _11485 = _3392._m0[_11420].xyz * ((((_11449 * _11449) * _11472) * _11472) / fast::max(_11440, 9.9999997473787516355514526367188e-05));
                float3 _14723;
                if (_4088)
                {
                    float _14613;
                    do
                    {
                        uint _11523 = uint(_296._m21.z);
                        if (_11420 < _11523)
                        {
                            float _11545 = _296._m26[_11420].z * fast::max((_296._m15[_11420] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _11569 = _296._m15[_11420] * float4((in.m_3365 + (_4083 * (_11545 * _296._m25.x))) + (_11454 * (_11545 * _296._m25.y)), 1.0);
                            float _11571 = _11569.w;
                            if (_11571 <= 0.0)
                            {
                                _14613 = 1.0;
                                break;
                            }
                            float3 _11580 = _11569.xyz / float3(_11571);
                            float _11582 = _11580.x;
                            bool _11583 = _11582 < 0.0;
                            bool _11590;
                            if (!_11583)
                            {
                                _11590 = _11582 > 1.0;
                            }
                            else
                            {
                                _11590 = _11583;
                            }
                            bool _11597;
                            if (!_11590)
                            {
                                _11597 = _11580.y < 0.0;
                            }
                            else
                            {
                                _11597 = _11590;
                            }
                            bool _11604;
                            if (!_11597)
                            {
                                _11604 = _11580.y > 1.0;
                            }
                            else
                            {
                                _11604 = _11597;
                            }
                            bool _11611;
                            if (!_11604)
                            {
                                _11611 = _11580.z > 1.0;
                            }
                            else
                            {
                                _11611 = _11604;
                            }
                            if (_11611)
                            {
                                _14613 = 1.0;
                                break;
                            }
                            float _11617 = _11580.z;
                            float2 _11790 = _296._m26[_11420].xy + (_11580.xy * _296._m23.zw);
                            float2 _11803 = _296._m22.xy * 0.5;
                            float4 _11816 = float4(_296._m26[_11420].xy + _11803, (_296._m26[_11420].xy + _296._m23.zw) - _11803);
                            float _14611;
                            do
                            {
                                int _11833 = int(_296._m25.z);
                                if (_11833 > 0)
                                {
                                    float2 _11867 = _296._m22.xy * _296._m25.w;
                                    float _11869 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11877 = 1.0 / float(_11833);
                                    float _14609;
                                    float _14610;
                                    float2 _14612;
                                    _14612 = float2(cos(_11869), sin(_11869));
                                    _14610 = 0.0;
                                    _14609 = 0.0;
                                    for (int _14608 = 0; _14608 < _11833; )
                                    {
                                        float _11888 = (float(_14608) + 0.5) * _11877;
                                        float2 _11892 = _14612 * sqrt(_11888);
                                        float _11895 = 1.0 - (0.5 * _11888);
                                        _14612 = float2((_14612.x * (-0.7373688220977783203125)) - (_14612.y * 0.675490319728851318359375), (_14612.x * 0.675490319728851318359375) + (_14612.y * (-0.7373688220977783203125)));
                                        _14610 += _11895;
                                        _14609 += (_11895 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_11790 + (_11892 * _11867), _11816.xy, _11816.zw), _11617).xy, _11617));
                                        _14608++;
                                        continue;
                                    }
                                    _14611 = _14609 / _14610;
                                    break;
                                }
                                float _14607;
                                do
                                {
                                    int _11981 = int(_296._m22.z);
                                    if (_11981 <= 0)
                                    {
                                        float2 _11991 = fast::clamp(_11790, _11816.xy, _11816.zw);
                                        _14607 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_11991, _11617).xy, _11617);
                                        break;
                                    }
                                    float2 _12004 = (_11790 / _296._m22.xy) + float2(0.5);
                                    float2 _12005 = floor(_12004);
                                    float2 _12010 = _12004 - _12005;
                                    float2 _12013 = _12005 - float2(0.5);
                                    bool _12017 = _11981 == 1;
                                    if (_12017)
                                    {
                                        float2 _12020 = _12010 * 2.0;
                                        _11965[0] = float2(3.0) - _12020;
                                        _11965[1] = float2(1.0) + _12020;
                                        _11966[0] = ((float2(2.0) - _12010) / _11965[0]) - float2(1.0);
                                        _11966[1] = (_12010 / _11965[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12047 = _12010 * 3.0;
                                        _11965[0] = float2(4.0) - _12047;
                                        _11965[1] = float2(7.0);
                                        _11965[2] = float2(1.0) + _12047;
                                        _11966[0] = ((float2(3.0) - (_12010 * 2.0)) / _11965[0]) - float2(2.0);
                                        _11966[1] = (float2(3.0) + _12010) / _11965[1];
                                        _11966[2] = (_12010 / _11965[2]) + float2(2.0);
                                    }
                                    int _15277 = _12017 ? 2 : 3;
                                    int _14597;
                                    float _14600;
                                    _14600 = 0.0;
                                    _14597 = 0;
                                    float _14606;
                                    for (; _14597 < _15277; _14600 = _14606, _14597++)
                                    {
                                        _14606 = _14600;
                                        for (int _14603 = 0; _14603 < _15277; )
                                        {
                                            _14606 += ((_11965[_14603].x * _11965[_14597].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12013 + float2(_11966[_14603].x, _11966[_14597].y)), _11816.xy, _11816.zw), _11617).xy, _11617));
                                            _14603++;
                                            continue;
                                        }
                                    }
                                    _14607 = _14600 * (_12017 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14611 = _14607;
                                break;
                            } while(false);
                            _14613 = _14611;
                            break;
                        }
                        uint _11629 = _11420 - _11523;
                        if (_11629 >= uint(_296._m21.w))
                        {
                            _14613 = 1.0;
                            break;
                        }
                        float _11650 = _296._m27[_11629].w * length(in.m_3365 - _296._m27[_11629].xyz);
                        float3 _11668 = ((in.m_3365 + (_4083 * (_11650 * _296._m25.x))) + (_11454 * (_11650 * _296._m25.y))) - _296._m27[_11629].xyz;
                        float3 _11670 = abs(_11668);
                        float _11672 = _11670.x;
                        float _11674 = _11670.y;
                        bool _11675 = _11672 >= _11674;
                        bool _11683;
                        if (_11675)
                        {
                            _11683 = _11672 >= _11670.z;
                        }
                        else
                        {
                            _11683 = _11675;
                        }
                        float _14577;
                        int _14579;
                        if (_11683)
                        {
                            _14579 = (_11668.x > 0.0) ? 0 : 1;
                            _14577 = _11672;
                        }
                        else
                        {
                            float _11695 = _11670.z;
                            bool _11696 = _11674 >= _11695;
                            int _14580;
                            if (_11696)
                            {
                                _14580 = (_11668.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14580 = (_11668.z > 0.0) ? 4 : 5;
                            }
                            _14579 = _14580;
                            _14577 = _11696 ? _11674 : _11695;
                        }
                        if (_14577 <= 0.0)
                        {
                            _14613 = 1.0;
                            break;
                        }
                        float2 _11733 = float2(dot(_11668, _1217[_14579]), dot(_11668, _1226[_14579])) / float2(_14577 * _296._m24.z);
                        float _11740 = _296._m28[_11629].z + (_296._m28[_11629].w / _14577);
                        if (_11740 > 1.0)
                        {
                            _14613 = 1.0;
                            break;
                        }
                        float2 _11758 = _296._m28[_11629].xy + (float2(float(spvSMod(_14579, 3)), float(_14579 / 3)) * _296._m24.xy);
                        float2 _12153 = _11758 + (float2(0.5 + (0.5 * _11733.x), 0.5 - (0.5 * _11733.y)) * _296._m24.xy);
                        float2 _12166 = _296._m22.xy * 0.5;
                        float4 _12179 = float4(_11758 + _12166, (_11758 + _296._m24.xy) - _12166);
                        float _14595;
                        do
                        {
                            int _12196 = int(_296._m25.z);
                            if (_12196 > 0)
                            {
                                float2 _12230 = _296._m22.xy * _296._m25.w;
                                float _12232 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12240 = 1.0 / float(_12196);
                                float _14593;
                                float _14594;
                                float2 _14596;
                                _14596 = float2(cos(_12232), sin(_12232));
                                _14594 = 0.0;
                                _14593 = 0.0;
                                for (int _14592 = 0; _14592 < _12196; )
                                {
                                    float _12251 = (float(_14592) + 0.5) * _12240;
                                    float2 _12255 = _14596 * sqrt(_12251);
                                    float _12258 = 1.0 - (0.5 * _12251);
                                    _14596 = float2((_14596.x * (-0.7373688220977783203125)) - (_14596.y * 0.675490319728851318359375), (_14596.x * 0.675490319728851318359375) + (_14596.y * (-0.7373688220977783203125)));
                                    _14594 += _12258;
                                    _14593 += (_12258 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12153 + (_12255 * _12230), _12179.xy, _12179.zw), _11740).xy, _11740));
                                    _14592++;
                                    continue;
                                }
                                _14595 = _14593 / _14594;
                                break;
                            }
                            float _14591;
                            do
                            {
                                int _12344 = int(_296._m22.z);
                                if (_12344 <= 0)
                                {
                                    _14591 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12153, _12179.xy, _12179.zw), _11740).xy, _11740);
                                    break;
                                }
                                float2 _12367 = (_12153 / _296._m22.xy) + float2(0.5);
                                float2 _12368 = floor(_12367);
                                float2 _12373 = _12367 - _12368;
                                float2 _12376 = _12368 - float2(0.5);
                                bool _12380 = _12344 == 1;
                                if (_12380)
                                {
                                    float2 _12383 = _12373 * 2.0;
                                    _12328[0] = float2(3.0) - _12383;
                                    _12328[1] = float2(1.0) + _12383;
                                    _12329[0] = ((float2(2.0) - _12373) / _12328[0]) - float2(1.0);
                                    _12329[1] = (_12373 / _12328[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12410 = _12373 * 3.0;
                                    _12328[0] = float2(4.0) - _12410;
                                    _12328[1] = float2(7.0);
                                    _12328[2] = float2(1.0) + _12410;
                                    _12329[0] = ((float2(3.0) - (_12373 * 2.0)) / _12328[0]) - float2(2.0);
                                    _12329[1] = (float2(3.0) + _12373) / _12328[1];
                                    _12329[2] = (_12373 / _12328[2]) + float2(2.0);
                                }
                                int _15280 = _12380 ? 2 : 3;
                                int _14581;
                                float _14584;
                                _14584 = 0.0;
                                _14581 = 0;
                                float _14590;
                                for (; _14581 < _15280; _14584 = _14590, _14581++)
                                {
                                    _14590 = _14584;
                                    for (int _14587 = 0; _14587 < _15280; )
                                    {
                                        _14590 += ((_12328[_14587].x * _12328[_14581].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12376 + float2(_12329[_14587].x, _12329[_14581].y)), _12179.xy, _12179.zw), _11740).xy, _11740));
                                        _14587++;
                                        continue;
                                    }
                                }
                                _14591 = _14584 * (_12380 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14595 = _14591;
                            break;
                        } while(false);
                        _14613 = _14595;
                        break;
                    } while(false);
                    _14723 = _11485 * _14613;
                }
                else
                {
                    _14723 = _11485;
                }
                float3 _4743 = fast::normalize(_11454 + _4072);
                float _4748 = fast::clamp(dot(_13431, _11454), 0.0, 1.0);
                float _4753 = fast::clamp(dot(_13431, _4743), 0.0, 1.0);
                float3 _12515 = _4416 + (_9927 * powr(1.0 - fast::clamp(dot(_4072, _4743), 0.0, 1.0), 5.0));
                float _12529 = ((_4753 * _4753) * _9942) + 1.0;
                _4791 = _14725 + (((((float3(1.0) - _12515) * _4410) + ((_12515 * ((_9937 / ((3.1415927410125732421875 * _12529) * _12529)) * (0.5 / fast::max((_4748 * _9968) + (_14272 * sqrt(((_4748 * _4748) * _9964) + _9937)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4748) * _14723);
            }
            _14921 = _14725;
        }
        else
        {
            _14921 = _14726;
        }
        _14917 = _14921;
    }
    float4 _4808 = _4803.sample(_2326, _3745);
    float _4826 = -length(_4071);
    float _14985;
    if (_296._m9.w != 0.0)
    {
        float _4850 = _296._m9.w * (in.m_3365 - _296._m6.xyz).y;
        float _14982;
        if (abs(_4850) < 9.9999997473787516355514526367188e-05)
        {
            _14982 = 1.0 - (0.5 * _4850);
        }
        else
        {
            _14982 = (1.0 - exp(fast::min(-_4850, 60.0))) / _4850;
        }
        _14985 = 1.0 - exp((_4826 * (_296._m7.w * exp(fast::min((-_296._m9.w) * (_296._m6.y - _296._m6.w), 30.0)))) * _14982);
    }
    else
    {
        _14985 = 1.0 - exp(_4826 * _296._m7.w);
    }
    float3 _4901 = mix(mix(_14917, _14231, float3(_2675._m1.y)) + ((_2675._m5.xyz * _4808.xyz) * (float3(1.0) + in.m_4085.yzw)), _296._m7.xyz, float3(_14985));
    float3 _14986;
    if (_296._m33.w > 0.5)
    {
        _14986 = _4901 / (float3(1.0) + _4901);
    }
    else
    {
        _14986 = _4901;
    }
    out.m_4913 = float4(_14986, (in.m_3764.w * _2675._m0.w) * _13126.w);
    float2 _14987;
    do
    {
        if (in.m_4923.w <= 0.0)
        {
            _14987 = float2(0.0);
            break;
        }
        _14987 = ((in.m_4923.xy / float2(in.m_4923.w)) - (in.m_4922.xy / float2(in.m_4922.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4921 = _14987;
    return out;
}

