// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: b4e4bb21da95d9f9
// glsl-fnv1a64: 627f5b11fb0fb02b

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

constant float3 _13171 = {};
constant float2 _13209 = {};
constant float4 _13224 = {};

constant spvUnsafeArray<float3, 4> _900 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1217 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1226 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2386 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4926 [[color(0)]];
    float2 m_4934 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3365 [[user(locn0)]];
    float3 m_2744 [[user(locn1)]];
    float2 m_3731 [[user(locn2)]];
    float4 m_3764 [[user(locn3)]];
    float3 m_2778 [[user(locn4)]];
    float4 m_4098 [[user(locn5)]];
    float4 m_4935 [[user(locn6)]];
    float4 m_4936 [[user(locn7)]];
    float4 m_2749 [[user(locn8)]];
    float3 m_2884 [[user(locn11)]];
    float3 m_2886 [[user(locn12)]];
    float3 m_2888 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2673& _2675 [[buffer(2)]], constant _3356& _3358 [[buffer(3)]], constant _3390& _3392 [[buffer(4)]], constant _3398& _3400 [[buffer(5)]], constant _3491& _3493 [[buffer(6)]], constant _3512& _3514 [[buffer(7)]], constant _294& _296 [[buffer(15)]], const device _1419& _1421 [[buffer(22)]], const device _1681& _1683 [[buffer(24)]], texture2d<float> _316 [[texture(0)]], texture2d<float> _3755 [[texture(1)]], texture2d<float> _4177 [[texture(2)]], texture2d<float> _3140 [[texture(3)]], texture2d<float> _3678 [[texture(4)]], texture2d<float> _4816 [[texture(5)]], texture2d<float> _2324 [[texture(6)]], texture2d<float> _2430 [[texture(7)]], sampler _316Smplr [[sampler(0)]], sampler _2326 [[sampler(1)]], sampler _2432 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3745 = float2(dot(_2675._m2.xy, in.m_3731) + _2675._m2.z, dot(_2675._m3.xy, in.m_3731) + _2675._m3.z);
    bool _3749 = _2675._m7.x > 0.0;
    float4 _13140;
    float3 _13158;
    float3 _13178;
    float2 _13197;
    float4 _13216;
    float2 _13241;
    float4 _13261;
    float2 _13288;
    float4 _13310;
    if (_3749)
    {
        float3 _5076 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * fast::normalize(in.m_2744));
        float3 _5082 = fast::max(abs(_5076) - float3(0.5), float3(0.0));
        float3 _5085 = _5082 * _5082;
        float3 _5097 = _5085 / float3(fast::max((_5085.x + _5085.y) + _5085.z, 9.9999999392252902907785028219223e-09));
        float3 _5100 = in.m_2778 * _2675._m7.x;
        float3 _5102 = dfdx(in.m_2778);
        float3 _5104 = _5102 * _2675._m7.x;
        float3 _5106 = dfdy(in.m_2778);
        float3 _5108 = _5106 * _2675._m7.x;
        bool _5167 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float2 _13128;
        if (_5167)
        {
            _13128 = _5100.yz;
        }
        else
        {
            _13128 = float2(_5100.z, -_5100.y);
        }
        float2 _5116 = _13128 + _2675._m7.zw;
        bool _5184 = _2675._m7.y > 1.5;
        float2 _13129;
        if (_5184)
        {
            _13129 = _5100.zx;
        }
        else
        {
            _13129 = _5100.xz;
        }
        float2 _5121 = _13129 + _2675._m7.zw;
        float2 _13130;
        if (_5167)
        {
            _13130 = _5100.yx;
        }
        else
        {
            _13130 = float2(_5100.x, -_5100.y);
        }
        float2 _5126 = _13130 + _2675._m7.zw;
        float2 _13131;
        if (_5167)
        {
            _13131 = _5104.yz;
        }
        else
        {
            _13131 = float2(_5104.z, -_5104.y);
        }
        float2 _13132;
        if (_5167)
        {
            _13132 = _5108.yz;
        }
        else
        {
            _13132 = float2(_5108.z, -_5108.y);
        }
        float4 _5137 = float4(_13131, _13132);
        float2 _13133;
        if (_5184)
        {
            _13133 = _5104.zx;
        }
        else
        {
            _13133 = _5104.xz;
        }
        float2 _13134;
        if (_5184)
        {
            _13134 = _5108.zx;
        }
        else
        {
            _13134 = _5108.xz;
        }
        float4 _5148 = float4(_13133, _13134);
        float2 _13135;
        if (_5167)
        {
            _13135 = _5104.yx;
        }
        else
        {
            _13135 = float2(_5104.x, -_5104.y);
        }
        float2 _13136;
        if (_5167)
        {
            _13136 = _5108.yx;
        }
        else
        {
            _13136 = float2(_5108.x, -_5108.y);
        }
        float4 _5159 = float4(_13135, _13136);
        float _5323 = _5097.x;
        float4 _13137;
        if (_5323 > 0.0)
        {
            _13137 = _3755.sample(_2326, _5116, gradient2d(_5137.xy, _5137.zw)) * _5323;
        }
        else
        {
            _13137 = float4(0.0);
        }
        float _5342 = _5097.y;
        float4 _13138;
        if (_5342 > 0.0)
        {
            _13138 = _13137 + (_3755.sample(_2326, _5121, gradient2d(_5148.xy, _5148.zw)) * _5342);
        }
        else
        {
            _13138 = _13137;
        }
        float _5361 = _5097.z;
        float4 _13139;
        if (_5361 > 0.0)
        {
            _13139 = _13138 + (_3755.sample(_2326, _5126, gradient2d(_5159.xy, _5159.zw)) * _5361);
        }
        else
        {
            _13139 = _13138;
        }
        _13310 = _5159;
        _13288 = _5126;
        _13261 = _5148;
        _13241 = _5121;
        _13216 = _5137;
        _13197 = _5116;
        _13178 = _5097;
        _13158 = _5076;
        _13140 = _13139;
    }
    else
    {
        _13310 = _13224;
        _13288 = _13209;
        _13261 = _13224;
        _13241 = _13209;
        _13216 = _13224;
        _13197 = _13209;
        _13178 = _13171;
        _13158 = _13171;
        _13140 = _3755.sample(_2326, _3745);
    }
    float3 _3773 = (in.m_3764.xyz * _2675._m0.xyz) * _13140.xyz;
    if ((_2675._m0.w * _13140.w) < _2675._m6.x)
    {
        discard_fragment();
    }
    float3 _13143;
    if (_2675._m1.x > 0.5)
    {
        float2 _3807 = floor(in.m_3365.xz * float2(0.5));
        _13143 = _3773 * ((mod(abs(_3807.x + _3807.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _13143 = _3773;
    }
    float3 _13515;
    float _14104;
    float2 _14178;
    if (_2675._m3.w > 0.5)
    {
        float3 _5438;
        float2 _5445;
        float _13141;
        do
        {
            float3 _5409 = float4(_2675._m2.w, _2675._m3.w, 0.0, 0.0).xyy;
            float3 _5412 = floor(_5409 * float3(1.52587890625e-05));
            float3 _5417 = _5409 - (_5412 * 65536.0);
            float3 _5420 = floor(_5417 * float3(0.00390625));
            float3 _5428 = _5417 - (_5420 * 256.0);
            _5438 = (float3(_5428.x, _5420.x, _5412.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5445 = float2(_5428.y, _5420.y) * float2(0.0039215688593685626983642578125);
            float _5448 = _5412.y - 128.0;
            float _5454 = floor(_5448 * 0.03125) * 0.3333333432674407958984375;
            float3 _5460 = fast::normalize(in.m_2744);
            float _5464 = dot(_5460, in.m_2749.xyz);
            float _5476 = (_5464 / fast::max(length(in.m_2749.xyz - (_5460 * _5464)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5476) < (-2.0))
            {
                _13141 = 0.0;
                break;
            }
            float3 _5484 = in.m_2778 * (4.0 * exp2(mod(_5448, 32.0) * 0.3333333432674407958984375));
            float3 _5528 = floor(_5484);
            float3 _5531 = _5484 - _5528;
            float3 _5539 = (_5531 * _5531) * (float3(3.0) - (_5531 * 2.0));
            uint3 _5606 = uint3(int3(_5528));
            uint _5619 = (((_5606.x * 1597334677u) ^ (_5606.y * 3812015801u)) ^ (_5606.z * 2798796415u)) * 1597334677u;
            uint3 _5634 = uint3(int3(_5528 + float3(1.0, 0.0, 0.0)));
            uint _5647 = (((_5634.x * 1597334677u) ^ (_5634.y * 3812015801u)) ^ (_5634.z * 2798796415u)) * 1597334677u;
            float _5548 = _5539.x;
            uint3 _5662 = uint3(int3(_5528 + float3(0.0, 1.0, 0.0)));
            uint _5675 = (((_5662.x * 1597334677u) ^ (_5662.y * 3812015801u)) ^ (_5662.z * 2798796415u)) * 1597334677u;
            uint3 _5690 = uint3(int3(_5528 + float3(1.0, 1.0, 0.0)));
            uint _5703 = (((_5690.x * 1597334677u) ^ (_5690.y * 3812015801u)) ^ (_5690.z * 2798796415u)) * 1597334677u;
            float _5564 = _5539.y;
            uint3 _5718 = uint3(int3(_5528 + float3(0.0, 0.0, 1.0)));
            uint _5731 = (((_5718.x * 1597334677u) ^ (_5718.y * 3812015801u)) ^ (_5718.z * 2798796415u)) * 1597334677u;
            uint3 _5746 = uint3(int3(_5528 + float3(1.0, 0.0, 1.0)));
            uint _5759 = (((_5746.x * 1597334677u) ^ (_5746.y * 3812015801u)) ^ (_5746.z * 2798796415u)) * 1597334677u;
            uint3 _5774 = uint3(int3(_5528 + float3(0.0, 1.0, 1.0)));
            uint _5787 = (((_5774.x * 1597334677u) ^ (_5774.y * 3812015801u)) ^ (_5774.z * 2798796415u)) * 1597334677u;
            uint3 _5802 = uint3(int3(_5528 + float3(1.0)));
            uint _5815 = (((_5802.x * 1597334677u) ^ (_5802.y * 3812015801u)) ^ (_5802.z * 2798796415u)) * 1597334677u;
            float3 _5490 = (_5484 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5841 = floor(_5490);
            float3 _5844 = _5490 - _5841;
            float3 _5852 = (_5844 * _5844) * (float3(3.0) - (_5844 * 2.0));
            uint3 _5919 = uint3(int3(_5841));
            uint _5932 = (((_5919.x * 1597334677u) ^ (_5919.y * 3812015801u)) ^ (_5919.z * 2798796415u)) * 1597334677u;
            uint3 _5947 = uint3(int3(_5841 + float3(1.0, 0.0, 0.0)));
            uint _5960 = (((_5947.x * 1597334677u) ^ (_5947.y * 3812015801u)) ^ (_5947.z * 2798796415u)) * 1597334677u;
            float _5861 = _5852.x;
            uint3 _5975 = uint3(int3(_5841 + float3(0.0, 1.0, 0.0)));
            uint _5988 = (((_5975.x * 1597334677u) ^ (_5975.y * 3812015801u)) ^ (_5975.z * 2798796415u)) * 1597334677u;
            uint3 _6003 = uint3(int3(_5841 + float3(1.0, 1.0, 0.0)));
            uint _6016 = (((_6003.x * 1597334677u) ^ (_6003.y * 3812015801u)) ^ (_6003.z * 2798796415u)) * 1597334677u;
            float _5877 = _5852.y;
            uint3 _6031 = uint3(int3(_5841 + float3(0.0, 0.0, 1.0)));
            uint _6044 = (((_6031.x * 1597334677u) ^ (_6031.y * 3812015801u)) ^ (_6031.z * 2798796415u)) * 1597334677u;
            uint3 _6059 = uint3(int3(_5841 + float3(1.0, 0.0, 1.0)));
            uint _6072 = (((_6059.x * 1597334677u) ^ (_6059.y * 3812015801u)) ^ (_6059.z * 2798796415u)) * 1597334677u;
            uint3 _6087 = uint3(int3(_5841 + float3(0.0, 1.0, 1.0)));
            uint _6100 = (((_6087.x * 1597334677u) ^ (_6087.y * 3812015801u)) ^ (_6087.z * 2798796415u)) * 1597334677u;
            uint3 _6115 = uint3(int3(_5841 + float3(1.0)));
            uint _6128 = (((_6115.x * 1597334677u) ^ (_6115.y * 3812015801u)) ^ (_6115.z * 2798796415u)) * 1597334677u;
            float _5495 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5454);
            float _5499 = ((mix(mix(mix(float((_5619 ^ (_5619 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5647 ^ (_5647 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5548), mix(float((_5675 ^ (_5675 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5703 ^ (_5703 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5548), _5564), mix(mix(float((_5731 ^ (_5731 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5759 ^ (_5759 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5548), mix(float((_5787 ^ (_5787 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5815 ^ (_5815 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5548), _5564), _5539.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5932 ^ (_5932 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5960 ^ (_5960 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5861), mix(float((_5988 ^ (_5988 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6016 ^ (_6016 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5861), _5877), mix(mix(float((_6044 ^ (_6044 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6072 ^ (_6072 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5861), mix(float((_6100 ^ (_6100 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6128 ^ (_6128 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5861), _5877), _5852.z) * 0.3499999940395355224609375)) - 0.5;
            _13141 = smoothstep(-_5495, _5495, (_5476 + (-24.450000762939453125)) + (_5499 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5454)));
            break;
        } while(false);
        _14178 = _5445;
        _14104 = _13141;
        _13515 = mix(_13143, (in.m_3764.xyz * _5438) * mix(float3(1.0), _13140.xyz * 2.0, float3(0.5)), float3(_13141));
    }
    else
    {
        _14178 = float2(0.0);
        _14104 = 0.0;
        _13515 = _13143;
    }
    float3 _3849 = fast::normalize(in.m_2744);
    bool _3853 = _2675._m6.w < (-0.5);
    float3 _13147;
    float3 _13155;
    float4 _13987;
    if (_3853)
    {
        float4 _3863 = _3678.sample(_2326, in.m_3731);
        float3 _3873 = in.m_2749.xyz - (_3849 * dot(_3849, in.m_2749.xyz));
        float3 _13146;
        if (dot(_3873, _3873) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3882 = fast::normalize(_3873);
            _13146 = fast::normalize(((_3882 * ((_3863.x * 2.0) - 1.0)) + ((cross(_3849, _3882) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * ((_3863.y * 2.0) - 1.0))) + (_3849 * ((_3863.z * 2.0) - 1.0)));
        }
        else
        {
            _13146 = _3849;
        }
        float3 _13173;
        if (_3749)
        {
            _13173 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * _13146);
        }
        else
        {
            _13173 = _13158;
        }
        _13987 = _3863;
        _13155 = _13173;
        _13147 = _13146;
    }
    else
    {
        _13987 = float4(0.5, 0.5, 1.0, 1.0);
        _13155 = _13158;
        _13147 = _3849;
    }
    bool _3938 = _2675._m6.y > 0.5;
    float3 _13333;
    if (_3938 && _3749)
    {
        bool _6175 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float3 _6178 = sign(_13155 + float3(9.9999999747524270787835121154785e-07));
        float3 _13279;
        if (_13178.x > 0.0)
        {
            bool3 _6184 = bool3(_6175);
            float3 _6185 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6184);
            float3 _6188 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6184);
            float3 _6193 = float3(_6178.x, 0.0, 0.0);
            float4 _6306 = _3140.sample(_2326, _13197, gradient2d(_13216.xy, _13216.zw));
            float3 _13229;
            if (_2675._m6.z > 0.5)
            {
                float2 _13228;
                if (_2675._m6.z > 1.5)
                {
                    _13228 = _6306.xw;
                }
                else
                {
                    _13228 = _6306.xy;
                }
                float2 _6368 = (_13228 * 2.0) - float2(1.0);
                _13229 = float3(_6368, sqrt(fast::clamp(1.0 - dot(_6368, _6368), 0.0, 1.0)));
            }
            else
            {
                _13229 = (_6306.xyz * 2.0) - float3(1.0);
            }
            float2 _6390 = _13229.xy * _2675._m4.z;
            float3 _12805 = _13229;
            _12805.x = _6390.x;
            _12805.y = _6390.y;
            float3 _6318 = float3(dot(_13155, _6185), dot(_13155, _6188), dot(_13155, _6193)) + float3(0.0, 0.0, 1.0);
            float3 _6320 = _12805 * float3(-1.0, -1.0, 1.0);
            float3 _6331 = ((_6318 * dot(_6318, _6320)) / float3(_6318.z)) - _6320;
            _13279 = (((_6185 * _6331.x) + (_6188 * _6331.y)) + (_6193 * _6331.z)) * _13178.x;
        }
        else
        {
            _13279 = float3(0.0);
        }
        float3 _13328;
        if (_13178.y > 0.0)
        {
            bool3 _6209 = bool3(_2675._m7.y > 1.5);
            float3 _6210 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6209);
            float3 _6214 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6209);
            float3 _6219 = float3(0.0, _6178.y, 0.0);
            float4 _6411 = _3140.sample(_2326, _13241, gradient2d(_13261.xy, _13261.zw));
            float3 _13273;
            if (_2675._m6.z > 0.5)
            {
                float2 _13272;
                if (_2675._m6.z > 1.5)
                {
                    _13272 = _6411.xw;
                }
                else
                {
                    _13272 = _6411.xy;
                }
                float2 _6473 = (_13272 * 2.0) - float2(1.0);
                _13273 = float3(_6473, sqrt(fast::clamp(1.0 - dot(_6473, _6473), 0.0, 1.0)));
            }
            else
            {
                _13273 = (_6411.xyz * 2.0) - float3(1.0);
            }
            float2 _6495 = _13273.xy * _2675._m4.z;
            float3 _12816 = _13273;
            _12816.x = _6495.x;
            _12816.y = _6495.y;
            float3 _6423 = float3(dot(_13155, _6210), dot(_13155, _6214), dot(_13155, _6219)) + float3(0.0, 0.0, 1.0);
            float3 _6425 = _12816 * float3(-1.0, -1.0, 1.0);
            float3 _6436 = ((_6423 * dot(_6423, _6425)) / float3(_6423.z)) - _6425;
            _13328 = _13279 + ((((_6210 * _6436.x) + (_6214 * _6436.y)) + (_6219 * _6436.z)) * _13178.y);
        }
        else
        {
            _13328 = _13279;
        }
        float3 _13329;
        if (_13178.z > 0.0)
        {
            bool3 _6234 = bool3(_6175);
            float3 _6235 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6234);
            float3 _6238 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6234);
            float3 _6243 = float3(0.0, 0.0, _6178.z);
            float4 _6516 = _3140.sample(_2326, _13288, gradient2d(_13310.xy, _13310.zw));
            float3 _13322;
            if (_2675._m6.z > 0.5)
            {
                float2 _13321;
                if (_2675._m6.z > 1.5)
                {
                    _13321 = _6516.xw;
                }
                else
                {
                    _13321 = _6516.xy;
                }
                float2 _6578 = (_13321 * 2.0) - float2(1.0);
                _13322 = float3(_6578, sqrt(fast::clamp(1.0 - dot(_6578, _6578), 0.0, 1.0)));
            }
            else
            {
                _13322 = (_6516.xyz * 2.0) - float3(1.0);
            }
            float2 _6600 = _13322.xy * _2675._m4.z;
            float3 _12827 = _13322;
            _12827.x = _6600.x;
            _12827.y = _6600.y;
            float3 _6528 = float3(dot(_13155, _6235), dot(_13155, _6238), dot(_13155, _6243)) + float3(0.0, 0.0, 1.0);
            float3 _6530 = _12827 * float3(-1.0, -1.0, 1.0);
            float3 _6541 = ((_6528 * dot(_6528, _6530)) / float3(_6528.z)) - _6530;
            _13329 = _13328 + ((((_6235 * _6541.x) + (_6238 * _6541.y)) + (_6243 * _6541.z)) * _13178.z);
        }
        else
        {
            _13329 = _13328;
        }
        float3 _6264 = cross(in.m_2884, in.m_2886);
        _13333 = fast::normalize((float3x3(cross(in.m_2886, in.m_2888), cross(in.m_2888, in.m_2884), _6264) * _13329) * ((dot(_6264, in.m_2888) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _13334;
        if (_3938)
        {
            float3 _3959 = in.m_2749.xyz - (_13147 * dot(_13147, in.m_2749.xyz));
            float3 _13335;
            if (dot(_3959, _3959) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3967 = fast::normalize(_3959);
                float4 _3982 = _3140.sample(_2326, _3745);
                float3 _13150;
                if (_2675._m6.z > 0.5)
                {
                    float2 _13149;
                    if (_2675._m6.z > 1.5)
                    {
                        _13149 = _3982.xw;
                    }
                    else
                    {
                        _13149 = _3982.xy;
                    }
                    float2 _4003 = (_13149 * 2.0) - float2(1.0);
                    _13150 = float3(_4003, sqrt(fast::clamp(1.0 - dot(_4003, _4003), 0.0, 1.0)));
                }
                else
                {
                    _13150 = (_3982.xyz * 2.0) - float3(1.0);
                }
                float2 _4025 = _13150.xy * _2675._m4.z;
                _13335 = fast::normalize(((_3967 * _4025.x) + ((cross(_13147, _3967) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * _4025.y)) + (_13147 * _13150.z));
            }
            else
            {
                _13335 = _13147;
            }
            _13334 = _13335;
        }
        else
        {
            _13334 = _13147;
        }
        _13333 = _13334;
    }
    bool _4048 = _2675._m5.w > 0.5;
    float _13330;
    if (_4048)
    {
        _13330 = fast::clamp(_2675._m1.z, 0.0, 1.0);
    }
    else
    {
        _13330 = 0.0;
    }
    bool _4066;
    if (_4048)
    {
        _4066 = !gl_FrontFacing;
    }
    else
    {
        _4066 = _4048;
    }
    float3 _13445;
    if (_4066 && (_13330 <= 0.0))
    {
        _13445 = -_13333;
    }
    else
    {
        _13445 = _13333;
    }
    float3 _4078 = fast::normalize(_296._m4.xyz);
    float3 _4084 = _296._m6.xyz - in.m_3365;
    float3 _4085 = fast::normalize(_4084);
    float3 _4090 = fast::normalize(_4078 + _4085);
    float3 _4096 = _3849 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4101 = in.m_4098.x > 0.5;
    float3 _14245;
    float _14297;
    if ((_296._m5.w > 0.5) && _4101)
    {
        float _6642;
        float _13413;
        float3 _13414;
        do
        {
            int _6634 = int(_296._m21.x);
            _6642 = dot(_296._m20.xyz, in.m_3365) + _296._m20.w;
            int _13336;
            _13336 = 0;
            for (;;)
            {
                bool _6648 = _13336 < (_6634 - 1);
                bool _6656;
                if (_6648)
                {
                    _6656 = _6642 > _296._m16[_13336];
                }
                else
                {
                    _6656 = _6648;
                }
                if (_6656)
                {
                    _13336++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6642 > _296._m16[_13336])
            {
                _13414 = float3(1.0);
                _13413 = 1.0;
                break;
            }
            float _6777;
            bool _6778;
            float _6674 = dot(_4096, _4078);
            float _6680 = sqrt(fast::max(1.0 - (_6674 * _6674), 0.0));
            float _13338;
            do
            {
                _6777 = _296._m25.z;
                _6778 = _6777 <= 0.0;
                if (_6778)
                {
                    _13338 = _296._m22.z;
                    break;
                }
                _13338 = fast::max(_296._m25.w * (length(float3(_296._m14[_13336][0].x, _296._m14[_13336][1].x, _296._m14[_13336][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                break;
            } while(false);
            float _13356;
            do
            {
                float4 _6835 = _296._m14[_13336] * float4(in.m_3365 + (_4096 * (_296._m18[_13336] * (1.0 + (_13338 * _6680)))), 1.0);
                float _6838 = _6835.x;
                bool _6839 = _6838 < 0.0;
                bool _6846;
                if (!_6839)
                {
                    _6846 = _6838 > 1.0;
                }
                else
                {
                    _6846 = _6839;
                }
                bool _6853;
                if (!_6846)
                {
                    _6853 = _6835.y < 0.0;
                }
                else
                {
                    _6853 = _6846;
                }
                bool _6860;
                if (!_6853)
                {
                    _6860 = _6835.y > 1.0;
                }
                else
                {
                    _6860 = _6853;
                }
                if (_6860)
                {
                    _13356 = 1.0;
                    break;
                }
                float2 _6873 = float2(float(_13336 & 1), float(_13336 >> 1)) * _296._m23.xy;
                float _6880 = fast::min(_6835.z, 1.0) - _296._m19[_13336];
                float2 _6903 = _6873 + (_6835.xy * _296._m23.xy);
                float2 _6916 = _296._m22.xy * 0.5;
                float4 _6929 = float4(_6873 + _6916, (_6873 + _296._m23.xy) - _6916);
                float _13354;
                do
                {
                    int _6946 = int(_6777);
                    if (_6946 > 0)
                    {
                        float2 _6980 = _296._m22.xy * _13338;
                        float _6982 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6990 = 1.0 / float(_6946);
                        float _13352;
                        float _13353;
                        float2 _13355;
                        _13355 = float2(cos(_6982), sin(_6982));
                        _13353 = 0.0;
                        _13352 = 0.0;
                        for (int _13351 = 0; _13351 < _6946; )
                        {
                            float _7001 = (float(_13351) + 0.5) * _6990;
                            float _7008 = 1.0 - (0.5 * _7001);
                            float2 _7018 = fast::clamp(_6903 + ((_13355 * sqrt(_7001)) * _6980), _6929.xy, _6929.zw);
                            _13355 = float2((_13355.x * (-0.7373688220977783203125)) - (_13355.y * 0.675490319728851318359375), (_13355.x * 0.675490319728851318359375) + (_13355.y * (-0.7373688220977783203125)));
                            _13353 += _7008;
                            _13352 += (_7008 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7018, _6880).xy, _6880));
                            _13351++;
                            continue;
                        }
                        _13354 = _13352 / _13353;
                        break;
                    }
                    float _13350;
                    do
                    {
                        int _7094 = int(_296._m22.z);
                        if (_7094 <= 0)
                        {
                            _13350 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_6903, _6929.xy, _6929.zw), _6880).xy, _6880);
                            break;
                        }
                        float2 _7117 = (_6903 / _296._m22.xy) + float2(0.5);
                        float2 _7118 = floor(_7117);
                        float2 _7123 = _7117 - _7118;
                        float2 _7126 = _7118 - float2(0.5);
                        bool _7130 = _7094 == 1;
                        spvUnsafeArray<float2, 3> _7078;
                        spvUnsafeArray<float2, 3> _7079;
                        if (_7130)
                        {
                            float2 _7133 = _7123 * 2.0;
                            _7078[0] = float2(3.0) - _7133;
                            _7078[1] = float2(1.0) + _7133;
                            _7079[0] = ((float2(2.0) - _7123) / _7078[0]) - float2(1.0);
                            _7079[1] = (_7123 / _7078[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7160 = _7123 * 3.0;
                            _7078[0] = float2(4.0) - _7160;
                            _7078[1] = float2(7.0);
                            _7078[2] = float2(1.0) + _7160;
                            _7079[0] = ((float2(3.0) - (_7123 * 2.0)) / _7078[0]) - float2(2.0);
                            _7079[1] = (float2(3.0) + _7123) / _7078[1];
                            _7079[2] = (_7123 / _7078[2]) + float2(2.0);
                        }
                        int _15450 = _7130 ? 2 : 3;
                        int _13340;
                        float _13343;
                        _13343 = 0.0;
                        _13340 = 0;
                        float _13349;
                        for (; _13340 < _15450; _13343 = _13349, _13340++)
                        {
                            _13349 = _13343;
                            for (int _13346 = 0; _13346 < _15450; )
                            {
                                float2 _7222 = fast::clamp(_296._m22.xy * (_7126 + float2(_7079[_13346].x, _7079[_13340].y)), _6929.xy, _6929.zw);
                                _13349 += ((_7078[_13346].x * _7078[_13340].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7222, _6880).xy, _6880));
                                _13346++;
                                continue;
                            }
                        }
                        _13350 = _13343 * (_7130 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13354 = _13350;
                    break;
                } while(false);
                _13356 = _13354;
                break;
            } while(false);
            float3 _13408;
            float _13411;
            if (_6642 > _296._m17[_13336])
            {
                float _6716 = (_6642 - _296._m17[_13336]) / (_296._m16[_13336] - _296._m17[_13336]);
                int _6718 = _13336 + 1;
                float3 _13409;
                float _13412;
                if (_6718 < _6634)
                {
                    float _13367;
                    do
                    {
                        if (_6778)
                        {
                            _13367 = _296._m22.z;
                            break;
                        }
                        _13367 = fast::max(_296._m25.w * (length(float3(_296._m14[_6718][0].x, _296._m14[_6718][1].x, _296._m14[_6718][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13386;
                    do
                    {
                        float4 _7321 = _296._m14[_6718] * float4(in.m_3365 + (_4096 * (_296._m18[_6718] * (1.0 + (_13367 * _6680)))), 1.0);
                        float _7324 = _7321.x;
                        bool _7325 = _7324 < 0.0;
                        bool _7332;
                        if (!_7325)
                        {
                            _7332 = _7324 > 1.0;
                        }
                        else
                        {
                            _7332 = _7325;
                        }
                        bool _7339;
                        if (!_7332)
                        {
                            _7339 = _7321.y < 0.0;
                        }
                        else
                        {
                            _7339 = _7332;
                        }
                        bool _7346;
                        if (!_7339)
                        {
                            _7346 = _7321.y > 1.0;
                        }
                        else
                        {
                            _7346 = _7339;
                        }
                        if (_7346)
                        {
                            _13386 = 1.0;
                            break;
                        }
                        float2 _7359 = float2(float(_6718 & 1), float(_6718 >> 1)) * _296._m23.xy;
                        float _7366 = fast::min(_7321.z, 1.0) - _296._m19[_6718];
                        float2 _7389 = _7359 + (_7321.xy * _296._m23.xy);
                        float2 _7402 = _296._m22.xy * 0.5;
                        float4 _7415 = float4(_7359 + _7402, (_7359 + _296._m23.xy) - _7402);
                        float _13384;
                        do
                        {
                            int _7432 = int(_6777);
                            if (_7432 > 0)
                            {
                                float2 _7466 = _296._m22.xy * _13367;
                                float _7468 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7476 = 1.0 / float(_7432);
                                float _13382;
                                float _13383;
                                float2 _13385;
                                _13385 = float2(cos(_7468), sin(_7468));
                                _13383 = 0.0;
                                _13382 = 0.0;
                                for (int _13381 = 0; _13381 < _7432; )
                                {
                                    float _7487 = (float(_13381) + 0.5) * _7476;
                                    float _7494 = 1.0 - (0.5 * _7487);
                                    float2 _7504 = fast::clamp(_7389 + ((_13385 * sqrt(_7487)) * _7466), _7415.xy, _7415.zw);
                                    _13385 = float2((_13385.x * (-0.7373688220977783203125)) - (_13385.y * 0.675490319728851318359375), (_13385.x * 0.675490319728851318359375) + (_13385.y * (-0.7373688220977783203125)));
                                    _13383 += _7494;
                                    _13382 += (_7494 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7504, _7366).xy, _7366));
                                    _13381++;
                                    continue;
                                }
                                _13384 = _13382 / _13383;
                                break;
                            }
                            float _13380;
                            do
                            {
                                int _7580 = int(_296._m22.z);
                                if (_7580 <= 0)
                                {
                                    _13380 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_7389, _7415.xy, _7415.zw), _7366).xy, _7366);
                                    break;
                                }
                                float2 _7603 = (_7389 / _296._m22.xy) + float2(0.5);
                                float2 _7604 = floor(_7603);
                                float2 _7609 = _7603 - _7604;
                                float2 _7612 = _7604 - float2(0.5);
                                bool _7616 = _7580 == 1;
                                spvUnsafeArray<float2, 3> _7564;
                                spvUnsafeArray<float2, 3> _7565;
                                if (_7616)
                                {
                                    float2 _7619 = _7609 * 2.0;
                                    _7564[0] = float2(3.0) - _7619;
                                    _7564[1] = float2(1.0) + _7619;
                                    _7565[0] = ((float2(2.0) - _7609) / _7564[0]) - float2(1.0);
                                    _7565[1] = (_7609 / _7564[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7646 = _7609 * 3.0;
                                    _7564[0] = float2(4.0) - _7646;
                                    _7564[1] = float2(7.0);
                                    _7564[2] = float2(1.0) + _7646;
                                    _7565[0] = ((float2(3.0) - (_7609 * 2.0)) / _7564[0]) - float2(2.0);
                                    _7565[1] = (float2(3.0) + _7609) / _7564[1];
                                    _7565[2] = (_7609 / _7564[2]) + float2(2.0);
                                }
                                int _15452 = _7616 ? 2 : 3;
                                int _13370;
                                float _13373;
                                _13373 = 0.0;
                                _13370 = 0;
                                float _13379;
                                for (; _13370 < _15452; _13373 = _13379, _13370++)
                                {
                                    _13379 = _13373;
                                    for (int _13376 = 0; _13376 < _15452; )
                                    {
                                        float2 _7708 = fast::clamp(_296._m22.xy * (_7612 + float2(_7565[_13376].x, _7565[_13370].y)), _7415.xy, _7415.zw);
                                        _13379 += ((_7564[_13376].x * _7564[_13370].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7708, _7366).xy, _7366));
                                        _13376++;
                                        continue;
                                    }
                                }
                                _13380 = _13373 * (_7616 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13384 = _13380;
                            break;
                        } while(false);
                        _13386 = _13384;
                        break;
                    } while(false);
                    _13412 = mix(_13356, _13386, _6716);
                    _13409 = mix(_900[_13336], _900[_6718], float3(_6716));
                }
                else
                {
                    _13412 = mix(_13356, 1.0, _6716);
                    _13409 = _900[_13336];
                }
                _13411 = _13412;
                _13408 = _13409;
            }
            else
            {
                _13411 = _13356;
                _13408 = _900[_13336];
            }
            _13414 = select(float3(1.0), _13408, bool3(_296._m22.w > 0.5));
            _13413 = _13411;
            break;
        } while(false);
        float _14298;
        if (_13413 > 0.0)
        {
            float _13494;
            do
            {
                float _7769 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13445, _4078));
                if ((_296._m21.y < 0.5) || (_7769 <= 0.0))
                {
                    _13494 = 1.0;
                    break;
                }
                int _7780 = int(_296._m24.w);
                int2 _7783 = int2(gl_FragCoord.xy);
                float2 _7790 = float2(_7783) / float2(float(1 << _7780));
                int2 _7794 = _7783 >> int2(_7780);
                int _7797 = int(_296._m21.y);
                float _7808 = (0.004999999888241291046142578125 * _6642) + 0.001000000047497451305389404296875;
                float _7810 = 0.100000001490116119384765625 * _6642;
                float _13472;
                float _13473;
                float _13474;
                _13474 = 0.0;
                _13473 = 255.0;
                _13472 = 0.0;
                float _13480;
                float _13485;
                float _13489;
                float _15314;
                int _13471 = -1;
                float _13481 = _7810;
                for (; _13471 <= 1; _13474 = _13485, _13473 = _15314, _13472 = _13489, _13471++, _13481 = _13480)
                {
                    _13489 = _13472;
                    _13485 = _13474;
                    _13480 = _13481;
                    _15314 = _13473;
                    float _15315;
                    float _15323;
                    float _15325;
                    float _15326;
                    for (int _13476 = -1; _13476 <= 1; _13489 = _15326, _13485 = _15325, _13480 = _15323, _13476++, _15314 = _15315)
                    {
                        int2 _7825 = _7794 + int2(_13476, _13471);
                        int _7827 = _7825.x;
                        bool _7828 = _7827 < 0;
                        bool _7835;
                        if (!_7828)
                        {
                            _7835 = _7825.y < 0;
                        }
                        else
                        {
                            _7835 = _7828;
                        }
                        bool _7843;
                        if (!_7835)
                        {
                            _7843 = _7827 >= _7797;
                        }
                        else
                        {
                            _7843 = _7835;
                        }
                        if (_7843)
                        {
                            _15326 = _13489;
                            _15325 = _13485;
                            _15323 = _13480;
                            _15315 = _15314;
                            continue;
                        }
                        float2 _7852 = fast::max(float2(1.5) - abs(_7790 - float2(_7825)), float2(0.0));
                        float _7857 = _7852.x * _7852.y;
                        int _7864 = (_7825.y * _7797) + _7827;
                        float _7872 = abs(as_type<float>(_1421._m0[_7864] & 4294967040u) - _6642);
                        bool _7875 = _7872 < _13480;
                        float _15318;
                        if (_7875)
                        {
                            _15318 = float(_1421._m0[_7864] & 255u);
                        }
                        else
                        {
                            _15318 = _15314;
                        }
                        float _15455 = _7875 ? _7872 : _13480;
                        if ((_7857 <= 0.0) || (_7872 > _7808))
                        {
                            _15326 = _13489;
                            _15325 = _13485;
                            _15323 = _15455;
                            _15315 = _15318;
                            continue;
                        }
                        _15326 = _13489 + _7857;
                        _15325 = _13485 + (_7857 * float(_1421._m0[_7864] & 255u));
                        _15323 = _15455;
                        _15315 = _15318;
                    }
                }
                float _13475;
                if (_13472 > 0.0)
                {
                    _13475 = _13474 / (255.0 * _13472);
                }
                else
                {
                    _13475 = _13473 * 0.0039215688593685626983642578125;
                }
                _13494 = mix(1.0, _13475, _7769);
                break;
            } while(false);
            _14298 = _13413 * _13494;
        }
        else
        {
            _14298 = _13413;
        }
        _14297 = _14298;
        _14245 = _13515 * _13414;
    }
    else
    {
        _14297 = 1.0;
        _14245 = _13515;
    }
    float3 _4140 = _296._m5.xyz * _296._m4.w;
    bool _4144 = _2675._m6.w > 0.5;
    float _13934;
    if (_4144)
    {
        _13934 = 1.0;
    }
    else
    {
        float4 _13933;
        if (_3749)
        {
            float4 _13827;
            if (_13178.x > 0.0)
            {
                _13827 = _3678.sample(_2326, _13197, gradient2d(_13216.xy, _13216.zw)) * _13178.x;
            }
            else
            {
                _13827 = float4(0.0);
            }
            float4 _13931;
            if (_13178.y > 0.0)
            {
                _13931 = _13827 + (_3678.sample(_2326, _13241, gradient2d(_13261.xy, _13261.zw)) * _13178.y);
            }
            else
            {
                _13931 = _13827;
            }
            float4 _13932;
            if (_13178.z > 0.0)
            {
                _13932 = _13931 + (_3678.sample(_2326, _13288, gradient2d(_13310.xy, _13310.zw)) * _13178.z);
            }
            else
            {
                _13932 = _13931;
            }
            _13933 = _13932;
        }
        else
        {
            _13933 = _3678.sample(_2326, _3745);
        }
        _13934 = 1.0 + (_2675._m4.w * (_13933.x - 1.0));
    }
    float _14041;
    if (_3853)
    {
        float4 _13973;
        if (_3749)
        {
            float4 _13959;
            if (_13178.x > 0.0)
            {
                _13959 = _4177.sample(_2326, _13197, gradient2d(_13216.xy, _13216.zw)) * _13178.x;
            }
            else
            {
                _13959 = float4(0.0);
            }
            float4 _13971;
            if (_13178.y > 0.0)
            {
                _13971 = _13959 + (_4177.sample(_2326, _13241, gradient2d(_13261.xy, _13261.zw)) * _13178.y);
            }
            else
            {
                _13971 = _13959;
            }
            float4 _13972;
            if (_13178.z > 0.0)
            {
                _13972 = _13971 + (_4177.sample(_2326, _13288, gradient2d(_13310.xy, _13310.zw)) * _13178.z);
            }
            else
            {
                _13972 = _13971;
            }
            _13973 = _13972;
        }
        else
        {
            _13973 = _4177.sample(_2326, _3745);
        }
        _14041 = (1.0 + (_2675._m4.w * (_13973.x - 1.0))) * _13987.w;
    }
    else
    {
        _14041 = _13934;
    }
    float _4196 = abs(in.m_2749.w);
    float _14400;
    if (_4196 > 0.0)
    {
        _14400 = _14041 * fast::min(_4196, 1.0);
    }
    else
    {
        _14400 = _14041;
    }
    float3 _14931;
    if (!_4048)
    {
        float _4212 = dot(_13445, _4078);
        float3 _14784;
        if (_296._m29.x > 0.5)
        {
            float _8104 = (_296._m29.z * _13445.x) - (_296._m29.w * _13445.z);
            float _8117 = (_296._m29.w * _13445.x) + (_296._m29.z * _13445.z);
            float _8135 = 1.09254801273345947265625 * _8104;
            spvUnsafeArray<float, 9> _12647 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13445.y, 0.48860299587249755859375 * _8117, 0.48860299587249755859375 * _8104, _8135 * _13445.y, (1.09254801273345947265625 * _13445.y) * _8117, 0.3153919875621795654296875 * (((3.0 * _8117) * _8117) - 1.0), _8135 * _8117, 0.546274006366729736328125 * ((_8104 * _8104) - (_13445.y * _13445.y)) });
            spvUnsafeArray<float, 9> _8049 = _12647;
            float3 _14783;
            _14783 = float3(0.0);
            for (int _14782 = 0; _14782 < 9; )
            {
                _14783 += (_2324.read(uint2((int2(496, 256) + int2(_14782, 0))), 0).xyz * _8049[_14782]);
                _14782++;
                continue;
            }
            _14784 = fast::max(_14783, float3(0.0)) * _296._m29.y;
        }
        else
        {
            _14784 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13445.y * 0.5) + 0.5)) * _296._m8.w;
        }
        float3 _4262 = (_14245 * ((_14784 * _14400) + ((_4140 * fast::max(_4212, 0.0)) * _14297))) + ((_4140 * ((powr(fast::max(dot(_13445, _4090), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4212))) * _14297);
        bool _14833;
        float _14856;
        float3 _14865;
        float _14884;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14884 = 1.0;
                _14865 = float3(0.0);
                _14856 = 1.0;
                _14833 = false;
                break;
            }
            int _8243 = int(_296._m35.x);
            int _8246 = int(_296._m35.y);
            int _8249 = _8243 * _8246;
            int _8506 = int(_296._m35.w + 0.5);
            float _8259 = float(1 << int(_296._m35.z));
            float2 _8261 = float2(int2(gl_FragCoord.xy)) / float2(_8259);
            int2 _8264 = int2(floor(_8261));
            float2 _8268 = _8261 - float2(_8264);
            float _8274 = length(_4084);
            float _8279 = fwidth(_8274);
            float _8287 = ((0.00999999977648258209228515625 * _8274) + 0.00999999977648258209228515625) + ((1.5 * _8279) * _8259);
            float _14792;
            float _14793;
            float3 _14796;
            float _14799;
            _14799 = 0.0;
            _14796 = float3(0.0);
            _14793 = 0.0;
            _14792 = 0.0;
            float _15355;
            float _15360;
            float3 _15369;
            float _15372;
            for (int _14791 = 0; _14791 < 4; _14799 = _15372, _14796 = _15369, _14793 = _15360, _14792 = _15355, _14791++)
            {
                int2 _8297 = int2(_14791 & 1, _14791 >> 1);
                int2 _8306 = min((_8264 + _8297), int2(_8243 - 1, _8246 - 1));
                int _8313 = (_8306.y * _8243) + _8306.x;
                if (abs(as_type<float>(_1683._m0[_8313] & 4294967040u) - _8274) > _8287)
                {
                    _15372 = _14799;
                    _15369 = _14796;
                    _15360 = _14793;
                    _15355 = _14792;
                    continue;
                }
                float2 _8332 = mix(float2(1.0) - _8268, _8268, float2(_8297));
                float _8338 = fast::max(_8332.x * _8332.y, 0.00999999977648258209228515625);
                float3 _15371;
                float _15374;
                if ((_8506 & 2) != 0)
                {
                    int _8373 = (2 * _8249) + _8313;
                    _15374 = _14799 + (_8338 * as_type<float>(_1683._m0[(3 * _8249) + _8313]));
                    _15371 = _14796 + ((float3(float(_1683._m0[_8373] & 511u), float((_1683._m0[_8373] >> uint(9)) & 511u), float((_1683._m0[_8373] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_8373] >> uint(27)) - 24))) * _8338);
                }
                else
                {
                    _15374 = _14799;
                    _15371 = _14796;
                }
                _15372 = _15374;
                _15369 = _15371;
                _15360 = _14793 + (_8338 * float(_1683._m0[_8313] & 255u));
                _15355 = _14792 + _8338;
            }
            if (_14792 < 9.9999997473787516355514526367188e-05)
            {
                _14884 = 1.0;
                _14865 = float3(0.0);
                _14856 = 1.0;
                _14833 = false;
                break;
            }
            _14884 = _14793 / (255.0 * _14792);
            _14865 = _14796 / float3(_14792);
            _14856 = _14799 / _14792;
            _14833 = true;
            break;
        } while(false);
        float3 _14933;
        if (_14833)
        {
            float3 _14905;
            do
            {
                int _8671 = int(_296._m35.w + 0.5);
                float3 _14904;
                if ((_8671 & 1) != 0)
                {
                    _14904 = fast::max(float3(_14884), ((((((_14245 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14884) + ((_14245 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14884) + ((_14245 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14884);
                }
                else
                {
                    _14904 = float3(1.0);
                }
                float3 _8645 = _14784 * _14904;
                if ((_8671 & 2) == 0)
                {
                    _14905 = _8645;
                    break;
                }
                _14905 = mix(_8645, _14865 + (_8645 * _14856), float3(_296._m36.y));
                break;
            } while(false);
            _14933 = _4262 + ((_14245 * (_14905 - _14784)) * _14400);
        }
        else
        {
            _14933 = _4262;
        }
        float3 _14932;
        if (_296._m13.w > 0.5)
        {
            float2 _8730 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _8758 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _8730.y) * _296._m13.x) + _8730.x);
            uint _8760 = _8758 >> uint(2);
            uint _8762 = _8758 & 3u;
            uint _8766 = _3493._m0[_8760][_8762] & 65535u;
            uint _8768 = _3493._m0[_8760][_8762] >> uint(16);
            float3 _14934;
            _14934 = _14933;
            float3 _4368;
            spvUnsafeArray<float2, 3> _9332;
            spvUnsafeArray<float2, 3> _9333;
            spvUnsafeArray<float2, 3> _9695;
            spvUnsafeArray<float2, 3> _9696;
            for (uint _14930 = _8766; _14930 < (_8766 + _8768); _14934 = _4368, _14930++)
            {
                uint _8774 = _14930 / 3u;
                uint _8787 = (_3514._m0[_8774 >> uint(2)][_8774 & 3u] >> ((_14930 - (_8774 * 3u)) * 10u)) & 1023u;
                float3 _8804 = _3358._m0[_8787].xyz - in.m_3365;
                float _8807 = dot(_8804, _8804);
                float _8811 = _8807 * _3358._m0[_8787].w;
                float _8816 = fast::clamp(1.0 - (_8811 * _8811), 0.0, 1.0);
                float3 _8821 = _8804 * rsqrt(fast::max(_8807, 9.9999999392252902907785028219223e-09));
                float _8839 = fast::clamp((dot(-_8821, _3400._m0[_8787].xyz) * _3392._m0[_8787].w) + _3400._m0[_8787].w, 0.0, 1.0);
                float3 _8852 = _3392._m0[_8787].xyz * ((((_8816 * _8816) * _8839) * _8839) / fast::max(_8807, 9.9999997473787516355514526367188e-05));
                float3 _15269;
                if (_4101)
                {
                    float _15190;
                    do
                    {
                        uint _8890 = uint(_296._m21.z);
                        if (_8787 < _8890)
                        {
                            float _8912 = _296._m26[_8787].z * fast::max((_296._m15[_8787] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _8936 = _296._m15[_8787] * float4((in.m_3365 + (_4096 * (_8912 * _296._m25.x))) + (_8821 * (_8912 * _296._m25.y)), 1.0);
                            float _8938 = _8936.w;
                            if (_8938 <= 0.0)
                            {
                                _15190 = 1.0;
                                break;
                            }
                            float3 _8947 = _8936.xyz / float3(_8938);
                            float _8949 = _8947.x;
                            bool _8950 = _8949 < 0.0;
                            bool _8957;
                            if (!_8950)
                            {
                                _8957 = _8949 > 1.0;
                            }
                            else
                            {
                                _8957 = _8950;
                            }
                            bool _8964;
                            if (!_8957)
                            {
                                _8964 = _8947.y < 0.0;
                            }
                            else
                            {
                                _8964 = _8957;
                            }
                            bool _8971;
                            if (!_8964)
                            {
                                _8971 = _8947.y > 1.0;
                            }
                            else
                            {
                                _8971 = _8964;
                            }
                            bool _8978;
                            if (!_8971)
                            {
                                _8978 = _8947.z > 1.0;
                            }
                            else
                            {
                                _8978 = _8971;
                            }
                            if (_8978)
                            {
                                _15190 = 1.0;
                                break;
                            }
                            float _8984 = _8947.z;
                            float2 _9157 = _296._m26[_8787].xy + (_8947.xy * _296._m23.zw);
                            float2 _9170 = _296._m22.xy * 0.5;
                            float4 _9183 = float4(_296._m26[_8787].xy + _9170, (_296._m26[_8787].xy + _296._m23.zw) - _9170);
                            float _15188;
                            do
                            {
                                int _9200 = int(_296._m25.z);
                                if (_9200 > 0)
                                {
                                    float2 _9234 = _296._m22.xy * _296._m25.w;
                                    float _9236 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9244 = 1.0 / float(_9200);
                                    float _15186;
                                    float _15187;
                                    float2 _15189;
                                    _15189 = float2(cos(_9236), sin(_9236));
                                    _15187 = 0.0;
                                    _15186 = 0.0;
                                    for (int _15185 = 0; _15185 < _9200; )
                                    {
                                        float _9255 = (float(_15185) + 0.5) * _9244;
                                        float2 _9259 = _15189 * sqrt(_9255);
                                        float _9262 = 1.0 - (0.5 * _9255);
                                        _15189 = float2((_15189.x * (-0.7373688220977783203125)) - (_15189.y * 0.675490319728851318359375), (_15189.x * 0.675490319728851318359375) + (_15189.y * (-0.7373688220977783203125)));
                                        _15187 += _9262;
                                        _15186 += (_9262 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9157 + (_9259 * _9234), _9183.xy, _9183.zw), _8984).xy, _8984));
                                        _15185++;
                                        continue;
                                    }
                                    _15188 = _15186 / _15187;
                                    break;
                                }
                                float _15184;
                                do
                                {
                                    int _9348 = int(_296._m22.z);
                                    if (_9348 <= 0)
                                    {
                                        float2 _9358 = fast::clamp(_9157, _9183.xy, _9183.zw);
                                        _15184 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_9358, _8984).xy, _8984);
                                        break;
                                    }
                                    float2 _9371 = (_9157 / _296._m22.xy) + float2(0.5);
                                    float2 _9372 = floor(_9371);
                                    float2 _9377 = _9371 - _9372;
                                    float2 _9380 = _9372 - float2(0.5);
                                    bool _9384 = _9348 == 1;
                                    if (_9384)
                                    {
                                        float2 _9387 = _9377 * 2.0;
                                        _9332[0] = float2(3.0) - _9387;
                                        _9332[1] = float2(1.0) + _9387;
                                        _9333[0] = ((float2(2.0) - _9377) / _9332[0]) - float2(1.0);
                                        _9333[1] = (_9377 / _9332[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9414 = _9377 * 3.0;
                                        _9332[0] = float2(4.0) - _9414;
                                        _9332[1] = float2(7.0);
                                        _9332[2] = float2(1.0) + _9414;
                                        _9333[0] = ((float2(3.0) - (_9377 * 2.0)) / _9332[0]) - float2(2.0);
                                        _9333[1] = (float2(3.0) + _9377) / _9332[1];
                                        _9333[2] = (_9377 / _9332[2]) + float2(2.0);
                                    }
                                    int _15457 = _9384 ? 2 : 3;
                                    int _15174;
                                    float _15177;
                                    _15177 = 0.0;
                                    _15174 = 0;
                                    float _15183;
                                    for (; _15174 < _15457; _15177 = _15183, _15174++)
                                    {
                                        _15183 = _15177;
                                        for (int _15180 = 0; _15180 < _15457; )
                                        {
                                            _15183 += ((_9332[_15180].x * _9332[_15174].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9380 + float2(_9333[_15180].x, _9333[_15174].y)), _9183.xy, _9183.zw), _8984).xy, _8984));
                                            _15180++;
                                            continue;
                                        }
                                    }
                                    _15184 = _15177 * (_9384 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _15188 = _15184;
                                break;
                            } while(false);
                            _15190 = _15188;
                            break;
                        }
                        uint _8996 = _8787 - _8890;
                        if (_8996 >= uint(_296._m21.w))
                        {
                            _15190 = 1.0;
                            break;
                        }
                        float _9017 = _296._m27[_8996].w * length(in.m_3365 - _296._m27[_8996].xyz);
                        float3 _9035 = ((in.m_3365 + (_4096 * (_9017 * _296._m25.x))) + (_8821 * (_9017 * _296._m25.y))) - _296._m27[_8996].xyz;
                        float3 _9037 = abs(_9035);
                        float _9039 = _9037.x;
                        float _9041 = _9037.y;
                        bool _9042 = _9039 >= _9041;
                        bool _9050;
                        if (_9042)
                        {
                            _9050 = _9039 >= _9037.z;
                        }
                        else
                        {
                            _9050 = _9042;
                        }
                        float _15154;
                        int _15156;
                        if (_9050)
                        {
                            _15156 = (_9035.x > 0.0) ? 0 : 1;
                            _15154 = _9039;
                        }
                        else
                        {
                            float _9062 = _9037.z;
                            bool _9063 = _9041 >= _9062;
                            int _15157;
                            if (_9063)
                            {
                                _15157 = (_9035.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _15157 = (_9035.z > 0.0) ? 4 : 5;
                            }
                            _15156 = _15157;
                            _15154 = _9063 ? _9041 : _9062;
                        }
                        if (_15154 <= 0.0)
                        {
                            _15190 = 1.0;
                            break;
                        }
                        float2 _9100 = float2(dot(_9035, _1217[_15156]), dot(_9035, _1226[_15156])) / float2(_15154 * _296._m24.z);
                        float _9107 = _296._m28[_8996].z + (_296._m28[_8996].w / _15154);
                        if (_9107 > 1.0)
                        {
                            _15190 = 1.0;
                            break;
                        }
                        float2 _9125 = _296._m28[_8996].xy + (float2(float(spvSMod(_15156, 3)), float(_15156 / 3)) * _296._m24.xy);
                        float2 _9520 = _9125 + (float2(0.5 + (0.5 * _9100.x), 0.5 - (0.5 * _9100.y)) * _296._m24.xy);
                        float2 _9533 = _296._m22.xy * 0.5;
                        float4 _9546 = float4(_9125 + _9533, (_9125 + _296._m24.xy) - _9533);
                        float _15172;
                        do
                        {
                            int _9563 = int(_296._m25.z);
                            if (_9563 > 0)
                            {
                                float2 _9597 = _296._m22.xy * _296._m25.w;
                                float _9599 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9607 = 1.0 / float(_9563);
                                float _15170;
                                float _15171;
                                float2 _15173;
                                _15173 = float2(cos(_9599), sin(_9599));
                                _15171 = 0.0;
                                _15170 = 0.0;
                                for (int _15169 = 0; _15169 < _9563; )
                                {
                                    float _9618 = (float(_15169) + 0.5) * _9607;
                                    float2 _9622 = _15173 * sqrt(_9618);
                                    float _9625 = 1.0 - (0.5 * _9618);
                                    _15173 = float2((_15173.x * (-0.7373688220977783203125)) - (_15173.y * 0.675490319728851318359375), (_15173.x * 0.675490319728851318359375) + (_15173.y * (-0.7373688220977783203125)));
                                    _15171 += _9625;
                                    _15170 += (_9625 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9520 + (_9622 * _9597), _9546.xy, _9546.zw), _9107).xy, _9107));
                                    _15169++;
                                    continue;
                                }
                                _15172 = _15170 / _15171;
                                break;
                            }
                            float _15168;
                            do
                            {
                                int _9711 = int(_296._m22.z);
                                if (_9711 <= 0)
                                {
                                    _15168 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9520, _9546.xy, _9546.zw), _9107).xy, _9107);
                                    break;
                                }
                                float2 _9734 = (_9520 / _296._m22.xy) + float2(0.5);
                                float2 _9735 = floor(_9734);
                                float2 _9740 = _9734 - _9735;
                                float2 _9743 = _9735 - float2(0.5);
                                bool _9747 = _9711 == 1;
                                if (_9747)
                                {
                                    float2 _9750 = _9740 * 2.0;
                                    _9695[0] = float2(3.0) - _9750;
                                    _9695[1] = float2(1.0) + _9750;
                                    _9696[0] = ((float2(2.0) - _9740) / _9695[0]) - float2(1.0);
                                    _9696[1] = (_9740 / _9695[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9777 = _9740 * 3.0;
                                    _9695[0] = float2(4.0) - _9777;
                                    _9695[1] = float2(7.0);
                                    _9695[2] = float2(1.0) + _9777;
                                    _9696[0] = ((float2(3.0) - (_9740 * 2.0)) / _9695[0]) - float2(2.0);
                                    _9696[1] = (float2(3.0) + _9740) / _9695[1];
                                    _9696[2] = (_9740 / _9695[2]) + float2(2.0);
                                }
                                int _15460 = _9747 ? 2 : 3;
                                int _15158;
                                float _15161;
                                _15161 = 0.0;
                                _15158 = 0;
                                float _15167;
                                for (; _15158 < _15460; _15161 = _15167, _15158++)
                                {
                                    _15167 = _15161;
                                    for (int _15164 = 0; _15164 < _15460; )
                                    {
                                        _15167 += ((_9695[_15164].x * _9695[_15158].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9743 + float2(_9696[_15164].x, _9696[_15158].y)), _9546.xy, _9546.zw), _9107).xy, _9107));
                                        _15164++;
                                        continue;
                                    }
                                }
                                _15168 = _15161 * (_9747 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _15172 = _15168;
                            break;
                        } while(false);
                        _15190 = _15172;
                        break;
                    } while(false);
                    _15269 = _8852 * _15190;
                }
                else
                {
                    _15269 = _8852;
                }
                float _4339 = dot(_13445, _8821);
                _4368 = _14934 + (((_14245 * fast::max(_4339, 0.0)) * _15269) + (_15269 * ((powr(fast::max(dot(_13445, fast::normalize(_8821 + _4085)), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4339))));
            }
            _14932 = _14934;
        }
        else
        {
            _14932 = _14933;
        }
        _14931 = _14932;
    }
    else
    {
        float4 _14087;
        if (_3749)
        {
            float4 _14071;
            if (_13178.x > 0.0)
            {
                _14071 = _4177.sample(_2326, _13197, gradient2d(_13216.xy, _13216.zw)) * _13178.x;
            }
            else
            {
                _14071 = float4(0.0);
            }
            float4 _14085;
            if (_13178.y > 0.0)
            {
                _14085 = _14071 + (_4177.sample(_2326, _13241, gradient2d(_13261.xy, _13261.zw)) * _13178.y);
            }
            else
            {
                _14085 = _14071;
            }
            float4 _14086;
            if (_13178.z > 0.0)
            {
                _14086 = _14085 + (_4177.sample(_2326, _13288, gradient2d(_13310.xy, _13310.zw)) * _13178.z);
            }
            else
            {
                _14086 = _14085;
            }
            _14087 = _14086;
        }
        else
        {
            _14087 = _4177.sample(_2326, _3745);
        }
        float _4391 = fast::clamp(_2675._m4.x * _14087.z, 0.0, 1.0);
        float _4399 = fast::clamp(_2675._m4.y * _14087.y, 0.04500000178813934326171875, 1.0);
        float _14236;
        float _14254;
        if (_14104 > 0.0)
        {
            _14254 = mix(_4391, _14178.y, _14104);
            _14236 = mix(_4399, fast::max(_14178.x, 0.04500000178813934326171875), _14104);
        }
        else
        {
            _14254 = _4391;
            _14236 = _4399;
        }
        float _4418 = _14236 * _14236;
        float3 _4423 = _14245 * (1.0 - _14254);
        float3 _4429 = mix(float3(0.039999999105930328369140625), _14245, float3(_14254));
        bool _4433 = _13330 > 0.0;
        float3 _14281;
        if (_4433)
        {
            float3 _4438 = dfdx(in.m_3365);
            float3 _4440 = dfdy(in.m_3365);
            float3 _4441 = cross(_4438, _4440);
            float3 _14282;
            if (dot(_4441, _4441) > 9.9999996826552253889678874634872e-21)
            {
                _14282 = fast::normalize((fast::normalize(_4441) * ((dot(_4441, _4085) < 0.0) ? (-1.0) : 1.0)) + (_13445 - _3849));
            }
            else
            {
                _14282 = _13445;
            }
            _14281 = _14282;
        }
        else
        {
            _14281 = _13445;
        }
        float _4467 = fast::max(dot(_14281, _4085), 9.9999997473787516355514526367188e-05);
        float _4476 = dot(_14281, _4078);
        float _4477 = fast::clamp(_4476, 0.0, 1.0);
        float _4482 = fast::clamp(dot(_14281, _4090), 0.0, 1.0);
        float _4487 = fast::clamp(dot(_4085, _4090), 0.0, 1.0);
        float _14285;
        float _14286;
        if (_4433)
        {
            _14286 = fast::max(_4467, 0.5);
            _14285 = fast::max(_4487, 0.5);
        }
        else
        {
            _14286 = _4467;
            _14285 = _4487;
        }
        float3 _9940 = float3(1.0) - _4429;
        float3 _9943 = _4429 + (_9940 * powr(1.0 - _14285, 5.0));
        float _9950 = _4418 * _4418;
        float _9955 = _9950 - 1.0;
        float _9957 = ((_4482 * _4482) * _9955) + 1.0;
        float _9977 = 1.0 - _9950;
        float _9981 = sqrt(((_14286 * _14286) * _9977) + _9950);
        float3 _4533 = (((((float3(1.0) - _9943) * _4423) * fast::clamp(dot(_13445, _4078), 0.0, 1.0)) + (((_9943 * ((_9950 / ((3.1415927410125732421875 * _9957) * _9957)) * (0.5 / fast::max((_4477 * _9981) + (_14286 * sqrt(((_4477 * _4477) * _9977) + _9950)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4477)) * _4140) * _14297;
        float3 _14414;
        if (_4433)
        {
            _14414 = _4533 + (((((_4423 * _4140) * _14297) * _13330) * fast::clamp(-_4476, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4085, _4078), 0.0, 1.0), 3.0))));
        }
        else
        {
            _14414 = _4533;
        }
        float3 _14336;
        float2 _14360;
        float3 _14372;
        if (_296._m29.x > 0.5)
        {
            float4 _10014 = _2430.sample(_2432, (((float2(_14286, _14236) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _10073 = (_296._m29.z * _13445.x) - (_296._m29.w * _13445.z);
            float _10086 = (_296._m29.w * _13445.x) + (_296._m29.z * _13445.z);
            float _10104 = 1.09254801273345947265625 * _10073;
            spvUnsafeArray<float, 9> _12628 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13445.y, 0.48860299587249755859375 * _10086, 0.48860299587249755859375 * _10073, _10104 * _13445.y, (1.09254801273345947265625 * _13445.y) * _10086, 0.3153919875621795654296875 * (((3.0 * _10086) * _10086) - 1.0), _10104 * _10086, 0.546274006366729736328125 * ((_10073 * _10073) - (_13445.y * _13445.y)) });
            spvUnsafeArray<float, 9> _10018 = _12628;
            float3 _14318;
            _14318 = float3(0.0);
            for (int _14317 = 0; _14317 < 9; )
            {
                _14318 += (_2324.read(uint2((int2(496, 256) + int2(_14317, 0))), 0).xyz * _10018[_14317]);
                _14317++;
                continue;
            }
            float3 _4585 = reflect(-_4085, _14281);
            float _10199 = _4585.x;
            float _10204 = _4585.z;
            float2 _10236 = float2((precise::atan2((_296._m29.z * _10199) - (_296._m29.w * _10204), -((_296._m29.w * _10199) + (_296._m29.z * _10204))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4585.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _10168 = _14236 * 5.0;
            int _10171 = min(int(_10168), 4);
            float2 _10257 = (_10236 * float2(_2386[_10171].zw)) - float2(0.5);
            float2 _10259 = floor(_10257);
            float2 _10262 = _10257 - _10259;
            int _10265 = int(_10259.x);
            int _10268 = int(_10259.y);
            int _14321;
            if (_10265 < 0)
            {
                _14321 = _10265 + _2386[_10171].z;
            }
            else
            {
                _14321 = _10265;
            }
            int _14322;
            if (_14321 >= _2386[_10171].z)
            {
                _14322 = _14321 - _2386[_10171].z;
            }
            else
            {
                _14322 = _14321;
            }
            int _10288 = _14322 + 1;
            int _15461 = (_10288 == _2386[_10171].z) ? 0 : _10288;
            int _10303 = min((_10268 + 1), (_2386[_10171].w - 1));
            int _10305 = max(_10268, 0);
            float3 _10358 = float3(_10262.x);
            int _10178 = _10171 + 1;
            float2 _10390 = (_10236 * float2(_2386[_10178].zw)) - float2(0.5);
            float2 _10392 = floor(_10390);
            float2 _10395 = _10390 - _10392;
            int _10398 = int(_10392.x);
            int _10401 = int(_10392.y);
            int _14328;
            if (_10398 < 0)
            {
                _14328 = _10398 + _2386[_10178].z;
            }
            else
            {
                _14328 = _10398;
            }
            int _14329;
            if (_14328 >= _2386[_10178].z)
            {
                _14329 = _14328 - _2386[_10178].z;
            }
            else
            {
                _14329 = _14328;
            }
            int _10421 = _14329 + 1;
            int _15462 = (_10421 == _2386[_10178].z) ? 0 : _10421;
            int _10436 = min((_10401 + 1), (_2386[_10178].w - 1));
            int _10438 = max(_10401, 0);
            float3 _10491 = float3(_10395.x);
            float3 _10193 = mix(mix(mix(_2324.read(uint2((_2386[_10171].xy + int2(_14322, _10305))), 0).xyz, _2324.read(uint2((_2386[_10171].xy + int2(_15461, _10305))), 0).xyz, _10358), mix(_2324.read(uint2((_2386[_10171].xy + int2(_14322, _10303))), 0).xyz, _2324.read(uint2((_2386[_10171].xy + int2(_15461, _10303))), 0).xyz, _10358), float3(_10262.y)), mix(mix(_2324.read(uint2((_2386[_10178].xy + int2(_14329, _10438))), 0).xyz, _2324.read(uint2((_2386[_10178].xy + int2(_15462, _10438))), 0).xyz, _10491), mix(_2324.read(uint2((_2386[_10178].xy + int2(_14329, _10436))), 0).xyz, _2324.read(uint2((_2386[_10178].xy + int2(_15462, _10436))), 0).xyz, _10491), float3(_10395.y)), float3(_10168 - float(_10171))) * _296._m29.y;
            _14372 = fast::max(_14318, float3(0.0)) * _296._m29.y;
            _14360 = _10014.xy;
            _14336 = _10193;
        }
        else
        {
            float4 _10509 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14236) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10511 = _10509.x;
            float3 _10546 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13445.y * 0.5) + 0.5)) * _296._m8.w;
            _14372 = _10546;
            _14360 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10511 * _10511, exp2((-9.27999973297119140625) * _14286)) * _10511) + _10509.y)) + _10509.zw;
            _14336 = mix(mix(_296._m9.xyz, _296._m8.xyz, float3((reflect(-_4085, _14281).y * 0.5) + 0.5)) * _296._m8.w, _10546, float3(_14236));
        }
        bool _4617;
        if (_4144)
        {
            _4617 = _296._m33.z > 0.5;
        }
        else
        {
            _4617 = _4144;
        }
        float3 _14381;
        if (_4617)
        {
            float3 _14357;
            do
            {
                float _10625 = ((_296._m32.x * (1.0 - smoothstep(_296._m33.x * 0.5, _296._m33.x, abs(dot(_296._m31.xyz, in.m_3365) - _296._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4096, _296._m31.xyz))) * (1.0 - smoothstep(_296._m32.y * 0.5, _296._m32.y, _14236));
                if (_10625 <= 0.0)
                {
                    _14357 = _14336;
                    break;
                }
                float4 _10650 = _296._m30 * float4(in.m_3365 + ((_13445 - (_296._m31.xyz * dot(_13445, _296._m31.xyz))) * _296._m32.w), 1.0);
                float2 _10663 = ((float2(_10650.x, -_10650.y) / float2(_10650.w)) * 0.5) + float2(0.5);
                float _10667 = _296._m32.z * _14236;
                float3 _14355;
                float _14356;
                _14356 = 0.0;
                _14355 = float3(0.0);
                for (int _14354 = 0; _14354 < 12; )
                {
                    float _10674 = float(_14354);
                    float _10682 = _10674 * 2.3999631404876708984375;
                    float2 _10694 = _10663 + (float2(cos(_10682) * _296._m33.y, sin(_10682)) * (sqrt((_10674 + 0.5) * 0.083333335816860198974609375) * _10667));
                    float2 _10699 = fast::min(_10694, float2(1.0) - _10694);
                    float _10705 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10699.x, _10699.y));
                    float4 _10713 = _3678.sample(_2326, fast::clamp(_10694, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10715 = _10713.xyz;
                    _14356 += (_10713.w * _10705);
                    _14355 += ((_10715 / (float3(1.0) - fast::min(_10715, float3(0.99500000476837158203125)))) * _10705);
                    _14354++;
                    continue;
                }
                _14357 = mix(_14336, (_14355 * float3(0.083333335816860198974609375)) + (_14336 * (1.0 - (_14356 * 0.083333335816860198974609375))), float3(_10625));
                break;
            } while(false);
            _14381 = _14357;
        }
        else
        {
            _14381 = _14336;
        }
        float3 _4637 = (_4429 * _14360.x) + float3(_14360.y);
        float3 _4642 = (float3(1.0) - _4637) * _4423;
        float3 _4653 = _14414 + (((_4642 * _14372) + (_4637 * _14381)) * _14400);
        bool _14459;
        float2 _14460;
        float3 _14467;
        float3 _14474;
        float _14482;
        float3 _14491;
        float3 _14500;
        float _14510;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14510 = 1.0;
                _14500 = float3(0.0, 1.0, 0.0);
                _14491 = float3(0.0);
                _14482 = 1.0;
                _14474 = float3(0.0);
                _14467 = float3(0.0);
                _14460 = float2(0.0);
                _14459 = false;
                break;
            }
            int _10802 = int(_296._m35.x);
            int _10805 = int(_296._m35.y);
            int _10808 = _10802 * _10805;
            int _11065 = int(_296._m35.w + 0.5);
            float _10818 = float(1 << int(_296._m35.z));
            float2 _10820 = float2(int2(gl_FragCoord.xy)) / float2(_10818);
            int2 _10823 = int2(floor(_10820));
            float2 _10827 = _10820 - float2(_10823);
            float _10833 = length(_4084);
            float _10838 = fwidth(_10833);
            float _10846 = ((0.00999999977648258209228515625 * _10833) + 0.00999999977648258209228515625) + ((1.5 * _10838) * _10818);
            float _14418;
            float _14419;
            float3 _14420;
            float3 _14422;
            float _14425;
            float2 _14427;
            float3 _14429;
            float3 _14434;
            _14434 = float3(0.0);
            _14429 = float3(0.0);
            _14427 = float2(0.0);
            _14425 = 0.0;
            _14422 = float3(0.0);
            _14420 = float3(0.0);
            _14419 = 0.0;
            _14418 = 0.0;
            float _15327;
            float _15332;
            float3 _15337;
            float3 _15341;
            float _15344;
            float2 _15347;
            float3 _15349;
            float3 _15351;
            for (int _14417 = 0; _14417 < 4; _14434 = _15351, _14429 = _15349, _14427 = _15347, _14425 = _15344, _14422 = _15341, _14420 = _15337, _14419 = _15332, _14418 = _15327, _14417++)
            {
                int2 _10856 = int2(_14417 & 1, _14417 >> 1);
                int2 _10865 = min((_10823 + _10856), int2(_10802 - 1, _10805 - 1));
                int _10872 = (_10865.y * _10802) + _10865.x;
                if (abs(as_type<float>(_1683._m0[_10872] & 4294967040u) - _10833) > _10846)
                {
                    _15351 = _14434;
                    _15349 = _14429;
                    _15347 = _14427;
                    _15344 = _14425;
                    _15341 = _14422;
                    _15337 = _14420;
                    _15332 = _14419;
                    _15327 = _14418;
                    continue;
                }
                float2 _10891 = mix(float2(1.0) - _10827, _10827, float2(_10856));
                float _10897 = fast::max(_10891.x * _10891.y, 0.00999999977648258209228515625);
                float3 _15340;
                if ((_11065 & 1) != 0)
                {
                    float2 _10918 = unpack_snorm2x16_to_float(_1683._m0[_10808 + _10872]);
                    float _11071 = _10918.x;
                    float _11075 = _10918.y;
                    float _11077 = (1.0 - abs(_11071)) - abs(_11075);
                    float3 _11080 = float3(_11071, _11075, _11077);
                    float3 _14439;
                    if (_11077 < 0.0)
                    {
                        float2 _11099 = (float2(1.0) - abs(_11080.yx)) * float2((_11071 >= 0.0) ? 1.0 : (-1.0), (_11075 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13070 = _11080;
                        _13070.x = _11099.x;
                        _13070.y = _11099.y;
                        _14439 = _13070;
                    }
                    else
                    {
                        _14439 = _11080;
                    }
                    _15340 = _14420 + (fast::normalize(_14439) * _10897);
                }
                else
                {
                    _15340 = _14420;
                }
                float3 _15343;
                float _15346;
                if ((_11065 & 2) != 0)
                {
                    int _10932 = (2 * _10808) + _10872;
                    _15346 = _14425 + (_10897 * as_type<float>(_1683._m0[(3 * _10808) + _10872]));
                    _15343 = _14422 + ((float3(float(_1683._m0[_10932] & 511u), float((_1683._m0[_10932] >> uint(9)) & 511u), float((_1683._m0[_10932] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10932] >> uint(27)) - 24))) * _10897);
                }
                else
                {
                    _15346 = _14425;
                    _15343 = _14422;
                }
                float2 _15348;
                float3 _15350;
                float3 _15352;
                if ((_11065 & 4) != 0)
                {
                    float2 _10961 = float2(as_type<half2>(_1683._m0[(5 * _10808) + _10872]));
                    int _10969 = (4 * _10808) + _10872;
                    int _10983 = (6 * _10808) + _10872;
                    _15352 = _14434 + ((float3(float(_1683._m0[_10983] & 511u), float((_1683._m0[_10983] >> uint(9)) & 511u), float((_1683._m0[_10983] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10983] >> uint(27)) - 24))) * (_10897 * _10961.y));
                    _15350 = _14429 + ((float3(float(_1683._m0[_10969] & 511u), float((_1683._m0[_10969] >> uint(9)) & 511u), float((_1683._m0[_10969] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10969] >> uint(27)) - 24))) * (_10897 * _10961.x));
                    _15348 = _14427 + (_10961 * _10897);
                }
                else
                {
                    _15352 = _14434;
                    _15350 = _14429;
                    _15348 = _14427;
                }
                _15351 = _15352;
                _15349 = _15350;
                _15347 = _15348;
                _15344 = _15346;
                _15341 = _15343;
                _15337 = _15340;
                _15332 = _14419 + (_10897 * float(_1683._m0[_10872] & 255u));
                _15327 = _14418 + _10897;
            }
            if (_14418 < 9.9999997473787516355514526367188e-05)
            {
                _14510 = 1.0;
                _14500 = float3(0.0, 1.0, 0.0);
                _14491 = float3(0.0);
                _14482 = 1.0;
                _14474 = float3(0.0);
                _14467 = float3(0.0);
                _14460 = float2(0.0);
                _14459 = false;
                break;
            }
            float3 _14509;
            if (dot(_14420, _14420) > 9.9999999392252902907785028219223e-09)
            {
                _14509 = fast::normalize(_14420);
            }
            else
            {
                _14509 = float3(0.0, 1.0, 0.0);
            }
            float3 _14430;
            if (_14427.x > 9.9999997473787516355514526367188e-06)
            {
                _14430 = _14429 / float3(_14427.x);
            }
            else
            {
                _14430 = float3(0.0);
            }
            float3 _14435;
            if (_14427.y > 9.9999997473787516355514526367188e-06)
            {
                _14435 = _14434 / float3(_14427.y);
            }
            else
            {
                _14435 = float3(0.0);
            }
            _14510 = _14419 / (255.0 * _14418);
            _14500 = _14509;
            _14491 = _14422 / float3(_14418);
            _14482 = _14425 / _14418;
            _14474 = _14430;
            _14467 = _14435;
            _14460 = _14427 / float2(_14418);
            _14459 = true;
            break;
        } while(false);
        float3 _14740;
        if (_14459)
        {
            bool _11193;
            int _11230;
            float3 _14521;
            do
            {
                _11230 = int(_296._m35.w + 0.5);
                _11193 = (_11230 & 1) != 0;
                float3 _14520;
                if (_11193)
                {
                    _14520 = fast::max(float3(_14510), ((((((_4423 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14510) + ((_4423 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14510) + ((_4423 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14510);
                }
                else
                {
                    _14520 = float3(1.0);
                }
                float3 _11204 = _14372 * _14520;
                if ((_11230 & 2) == 0)
                {
                    _14521 = _11204;
                    break;
                }
                _14521 = mix(_11204, _14491 + (_11204 * _14482), float3(_296._m36.y));
                break;
            } while(false);
            float3 _14561;
            do
            {
                float3 _14560;
                if (_11193)
                {
                    float _11284 = sqrt(fast::clamp(1.0 - _14510, 0.0, 1.0));
                    _14560 = _14381 * smoothstep((_11284 - 0.20000000298023223876953125) - _14236, _11284, dot(_14500, reflect(-_4085, _14281)));
                }
                else
                {
                    _14560 = _14381;
                }
                if ((_11230 & 4) == 0)
                {
                    _14561 = _14560;
                    break;
                }
                float _11306 = fast::max(_296._m36.w, 0.00999999977648258209228515625);
                float _11311 = fast::clamp(_14236 / (0.5 * _11306), 0.0, 1.0);
                _14561 = mix(_14560, mix(_14474, _14467, float3(_11311)), float3(fast::clamp((mix(_14460.x, _14460.y, _11311) * (1.0 - smoothstep(0.60000002384185791015625 * _11306, _11306, _14236))) * _296._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _14740 = _4653 + (((_4642 * (_14521 - _14372)) + (_4637 * (_14561 - _14381))) * _14400);
        }
        else
        {
            _14740 = _4653;
        }
        float3 _14935;
        if (_296._m13.w > 0.5)
        {
            float2 _11376 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _11404 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _11376.y) * _296._m13.x) + _11376.x);
            uint _11406 = _11404 >> uint(2);
            uint _11408 = _11404 & 3u;
            uint _11412 = _3493._m0[_11406][_11408] & 65535u;
            uint _11414 = _3493._m0[_11406][_11408] >> uint(16);
            float3 _14739;
            _14739 = _14740;
            float3 _4804;
            spvUnsafeArray<float2, 3> _11978;
            spvUnsafeArray<float2, 3> _11979;
            spvUnsafeArray<float2, 3> _12341;
            spvUnsafeArray<float2, 3> _12342;
            for (uint _14590 = _11412; _14590 < (_11412 + _11414); _14739 = _4804, _14590++)
            {
                uint _11420 = _14590 / 3u;
                uint _11433 = (_3514._m0[_11420 >> uint(2)][_11420 & 3u] >> ((_14590 - (_11420 * 3u)) * 10u)) & 1023u;
                float3 _11450 = _3358._m0[_11433].xyz - in.m_3365;
                float _11453 = dot(_11450, _11450);
                float _11457 = _11453 * _3358._m0[_11433].w;
                float _11462 = fast::clamp(1.0 - (_11457 * _11457), 0.0, 1.0);
                float3 _11467 = _11450 * rsqrt(fast::max(_11453, 9.9999999392252902907785028219223e-09));
                float _11485 = fast::clamp((dot(-_11467, _3400._m0[_11433].xyz) * _3392._m0[_11433].w) + _3400._m0[_11433].w, 0.0, 1.0);
                float3 _11498 = _3392._m0[_11433].xyz * ((((_11462 * _11462) * _11485) * _11485) / fast::max(_11453, 9.9999997473787516355514526367188e-05));
                float3 _14737;
                if (_4101)
                {
                    float _14627;
                    do
                    {
                        uint _11536 = uint(_296._m21.z);
                        if (_11433 < _11536)
                        {
                            float _11558 = _296._m26[_11433].z * fast::max((_296._m15[_11433] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _11582 = _296._m15[_11433] * float4((in.m_3365 + (_4096 * (_11558 * _296._m25.x))) + (_11467 * (_11558 * _296._m25.y)), 1.0);
                            float _11584 = _11582.w;
                            if (_11584 <= 0.0)
                            {
                                _14627 = 1.0;
                                break;
                            }
                            float3 _11593 = _11582.xyz / float3(_11584);
                            float _11595 = _11593.x;
                            bool _11596 = _11595 < 0.0;
                            bool _11603;
                            if (!_11596)
                            {
                                _11603 = _11595 > 1.0;
                            }
                            else
                            {
                                _11603 = _11596;
                            }
                            bool _11610;
                            if (!_11603)
                            {
                                _11610 = _11593.y < 0.0;
                            }
                            else
                            {
                                _11610 = _11603;
                            }
                            bool _11617;
                            if (!_11610)
                            {
                                _11617 = _11593.y > 1.0;
                            }
                            else
                            {
                                _11617 = _11610;
                            }
                            bool _11624;
                            if (!_11617)
                            {
                                _11624 = _11593.z > 1.0;
                            }
                            else
                            {
                                _11624 = _11617;
                            }
                            if (_11624)
                            {
                                _14627 = 1.0;
                                break;
                            }
                            float _11630 = _11593.z;
                            float2 _11803 = _296._m26[_11433].xy + (_11593.xy * _296._m23.zw);
                            float2 _11816 = _296._m22.xy * 0.5;
                            float4 _11829 = float4(_296._m26[_11433].xy + _11816, (_296._m26[_11433].xy + _296._m23.zw) - _11816);
                            float _14625;
                            do
                            {
                                int _11846 = int(_296._m25.z);
                                if (_11846 > 0)
                                {
                                    float2 _11880 = _296._m22.xy * _296._m25.w;
                                    float _11882 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11890 = 1.0 / float(_11846);
                                    float _14623;
                                    float _14624;
                                    float2 _14626;
                                    _14626 = float2(cos(_11882), sin(_11882));
                                    _14624 = 0.0;
                                    _14623 = 0.0;
                                    for (int _14622 = 0; _14622 < _11846; )
                                    {
                                        float _11901 = (float(_14622) + 0.5) * _11890;
                                        float2 _11905 = _14626 * sqrt(_11901);
                                        float _11908 = 1.0 - (0.5 * _11901);
                                        _14626 = float2((_14626.x * (-0.7373688220977783203125)) - (_14626.y * 0.675490319728851318359375), (_14626.x * 0.675490319728851318359375) + (_14626.y * (-0.7373688220977783203125)));
                                        _14624 += _11908;
                                        _14623 += (_11908 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_11803 + (_11905 * _11880), _11829.xy, _11829.zw), _11630).xy, _11630));
                                        _14622++;
                                        continue;
                                    }
                                    _14625 = _14623 / _14624;
                                    break;
                                }
                                float _14621;
                                do
                                {
                                    int _11994 = int(_296._m22.z);
                                    if (_11994 <= 0)
                                    {
                                        float2 _12004 = fast::clamp(_11803, _11829.xy, _11829.zw);
                                        _14621 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_12004, _11630).xy, _11630);
                                        break;
                                    }
                                    float2 _12017 = (_11803 / _296._m22.xy) + float2(0.5);
                                    float2 _12018 = floor(_12017);
                                    float2 _12023 = _12017 - _12018;
                                    float2 _12026 = _12018 - float2(0.5);
                                    bool _12030 = _11994 == 1;
                                    if (_12030)
                                    {
                                        float2 _12033 = _12023 * 2.0;
                                        _11978[0] = float2(3.0) - _12033;
                                        _11978[1] = float2(1.0) + _12033;
                                        _11979[0] = ((float2(2.0) - _12023) / _11978[0]) - float2(1.0);
                                        _11979[1] = (_12023 / _11978[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12060 = _12023 * 3.0;
                                        _11978[0] = float2(4.0) - _12060;
                                        _11978[1] = float2(7.0);
                                        _11978[2] = float2(1.0) + _12060;
                                        _11979[0] = ((float2(3.0) - (_12023 * 2.0)) / _11978[0]) - float2(2.0);
                                        _11979[1] = (float2(3.0) + _12023) / _11978[1];
                                        _11979[2] = (_12023 / _11978[2]) + float2(2.0);
                                    }
                                    int _15464 = _12030 ? 2 : 3;
                                    int _14611;
                                    float _14614;
                                    _14614 = 0.0;
                                    _14611 = 0;
                                    float _14620;
                                    for (; _14611 < _15464; _14614 = _14620, _14611++)
                                    {
                                        _14620 = _14614;
                                        for (int _14617 = 0; _14617 < _15464; )
                                        {
                                            _14620 += ((_11978[_14617].x * _11978[_14611].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12026 + float2(_11979[_14617].x, _11979[_14611].y)), _11829.xy, _11829.zw), _11630).xy, _11630));
                                            _14617++;
                                            continue;
                                        }
                                    }
                                    _14621 = _14614 * (_12030 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14625 = _14621;
                                break;
                            } while(false);
                            _14627 = _14625;
                            break;
                        }
                        uint _11642 = _11433 - _11536;
                        if (_11642 >= uint(_296._m21.w))
                        {
                            _14627 = 1.0;
                            break;
                        }
                        float _11663 = _296._m27[_11642].w * length(in.m_3365 - _296._m27[_11642].xyz);
                        float3 _11681 = ((in.m_3365 + (_4096 * (_11663 * _296._m25.x))) + (_11467 * (_11663 * _296._m25.y))) - _296._m27[_11642].xyz;
                        float3 _11683 = abs(_11681);
                        float _11685 = _11683.x;
                        float _11687 = _11683.y;
                        bool _11688 = _11685 >= _11687;
                        bool _11696;
                        if (_11688)
                        {
                            _11696 = _11685 >= _11683.z;
                        }
                        else
                        {
                            _11696 = _11688;
                        }
                        float _14591;
                        int _14593;
                        if (_11696)
                        {
                            _14593 = (_11681.x > 0.0) ? 0 : 1;
                            _14591 = _11685;
                        }
                        else
                        {
                            float _11708 = _11683.z;
                            bool _11709 = _11687 >= _11708;
                            int _14594;
                            if (_11709)
                            {
                                _14594 = (_11681.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14594 = (_11681.z > 0.0) ? 4 : 5;
                            }
                            _14593 = _14594;
                            _14591 = _11709 ? _11687 : _11708;
                        }
                        if (_14591 <= 0.0)
                        {
                            _14627 = 1.0;
                            break;
                        }
                        float2 _11746 = float2(dot(_11681, _1217[_14593]), dot(_11681, _1226[_14593])) / float2(_14591 * _296._m24.z);
                        float _11753 = _296._m28[_11642].z + (_296._m28[_11642].w / _14591);
                        if (_11753 > 1.0)
                        {
                            _14627 = 1.0;
                            break;
                        }
                        float2 _11771 = _296._m28[_11642].xy + (float2(float(spvSMod(_14593, 3)), float(_14593 / 3)) * _296._m24.xy);
                        float2 _12166 = _11771 + (float2(0.5 + (0.5 * _11746.x), 0.5 - (0.5 * _11746.y)) * _296._m24.xy);
                        float2 _12179 = _296._m22.xy * 0.5;
                        float4 _12192 = float4(_11771 + _12179, (_11771 + _296._m24.xy) - _12179);
                        float _14609;
                        do
                        {
                            int _12209 = int(_296._m25.z);
                            if (_12209 > 0)
                            {
                                float2 _12243 = _296._m22.xy * _296._m25.w;
                                float _12245 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12253 = 1.0 / float(_12209);
                                float _14607;
                                float _14608;
                                float2 _14610;
                                _14610 = float2(cos(_12245), sin(_12245));
                                _14608 = 0.0;
                                _14607 = 0.0;
                                for (int _14606 = 0; _14606 < _12209; )
                                {
                                    float _12264 = (float(_14606) + 0.5) * _12253;
                                    float2 _12268 = _14610 * sqrt(_12264);
                                    float _12271 = 1.0 - (0.5 * _12264);
                                    _14610 = float2((_14610.x * (-0.7373688220977783203125)) - (_14610.y * 0.675490319728851318359375), (_14610.x * 0.675490319728851318359375) + (_14610.y * (-0.7373688220977783203125)));
                                    _14608 += _12271;
                                    _14607 += (_12271 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12166 + (_12268 * _12243), _12192.xy, _12192.zw), _11753).xy, _11753));
                                    _14606++;
                                    continue;
                                }
                                _14609 = _14607 / _14608;
                                break;
                            }
                            float _14605;
                            do
                            {
                                int _12357 = int(_296._m22.z);
                                if (_12357 <= 0)
                                {
                                    _14605 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12166, _12192.xy, _12192.zw), _11753).xy, _11753);
                                    break;
                                }
                                float2 _12380 = (_12166 / _296._m22.xy) + float2(0.5);
                                float2 _12381 = floor(_12380);
                                float2 _12386 = _12380 - _12381;
                                float2 _12389 = _12381 - float2(0.5);
                                bool _12393 = _12357 == 1;
                                if (_12393)
                                {
                                    float2 _12396 = _12386 * 2.0;
                                    _12341[0] = float2(3.0) - _12396;
                                    _12341[1] = float2(1.0) + _12396;
                                    _12342[0] = ((float2(2.0) - _12386) / _12341[0]) - float2(1.0);
                                    _12342[1] = (_12386 / _12341[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12423 = _12386 * 3.0;
                                    _12341[0] = float2(4.0) - _12423;
                                    _12341[1] = float2(7.0);
                                    _12341[2] = float2(1.0) + _12423;
                                    _12342[0] = ((float2(3.0) - (_12386 * 2.0)) / _12341[0]) - float2(2.0);
                                    _12342[1] = (float2(3.0) + _12386) / _12341[1];
                                    _12342[2] = (_12386 / _12341[2]) + float2(2.0);
                                }
                                int _15467 = _12393 ? 2 : 3;
                                int _14595;
                                float _14598;
                                _14598 = 0.0;
                                _14595 = 0;
                                float _14604;
                                for (; _14595 < _15467; _14598 = _14604, _14595++)
                                {
                                    _14604 = _14598;
                                    for (int _14601 = 0; _14601 < _15467; )
                                    {
                                        _14604 += ((_12341[_14601].x * _12341[_14595].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12389 + float2(_12342[_14601].x, _12342[_14595].y)), _12192.xy, _12192.zw), _11753).xy, _11753));
                                        _14601++;
                                        continue;
                                    }
                                }
                                _14605 = _14598 * (_12393 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14609 = _14605;
                            break;
                        } while(false);
                        _14627 = _14609;
                        break;
                    } while(false);
                    _14737 = _11498 * _14627;
                }
                else
                {
                    _14737 = _11498;
                }
                float3 _4756 = fast::normalize(_11467 + _4085);
                float _4761 = fast::clamp(dot(_13445, _11467), 0.0, 1.0);
                float _4766 = fast::clamp(dot(_13445, _4756), 0.0, 1.0);
                float3 _12528 = _4429 + (_9940 * powr(1.0 - fast::clamp(dot(_4085, _4756), 0.0, 1.0), 5.0));
                float _12542 = ((_4766 * _4766) * _9955) + 1.0;
                _4804 = _14739 + (((((float3(1.0) - _12528) * _4423) + ((_12528 * ((_9950 / ((3.1415927410125732421875 * _12542) * _12542)) * (0.5 / fast::max((_4761 * _9981) + (_14286 * sqrt(((_4761 * _4761) * _9977) + _9950)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4761) * _14737);
            }
            _14935 = _14739;
        }
        else
        {
            _14935 = _14740;
        }
        _14931 = _14935;
    }
    float4 _4821 = _4816.sample(_2326, _3745);
    float _4839 = -length(_4084);
    float _14999;
    if (_296._m9.w != 0.0)
    {
        float _4863 = _296._m9.w * (in.m_3365 - _296._m6.xyz).y;
        float _14996;
        if (abs(_4863) < 9.9999997473787516355514526367188e-05)
        {
            _14996 = 1.0 - (0.5 * _4863);
        }
        else
        {
            _14996 = (1.0 - exp(fast::min(-_4863, 60.0))) / _4863;
        }
        _14999 = 1.0 - exp((_4839 * (_296._m7.w * exp(fast::min((-_296._m9.w) * (_296._m6.y - _296._m6.w), 30.0)))) * _14996);
    }
    else
    {
        _14999 = 1.0 - exp(_4839 * _296._m7.w);
    }
    float3 _4914 = mix(mix(_14931, _14245, float3(_2675._m1.y)) + ((_2675._m5.xyz * _4821.xyz) * (float3(1.0) + in.m_4098.yzw)), _296._m7.xyz, float3(_14999));
    float3 _15000;
    if (_296._m33.w > 0.5)
    {
        _15000 = _4914 / (float3(1.0) + _4914);
    }
    else
    {
        _15000 = _4914;
    }
    out.m_4926 = float4(_15000, in.m_3764.w);
    float2 _15153;
    do
    {
        if (in.m_4936.w <= 0.0)
        {
            _15153 = float2(0.0);
            break;
        }
        _15153 = ((in.m_4936.xy / float2(in.m_4936.w)) - (in.m_4935.xy / float2(in.m_4935.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4934 = _15153;
    return out;
}

