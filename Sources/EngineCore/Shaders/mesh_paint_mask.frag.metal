// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ba820f8d0f9bcf96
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

constant float3 _13190 = {};
constant float2 _13228 = {};
constant float4 _13243 = {};

constant spvUnsafeArray<float3, 4> _900 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1217 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1226 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2386 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4945 [[color(0)]];
    float2 m_4953 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3365 [[user(locn0)]];
    float3 m_2744 [[user(locn1)]];
    float2 m_3731 [[user(locn2)]];
    float4 m_3764 [[user(locn3)]];
    float3 m_2778 [[user(locn4)]];
    float4 m_4107 [[user(locn5)]];
    float4 m_4954 [[user(locn6)]];
    float4 m_4955 [[user(locn7)]];
    float4 m_2749 [[user(locn8)]];
    float4 m_3797 [[user(locn9)]];
    float4 m_4400 [[user(locn10)]];
    float3 m_2884 [[user(locn11)]];
    float3 m_2886 [[user(locn12)]];
    float3 m_2888 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2673& _2675 [[buffer(2)]], constant _3356& _3358 [[buffer(3)]], constant _3390& _3392 [[buffer(4)]], constant _3398& _3400 [[buffer(5)]], constant _3491& _3493 [[buffer(6)]], constant _3512& _3514 [[buffer(7)]], constant _294& _296 [[buffer(15)]], const device _1419& _1421 [[buffer(22)]], const device _1681& _1683 [[buffer(24)]], texture2d<float> _316 [[texture(0)]], texture2d<float> _3755 [[texture(1)]], texture2d<float> _4186 [[texture(2)]], texture2d<float> _3140 [[texture(3)]], texture2d<float> _3678 [[texture(4)]], texture2d<float> _4832 [[texture(5)]], texture2d<float> _2324 [[texture(6)]], texture2d<float> _2430 [[texture(7)]], sampler _316Smplr [[sampler(0)]], sampler _2326 [[sampler(1)]], sampler _2432 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3745 = float2(dot(_2675._m2.xy, in.m_3731) + _2675._m2.z, dot(_2675._m3.xy, in.m_3731) + _2675._m3.z);
    bool _3749 = _2675._m7.x > 0.0;
    float4 _13159;
    float3 _13177;
    float3 _13197;
    float2 _13216;
    float4 _13235;
    float2 _13260;
    float4 _13280;
    float2 _13307;
    float4 _13329;
    if (_3749)
    {
        float3 _5095 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * fast::normalize(in.m_2744));
        float3 _5101 = fast::max(abs(_5095) - float3(0.5), float3(0.0));
        float3 _5104 = _5101 * _5101;
        float3 _5116 = _5104 / float3(fast::max((_5104.x + _5104.y) + _5104.z, 9.9999999392252902907785028219223e-09));
        float3 _5119 = in.m_2778 * _2675._m7.x;
        float3 _5121 = dfdx(in.m_2778);
        float3 _5123 = _5121 * _2675._m7.x;
        float3 _5125 = dfdy(in.m_2778);
        float3 _5127 = _5125 * _2675._m7.x;
        bool _5186 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float2 _13147;
        if (_5186)
        {
            _13147 = _5119.yz;
        }
        else
        {
            _13147 = float2(_5119.z, -_5119.y);
        }
        float2 _5135 = _13147 + _2675._m7.zw;
        bool _5203 = _2675._m7.y > 1.5;
        float2 _13148;
        if (_5203)
        {
            _13148 = _5119.zx;
        }
        else
        {
            _13148 = _5119.xz;
        }
        float2 _5140 = _13148 + _2675._m7.zw;
        float2 _13149;
        if (_5186)
        {
            _13149 = _5119.yx;
        }
        else
        {
            _13149 = float2(_5119.x, -_5119.y);
        }
        float2 _5145 = _13149 + _2675._m7.zw;
        float2 _13150;
        if (_5186)
        {
            _13150 = _5123.yz;
        }
        else
        {
            _13150 = float2(_5123.z, -_5123.y);
        }
        float2 _13151;
        if (_5186)
        {
            _13151 = _5127.yz;
        }
        else
        {
            _13151 = float2(_5127.z, -_5127.y);
        }
        float4 _5156 = float4(_13150, _13151);
        float2 _13152;
        if (_5203)
        {
            _13152 = _5123.zx;
        }
        else
        {
            _13152 = _5123.xz;
        }
        float2 _13153;
        if (_5203)
        {
            _13153 = _5127.zx;
        }
        else
        {
            _13153 = _5127.xz;
        }
        float4 _5167 = float4(_13152, _13153);
        float2 _13154;
        if (_5186)
        {
            _13154 = _5123.yx;
        }
        else
        {
            _13154 = float2(_5123.x, -_5123.y);
        }
        float2 _13155;
        if (_5186)
        {
            _13155 = _5127.yx;
        }
        else
        {
            _13155 = float2(_5127.x, -_5127.y);
        }
        float4 _5178 = float4(_13154, _13155);
        float _5342 = _5116.x;
        float4 _13156;
        if (_5342 > 0.0)
        {
            _13156 = _3755.sample(_2326, _5135, gradient2d(_5156.xy, _5156.zw)) * _5342;
        }
        else
        {
            _13156 = float4(0.0);
        }
        float _5361 = _5116.y;
        float4 _13157;
        if (_5361 > 0.0)
        {
            _13157 = _13156 + (_3755.sample(_2326, _5140, gradient2d(_5167.xy, _5167.zw)) * _5361);
        }
        else
        {
            _13157 = _13156;
        }
        float _5380 = _5116.z;
        float4 _13158;
        if (_5380 > 0.0)
        {
            _13158 = _13157 + (_3755.sample(_2326, _5145, gradient2d(_5178.xy, _5178.zw)) * _5380);
        }
        else
        {
            _13158 = _13157;
        }
        _13329 = _5178;
        _13307 = _5145;
        _13280 = _5167;
        _13260 = _5140;
        _13235 = _5156;
        _13216 = _5135;
        _13197 = _5116;
        _13177 = _5095;
        _13159 = _13158;
    }
    else
    {
        _13329 = _13243;
        _13307 = _13228;
        _13280 = _13243;
        _13260 = _13228;
        _13235 = _13243;
        _13216 = _13228;
        _13197 = _13190;
        _13177 = _13190;
        _13159 = _3755.sample(_2326, _3745);
    }
    if ((_2675._m0.w * _13159.w) < _2675._m6.x)
    {
        discard_fragment();
    }
    float3 _3801 = ((in.m_3764.xyz * _2675._m0.xyz) * _13159.xyz) * in.m_3797.xyz;
    float3 _13162;
    if (_2675._m1.x > 0.5)
    {
        float2 _3816 = floor(in.m_3365.xz * float2(0.5));
        _13162 = _3801 * ((mod(abs(_3816.x + _3816.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _13162 = _3801;
    }
    float3 _13534;
    float _14123;
    float2 _14197;
    if (_2675._m3.w > 0.5)
    {
        float3 _5457;
        float2 _5464;
        float _13160;
        do
        {
            float3 _5428 = float4(_2675._m2.w, _2675._m3.w, 0.0, 0.0).xyy;
            float3 _5431 = floor(_5428 * float3(1.52587890625e-05));
            float3 _5436 = _5428 - (_5431 * 65536.0);
            float3 _5439 = floor(_5436 * float3(0.00390625));
            float3 _5447 = _5436 - (_5439 * 256.0);
            _5457 = (float3(_5447.x, _5439.x, _5431.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5464 = float2(_5447.y, _5439.y) * float2(0.0039215688593685626983642578125);
            float _5467 = _5431.y - 128.0;
            float _5473 = floor(_5467 * 0.03125) * 0.3333333432674407958984375;
            float3 _5479 = fast::normalize(in.m_2744);
            float _5483 = dot(_5479, in.m_2749.xyz);
            float _5495 = (_5483 / fast::max(length(in.m_2749.xyz - (_5479 * _5483)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5495) < (-2.0))
            {
                _13160 = 0.0;
                break;
            }
            float3 _5503 = in.m_2778 * (4.0 * exp2(mod(_5467, 32.0) * 0.3333333432674407958984375));
            float3 _5547 = floor(_5503);
            float3 _5550 = _5503 - _5547;
            float3 _5558 = (_5550 * _5550) * (float3(3.0) - (_5550 * 2.0));
            uint3 _5625 = uint3(int3(_5547));
            uint _5638 = (((_5625.x * 1597334677u) ^ (_5625.y * 3812015801u)) ^ (_5625.z * 2798796415u)) * 1597334677u;
            uint3 _5653 = uint3(int3(_5547 + float3(1.0, 0.0, 0.0)));
            uint _5666 = (((_5653.x * 1597334677u) ^ (_5653.y * 3812015801u)) ^ (_5653.z * 2798796415u)) * 1597334677u;
            float _5567 = _5558.x;
            uint3 _5681 = uint3(int3(_5547 + float3(0.0, 1.0, 0.0)));
            uint _5694 = (((_5681.x * 1597334677u) ^ (_5681.y * 3812015801u)) ^ (_5681.z * 2798796415u)) * 1597334677u;
            uint3 _5709 = uint3(int3(_5547 + float3(1.0, 1.0, 0.0)));
            uint _5722 = (((_5709.x * 1597334677u) ^ (_5709.y * 3812015801u)) ^ (_5709.z * 2798796415u)) * 1597334677u;
            float _5583 = _5558.y;
            uint3 _5737 = uint3(int3(_5547 + float3(0.0, 0.0, 1.0)));
            uint _5750 = (((_5737.x * 1597334677u) ^ (_5737.y * 3812015801u)) ^ (_5737.z * 2798796415u)) * 1597334677u;
            uint3 _5765 = uint3(int3(_5547 + float3(1.0, 0.0, 1.0)));
            uint _5778 = (((_5765.x * 1597334677u) ^ (_5765.y * 3812015801u)) ^ (_5765.z * 2798796415u)) * 1597334677u;
            uint3 _5793 = uint3(int3(_5547 + float3(0.0, 1.0, 1.0)));
            uint _5806 = (((_5793.x * 1597334677u) ^ (_5793.y * 3812015801u)) ^ (_5793.z * 2798796415u)) * 1597334677u;
            uint3 _5821 = uint3(int3(_5547 + float3(1.0)));
            uint _5834 = (((_5821.x * 1597334677u) ^ (_5821.y * 3812015801u)) ^ (_5821.z * 2798796415u)) * 1597334677u;
            float3 _5509 = (_5503 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5860 = floor(_5509);
            float3 _5863 = _5509 - _5860;
            float3 _5871 = (_5863 * _5863) * (float3(3.0) - (_5863 * 2.0));
            uint3 _5938 = uint3(int3(_5860));
            uint _5951 = (((_5938.x * 1597334677u) ^ (_5938.y * 3812015801u)) ^ (_5938.z * 2798796415u)) * 1597334677u;
            uint3 _5966 = uint3(int3(_5860 + float3(1.0, 0.0, 0.0)));
            uint _5979 = (((_5966.x * 1597334677u) ^ (_5966.y * 3812015801u)) ^ (_5966.z * 2798796415u)) * 1597334677u;
            float _5880 = _5871.x;
            uint3 _5994 = uint3(int3(_5860 + float3(0.0, 1.0, 0.0)));
            uint _6007 = (((_5994.x * 1597334677u) ^ (_5994.y * 3812015801u)) ^ (_5994.z * 2798796415u)) * 1597334677u;
            uint3 _6022 = uint3(int3(_5860 + float3(1.0, 1.0, 0.0)));
            uint _6035 = (((_6022.x * 1597334677u) ^ (_6022.y * 3812015801u)) ^ (_6022.z * 2798796415u)) * 1597334677u;
            float _5896 = _5871.y;
            uint3 _6050 = uint3(int3(_5860 + float3(0.0, 0.0, 1.0)));
            uint _6063 = (((_6050.x * 1597334677u) ^ (_6050.y * 3812015801u)) ^ (_6050.z * 2798796415u)) * 1597334677u;
            uint3 _6078 = uint3(int3(_5860 + float3(1.0, 0.0, 1.0)));
            uint _6091 = (((_6078.x * 1597334677u) ^ (_6078.y * 3812015801u)) ^ (_6078.z * 2798796415u)) * 1597334677u;
            uint3 _6106 = uint3(int3(_5860 + float3(0.0, 1.0, 1.0)));
            uint _6119 = (((_6106.x * 1597334677u) ^ (_6106.y * 3812015801u)) ^ (_6106.z * 2798796415u)) * 1597334677u;
            uint3 _6134 = uint3(int3(_5860 + float3(1.0)));
            uint _6147 = (((_6134.x * 1597334677u) ^ (_6134.y * 3812015801u)) ^ (_6134.z * 2798796415u)) * 1597334677u;
            float _5514 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5473);
            float _5518 = ((mix(mix(mix(float((_5638 ^ (_5638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5666 ^ (_5666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5567), mix(float((_5694 ^ (_5694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5722 ^ (_5722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5567), _5583), mix(mix(float((_5750 ^ (_5750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5778 ^ (_5778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5567), mix(float((_5806 ^ (_5806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5834 ^ (_5834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5567), _5583), _5558.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5951 ^ (_5951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5979 ^ (_5979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), mix(float((_6007 ^ (_6007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6035 ^ (_6035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), _5896), mix(mix(float((_6063 ^ (_6063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6091 ^ (_6091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), mix(float((_6119 ^ (_6119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6147 ^ (_6147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), _5896), _5871.z) * 0.3499999940395355224609375)) - 0.5;
            _13160 = smoothstep(-_5514, _5514, (_5495 + (-24.450000762939453125)) + (_5518 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5473)));
            break;
        } while(false);
        _14197 = _5464;
        _14123 = _13160;
        _13534 = mix(_13162, (in.m_3764.xyz * _5457) * mix(float3(1.0), _13159.xyz * 2.0, float3(0.5)), float3(_13160));
    }
    else
    {
        _14197 = float2(0.0);
        _14123 = 0.0;
        _13534 = _13162;
    }
    float3 _3858 = fast::normalize(in.m_2744);
    bool _3862 = _2675._m6.w < (-0.5);
    float3 _13166;
    float3 _13174;
    float4 _14006;
    if (_3862)
    {
        float4 _3872 = _3678.sample(_2326, in.m_3731);
        float3 _3882 = in.m_2749.xyz - (_3858 * dot(_3858, in.m_2749.xyz));
        float3 _13165;
        if (dot(_3882, _3882) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3891 = fast::normalize(_3882);
            _13165 = fast::normalize(((_3891 * ((_3872.x * 2.0) - 1.0)) + ((cross(_3858, _3891) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * ((_3872.y * 2.0) - 1.0))) + (_3858 * ((_3872.z * 2.0) - 1.0)));
        }
        else
        {
            _13165 = _3858;
        }
        float3 _13192;
        if (_3749)
        {
            _13192 = fast::normalize(transpose(float3x3(in.m_2884, in.m_2886, in.m_2888)) * _13165);
        }
        else
        {
            _13192 = _13177;
        }
        _14006 = _3872;
        _13174 = _13192;
        _13166 = _13165;
    }
    else
    {
        _14006 = float4(0.5, 0.5, 1.0, 1.0);
        _13174 = _13177;
        _13166 = _3858;
    }
    bool _3947 = _2675._m6.y > 0.5;
    float3 _13352;
    if (_3947 && _3749)
    {
        bool _6194 = (_2675._m7.y > 0.5) && (_2675._m7.y < 1.5);
        float3 _6197 = sign(_13174 + float3(9.9999999747524270787835121154785e-07));
        float3 _13298;
        if (_13197.x > 0.0)
        {
            bool3 _6203 = bool3(_6194);
            float3 _6204 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6203);
            float3 _6207 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6203);
            float3 _6212 = float3(_6197.x, 0.0, 0.0);
            float4 _6325 = _3140.sample(_2326, _13216, gradient2d(_13235.xy, _13235.zw));
            float3 _13248;
            if (_2675._m6.z > 0.5)
            {
                float2 _13247;
                if (_2675._m6.z > 1.5)
                {
                    _13247 = _6325.xw;
                }
                else
                {
                    _13247 = _6325.xy;
                }
                float2 _6387 = (_13247 * 2.0) - float2(1.0);
                _13248 = float3(_6387, sqrt(fast::clamp(1.0 - dot(_6387, _6387), 0.0, 1.0)));
            }
            else
            {
                _13248 = (_6325.xyz * 2.0) - float3(1.0);
            }
            float2 _6409 = _13248.xy * _2675._m4.z;
            float3 _12824 = _13248;
            _12824.x = _6409.x;
            _12824.y = _6409.y;
            float3 _6337 = float3(dot(_13174, _6204), dot(_13174, _6207), dot(_13174, _6212)) + float3(0.0, 0.0, 1.0);
            float3 _6339 = _12824 * float3(-1.0, -1.0, 1.0);
            float3 _6350 = ((_6337 * dot(_6337, _6339)) / float3(_6337.z)) - _6339;
            _13298 = (((_6204 * _6350.x) + (_6207 * _6350.y)) + (_6212 * _6350.z)) * _13197.x;
        }
        else
        {
            _13298 = float3(0.0);
        }
        float3 _13347;
        if (_13197.y > 0.0)
        {
            bool3 _6228 = bool3(_2675._m7.y > 1.5);
            float3 _6229 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6228);
            float3 _6233 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6228);
            float3 _6238 = float3(0.0, _6197.y, 0.0);
            float4 _6430 = _3140.sample(_2326, _13260, gradient2d(_13280.xy, _13280.zw));
            float3 _13292;
            if (_2675._m6.z > 0.5)
            {
                float2 _13291;
                if (_2675._m6.z > 1.5)
                {
                    _13291 = _6430.xw;
                }
                else
                {
                    _13291 = _6430.xy;
                }
                float2 _6492 = (_13291 * 2.0) - float2(1.0);
                _13292 = float3(_6492, sqrt(fast::clamp(1.0 - dot(_6492, _6492), 0.0, 1.0)));
            }
            else
            {
                _13292 = (_6430.xyz * 2.0) - float3(1.0);
            }
            float2 _6514 = _13292.xy * _2675._m4.z;
            float3 _12835 = _13292;
            _12835.x = _6514.x;
            _12835.y = _6514.y;
            float3 _6442 = float3(dot(_13174, _6229), dot(_13174, _6233), dot(_13174, _6238)) + float3(0.0, 0.0, 1.0);
            float3 _6444 = _12835 * float3(-1.0, -1.0, 1.0);
            float3 _6455 = ((_6442 * dot(_6442, _6444)) / float3(_6442.z)) - _6444;
            _13347 = _13298 + ((((_6229 * _6455.x) + (_6233 * _6455.y)) + (_6238 * _6455.z)) * _13197.y);
        }
        else
        {
            _13347 = _13298;
        }
        float3 _13348;
        if (_13197.z > 0.0)
        {
            bool3 _6253 = bool3(_6194);
            float3 _6254 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6253);
            float3 _6257 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6253);
            float3 _6262 = float3(0.0, 0.0, _6197.z);
            float4 _6535 = _3140.sample(_2326, _13307, gradient2d(_13329.xy, _13329.zw));
            float3 _13341;
            if (_2675._m6.z > 0.5)
            {
                float2 _13340;
                if (_2675._m6.z > 1.5)
                {
                    _13340 = _6535.xw;
                }
                else
                {
                    _13340 = _6535.xy;
                }
                float2 _6597 = (_13340 * 2.0) - float2(1.0);
                _13341 = float3(_6597, sqrt(fast::clamp(1.0 - dot(_6597, _6597), 0.0, 1.0)));
            }
            else
            {
                _13341 = (_6535.xyz * 2.0) - float3(1.0);
            }
            float2 _6619 = _13341.xy * _2675._m4.z;
            float3 _12846 = _13341;
            _12846.x = _6619.x;
            _12846.y = _6619.y;
            float3 _6547 = float3(dot(_13174, _6254), dot(_13174, _6257), dot(_13174, _6262)) + float3(0.0, 0.0, 1.0);
            float3 _6549 = _12846 * float3(-1.0, -1.0, 1.0);
            float3 _6560 = ((_6547 * dot(_6547, _6549)) / float3(_6547.z)) - _6549;
            _13348 = _13347 + ((((_6254 * _6560.x) + (_6257 * _6560.y)) + (_6262 * _6560.z)) * _13197.z);
        }
        else
        {
            _13348 = _13347;
        }
        float3 _6283 = cross(in.m_2884, in.m_2886);
        _13352 = fast::normalize((float3x3(cross(in.m_2886, in.m_2888), cross(in.m_2888, in.m_2884), _6283) * _13348) * ((dot(_6283, in.m_2888) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _13353;
        if (_3947)
        {
            float3 _3968 = in.m_2749.xyz - (_13166 * dot(_13166, in.m_2749.xyz));
            float3 _13354;
            if (dot(_3968, _3968) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3976 = fast::normalize(_3968);
                float4 _3991 = _3140.sample(_2326, _3745);
                float3 _13169;
                if (_2675._m6.z > 0.5)
                {
                    float2 _13168;
                    if (_2675._m6.z > 1.5)
                    {
                        _13168 = _3991.xw;
                    }
                    else
                    {
                        _13168 = _3991.xy;
                    }
                    float2 _4012 = (_13168 * 2.0) - float2(1.0);
                    _13169 = float3(_4012, sqrt(fast::clamp(1.0 - dot(_4012, _4012), 0.0, 1.0)));
                }
                else
                {
                    _13169 = (_3991.xyz * 2.0) - float3(1.0);
                }
                float2 _4034 = _13169.xy * _2675._m4.z;
                _13354 = fast::normalize(((_3976 * _4034.x) + ((cross(_13166, _3976) * ((in.m_2749.w < 0.0) ? (-1.0) : 1.0)) * _4034.y)) + (_13166 * _13169.z));
            }
            else
            {
                _13354 = _13166;
            }
            _13353 = _13354;
        }
        else
        {
            _13353 = _13166;
        }
        _13352 = _13353;
    }
    bool _4057 = _2675._m5.w > 0.5;
    float _13349;
    if (_4057)
    {
        _13349 = fast::clamp(_2675._m1.z, 0.0, 1.0);
    }
    else
    {
        _13349 = 0.0;
    }
    bool _4075;
    if (_4057)
    {
        _4075 = !gl_FrontFacing;
    }
    else
    {
        _4075 = _4057;
    }
    float3 _13464;
    if (_4075 && (_13349 <= 0.0))
    {
        _13464 = -_13352;
    }
    else
    {
        _13464 = _13352;
    }
    float3 _4087 = fast::normalize(_296._m4.xyz);
    float3 _4093 = _296._m6.xyz - in.m_3365;
    float3 _4094 = fast::normalize(_4093);
    float3 _4099 = fast::normalize(_4087 + _4094);
    float3 _4105 = _3858 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4110 = in.m_4107.x > 0.5;
    float3 _14264;
    float _14316;
    if ((_296._m5.w > 0.5) && _4110)
    {
        float _6661;
        float _13432;
        float3 _13433;
        do
        {
            int _6653 = int(_296._m21.x);
            _6661 = dot(_296._m20.xyz, in.m_3365) + _296._m20.w;
            int _13355;
            _13355 = 0;
            for (;;)
            {
                bool _6667 = _13355 < (_6653 - 1);
                bool _6675;
                if (_6667)
                {
                    _6675 = _6661 > _296._m16[_13355];
                }
                else
                {
                    _6675 = _6667;
                }
                if (_6675)
                {
                    _13355++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6661 > _296._m16[_13355])
            {
                _13433 = float3(1.0);
                _13432 = 1.0;
                break;
            }
            float _6796;
            bool _6797;
            float _6693 = dot(_4105, _4087);
            float _6699 = sqrt(fast::max(1.0 - (_6693 * _6693), 0.0));
            float _13357;
            do
            {
                _6796 = _296._m25.z;
                _6797 = _6796 <= 0.0;
                if (_6797)
                {
                    _13357 = _296._m22.z;
                    break;
                }
                _13357 = fast::max(_296._m25.w * (length(float3(_296._m14[_13355][0].x, _296._m14[_13355][1].x, _296._m14[_13355][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                break;
            } while(false);
            float _13375;
            do
            {
                float4 _6854 = _296._m14[_13355] * float4(in.m_3365 + (_4105 * (_296._m18[_13355] * (1.0 + (_13357 * _6699)))), 1.0);
                float _6857 = _6854.x;
                bool _6858 = _6857 < 0.0;
                bool _6865;
                if (!_6858)
                {
                    _6865 = _6857 > 1.0;
                }
                else
                {
                    _6865 = _6858;
                }
                bool _6872;
                if (!_6865)
                {
                    _6872 = _6854.y < 0.0;
                }
                else
                {
                    _6872 = _6865;
                }
                bool _6879;
                if (!_6872)
                {
                    _6879 = _6854.y > 1.0;
                }
                else
                {
                    _6879 = _6872;
                }
                if (_6879)
                {
                    _13375 = 1.0;
                    break;
                }
                float2 _6892 = float2(float(_13355 & 1), float(_13355 >> 1)) * _296._m23.xy;
                float _6899 = fast::min(_6854.z, 1.0) - _296._m19[_13355];
                float2 _6922 = _6892 + (_6854.xy * _296._m23.xy);
                float2 _6935 = _296._m22.xy * 0.5;
                float4 _6948 = float4(_6892 + _6935, (_6892 + _296._m23.xy) - _6935);
                float _13373;
                do
                {
                    int _6965 = int(_6796);
                    if (_6965 > 0)
                    {
                        float2 _6999 = _296._m22.xy * _13357;
                        float _7001 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7009 = 1.0 / float(_6965);
                        float _13371;
                        float _13372;
                        float2 _13374;
                        _13374 = float2(cos(_7001), sin(_7001));
                        _13372 = 0.0;
                        _13371 = 0.0;
                        for (int _13370 = 0; _13370 < _6965; )
                        {
                            float _7020 = (float(_13370) + 0.5) * _7009;
                            float _7027 = 1.0 - (0.5 * _7020);
                            float2 _7037 = fast::clamp(_6922 + ((_13374 * sqrt(_7020)) * _6999), _6948.xy, _6948.zw);
                            _13374 = float2((_13374.x * (-0.7373688220977783203125)) - (_13374.y * 0.675490319728851318359375), (_13374.x * 0.675490319728851318359375) + (_13374.y * (-0.7373688220977783203125)));
                            _13372 += _7027;
                            _13371 += (_7027 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7037, _6899).xy, _6899));
                            _13370++;
                            continue;
                        }
                        _13373 = _13371 / _13372;
                        break;
                    }
                    float _13369;
                    do
                    {
                        int _7113 = int(_296._m22.z);
                        if (_7113 <= 0)
                        {
                            _13369 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_6922, _6948.xy, _6948.zw), _6899).xy, _6899);
                            break;
                        }
                        float2 _7136 = (_6922 / _296._m22.xy) + float2(0.5);
                        float2 _7137 = floor(_7136);
                        float2 _7142 = _7136 - _7137;
                        float2 _7145 = _7137 - float2(0.5);
                        bool _7149 = _7113 == 1;
                        spvUnsafeArray<float2, 3> _7097;
                        spvUnsafeArray<float2, 3> _7098;
                        if (_7149)
                        {
                            float2 _7152 = _7142 * 2.0;
                            _7097[0] = float2(3.0) - _7152;
                            _7097[1] = float2(1.0) + _7152;
                            _7098[0] = ((float2(2.0) - _7142) / _7097[0]) - float2(1.0);
                            _7098[1] = (_7142 / _7097[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7179 = _7142 * 3.0;
                            _7097[0] = float2(4.0) - _7179;
                            _7097[1] = float2(7.0);
                            _7097[2] = float2(1.0) + _7179;
                            _7098[0] = ((float2(3.0) - (_7142 * 2.0)) / _7097[0]) - float2(2.0);
                            _7098[1] = (float2(3.0) + _7142) / _7097[1];
                            _7098[2] = (_7142 / _7097[2]) + float2(2.0);
                        }
                        int _15469 = _7149 ? 2 : 3;
                        int _13359;
                        float _13362;
                        _13362 = 0.0;
                        _13359 = 0;
                        float _13368;
                        for (; _13359 < _15469; _13362 = _13368, _13359++)
                        {
                            _13368 = _13362;
                            for (int _13365 = 0; _13365 < _15469; )
                            {
                                float2 _7241 = fast::clamp(_296._m22.xy * (_7145 + float2(_7098[_13365].x, _7098[_13359].y)), _6948.xy, _6948.zw);
                                _13368 += ((_7097[_13365].x * _7097[_13359].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7241, _6899).xy, _6899));
                                _13365++;
                                continue;
                            }
                        }
                        _13369 = _13362 * (_7149 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13373 = _13369;
                    break;
                } while(false);
                _13375 = _13373;
                break;
            } while(false);
            float3 _13427;
            float _13430;
            if (_6661 > _296._m17[_13355])
            {
                float _6735 = (_6661 - _296._m17[_13355]) / (_296._m16[_13355] - _296._m17[_13355]);
                int _6737 = _13355 + 1;
                float3 _13428;
                float _13431;
                if (_6737 < _6653)
                {
                    float _13386;
                    do
                    {
                        if (_6797)
                        {
                            _13386 = _296._m22.z;
                            break;
                        }
                        _13386 = fast::max(_296._m25.w * (length(float3(_296._m14[_6737][0].x, _296._m14[_6737][1].x, _296._m14[_6737][2].x)) / length(float3(_296._m14[0][0].x, _296._m14[0][1].x, _296._m14[0][2].x))), fast::min(_296._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13405;
                    do
                    {
                        float4 _7340 = _296._m14[_6737] * float4(in.m_3365 + (_4105 * (_296._m18[_6737] * (1.0 + (_13386 * _6699)))), 1.0);
                        float _7343 = _7340.x;
                        bool _7344 = _7343 < 0.0;
                        bool _7351;
                        if (!_7344)
                        {
                            _7351 = _7343 > 1.0;
                        }
                        else
                        {
                            _7351 = _7344;
                        }
                        bool _7358;
                        if (!_7351)
                        {
                            _7358 = _7340.y < 0.0;
                        }
                        else
                        {
                            _7358 = _7351;
                        }
                        bool _7365;
                        if (!_7358)
                        {
                            _7365 = _7340.y > 1.0;
                        }
                        else
                        {
                            _7365 = _7358;
                        }
                        if (_7365)
                        {
                            _13405 = 1.0;
                            break;
                        }
                        float2 _7378 = float2(float(_6737 & 1), float(_6737 >> 1)) * _296._m23.xy;
                        float _7385 = fast::min(_7340.z, 1.0) - _296._m19[_6737];
                        float2 _7408 = _7378 + (_7340.xy * _296._m23.xy);
                        float2 _7421 = _296._m22.xy * 0.5;
                        float4 _7434 = float4(_7378 + _7421, (_7378 + _296._m23.xy) - _7421);
                        float _13403;
                        do
                        {
                            int _7451 = int(_6796);
                            if (_7451 > 0)
                            {
                                float2 _7485 = _296._m22.xy * _13386;
                                float _7487 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7495 = 1.0 / float(_7451);
                                float _13401;
                                float _13402;
                                float2 _13404;
                                _13404 = float2(cos(_7487), sin(_7487));
                                _13402 = 0.0;
                                _13401 = 0.0;
                                for (int _13400 = 0; _13400 < _7451; )
                                {
                                    float _7506 = (float(_13400) + 0.5) * _7495;
                                    float _7513 = 1.0 - (0.5 * _7506);
                                    float2 _7523 = fast::clamp(_7408 + ((_13404 * sqrt(_7506)) * _7485), _7434.xy, _7434.zw);
                                    _13404 = float2((_13404.x * (-0.7373688220977783203125)) - (_13404.y * 0.675490319728851318359375), (_13404.x * 0.675490319728851318359375) + (_13404.y * (-0.7373688220977783203125)));
                                    _13402 += _7513;
                                    _13401 += (_7513 * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7523, _7385).xy, _7385));
                                    _13400++;
                                    continue;
                                }
                                _13403 = _13401 / _13402;
                                break;
                            }
                            float _13399;
                            do
                            {
                                int _7599 = int(_296._m22.z);
                                if (_7599 <= 0)
                                {
                                    _13399 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_7408, _7434.xy, _7434.zw), _7385).xy, _7385);
                                    break;
                                }
                                float2 _7622 = (_7408 / _296._m22.xy) + float2(0.5);
                                float2 _7623 = floor(_7622);
                                float2 _7628 = _7622 - _7623;
                                float2 _7631 = _7623 - float2(0.5);
                                bool _7635 = _7599 == 1;
                                spvUnsafeArray<float2, 3> _7583;
                                spvUnsafeArray<float2, 3> _7584;
                                if (_7635)
                                {
                                    float2 _7638 = _7628 * 2.0;
                                    _7583[0] = float2(3.0) - _7638;
                                    _7583[1] = float2(1.0) + _7638;
                                    _7584[0] = ((float2(2.0) - _7628) / _7583[0]) - float2(1.0);
                                    _7584[1] = (_7628 / _7583[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7665 = _7628 * 3.0;
                                    _7583[0] = float2(4.0) - _7665;
                                    _7583[1] = float2(7.0);
                                    _7583[2] = float2(1.0) + _7665;
                                    _7584[0] = ((float2(3.0) - (_7628 * 2.0)) / _7583[0]) - float2(2.0);
                                    _7584[1] = (float2(3.0) + _7628) / _7583[1];
                                    _7584[2] = (_7628 / _7583[2]) + float2(2.0);
                                }
                                int _15471 = _7635 ? 2 : 3;
                                int _13389;
                                float _13392;
                                _13392 = 0.0;
                                _13389 = 0;
                                float _13398;
                                for (; _13389 < _15471; _13392 = _13398, _13389++)
                                {
                                    _13398 = _13392;
                                    for (int _13395 = 0; _13395 < _15471; )
                                    {
                                        float2 _7727 = fast::clamp(_296._m22.xy * (_7631 + float2(_7584[_13395].x, _7584[_13389].y)), _7434.xy, _7434.zw);
                                        _13398 += ((_7583[_13395].x * _7583[_13389].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(_7727, _7385).xy, _7385));
                                        _13395++;
                                        continue;
                                    }
                                }
                                _13399 = _13392 * (_7635 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13403 = _13399;
                            break;
                        } while(false);
                        _13405 = _13403;
                        break;
                    } while(false);
                    _13431 = mix(_13375, _13405, _6735);
                    _13428 = mix(_900[_13355], _900[_6737], float3(_6735));
                }
                else
                {
                    _13431 = mix(_13375, 1.0, _6735);
                    _13428 = _900[_13355];
                }
                _13430 = _13431;
                _13427 = _13428;
            }
            else
            {
                _13430 = _13375;
                _13427 = _900[_13355];
            }
            _13433 = select(float3(1.0), _13427, bool3(_296._m22.w > 0.5));
            _13432 = _13430;
            break;
        } while(false);
        float _14317;
        if (_13432 > 0.0)
        {
            float _13513;
            do
            {
                float _7788 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13464, _4087));
                if ((_296._m21.y < 0.5) || (_7788 <= 0.0))
                {
                    _13513 = 1.0;
                    break;
                }
                int _7799 = int(_296._m24.w);
                int2 _7802 = int2(gl_FragCoord.xy);
                float2 _7809 = float2(_7802) / float2(float(1 << _7799));
                int2 _7813 = _7802 >> int2(_7799);
                int _7816 = int(_296._m21.y);
                float _7827 = (0.004999999888241291046142578125 * _6661) + 0.001000000047497451305389404296875;
                float _7829 = 0.100000001490116119384765625 * _6661;
                float _13491;
                float _13492;
                float _13493;
                _13493 = 0.0;
                _13492 = 255.0;
                _13491 = 0.0;
                float _13499;
                float _13504;
                float _13508;
                float _15333;
                int _13490 = -1;
                float _13500 = _7829;
                for (; _13490 <= 1; _13493 = _13504, _13492 = _15333, _13491 = _13508, _13490++, _13500 = _13499)
                {
                    _13508 = _13491;
                    _13504 = _13493;
                    _13499 = _13500;
                    _15333 = _13492;
                    float _15334;
                    float _15342;
                    float _15344;
                    float _15345;
                    for (int _13495 = -1; _13495 <= 1; _13508 = _15345, _13504 = _15344, _13499 = _15342, _13495++, _15333 = _15334)
                    {
                        int2 _7844 = _7813 + int2(_13495, _13490);
                        int _7846 = _7844.x;
                        bool _7847 = _7846 < 0;
                        bool _7854;
                        if (!_7847)
                        {
                            _7854 = _7844.y < 0;
                        }
                        else
                        {
                            _7854 = _7847;
                        }
                        bool _7862;
                        if (!_7854)
                        {
                            _7862 = _7846 >= _7816;
                        }
                        else
                        {
                            _7862 = _7854;
                        }
                        if (_7862)
                        {
                            _15345 = _13508;
                            _15344 = _13504;
                            _15342 = _13499;
                            _15334 = _15333;
                            continue;
                        }
                        float2 _7871 = fast::max(float2(1.5) - abs(_7809 - float2(_7844)), float2(0.0));
                        float _7876 = _7871.x * _7871.y;
                        int _7883 = (_7844.y * _7816) + _7846;
                        float _7891 = abs(as_type<float>(_1421._m0[_7883] & 4294967040u) - _6661);
                        bool _7894 = _7891 < _13499;
                        float _15337;
                        if (_7894)
                        {
                            _15337 = float(_1421._m0[_7883] & 255u);
                        }
                        else
                        {
                            _15337 = _15333;
                        }
                        float _15474 = _7894 ? _7891 : _13499;
                        if ((_7876 <= 0.0) || (_7891 > _7827))
                        {
                            _15345 = _13508;
                            _15344 = _13504;
                            _15342 = _15474;
                            _15334 = _15337;
                            continue;
                        }
                        _15345 = _13508 + _7876;
                        _15344 = _13504 + (_7876 * float(_1421._m0[_7883] & 255u));
                        _15342 = _15474;
                        _15334 = _15337;
                    }
                }
                float _13494;
                if (_13491 > 0.0)
                {
                    _13494 = _13493 / (255.0 * _13491);
                }
                else
                {
                    _13494 = _13492 * 0.0039215688593685626983642578125;
                }
                _13513 = mix(1.0, _13494, _7788);
                break;
            } while(false);
            _14317 = _13432 * _13513;
        }
        else
        {
            _14317 = _13432;
        }
        _14316 = _14317;
        _14264 = _13534 * _13433;
    }
    else
    {
        _14316 = 1.0;
        _14264 = _13534;
    }
    float3 _4149 = _296._m5.xyz * _296._m4.w;
    bool _4153 = _2675._m6.w > 0.5;
    float _13953;
    if (_4153)
    {
        _13953 = 1.0;
    }
    else
    {
        float4 _13952;
        if (_3749)
        {
            float4 _13846;
            if (_13197.x > 0.0)
            {
                _13846 = _3678.sample(_2326, _13216, gradient2d(_13235.xy, _13235.zw)) * _13197.x;
            }
            else
            {
                _13846 = float4(0.0);
            }
            float4 _13950;
            if (_13197.y > 0.0)
            {
                _13950 = _13846 + (_3678.sample(_2326, _13260, gradient2d(_13280.xy, _13280.zw)) * _13197.y);
            }
            else
            {
                _13950 = _13846;
            }
            float4 _13951;
            if (_13197.z > 0.0)
            {
                _13951 = _13950 + (_3678.sample(_2326, _13307, gradient2d(_13329.xy, _13329.zw)) * _13197.z);
            }
            else
            {
                _13951 = _13950;
            }
            _13952 = _13951;
        }
        else
        {
            _13952 = _3678.sample(_2326, _3745);
        }
        _13953 = 1.0 + (_2675._m4.w * (_13952.x - 1.0));
    }
    float _14060;
    if (_3862)
    {
        float4 _13992;
        if (_3749)
        {
            float4 _13978;
            if (_13197.x > 0.0)
            {
                _13978 = _4186.sample(_2326, _13216, gradient2d(_13235.xy, _13235.zw)) * _13197.x;
            }
            else
            {
                _13978 = float4(0.0);
            }
            float4 _13990;
            if (_13197.y > 0.0)
            {
                _13990 = _13978 + (_4186.sample(_2326, _13260, gradient2d(_13280.xy, _13280.zw)) * _13197.y);
            }
            else
            {
                _13990 = _13978;
            }
            float4 _13991;
            if (_13197.z > 0.0)
            {
                _13991 = _13990 + (_4186.sample(_2326, _13307, gradient2d(_13329.xy, _13329.zw)) * _13197.z);
            }
            else
            {
                _13991 = _13990;
            }
            _13992 = _13991;
        }
        else
        {
            _13992 = _4186.sample(_2326, _3745);
        }
        _14060 = (1.0 + (_2675._m4.w * (_13992.x - 1.0))) * _14006.w;
    }
    else
    {
        _14060 = _13953;
    }
    float _4205 = abs(in.m_2749.w);
    float _14419;
    if (_4205 > 0.0)
    {
        _14419 = _14060 * fast::min(_4205, 1.0);
    }
    else
    {
        _14419 = _14060;
    }
    float3 _14950;
    if (!_4057)
    {
        float _4221 = dot(_13464, _4087);
        float3 _14803;
        if (_296._m29.x > 0.5)
        {
            float _8123 = (_296._m29.z * _13464.x) - (_296._m29.w * _13464.z);
            float _8136 = (_296._m29.w * _13464.x) + (_296._m29.z * _13464.z);
            float _8154 = 1.09254801273345947265625 * _8123;
            spvUnsafeArray<float, 9> _12666 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13464.y, 0.48860299587249755859375 * _8136, 0.48860299587249755859375 * _8123, _8154 * _13464.y, (1.09254801273345947265625 * _13464.y) * _8136, 0.3153919875621795654296875 * (((3.0 * _8136) * _8136) - 1.0), _8154 * _8136, 0.546274006366729736328125 * ((_8123 * _8123) - (_13464.y * _13464.y)) });
            spvUnsafeArray<float, 9> _8068 = _12666;
            float3 _14802;
            _14802 = float3(0.0);
            for (int _14801 = 0; _14801 < 9; )
            {
                _14802 += (_2324.read(uint2((int2(496, 256) + int2(_14801, 0))), 0).xyz * _8068[_14801]);
                _14801++;
                continue;
            }
            _14803 = fast::max(_14802, float3(0.0)) * _296._m29.y;
        }
        else
        {
            _14803 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13464.y * 0.5) + 0.5)) * _296._m8.w;
        }
        float3 _4271 = (_14264 * ((_14803 * _14419) + ((_4149 * fast::max(_4221, 0.0)) * _14316))) + ((_4149 * ((powr(fast::max(dot(_13464, _4099), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4221))) * _14316);
        bool _14852;
        float _14875;
        float3 _14884;
        float _14903;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14903 = 1.0;
                _14884 = float3(0.0);
                _14875 = 1.0;
                _14852 = false;
                break;
            }
            int _8262 = int(_296._m35.x);
            int _8265 = int(_296._m35.y);
            int _8268 = _8262 * _8265;
            int _8525 = int(_296._m35.w + 0.5);
            float _8278 = float(1 << int(_296._m35.z));
            float2 _8280 = float2(int2(gl_FragCoord.xy)) / float2(_8278);
            int2 _8283 = int2(floor(_8280));
            float2 _8287 = _8280 - float2(_8283);
            float _8293 = length(_4093);
            float _8298 = fwidth(_8293);
            float _8306 = ((0.00999999977648258209228515625 * _8293) + 0.00999999977648258209228515625) + ((1.5 * _8298) * _8278);
            float _14811;
            float _14812;
            float3 _14815;
            float _14818;
            _14818 = 0.0;
            _14815 = float3(0.0);
            _14812 = 0.0;
            _14811 = 0.0;
            float _15374;
            float _15379;
            float3 _15388;
            float _15391;
            for (int _14810 = 0; _14810 < 4; _14818 = _15391, _14815 = _15388, _14812 = _15379, _14811 = _15374, _14810++)
            {
                int2 _8316 = int2(_14810 & 1, _14810 >> 1);
                int2 _8325 = min((_8283 + _8316), int2(_8262 - 1, _8265 - 1));
                int _8332 = (_8325.y * _8262) + _8325.x;
                if (abs(as_type<float>(_1683._m0[_8332] & 4294967040u) - _8293) > _8306)
                {
                    _15391 = _14818;
                    _15388 = _14815;
                    _15379 = _14812;
                    _15374 = _14811;
                    continue;
                }
                float2 _8351 = mix(float2(1.0) - _8287, _8287, float2(_8316));
                float _8357 = fast::max(_8351.x * _8351.y, 0.00999999977648258209228515625);
                float3 _15390;
                float _15393;
                if ((_8525 & 2) != 0)
                {
                    int _8392 = (2 * _8268) + _8332;
                    _15393 = _14818 + (_8357 * as_type<float>(_1683._m0[(3 * _8268) + _8332]));
                    _15390 = _14815 + ((float3(float(_1683._m0[_8392] & 511u), float((_1683._m0[_8392] >> uint(9)) & 511u), float((_1683._m0[_8392] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_8392] >> uint(27)) - 24))) * _8357);
                }
                else
                {
                    _15393 = _14818;
                    _15390 = _14815;
                }
                _15391 = _15393;
                _15388 = _15390;
                _15379 = _14812 + (_8357 * float(_1683._m0[_8332] & 255u));
                _15374 = _14811 + _8357;
            }
            if (_14811 < 9.9999997473787516355514526367188e-05)
            {
                _14903 = 1.0;
                _14884 = float3(0.0);
                _14875 = 1.0;
                _14852 = false;
                break;
            }
            _14903 = _14812 / (255.0 * _14811);
            _14884 = _14815 / float3(_14811);
            _14875 = _14818 / _14811;
            _14852 = true;
            break;
        } while(false);
        float3 _14952;
        if (_14852)
        {
            float3 _14924;
            do
            {
                int _8690 = int(_296._m35.w + 0.5);
                float3 _14923;
                if ((_8690 & 1) != 0)
                {
                    _14923 = fast::max(float3(_14903), ((((((_14264 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14903) + ((_14264 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14903) + ((_14264 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14903);
                }
                else
                {
                    _14923 = float3(1.0);
                }
                float3 _8664 = _14803 * _14923;
                if ((_8690 & 2) == 0)
                {
                    _14924 = _8664;
                    break;
                }
                _14924 = mix(_8664, _14884 + (_8664 * _14875), float3(_296._m36.y));
                break;
            } while(false);
            _14952 = _4271 + ((_14264 * (_14924 - _14803)) * _14419);
        }
        else
        {
            _14952 = _4271;
        }
        float3 _14951;
        if (_296._m13.w > 0.5)
        {
            float2 _8749 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _8777 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _8749.y) * _296._m13.x) + _8749.x);
            uint _8779 = _8777 >> uint(2);
            uint _8781 = _8777 & 3u;
            uint _8785 = _3493._m0[_8779][_8781] & 65535u;
            uint _8787 = _3493._m0[_8779][_8781] >> uint(16);
            float3 _14953;
            _14953 = _14952;
            float3 _4377;
            spvUnsafeArray<float2, 3> _9351;
            spvUnsafeArray<float2, 3> _9352;
            spvUnsafeArray<float2, 3> _9714;
            spvUnsafeArray<float2, 3> _9715;
            for (uint _14949 = _8785; _14949 < (_8785 + _8787); _14953 = _4377, _14949++)
            {
                uint _8793 = _14949 / 3u;
                uint _8806 = (_3514._m0[_8793 >> uint(2)][_8793 & 3u] >> ((_14949 - (_8793 * 3u)) * 10u)) & 1023u;
                float3 _8823 = _3358._m0[_8806].xyz - in.m_3365;
                float _8826 = dot(_8823, _8823);
                float _8830 = _8826 * _3358._m0[_8806].w;
                float _8835 = fast::clamp(1.0 - (_8830 * _8830), 0.0, 1.0);
                float3 _8840 = _8823 * rsqrt(fast::max(_8826, 9.9999999392252902907785028219223e-09));
                float _8858 = fast::clamp((dot(-_8840, _3400._m0[_8806].xyz) * _3392._m0[_8806].w) + _3400._m0[_8806].w, 0.0, 1.0);
                float3 _8871 = _3392._m0[_8806].xyz * ((((_8835 * _8835) * _8858) * _8858) / fast::max(_8826, 9.9999997473787516355514526367188e-05));
                float3 _15288;
                if (_4110)
                {
                    float _15209;
                    do
                    {
                        uint _8909 = uint(_296._m21.z);
                        if (_8806 < _8909)
                        {
                            float _8931 = _296._m26[_8806].z * fast::max((_296._m15[_8806] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _8955 = _296._m15[_8806] * float4((in.m_3365 + (_4105 * (_8931 * _296._m25.x))) + (_8840 * (_8931 * _296._m25.y)), 1.0);
                            float _8957 = _8955.w;
                            if (_8957 <= 0.0)
                            {
                                _15209 = 1.0;
                                break;
                            }
                            float3 _8966 = _8955.xyz / float3(_8957);
                            float _8968 = _8966.x;
                            bool _8969 = _8968 < 0.0;
                            bool _8976;
                            if (!_8969)
                            {
                                _8976 = _8968 > 1.0;
                            }
                            else
                            {
                                _8976 = _8969;
                            }
                            bool _8983;
                            if (!_8976)
                            {
                                _8983 = _8966.y < 0.0;
                            }
                            else
                            {
                                _8983 = _8976;
                            }
                            bool _8990;
                            if (!_8983)
                            {
                                _8990 = _8966.y > 1.0;
                            }
                            else
                            {
                                _8990 = _8983;
                            }
                            bool _8997;
                            if (!_8990)
                            {
                                _8997 = _8966.z > 1.0;
                            }
                            else
                            {
                                _8997 = _8990;
                            }
                            if (_8997)
                            {
                                _15209 = 1.0;
                                break;
                            }
                            float _9003 = _8966.z;
                            float2 _9176 = _296._m26[_8806].xy + (_8966.xy * _296._m23.zw);
                            float2 _9189 = _296._m22.xy * 0.5;
                            float4 _9202 = float4(_296._m26[_8806].xy + _9189, (_296._m26[_8806].xy + _296._m23.zw) - _9189);
                            float _15207;
                            do
                            {
                                int _9219 = int(_296._m25.z);
                                if (_9219 > 0)
                                {
                                    float2 _9253 = _296._m22.xy * _296._m25.w;
                                    float _9255 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9263 = 1.0 / float(_9219);
                                    float _15205;
                                    float _15206;
                                    float2 _15208;
                                    _15208 = float2(cos(_9255), sin(_9255));
                                    _15206 = 0.0;
                                    _15205 = 0.0;
                                    for (int _15204 = 0; _15204 < _9219; )
                                    {
                                        float _9274 = (float(_15204) + 0.5) * _9263;
                                        float2 _9278 = _15208 * sqrt(_9274);
                                        float _9281 = 1.0 - (0.5 * _9274);
                                        _15208 = float2((_15208.x * (-0.7373688220977783203125)) - (_15208.y * 0.675490319728851318359375), (_15208.x * 0.675490319728851318359375) + (_15208.y * (-0.7373688220977783203125)));
                                        _15206 += _9281;
                                        _15205 += (_9281 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9176 + (_9278 * _9253), _9202.xy, _9202.zw), _9003).xy, _9003));
                                        _15204++;
                                        continue;
                                    }
                                    _15207 = _15205 / _15206;
                                    break;
                                }
                                float _15203;
                                do
                                {
                                    int _9367 = int(_296._m22.z);
                                    if (_9367 <= 0)
                                    {
                                        float2 _9377 = fast::clamp(_9176, _9202.xy, _9202.zw);
                                        _15203 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_9377, _9003).xy, _9003);
                                        break;
                                    }
                                    float2 _9390 = (_9176 / _296._m22.xy) + float2(0.5);
                                    float2 _9391 = floor(_9390);
                                    float2 _9396 = _9390 - _9391;
                                    float2 _9399 = _9391 - float2(0.5);
                                    bool _9403 = _9367 == 1;
                                    if (_9403)
                                    {
                                        float2 _9406 = _9396 * 2.0;
                                        _9351[0] = float2(3.0) - _9406;
                                        _9351[1] = float2(1.0) + _9406;
                                        _9352[0] = ((float2(2.0) - _9396) / _9351[0]) - float2(1.0);
                                        _9352[1] = (_9396 / _9351[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9433 = _9396 * 3.0;
                                        _9351[0] = float2(4.0) - _9433;
                                        _9351[1] = float2(7.0);
                                        _9351[2] = float2(1.0) + _9433;
                                        _9352[0] = ((float2(3.0) - (_9396 * 2.0)) / _9351[0]) - float2(2.0);
                                        _9352[1] = (float2(3.0) + _9396) / _9351[1];
                                        _9352[2] = (_9396 / _9351[2]) + float2(2.0);
                                    }
                                    int _15476 = _9403 ? 2 : 3;
                                    int _15193;
                                    float _15196;
                                    _15196 = 0.0;
                                    _15193 = 0;
                                    float _15202;
                                    for (; _15193 < _15476; _15196 = _15202, _15193++)
                                    {
                                        _15202 = _15196;
                                        for (int _15199 = 0; _15199 < _15476; )
                                        {
                                            _15202 += ((_9351[_15199].x * _9351[_15193].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9399 + float2(_9352[_15199].x, _9352[_15193].y)), _9202.xy, _9202.zw), _9003).xy, _9003));
                                            _15199++;
                                            continue;
                                        }
                                    }
                                    _15203 = _15196 * (_9403 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _15207 = _15203;
                                break;
                            } while(false);
                            _15209 = _15207;
                            break;
                        }
                        uint _9015 = _8806 - _8909;
                        if (_9015 >= uint(_296._m21.w))
                        {
                            _15209 = 1.0;
                            break;
                        }
                        float _9036 = _296._m27[_9015].w * length(in.m_3365 - _296._m27[_9015].xyz);
                        float3 _9054 = ((in.m_3365 + (_4105 * (_9036 * _296._m25.x))) + (_8840 * (_9036 * _296._m25.y))) - _296._m27[_9015].xyz;
                        float3 _9056 = abs(_9054);
                        float _9058 = _9056.x;
                        float _9060 = _9056.y;
                        bool _9061 = _9058 >= _9060;
                        bool _9069;
                        if (_9061)
                        {
                            _9069 = _9058 >= _9056.z;
                        }
                        else
                        {
                            _9069 = _9061;
                        }
                        float _15173;
                        int _15175;
                        if (_9069)
                        {
                            _15175 = (_9054.x > 0.0) ? 0 : 1;
                            _15173 = _9058;
                        }
                        else
                        {
                            float _9081 = _9056.z;
                            bool _9082 = _9060 >= _9081;
                            int _15176;
                            if (_9082)
                            {
                                _15176 = (_9054.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _15176 = (_9054.z > 0.0) ? 4 : 5;
                            }
                            _15175 = _15176;
                            _15173 = _9082 ? _9060 : _9081;
                        }
                        if (_15173 <= 0.0)
                        {
                            _15209 = 1.0;
                            break;
                        }
                        float2 _9119 = float2(dot(_9054, _1217[_15175]), dot(_9054, _1226[_15175])) / float2(_15173 * _296._m24.z);
                        float _9126 = _296._m28[_9015].z + (_296._m28[_9015].w / _15173);
                        if (_9126 > 1.0)
                        {
                            _15209 = 1.0;
                            break;
                        }
                        float2 _9144 = _296._m28[_9015].xy + (float2(float(spvSMod(_15175, 3)), float(_15175 / 3)) * _296._m24.xy);
                        float2 _9539 = _9144 + (float2(0.5 + (0.5 * _9119.x), 0.5 - (0.5 * _9119.y)) * _296._m24.xy);
                        float2 _9552 = _296._m22.xy * 0.5;
                        float4 _9565 = float4(_9144 + _9552, (_9144 + _296._m24.xy) - _9552);
                        float _15191;
                        do
                        {
                            int _9582 = int(_296._m25.z);
                            if (_9582 > 0)
                            {
                                float2 _9616 = _296._m22.xy * _296._m25.w;
                                float _9618 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9626 = 1.0 / float(_9582);
                                float _15189;
                                float _15190;
                                float2 _15192;
                                _15192 = float2(cos(_9618), sin(_9618));
                                _15190 = 0.0;
                                _15189 = 0.0;
                                for (int _15188 = 0; _15188 < _9582; )
                                {
                                    float _9637 = (float(_15188) + 0.5) * _9626;
                                    float2 _9641 = _15192 * sqrt(_9637);
                                    float _9644 = 1.0 - (0.5 * _9637);
                                    _15192 = float2((_15192.x * (-0.7373688220977783203125)) - (_15192.y * 0.675490319728851318359375), (_15192.x * 0.675490319728851318359375) + (_15192.y * (-0.7373688220977783203125)));
                                    _15190 += _9644;
                                    _15189 += (_9644 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9539 + (_9641 * _9616), _9565.xy, _9565.zw), _9126).xy, _9126));
                                    _15188++;
                                    continue;
                                }
                                _15191 = _15189 / _15190;
                                break;
                            }
                            float _15187;
                            do
                            {
                                int _9730 = int(_296._m22.z);
                                if (_9730 <= 0)
                                {
                                    _15187 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_9539, _9565.xy, _9565.zw), _9126).xy, _9126);
                                    break;
                                }
                                float2 _9753 = (_9539 / _296._m22.xy) + float2(0.5);
                                float2 _9754 = floor(_9753);
                                float2 _9759 = _9753 - _9754;
                                float2 _9762 = _9754 - float2(0.5);
                                bool _9766 = _9730 == 1;
                                if (_9766)
                                {
                                    float2 _9769 = _9759 * 2.0;
                                    _9714[0] = float2(3.0) - _9769;
                                    _9714[1] = float2(1.0) + _9769;
                                    _9715[0] = ((float2(2.0) - _9759) / _9714[0]) - float2(1.0);
                                    _9715[1] = (_9759 / _9714[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9796 = _9759 * 3.0;
                                    _9714[0] = float2(4.0) - _9796;
                                    _9714[1] = float2(7.0);
                                    _9714[2] = float2(1.0) + _9796;
                                    _9715[0] = ((float2(3.0) - (_9759 * 2.0)) / _9714[0]) - float2(2.0);
                                    _9715[1] = (float2(3.0) + _9759) / _9714[1];
                                    _9715[2] = (_9759 / _9714[2]) + float2(2.0);
                                }
                                int _15479 = _9766 ? 2 : 3;
                                int _15177;
                                float _15180;
                                _15180 = 0.0;
                                _15177 = 0;
                                float _15186;
                                for (; _15177 < _15479; _15180 = _15186, _15177++)
                                {
                                    _15186 = _15180;
                                    for (int _15183 = 0; _15183 < _15479; )
                                    {
                                        _15186 += ((_9714[_15183].x * _9714[_15177].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_9762 + float2(_9715[_15183].x, _9715[_15177].y)), _9565.xy, _9565.zw), _9126).xy, _9126));
                                        _15183++;
                                        continue;
                                    }
                                }
                                _15187 = _15180 * (_9766 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _15191 = _15187;
                            break;
                        } while(false);
                        _15209 = _15191;
                        break;
                    } while(false);
                    _15288 = _8871 * _15209;
                }
                else
                {
                    _15288 = _8871;
                }
                float _4348 = dot(_13464, _8840);
                _4377 = _14953 + (((_14264 * fast::max(_4348, 0.0)) * _15288) + (_15288 * ((powr(fast::max(dot(_13464, fast::normalize(_8840 + _4094)), 0.0), _2675._m1.w) * _2675._m1.z) * step(0.0, _4348))));
            }
            _14951 = _14953;
        }
        else
        {
            _14951 = _14952;
        }
        _14950 = _14951;
    }
    else
    {
        float4 _14106;
        if (_3749)
        {
            float4 _14090;
            if (_13197.x > 0.0)
            {
                _14090 = _4186.sample(_2326, _13216, gradient2d(_13235.xy, _13235.zw)) * _13197.x;
            }
            else
            {
                _14090 = float4(0.0);
            }
            float4 _14104;
            if (_13197.y > 0.0)
            {
                _14104 = _14090 + (_4186.sample(_2326, _13260, gradient2d(_13280.xy, _13280.zw)) * _13197.y);
            }
            else
            {
                _14104 = _14090;
            }
            float4 _14105;
            if (_13197.z > 0.0)
            {
                _14105 = _14104 + (_4186.sample(_2326, _13307, gradient2d(_13329.xy, _13329.zw)) * _13197.z);
            }
            else
            {
                _14105 = _14104;
            }
            _14106 = _14105;
        }
        else
        {
            _14106 = _4186.sample(_2326, _3745);
        }
        float _4404 = fast::clamp((_2675._m4.x * _14106.z) * in.m_4400.y, 0.0, 1.0);
        float _4415 = fast::clamp((_2675._m4.y * _14106.y) * in.m_4400.x, 0.04500000178813934326171875, 1.0);
        float _14255;
        float _14273;
        if (_14123 > 0.0)
        {
            _14273 = mix(_4404, _14197.y, _14123);
            _14255 = mix(_4415, fast::max(_14197.x, 0.04500000178813934326171875), _14123);
        }
        else
        {
            _14273 = _4404;
            _14255 = _4415;
        }
        float _4434 = _14255 * _14255;
        float3 _4439 = _14264 * (1.0 - _14273);
        float3 _4445 = mix(float3(0.039999999105930328369140625), _14264, float3(_14273));
        bool _4449 = _13349 > 0.0;
        float3 _14300;
        if (_4449)
        {
            float3 _4454 = dfdx(in.m_3365);
            float3 _4456 = dfdy(in.m_3365);
            float3 _4457 = cross(_4454, _4456);
            float3 _14301;
            if (dot(_4457, _4457) > 9.9999996826552253889678874634872e-21)
            {
                _14301 = fast::normalize((fast::normalize(_4457) * ((dot(_4457, _4094) < 0.0) ? (-1.0) : 1.0)) + (_13464 - _3858));
            }
            else
            {
                _14301 = _13464;
            }
            _14300 = _14301;
        }
        else
        {
            _14300 = _13464;
        }
        float _4483 = fast::max(dot(_14300, _4094), 9.9999997473787516355514526367188e-05);
        float _4492 = dot(_14300, _4087);
        float _4493 = fast::clamp(_4492, 0.0, 1.0);
        float _4498 = fast::clamp(dot(_14300, _4099), 0.0, 1.0);
        float _4503 = fast::clamp(dot(_4094, _4099), 0.0, 1.0);
        float _14304;
        float _14305;
        if (_4449)
        {
            _14305 = fast::max(_4483, 0.5);
            _14304 = fast::max(_4503, 0.5);
        }
        else
        {
            _14305 = _4483;
            _14304 = _4503;
        }
        float3 _9959 = float3(1.0) - _4445;
        float3 _9962 = _4445 + (_9959 * powr(1.0 - _14304, 5.0));
        float _9969 = _4434 * _4434;
        float _9974 = _9969 - 1.0;
        float _9976 = ((_4498 * _4498) * _9974) + 1.0;
        float _9996 = 1.0 - _9969;
        float _10000 = sqrt(((_14305 * _14305) * _9996) + _9969);
        float3 _4549 = (((((float3(1.0) - _9962) * _4439) * fast::clamp(dot(_13464, _4087), 0.0, 1.0)) + (((_9962 * ((_9969 / ((3.1415927410125732421875 * _9976) * _9976)) * (0.5 / fast::max((_4493 * _10000) + (_14305 * sqrt(((_4493 * _4493) * _9996) + _9969)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4493)) * _4149) * _14316;
        float3 _14433;
        if (_4449)
        {
            _14433 = _4549 + (((((_4439 * _4149) * _14316) * _13349) * fast::clamp(-_4492, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4094, _4087), 0.0, 1.0), 3.0))));
        }
        else
        {
            _14433 = _4549;
        }
        float3 _14355;
        float2 _14379;
        float3 _14391;
        if (_296._m29.x > 0.5)
        {
            float4 _10033 = _2430.sample(_2432, (((float2(_14305, _14255) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _10092 = (_296._m29.z * _13464.x) - (_296._m29.w * _13464.z);
            float _10105 = (_296._m29.w * _13464.x) + (_296._m29.z * _13464.z);
            float _10123 = 1.09254801273345947265625 * _10092;
            spvUnsafeArray<float, 9> _12647 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13464.y, 0.48860299587249755859375 * _10105, 0.48860299587249755859375 * _10092, _10123 * _13464.y, (1.09254801273345947265625 * _13464.y) * _10105, 0.3153919875621795654296875 * (((3.0 * _10105) * _10105) - 1.0), _10123 * _10105, 0.546274006366729736328125 * ((_10092 * _10092) - (_13464.y * _13464.y)) });
            spvUnsafeArray<float, 9> _10037 = _12647;
            float3 _14337;
            _14337 = float3(0.0);
            for (int _14336 = 0; _14336 < 9; )
            {
                _14337 += (_2324.read(uint2((int2(496, 256) + int2(_14336, 0))), 0).xyz * _10037[_14336]);
                _14336++;
                continue;
            }
            float3 _4601 = reflect(-_4094, _14300);
            float _10218 = _4601.x;
            float _10223 = _4601.z;
            float2 _10255 = float2((precise::atan2((_296._m29.z * _10218) - (_296._m29.w * _10223), -((_296._m29.w * _10218) + (_296._m29.z * _10223))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4601.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _10187 = _14255 * 5.0;
            int _10190 = min(int(_10187), 4);
            float2 _10276 = (_10255 * float2(_2386[_10190].zw)) - float2(0.5);
            float2 _10278 = floor(_10276);
            float2 _10281 = _10276 - _10278;
            int _10284 = int(_10278.x);
            int _10287 = int(_10278.y);
            int _14340;
            if (_10284 < 0)
            {
                _14340 = _10284 + _2386[_10190].z;
            }
            else
            {
                _14340 = _10284;
            }
            int _14341;
            if (_14340 >= _2386[_10190].z)
            {
                _14341 = _14340 - _2386[_10190].z;
            }
            else
            {
                _14341 = _14340;
            }
            int _10307 = _14341 + 1;
            int _15480 = (_10307 == _2386[_10190].z) ? 0 : _10307;
            int _10322 = min((_10287 + 1), (_2386[_10190].w - 1));
            int _10324 = max(_10287, 0);
            float3 _10377 = float3(_10281.x);
            int _10197 = _10190 + 1;
            float2 _10409 = (_10255 * float2(_2386[_10197].zw)) - float2(0.5);
            float2 _10411 = floor(_10409);
            float2 _10414 = _10409 - _10411;
            int _10417 = int(_10411.x);
            int _10420 = int(_10411.y);
            int _14347;
            if (_10417 < 0)
            {
                _14347 = _10417 + _2386[_10197].z;
            }
            else
            {
                _14347 = _10417;
            }
            int _14348;
            if (_14347 >= _2386[_10197].z)
            {
                _14348 = _14347 - _2386[_10197].z;
            }
            else
            {
                _14348 = _14347;
            }
            int _10440 = _14348 + 1;
            int _15481 = (_10440 == _2386[_10197].z) ? 0 : _10440;
            int _10455 = min((_10420 + 1), (_2386[_10197].w - 1));
            int _10457 = max(_10420, 0);
            float3 _10510 = float3(_10414.x);
            float3 _10212 = mix(mix(mix(_2324.read(uint2((_2386[_10190].xy + int2(_14341, _10324))), 0).xyz, _2324.read(uint2((_2386[_10190].xy + int2(_15480, _10324))), 0).xyz, _10377), mix(_2324.read(uint2((_2386[_10190].xy + int2(_14341, _10322))), 0).xyz, _2324.read(uint2((_2386[_10190].xy + int2(_15480, _10322))), 0).xyz, _10377), float3(_10281.y)), mix(mix(_2324.read(uint2((_2386[_10197].xy + int2(_14348, _10457))), 0).xyz, _2324.read(uint2((_2386[_10197].xy + int2(_15481, _10457))), 0).xyz, _10510), mix(_2324.read(uint2((_2386[_10197].xy + int2(_14348, _10455))), 0).xyz, _2324.read(uint2((_2386[_10197].xy + int2(_15481, _10455))), 0).xyz, _10510), float3(_10414.y)), float3(_10187 - float(_10190))) * _296._m29.y;
            _14391 = fast::max(_14337, float3(0.0)) * _296._m29.y;
            _14379 = _10033.xy;
            _14355 = _10212;
        }
        else
        {
            float4 _10528 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14255) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10530 = _10528.x;
            float3 _10565 = mix(_296._m9.xyz, _296._m8.xyz, float3((_13464.y * 0.5) + 0.5)) * _296._m8.w;
            _14391 = _10565;
            _14379 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10530 * _10530, exp2((-9.27999973297119140625) * _14305)) * _10530) + _10528.y)) + _10528.zw;
            _14355 = mix(mix(_296._m9.xyz, _296._m8.xyz, float3((reflect(-_4094, _14300).y * 0.5) + 0.5)) * _296._m8.w, _10565, float3(_14255));
        }
        bool _4633;
        if (_4153)
        {
            _4633 = _296._m33.z > 0.5;
        }
        else
        {
            _4633 = _4153;
        }
        float3 _14400;
        if (_4633)
        {
            float3 _14376;
            do
            {
                float _10644 = ((_296._m32.x * (1.0 - smoothstep(_296._m33.x * 0.5, _296._m33.x, abs(dot(_296._m31.xyz, in.m_3365) - _296._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4105, _296._m31.xyz))) * (1.0 - smoothstep(_296._m32.y * 0.5, _296._m32.y, _14255));
                if (_10644 <= 0.0)
                {
                    _14376 = _14355;
                    break;
                }
                float4 _10669 = _296._m30 * float4(in.m_3365 + ((_13464 - (_296._m31.xyz * dot(_13464, _296._m31.xyz))) * _296._m32.w), 1.0);
                float2 _10682 = ((float2(_10669.x, -_10669.y) / float2(_10669.w)) * 0.5) + float2(0.5);
                float _10686 = _296._m32.z * _14255;
                float3 _14374;
                float _14375;
                _14375 = 0.0;
                _14374 = float3(0.0);
                for (int _14373 = 0; _14373 < 12; )
                {
                    float _10693 = float(_14373);
                    float _10701 = _10693 * 2.3999631404876708984375;
                    float2 _10713 = _10682 + (float2(cos(_10701) * _296._m33.y, sin(_10701)) * (sqrt((_10693 + 0.5) * 0.083333335816860198974609375) * _10686));
                    float2 _10718 = fast::min(_10713, float2(1.0) - _10713);
                    float _10724 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10718.x, _10718.y));
                    float4 _10732 = _3678.sample(_2326, fast::clamp(_10713, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10734 = _10732.xyz;
                    _14375 += (_10732.w * _10724);
                    _14374 += ((_10734 / (float3(1.0) - fast::min(_10734, float3(0.99500000476837158203125)))) * _10724);
                    _14373++;
                    continue;
                }
                _14376 = mix(_14355, (_14374 * float3(0.083333335816860198974609375)) + (_14355 * (1.0 - (_14375 * 0.083333335816860198974609375))), float3(_10644));
                break;
            } while(false);
            _14400 = _14376;
        }
        else
        {
            _14400 = _14355;
        }
        float3 _4653 = (_4445 * _14379.x) + float3(_14379.y);
        float3 _4658 = (float3(1.0) - _4653) * _4439;
        float3 _4669 = _14433 + (((_4658 * _14391) + (_4653 * _14400)) * _14419);
        bool _14478;
        float2 _14479;
        float3 _14486;
        float3 _14493;
        float _14501;
        float3 _14510;
        float3 _14519;
        float _14529;
        do
        {
            if (_296._m35.x < 0.5)
            {
                _14529 = 1.0;
                _14519 = float3(0.0, 1.0, 0.0);
                _14510 = float3(0.0);
                _14501 = 1.0;
                _14493 = float3(0.0);
                _14486 = float3(0.0);
                _14479 = float2(0.0);
                _14478 = false;
                break;
            }
            int _10821 = int(_296._m35.x);
            int _10824 = int(_296._m35.y);
            int _10827 = _10821 * _10824;
            int _11084 = int(_296._m35.w + 0.5);
            float _10837 = float(1 << int(_296._m35.z));
            float2 _10839 = float2(int2(gl_FragCoord.xy)) / float2(_10837);
            int2 _10842 = int2(floor(_10839));
            float2 _10846 = _10839 - float2(_10842);
            float _10852 = length(_4093);
            float _10857 = fwidth(_10852);
            float _10865 = ((0.00999999977648258209228515625 * _10852) + 0.00999999977648258209228515625) + ((1.5 * _10857) * _10837);
            float _14437;
            float _14438;
            float3 _14439;
            float3 _14441;
            float _14444;
            float2 _14446;
            float3 _14448;
            float3 _14453;
            _14453 = float3(0.0);
            _14448 = float3(0.0);
            _14446 = float2(0.0);
            _14444 = 0.0;
            _14441 = float3(0.0);
            _14439 = float3(0.0);
            _14438 = 0.0;
            _14437 = 0.0;
            float _15346;
            float _15351;
            float3 _15356;
            float3 _15360;
            float _15363;
            float2 _15366;
            float3 _15368;
            float3 _15370;
            for (int _14436 = 0; _14436 < 4; _14453 = _15370, _14448 = _15368, _14446 = _15366, _14444 = _15363, _14441 = _15360, _14439 = _15356, _14438 = _15351, _14437 = _15346, _14436++)
            {
                int2 _10875 = int2(_14436 & 1, _14436 >> 1);
                int2 _10884 = min((_10842 + _10875), int2(_10821 - 1, _10824 - 1));
                int _10891 = (_10884.y * _10821) + _10884.x;
                if (abs(as_type<float>(_1683._m0[_10891] & 4294967040u) - _10852) > _10865)
                {
                    _15370 = _14453;
                    _15368 = _14448;
                    _15366 = _14446;
                    _15363 = _14444;
                    _15360 = _14441;
                    _15356 = _14439;
                    _15351 = _14438;
                    _15346 = _14437;
                    continue;
                }
                float2 _10910 = mix(float2(1.0) - _10846, _10846, float2(_10875));
                float _10916 = fast::max(_10910.x * _10910.y, 0.00999999977648258209228515625);
                float3 _15359;
                if ((_11084 & 1) != 0)
                {
                    float2 _10937 = unpack_snorm2x16_to_float(_1683._m0[_10827 + _10891]);
                    float _11090 = _10937.x;
                    float _11094 = _10937.y;
                    float _11096 = (1.0 - abs(_11090)) - abs(_11094);
                    float3 _11099 = float3(_11090, _11094, _11096);
                    float3 _14458;
                    if (_11096 < 0.0)
                    {
                        float2 _11118 = (float2(1.0) - abs(_11099.yx)) * float2((_11090 >= 0.0) ? 1.0 : (-1.0), (_11094 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13089 = _11099;
                        _13089.x = _11118.x;
                        _13089.y = _11118.y;
                        _14458 = _13089;
                    }
                    else
                    {
                        _14458 = _11099;
                    }
                    _15359 = _14439 + (fast::normalize(_14458) * _10916);
                }
                else
                {
                    _15359 = _14439;
                }
                float3 _15362;
                float _15365;
                if ((_11084 & 2) != 0)
                {
                    int _10951 = (2 * _10827) + _10891;
                    _15365 = _14444 + (_10916 * as_type<float>(_1683._m0[(3 * _10827) + _10891]));
                    _15362 = _14441 + ((float3(float(_1683._m0[_10951] & 511u), float((_1683._m0[_10951] >> uint(9)) & 511u), float((_1683._m0[_10951] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10951] >> uint(27)) - 24))) * _10916);
                }
                else
                {
                    _15365 = _14444;
                    _15362 = _14441;
                }
                float2 _15367;
                float3 _15369;
                float3 _15371;
                if ((_11084 & 4) != 0)
                {
                    float2 _10980 = float2(as_type<half2>(_1683._m0[(5 * _10827) + _10891]));
                    int _10988 = (4 * _10827) + _10891;
                    int _11002 = (6 * _10827) + _10891;
                    _15371 = _14453 + ((float3(float(_1683._m0[_11002] & 511u), float((_1683._m0[_11002] >> uint(9)) & 511u), float((_1683._m0[_11002] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_11002] >> uint(27)) - 24))) * (_10916 * _10980.y));
                    _15369 = _14448 + ((float3(float(_1683._m0[_10988] & 511u), float((_1683._m0[_10988] >> uint(9)) & 511u), float((_1683._m0[_10988] >> uint(18)) & 511u)) * exp2(float(int(_1683._m0[_10988] >> uint(27)) - 24))) * (_10916 * _10980.x));
                    _15367 = _14446 + (_10980 * _10916);
                }
                else
                {
                    _15371 = _14453;
                    _15369 = _14448;
                    _15367 = _14446;
                }
                _15370 = _15371;
                _15368 = _15369;
                _15366 = _15367;
                _15363 = _15365;
                _15360 = _15362;
                _15356 = _15359;
                _15351 = _14438 + (_10916 * float(_1683._m0[_10891] & 255u));
                _15346 = _14437 + _10916;
            }
            if (_14437 < 9.9999997473787516355514526367188e-05)
            {
                _14529 = 1.0;
                _14519 = float3(0.0, 1.0, 0.0);
                _14510 = float3(0.0);
                _14501 = 1.0;
                _14493 = float3(0.0);
                _14486 = float3(0.0);
                _14479 = float2(0.0);
                _14478 = false;
                break;
            }
            float3 _14528;
            if (dot(_14439, _14439) > 9.9999999392252902907785028219223e-09)
            {
                _14528 = fast::normalize(_14439);
            }
            else
            {
                _14528 = float3(0.0, 1.0, 0.0);
            }
            float3 _14449;
            if (_14446.x > 9.9999997473787516355514526367188e-06)
            {
                _14449 = _14448 / float3(_14446.x);
            }
            else
            {
                _14449 = float3(0.0);
            }
            float3 _14454;
            if (_14446.y > 9.9999997473787516355514526367188e-06)
            {
                _14454 = _14453 / float3(_14446.y);
            }
            else
            {
                _14454 = float3(0.0);
            }
            _14529 = _14438 / (255.0 * _14437);
            _14519 = _14528;
            _14510 = _14441 / float3(_14437);
            _14501 = _14444 / _14437;
            _14493 = _14449;
            _14486 = _14454;
            _14479 = _14446 / float2(_14437);
            _14478 = true;
            break;
        } while(false);
        float3 _14759;
        if (_14478)
        {
            bool _11212;
            int _11249;
            float3 _14540;
            do
            {
                _11249 = int(_296._m35.w + 0.5);
                _11212 = (_11249 & 1) != 0;
                float3 _14539;
                if (_11212)
                {
                    _14539 = fast::max(float3(_14529), ((((((_4439 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14529) + ((_4439 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14529) + ((_4439 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14529);
                }
                else
                {
                    _14539 = float3(1.0);
                }
                float3 _11223 = _14391 * _14539;
                if ((_11249 & 2) == 0)
                {
                    _14540 = _11223;
                    break;
                }
                _14540 = mix(_11223, _14510 + (_11223 * _14501), float3(_296._m36.y));
                break;
            } while(false);
            float3 _14580;
            do
            {
                float3 _14579;
                if (_11212)
                {
                    float _11303 = sqrt(fast::clamp(1.0 - _14529, 0.0, 1.0));
                    _14579 = _14400 * smoothstep((_11303 - 0.20000000298023223876953125) - _14255, _11303, dot(_14519, reflect(-_4094, _14300)));
                }
                else
                {
                    _14579 = _14400;
                }
                if ((_11249 & 4) == 0)
                {
                    _14580 = _14579;
                    break;
                }
                float _11325 = fast::max(_296._m36.w, 0.00999999977648258209228515625);
                float _11330 = fast::clamp(_14255 / (0.5 * _11325), 0.0, 1.0);
                _14580 = mix(_14579, mix(_14493, _14486, float3(_11330)), float3(fast::clamp((mix(_14479.x, _14479.y, _11330) * (1.0 - smoothstep(0.60000002384185791015625 * _11325, _11325, _14255))) * _296._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _14759 = _4669 + (((_4658 * (_14540 - _14391)) + (_4653 * (_14580 - _14400))) * _14419);
        }
        else
        {
            _14759 = _4669;
        }
        float3 _14954;
        if (_296._m13.w > 0.5)
        {
            float2 _11395 = fast::clamp(floor(gl_FragCoord.xy * _296._m12.xy), float2(0.0), _296._m13.xy - float2(1.0));
            uint _11423 = uint((((fast::clamp(floor((log2(fast::max(dot(_296._m11.xyz, in.m_3365) + _296._m11.w, 9.9999999747524270787835121154785e-07)) * _296._m12.z) + _296._m12.w), 0.0, _296._m13.z - 1.0) * _296._m13.y) + _11395.y) * _296._m13.x) + _11395.x);
            uint _11425 = _11423 >> uint(2);
            uint _11427 = _11423 & 3u;
            uint _11431 = _3493._m0[_11425][_11427] & 65535u;
            uint _11433 = _3493._m0[_11425][_11427] >> uint(16);
            float3 _14758;
            _14758 = _14759;
            float3 _4820;
            spvUnsafeArray<float2, 3> _11997;
            spvUnsafeArray<float2, 3> _11998;
            spvUnsafeArray<float2, 3> _12360;
            spvUnsafeArray<float2, 3> _12361;
            for (uint _14609 = _11431; _14609 < (_11431 + _11433); _14758 = _4820, _14609++)
            {
                uint _11439 = _14609 / 3u;
                uint _11452 = (_3514._m0[_11439 >> uint(2)][_11439 & 3u] >> ((_14609 - (_11439 * 3u)) * 10u)) & 1023u;
                float3 _11469 = _3358._m0[_11452].xyz - in.m_3365;
                float _11472 = dot(_11469, _11469);
                float _11476 = _11472 * _3358._m0[_11452].w;
                float _11481 = fast::clamp(1.0 - (_11476 * _11476), 0.0, 1.0);
                float3 _11486 = _11469 * rsqrt(fast::max(_11472, 9.9999999392252902907785028219223e-09));
                float _11504 = fast::clamp((dot(-_11486, _3400._m0[_11452].xyz) * _3392._m0[_11452].w) + _3400._m0[_11452].w, 0.0, 1.0);
                float3 _11517 = _3392._m0[_11452].xyz * ((((_11481 * _11481) * _11504) * _11504) / fast::max(_11472, 9.9999997473787516355514526367188e-05));
                float3 _14756;
                if (_4110)
                {
                    float _14646;
                    do
                    {
                        uint _11555 = uint(_296._m21.z);
                        if (_11452 < _11555)
                        {
                            float _11577 = _296._m26[_11452].z * fast::max((_296._m15[_11452] * float4(in.m_3365, 1.0)).w, 0.0);
                            float4 _11601 = _296._m15[_11452] * float4((in.m_3365 + (_4105 * (_11577 * _296._m25.x))) + (_11486 * (_11577 * _296._m25.y)), 1.0);
                            float _11603 = _11601.w;
                            if (_11603 <= 0.0)
                            {
                                _14646 = 1.0;
                                break;
                            }
                            float3 _11612 = _11601.xyz / float3(_11603);
                            float _11614 = _11612.x;
                            bool _11615 = _11614 < 0.0;
                            bool _11622;
                            if (!_11615)
                            {
                                _11622 = _11614 > 1.0;
                            }
                            else
                            {
                                _11622 = _11615;
                            }
                            bool _11629;
                            if (!_11622)
                            {
                                _11629 = _11612.y < 0.0;
                            }
                            else
                            {
                                _11629 = _11622;
                            }
                            bool _11636;
                            if (!_11629)
                            {
                                _11636 = _11612.y > 1.0;
                            }
                            else
                            {
                                _11636 = _11629;
                            }
                            bool _11643;
                            if (!_11636)
                            {
                                _11643 = _11612.z > 1.0;
                            }
                            else
                            {
                                _11643 = _11636;
                            }
                            if (_11643)
                            {
                                _14646 = 1.0;
                                break;
                            }
                            float _11649 = _11612.z;
                            float2 _11822 = _296._m26[_11452].xy + (_11612.xy * _296._m23.zw);
                            float2 _11835 = _296._m22.xy * 0.5;
                            float4 _11848 = float4(_296._m26[_11452].xy + _11835, (_296._m26[_11452].xy + _296._m23.zw) - _11835);
                            float _14644;
                            do
                            {
                                int _11865 = int(_296._m25.z);
                                if (_11865 > 0)
                                {
                                    float2 _11899 = _296._m22.xy * _296._m25.w;
                                    float _11901 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11909 = 1.0 / float(_11865);
                                    float _14642;
                                    float _14643;
                                    float2 _14645;
                                    _14645 = float2(cos(_11901), sin(_11901));
                                    _14643 = 0.0;
                                    _14642 = 0.0;
                                    for (int _14641 = 0; _14641 < _11865; )
                                    {
                                        float _11920 = (float(_14641) + 0.5) * _11909;
                                        float2 _11924 = _14645 * sqrt(_11920);
                                        float _11927 = 1.0 - (0.5 * _11920);
                                        _14645 = float2((_14645.x * (-0.7373688220977783203125)) - (_14645.y * 0.675490319728851318359375), (_14645.x * 0.675490319728851318359375) + (_14645.y * (-0.7373688220977783203125)));
                                        _14643 += _11927;
                                        _14642 += (_11927 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_11822 + (_11924 * _11899), _11848.xy, _11848.zw), _11649).xy, _11649));
                                        _14641++;
                                        continue;
                                    }
                                    _14644 = _14642 / _14643;
                                    break;
                                }
                                float _14640;
                                do
                                {
                                    int _12013 = int(_296._m22.z);
                                    if (_12013 <= 0)
                                    {
                                        float2 _12023 = fast::clamp(_11822, _11848.xy, _11848.zw);
                                        _14640 = spvDepthCast(_316).sample_compare(_316Smplr, float3(_12023, _11649).xy, _11649);
                                        break;
                                    }
                                    float2 _12036 = (_11822 / _296._m22.xy) + float2(0.5);
                                    float2 _12037 = floor(_12036);
                                    float2 _12042 = _12036 - _12037;
                                    float2 _12045 = _12037 - float2(0.5);
                                    bool _12049 = _12013 == 1;
                                    if (_12049)
                                    {
                                        float2 _12052 = _12042 * 2.0;
                                        _11997[0] = float2(3.0) - _12052;
                                        _11997[1] = float2(1.0) + _12052;
                                        _11998[0] = ((float2(2.0) - _12042) / _11997[0]) - float2(1.0);
                                        _11998[1] = (_12042 / _11997[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12079 = _12042 * 3.0;
                                        _11997[0] = float2(4.0) - _12079;
                                        _11997[1] = float2(7.0);
                                        _11997[2] = float2(1.0) + _12079;
                                        _11998[0] = ((float2(3.0) - (_12042 * 2.0)) / _11997[0]) - float2(2.0);
                                        _11998[1] = (float2(3.0) + _12042) / _11997[1];
                                        _11998[2] = (_12042 / _11997[2]) + float2(2.0);
                                    }
                                    int _15483 = _12049 ? 2 : 3;
                                    int _14630;
                                    float _14633;
                                    _14633 = 0.0;
                                    _14630 = 0;
                                    float _14639;
                                    for (; _14630 < _15483; _14633 = _14639, _14630++)
                                    {
                                        _14639 = _14633;
                                        for (int _14636 = 0; _14636 < _15483; )
                                        {
                                            _14639 += ((_11997[_14636].x * _11997[_14630].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12045 + float2(_11998[_14636].x, _11998[_14630].y)), _11848.xy, _11848.zw), _11649).xy, _11649));
                                            _14636++;
                                            continue;
                                        }
                                    }
                                    _14640 = _14633 * (_12049 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14644 = _14640;
                                break;
                            } while(false);
                            _14646 = _14644;
                            break;
                        }
                        uint _11661 = _11452 - _11555;
                        if (_11661 >= uint(_296._m21.w))
                        {
                            _14646 = 1.0;
                            break;
                        }
                        float _11682 = _296._m27[_11661].w * length(in.m_3365 - _296._m27[_11661].xyz);
                        float3 _11700 = ((in.m_3365 + (_4105 * (_11682 * _296._m25.x))) + (_11486 * (_11682 * _296._m25.y))) - _296._m27[_11661].xyz;
                        float3 _11702 = abs(_11700);
                        float _11704 = _11702.x;
                        float _11706 = _11702.y;
                        bool _11707 = _11704 >= _11706;
                        bool _11715;
                        if (_11707)
                        {
                            _11715 = _11704 >= _11702.z;
                        }
                        else
                        {
                            _11715 = _11707;
                        }
                        float _14610;
                        int _14612;
                        if (_11715)
                        {
                            _14612 = (_11700.x > 0.0) ? 0 : 1;
                            _14610 = _11704;
                        }
                        else
                        {
                            float _11727 = _11702.z;
                            bool _11728 = _11706 >= _11727;
                            int _14613;
                            if (_11728)
                            {
                                _14613 = (_11700.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14613 = (_11700.z > 0.0) ? 4 : 5;
                            }
                            _14612 = _14613;
                            _14610 = _11728 ? _11706 : _11727;
                        }
                        if (_14610 <= 0.0)
                        {
                            _14646 = 1.0;
                            break;
                        }
                        float2 _11765 = float2(dot(_11700, _1217[_14612]), dot(_11700, _1226[_14612])) / float2(_14610 * _296._m24.z);
                        float _11772 = _296._m28[_11661].z + (_296._m28[_11661].w / _14610);
                        if (_11772 > 1.0)
                        {
                            _14646 = 1.0;
                            break;
                        }
                        float2 _11790 = _296._m28[_11661].xy + (float2(float(spvSMod(_14612, 3)), float(_14612 / 3)) * _296._m24.xy);
                        float2 _12185 = _11790 + (float2(0.5 + (0.5 * _11765.x), 0.5 - (0.5 * _11765.y)) * _296._m24.xy);
                        float2 _12198 = _296._m22.xy * 0.5;
                        float4 _12211 = float4(_11790 + _12198, (_11790 + _296._m24.xy) - _12198);
                        float _14628;
                        do
                        {
                            int _12228 = int(_296._m25.z);
                            if (_12228 > 0)
                            {
                                float2 _12262 = _296._m22.xy * _296._m25.w;
                                float _12264 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _296._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12272 = 1.0 / float(_12228);
                                float _14626;
                                float _14627;
                                float2 _14629;
                                _14629 = float2(cos(_12264), sin(_12264));
                                _14627 = 0.0;
                                _14626 = 0.0;
                                for (int _14625 = 0; _14625 < _12228; )
                                {
                                    float _12283 = (float(_14625) + 0.5) * _12272;
                                    float2 _12287 = _14629 * sqrt(_12283);
                                    float _12290 = 1.0 - (0.5 * _12283);
                                    _14629 = float2((_14629.x * (-0.7373688220977783203125)) - (_14629.y * 0.675490319728851318359375), (_14629.x * 0.675490319728851318359375) + (_14629.y * (-0.7373688220977783203125)));
                                    _14627 += _12290;
                                    _14626 += (_12290 * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12185 + (_12287 * _12262), _12211.xy, _12211.zw), _11772).xy, _11772));
                                    _14625++;
                                    continue;
                                }
                                _14628 = _14626 / _14627;
                                break;
                            }
                            float _14624;
                            do
                            {
                                int _12376 = int(_296._m22.z);
                                if (_12376 <= 0)
                                {
                                    _14624 = spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_12185, _12211.xy, _12211.zw), _11772).xy, _11772);
                                    break;
                                }
                                float2 _12399 = (_12185 / _296._m22.xy) + float2(0.5);
                                float2 _12400 = floor(_12399);
                                float2 _12405 = _12399 - _12400;
                                float2 _12408 = _12400 - float2(0.5);
                                bool _12412 = _12376 == 1;
                                if (_12412)
                                {
                                    float2 _12415 = _12405 * 2.0;
                                    _12360[0] = float2(3.0) - _12415;
                                    _12360[1] = float2(1.0) + _12415;
                                    _12361[0] = ((float2(2.0) - _12405) / _12360[0]) - float2(1.0);
                                    _12361[1] = (_12405 / _12360[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12442 = _12405 * 3.0;
                                    _12360[0] = float2(4.0) - _12442;
                                    _12360[1] = float2(7.0);
                                    _12360[2] = float2(1.0) + _12442;
                                    _12361[0] = ((float2(3.0) - (_12405 * 2.0)) / _12360[0]) - float2(2.0);
                                    _12361[1] = (float2(3.0) + _12405) / _12360[1];
                                    _12361[2] = (_12405 / _12360[2]) + float2(2.0);
                                }
                                int _15486 = _12412 ? 2 : 3;
                                int _14614;
                                float _14617;
                                _14617 = 0.0;
                                _14614 = 0;
                                float _14623;
                                for (; _14614 < _15486; _14617 = _14623, _14614++)
                                {
                                    _14623 = _14617;
                                    for (int _14620 = 0; _14620 < _15486; )
                                    {
                                        _14623 += ((_12360[_14620].x * _12360[_14614].y) * spvDepthCast(_316).sample_compare(_316Smplr, float3(fast::clamp(_296._m22.xy * (_12408 + float2(_12361[_14620].x, _12361[_14614].y)), _12211.xy, _12211.zw), _11772).xy, _11772));
                                        _14620++;
                                        continue;
                                    }
                                }
                                _14624 = _14617 * (_12412 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14628 = _14624;
                            break;
                        } while(false);
                        _14646 = _14628;
                        break;
                    } while(false);
                    _14756 = _11517 * _14646;
                }
                else
                {
                    _14756 = _11517;
                }
                float3 _4772 = fast::normalize(_11486 + _4094);
                float _4777 = fast::clamp(dot(_13464, _11486), 0.0, 1.0);
                float _4782 = fast::clamp(dot(_13464, _4772), 0.0, 1.0);
                float3 _12547 = _4445 + (_9959 * powr(1.0 - fast::clamp(dot(_4094, _4772), 0.0, 1.0), 5.0));
                float _12561 = ((_4782 * _4782) * _9974) + 1.0;
                _4820 = _14758 + (((((float3(1.0) - _12547) * _4439) + ((_12547 * ((_9969 / ((3.1415927410125732421875 * _12561) * _12561)) * (0.5 / fast::max((_4777 * _10000) + (_14305 * sqrt(((_4777 * _4777) * _9996) + _9969)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4777) * _14756);
            }
            _14954 = _14758;
        }
        else
        {
            _14954 = _14759;
        }
        _14950 = _14954;
    }
    float4 _4837 = _4832.sample(_2326, _3745);
    float _4858 = -length(_4093);
    float _15018;
    if (_296._m9.w != 0.0)
    {
        float _4882 = _296._m9.w * (in.m_3365 - _296._m6.xyz).y;
        float _15015;
        if (abs(_4882) < 9.9999997473787516355514526367188e-05)
        {
            _15015 = 1.0 - (0.5 * _4882);
        }
        else
        {
            _15015 = (1.0 - exp(fast::min(-_4882, 60.0))) / _4882;
        }
        _15018 = 1.0 - exp((_4858 * (_296._m7.w * exp(fast::min((-_296._m9.w) * (_296._m6.y - _296._m6.w), 30.0)))) * _15015);
    }
    else
    {
        _15018 = 1.0 - exp(_4858 * _296._m7.w);
    }
    float3 _4933 = mix(mix(_14950, _14264, float3(_2675._m1.y)) + (((_2675._m5.xyz * _4837.xyz) * (float3(1.0) + in.m_4107.yzw)) * in.m_4400.z), _296._m7.xyz, float3(_15018));
    float3 _15019;
    if (_296._m33.w > 0.5)
    {
        _15019 = _4933 / (float3(1.0) + _4933);
    }
    else
    {
        _15019 = _4933;
    }
    out.m_4945 = float4(_15019, in.m_3764.w * in.m_3797.w);
    float2 _15172;
    do
    {
        if (in.m_4955.w <= 0.0)
        {
            _15172 = float2(0.0);
            break;
        }
        _15172 = ((in.m_4955.xy / float2(in.m_4955.w)) - (in.m_4954.xy / float2(in.m_4954.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4953 = _15172;
    return out;
}

