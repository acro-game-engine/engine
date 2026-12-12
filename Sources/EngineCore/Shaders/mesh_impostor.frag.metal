// Generated from mesh_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: b824d813f70c8c0a
// glsl-fnv1a64: 04fd9354d86b7400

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

struct _457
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

struct _1576
{
    uint _m0[1];
};

struct _1838
{
    uint _m0[1];
};

struct _2830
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

struct _3325
{
    float4 _m0[1024];
};

struct _3359
{
    float4 _m0[1024];
};

struct _3367
{
    float4 _m0[1024];
};

struct _3460
{
    uint4 _m0[1024];
};

struct _3481
{
    uint4 _m0[1024];
};

constant spvUnsafeArray<float3, 4> _1059 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1375 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1383 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2543 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5089 [[color(0)]];
    float2 m_5097 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3334 [[user(locn0)]];
    float3 m_2901 [[user(locn1)]];
    float2 m_3714 [[user(locn2)]];
    float4 m_3873 [[user(locn3)]];
    float3 m_2935 [[user(locn4)]];
    float4 m_4261 [[user(locn5)]];
    float4 m_5098 [[user(locn6)]];
    float4 m_5099 [[user(locn7)]];
    float4 m_2906 [[user(locn8)]];
    float4 m_3717 [[user(locn9)]];
    float4 m_3696 [[user(locn10)]];
    float3 m_3273 [[user(locn11)]];
    float3 m_3276 [[user(locn12)]];
    float3 m_3279 [[user(locn13)]];
    float4 m_3727 [[user(locn14)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2830& _2832 [[buffer(2)]], constant _3325& _3327 [[buffer(3)]], constant _3359& _3361 [[buffer(4)]], constant _3367& _3369 [[buffer(5)]], constant _3460& _3462 [[buffer(6)]], constant _3481& _3483 [[buffer(7)]], constant _457& _459 [[buffer(15)]], const device _1576& _1578 [[buffer(22)]], const device _1838& _1840 [[buffer(24)]], texture2d<float> _479 [[texture(0)]], texture2d<float> _3845 [[texture(1)]], texture2d<float> _4340 [[texture(2)]], texture2d<float> _3103 [[texture(3)]], texture2d<float> _3647 [[texture(4)]], texture2d<float> _4979 [[texture(5)]], texture2d<float> _2481 [[texture(6)]], texture2d<float> _2587 [[texture(7)]], sampler _479Smplr [[sampler(0)]], sampler _2483 [[sampler(1)]], sampler _2589 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float3 _3711 = fast::normalize(float3(dot(in.m_2901, in.m_3273), dot(in.m_2901, in.m_3276), dot(in.m_2901, in.m_3279)));
    float _5193 = floor(in.m_3727.x + 0.5);
    float _5199 = floor(_5193 / in.m_3696.w);
    float2 _5206 = float2(_5193 - (in.m_3696.w * _5199), _5199);
    float2 _5208 = fast::clamp(in.m_3714, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5218 = float2(in.m_3696.w);
    float4 _3736 = _3103.sample(_2483, ((_5206 + float2(_5208.x, 1.0 - _5208.y)) / _5218));
    float _5227 = floor(in.m_3727.y + 0.5);
    float _5233 = floor(_5227 / in.m_3696.w);
    float2 _5240 = float2(_5227 - (in.m_3696.w * _5233), _5233);
    float2 _5242 = fast::clamp(in.m_3717.xy, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float4 _3752 = _3103.sample(_2483, ((_5240 + float2(_5242.x, 1.0 - _5242.y)) / _5218));
    float _5261 = floor(in.m_3727.z + 0.5);
    float _5267 = floor(_5261 / in.m_3696.w);
    float2 _5274 = float2(_5261 - (in.m_3696.w * _5267), _5267);
    float2 _5276 = fast::clamp(in.m_3717.zw, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float4 _3768 = _3103.sample(_2483, ((_5274 + float2(_5276.x, 1.0 - _5276.y)) / _5218));
    float2 _5352 = float2(in.m_3696.w - 1.0);
    float2 _5356 = ((_5206 / _5352) * 2.0) - float2(1.0);
    float _5376 = _5356.x;
    float _5378 = _5356.y;
    float _5380 = (_5376 + _5378) * 0.5;
    float _5386 = (_5376 - _5378) * 0.5;
    float3 _5396 = fast::normalize(float3(_5380, (1.0 - abs(_5380)) - abs(_5386), _5386));
    float3 _13469;
    if (_5396.y > 0.999000012874603271484375)
    {
        _13469 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _13469 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _5396));
    }
    float2 _5464 = ((_5240 / _5352) * 2.0) - float2(1.0);
    float _5484 = _5464.x;
    float _5486 = _5464.y;
    float _5488 = (_5484 + _5486) * 0.5;
    float _5494 = (_5484 - _5486) * 0.5;
    float3 _5504 = fast::normalize(float3(_5488, (1.0 - abs(_5488)) - abs(_5494), _5494));
    float3 _13471;
    if (_5504.y > 0.999000012874603271484375)
    {
        _13471 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _13471 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _5504));
    }
    float2 _5572 = ((_5274 / _5352) * 2.0) - float2(1.0);
    float _5592 = _5572.x;
    float _5594 = _5572.y;
    float _5596 = (_5592 + _5594) * 0.5;
    float _5602 = (_5592 - _5594) * 0.5;
    float3 _5612 = fast::normalize(float3(_5596, (1.0 - abs(_5596)) - abs(_5602), _5602));
    float3 _13474;
    if (_5612.y > 0.999000012874603271484375)
    {
        _13474 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _13474 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _5612));
    }
    float2 _5634 = fast::clamp(in.m_3714 + ((float2(dot(_3711, _13469), dot(_3711, cross(_5396, _13469))) * ((((_3736.w * 2.0) - 1.0) - dot(in.m_2935, _5396)) / fast::max(dot(_3711, _5396), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5645 = (_5206 + float2(_5634.x, 1.0 - _5634.y)) / _5218;
    float2 _5667 = fast::clamp(in.m_3717.xy + ((float2(dot(_3711, _13471), dot(_3711, cross(_5504, _13471))) * ((((_3752.w * 2.0) - 1.0) - dot(in.m_2935, _5504)) / fast::max(dot(_3711, _5504), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5678 = (_5240 + float2(_5667.x, 1.0 - _5667.y)) / _5218;
    float2 _5700 = fast::clamp(in.m_3717.zw + ((float2(dot(_3711, _13474), dot(_3711, cross(_5612, _13474))) * ((((_3768.w * 2.0) - 1.0) - dot(in.m_2935, _5612)) / fast::max(dot(_3711, _5612), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5711 = (_5274 + float2(_5700.x, 1.0 - _5700.y)) / _5218;
    float4 _3850 = _3845.sample(_2483, _5645);
    float4 _3858 = _3845.sample(_2483, _5678);
    float4 _3867 = _3845.sample(_2483, _5711);
    float4 _3871 = ((_3850 * in.m_3696.x) + (_3858 * in.m_3696.y)) + (_3867 * in.m_3696.z);
    float3 _3881 = _3871.xyz;
    float3 _3882 = (in.m_3873.xyz * _2832._m0.xyz) * _3881;
    if ((_2832._m0.w * _3871.w) < _2832._m6.x)
    {
        discard_fragment();
    }
    float3 _13480;
    if (_2832._m1.x > 0.5)
    {
        float2 _3915 = floor(in.m_3334.xz * float2(0.5));
        _13480 = _3882 * ((mod(abs(_3915.x + _3915.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _13480 = _3882;
    }
    float3 _13799;
    float _14397;
    float2 _14472;
    if (_2832._m3.w > 0.5)
    {
        float3 _5770;
        float2 _5777;
        float _13478;
        do
        {
            float3 _5741 = float4(_2832._m2.w, _2832._m3.w, 0.0, 0.0).xyy;
            float3 _5744 = floor(_5741 * float3(1.52587890625e-05));
            float3 _5749 = _5741 - (_5744 * 65536.0);
            float3 _5752 = floor(_5749 * float3(0.00390625));
            float3 _5760 = _5749 - (_5752 * 256.0);
            _5770 = (float3(_5760.x, _5752.x, _5744.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5777 = float2(_5760.y, _5752.y) * float2(0.0039215688593685626983642578125);
            float _5780 = _5744.y - 128.0;
            float _5786 = floor(_5780 * 0.03125) * 0.3333333432674407958984375;
            float3 _5792 = fast::normalize(in.m_2901);
            float _5796 = dot(_5792, in.m_2906.xyz);
            float _5808 = (_5796 / fast::max(length(in.m_2906.xyz - (_5792 * _5796)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5808) < (-2.0))
            {
                _13478 = 0.0;
                break;
            }
            float3 _5816 = in.m_2935 * (4.0 * exp2(mod(_5780, 32.0) * 0.3333333432674407958984375));
            float3 _5860 = floor(_5816);
            float3 _5863 = _5816 - _5860;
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
            float3 _5822 = (_5816 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6173 = floor(_5822);
            float3 _6176 = _5822 - _6173;
            float3 _6184 = (_6176 * _6176) * (float3(3.0) - (_6176 * 2.0));
            uint3 _6251 = uint3(int3(_6173));
            uint _6264 = (((_6251.x * 1597334677u) ^ (_6251.y * 3812015801u)) ^ (_6251.z * 2798796415u)) * 1597334677u;
            uint3 _6279 = uint3(int3(_6173 + float3(1.0, 0.0, 0.0)));
            uint _6292 = (((_6279.x * 1597334677u) ^ (_6279.y * 3812015801u)) ^ (_6279.z * 2798796415u)) * 1597334677u;
            float _6193 = _6184.x;
            uint3 _6307 = uint3(int3(_6173 + float3(0.0, 1.0, 0.0)));
            uint _6320 = (((_6307.x * 1597334677u) ^ (_6307.y * 3812015801u)) ^ (_6307.z * 2798796415u)) * 1597334677u;
            uint3 _6335 = uint3(int3(_6173 + float3(1.0, 1.0, 0.0)));
            uint _6348 = (((_6335.x * 1597334677u) ^ (_6335.y * 3812015801u)) ^ (_6335.z * 2798796415u)) * 1597334677u;
            float _6209 = _6184.y;
            uint3 _6363 = uint3(int3(_6173 + float3(0.0, 0.0, 1.0)));
            uint _6376 = (((_6363.x * 1597334677u) ^ (_6363.y * 3812015801u)) ^ (_6363.z * 2798796415u)) * 1597334677u;
            uint3 _6391 = uint3(int3(_6173 + float3(1.0, 0.0, 1.0)));
            uint _6404 = (((_6391.x * 1597334677u) ^ (_6391.y * 3812015801u)) ^ (_6391.z * 2798796415u)) * 1597334677u;
            uint3 _6419 = uint3(int3(_6173 + float3(0.0, 1.0, 1.0)));
            uint _6432 = (((_6419.x * 1597334677u) ^ (_6419.y * 3812015801u)) ^ (_6419.z * 2798796415u)) * 1597334677u;
            uint3 _6447 = uint3(int3(_6173 + float3(1.0)));
            uint _6460 = (((_6447.x * 1597334677u) ^ (_6447.y * 3812015801u)) ^ (_6447.z * 2798796415u)) * 1597334677u;
            float _5827 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5786);
            float _5831 = ((mix(mix(mix(float((_5951 ^ (_5951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5979 ^ (_5979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), mix(float((_6007 ^ (_6007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6035 ^ (_6035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), _5896), mix(mix(float((_6063 ^ (_6063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6091 ^ (_6091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), mix(float((_6119 ^ (_6119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6147 ^ (_6147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5880), _5896), _5871.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6264 ^ (_6264 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6292 ^ (_6292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6193), mix(float((_6320 ^ (_6320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6348 ^ (_6348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6193), _6209), mix(mix(float((_6376 ^ (_6376 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6404 ^ (_6404 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6193), mix(float((_6432 ^ (_6432 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6460 ^ (_6460 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6193), _6209), _6184.z) * 0.3499999940395355224609375)) - 0.5;
            _13478 = smoothstep(-_5827, _5827, (_5808 + (-24.450000762939453125)) + (_5831 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5786)));
            break;
        } while(false);
        _14472 = _5777;
        _14397 = _13478;
        _13799 = mix(_13480, (in.m_3873.xyz * _5770) * mix(float3(1.0), _3881 * 2.0, float3(0.5)), float3(_13478));
    }
    else
    {
        _14472 = float2(0.0);
        _14397 = 0.0;
        _13799 = _13480;
    }
    float3 _3957 = fast::normalize(in.m_2901);
    bool _3961 = _2832._m6.w < (-0.5);
    float3 _13482;
    float4 _14279;
    if (_3961)
    {
        float4 _3971 = _3647.sample(_2483, in.m_3714);
        float3 _3981 = in.m_2906.xyz - (_3957 * dot(_3957, in.m_2906.xyz));
        float3 _13481;
        if (dot(_3981, _3981) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3990 = fast::normalize(_3981);
            _13481 = fast::normalize(((_3990 * ((_3971.x * 2.0) - 1.0)) + ((cross(_3957, _3990) * ((in.m_2906.w < 0.0) ? (-1.0) : 1.0)) * ((_3971.y * 2.0) - 1.0))) + (_3957 * ((_3971.z * 2.0) - 1.0)));
        }
        else
        {
            _13481 = _3957;
        }
        _14279 = _3971;
        _13482 = _13481;
    }
    else
    {
        _14279 = float4(0.5, 0.5, 1.0, 1.0);
        _13482 = _3957;
    }
    float3 _13617;
    if (_2832._m6.y > 0.5)
    {
        float3 _4067 = in.m_2906.xyz - (_13482 * dot(_13482, in.m_2906.xyz));
        float3 _13618;
        if (dot(_4067, _4067) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4075 = fast::normalize(_4067);
            float4 _4090 = _3103.sample(_2483, _5645);
            float3 _13485;
            if (_2832._m6.z > 0.5)
            {
                float2 _13484;
                if (_2832._m6.z > 1.5)
                {
                    _13484 = _4090.xw;
                }
                else
                {
                    _13484 = _4090.xy;
                }
                float2 _4111 = (_13484 * 2.0) - float2(1.0);
                _13485 = float3(_4111, sqrt(fast::clamp(1.0 - dot(_4111, _4111), 0.0, 1.0)));
            }
            else
            {
                _13485 = (_4090.xyz * 2.0) - float3(1.0);
            }
            float2 _4133 = _13485.xy * _2832._m4.z;
            _13618 = fast::normalize(((_4075 * _4133.x) + ((cross(_13482, _4075) * ((in.m_2906.w < 0.0) ? (-1.0) : 1.0)) * _4133.y)) + (_13482 * _13485.z));
        }
        else
        {
            _13618 = _13482;
        }
        _13617 = _13618;
    }
    else
    {
        _13617 = _13482;
    }
    float4 _4158 = _3103.sample(_2483, _5645);
    float4 _4167 = _3103.sample(_2483, _5678);
    float4 _4177 = _3103.sample(_2483, _5711);
    float3 _4186 = ((((_4158.xyz * in.m_3696.x) + (_4167.xyz * in.m_3696.y)) + (_4177.xyz * in.m_3696.z)) * 2.0) - float3(1.0);
    float3 _13615;
    if (dot(_4186, _4186) > 9.9999999747524270787835121154785e-07)
    {
        _13615 = fast::normalize(((in.m_3273 * _4186.x) + (in.m_3276 * _4186.y)) + (in.m_3279 * _4186.z));
    }
    else
    {
        _13615 = _13617;
    }
    bool _4211 = _2832._m5.w > 0.5;
    float _13612;
    if (_4211)
    {
        _13612 = fast::clamp(_2832._m1.z, 0.0, 1.0);
    }
    else
    {
        _13612 = 0.0;
    }
    bool _4229;
    if (_4211)
    {
        _4229 = !gl_FrontFacing;
    }
    else
    {
        _4229 = _4211;
    }
    float3 _13728;
    if (_4229 && (_13612 <= 0.0))
    {
        _13728 = -_13615;
    }
    else
    {
        _13728 = _13615;
    }
    float3 _4241 = fast::normalize(_459._m4.xyz);
    float3 _4247 = _459._m6.xyz - in.m_3334;
    float3 _4248 = fast::normalize(_4247);
    float3 _4253 = fast::normalize(_4241 + _4248);
    float3 _4259 = _3957 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4264 = in.m_4261.x > 0.5;
    float3 _14539;
    float _14591;
    if ((_459._m5.w > 0.5) && _4264)
    {
        float _6974;
        float _13696;
        float3 _13697;
        do
        {
            int _6966 = int(_459._m21.x);
            _6974 = dot(_459._m20.xyz, in.m_3334) + _459._m20.w;
            int _13619;
            _13619 = 0;
            for (;;)
            {
                bool _6980 = _13619 < (_6966 - 1);
                bool _6988;
                if (_6980)
                {
                    _6988 = _6974 > _459._m16[_13619];
                }
                else
                {
                    _6988 = _6980;
                }
                if (_6988)
                {
                    _13619++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6974 > _459._m16[_13619])
            {
                _13697 = float3(1.0);
                _13696 = 1.0;
                break;
            }
            float _7109;
            bool _7110;
            float _7006 = dot(_4259, _4241);
            float _7012 = sqrt(fast::max(1.0 - (_7006 * _7006), 0.0));
            float _13621;
            do
            {
                _7109 = _459._m25.z;
                _7110 = _7109 <= 0.0;
                if (_7110)
                {
                    _13621 = _459._m22.z;
                    break;
                }
                _13621 = fast::max(_459._m25.w * (length(float3(_459._m14[_13619][0].x, _459._m14[_13619][1].x, _459._m14[_13619][2].x)) / length(float3(_459._m14[0][0].x, _459._m14[0][1].x, _459._m14[0][2].x))), fast::min(_459._m25.w, 1.0));
                break;
            } while(false);
            float _13639;
            do
            {
                float4 _7167 = _459._m14[_13619] * float4(in.m_3334 + (_4259 * (_459._m18[_13619] * (1.0 + (_13621 * _7012)))), 1.0);
                float _7170 = _7167.x;
                bool _7171 = _7170 < 0.0;
                bool _7178;
                if (!_7171)
                {
                    _7178 = _7170 > 1.0;
                }
                else
                {
                    _7178 = _7171;
                }
                bool _7185;
                if (!_7178)
                {
                    _7185 = _7167.y < 0.0;
                }
                else
                {
                    _7185 = _7178;
                }
                bool _7192;
                if (!_7185)
                {
                    _7192 = _7167.y > 1.0;
                }
                else
                {
                    _7192 = _7185;
                }
                if (_7192)
                {
                    _13639 = 1.0;
                    break;
                }
                float2 _7205 = float2(float(_13619 & 1), float(_13619 >> 1)) * _459._m23.xy;
                float _7212 = fast::min(_7167.z, 1.0) - _459._m19[_13619];
                float2 _7235 = _7205 + (_7167.xy * _459._m23.xy);
                float2 _7248 = _459._m22.xy * 0.5;
                float4 _7261 = float4(_7205 + _7248, (_7205 + _459._m23.xy) - _7248);
                float _13637;
                do
                {
                    int _7278 = int(_7109);
                    if (_7278 > 0)
                    {
                        float2 _7312 = _459._m22.xy * _13621;
                        float _7314 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7322 = 1.0 / float(_7278);
                        float _13635;
                        float _13636;
                        float2 _13638;
                        _13638 = float2(cos(_7314), sin(_7314));
                        _13636 = 0.0;
                        _13635 = 0.0;
                        for (int _13634 = 0; _13634 < _7278; )
                        {
                            float _7333 = (float(_13634) + 0.5) * _7322;
                            float _7340 = 1.0 - (0.5 * _7333);
                            float2 _7350 = fast::clamp(_7235 + ((_13638 * sqrt(_7333)) * _7312), _7261.xy, _7261.zw);
                            _13638 = float2((_13638.x * (-0.7373688220977783203125)) - (_13638.y * 0.675490319728851318359375), (_13638.x * 0.675490319728851318359375) + (_13638.y * (-0.7373688220977783203125)));
                            _13636 += _7340;
                            _13635 += (_7340 * spvDepthCast(_479).sample_compare(_479Smplr, float3(_7350, _7212).xy, _7212));
                            _13634++;
                            continue;
                        }
                        _13637 = _13635 / _13636;
                        break;
                    }
                    float _13633;
                    do
                    {
                        int _7426 = int(_459._m22.z);
                        if (_7426 <= 0)
                        {
                            _13633 = spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_7235, _7261.xy, _7261.zw), _7212).xy, _7212);
                            break;
                        }
                        float2 _7449 = (_7235 / _459._m22.xy) + float2(0.5);
                        float2 _7450 = floor(_7449);
                        float2 _7455 = _7449 - _7450;
                        float2 _7458 = _7450 - float2(0.5);
                        bool _7462 = _7426 == 1;
                        spvUnsafeArray<float2, 3> _7410;
                        spvUnsafeArray<float2, 3> _7411;
                        if (_7462)
                        {
                            float2 _7465 = _7455 * 2.0;
                            _7410[0] = float2(3.0) - _7465;
                            _7410[1] = float2(1.0) + _7465;
                            _7411[0] = ((float2(2.0) - _7455) / _7410[0]) - float2(1.0);
                            _7411[1] = (_7455 / _7410[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7492 = _7455 * 3.0;
                            _7410[0] = float2(4.0) - _7492;
                            _7410[1] = float2(7.0);
                            _7410[2] = float2(1.0) + _7492;
                            _7411[0] = ((float2(3.0) - (_7455 * 2.0)) / _7410[0]) - float2(2.0);
                            _7411[1] = (float2(3.0) + _7455) / _7410[1];
                            _7411[2] = (_7455 / _7410[2]) + float2(2.0);
                        }
                        int _15745 = _7462 ? 2 : 3;
                        int _13623;
                        float _13626;
                        _13626 = 0.0;
                        _13623 = 0;
                        float _13632;
                        for (; _13623 < _15745; _13626 = _13632, _13623++)
                        {
                            _13632 = _13626;
                            for (int _13629 = 0; _13629 < _15745; )
                            {
                                float2 _7554 = fast::clamp(_459._m22.xy * (_7458 + float2(_7411[_13629].x, _7411[_13623].y)), _7261.xy, _7261.zw);
                                _13632 += ((_7410[_13629].x * _7410[_13623].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(_7554, _7212).xy, _7212));
                                _13629++;
                                continue;
                            }
                        }
                        _13633 = _13626 * (_7462 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13637 = _13633;
                    break;
                } while(false);
                _13639 = _13637;
                break;
            } while(false);
            float3 _13691;
            float _13694;
            if (_6974 > _459._m17[_13619])
            {
                float _7048 = (_6974 - _459._m17[_13619]) / (_459._m16[_13619] - _459._m17[_13619]);
                int _7050 = _13619 + 1;
                float3 _13692;
                float _13695;
                if (_7050 < _6966)
                {
                    float _13650;
                    do
                    {
                        if (_7110)
                        {
                            _13650 = _459._m22.z;
                            break;
                        }
                        _13650 = fast::max(_459._m25.w * (length(float3(_459._m14[_7050][0].x, _459._m14[_7050][1].x, _459._m14[_7050][2].x)) / length(float3(_459._m14[0][0].x, _459._m14[0][1].x, _459._m14[0][2].x))), fast::min(_459._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13669;
                    do
                    {
                        float4 _7653 = _459._m14[_7050] * float4(in.m_3334 + (_4259 * (_459._m18[_7050] * (1.0 + (_13650 * _7012)))), 1.0);
                        float _7656 = _7653.x;
                        bool _7657 = _7656 < 0.0;
                        bool _7664;
                        if (!_7657)
                        {
                            _7664 = _7656 > 1.0;
                        }
                        else
                        {
                            _7664 = _7657;
                        }
                        bool _7671;
                        if (!_7664)
                        {
                            _7671 = _7653.y < 0.0;
                        }
                        else
                        {
                            _7671 = _7664;
                        }
                        bool _7678;
                        if (!_7671)
                        {
                            _7678 = _7653.y > 1.0;
                        }
                        else
                        {
                            _7678 = _7671;
                        }
                        if (_7678)
                        {
                            _13669 = 1.0;
                            break;
                        }
                        float2 _7691 = float2(float(_7050 & 1), float(_7050 >> 1)) * _459._m23.xy;
                        float _7698 = fast::min(_7653.z, 1.0) - _459._m19[_7050];
                        float2 _7721 = _7691 + (_7653.xy * _459._m23.xy);
                        float2 _7734 = _459._m22.xy * 0.5;
                        float4 _7747 = float4(_7691 + _7734, (_7691 + _459._m23.xy) - _7734);
                        float _13667;
                        do
                        {
                            int _7764 = int(_7109);
                            if (_7764 > 0)
                            {
                                float2 _7798 = _459._m22.xy * _13650;
                                float _7800 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7808 = 1.0 / float(_7764);
                                float _13665;
                                float _13666;
                                float2 _13668;
                                _13668 = float2(cos(_7800), sin(_7800));
                                _13666 = 0.0;
                                _13665 = 0.0;
                                for (int _13664 = 0; _13664 < _7764; )
                                {
                                    float _7819 = (float(_13664) + 0.5) * _7808;
                                    float _7826 = 1.0 - (0.5 * _7819);
                                    float2 _7836 = fast::clamp(_7721 + ((_13668 * sqrt(_7819)) * _7798), _7747.xy, _7747.zw);
                                    _13668 = float2((_13668.x * (-0.7373688220977783203125)) - (_13668.y * 0.675490319728851318359375), (_13668.x * 0.675490319728851318359375) + (_13668.y * (-0.7373688220977783203125)));
                                    _13666 += _7826;
                                    _13665 += (_7826 * spvDepthCast(_479).sample_compare(_479Smplr, float3(_7836, _7698).xy, _7698));
                                    _13664++;
                                    continue;
                                }
                                _13667 = _13665 / _13666;
                                break;
                            }
                            float _13663;
                            do
                            {
                                int _7912 = int(_459._m22.z);
                                if (_7912 <= 0)
                                {
                                    _13663 = spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_7721, _7747.xy, _7747.zw), _7698).xy, _7698);
                                    break;
                                }
                                float2 _7935 = (_7721 / _459._m22.xy) + float2(0.5);
                                float2 _7936 = floor(_7935);
                                float2 _7941 = _7935 - _7936;
                                float2 _7944 = _7936 - float2(0.5);
                                bool _7948 = _7912 == 1;
                                spvUnsafeArray<float2, 3> _7896;
                                spvUnsafeArray<float2, 3> _7897;
                                if (_7948)
                                {
                                    float2 _7951 = _7941 * 2.0;
                                    _7896[0] = float2(3.0) - _7951;
                                    _7896[1] = float2(1.0) + _7951;
                                    _7897[0] = ((float2(2.0) - _7941) / _7896[0]) - float2(1.0);
                                    _7897[1] = (_7941 / _7896[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7978 = _7941 * 3.0;
                                    _7896[0] = float2(4.0) - _7978;
                                    _7896[1] = float2(7.0);
                                    _7896[2] = float2(1.0) + _7978;
                                    _7897[0] = ((float2(3.0) - (_7941 * 2.0)) / _7896[0]) - float2(2.0);
                                    _7897[1] = (float2(3.0) + _7941) / _7896[1];
                                    _7897[2] = (_7941 / _7896[2]) + float2(2.0);
                                }
                                int _15747 = _7948 ? 2 : 3;
                                int _13653;
                                float _13656;
                                _13656 = 0.0;
                                _13653 = 0;
                                float _13662;
                                for (; _13653 < _15747; _13656 = _13662, _13653++)
                                {
                                    _13662 = _13656;
                                    for (int _13659 = 0; _13659 < _15747; )
                                    {
                                        float2 _8040 = fast::clamp(_459._m22.xy * (_7944 + float2(_7897[_13659].x, _7897[_13653].y)), _7747.xy, _7747.zw);
                                        _13662 += ((_7896[_13659].x * _7896[_13653].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(_8040, _7698).xy, _7698));
                                        _13659++;
                                        continue;
                                    }
                                }
                                _13663 = _13656 * (_7948 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13667 = _13663;
                            break;
                        } while(false);
                        _13669 = _13667;
                        break;
                    } while(false);
                    _13695 = mix(_13639, _13669, _7048);
                    _13692 = mix(_1059[_13619], _1059[_7050], float3(_7048));
                }
                else
                {
                    _13695 = mix(_13639, 1.0, _7048);
                    _13692 = _1059[_13619];
                }
                _13694 = _13695;
                _13691 = _13692;
            }
            else
            {
                _13694 = _13639;
                _13691 = _1059[_13619];
            }
            _13697 = select(float3(1.0), _13691, bool3(_459._m22.w > 0.5));
            _13696 = _13694;
            break;
        } while(false);
        float _14592;
        if (_13696 > 0.0)
        {
            float _13777;
            do
            {
                float _8101 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13728, _4241));
                if ((_459._m21.y < 0.5) || (_8101 <= 0.0))
                {
                    _13777 = 1.0;
                    break;
                }
                int _8112 = int(_459._m24.w);
                int2 _8115 = int2(gl_FragCoord.xy);
                float2 _8122 = float2(_8115) / float2(float(1 << _8112));
                int2 _8126 = _8115 >> int2(_8112);
                int _8129 = int(_459._m21.y);
                float _8140 = (0.004999999888241291046142578125 * _6974) + 0.001000000047497451305389404296875;
                float _8142 = 0.100000001490116119384765625 * _6974;
                float _13755;
                float _13756;
                float _13757;
                _13757 = 0.0;
                _13756 = 255.0;
                _13755 = 0.0;
                float _13763;
                float _13768;
                float _13772;
                float _15609;
                int _13754 = -1;
                float _13764 = _8142;
                for (; _13754 <= 1; _13757 = _13768, _13756 = _15609, _13755 = _13772, _13754++, _13764 = _13763)
                {
                    _13772 = _13755;
                    _13768 = _13757;
                    _13763 = _13764;
                    _15609 = _13756;
                    float _15610;
                    float _15618;
                    float _15620;
                    float _15621;
                    for (int _13759 = -1; _13759 <= 1; _13772 = _15621, _13768 = _15620, _13763 = _15618, _13759++, _15609 = _15610)
                    {
                        int2 _8157 = _8126 + int2(_13759, _13754);
                        int _8159 = _8157.x;
                        bool _8160 = _8159 < 0;
                        bool _8167;
                        if (!_8160)
                        {
                            _8167 = _8157.y < 0;
                        }
                        else
                        {
                            _8167 = _8160;
                        }
                        bool _8175;
                        if (!_8167)
                        {
                            _8175 = _8159 >= _8129;
                        }
                        else
                        {
                            _8175 = _8167;
                        }
                        if (_8175)
                        {
                            _15621 = _13772;
                            _15620 = _13768;
                            _15618 = _13763;
                            _15610 = _15609;
                            continue;
                        }
                        float2 _8184 = fast::max(float2(1.5) - abs(_8122 - float2(_8157)), float2(0.0));
                        float _8189 = _8184.x * _8184.y;
                        int _8196 = (_8157.y * _8129) + _8159;
                        float _8204 = abs(as_type<float>(_1578._m0[_8196] & 4294967040u) - _6974);
                        bool _8207 = _8204 < _13763;
                        float _15613;
                        if (_8207)
                        {
                            _15613 = float(_1578._m0[_8196] & 255u);
                        }
                        else
                        {
                            _15613 = _15609;
                        }
                        float _15751 = _8207 ? _8204 : _13763;
                        if ((_8189 <= 0.0) || (_8204 > _8140))
                        {
                            _15621 = _13772;
                            _15620 = _13768;
                            _15618 = _15751;
                            _15610 = _15613;
                            continue;
                        }
                        _15621 = _13772 + _8189;
                        _15620 = _13768 + (_8189 * float(_1578._m0[_8196] & 255u));
                        _15618 = _15751;
                        _15610 = _15613;
                    }
                }
                float _13758;
                if (_13755 > 0.0)
                {
                    _13758 = _13757 / (255.0 * _13755);
                }
                else
                {
                    _13758 = _13756 * 0.0039215688593685626983642578125;
                }
                _13777 = mix(1.0, _13758, _8101);
                break;
            } while(false);
            _14592 = _13696 * _13777;
        }
        else
        {
            _14592 = _13696;
        }
        _14591 = _14592;
        _14539 = _13799 * _13697;
    }
    else
    {
        _14591 = 1.0;
        _14539 = _13799;
    }
    float3 _4303 = _459._m5.xyz * _459._m4.w;
    bool _4307 = _2832._m6.w > 0.5;
    float _14225;
    if (_4307)
    {
        _14225 = 1.0;
    }
    else
    {
        _14225 = 1.0 + (_2832._m4.w * (_3647.sample(_2483, _5645).x - 1.0));
    }
    float _14333;
    if (_3961)
    {
        _14333 = (1.0 + (_2832._m4.w * (_4340.sample(_2483, _5645).x - 1.0))) * _14279.w;
    }
    else
    {
        _14333 = _14225;
    }
    float _4359 = abs(in.m_2906.w);
    float _14694;
    if (_4359 > 0.0)
    {
        _14694 = _14333 * fast::min(_4359, 1.0);
    }
    else
    {
        _14694 = _14333;
    }
    float3 _15225;
    if (!_4211)
    {
        float _4375 = dot(_13728, _4241);
        float3 _15078;
        if (_459._m29.x > 0.5)
        {
            float _8436 = (_459._m29.z * _13728.x) - (_459._m29.w * _13728.z);
            float _8449 = (_459._m29.w * _13728.x) + (_459._m29.z * _13728.z);
            float _8467 = 1.09254801273345947265625 * _8436;
            spvUnsafeArray<float, 9> _12979 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13728.y, 0.48860299587249755859375 * _8449, 0.48860299587249755859375 * _8436, _8467 * _13728.y, (1.09254801273345947265625 * _13728.y) * _8449, 0.3153919875621795654296875 * (((3.0 * _8449) * _8449) - 1.0), _8467 * _8449, 0.546274006366729736328125 * ((_8436 * _8436) - (_13728.y * _13728.y)) });
            spvUnsafeArray<float, 9> _8381 = _12979;
            float3 _15077;
            _15077 = float3(0.0);
            for (int _15076 = 0; _15076 < 9; )
            {
                _15077 += (_2481.read(uint2((int2(496, 256) + int2(_15076, 0))), 0).xyz * _8381[_15076]);
                _15076++;
                continue;
            }
            _15078 = fast::max(_15077, float3(0.0)) * _459._m29.y;
        }
        else
        {
            _15078 = mix(_459._m9.xyz, _459._m8.xyz, float3((_13728.y * 0.5) + 0.5)) * _459._m8.w;
        }
        float3 _4425 = (_14539 * ((_15078 * _14694) + ((_4303 * fast::max(_4375, 0.0)) * _14591))) + ((_4303 * ((powr(fast::max(dot(_13728, _4253), 0.0), _2832._m1.w) * _2832._m1.z) * step(0.0, _4375))) * _14591);
        bool _15127;
        float _15150;
        float3 _15159;
        float _15178;
        do
        {
            if (_459._m35.x < 0.5)
            {
                _15178 = 1.0;
                _15159 = float3(0.0);
                _15150 = 1.0;
                _15127 = false;
                break;
            }
            int _8575 = int(_459._m35.x);
            int _8578 = int(_459._m35.y);
            int _8581 = _8575 * _8578;
            int _8838 = int(_459._m35.w + 0.5);
            float _8591 = float(1 << int(_459._m35.z));
            float2 _8593 = float2(int2(gl_FragCoord.xy)) / float2(_8591);
            int2 _8596 = int2(floor(_8593));
            float2 _8600 = _8593 - float2(_8596);
            float _8606 = length(_4247);
            float _8611 = fwidth(_8606);
            float _8619 = ((0.00999999977648258209228515625 * _8606) + 0.00999999977648258209228515625) + ((1.5 * _8611) * _8591);
            float _15086;
            float _15087;
            float3 _15090;
            float _15093;
            _15093 = 0.0;
            _15090 = float3(0.0);
            _15087 = 0.0;
            _15086 = 0.0;
            float _15650;
            float _15655;
            float3 _15664;
            float _15667;
            for (int _15085 = 0; _15085 < 4; _15093 = _15667, _15090 = _15664, _15087 = _15655, _15086 = _15650, _15085++)
            {
                int2 _8629 = int2(_15085 & 1, _15085 >> 1);
                int2 _8638 = min((_8596 + _8629), int2(_8575 - 1, _8578 - 1));
                int _8645 = (_8638.y * _8575) + _8638.x;
                if (abs(as_type<float>(_1840._m0[_8645] & 4294967040u) - _8606) > _8619)
                {
                    _15667 = _15093;
                    _15664 = _15090;
                    _15655 = _15087;
                    _15650 = _15086;
                    continue;
                }
                float2 _8664 = mix(float2(1.0) - _8600, _8600, float2(_8629));
                float _8670 = fast::max(_8664.x * _8664.y, 0.00999999977648258209228515625);
                float3 _15666;
                float _15669;
                if ((_8838 & 2) != 0)
                {
                    int _8705 = (2 * _8581) + _8645;
                    _15669 = _15093 + (_8670 * as_type<float>(_1840._m0[(3 * _8581) + _8645]));
                    _15666 = _15090 + ((float3(float(_1840._m0[_8705] & 511u), float((_1840._m0[_8705] >> uint(9)) & 511u), float((_1840._m0[_8705] >> uint(18)) & 511u)) * exp2(float(int(_1840._m0[_8705] >> uint(27)) - 24))) * _8670);
                }
                else
                {
                    _15669 = _15093;
                    _15666 = _15090;
                }
                _15667 = _15669;
                _15664 = _15666;
                _15655 = _15087 + (_8670 * float(_1840._m0[_8645] & 255u));
                _15650 = _15086 + _8670;
            }
            if (_15086 < 9.9999997473787516355514526367188e-05)
            {
                _15178 = 1.0;
                _15159 = float3(0.0);
                _15150 = 1.0;
                _15127 = false;
                break;
            }
            _15178 = _15087 / (255.0 * _15086);
            _15159 = _15090 / float3(_15086);
            _15150 = _15093 / _15086;
            _15127 = true;
            break;
        } while(false);
        float3 _15227;
        if (_15127)
        {
            float3 _15199;
            do
            {
                int _9003 = int(_459._m35.w + 0.5);
                float3 _15198;
                if ((_9003 & 1) != 0)
                {
                    _15198 = fast::max(float3(_15178), ((((((_14539 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _15178) + ((_14539 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _15178) + ((_14539 * 2.755199909210205078125) + float3(0.69029998779296875))) * _15178);
                }
                else
                {
                    _15198 = float3(1.0);
                }
                float3 _8977 = _15078 * _15198;
                if ((_9003 & 2) == 0)
                {
                    _15199 = _8977;
                    break;
                }
                _15199 = mix(_8977, _15159 + (_8977 * _15150), float3(_459._m36.y));
                break;
            } while(false);
            _15227 = _4425 + ((_14539 * (_15199 - _15078)) * _14694);
        }
        else
        {
            _15227 = _4425;
        }
        float3 _15226;
        if (_459._m13.w > 0.5)
        {
            float2 _9062 = fast::clamp(floor(gl_FragCoord.xy * _459._m12.xy), float2(0.0), _459._m13.xy - float2(1.0));
            uint _9090 = uint((((fast::clamp(floor((log2(fast::max(dot(_459._m11.xyz, in.m_3334) + _459._m11.w, 9.9999999747524270787835121154785e-07)) * _459._m12.z) + _459._m12.w), 0.0, _459._m13.z - 1.0) * _459._m13.y) + _9062.y) * _459._m13.x) + _9062.x);
            uint _9092 = _9090 >> uint(2);
            uint _9094 = _9090 & 3u;
            uint _9098 = _3462._m0[_9092][_9094] & 65535u;
            uint _9100 = _3462._m0[_9092][_9094] >> uint(16);
            float3 _15228;
            _15228 = _15227;
            float3 _4531;
            spvUnsafeArray<float2, 3> _9664;
            spvUnsafeArray<float2, 3> _9665;
            spvUnsafeArray<float2, 3> _10027;
            spvUnsafeArray<float2, 3> _10028;
            for (uint _15224 = _9098; _15224 < (_9098 + _9100); _15228 = _4531, _15224++)
            {
                uint _9106 = _15224 / 3u;
                uint _9119 = (_3483._m0[_9106 >> uint(2)][_9106 & 3u] >> ((_15224 - (_9106 * 3u)) * 10u)) & 1023u;
                float3 _9136 = _3327._m0[_9119].xyz - in.m_3334;
                float _9139 = dot(_9136, _9136);
                float _9143 = _9139 * _3327._m0[_9119].w;
                float _9148 = fast::clamp(1.0 - (_9143 * _9143), 0.0, 1.0);
                float3 _9153 = _9136 * rsqrt(fast::max(_9139, 9.9999999392252902907785028219223e-09));
                float _9171 = fast::clamp((dot(-_9153, _3369._m0[_9119].xyz) * _3361._m0[_9119].w) + _3369._m0[_9119].w, 0.0, 1.0);
                float3 _9184 = _3361._m0[_9119].xyz * ((((_9148 * _9148) * _9171) * _9171) / fast::max(_9139, 9.9999997473787516355514526367188e-05));
                float3 _15564;
                if (_4264)
                {
                    float _15485;
                    do
                    {
                        uint _9222 = uint(_459._m21.z);
                        if (_9119 < _9222)
                        {
                            float _9244 = _459._m26[_9119].z * fast::max((_459._m15[_9119] * float4(in.m_3334, 1.0)).w, 0.0);
                            float4 _9268 = _459._m15[_9119] * float4((in.m_3334 + (_4259 * (_9244 * _459._m25.x))) + (_9153 * (_9244 * _459._m25.y)), 1.0);
                            float _9270 = _9268.w;
                            if (_9270 <= 0.0)
                            {
                                _15485 = 1.0;
                                break;
                            }
                            float3 _9279 = _9268.xyz / float3(_9270);
                            float _9281 = _9279.x;
                            bool _9282 = _9281 < 0.0;
                            bool _9289;
                            if (!_9282)
                            {
                                _9289 = _9281 > 1.0;
                            }
                            else
                            {
                                _9289 = _9282;
                            }
                            bool _9296;
                            if (!_9289)
                            {
                                _9296 = _9279.y < 0.0;
                            }
                            else
                            {
                                _9296 = _9289;
                            }
                            bool _9303;
                            if (!_9296)
                            {
                                _9303 = _9279.y > 1.0;
                            }
                            else
                            {
                                _9303 = _9296;
                            }
                            bool _9310;
                            if (!_9303)
                            {
                                _9310 = _9279.z > 1.0;
                            }
                            else
                            {
                                _9310 = _9303;
                            }
                            if (_9310)
                            {
                                _15485 = 1.0;
                                break;
                            }
                            float _9316 = _9279.z;
                            float2 _9489 = _459._m26[_9119].xy + (_9279.xy * _459._m23.zw);
                            float2 _9502 = _459._m22.xy * 0.5;
                            float4 _9515 = float4(_459._m26[_9119].xy + _9502, (_459._m26[_9119].xy + _459._m23.zw) - _9502);
                            float _15483;
                            do
                            {
                                int _9532 = int(_459._m25.z);
                                if (_9532 > 0)
                                {
                                    float2 _9566 = _459._m22.xy * _459._m25.w;
                                    float _9568 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9576 = 1.0 / float(_9532);
                                    float _15481;
                                    float _15482;
                                    float2 _15484;
                                    _15484 = float2(cos(_9568), sin(_9568));
                                    _15482 = 0.0;
                                    _15481 = 0.0;
                                    for (int _15480 = 0; _15480 < _9532; )
                                    {
                                        float _9587 = (float(_15480) + 0.5) * _9576;
                                        float2 _9591 = _15484 * sqrt(_9587);
                                        float _9594 = 1.0 - (0.5 * _9587);
                                        _15484 = float2((_15484.x * (-0.7373688220977783203125)) - (_15484.y * 0.675490319728851318359375), (_15484.x * 0.675490319728851318359375) + (_15484.y * (-0.7373688220977783203125)));
                                        _15482 += _9594;
                                        _15481 += (_9594 * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_9489 + (_9591 * _9566), _9515.xy, _9515.zw), _9316).xy, _9316));
                                        _15480++;
                                        continue;
                                    }
                                    _15483 = _15481 / _15482;
                                    break;
                                }
                                float _15479;
                                do
                                {
                                    int _9680 = int(_459._m22.z);
                                    if (_9680 <= 0)
                                    {
                                        float2 _9690 = fast::clamp(_9489, _9515.xy, _9515.zw);
                                        _15479 = spvDepthCast(_479).sample_compare(_479Smplr, float3(_9690, _9316).xy, _9316);
                                        break;
                                    }
                                    float2 _9703 = (_9489 / _459._m22.xy) + float2(0.5);
                                    float2 _9704 = floor(_9703);
                                    float2 _9709 = _9703 - _9704;
                                    float2 _9712 = _9704 - float2(0.5);
                                    bool _9716 = _9680 == 1;
                                    if (_9716)
                                    {
                                        float2 _9719 = _9709 * 2.0;
                                        _9664[0] = float2(3.0) - _9719;
                                        _9664[1] = float2(1.0) + _9719;
                                        _9665[0] = ((float2(2.0) - _9709) / _9664[0]) - float2(1.0);
                                        _9665[1] = (_9709 / _9664[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9746 = _9709 * 3.0;
                                        _9664[0] = float2(4.0) - _9746;
                                        _9664[1] = float2(7.0);
                                        _9664[2] = float2(1.0) + _9746;
                                        _9665[0] = ((float2(3.0) - (_9709 * 2.0)) / _9664[0]) - float2(2.0);
                                        _9665[1] = (float2(3.0) + _9709) / _9664[1];
                                        _9665[2] = (_9709 / _9664[2]) + float2(2.0);
                                    }
                                    int _15760 = _9716 ? 2 : 3;
                                    int _15469;
                                    float _15472;
                                    _15472 = 0.0;
                                    _15469 = 0;
                                    float _15478;
                                    for (; _15469 < _15760; _15472 = _15478, _15469++)
                                    {
                                        _15478 = _15472;
                                        for (int _15475 = 0; _15475 < _15760; )
                                        {
                                            _15478 += ((_9664[_15475].x * _9664[_15469].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_459._m22.xy * (_9712 + float2(_9665[_15475].x, _9665[_15469].y)), _9515.xy, _9515.zw), _9316).xy, _9316));
                                            _15475++;
                                            continue;
                                        }
                                    }
                                    _15479 = _15472 * (_9716 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _15483 = _15479;
                                break;
                            } while(false);
                            _15485 = _15483;
                            break;
                        }
                        uint _9328 = _9119 - _9222;
                        if (_9328 >= uint(_459._m21.w))
                        {
                            _15485 = 1.0;
                            break;
                        }
                        float _9349 = _459._m27[_9328].w * length(in.m_3334 - _459._m27[_9328].xyz);
                        float3 _9367 = ((in.m_3334 + (_4259 * (_9349 * _459._m25.x))) + (_9153 * (_9349 * _459._m25.y))) - _459._m27[_9328].xyz;
                        float3 _9369 = abs(_9367);
                        float _9371 = _9369.x;
                        float _9373 = _9369.y;
                        bool _9374 = _9371 >= _9373;
                        bool _9382;
                        if (_9374)
                        {
                            _9382 = _9371 >= _9369.z;
                        }
                        else
                        {
                            _9382 = _9374;
                        }
                        float _15449;
                        int _15451;
                        if (_9382)
                        {
                            _15451 = (_9367.x > 0.0) ? 0 : 1;
                            _15449 = _9371;
                        }
                        else
                        {
                            float _9394 = _9369.z;
                            bool _9395 = _9373 >= _9394;
                            int _15452;
                            if (_9395)
                            {
                                _15452 = (_9367.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _15452 = (_9367.z > 0.0) ? 4 : 5;
                            }
                            _15451 = _15452;
                            _15449 = _9395 ? _9373 : _9394;
                        }
                        if (_15449 <= 0.0)
                        {
                            _15485 = 1.0;
                            break;
                        }
                        float2 _9432 = float2(dot(_9367, _1375[_15451]), dot(_9367, _1383[_15451])) / float2(_15449 * _459._m24.z);
                        float _9439 = _459._m28[_9328].z + (_459._m28[_9328].w / _15449);
                        if (_9439 > 1.0)
                        {
                            _15485 = 1.0;
                            break;
                        }
                        float2 _9457 = _459._m28[_9328].xy + (float2(float(spvSMod(_15451, 3)), float(_15451 / 3)) * _459._m24.xy);
                        float2 _9852 = _9457 + (float2(0.5 + (0.5 * _9432.x), 0.5 - (0.5 * _9432.y)) * _459._m24.xy);
                        float2 _9865 = _459._m22.xy * 0.5;
                        float4 _9878 = float4(_9457 + _9865, (_9457 + _459._m24.xy) - _9865);
                        float _15467;
                        do
                        {
                            int _9895 = int(_459._m25.z);
                            if (_9895 > 0)
                            {
                                float2 _9929 = _459._m22.xy * _459._m25.w;
                                float _9931 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9939 = 1.0 / float(_9895);
                                float _15465;
                                float _15466;
                                float2 _15468;
                                _15468 = float2(cos(_9931), sin(_9931));
                                _15466 = 0.0;
                                _15465 = 0.0;
                                for (int _15464 = 0; _15464 < _9895; )
                                {
                                    float _9950 = (float(_15464) + 0.5) * _9939;
                                    float2 _9954 = _15468 * sqrt(_9950);
                                    float _9957 = 1.0 - (0.5 * _9950);
                                    _15468 = float2((_15468.x * (-0.7373688220977783203125)) - (_15468.y * 0.675490319728851318359375), (_15468.x * 0.675490319728851318359375) + (_15468.y * (-0.7373688220977783203125)));
                                    _15466 += _9957;
                                    _15465 += (_9957 * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_9852 + (_9954 * _9929), _9878.xy, _9878.zw), _9439).xy, _9439));
                                    _15464++;
                                    continue;
                                }
                                _15467 = _15465 / _15466;
                                break;
                            }
                            float _15463;
                            do
                            {
                                int _10043 = int(_459._m22.z);
                                if (_10043 <= 0)
                                {
                                    _15463 = spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_9852, _9878.xy, _9878.zw), _9439).xy, _9439);
                                    break;
                                }
                                float2 _10066 = (_9852 / _459._m22.xy) + float2(0.5);
                                float2 _10067 = floor(_10066);
                                float2 _10072 = _10066 - _10067;
                                float2 _10075 = _10067 - float2(0.5);
                                bool _10079 = _10043 == 1;
                                if (_10079)
                                {
                                    float2 _10082 = _10072 * 2.0;
                                    _10027[0] = float2(3.0) - _10082;
                                    _10027[1] = float2(1.0) + _10082;
                                    _10028[0] = ((float2(2.0) - _10072) / _10027[0]) - float2(1.0);
                                    _10028[1] = (_10072 / _10027[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10109 = _10072 * 3.0;
                                    _10027[0] = float2(4.0) - _10109;
                                    _10027[1] = float2(7.0);
                                    _10027[2] = float2(1.0) + _10109;
                                    _10028[0] = ((float2(3.0) - (_10072 * 2.0)) / _10027[0]) - float2(2.0);
                                    _10028[1] = (float2(3.0) + _10072) / _10027[1];
                                    _10028[2] = (_10072 / _10027[2]) + float2(2.0);
                                }
                                int _15763 = _10079 ? 2 : 3;
                                int _15453;
                                float _15456;
                                _15456 = 0.0;
                                _15453 = 0;
                                float _15462;
                                for (; _15453 < _15763; _15456 = _15462, _15453++)
                                {
                                    _15462 = _15456;
                                    for (int _15459 = 0; _15459 < _15763; )
                                    {
                                        _15462 += ((_10027[_15459].x * _10027[_15453].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_459._m22.xy * (_10075 + float2(_10028[_15459].x, _10028[_15453].y)), _9878.xy, _9878.zw), _9439).xy, _9439));
                                        _15459++;
                                        continue;
                                    }
                                }
                                _15463 = _15456 * (_10079 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _15467 = _15463;
                            break;
                        } while(false);
                        _15485 = _15467;
                        break;
                    } while(false);
                    _15564 = _9184 * _15485;
                }
                else
                {
                    _15564 = _9184;
                }
                float _4502 = dot(_13728, _9153);
                _4531 = _15228 + (((_14539 * fast::max(_4502, 0.0)) * _15564) + (_15564 * ((powr(fast::max(dot(_13728, fast::normalize(_9153 + _4248)), 0.0), _2832._m1.w) * _2832._m1.z) * step(0.0, _4502))));
            }
            _15226 = _15228;
        }
        else
        {
            _15226 = _15227;
        }
        _15225 = _15226;
    }
    else
    {
        float4 _4546 = _4340.sample(_2483, _5645);
        float _4554 = fast::clamp(_2832._m4.x * _4546.z, 0.0, 1.0);
        float _4562 = fast::clamp(_2832._m4.y * _4546.y, 0.04500000178813934326171875, 1.0);
        float _14530;
        float _14548;
        if (_14397 > 0.0)
        {
            _14548 = mix(_4554, _14472.y, _14397);
            _14530 = mix(_4562, fast::max(_14472.x, 0.04500000178813934326171875), _14397);
        }
        else
        {
            _14548 = _4554;
            _14530 = _4562;
        }
        float _4581 = _14530 * _14530;
        float3 _4586 = _14539 * (1.0 - _14548);
        float3 _4592 = mix(float3(0.039999999105930328369140625), _14539, float3(_14548));
        bool _4596 = _13612 > 0.0;
        float3 _14575;
        if (_4596)
        {
            float3 _4601 = dfdx(in.m_3334);
            float3 _4603 = dfdy(in.m_3334);
            float3 _4604 = cross(_4601, _4603);
            float3 _14576;
            if (dot(_4604, _4604) > 9.9999996826552253889678874634872e-21)
            {
                _14576 = fast::normalize((fast::normalize(_4604) * ((dot(_4604, _4248) < 0.0) ? (-1.0) : 1.0)) + (_13728 - _3957));
            }
            else
            {
                _14576 = _13728;
            }
            _14575 = _14576;
        }
        else
        {
            _14575 = _13728;
        }
        float _4630 = fast::max(dot(_14575, _4248), 9.9999997473787516355514526367188e-05);
        float _4639 = dot(_14575, _4241);
        float _4640 = fast::clamp(_4639, 0.0, 1.0);
        float _4645 = fast::clamp(dot(_14575, _4253), 0.0, 1.0);
        float _4650 = fast::clamp(dot(_4248, _4253), 0.0, 1.0);
        float _14579;
        float _14580;
        if (_4596)
        {
            _14580 = fast::max(_4630, 0.5);
            _14579 = fast::max(_4650, 0.5);
        }
        else
        {
            _14580 = _4630;
            _14579 = _4650;
        }
        float3 _10272 = float3(1.0) - _4592;
        float3 _10275 = _4592 + (_10272 * powr(1.0 - _14579, 5.0));
        float _10282 = _4581 * _4581;
        float _10287 = _10282 - 1.0;
        float _10289 = ((_4645 * _4645) * _10287) + 1.0;
        float _10309 = 1.0 - _10282;
        float _10313 = sqrt(((_14580 * _14580) * _10309) + _10282);
        float3 _4696 = (((((float3(1.0) - _10275) * _4586) * fast::clamp(dot(_13728, _4241), 0.0, 1.0)) + (((_10275 * ((_10282 / ((3.1415927410125732421875 * _10289) * _10289)) * (0.5 / fast::max((_4640 * _10313) + (_14580 * sqrt(((_4640 * _4640) * _10309) + _10282)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4640)) * _4303) * _14591;
        float3 _14708;
        if (_4596)
        {
            _14708 = _4696 + (((((_4586 * _4303) * _14591) * _13612) * fast::clamp(-_4639, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4248, _4241), 0.0, 1.0), 3.0))));
        }
        else
        {
            _14708 = _4696;
        }
        float3 _14630;
        float2 _14654;
        float3 _14666;
        if (_459._m29.x > 0.5)
        {
            float4 _10346 = _2587.sample(_2589, (((float2(_14580, _14530) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _10405 = (_459._m29.z * _13728.x) - (_459._m29.w * _13728.z);
            float _10418 = (_459._m29.w * _13728.x) + (_459._m29.z * _13728.z);
            float _10436 = 1.09254801273345947265625 * _10405;
            spvUnsafeArray<float, 9> _12960 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13728.y, 0.48860299587249755859375 * _10418, 0.48860299587249755859375 * _10405, _10436 * _13728.y, (1.09254801273345947265625 * _13728.y) * _10418, 0.3153919875621795654296875 * (((3.0 * _10418) * _10418) - 1.0), _10436 * _10418, 0.546274006366729736328125 * ((_10405 * _10405) - (_13728.y * _13728.y)) });
            spvUnsafeArray<float, 9> _10350 = _12960;
            float3 _14612;
            _14612 = float3(0.0);
            for (int _14611 = 0; _14611 < 9; )
            {
                _14612 += (_2481.read(uint2((int2(496, 256) + int2(_14611, 0))), 0).xyz * _10350[_14611]);
                _14611++;
                continue;
            }
            float3 _4748 = reflect(-_4248, _14575);
            float _10531 = _4748.x;
            float _10536 = _4748.z;
            float2 _10568 = float2((precise::atan2((_459._m29.z * _10531) - (_459._m29.w * _10536), -((_459._m29.w * _10531) + (_459._m29.z * _10536))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4748.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _10500 = _14530 * 5.0;
            int _10503 = min(int(_10500), 4);
            float2 _10589 = (_10568 * float2(_2543[_10503].zw)) - float2(0.5);
            float2 _10591 = floor(_10589);
            float2 _10594 = _10589 - _10591;
            int _10597 = int(_10591.x);
            int _10600 = int(_10591.y);
            int _14615;
            if (_10597 < 0)
            {
                _14615 = _10597 + _2543[_10503].z;
            }
            else
            {
                _14615 = _10597;
            }
            int _14616;
            if (_14615 >= _2543[_10503].z)
            {
                _14616 = _14615 - _2543[_10503].z;
            }
            else
            {
                _14616 = _14615;
            }
            int _10620 = _14616 + 1;
            int _15752 = (_10620 == _2543[_10503].z) ? 0 : _10620;
            int _10635 = min((_10600 + 1), (_2543[_10503].w - 1));
            int _10637 = max(_10600, 0);
            float3 _10690 = float3(_10594.x);
            int _10510 = _10503 + 1;
            float2 _10722 = (_10568 * float2(_2543[_10510].zw)) - float2(0.5);
            float2 _10724 = floor(_10722);
            float2 _10727 = _10722 - _10724;
            int _10730 = int(_10724.x);
            int _10733 = int(_10724.y);
            int _14622;
            if (_10730 < 0)
            {
                _14622 = _10730 + _2543[_10510].z;
            }
            else
            {
                _14622 = _10730;
            }
            int _14623;
            if (_14622 >= _2543[_10510].z)
            {
                _14623 = _14622 - _2543[_10510].z;
            }
            else
            {
                _14623 = _14622;
            }
            int _10753 = _14623 + 1;
            int _15753 = (_10753 == _2543[_10510].z) ? 0 : _10753;
            int _10768 = min((_10733 + 1), (_2543[_10510].w - 1));
            int _10770 = max(_10733, 0);
            float3 _10823 = float3(_10727.x);
            float3 _10525 = mix(mix(mix(_2481.read(uint2((_2543[_10503].xy + int2(_14616, _10637))), 0).xyz, _2481.read(uint2((_2543[_10503].xy + int2(_15752, _10637))), 0).xyz, _10690), mix(_2481.read(uint2((_2543[_10503].xy + int2(_14616, _10635))), 0).xyz, _2481.read(uint2((_2543[_10503].xy + int2(_15752, _10635))), 0).xyz, _10690), float3(_10594.y)), mix(mix(_2481.read(uint2((_2543[_10510].xy + int2(_14623, _10770))), 0).xyz, _2481.read(uint2((_2543[_10510].xy + int2(_15753, _10770))), 0).xyz, _10823), mix(_2481.read(uint2((_2543[_10510].xy + int2(_14623, _10768))), 0).xyz, _2481.read(uint2((_2543[_10510].xy + int2(_15753, _10768))), 0).xyz, _10823), float3(_10727.y)), float3(_10500 - float(_10503))) * _459._m29.y;
            _14666 = fast::max(_14612, float3(0.0)) * _459._m29.y;
            _14654 = _10346.xy;
            _14630 = _10525;
        }
        else
        {
            float4 _10841 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14530) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10843 = _10841.x;
            float3 _10878 = mix(_459._m9.xyz, _459._m8.xyz, float3((_13728.y * 0.5) + 0.5)) * _459._m8.w;
            _14666 = _10878;
            _14654 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10843 * _10843, exp2((-9.27999973297119140625) * _14580)) * _10843) + _10841.y)) + _10841.zw;
            _14630 = mix(mix(_459._m9.xyz, _459._m8.xyz, float3((reflect(-_4248, _14575).y * 0.5) + 0.5)) * _459._m8.w, _10878, float3(_14530));
        }
        bool _4780;
        if (_4307)
        {
            _4780 = _459._m33.z > 0.5;
        }
        else
        {
            _4780 = _4307;
        }
        float3 _14675;
        if (_4780)
        {
            float3 _14651;
            do
            {
                float _10957 = ((_459._m32.x * (1.0 - smoothstep(_459._m33.x * 0.5, _459._m33.x, abs(dot(_459._m31.xyz, in.m_3334) - _459._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4259, _459._m31.xyz))) * (1.0 - smoothstep(_459._m32.y * 0.5, _459._m32.y, _14530));
                if (_10957 <= 0.0)
                {
                    _14651 = _14630;
                    break;
                }
                float4 _10982 = _459._m30 * float4(in.m_3334 + ((_13728 - (_459._m31.xyz * dot(_13728, _459._m31.xyz))) * _459._m32.w), 1.0);
                float2 _10995 = ((float2(_10982.x, -_10982.y) / float2(_10982.w)) * 0.5) + float2(0.5);
                float _10999 = _459._m32.z * _14530;
                float3 _14649;
                float _14650;
                _14650 = 0.0;
                _14649 = float3(0.0);
                for (int _14648 = 0; _14648 < 12; )
                {
                    float _11006 = float(_14648);
                    float _11014 = _11006 * 2.3999631404876708984375;
                    float2 _11026 = _10995 + (float2(cos(_11014) * _459._m33.y, sin(_11014)) * (sqrt((_11006 + 0.5) * 0.083333335816860198974609375) * _10999));
                    float2 _11031 = fast::min(_11026, float2(1.0) - _11026);
                    float _11037 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_11031.x, _11031.y));
                    float4 _11045 = _3647.sample(_2483, fast::clamp(_11026, float2(0.0), float2(1.0)), level(0.0));
                    float3 _11047 = _11045.xyz;
                    _14650 += (_11045.w * _11037);
                    _14649 += ((_11047 / (float3(1.0) - fast::min(_11047, float3(0.99500000476837158203125)))) * _11037);
                    _14648++;
                    continue;
                }
                _14651 = mix(_14630, (_14649 * float3(0.083333335816860198974609375)) + (_14630 * (1.0 - (_14650 * 0.083333335816860198974609375))), float3(_10957));
                break;
            } while(false);
            _14675 = _14651;
        }
        else
        {
            _14675 = _14630;
        }
        float3 _4800 = (_4592 * _14654.x) + float3(_14654.y);
        float3 _4805 = (float3(1.0) - _4800) * _4586;
        float3 _4816 = _14708 + (((_4805 * _14666) + (_4800 * _14675)) * _14694);
        bool _14753;
        float2 _14754;
        float3 _14761;
        float3 _14768;
        float _14776;
        float3 _14785;
        float3 _14794;
        float _14804;
        do
        {
            if (_459._m35.x < 0.5)
            {
                _14804 = 1.0;
                _14794 = float3(0.0, 1.0, 0.0);
                _14785 = float3(0.0);
                _14776 = 1.0;
                _14768 = float3(0.0);
                _14761 = float3(0.0);
                _14754 = float2(0.0);
                _14753 = false;
                break;
            }
            int _11134 = int(_459._m35.x);
            int _11137 = int(_459._m35.y);
            int _11140 = _11134 * _11137;
            int _11397 = int(_459._m35.w + 0.5);
            float _11150 = float(1 << int(_459._m35.z));
            float2 _11152 = float2(int2(gl_FragCoord.xy)) / float2(_11150);
            int2 _11155 = int2(floor(_11152));
            float2 _11159 = _11152 - float2(_11155);
            float _11165 = length(_4247);
            float _11170 = fwidth(_11165);
            float _11178 = ((0.00999999977648258209228515625 * _11165) + 0.00999999977648258209228515625) + ((1.5 * _11170) * _11150);
            float _14712;
            float _14713;
            float3 _14714;
            float3 _14716;
            float _14719;
            float2 _14721;
            float3 _14723;
            float3 _14728;
            _14728 = float3(0.0);
            _14723 = float3(0.0);
            _14721 = float2(0.0);
            _14719 = 0.0;
            _14716 = float3(0.0);
            _14714 = float3(0.0);
            _14713 = 0.0;
            _14712 = 0.0;
            float _15622;
            float _15627;
            float3 _15632;
            float3 _15636;
            float _15639;
            float2 _15642;
            float3 _15644;
            float3 _15646;
            for (int _14711 = 0; _14711 < 4; _14728 = _15646, _14723 = _15644, _14721 = _15642, _14719 = _15639, _14716 = _15636, _14714 = _15632, _14713 = _15627, _14712 = _15622, _14711++)
            {
                int2 _11188 = int2(_14711 & 1, _14711 >> 1);
                int2 _11197 = min((_11155 + _11188), int2(_11134 - 1, _11137 - 1));
                int _11204 = (_11197.y * _11134) + _11197.x;
                if (abs(as_type<float>(_1840._m0[_11204] & 4294967040u) - _11165) > _11178)
                {
                    _15646 = _14728;
                    _15644 = _14723;
                    _15642 = _14721;
                    _15639 = _14719;
                    _15636 = _14716;
                    _15632 = _14714;
                    _15627 = _14713;
                    _15622 = _14712;
                    continue;
                }
                float2 _11223 = mix(float2(1.0) - _11159, _11159, float2(_11188));
                float _11229 = fast::max(_11223.x * _11223.y, 0.00999999977648258209228515625);
                float3 _15635;
                if ((_11397 & 1) != 0)
                {
                    float2 _11250 = unpack_snorm2x16_to_float(_1840._m0[_11140 + _11204]);
                    float _11403 = _11250.x;
                    float _11407 = _11250.y;
                    float _11409 = (1.0 - abs(_11403)) - abs(_11407);
                    float3 _11412 = float3(_11403, _11407, _11409);
                    float3 _14733;
                    if (_11409 < 0.0)
                    {
                        float2 _11431 = (float2(1.0) - abs(_11412.yx)) * float2((_11403 >= 0.0) ? 1.0 : (-1.0), (_11407 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13411 = _11412;
                        _13411.x = _11431.x;
                        _13411.y = _11431.y;
                        _14733 = _13411;
                    }
                    else
                    {
                        _14733 = _11412;
                    }
                    _15635 = _14714 + (fast::normalize(_14733) * _11229);
                }
                else
                {
                    _15635 = _14714;
                }
                float3 _15638;
                float _15641;
                if ((_11397 & 2) != 0)
                {
                    int _11264 = (2 * _11140) + _11204;
                    _15641 = _14719 + (_11229 * as_type<float>(_1840._m0[(3 * _11140) + _11204]));
                    _15638 = _14716 + ((float3(float(_1840._m0[_11264] & 511u), float((_1840._m0[_11264] >> uint(9)) & 511u), float((_1840._m0[_11264] >> uint(18)) & 511u)) * exp2(float(int(_1840._m0[_11264] >> uint(27)) - 24))) * _11229);
                }
                else
                {
                    _15641 = _14719;
                    _15638 = _14716;
                }
                float2 _15643;
                float3 _15645;
                float3 _15647;
                if ((_11397 & 4) != 0)
                {
                    float2 _11293 = float2(as_type<half2>(_1840._m0[(5 * _11140) + _11204]));
                    int _11301 = (4 * _11140) + _11204;
                    int _11315 = (6 * _11140) + _11204;
                    _15647 = _14728 + ((float3(float(_1840._m0[_11315] & 511u), float((_1840._m0[_11315] >> uint(9)) & 511u), float((_1840._m0[_11315] >> uint(18)) & 511u)) * exp2(float(int(_1840._m0[_11315] >> uint(27)) - 24))) * (_11229 * _11293.y));
                    _15645 = _14723 + ((float3(float(_1840._m0[_11301] & 511u), float((_1840._m0[_11301] >> uint(9)) & 511u), float((_1840._m0[_11301] >> uint(18)) & 511u)) * exp2(float(int(_1840._m0[_11301] >> uint(27)) - 24))) * (_11229 * _11293.x));
                    _15643 = _14721 + (_11293 * _11229);
                }
                else
                {
                    _15647 = _14728;
                    _15645 = _14723;
                    _15643 = _14721;
                }
                _15646 = _15647;
                _15644 = _15645;
                _15642 = _15643;
                _15639 = _15641;
                _15636 = _15638;
                _15632 = _15635;
                _15627 = _14713 + (_11229 * float(_1840._m0[_11204] & 255u));
                _15622 = _14712 + _11229;
            }
            if (_14712 < 9.9999997473787516355514526367188e-05)
            {
                _14804 = 1.0;
                _14794 = float3(0.0, 1.0, 0.0);
                _14785 = float3(0.0);
                _14776 = 1.0;
                _14768 = float3(0.0);
                _14761 = float3(0.0);
                _14754 = float2(0.0);
                _14753 = false;
                break;
            }
            float3 _14803;
            if (dot(_14714, _14714) > 9.9999999392252902907785028219223e-09)
            {
                _14803 = fast::normalize(_14714);
            }
            else
            {
                _14803 = float3(0.0, 1.0, 0.0);
            }
            float3 _14724;
            if (_14721.x > 9.9999997473787516355514526367188e-06)
            {
                _14724 = _14723 / float3(_14721.x);
            }
            else
            {
                _14724 = float3(0.0);
            }
            float3 _14729;
            if (_14721.y > 9.9999997473787516355514526367188e-06)
            {
                _14729 = _14728 / float3(_14721.y);
            }
            else
            {
                _14729 = float3(0.0);
            }
            _14804 = _14713 / (255.0 * _14712);
            _14794 = _14803;
            _14785 = _14716 / float3(_14712);
            _14776 = _14719 / _14712;
            _14768 = _14724;
            _14761 = _14729;
            _14754 = _14721 / float2(_14712);
            _14753 = true;
            break;
        } while(false);
        float3 _15034;
        if (_14753)
        {
            bool _11525;
            int _11562;
            float3 _14815;
            do
            {
                _11562 = int(_459._m35.w + 0.5);
                _11525 = (_11562 & 1) != 0;
                float3 _14814;
                if (_11525)
                {
                    _14814 = fast::max(float3(_14804), ((((((_4586 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14804) + ((_4586 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14804) + ((_4586 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14804);
                }
                else
                {
                    _14814 = float3(1.0);
                }
                float3 _11536 = _14666 * _14814;
                if ((_11562 & 2) == 0)
                {
                    _14815 = _11536;
                    break;
                }
                _14815 = mix(_11536, _14785 + (_11536 * _14776), float3(_459._m36.y));
                break;
            } while(false);
            float3 _14855;
            do
            {
                float3 _14854;
                if (_11525)
                {
                    float _11616 = sqrt(fast::clamp(1.0 - _14804, 0.0, 1.0));
                    _14854 = _14675 * smoothstep((_11616 - 0.20000000298023223876953125) - _14530, _11616, dot(_14794, reflect(-_4248, _14575)));
                }
                else
                {
                    _14854 = _14675;
                }
                if ((_11562 & 4) == 0)
                {
                    _14855 = _14854;
                    break;
                }
                float _11638 = fast::max(_459._m36.w, 0.00999999977648258209228515625);
                float _11643 = fast::clamp(_14530 / (0.5 * _11638), 0.0, 1.0);
                _14855 = mix(_14854, mix(_14768, _14761, float3(_11643)), float3(fast::clamp((mix(_14754.x, _14754.y, _11643) * (1.0 - smoothstep(0.60000002384185791015625 * _11638, _11638, _14530))) * _459._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _15034 = _4816 + (((_4805 * (_14815 - _14666)) + (_4800 * (_14855 - _14675))) * _14694);
        }
        else
        {
            _15034 = _4816;
        }
        float3 _15229;
        if (_459._m13.w > 0.5)
        {
            float2 _11708 = fast::clamp(floor(gl_FragCoord.xy * _459._m12.xy), float2(0.0), _459._m13.xy - float2(1.0));
            uint _11736 = uint((((fast::clamp(floor((log2(fast::max(dot(_459._m11.xyz, in.m_3334) + _459._m11.w, 9.9999999747524270787835121154785e-07)) * _459._m12.z) + _459._m12.w), 0.0, _459._m13.z - 1.0) * _459._m13.y) + _11708.y) * _459._m13.x) + _11708.x);
            uint _11738 = _11736 >> uint(2);
            uint _11740 = _11736 & 3u;
            uint _11744 = _3462._m0[_11738][_11740] & 65535u;
            uint _11746 = _3462._m0[_11738][_11740] >> uint(16);
            float3 _15033;
            _15033 = _15034;
            float3 _4967;
            spvUnsafeArray<float2, 3> _12310;
            spvUnsafeArray<float2, 3> _12311;
            spvUnsafeArray<float2, 3> _12673;
            spvUnsafeArray<float2, 3> _12674;
            for (uint _14884 = _11744; _14884 < (_11744 + _11746); _15033 = _4967, _14884++)
            {
                uint _11752 = _14884 / 3u;
                uint _11765 = (_3483._m0[_11752 >> uint(2)][_11752 & 3u] >> ((_14884 - (_11752 * 3u)) * 10u)) & 1023u;
                float3 _11782 = _3327._m0[_11765].xyz - in.m_3334;
                float _11785 = dot(_11782, _11782);
                float _11789 = _11785 * _3327._m0[_11765].w;
                float _11794 = fast::clamp(1.0 - (_11789 * _11789), 0.0, 1.0);
                float3 _11799 = _11782 * rsqrt(fast::max(_11785, 9.9999999392252902907785028219223e-09));
                float _11817 = fast::clamp((dot(-_11799, _3369._m0[_11765].xyz) * _3361._m0[_11765].w) + _3369._m0[_11765].w, 0.0, 1.0);
                float3 _11830 = _3361._m0[_11765].xyz * ((((_11794 * _11794) * _11817) * _11817) / fast::max(_11785, 9.9999997473787516355514526367188e-05));
                float3 _15031;
                if (_4264)
                {
                    float _14921;
                    do
                    {
                        uint _11868 = uint(_459._m21.z);
                        if (_11765 < _11868)
                        {
                            float _11890 = _459._m26[_11765].z * fast::max((_459._m15[_11765] * float4(in.m_3334, 1.0)).w, 0.0);
                            float4 _11914 = _459._m15[_11765] * float4((in.m_3334 + (_4259 * (_11890 * _459._m25.x))) + (_11799 * (_11890 * _459._m25.y)), 1.0);
                            float _11916 = _11914.w;
                            if (_11916 <= 0.0)
                            {
                                _14921 = 1.0;
                                break;
                            }
                            float3 _11925 = _11914.xyz / float3(_11916);
                            float _11927 = _11925.x;
                            bool _11928 = _11927 < 0.0;
                            bool _11935;
                            if (!_11928)
                            {
                                _11935 = _11927 > 1.0;
                            }
                            else
                            {
                                _11935 = _11928;
                            }
                            bool _11942;
                            if (!_11935)
                            {
                                _11942 = _11925.y < 0.0;
                            }
                            else
                            {
                                _11942 = _11935;
                            }
                            bool _11949;
                            if (!_11942)
                            {
                                _11949 = _11925.y > 1.0;
                            }
                            else
                            {
                                _11949 = _11942;
                            }
                            bool _11956;
                            if (!_11949)
                            {
                                _11956 = _11925.z > 1.0;
                            }
                            else
                            {
                                _11956 = _11949;
                            }
                            if (_11956)
                            {
                                _14921 = 1.0;
                                break;
                            }
                            float _11962 = _11925.z;
                            float2 _12135 = _459._m26[_11765].xy + (_11925.xy * _459._m23.zw);
                            float2 _12148 = _459._m22.xy * 0.5;
                            float4 _12161 = float4(_459._m26[_11765].xy + _12148, (_459._m26[_11765].xy + _459._m23.zw) - _12148);
                            float _14919;
                            do
                            {
                                int _12178 = int(_459._m25.z);
                                if (_12178 > 0)
                                {
                                    float2 _12212 = _459._m22.xy * _459._m25.w;
                                    float _12214 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12222 = 1.0 / float(_12178);
                                    float _14917;
                                    float _14918;
                                    float2 _14920;
                                    _14920 = float2(cos(_12214), sin(_12214));
                                    _14918 = 0.0;
                                    _14917 = 0.0;
                                    for (int _14916 = 0; _14916 < _12178; )
                                    {
                                        float _12233 = (float(_14916) + 0.5) * _12222;
                                        float2 _12237 = _14920 * sqrt(_12233);
                                        float _12240 = 1.0 - (0.5 * _12233);
                                        _14920 = float2((_14920.x * (-0.7373688220977783203125)) - (_14920.y * 0.675490319728851318359375), (_14920.x * 0.675490319728851318359375) + (_14920.y * (-0.7373688220977783203125)));
                                        _14918 += _12240;
                                        _14917 += (_12240 * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_12135 + (_12237 * _12212), _12161.xy, _12161.zw), _11962).xy, _11962));
                                        _14916++;
                                        continue;
                                    }
                                    _14919 = _14917 / _14918;
                                    break;
                                }
                                float _14915;
                                do
                                {
                                    int _12326 = int(_459._m22.z);
                                    if (_12326 <= 0)
                                    {
                                        float2 _12336 = fast::clamp(_12135, _12161.xy, _12161.zw);
                                        _14915 = spvDepthCast(_479).sample_compare(_479Smplr, float3(_12336, _11962).xy, _11962);
                                        break;
                                    }
                                    float2 _12349 = (_12135 / _459._m22.xy) + float2(0.5);
                                    float2 _12350 = floor(_12349);
                                    float2 _12355 = _12349 - _12350;
                                    float2 _12358 = _12350 - float2(0.5);
                                    bool _12362 = _12326 == 1;
                                    if (_12362)
                                    {
                                        float2 _12365 = _12355 * 2.0;
                                        _12310[0] = float2(3.0) - _12365;
                                        _12310[1] = float2(1.0) + _12365;
                                        _12311[0] = ((float2(2.0) - _12355) / _12310[0]) - float2(1.0);
                                        _12311[1] = (_12355 / _12310[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12392 = _12355 * 3.0;
                                        _12310[0] = float2(4.0) - _12392;
                                        _12310[1] = float2(7.0);
                                        _12310[2] = float2(1.0) + _12392;
                                        _12311[0] = ((float2(3.0) - (_12355 * 2.0)) / _12310[0]) - float2(2.0);
                                        _12311[1] = (float2(3.0) + _12355) / _12310[1];
                                        _12311[2] = (_12355 / _12310[2]) + float2(2.0);
                                    }
                                    int _15755 = _12362 ? 2 : 3;
                                    int _14905;
                                    float _14908;
                                    _14908 = 0.0;
                                    _14905 = 0;
                                    float _14914;
                                    for (; _14905 < _15755; _14908 = _14914, _14905++)
                                    {
                                        _14914 = _14908;
                                        for (int _14911 = 0; _14911 < _15755; )
                                        {
                                            _14914 += ((_12310[_14911].x * _12310[_14905].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_459._m22.xy * (_12358 + float2(_12311[_14911].x, _12311[_14905].y)), _12161.xy, _12161.zw), _11962).xy, _11962));
                                            _14911++;
                                            continue;
                                        }
                                    }
                                    _14915 = _14908 * (_12362 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14919 = _14915;
                                break;
                            } while(false);
                            _14921 = _14919;
                            break;
                        }
                        uint _11974 = _11765 - _11868;
                        if (_11974 >= uint(_459._m21.w))
                        {
                            _14921 = 1.0;
                            break;
                        }
                        float _11995 = _459._m27[_11974].w * length(in.m_3334 - _459._m27[_11974].xyz);
                        float3 _12013 = ((in.m_3334 + (_4259 * (_11995 * _459._m25.x))) + (_11799 * (_11995 * _459._m25.y))) - _459._m27[_11974].xyz;
                        float3 _12015 = abs(_12013);
                        float _12017 = _12015.x;
                        float _12019 = _12015.y;
                        bool _12020 = _12017 >= _12019;
                        bool _12028;
                        if (_12020)
                        {
                            _12028 = _12017 >= _12015.z;
                        }
                        else
                        {
                            _12028 = _12020;
                        }
                        float _14885;
                        int _14887;
                        if (_12028)
                        {
                            _14887 = (_12013.x > 0.0) ? 0 : 1;
                            _14885 = _12017;
                        }
                        else
                        {
                            float _12040 = _12015.z;
                            bool _12041 = _12019 >= _12040;
                            int _14888;
                            if (_12041)
                            {
                                _14888 = (_12013.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14888 = (_12013.z > 0.0) ? 4 : 5;
                            }
                            _14887 = _14888;
                            _14885 = _12041 ? _12019 : _12040;
                        }
                        if (_14885 <= 0.0)
                        {
                            _14921 = 1.0;
                            break;
                        }
                        float2 _12078 = float2(dot(_12013, _1375[_14887]), dot(_12013, _1383[_14887])) / float2(_14885 * _459._m24.z);
                        float _12085 = _459._m28[_11974].z + (_459._m28[_11974].w / _14885);
                        if (_12085 > 1.0)
                        {
                            _14921 = 1.0;
                            break;
                        }
                        float2 _12103 = _459._m28[_11974].xy + (float2(float(spvSMod(_14887, 3)), float(_14887 / 3)) * _459._m24.xy);
                        float2 _12498 = _12103 + (float2(0.5 + (0.5 * _12078.x), 0.5 - (0.5 * _12078.y)) * _459._m24.xy);
                        float2 _12511 = _459._m22.xy * 0.5;
                        float4 _12524 = float4(_12103 + _12511, (_12103 + _459._m24.xy) - _12511);
                        float _14903;
                        do
                        {
                            int _12541 = int(_459._m25.z);
                            if (_12541 > 0)
                            {
                                float2 _12575 = _459._m22.xy * _459._m25.w;
                                float _12577 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _459._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12585 = 1.0 / float(_12541);
                                float _14901;
                                float _14902;
                                float2 _14904;
                                _14904 = float2(cos(_12577), sin(_12577));
                                _14902 = 0.0;
                                _14901 = 0.0;
                                for (int _14900 = 0; _14900 < _12541; )
                                {
                                    float _12596 = (float(_14900) + 0.5) * _12585;
                                    float2 _12600 = _14904 * sqrt(_12596);
                                    float _12603 = 1.0 - (0.5 * _12596);
                                    _14904 = float2((_14904.x * (-0.7373688220977783203125)) - (_14904.y * 0.675490319728851318359375), (_14904.x * 0.675490319728851318359375) + (_14904.y * (-0.7373688220977783203125)));
                                    _14902 += _12603;
                                    _14901 += (_12603 * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_12498 + (_12600 * _12575), _12524.xy, _12524.zw), _12085).xy, _12085));
                                    _14900++;
                                    continue;
                                }
                                _14903 = _14901 / _14902;
                                break;
                            }
                            float _14899;
                            do
                            {
                                int _12689 = int(_459._m22.z);
                                if (_12689 <= 0)
                                {
                                    _14899 = spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_12498, _12524.xy, _12524.zw), _12085).xy, _12085);
                                    break;
                                }
                                float2 _12712 = (_12498 / _459._m22.xy) + float2(0.5);
                                float2 _12713 = floor(_12712);
                                float2 _12718 = _12712 - _12713;
                                float2 _12721 = _12713 - float2(0.5);
                                bool _12725 = _12689 == 1;
                                if (_12725)
                                {
                                    float2 _12728 = _12718 * 2.0;
                                    _12673[0] = float2(3.0) - _12728;
                                    _12673[1] = float2(1.0) + _12728;
                                    _12674[0] = ((float2(2.0) - _12718) / _12673[0]) - float2(1.0);
                                    _12674[1] = (_12718 / _12673[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12755 = _12718 * 3.0;
                                    _12673[0] = float2(4.0) - _12755;
                                    _12673[1] = float2(7.0);
                                    _12673[2] = float2(1.0) + _12755;
                                    _12674[0] = ((float2(3.0) - (_12718 * 2.0)) / _12673[0]) - float2(2.0);
                                    _12674[1] = (float2(3.0) + _12718) / _12673[1];
                                    _12674[2] = (_12718 / _12673[2]) + float2(2.0);
                                }
                                int _15758 = _12725 ? 2 : 3;
                                int _14889;
                                float _14892;
                                _14892 = 0.0;
                                _14889 = 0;
                                float _14898;
                                for (; _14889 < _15758; _14892 = _14898, _14889++)
                                {
                                    _14898 = _14892;
                                    for (int _14895 = 0; _14895 < _15758; )
                                    {
                                        _14898 += ((_12673[_14895].x * _12673[_14889].y) * spvDepthCast(_479).sample_compare(_479Smplr, float3(fast::clamp(_459._m22.xy * (_12721 + float2(_12674[_14895].x, _12674[_14889].y)), _12524.xy, _12524.zw), _12085).xy, _12085));
                                        _14895++;
                                        continue;
                                    }
                                }
                                _14899 = _14892 * (_12725 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14903 = _14899;
                            break;
                        } while(false);
                        _14921 = _14903;
                        break;
                    } while(false);
                    _15031 = _11830 * _14921;
                }
                else
                {
                    _15031 = _11830;
                }
                float3 _4919 = fast::normalize(_11799 + _4248);
                float _4924 = fast::clamp(dot(_13728, _11799), 0.0, 1.0);
                float _4929 = fast::clamp(dot(_13728, _4919), 0.0, 1.0);
                float3 _12860 = _4592 + (_10272 * powr(1.0 - fast::clamp(dot(_4248, _4919), 0.0, 1.0), 5.0));
                float _12874 = ((_4929 * _4929) * _10287) + 1.0;
                _4967 = _15033 + (((((float3(1.0) - _12860) * _4586) + ((_12860 * ((_10282 / ((3.1415927410125732421875 * _12874) * _12874)) * (0.5 / fast::max((_4924 * _10313) + (_14580 * sqrt(((_4924 * _4924) * _10309) + _10282)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4924) * _15031);
            }
            _15229 = _15033;
        }
        else
        {
            _15229 = _15034;
        }
        _15225 = _15229;
    }
    float4 _4984 = _4979.sample(_2483, _5645);
    float _5002 = -length(_4247);
    float _15293;
    if (_459._m9.w != 0.0)
    {
        float _5026 = _459._m9.w * (in.m_3334 - _459._m6.xyz).y;
        float _15290;
        if (abs(_5026) < 9.9999997473787516355514526367188e-05)
        {
            _15290 = 1.0 - (0.5 * _5026);
        }
        else
        {
            _15290 = (1.0 - exp(fast::min(-_5026, 60.0))) / _5026;
        }
        _15293 = 1.0 - exp((_5002 * (_459._m7.w * exp(fast::min((-_459._m9.w) * (_459._m6.y - _459._m6.w), 30.0)))) * _15290);
    }
    else
    {
        _15293 = 1.0 - exp(_5002 * _459._m7.w);
    }
    float3 _5077 = mix(mix(_15225, _14539, float3(_2832._m1.y)) + ((_2832._m5.xyz * _4984.xyz) * (float3(1.0) + in.m_4261.yzw)), _459._m7.xyz, float3(_15293));
    float3 _15294;
    if (_459._m33.w > 0.5)
    {
        _15294 = _5077 / (float3(1.0) + _5077);
    }
    else
    {
        _15294 = _5077;
    }
    out.m_5089 = float4(_15294, in.m_3873.w);
    float2 _15448;
    do
    {
        if (in.m_5099.w <= 0.0)
        {
            _15448 = float2(0.0);
            break;
        }
        _15448 = ((in.m_5099.xy / float2(in.m_5099.w)) - (in.m_5098.xy / float2(in.m_5098.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5097 = _15448;
    return out;
}

