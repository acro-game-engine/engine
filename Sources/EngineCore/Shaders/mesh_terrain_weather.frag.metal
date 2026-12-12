// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d315e71618db12c2
// glsl-fnv1a64: ac9cff7b81f9cc3b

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

struct _299
{
    float4 _m0[1];
};

struct _613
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

struct _1727
{
    uint _m0[1];
};

struct _1988
{
    uint _m0[1];
};

struct _2757
{
    float _m0[1];
};

struct _3606
{
    float4 _m0[1024];
};

struct _3639
{
    float4 _m0[1024];
};

struct _3647
{
    float4 _m0[1024];
};

struct _3740
{
    uint4 _m0[1024];
};

struct _3761
{
    uint4 _m0[1024];
};

struct _3993
{
    float4 _m0;
};

struct _4093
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

constant spvUnsafeArray<float3, 4> _1209 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1525 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1534 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _3444 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4898 [[color(0)]];
    float2 m_4906 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2958 [[user(locn0)]];
    float3 m_2946 [[user(locn1)]];
    float2 m_3974 [[user(locn2)]];
    float4 m_3990 [[user(locn3)]];
    float4 m_4146 [[user(locn5)]];
    float4 m_4907 [[user(locn6)]];
    float4 m_4908 [[user(locn7)]];
    float4 m_4031 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _4093& _4095 [[buffer(2)]], constant _3606& _3608 [[buffer(3)]], constant _3639& _3641 [[buffer(4)]], constant _3647& _3649 [[buffer(5)]], constant _3740& _3742 [[buffer(6)]], constant _3761& _3763 [[buffer(7)]], constant _613& _615 [[buffer(15)]], constant _3993& _3995 [[buffer(16)]], const device _299& _301 [[buffer(20)]], const device _1727& _1729 [[buffer(22)]], const device _2757& _2759 [[buffer(23)]], const device _1988& _1990 [[buffer(24)]], texture2d<float> _633 [[texture(0)]], texture2d<float> _494 [[texture(1)]], texture2d<float> _382 [[texture(2)]], texture2d<float> _515 [[texture(3)]], texture2d<float> _3925 [[texture(4)]], texture2d<float> _397 [[texture(5)]], texture2d<float> _3383 [[texture(6)]], texture2d<float> _3488 [[texture(7)]], sampler _633Smplr [[sampler(0)]], sampler _384 [[sampler(1)]], sampler _3490 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _5047 = int(_301._m0[0].x + 0.5);
    int _5051 = int(_301._m0[0].y + 0.5);
    float2 _5059 = (in.m_3974 * _301._m0[0].z) + float2(_301._m0[0].w);
    float4 _5011 = _382.sample(_384, _5059, level(0.0));
    float4 _13079;
    if (_5047 > 4)
    {
        _13079 = _397.sample(_384, _5059, level(0.0));
    }
    else
    {
        _13079 = float4(0.0);
    }
    float4 _5012 = _13079;
    float2 _5081 = (in.m_3974 - float2(0.5)) * _301._m0[1].xy;
    float2 _5083 = dfdx(_5081);
    float2 _5085 = dfdy(_5081);
    float3 _13084;
    float3 _13088;
    float _13091;
    _13091 = 0.0;
    _13088 = float3(0.0);
    _13084 = float3(0.0);
    float3 _14710;
    float3 _14712;
    float _14713;
    for (int _13080 = 0; _13080 < 8; _13091 = _14713, _13088 = _14712, _13084 = _14710, _13080++)
    {
        if (_13080 >= _5047)
        {
            break;
        }
        float _13081;
        if (_13080 < 4)
        {
            _13081 = _5011[_13080];
        }
        else
        {
            _13081 = _5012[_13080 - 4];
        }
        if (_13081 < 0.001953125)
        {
            _14713 = _13091;
            _14712 = _13088;
            _14710 = _13084;
            continue;
        }
        int _5115 = 3 + (_13080 / 4);
        int _5117 = spvSMod(_13080, 4);
        float2 _5125 = _5083 * ((device float*)&_301._m0[_5115])[_5117];
        float2 _5128 = _5085 * ((device float*)&_301._m0[_5115])[_5117];
        float _5231 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_5125, _5125), dot(_5128, _5128)) * _301._m0[2].w) * _301._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_301._m0[2].w) - 2.0, 0.0));
        float _5244 = float(_13080);
        float _5259 = (0.5 * exp2(ceil(_5231))) / _301._m0[2].w;
        float2 _5273 = (float2(mod(_5244, _301._m0[2].y), floor(_5244 / _301._m0[2].y)) + fast::clamp(fract(_5081 * ((device float*)&_301._m0[_5115])[_5117]), float2(_5259), float2(1.0 - _5259))) / _301._m0[2].yz;
        float3 _13085;
        if (((_5051 >> _13080) & 1) != 0)
        {
            float3 _5162 = (_515.sample(_384, _5273, level(_5231)).xyz * 2.0) - float3(1.0);
            float2 _5167 = _5162.xy * _301._m0[1].z;
            float3 _12726 = _5162;
            _12726.x = _5167.x;
            _12726.y = _5167.y;
            _13085 = _12726;
        }
        else
        {
            _13085 = float3(0.0, 0.0, 1.0);
        }
        _14713 = _13091 + _13081;
        _14712 = _13088 + (_13085 * _13081);
        _14710 = _13084 + (_494.sample(_384, _5273, level(_5231)).xyz * _13081);
    }
    bool _5186 = _13091 > 0.0;
    float _13095;
    if (_5186)
    {
        _13095 = 1.0 / _13091;
    }
    else
    {
        _13095 = 0.0;
    }
    float3 _13101;
    if (_5186)
    {
        _13101 = _13088 * _13095;
    }
    else
    {
        _13101 = float3(0.0, 0.0, 1.0);
    }
    float3 _4005 = in.m_3990.xyz * fast::max(_13084 * _13095, float3(0.0));
    if (_3995._m0.y > 0.5)
    {
        if (1.0 < _3995._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _4029 = fast::normalize(in.m_2946);
    float3 _4040 = in.m_4031.xyz - (_4029 * dot(_4029, in.m_4031.xyz));
    bool _4045 = dot(_4040, _4040) > 9.9999999600419720025001879548654e-13;
    bool _4052;
    if (_4045)
    {
        _4052 = dot(_13101, _13101) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _4052 = _4045;
    }
    float3 _13104;
    if (_4052)
    {
        float3 _4056 = fast::normalize(_4040);
        float3 _4068 = fast::normalize(_13101);
        _13104 = fast::normalize(((_4056 * _4068.x) + ((cross(_4029, _4056) * ((in.m_4031.w < 0.0) ? (-1.0) : 1.0)) * _4068.y)) + (_4029 * _4068.z));
    }
    else
    {
        _13104 = _4029;
    }
    float3 _13137;
    float3 _13140;
    float _13359;
    float _13423;
    float _13483;
    float2 _13823;
    do
    {
        if (((_615._m38.x + _615._m38.y) + _615._m38.z) <= 0.0)
        {
            _13823 = float2(0.0);
            _13483 = 0.0;
            _13423 = 0.0;
            _13359 = 0.0;
            _13140 = _4005;
            _13137 = _13104;
            break;
        }
        float3 _5321 = _4029 * (gl_FrontFacing ? 1.0 : (-1.0));
        float3 _5323 = fwidth(_5321);
        float3 _5326 = fwidth(in.m_2958);
        float _13109;
        do
        {
            if (_615._m39.x < 0.5)
            {
                _13109 = 1.0;
                break;
            }
            float4 _5514 = _615._m37 * float4(in.m_2958 + (_5321 * 0.039999999105930328369140625), 1.0);
            float _5516 = _5514.x;
            bool _5517 = _5516 <= 0.0;
            bool _5524;
            if (!_5517)
            {
                _5524 = _5514.y <= 0.0;
            }
            else
            {
                _5524 = _5517;
            }
            bool _5531;
            if (!_5524)
            {
                _5531 = _5516 >= 1.0;
            }
            else
            {
                _5531 = _5524;
            }
            bool _5538;
            if (!_5531)
            {
                _5538 = _5514.y >= 1.0;
            }
            else
            {
                _5538 = _5531;
            }
            if (_5538)
            {
                _13109 = 1.0;
                break;
            }
            float2 _5546 = (_5514.xy * _615._m39.x) - float2(0.5);
            float2 _5548 = floor(_5546);
            float2 _5551 = _5546 - _5548;
            int _5553 = int(_615._m39.x);
            spvUnsafeArray<float, 4> _5494;
            for (int _13108 = 0; _13108 < 4; )
            {
                int2 _5570 = clamp(int2(_5548) + int2(_13108 & 1, _13108 >> 1), int2(0), int2(_5553 - 1));
                _5494[_13108] = float(_5514.z <= (_2759._m0[(_5570.y * _5553) + _5570.x] + _615._m39.w));
                _13108++;
                continue;
            }
            float _5599 = _5551.x;
            _13109 = mix(mix(_5494[0], _5494[1], _5599), mix(_5494[2], _5494[3], _5599), _5551.y);
            break;
        } while(false);
        if (_13109 <= 0.0)
        {
            _13823 = float2(0.0);
            _13483 = 0.0;
            _13423 = 0.0;
            _13359 = 0.0;
            _13140 = _4005;
            _13137 = _13104;
            break;
        }
        float _5338 = _5321.y;
        float2 _5342 = in.m_2958.xz * 1.2999999523162841796875;
        float2 _5623 = floor(_5342);
        float2 _5626 = _5342 - _5623;
        float2 _5634 = (_5626 * _5626) * (float2(3.0) - (_5626 * 2.0));
        uint2 _5663 = uint2(int2(floor(_5623)) + int2(32768));
        uint _5672 = ((_5663.x * 1597334677u) ^ (_5663.y * 3812015801u)) * 1597334677u;
        uint2 _5689 = uint2(int2(floor(_5623 + float2(1.0, 0.0))) + int2(32768));
        uint _5698 = ((_5689.x * 1597334677u) ^ (_5689.y * 3812015801u)) * 1597334677u;
        float _5641 = _5634.x;
        uint2 _5715 = uint2(int2(floor(_5623 + float2(0.0, 1.0))) + int2(32768));
        uint _5724 = ((_5715.x * 1597334677u) ^ (_5715.y * 3812015801u)) * 1597334677u;
        uint2 _5741 = uint2(int2(floor(_5623 + float2(1.0))) + int2(32768));
        uint _5750 = ((_5741.x * 1597334677u) ^ (_5741.y * 3812015801u)) * 1597334677u;
        float2 _5346 = in.m_2958.xz * 6.099999904632568359375;
        float2 _5769 = floor(_5346);
        float2 _5772 = _5346 - _5769;
        float2 _5780 = (_5772 * _5772) * (float2(3.0) - (_5772 * 2.0));
        uint2 _5809 = uint2(int2(floor(_5769)) + int2(32768));
        uint _5818 = ((_5809.x * 1597334677u) ^ (_5809.y * 3812015801u)) * 1597334677u;
        uint2 _5835 = uint2(int2(floor(_5769 + float2(1.0, 0.0))) + int2(32768));
        uint _5844 = ((_5835.x * 1597334677u) ^ (_5835.y * 3812015801u)) * 1597334677u;
        float _5787 = _5780.x;
        uint2 _5861 = uint2(int2(floor(_5769 + float2(0.0, 1.0))) + int2(32768));
        uint _5870 = ((_5861.x * 1597334677u) ^ (_5861.y * 3812015801u)) * 1597334677u;
        uint2 _5887 = uint2(int2(floor(_5769 + float2(1.0))) + int2(32768));
        uint _5896 = ((_5887.x * 1597334677u) ^ (_5887.y * 3812015801u)) * 1597334677u;
        float _5355 = ((mix(mix(float((_5672 ^ (_5672 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5698 ^ (_5698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5641), mix(float((_5724 ^ (_5724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5750 ^ (_5750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5641), _5634.y) * 0.64999997615814208984375) + (mix(mix(float((_5818 ^ (_5818 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5844 ^ (_5844 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5787), mix(float((_5870 ^ (_5870 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5896 ^ (_5896 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5787), _5780.y) * 0.3499999940395355224609375)) - 0.5;
        float _5366 = (_615._m38.z * _13109) * smoothstep(0.0, 0.180000007152557373046875, (mix(_5338, _13104.y, 0.3499999940395355224609375) + (_5355 * 0.4000000059604644775390625)) - mix(1.0499999523162841796875, 0.0500000007450580596923828125, _615._m38.z));
        float _5375 = 1.0 - _5366;
        float2 _5378 = in.m_2958.xz * 0.3499999940395355224609375;
        float2 _5915 = floor(_5378);
        float2 _5918 = _5378 - _5915;
        float2 _5926 = (_5918 * _5918) * (float2(3.0) - (_5918 * 2.0));
        uint2 _5955 = uint2(int2(floor(_5915)) + int2(32768));
        uint _5964 = ((_5955.x * 1597334677u) ^ (_5955.y * 3812015801u)) * 1597334677u;
        uint2 _5981 = uint2(int2(floor(_5915 + float2(1.0, 0.0))) + int2(32768));
        uint _5990 = ((_5981.x * 1597334677u) ^ (_5981.y * 3812015801u)) * 1597334677u;
        float _5933 = _5926.x;
        uint2 _6007 = uint2(int2(floor(_5915 + float2(0.0, 1.0))) + int2(32768));
        uint _6016 = ((_6007.x * 1597334677u) ^ (_6007.y * 3812015801u)) * 1597334677u;
        uint2 _6033 = uint2(int2(floor(_5915 + float2(1.0))) + int2(32768));
        uint _6042 = ((_6033.x * 1597334677u) ^ (_6033.y * 3812015801u)) * 1597334677u;
        float2 _5382 = in.m_2958.xz * 1.39999997615814208984375;
        float2 _6061 = floor(_5382);
        float2 _6064 = _5382 - _6061;
        float2 _6072 = (_6064 * _6064) * (float2(3.0) - (_6064 * 2.0));
        uint2 _6101 = uint2(int2(floor(_6061)) + int2(32768));
        uint _6110 = ((_6101.x * 1597334677u) ^ (_6101.y * 3812015801u)) * 1597334677u;
        uint2 _6127 = uint2(int2(floor(_6061 + float2(1.0, 0.0))) + int2(32768));
        uint _6136 = ((_6127.x * 1597334677u) ^ (_6127.y * 3812015801u)) * 1597334677u;
        float _6079 = _6072.x;
        uint2 _6153 = uint2(int2(floor(_6061 + float2(0.0, 1.0))) + int2(32768));
        uint _6162 = ((_6153.x * 1597334677u) ^ (_6153.y * 3812015801u)) * 1597334677u;
        uint2 _6179 = uint2(int2(floor(_6061 + float2(1.0))) + int2(32768));
        uint _6188 = ((_6179.x * 1597334677u) ^ (_6179.y * 3812015801u)) * 1597334677u;
        float _5390 = ((_615._m38.y * 0.85000002384185791015625) - ((mix(mix(float((_5964 ^ (_5964 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5990 ^ (_5990 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5933), mix(float((_6016 ^ (_6016 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6042 ^ (_6042 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5933), _5926.y) * 0.699999988079071044921875) + (mix(mix(float((_6110 ^ (_6110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6136 ^ (_6136 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6079), mix(float((_6162 ^ (_6162 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6188 ^ (_6188 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6079), _6072.y) * 0.300000011920928955078125))) * 8.3333339691162109375;
        float _5403 = (((fast::clamp(_5390, 0.0, 1.0) * smoothstep(0.939999997615814208984375, 0.9900000095367431640625, _5338)) * _13109) * _5375) * (1.0 - smoothstep(0.07999999821186065673828125, 0.1500000059604644775390625, length(_5323) / fast::max(length(_5326), 9.9999999747524270787835121154785e-07)));
        float3 _13125;
        float2 _13841;
        if (_5403 > 0.0)
        {
            float2 _13117;
            if (_615._m39.y > 0.0)
            {
                float2 _13116;
                _13116 = float2(0.0);
                for (int _13115 = 0; _13115 < 2; )
                {
                    float _6219 = float(_13115);
                    float2 _6224 = (in.m_2958.xz * 2.5) + (float2(0.37000000476837158203125, 0.709999978542327880859375) * _6219);
                    float2 _6226 = floor(_6224);
                    uint2 _6311 = uint2(int2(floor((_6226 + float2(3.099999904632568359375)) + float2(_6219 * 11.0))) + int2(32768));
                    uint _6320 = ((_6311.x * 1597334677u) ^ (_6311.y * 3812015801u)) * 1597334677u;
                    uint2 _6337 = uint2(int2(floor((_6226 + float2(5.69999980926513671875)) + float2(_6219 * 13.0))) + int2(32768));
                    uint _6346 = ((_6337.x * 1597334677u) ^ (_6337.y * 3812015801u)) * 1597334677u;
                    float2 _6250 = fract(_6224) - ((float2(float((_6320 ^ (_6320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6346 ^ (_6346 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) * 0.5) + float2(0.25));
                    float _6252 = length(_6250);
                    float _6256 = fast::clamp(1.0 - (_6252 * 2.599999904632568359375), 0.0, 1.0);
                    uint2 _6363 = uint2(int2(floor(_6226 + float2(_6219 * 17.0))) + int2(32768));
                    uint _6372 = ((_6363.x * 1597334677u) ^ (_6363.y * 3812015801u)) * 1597334677u;
                    float _6269 = fract((float((_6372 ^ (_6372 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) + (_615._m38.w * (1.0 + (0.12999999523162841796875 * _6219))));
                    _13116 += (((_6250 / float2(fast::max(_6252, 9.9999997473787516355514526367188e-05))) * ((fast::clamp((0.20000000298023223876953125 + (_615._m39.y * 0.800000011920928955078125)) - _6269, 0.0, 1.0) * _6256) * sin(fast::clamp(((_6269 - 1.0) + _6256) * 9.0, 0.0, 3.0) * 3.1415927410125732421875))) * 0.3499999940395355224609375);
                    _13115++;
                    continue;
                }
                _13117 = _13116 * _615._m39.y;
            }
            else
            {
                _13117 = float2(0.0);
            }
            _13841 = _13117 * _5403;
            _13125 = fast::normalize(mix(_13104, fast::normalize(_5321 + float3(_13117.x, 0.0, _13117.y)), float3(_5403)));
        }
        else
        {
            _13841 = float2(0.0);
            _13125 = _13104;
        }
        float3 _13138;
        float3 _13141;
        if (_5366 > 0.0)
        {
            float2 _5451 = _5346 + float2(7.0);
            float2 _6391 = floor(_5451);
            float2 _6394 = _5451 - _6391;
            float2 _6402 = (_6394 * _6394) * (float2(3.0) - (_6394 * 2.0));
            uint2 _6431 = uint2(int2(floor(_6391)) + int2(32768));
            uint _6440 = ((_6431.x * 1597334677u) ^ (_6431.y * 3812015801u)) * 1597334677u;
            uint2 _6457 = uint2(int2(floor(_6391 + float2(1.0, 0.0))) + int2(32768));
            uint _6466 = ((_6457.x * 1597334677u) ^ (_6457.y * 3812015801u)) * 1597334677u;
            float _6409 = _6402.x;
            uint2 _6483 = uint2(int2(floor(_6391 + float2(0.0, 1.0))) + int2(32768));
            uint _6492 = ((_6483.x * 1597334677u) ^ (_6483.y * 3812015801u)) * 1597334677u;
            uint2 _6509 = uint2(int2(floor(_6391 + float2(1.0))) + int2(32768));
            uint _6518 = ((_6509.x * 1597334677u) ^ (_6509.y * 3812015801u)) * 1597334677u;
            float3 _13126;
            if (_615._m39.z > 0.0)
            {
                _13126 = float3(_615._m39.z) * float3(1.0, 0.949999988079071044921875, 0.89999997615814208984375);
            }
            else
            {
                _13126 = float3(0.86000001430511474609375, 0.87999999523162841796875, 0.920000016689300537109375);
            }
            _13141 = mix(_4005, _13126, float3(_5366));
            _13138 = fast::normalize(mix(_13125, fast::normalize(float3(0.0, 1.0, 0.0) + (float3(_5355, 0.0, mix(mix(float((_6440 ^ (_6440 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6466 ^ (_6466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6409), mix(float((_6492 ^ (_6492 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6518 ^ (_6518 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6409), _6402.y) - 0.5) * 0.25)), float3(_5366 * 0.85000002384185791015625)));
        }
        else
        {
            _13141 = _4005;
            _13138 = _13125;
        }
        _13823 = _13841;
        _13483 = _5403;
        _13423 = _5366;
        _13359 = fast::max(((_615._m38.x * _13109) * mix(0.550000011920928955078125, 1.0, fast::clamp(_5338, 0.0, 1.0))) * _5375, _5403);
        _13140 = _13141;
        _13137 = _13138;
        break;
    } while(false);
    bool _4098 = _4095._m5.w > 0.5;
    float _13142;
    if (_4098)
    {
        _13142 = fast::clamp(_4095._m1.z, 0.0, 1.0);
    }
    else
    {
        _13142 = 0.0;
    }
    bool _4114;
    if (_4098)
    {
        _4114 = !gl_FrontFacing;
    }
    else
    {
        _4114 = _4098;
    }
    float3 _13254;
    if (_4114 && (_13142 <= 0.0))
    {
        _13254 = -_13137;
    }
    else
    {
        _13254 = _13137;
    }
    float3 _4126 = fast::normalize(_615._m4.xyz);
    float3 _4132 = _615._m6.xyz - in.m_2958;
    float3 _4133 = fast::normalize(_4132);
    float3 _4138 = fast::normalize(_4126 + _4133);
    float3 _4144 = _4029 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4149 = in.m_4146.x > 0.5;
    float3 _13353;
    float _13565;
    if ((_615._m5.w > 0.5) && _4149)
    {
        float _6563;
        float _13222;
        float3 _13223;
        do
        {
            int _6555 = int(_615._m21.x);
            _6563 = dot(_615._m20.xyz, in.m_2958) + _615._m20.w;
            int _13145;
            _13145 = 0;
            for (;;)
            {
                bool _6569 = _13145 < (_6555 - 1);
                bool _6577;
                if (_6569)
                {
                    _6577 = _6563 > _615._m16[_13145];
                }
                else
                {
                    _6577 = _6569;
                }
                if (_6577)
                {
                    _13145++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6563 > _615._m16[_13145])
            {
                _13223 = float3(1.0);
                _13222 = 1.0;
                break;
            }
            float _6698;
            bool _6699;
            float _6595 = dot(_4144, _4126);
            float _6601 = sqrt(fast::max(1.0 - (_6595 * _6595), 0.0));
            float _13147;
            do
            {
                _6698 = _615._m25.z;
                _6699 = _6698 <= 0.0;
                if (_6699)
                {
                    _13147 = _615._m22.z;
                    break;
                }
                _13147 = fast::max(_615._m25.w * (length(float3(_615._m14[_13145][0].x, _615._m14[_13145][1].x, _615._m14[_13145][2].x)) / length(float3(_615._m14[0][0].x, _615._m14[0][1].x, _615._m14[0][2].x))), fast::min(_615._m25.w, 1.0));
                break;
            } while(false);
            float _13165;
            do
            {
                float4 _6756 = _615._m14[_13145] * float4(in.m_2958 + (_4144 * (_615._m18[_13145] * (1.0 + (_13147 * _6601)))), 1.0);
                float _6759 = _6756.x;
                bool _6760 = _6759 < 0.0;
                bool _6767;
                if (!_6760)
                {
                    _6767 = _6759 > 1.0;
                }
                else
                {
                    _6767 = _6760;
                }
                bool _6774;
                if (!_6767)
                {
                    _6774 = _6756.y < 0.0;
                }
                else
                {
                    _6774 = _6767;
                }
                bool _6781;
                if (!_6774)
                {
                    _6781 = _6756.y > 1.0;
                }
                else
                {
                    _6781 = _6774;
                }
                if (_6781)
                {
                    _13165 = 1.0;
                    break;
                }
                float2 _6794 = float2(float(_13145 & 1), float(_13145 >> 1)) * _615._m23.xy;
                float _6801 = fast::min(_6756.z, 1.0) - _615._m19[_13145];
                float2 _6824 = _6794 + (_6756.xy * _615._m23.xy);
                float2 _6837 = _615._m22.xy * 0.5;
                float4 _6850 = float4(_6794 + _6837, (_6794 + _615._m23.xy) - _6837);
                float _13163;
                do
                {
                    int _6867 = int(_6698);
                    if (_6867 > 0)
                    {
                        float2 _6901 = _615._m22.xy * _13147;
                        float _6903 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6911 = 1.0 / float(_6867);
                        float _13161;
                        float _13162;
                        float2 _13164;
                        _13164 = float2(cos(_6903), sin(_6903));
                        _13162 = 0.0;
                        _13161 = 0.0;
                        for (int _13160 = 0; _13160 < _6867; )
                        {
                            float _6922 = (float(_13160) + 0.5) * _6911;
                            float _6929 = 1.0 - (0.5 * _6922);
                            float2 _6939 = fast::clamp(_6824 + ((_13164 * sqrt(_6922)) * _6901), _6850.xy, _6850.zw);
                            _13164 = float2((_13164.x * (-0.7373688220977783203125)) - (_13164.y * 0.675490319728851318359375), (_13164.x * 0.675490319728851318359375) + (_13164.y * (-0.7373688220977783203125)));
                            _13162 += _6929;
                            _13161 += (_6929 * spvDepthCast(_633).sample_compare(_633Smplr, float3(_6939, _6801).xy, _6801));
                            _13160++;
                            continue;
                        }
                        _13163 = _13161 / _13162;
                        break;
                    }
                    float _13159;
                    do
                    {
                        int _7015 = int(_615._m22.z);
                        if (_7015 <= 0)
                        {
                            _13159 = spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_6824, _6850.xy, _6850.zw), _6801).xy, _6801);
                            break;
                        }
                        float2 _7038 = (_6824 / _615._m22.xy) + float2(0.5);
                        float2 _7039 = floor(_7038);
                        float2 _7044 = _7038 - _7039;
                        float2 _7047 = _7039 - float2(0.5);
                        bool _7051 = _7015 == 1;
                        spvUnsafeArray<float2, 3> _6999;
                        spvUnsafeArray<float2, 3> _7000;
                        if (_7051)
                        {
                            float2 _7054 = _7044 * 2.0;
                            _6999[0] = float2(3.0) - _7054;
                            _6999[1] = float2(1.0) + _7054;
                            _7000[0] = ((float2(2.0) - _7044) / _6999[0]) - float2(1.0);
                            _7000[1] = (_7044 / _6999[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7081 = _7044 * 3.0;
                            _6999[0] = float2(4.0) - _7081;
                            _6999[1] = float2(7.0);
                            _6999[2] = float2(1.0) + _7081;
                            _7000[0] = ((float2(3.0) - (_7044 * 2.0)) / _6999[0]) - float2(2.0);
                            _7000[1] = (float2(3.0) + _7044) / _6999[1];
                            _7000[2] = (_7044 / _6999[2]) + float2(2.0);
                        }
                        int _14843 = _7051 ? 2 : 3;
                        int _13149;
                        float _13152;
                        _13152 = 0.0;
                        _13149 = 0;
                        float _13158;
                        for (; _13149 < _14843; _13152 = _13158, _13149++)
                        {
                            _13158 = _13152;
                            for (int _13155 = 0; _13155 < _14843; )
                            {
                                float2 _7143 = fast::clamp(_615._m22.xy * (_7047 + float2(_7000[_13155].x, _7000[_13149].y)), _6850.xy, _6850.zw);
                                _13158 += ((_6999[_13155].x * _6999[_13149].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(_7143, _6801).xy, _6801));
                                _13155++;
                                continue;
                            }
                        }
                        _13159 = _13152 * (_7051 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _13163 = _13159;
                    break;
                } while(false);
                _13165 = _13163;
                break;
            } while(false);
            float3 _13217;
            float _13220;
            if (_6563 > _615._m17[_13145])
            {
                float _6637 = (_6563 - _615._m17[_13145]) / (_615._m16[_13145] - _615._m17[_13145]);
                int _6639 = _13145 + 1;
                float3 _13218;
                float _13221;
                if (_6639 < _6555)
                {
                    float _13176;
                    do
                    {
                        if (_6699)
                        {
                            _13176 = _615._m22.z;
                            break;
                        }
                        _13176 = fast::max(_615._m25.w * (length(float3(_615._m14[_6639][0].x, _615._m14[_6639][1].x, _615._m14[_6639][2].x)) / length(float3(_615._m14[0][0].x, _615._m14[0][1].x, _615._m14[0][2].x))), fast::min(_615._m25.w, 1.0));
                        break;
                    } while(false);
                    float _13195;
                    do
                    {
                        float4 _7242 = _615._m14[_6639] * float4(in.m_2958 + (_4144 * (_615._m18[_6639] * (1.0 + (_13176 * _6601)))), 1.0);
                        float _7245 = _7242.x;
                        bool _7246 = _7245 < 0.0;
                        bool _7253;
                        if (!_7246)
                        {
                            _7253 = _7245 > 1.0;
                        }
                        else
                        {
                            _7253 = _7246;
                        }
                        bool _7260;
                        if (!_7253)
                        {
                            _7260 = _7242.y < 0.0;
                        }
                        else
                        {
                            _7260 = _7253;
                        }
                        bool _7267;
                        if (!_7260)
                        {
                            _7267 = _7242.y > 1.0;
                        }
                        else
                        {
                            _7267 = _7260;
                        }
                        if (_7267)
                        {
                            _13195 = 1.0;
                            break;
                        }
                        float2 _7280 = float2(float(_6639 & 1), float(_6639 >> 1)) * _615._m23.xy;
                        float _7287 = fast::min(_7242.z, 1.0) - _615._m19[_6639];
                        float2 _7310 = _7280 + (_7242.xy * _615._m23.xy);
                        float2 _7323 = _615._m22.xy * 0.5;
                        float4 _7336 = float4(_7280 + _7323, (_7280 + _615._m23.xy) - _7323);
                        float _13193;
                        do
                        {
                            int _7353 = int(_6698);
                            if (_7353 > 0)
                            {
                                float2 _7387 = _615._m22.xy * _13176;
                                float _7389 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7397 = 1.0 / float(_7353);
                                float _13191;
                                float _13192;
                                float2 _13194;
                                _13194 = float2(cos(_7389), sin(_7389));
                                _13192 = 0.0;
                                _13191 = 0.0;
                                for (int _13190 = 0; _13190 < _7353; )
                                {
                                    float _7408 = (float(_13190) + 0.5) * _7397;
                                    float _7415 = 1.0 - (0.5 * _7408);
                                    float2 _7425 = fast::clamp(_7310 + ((_13194 * sqrt(_7408)) * _7387), _7336.xy, _7336.zw);
                                    _13194 = float2((_13194.x * (-0.7373688220977783203125)) - (_13194.y * 0.675490319728851318359375), (_13194.x * 0.675490319728851318359375) + (_13194.y * (-0.7373688220977783203125)));
                                    _13192 += _7415;
                                    _13191 += (_7415 * spvDepthCast(_633).sample_compare(_633Smplr, float3(_7425, _7287).xy, _7287));
                                    _13190++;
                                    continue;
                                }
                                _13193 = _13191 / _13192;
                                break;
                            }
                            float _13189;
                            do
                            {
                                int _7501 = int(_615._m22.z);
                                if (_7501 <= 0)
                                {
                                    _13189 = spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_7310, _7336.xy, _7336.zw), _7287).xy, _7287);
                                    break;
                                }
                                float2 _7524 = (_7310 / _615._m22.xy) + float2(0.5);
                                float2 _7525 = floor(_7524);
                                float2 _7530 = _7524 - _7525;
                                float2 _7533 = _7525 - float2(0.5);
                                bool _7537 = _7501 == 1;
                                spvUnsafeArray<float2, 3> _7485;
                                spvUnsafeArray<float2, 3> _7486;
                                if (_7537)
                                {
                                    float2 _7540 = _7530 * 2.0;
                                    _7485[0] = float2(3.0) - _7540;
                                    _7485[1] = float2(1.0) + _7540;
                                    _7486[0] = ((float2(2.0) - _7530) / _7485[0]) - float2(1.0);
                                    _7486[1] = (_7530 / _7485[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7567 = _7530 * 3.0;
                                    _7485[0] = float2(4.0) - _7567;
                                    _7485[1] = float2(7.0);
                                    _7485[2] = float2(1.0) + _7567;
                                    _7486[0] = ((float2(3.0) - (_7530 * 2.0)) / _7485[0]) - float2(2.0);
                                    _7486[1] = (float2(3.0) + _7530) / _7485[1];
                                    _7486[2] = (_7530 / _7485[2]) + float2(2.0);
                                }
                                int _14845 = _7537 ? 2 : 3;
                                int _13179;
                                float _13182;
                                _13182 = 0.0;
                                _13179 = 0;
                                float _13188;
                                for (; _13179 < _14845; _13182 = _13188, _13179++)
                                {
                                    _13188 = _13182;
                                    for (int _13185 = 0; _13185 < _14845; )
                                    {
                                        float2 _7629 = fast::clamp(_615._m22.xy * (_7533 + float2(_7486[_13185].x, _7486[_13179].y)), _7336.xy, _7336.zw);
                                        _13188 += ((_7485[_13185].x * _7485[_13179].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(_7629, _7287).xy, _7287));
                                        _13185++;
                                        continue;
                                    }
                                }
                                _13189 = _13182 * (_7537 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13193 = _13189;
                            break;
                        } while(false);
                        _13195 = _13193;
                        break;
                    } while(false);
                    _13221 = mix(_13165, _13195, _6637);
                    _13218 = mix(_1209[_13145], _1209[_6639], float3(_6637));
                }
                else
                {
                    _13221 = mix(_13165, 1.0, _6637);
                    _13218 = _1209[_13145];
                }
                _13220 = _13221;
                _13217 = _13218;
            }
            else
            {
                _13220 = _13165;
                _13217 = _1209[_13145];
            }
            _13223 = select(float3(1.0), _13217, bool3(_615._m22.w > 0.5));
            _13222 = _13220;
            break;
        } while(false);
        float _13566;
        if (_13222 > 0.0)
        {
            float _13303;
            do
            {
                float _7690 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_13254, _4126));
                if ((_615._m21.y < 0.5) || (_7690 <= 0.0))
                {
                    _13303 = 1.0;
                    break;
                }
                int _7701 = int(_615._m24.w);
                int2 _7704 = int2(gl_FragCoord.xy);
                float2 _7711 = float2(_7704) / float2(float(1 << _7701));
                int2 _7715 = _7704 >> int2(_7701);
                int _7718 = int(_615._m21.y);
                float _7729 = (0.004999999888241291046142578125 * _6563) + 0.001000000047497451305389404296875;
                float _7731 = 0.100000001490116119384765625 * _6563;
                float _13281;
                float _13282;
                float _13283;
                _13283 = 0.0;
                _13282 = 255.0;
                _13281 = 0.0;
                float _13289;
                float _13294;
                float _13298;
                float _14716;
                int _13280 = -1;
                float _13290 = _7731;
                for (; _13280 <= 1; _13283 = _13294, _13282 = _14716, _13281 = _13298, _13280++, _13290 = _13289)
                {
                    _13298 = _13281;
                    _13294 = _13283;
                    _13289 = _13290;
                    _14716 = _13282;
                    float _14717;
                    float _14725;
                    float _14727;
                    float _14728;
                    for (int _13285 = -1; _13285 <= 1; _13298 = _14728, _13294 = _14727, _13289 = _14725, _13285++, _14716 = _14717)
                    {
                        int2 _7746 = _7715 + int2(_13285, _13280);
                        int _7748 = _7746.x;
                        bool _7749 = _7748 < 0;
                        bool _7756;
                        if (!_7749)
                        {
                            _7756 = _7746.y < 0;
                        }
                        else
                        {
                            _7756 = _7749;
                        }
                        bool _7764;
                        if (!_7756)
                        {
                            _7764 = _7748 >= _7718;
                        }
                        else
                        {
                            _7764 = _7756;
                        }
                        if (_7764)
                        {
                            _14728 = _13298;
                            _14727 = _13294;
                            _14725 = _13289;
                            _14717 = _14716;
                            continue;
                        }
                        float2 _7773 = fast::max(float2(1.5) - abs(_7711 - float2(_7746)), float2(0.0));
                        float _7778 = _7773.x * _7773.y;
                        int _7785 = (_7746.y * _7718) + _7748;
                        float _7793 = abs(as_type<float>(_1729._m0[_7785] & 4294967040u) - _6563);
                        bool _7796 = _7793 < _13289;
                        float _14720;
                        if (_7796)
                        {
                            _14720 = float(_1729._m0[_7785] & 255u);
                        }
                        else
                        {
                            _14720 = _14716;
                        }
                        float _14849 = _7796 ? _7793 : _13289;
                        if ((_7778 <= 0.0) || (_7793 > _7729))
                        {
                            _14728 = _13298;
                            _14727 = _13294;
                            _14725 = _14849;
                            _14717 = _14720;
                            continue;
                        }
                        _14728 = _13298 + _7778;
                        _14727 = _13294 + (_7778 * float(_1729._m0[_7785] & 255u));
                        _14725 = _14849;
                        _14717 = _14720;
                    }
                }
                float _13284;
                if (_13281 > 0.0)
                {
                    _13284 = _13283 / (255.0 * _13281);
                }
                else
                {
                    _13284 = _13282 * 0.0039215688593685626983642578125;
                }
                _13303 = mix(1.0, _13284, _7690);
                break;
            } while(false);
            _13566 = _13222 * _13303;
        }
        else
        {
            _13566 = _13222;
        }
        _13565 = _13566;
        _13353 = _13140 * _13223;
    }
    else
    {
        _13565 = 1.0;
        _13353 = _13140;
    }
    float3 _4188 = _615._m5.xyz * _615._m4.w;
    float _4195 = abs(in.m_4031.w);
    float _13656;
    if (_4195 > 0.0)
    {
        _13656 = fast::min(_4195, 1.0);
    }
    else
    {
        _13656 = 1.0;
    }
    float3 _14343;
    float3 _14348;
    if (!_4098)
    {
        float3 _7850 = _13353 * mix(1.0, 0.550000011920928955078125, _13359);
        float _4215 = dot(_13254, _4126);
        float3 _14196;
        if (_615._m29.x > 0.5)
        {
            float _7908 = (_615._m29.z * _13254.x) - (_615._m29.w * _13254.z);
            float _7921 = (_615._m29.w * _13254.x) + (_615._m29.z * _13254.z);
            float _7939 = 1.09254801273345947265625 * _7908;
            spvUnsafeArray<float, 9> _12599 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13254.y, 0.48860299587249755859375 * _7921, 0.48860299587249755859375 * _7908, _7939 * _13254.y, (1.09254801273345947265625 * _13254.y) * _7921, 0.3153919875621795654296875 * (((3.0 * _7921) * _7921) - 1.0), _7939 * _7921, 0.546274006366729736328125 * ((_7908 * _7908) - (_13254.y * _13254.y)) });
            spvUnsafeArray<float, 9> _7853 = _12599;
            float3 _14195;
            _14195 = float3(0.0);
            for (int _14194 = 0; _14194 < 9; )
            {
                _14195 += (_3383.read(uint2((int2(496, 256) + int2(_14194, 0))), 0).xyz * _7853[_14194]);
                _14194++;
                continue;
            }
            _14196 = fast::max(_14195, float3(0.0)) * _615._m29.y;
        }
        else
        {
            _14196 = mix(_615._m9.xyz, _615._m8.xyz, float3((_13254.y * 0.5) + 0.5)) * _615._m8.w;
        }
        float3 _4265 = (_7850 * ((_14196 * _13656) + ((_4188 * fast::max(_4215, 0.0)) * _13565))) + ((_4188 * ((powr(fast::max(dot(_13254, _4138), 0.0), _4095._m1.w) * _4095._m1.z) * step(0.0, _4215))) * _13565);
        bool _14245;
        float _14268;
        float3 _14277;
        float _14296;
        do
        {
            if (_615._m35.x < 0.5)
            {
                _14296 = 1.0;
                _14277 = float3(0.0);
                _14268 = 1.0;
                _14245 = false;
                break;
            }
            int _8047 = int(_615._m35.x);
            int _8050 = int(_615._m35.y);
            int _8053 = _8047 * _8050;
            int _8310 = int(_615._m35.w + 0.5);
            float _8063 = float(1 << int(_615._m35.z));
            float2 _8065 = float2(int2(gl_FragCoord.xy)) / float2(_8063);
            int2 _8068 = int2(floor(_8065));
            float2 _8072 = _8065 - float2(_8068);
            float _8078 = length(_4132);
            float _8083 = fwidth(_8078);
            float _8091 = ((0.00999999977648258209228515625 * _8078) + 0.00999999977648258209228515625) + ((1.5 * _8083) * _8063);
            float _14204;
            float _14205;
            float3 _14208;
            float _14211;
            _14211 = 0.0;
            _14208 = float3(0.0);
            _14205 = 0.0;
            _14204 = 0.0;
            float _14757;
            float _14762;
            float3 _14771;
            float _14774;
            for (int _14203 = 0; _14203 < 4; _14211 = _14774, _14208 = _14771, _14205 = _14762, _14204 = _14757, _14203++)
            {
                int2 _8101 = int2(_14203 & 1, _14203 >> 1);
                int2 _8110 = min((_8068 + _8101), int2(_8047 - 1, _8050 - 1));
                int _8117 = (_8110.y * _8047) + _8110.x;
                if (abs(as_type<float>(_1990._m0[_8117] & 4294967040u) - _8078) > _8091)
                {
                    _14774 = _14211;
                    _14771 = _14208;
                    _14762 = _14205;
                    _14757 = _14204;
                    continue;
                }
                float2 _8136 = mix(float2(1.0) - _8072, _8072, float2(_8101));
                float _8142 = fast::max(_8136.x * _8136.y, 0.00999999977648258209228515625);
                float3 _14773;
                float _14776;
                if ((_8310 & 2) != 0)
                {
                    int _8177 = (2 * _8053) + _8117;
                    _14776 = _14211 + (_8142 * as_type<float>(_1990._m0[(3 * _8053) + _8117]));
                    _14773 = _14208 + ((float3(float(_1990._m0[_8177] & 511u), float((_1990._m0[_8177] >> uint(9)) & 511u), float((_1990._m0[_8177] >> uint(18)) & 511u)) * exp2(float(int(_1990._m0[_8177] >> uint(27)) - 24))) * _8142);
                }
                else
                {
                    _14776 = _14211;
                    _14773 = _14208;
                }
                _14774 = _14776;
                _14771 = _14773;
                _14762 = _14205 + (_8142 * float(_1990._m0[_8117] & 255u));
                _14757 = _14204 + _8142;
            }
            if (_14204 < 9.9999997473787516355514526367188e-05)
            {
                _14296 = 1.0;
                _14277 = float3(0.0);
                _14268 = 1.0;
                _14245 = false;
                break;
            }
            _14296 = _14205 / (255.0 * _14204);
            _14277 = _14208 / float3(_14204);
            _14268 = _14211 / _14204;
            _14245 = true;
            break;
        } while(false);
        float3 _14345;
        if (_14245)
        {
            float3 _14317;
            do
            {
                int _8475 = int(_615._m35.w + 0.5);
                float3 _14316;
                if ((_8475 & 1) != 0)
                {
                    _14316 = fast::max(float3(_14296), ((((((_7850 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _14296) + ((_7850 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _14296) + ((_7850 * 2.755199909210205078125) + float3(0.69029998779296875))) * _14296);
                }
                else
                {
                    _14316 = float3(1.0);
                }
                float3 _8449 = _14196 * _14316;
                if ((_8475 & 2) == 0)
                {
                    _14317 = _8449;
                    break;
                }
                _14317 = mix(_8449, _14277 + (_8449 * _14268), float3(_615._m36.y));
                break;
            } while(false);
            _14345 = _4265 + ((_7850 * (_14317 - _14196)) * _13656);
        }
        else
        {
            _14345 = _4265;
        }
        float3 _14344;
        if (_615._m13.w > 0.5)
        {
            float2 _8534 = fast::clamp(floor(gl_FragCoord.xy * _615._m12.xy), float2(0.0), _615._m13.xy - float2(1.0));
            uint _8562 = uint((((fast::clamp(floor((log2(fast::max(dot(_615._m11.xyz, in.m_2958) + _615._m11.w, 9.9999999747524270787835121154785e-07)) * _615._m12.z) + _615._m12.w), 0.0, _615._m13.z - 1.0) * _615._m13.y) + _8534.y) * _615._m13.x) + _8534.x);
            uint _8564 = _8562 >> uint(2);
            uint _8566 = _8562 & 3u;
            uint _8570 = _3742._m0[_8564][_8566] & 65535u;
            uint _8572 = _3742._m0[_8564][_8566] >> uint(16);
            float3 _14346;
            _14346 = _14345;
            float3 _4370;
            spvUnsafeArray<float2, 3> _9136;
            spvUnsafeArray<float2, 3> _9137;
            spvUnsafeArray<float2, 3> _9499;
            spvUnsafeArray<float2, 3> _9500;
            for (uint _14342 = _8570; _14342 < (_8570 + _8572); _14346 = _4370, _14342++)
            {
                uint _8578 = _14342 / 3u;
                uint _8591 = (_3763._m0[_8578 >> uint(2)][_8578 & 3u] >> ((_14342 - (_8578 * 3u)) * 10u)) & 1023u;
                float3 _8608 = _3608._m0[_8591].xyz - in.m_2958;
                float _8611 = dot(_8608, _8608);
                float _8615 = _8611 * _3608._m0[_8591].w;
                float _8620 = fast::clamp(1.0 - (_8615 * _8615), 0.0, 1.0);
                float3 _8625 = _8608 * rsqrt(fast::max(_8611, 9.9999999392252902907785028219223e-09));
                float _8643 = fast::clamp((dot(-_8625, _3649._m0[_8591].xyz) * _3641._m0[_8591].w) + _3649._m0[_8591].w, 0.0, 1.0);
                float3 _8656 = _3641._m0[_8591].xyz * ((((_8620 * _8620) * _8643) * _8643) / fast::max(_8611, 9.9999997473787516355514526367188e-05));
                float3 _14667;
                if (_4149)
                {
                    float _14588;
                    do
                    {
                        uint _8694 = uint(_615._m21.z);
                        if (_8591 < _8694)
                        {
                            float _8716 = _615._m26[_8591].z * fast::max((_615._m15[_8591] * float4(in.m_2958, 1.0)).w, 0.0);
                            float4 _8740 = _615._m15[_8591] * float4((in.m_2958 + (_4144 * (_8716 * _615._m25.x))) + (_8625 * (_8716 * _615._m25.y)), 1.0);
                            float _8742 = _8740.w;
                            if (_8742 <= 0.0)
                            {
                                _14588 = 1.0;
                                break;
                            }
                            float3 _8751 = _8740.xyz / float3(_8742);
                            float _8753 = _8751.x;
                            bool _8754 = _8753 < 0.0;
                            bool _8761;
                            if (!_8754)
                            {
                                _8761 = _8753 > 1.0;
                            }
                            else
                            {
                                _8761 = _8754;
                            }
                            bool _8768;
                            if (!_8761)
                            {
                                _8768 = _8751.y < 0.0;
                            }
                            else
                            {
                                _8768 = _8761;
                            }
                            bool _8775;
                            if (!_8768)
                            {
                                _8775 = _8751.y > 1.0;
                            }
                            else
                            {
                                _8775 = _8768;
                            }
                            bool _8782;
                            if (!_8775)
                            {
                                _8782 = _8751.z > 1.0;
                            }
                            else
                            {
                                _8782 = _8775;
                            }
                            if (_8782)
                            {
                                _14588 = 1.0;
                                break;
                            }
                            float _8788 = _8751.z;
                            float2 _8961 = _615._m26[_8591].xy + (_8751.xy * _615._m23.zw);
                            float2 _8974 = _615._m22.xy * 0.5;
                            float4 _8987 = float4(_615._m26[_8591].xy + _8974, (_615._m26[_8591].xy + _615._m23.zw) - _8974);
                            float _14586;
                            do
                            {
                                int _9004 = int(_615._m25.z);
                                if (_9004 > 0)
                                {
                                    float2 _9038 = _615._m22.xy * _615._m25.w;
                                    float _9040 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9048 = 1.0 / float(_9004);
                                    float _14584;
                                    float _14585;
                                    float2 _14587;
                                    _14587 = float2(cos(_9040), sin(_9040));
                                    _14585 = 0.0;
                                    _14584 = 0.0;
                                    for (int _14583 = 0; _14583 < _9004; )
                                    {
                                        float _9059 = (float(_14583) + 0.5) * _9048;
                                        float2 _9063 = _14587 * sqrt(_9059);
                                        float _9066 = 1.0 - (0.5 * _9059);
                                        _14587 = float2((_14587.x * (-0.7373688220977783203125)) - (_14587.y * 0.675490319728851318359375), (_14587.x * 0.675490319728851318359375) + (_14587.y * (-0.7373688220977783203125)));
                                        _14585 += _9066;
                                        _14584 += (_9066 * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_8961 + (_9063 * _9038), _8987.xy, _8987.zw), _8788).xy, _8788));
                                        _14583++;
                                        continue;
                                    }
                                    _14586 = _14584 / _14585;
                                    break;
                                }
                                float _14582;
                                do
                                {
                                    int _9152 = int(_615._m22.z);
                                    if (_9152 <= 0)
                                    {
                                        float2 _9162 = fast::clamp(_8961, _8987.xy, _8987.zw);
                                        _14582 = spvDepthCast(_633).sample_compare(_633Smplr, float3(_9162, _8788).xy, _8788);
                                        break;
                                    }
                                    float2 _9175 = (_8961 / _615._m22.xy) + float2(0.5);
                                    float2 _9176 = floor(_9175);
                                    float2 _9181 = _9175 - _9176;
                                    float2 _9184 = _9176 - float2(0.5);
                                    bool _9188 = _9152 == 1;
                                    if (_9188)
                                    {
                                        float2 _9191 = _9181 * 2.0;
                                        _9136[0] = float2(3.0) - _9191;
                                        _9136[1] = float2(1.0) + _9191;
                                        _9137[0] = ((float2(2.0) - _9181) / _9136[0]) - float2(1.0);
                                        _9137[1] = (_9181 / _9136[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9218 = _9181 * 3.0;
                                        _9136[0] = float2(4.0) - _9218;
                                        _9136[1] = float2(7.0);
                                        _9136[2] = float2(1.0) + _9218;
                                        _9137[0] = ((float2(3.0) - (_9181 * 2.0)) / _9136[0]) - float2(2.0);
                                        _9137[1] = (float2(3.0) + _9181) / _9136[1];
                                        _9137[2] = (_9181 / _9136[2]) + float2(2.0);
                                    }
                                    int _14851 = _9188 ? 2 : 3;
                                    int _14572;
                                    float _14575;
                                    _14575 = 0.0;
                                    _14572 = 0;
                                    float _14581;
                                    for (; _14572 < _14851; _14575 = _14581, _14572++)
                                    {
                                        _14581 = _14575;
                                        for (int _14578 = 0; _14578 < _14851; )
                                        {
                                            _14581 += ((_9136[_14578].x * _9136[_14572].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_615._m22.xy * (_9184 + float2(_9137[_14578].x, _9137[_14572].y)), _8987.xy, _8987.zw), _8788).xy, _8788));
                                            _14578++;
                                            continue;
                                        }
                                    }
                                    _14582 = _14575 * (_9188 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14586 = _14582;
                                break;
                            } while(false);
                            _14588 = _14586;
                            break;
                        }
                        uint _8800 = _8591 - _8694;
                        if (_8800 >= uint(_615._m21.w))
                        {
                            _14588 = 1.0;
                            break;
                        }
                        float _8821 = _615._m27[_8800].w * length(in.m_2958 - _615._m27[_8800].xyz);
                        float3 _8839 = ((in.m_2958 + (_4144 * (_8821 * _615._m25.x))) + (_8625 * (_8821 * _615._m25.y))) - _615._m27[_8800].xyz;
                        float3 _8841 = abs(_8839);
                        float _8843 = _8841.x;
                        float _8845 = _8841.y;
                        bool _8846 = _8843 >= _8845;
                        bool _8854;
                        if (_8846)
                        {
                            _8854 = _8843 >= _8841.z;
                        }
                        else
                        {
                            _8854 = _8846;
                        }
                        float _14552;
                        int _14554;
                        if (_8854)
                        {
                            _14554 = (_8839.x > 0.0) ? 0 : 1;
                            _14552 = _8843;
                        }
                        else
                        {
                            float _8866 = _8841.z;
                            bool _8867 = _8845 >= _8866;
                            int _14555;
                            if (_8867)
                            {
                                _14555 = (_8839.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14555 = (_8839.z > 0.0) ? 4 : 5;
                            }
                            _14554 = _14555;
                            _14552 = _8867 ? _8845 : _8866;
                        }
                        if (_14552 <= 0.0)
                        {
                            _14588 = 1.0;
                            break;
                        }
                        float2 _8904 = float2(dot(_8839, _1525[_14554]), dot(_8839, _1534[_14554])) / float2(_14552 * _615._m24.z);
                        float _8911 = _615._m28[_8800].z + (_615._m28[_8800].w / _14552);
                        if (_8911 > 1.0)
                        {
                            _14588 = 1.0;
                            break;
                        }
                        float2 _8929 = _615._m28[_8800].xy + (float2(float(spvSMod(_14554, 3)), float(_14554 / 3)) * _615._m24.xy);
                        float2 _9324 = _8929 + (float2(0.5 + (0.5 * _8904.x), 0.5 - (0.5 * _8904.y)) * _615._m24.xy);
                        float2 _9337 = _615._m22.xy * 0.5;
                        float4 _9350 = float4(_8929 + _9337, (_8929 + _615._m24.xy) - _9337);
                        float _14570;
                        do
                        {
                            int _9367 = int(_615._m25.z);
                            if (_9367 > 0)
                            {
                                float2 _9401 = _615._m22.xy * _615._m25.w;
                                float _9403 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9411 = 1.0 / float(_9367);
                                float _14568;
                                float _14569;
                                float2 _14571;
                                _14571 = float2(cos(_9403), sin(_9403));
                                _14569 = 0.0;
                                _14568 = 0.0;
                                for (int _14567 = 0; _14567 < _9367; )
                                {
                                    float _9422 = (float(_14567) + 0.5) * _9411;
                                    float2 _9426 = _14571 * sqrt(_9422);
                                    float _9429 = 1.0 - (0.5 * _9422);
                                    _14571 = float2((_14571.x * (-0.7373688220977783203125)) - (_14571.y * 0.675490319728851318359375), (_14571.x * 0.675490319728851318359375) + (_14571.y * (-0.7373688220977783203125)));
                                    _14569 += _9429;
                                    _14568 += (_9429 * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_9324 + (_9426 * _9401), _9350.xy, _9350.zw), _8911).xy, _8911));
                                    _14567++;
                                    continue;
                                }
                                _14570 = _14568 / _14569;
                                break;
                            }
                            float _14566;
                            do
                            {
                                int _9515 = int(_615._m22.z);
                                if (_9515 <= 0)
                                {
                                    _14566 = spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_9324, _9350.xy, _9350.zw), _8911).xy, _8911);
                                    break;
                                }
                                float2 _9538 = (_9324 / _615._m22.xy) + float2(0.5);
                                float2 _9539 = floor(_9538);
                                float2 _9544 = _9538 - _9539;
                                float2 _9547 = _9539 - float2(0.5);
                                bool _9551 = _9515 == 1;
                                if (_9551)
                                {
                                    float2 _9554 = _9544 * 2.0;
                                    _9499[0] = float2(3.0) - _9554;
                                    _9499[1] = float2(1.0) + _9554;
                                    _9500[0] = ((float2(2.0) - _9544) / _9499[0]) - float2(1.0);
                                    _9500[1] = (_9544 / _9499[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9581 = _9544 * 3.0;
                                    _9499[0] = float2(4.0) - _9581;
                                    _9499[1] = float2(7.0);
                                    _9499[2] = float2(1.0) + _9581;
                                    _9500[0] = ((float2(3.0) - (_9544 * 2.0)) / _9499[0]) - float2(2.0);
                                    _9500[1] = (float2(3.0) + _9544) / _9499[1];
                                    _9500[2] = (_9544 / _9499[2]) + float2(2.0);
                                }
                                int _14854 = _9551 ? 2 : 3;
                                int _14556;
                                float _14559;
                                _14559 = 0.0;
                                _14556 = 0;
                                float _14565;
                                for (; _14556 < _14854; _14559 = _14565, _14556++)
                                {
                                    _14565 = _14559;
                                    for (int _14562 = 0; _14562 < _14854; )
                                    {
                                        _14565 += ((_9499[_14562].x * _9499[_14556].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_615._m22.xy * (_9547 + float2(_9500[_14562].x, _9500[_14556].y)), _9350.xy, _9350.zw), _8911).xy, _8911));
                                        _14562++;
                                        continue;
                                    }
                                }
                                _14566 = _14559 * (_9551 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14570 = _14566;
                            break;
                        } while(false);
                        _14588 = _14570;
                        break;
                    } while(false);
                    _14667 = _8656 * _14588;
                }
                else
                {
                    _14667 = _8656;
                }
                float _4341 = dot(_13254, _8625);
                _4370 = _14346 + (((_7850 * fast::max(_4341, 0.0)) * _14667) + (_14667 * ((powr(fast::max(dot(_13254, fast::normalize(_8625 + _4133)), 0.0), _4095._m1.w) * _4095._m1.z) * step(0.0, _4341))));
            }
            _14344 = _14346;
        }
        else
        {
            _14344 = _14345;
        }
        _14348 = _7850;
        _14343 = _14344;
    }
    else
    {
        float _4376 = fast::clamp(_301._m0[2].x, 0.0, 1.0);
        float _4379 = fast::clamp(_301._m0[1].w, 0.04500000178813934326171875, 1.0);
        float3 _13540;
        float _13541;
        float _13542;
        do
        {
            if ((_13359 + _13423) <= 0.0)
            {
                _13542 = _4379;
                _13541 = _4376;
                _13540 = _13353;
                break;
            }
            float _9694 = mix(1.0, 0.20000000298023223876953125, (1.0 - _4376) * fast::clamp((_4379 - 0.5) * 2.5, 0.0, 1.0));
            float _9705 = _4379 * mix(1.0, _9694, 0.5 * _13359);
            _13542 = fast::clamp(mix(mix(mix(_9705, fast::min(_9705, 0.300000011920928955078125), _13359 * 0.60000002384185791015625), 0.02999999932944774627685546875, _13483), 0.75, _13423), 0.04500000178813934326171875, 1.0);
            _13541 = mix(mix(_4376, 0.0, _13483), 0.0, _13423);
            _13540 = (_13353 * mix(1.0, _9694, _13359)) * mix(1.0, 0.699999988079071044921875, _13483);
            break;
        } while(false);
        float _4393 = _13542 * _13542;
        float3 _4398 = _13540 * (1.0 - _13541);
        float3 _4404 = mix(float3(0.039999999105930328369140625), _13540, float3(_13541));
        bool _4408 = _13142 > 0.0;
        float3 _13555;
        if (_4408)
        {
            float3 _4413 = dfdx(in.m_2958);
            float3 _4415 = dfdy(in.m_2958);
            float3 _4416 = cross(_4413, _4415);
            float3 _13556;
            if (dot(_4416, _4416) > 9.9999996826552253889678874634872e-21)
            {
                _13556 = fast::normalize((fast::normalize(_4416) * ((dot(_4416, _4133) < 0.0) ? (-1.0) : 1.0)) + (_13254 - _4029));
            }
            else
            {
                _13556 = _13254;
            }
            _13555 = _13556;
        }
        else
        {
            _13555 = _13254;
        }
        float _4442 = fast::max(dot(_13555, _4133), 9.9999997473787516355514526367188e-05);
        float _4451 = dot(_13555, _4126);
        float _4452 = fast::clamp(_4451, 0.0, 1.0);
        float _4457 = fast::clamp(dot(_13555, _4138), 0.0, 1.0);
        float _4462 = fast::clamp(dot(_4133, _4138), 0.0, 1.0);
        float _13559;
        float _13560;
        if (_4408)
        {
            _13560 = fast::max(_4442, 0.5);
            _13559 = fast::max(_4462, 0.5);
        }
        else
        {
            _13560 = _4442;
            _13559 = _4462;
        }
        float3 _9739 = float3(1.0) - _4404;
        float3 _9742 = _4404 + (_9739 * powr(1.0 - _13559, 5.0));
        float _9749 = _4393 * _4393;
        float _9754 = _9749 - 1.0;
        float _9756 = ((_4457 * _4457) * _9754) + 1.0;
        float _9776 = 1.0 - _9749;
        float _9780 = sqrt(((_13560 * _13560) * _9776) + _9749);
        float3 _4508 = (((((float3(1.0) - _9742) * _4398) * fast::clamp(dot(_13254, _4126), 0.0, 1.0)) + (((_9742 * ((_9749 / ((3.1415927410125732421875 * _9756) * _9756)) * (0.5 / fast::max((_4452 * _9780) + (_13560 * sqrt(((_4452 * _4452) * _9776) + _9749)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4452)) * _4188) * _13565;
        float3 _13670;
        if (_4408)
        {
            _13670 = _4508 + (((((_4398 * _4188) * _13565) * _13142) * fast::clamp(-_4451, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4133, _4126), 0.0, 1.0), 3.0))));
        }
        else
        {
            _13670 = _4508;
        }
        float3 _13596;
        float2 _13620;
        float3 _13632;
        if (_615._m29.x > 0.5)
        {
            float4 _9813 = _3488.sample(_3490, (((float2(_13560, _13542) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _9872 = (_615._m29.z * _13254.x) - (_615._m29.w * _13254.z);
            float _9885 = (_615._m29.w * _13254.x) + (_615._m29.z * _13254.z);
            float _9903 = 1.09254801273345947265625 * _9872;
            spvUnsafeArray<float, 9> _12580 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13254.y, 0.48860299587249755859375 * _9885, 0.48860299587249755859375 * _9872, _9903 * _13254.y, (1.09254801273345947265625 * _13254.y) * _9885, 0.3153919875621795654296875 * (((3.0 * _9885) * _9885) - 1.0), _9903 * _9885, 0.546274006366729736328125 * ((_9872 * _9872) - (_13254.y * _13254.y)) });
            spvUnsafeArray<float, 9> _9817 = _12580;
            float3 _13578;
            _13578 = float3(0.0);
            for (int _13577 = 0; _13577 < 9; )
            {
                _13578 += (_3383.read(uint2((int2(496, 256) + int2(_13577, 0))), 0).xyz * _9817[_13577]);
                _13577++;
                continue;
            }
            float3 _4560 = reflect(-_4133, _13555);
            float _9998 = _4560.x;
            float _10003 = _4560.z;
            float2 _10035 = float2((precise::atan2((_615._m29.z * _9998) - (_615._m29.w * _10003), -((_615._m29.w * _9998) + (_615._m29.z * _10003))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4560.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _9967 = _13542 * 5.0;
            int _9970 = min(int(_9967), 4);
            float2 _10056 = (_10035 * float2(_3444[_9970].zw)) - float2(0.5);
            float2 _10058 = floor(_10056);
            float2 _10061 = _10056 - _10058;
            int _10064 = int(_10058.x);
            int _10067 = int(_10058.y);
            int _13581;
            if (_10064 < 0)
            {
                _13581 = _10064 + _3444[_9970].z;
            }
            else
            {
                _13581 = _10064;
            }
            int _13582;
            if (_13581 >= _3444[_9970].z)
            {
                _13582 = _13581 - _3444[_9970].z;
            }
            else
            {
                _13582 = _13581;
            }
            int _10087 = _13582 + 1;
            int _14855 = (_10087 == _3444[_9970].z) ? 0 : _10087;
            int _10102 = min((_10067 + 1), (_3444[_9970].w - 1));
            int _10104 = max(_10067, 0);
            float3 _10157 = float3(_10061.x);
            int _9977 = _9970 + 1;
            float2 _10189 = (_10035 * float2(_3444[_9977].zw)) - float2(0.5);
            float2 _10191 = floor(_10189);
            float2 _10194 = _10189 - _10191;
            int _10197 = int(_10191.x);
            int _10200 = int(_10191.y);
            int _13588;
            if (_10197 < 0)
            {
                _13588 = _10197 + _3444[_9977].z;
            }
            else
            {
                _13588 = _10197;
            }
            int _13589;
            if (_13588 >= _3444[_9977].z)
            {
                _13589 = _13588 - _3444[_9977].z;
            }
            else
            {
                _13589 = _13588;
            }
            int _10220 = _13589 + 1;
            int _14856 = (_10220 == _3444[_9977].z) ? 0 : _10220;
            int _10235 = min((_10200 + 1), (_3444[_9977].w - 1));
            int _10237 = max(_10200, 0);
            float3 _10290 = float3(_10194.x);
            float3 _9992 = mix(mix(mix(_3383.read(uint2((_3444[_9970].xy + int2(_13582, _10104))), 0).xyz, _3383.read(uint2((_3444[_9970].xy + int2(_14855, _10104))), 0).xyz, _10157), mix(_3383.read(uint2((_3444[_9970].xy + int2(_13582, _10102))), 0).xyz, _3383.read(uint2((_3444[_9970].xy + int2(_14855, _10102))), 0).xyz, _10157), float3(_10061.y)), mix(mix(_3383.read(uint2((_3444[_9977].xy + int2(_13589, _10237))), 0).xyz, _3383.read(uint2((_3444[_9977].xy + int2(_14856, _10237))), 0).xyz, _10290), mix(_3383.read(uint2((_3444[_9977].xy + int2(_13589, _10235))), 0).xyz, _3383.read(uint2((_3444[_9977].xy + int2(_14856, _10235))), 0).xyz, _10290), float3(_10194.y)), float3(_9967 - float(_9970))) * _615._m29.y;
            _13632 = fast::max(_13578, float3(0.0)) * _615._m29.y;
            _13620 = _9813.xy;
            _13596 = _9992;
        }
        else
        {
            float4 _10308 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _13542) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10310 = _10308.x;
            float3 _10345 = mix(_615._m9.xyz, _615._m8.xyz, float3((_13254.y * 0.5) + 0.5)) * _615._m8.w;
            _13632 = _10345;
            _13620 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10310 * _10310, exp2((-9.27999973297119140625) * _13560)) * _10310) + _10308.y)) + _10308.zw;
            _13596 = mix(mix(_615._m9.xyz, _615._m8.xyz, float3((reflect(-_4133, _13555).y * 0.5) + 0.5)) * _615._m8.w, _10345, float3(_13542));
        }
        bool _4586 = _4095._m6.w > 0.5;
        bool _4592;
        if (_4586)
        {
            _4592 = _615._m33.z > 0.5;
        }
        else
        {
            _4592 = _4586;
        }
        float3 _13641;
        if (_4592)
        {
            float3 _13617;
            do
            {
                float _10424 = ((_615._m32.x * (1.0 - smoothstep(_615._m33.x * 0.5, _615._m33.x, abs(dot(_615._m31.xyz, in.m_2958) - _615._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4144, _615._m31.xyz))) * (1.0 - smoothstep(_615._m32.y * 0.5, _615._m32.y, _13542));
                if (_10424 <= 0.0)
                {
                    _13617 = _13596;
                    break;
                }
                float4 _10449 = _615._m30 * float4(in.m_2958 + ((_13254 - (_615._m31.xyz * dot(_13254, _615._m31.xyz))) * _615._m32.w), 1.0);
                float2 _10462 = ((float2(_10449.x, -_10449.y) / float2(_10449.w)) * 0.5) + float2(0.5);
                float _10466 = _615._m32.z * _13542;
                float3 _13615;
                float _13616;
                _13616 = 0.0;
                _13615 = float3(0.0);
                for (int _13614 = 0; _13614 < 12; )
                {
                    float _10473 = float(_13614);
                    float _10481 = _10473 * 2.3999631404876708984375;
                    float2 _10493 = _10462 + (float2(cos(_10481) * _615._m33.y, sin(_10481)) * (sqrt((_10473 + 0.5) * 0.083333335816860198974609375) * _10466));
                    float2 _10498 = fast::min(_10493, float2(1.0) - _10493);
                    float _10504 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10498.x, _10498.y));
                    float4 _10512 = _3925.sample(_384, fast::clamp(_10493, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10514 = _10512.xyz;
                    _13616 += (_10512.w * _10504);
                    _13615 += ((_10514 / (float3(1.0) - fast::min(_10514, float3(0.99500000476837158203125)))) * _10504);
                    _13614++;
                    continue;
                }
                _13617 = mix(_13596, (_13615 * float3(0.083333335816860198974609375)) + (_13596 * (1.0 - (_13616 * 0.083333335816860198974609375))), float3(_10424));
                break;
            } while(false);
            _13641 = _13617;
        }
        else
        {
            _13641 = _13596;
        }
        float _10595;
        float3 _4612 = (_4404 * _13620.x) + float3(_13620.y);
        float3 _4617 = (float3(1.0) - _4612) * _4398;
        float3 _4628 = _13670 + (((_4617 * _13632) + (_4612 * _13641)) * _13656);
        bool _13715;
        float2 _13716;
        float3 _13723;
        float3 _13730;
        float _13738;
        float3 _13747;
        float3 _13756;
        float _13766;
        do
        {
            _10595 = _615._m35.x;
            if (_10595 < 0.5)
            {
                _13766 = 1.0;
                _13756 = float3(0.0, 1.0, 0.0);
                _13747 = float3(0.0);
                _13738 = 1.0;
                _13730 = float3(0.0);
                _13723 = float3(0.0);
                _13716 = float2(0.0);
                _13715 = false;
                break;
            }
            int _10601 = int(_10595);
            int _10604 = int(_615._m35.y);
            int _10607 = _10601 * _10604;
            int _10864 = int(_615._m35.w + 0.5);
            float _10617 = float(1 << int(_615._m35.z));
            float2 _10619 = float2(int2(gl_FragCoord.xy)) / float2(_10617);
            int2 _10622 = int2(floor(_10619));
            float2 _10626 = _10619 - float2(_10622);
            float _10632 = length(_4132);
            float _10637 = fwidth(_10632);
            float _10645 = ((0.00999999977648258209228515625 * _10632) + 0.00999999977648258209228515625) + ((1.5 * _10637) * _10617);
            float _13674;
            float _13675;
            float3 _13676;
            float3 _13678;
            float _13681;
            float2 _13683;
            float3 _13685;
            float3 _13690;
            _13690 = float3(0.0);
            _13685 = float3(0.0);
            _13683 = float2(0.0);
            _13681 = 0.0;
            _13678 = float3(0.0);
            _13676 = float3(0.0);
            _13675 = 0.0;
            _13674 = 0.0;
            float _14729;
            float _14734;
            float3 _14739;
            float3 _14743;
            float _14746;
            float2 _14749;
            float3 _14751;
            float3 _14753;
            for (int _13673 = 0; _13673 < 4; _13690 = _14753, _13685 = _14751, _13683 = _14749, _13681 = _14746, _13678 = _14743, _13676 = _14739, _13675 = _14734, _13674 = _14729, _13673++)
            {
                int2 _10655 = int2(_13673 & 1, _13673 >> 1);
                int2 _10664 = min((_10622 + _10655), int2(_10601 - 1, _10604 - 1));
                int _10671 = (_10664.y * _10601) + _10664.x;
                if (abs(as_type<float>(_1990._m0[_10671] & 4294967040u) - _10632) > _10645)
                {
                    _14753 = _13690;
                    _14751 = _13685;
                    _14749 = _13683;
                    _14746 = _13681;
                    _14743 = _13678;
                    _14739 = _13676;
                    _14734 = _13675;
                    _14729 = _13674;
                    continue;
                }
                float2 _10690 = mix(float2(1.0) - _10626, _10626, float2(_10655));
                float _10696 = fast::max(_10690.x * _10690.y, 0.00999999977648258209228515625);
                float3 _14742;
                if ((_10864 & 1) != 0)
                {
                    float2 _10717 = unpack_snorm2x16_to_float(_1990._m0[_10607 + _10671]);
                    float _10870 = _10717.x;
                    float _10874 = _10717.y;
                    float _10876 = (1.0 - abs(_10870)) - abs(_10874);
                    float3 _10879 = float3(_10870, _10874, _10876);
                    float3 _13695;
                    if (_10876 < 0.0)
                    {
                        float2 _10898 = (float2(1.0) - abs(_10879.yx)) * float2((_10870 >= 0.0) ? 1.0 : (-1.0), (_10874 >= 0.0) ? 1.0 : (-1.0));
                        float3 _13013 = _10879;
                        _13013.x = _10898.x;
                        _13013.y = _10898.y;
                        _13695 = _13013;
                    }
                    else
                    {
                        _13695 = _10879;
                    }
                    _14742 = _13676 + (fast::normalize(_13695) * _10696);
                }
                else
                {
                    _14742 = _13676;
                }
                float3 _14745;
                float _14748;
                if ((_10864 & 2) != 0)
                {
                    int _10731 = (2 * _10607) + _10671;
                    _14748 = _13681 + (_10696 * as_type<float>(_1990._m0[(3 * _10607) + _10671]));
                    _14745 = _13678 + ((float3(float(_1990._m0[_10731] & 511u), float((_1990._m0[_10731] >> uint(9)) & 511u), float((_1990._m0[_10731] >> uint(18)) & 511u)) * exp2(float(int(_1990._m0[_10731] >> uint(27)) - 24))) * _10696);
                }
                else
                {
                    _14748 = _13681;
                    _14745 = _13678;
                }
                float2 _14750;
                float3 _14752;
                float3 _14754;
                if ((_10864 & 4) != 0)
                {
                    float2 _10760 = float2(as_type<half2>(_1990._m0[(5 * _10607) + _10671]));
                    int _10768 = (4 * _10607) + _10671;
                    int _10782 = (6 * _10607) + _10671;
                    _14754 = _13690 + ((float3(float(_1990._m0[_10782] & 511u), float((_1990._m0[_10782] >> uint(9)) & 511u), float((_1990._m0[_10782] >> uint(18)) & 511u)) * exp2(float(int(_1990._m0[_10782] >> uint(27)) - 24))) * (_10696 * _10760.y));
                    _14752 = _13685 + ((float3(float(_1990._m0[_10768] & 511u), float((_1990._m0[_10768] >> uint(9)) & 511u), float((_1990._m0[_10768] >> uint(18)) & 511u)) * exp2(float(int(_1990._m0[_10768] >> uint(27)) - 24))) * (_10696 * _10760.x));
                    _14750 = _13683 + (_10760 * _10696);
                }
                else
                {
                    _14754 = _13690;
                    _14752 = _13685;
                    _14750 = _13683;
                }
                _14753 = _14754;
                _14751 = _14752;
                _14749 = _14750;
                _14746 = _14748;
                _14743 = _14745;
                _14739 = _14742;
                _14734 = _13675 + (_10696 * float(_1990._m0[_10671] & 255u));
                _14729 = _13674 + _10696;
            }
            if (_13674 < 9.9999997473787516355514526367188e-05)
            {
                _13766 = 1.0;
                _13756 = float3(0.0, 1.0, 0.0);
                _13747 = float3(0.0);
                _13738 = 1.0;
                _13730 = float3(0.0);
                _13723 = float3(0.0);
                _13716 = float2(0.0);
                _13715 = false;
                break;
            }
            float3 _13765;
            if (dot(_13676, _13676) > 9.9999999392252902907785028219223e-09)
            {
                _13765 = fast::normalize(_13676);
            }
            else
            {
                _13765 = float3(0.0, 1.0, 0.0);
            }
            float3 _13686;
            if (_13683.x > 9.9999997473787516355514526367188e-06)
            {
                _13686 = _13685 / float3(_13683.x);
            }
            else
            {
                _13686 = float3(0.0);
            }
            float3 _13691;
            if (_13683.y > 9.9999997473787516355514526367188e-06)
            {
                _13691 = _13690 / float3(_13683.y);
            }
            else
            {
                _13691 = float3(0.0);
            }
            _13766 = _13675 / (255.0 * _13674);
            _13756 = _13765;
            _13747 = _13678 / float3(_13674);
            _13738 = _13681 / _13674;
            _13730 = _13686;
            _13723 = _13691;
            _13716 = _13683 / float2(_13674);
            _13715 = true;
            break;
        } while(false);
        float3 _14152;
        if (_13715)
        {
            float2 _13896;
            float3 _13897;
            do
            {
                bool _10992 = _13483 <= 0.0;
                bool _11000;
                if (!_10992)
                {
                    _11000 = dot(_13823, _13823) < 9.9999999747524270787835121154785e-07;
                }
                else
                {
                    _11000 = _10992;
                }
                bool _11007;
                if (!_11000)
                {
                    _11007 = (int(_615._m35.w + 0.5) & 4) == 0;
                }
                else
                {
                    _11007 = _11000;
                }
                if (_11007)
                {
                    _13897 = _13730;
                    _13896 = _13716;
                    break;
                }
                int _11012 = int(_10595);
                int _11015 = int(_615._m35.y);
                int _11018 = _11012 * _11015;
                int2 _11048 = clamp(int2(floor(((float2(int2(gl_FragCoord.xy)) / float2(float(1 << int(_615._m35.z)))) + (float2(_13823.x, -_13823.y) * 10.0)) + float2(0.5))), int2(0), int2(_11012 - 1, _11015 - 1));
                int _11055 = (_11048.y * _11012) + _11048.x;
                float _11061 = length(_4132);
                if (abs(as_type<float>(_1990._m0[_11055] & 4294967040u) - _11061) > ((0.02999999932944774627685546875 * _11061) + 0.0500000007450580596923828125))
                {
                    _13897 = _13730;
                    _13896 = _13716;
                    break;
                }
                float2 _11083 = float2(as_type<half2>(_1990._m0[(5 * _11018) + _11055]));
                float _11085 = _11083.x;
                if (_11085 <= 0.00999999977648258209228515625)
                {
                    _13897 = _13730;
                    _13896 = _13716;
                    break;
                }
                int _11092 = (4 * _11018) + _11055;
                float2 _13029 = _13716;
                _13029.x = _11085;
                _13897 = float3(float(_1990._m0[_11092] & 511u), float((_1990._m0[_11092] >> uint(9)) & 511u), float((_1990._m0[_11092] >> uint(18)) & 511u)) * exp2(float(int(_1990._m0[_11092] >> uint(27)) - 24));
                _13896 = _13029;
                break;
            } while(false);
            bool _11145;
            int _11182;
            float3 _13901;
            do
            {
                _11182 = int(_615._m35.w + 0.5);
                _11145 = (_11182 & 1) != 0;
                float3 _13900;
                if (_11145)
                {
                    _13900 = fast::max(float3(_13766), ((((((_4398 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _13766) + ((_4398 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _13766) + ((_4398 * 2.755199909210205078125) + float3(0.69029998779296875))) * _13766);
                }
                else
                {
                    _13900 = float3(1.0);
                }
                float3 _11156 = _13632 * _13900;
                if ((_11182 & 2) == 0)
                {
                    _13901 = _11156;
                    break;
                }
                _13901 = mix(_11156, _13747 + (_11156 * _13738), float3(_615._m36.y));
                break;
            } while(false);
            float3 _13961;
            do
            {
                float3 _13960;
                if (_11145)
                {
                    float _11236 = sqrt(fast::clamp(1.0 - _13766, 0.0, 1.0));
                    _13960 = _13641 * smoothstep((_11236 - 0.20000000298023223876953125) - _13542, _11236, dot(_13756, reflect(-_4133, _13555)));
                }
                else
                {
                    _13960 = _13641;
                }
                if ((_11182 & 4) == 0)
                {
                    _13961 = _13960;
                    break;
                }
                float _11258 = fast::max(_615._m36.w, 0.00999999977648258209228515625);
                float _11263 = fast::clamp(_13542 / (0.5 * _11258), 0.0, 1.0);
                _13961 = mix(_13960, mix(_13897, _13723, float3(_11263)), float3(fast::clamp((mix(_13896.x, _13896.y, _11263) * (1.0 - smoothstep(0.60000002384185791015625 * _11258, _11258, _13542))) * _615._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _14152 = _4628 + (((_4617 * (_13901 - _13632)) + (_4612 * (_13961 - _13641))) * _13656);
        }
        else
        {
            _14152 = _4628;
        }
        float3 _14347;
        if (_615._m13.w > 0.5)
        {
            float2 _11328 = fast::clamp(floor(gl_FragCoord.xy * _615._m12.xy), float2(0.0), _615._m13.xy - float2(1.0));
            uint _11356 = uint((((fast::clamp(floor((log2(fast::max(dot(_615._m11.xyz, in.m_2958) + _615._m11.w, 9.9999999747524270787835121154785e-07)) * _615._m12.z) + _615._m12.w), 0.0, _615._m13.z - 1.0) * _615._m13.y) + _11328.y) * _615._m13.x) + _11328.x);
            uint _11358 = _11356 >> uint(2);
            uint _11360 = _11356 & 3u;
            uint _11364 = _3742._m0[_11358][_11360] & 65535u;
            uint _11366 = _3742._m0[_11358][_11360] >> uint(16);
            float3 _14151;
            _14151 = _14152;
            float3 _4785;
            spvUnsafeArray<float2, 3> _11930;
            spvUnsafeArray<float2, 3> _11931;
            spvUnsafeArray<float2, 3> _12293;
            spvUnsafeArray<float2, 3> _12294;
            for (uint _13996 = _11364; _13996 < (_11364 + _11366); _14151 = _4785, _13996++)
            {
                uint _11372 = _13996 / 3u;
                uint _11385 = (_3763._m0[_11372 >> uint(2)][_11372 & 3u] >> ((_13996 - (_11372 * 3u)) * 10u)) & 1023u;
                float3 _11402 = _3608._m0[_11385].xyz - in.m_2958;
                float _11405 = dot(_11402, _11402);
                float _11409 = _11405 * _3608._m0[_11385].w;
                float _11414 = fast::clamp(1.0 - (_11409 * _11409), 0.0, 1.0);
                float3 _11419 = _11402 * rsqrt(fast::max(_11405, 9.9999999392252902907785028219223e-09));
                float _11437 = fast::clamp((dot(-_11419, _3649._m0[_11385].xyz) * _3641._m0[_11385].w) + _3649._m0[_11385].w, 0.0, 1.0);
                float3 _11450 = _3641._m0[_11385].xyz * ((((_11414 * _11414) * _11437) * _11437) / fast::max(_11405, 9.9999997473787516355514526367188e-05));
                float3 _14149;
                if (_4149)
                {
                    float _14033;
                    do
                    {
                        uint _11488 = uint(_615._m21.z);
                        if (_11385 < _11488)
                        {
                            float _11510 = _615._m26[_11385].z * fast::max((_615._m15[_11385] * float4(in.m_2958, 1.0)).w, 0.0);
                            float4 _11534 = _615._m15[_11385] * float4((in.m_2958 + (_4144 * (_11510 * _615._m25.x))) + (_11419 * (_11510 * _615._m25.y)), 1.0);
                            float _11536 = _11534.w;
                            if (_11536 <= 0.0)
                            {
                                _14033 = 1.0;
                                break;
                            }
                            float3 _11545 = _11534.xyz / float3(_11536);
                            float _11547 = _11545.x;
                            bool _11548 = _11547 < 0.0;
                            bool _11555;
                            if (!_11548)
                            {
                                _11555 = _11547 > 1.0;
                            }
                            else
                            {
                                _11555 = _11548;
                            }
                            bool _11562;
                            if (!_11555)
                            {
                                _11562 = _11545.y < 0.0;
                            }
                            else
                            {
                                _11562 = _11555;
                            }
                            bool _11569;
                            if (!_11562)
                            {
                                _11569 = _11545.y > 1.0;
                            }
                            else
                            {
                                _11569 = _11562;
                            }
                            bool _11576;
                            if (!_11569)
                            {
                                _11576 = _11545.z > 1.0;
                            }
                            else
                            {
                                _11576 = _11569;
                            }
                            if (_11576)
                            {
                                _14033 = 1.0;
                                break;
                            }
                            float _11582 = _11545.z;
                            float2 _11755 = _615._m26[_11385].xy + (_11545.xy * _615._m23.zw);
                            float2 _11768 = _615._m22.xy * 0.5;
                            float4 _11781 = float4(_615._m26[_11385].xy + _11768, (_615._m26[_11385].xy + _615._m23.zw) - _11768);
                            float _14031;
                            do
                            {
                                int _11798 = int(_615._m25.z);
                                if (_11798 > 0)
                                {
                                    float2 _11832 = _615._m22.xy * _615._m25.w;
                                    float _11834 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11842 = 1.0 / float(_11798);
                                    float _14029;
                                    float _14030;
                                    float2 _14032;
                                    _14032 = float2(cos(_11834), sin(_11834));
                                    _14030 = 0.0;
                                    _14029 = 0.0;
                                    for (int _14028 = 0; _14028 < _11798; )
                                    {
                                        float _11853 = (float(_14028) + 0.5) * _11842;
                                        float2 _11857 = _14032 * sqrt(_11853);
                                        float _11860 = 1.0 - (0.5 * _11853);
                                        _14032 = float2((_14032.x * (-0.7373688220977783203125)) - (_14032.y * 0.675490319728851318359375), (_14032.x * 0.675490319728851318359375) + (_14032.y * (-0.7373688220977783203125)));
                                        _14030 += _11860;
                                        _14029 += (_11860 * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_11755 + (_11857 * _11832), _11781.xy, _11781.zw), _11582).xy, _11582));
                                        _14028++;
                                        continue;
                                    }
                                    _14031 = _14029 / _14030;
                                    break;
                                }
                                float _14027;
                                do
                                {
                                    int _11946 = int(_615._m22.z);
                                    if (_11946 <= 0)
                                    {
                                        float2 _11956 = fast::clamp(_11755, _11781.xy, _11781.zw);
                                        _14027 = spvDepthCast(_633).sample_compare(_633Smplr, float3(_11956, _11582).xy, _11582);
                                        break;
                                    }
                                    float2 _11969 = (_11755 / _615._m22.xy) + float2(0.5);
                                    float2 _11970 = floor(_11969);
                                    float2 _11975 = _11969 - _11970;
                                    float2 _11978 = _11970 - float2(0.5);
                                    bool _11982 = _11946 == 1;
                                    if (_11982)
                                    {
                                        float2 _11985 = _11975 * 2.0;
                                        _11930[0] = float2(3.0) - _11985;
                                        _11930[1] = float2(1.0) + _11985;
                                        _11931[0] = ((float2(2.0) - _11975) / _11930[0]) - float2(1.0);
                                        _11931[1] = (_11975 / _11930[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12012 = _11975 * 3.0;
                                        _11930[0] = float2(4.0) - _12012;
                                        _11930[1] = float2(7.0);
                                        _11930[2] = float2(1.0) + _12012;
                                        _11931[0] = ((float2(3.0) - (_11975 * 2.0)) / _11930[0]) - float2(2.0);
                                        _11931[1] = (float2(3.0) + _11975) / _11930[1];
                                        _11931[2] = (_11975 / _11930[2]) + float2(2.0);
                                    }
                                    int _14858 = _11982 ? 2 : 3;
                                    int _14017;
                                    float _14020;
                                    _14020 = 0.0;
                                    _14017 = 0;
                                    float _14026;
                                    for (; _14017 < _14858; _14020 = _14026, _14017++)
                                    {
                                        _14026 = _14020;
                                        for (int _14023 = 0; _14023 < _14858; )
                                        {
                                            _14026 += ((_11930[_14023].x * _11930[_14017].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_615._m22.xy * (_11978 + float2(_11931[_14023].x, _11931[_14017].y)), _11781.xy, _11781.zw), _11582).xy, _11582));
                                            _14023++;
                                            continue;
                                        }
                                    }
                                    _14027 = _14020 * (_11982 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14031 = _14027;
                                break;
                            } while(false);
                            _14033 = _14031;
                            break;
                        }
                        uint _11594 = _11385 - _11488;
                        if (_11594 >= uint(_615._m21.w))
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float _11615 = _615._m27[_11594].w * length(in.m_2958 - _615._m27[_11594].xyz);
                        float3 _11633 = ((in.m_2958 + (_4144 * (_11615 * _615._m25.x))) + (_11419 * (_11615 * _615._m25.y))) - _615._m27[_11594].xyz;
                        float3 _11635 = abs(_11633);
                        float _11637 = _11635.x;
                        float _11639 = _11635.y;
                        bool _11640 = _11637 >= _11639;
                        bool _11648;
                        if (_11640)
                        {
                            _11648 = _11637 >= _11635.z;
                        }
                        else
                        {
                            _11648 = _11640;
                        }
                        float _13997;
                        int _13999;
                        if (_11648)
                        {
                            _13999 = (_11633.x > 0.0) ? 0 : 1;
                            _13997 = _11637;
                        }
                        else
                        {
                            float _11660 = _11635.z;
                            bool _11661 = _11639 >= _11660;
                            int _14000;
                            if (_11661)
                            {
                                _14000 = (_11633.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14000 = (_11633.z > 0.0) ? 4 : 5;
                            }
                            _13999 = _14000;
                            _13997 = _11661 ? _11639 : _11660;
                        }
                        if (_13997 <= 0.0)
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float2 _11698 = float2(dot(_11633, _1525[_13999]), dot(_11633, _1534[_13999])) / float2(_13997 * _615._m24.z);
                        float _11705 = _615._m28[_11594].z + (_615._m28[_11594].w / _13997);
                        if (_11705 > 1.0)
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float2 _11723 = _615._m28[_11594].xy + (float2(float(spvSMod(_13999, 3)), float(_13999 / 3)) * _615._m24.xy);
                        float2 _12118 = _11723 + (float2(0.5 + (0.5 * _11698.x), 0.5 - (0.5 * _11698.y)) * _615._m24.xy);
                        float2 _12131 = _615._m22.xy * 0.5;
                        float4 _12144 = float4(_11723 + _12131, (_11723 + _615._m24.xy) - _12131);
                        float _14015;
                        do
                        {
                            int _12161 = int(_615._m25.z);
                            if (_12161 > 0)
                            {
                                float2 _12195 = _615._m22.xy * _615._m25.w;
                                float _12197 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _615._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12205 = 1.0 / float(_12161);
                                float _14013;
                                float _14014;
                                float2 _14016;
                                _14016 = float2(cos(_12197), sin(_12197));
                                _14014 = 0.0;
                                _14013 = 0.0;
                                for (int _14012 = 0; _14012 < _12161; )
                                {
                                    float _12216 = (float(_14012) + 0.5) * _12205;
                                    float2 _12220 = _14016 * sqrt(_12216);
                                    float _12223 = 1.0 - (0.5 * _12216);
                                    _14016 = float2((_14016.x * (-0.7373688220977783203125)) - (_14016.y * 0.675490319728851318359375), (_14016.x * 0.675490319728851318359375) + (_14016.y * (-0.7373688220977783203125)));
                                    _14014 += _12223;
                                    _14013 += (_12223 * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_12118 + (_12220 * _12195), _12144.xy, _12144.zw), _11705).xy, _11705));
                                    _14012++;
                                    continue;
                                }
                                _14015 = _14013 / _14014;
                                break;
                            }
                            float _14011;
                            do
                            {
                                int _12309 = int(_615._m22.z);
                                if (_12309 <= 0)
                                {
                                    _14011 = spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_12118, _12144.xy, _12144.zw), _11705).xy, _11705);
                                    break;
                                }
                                float2 _12332 = (_12118 / _615._m22.xy) + float2(0.5);
                                float2 _12333 = floor(_12332);
                                float2 _12338 = _12332 - _12333;
                                float2 _12341 = _12333 - float2(0.5);
                                bool _12345 = _12309 == 1;
                                if (_12345)
                                {
                                    float2 _12348 = _12338 * 2.0;
                                    _12293[0] = float2(3.0) - _12348;
                                    _12293[1] = float2(1.0) + _12348;
                                    _12294[0] = ((float2(2.0) - _12338) / _12293[0]) - float2(1.0);
                                    _12294[1] = (_12338 / _12293[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12375 = _12338 * 3.0;
                                    _12293[0] = float2(4.0) - _12375;
                                    _12293[1] = float2(7.0);
                                    _12293[2] = float2(1.0) + _12375;
                                    _12294[0] = ((float2(3.0) - (_12338 * 2.0)) / _12293[0]) - float2(2.0);
                                    _12294[1] = (float2(3.0) + _12338) / _12293[1];
                                    _12294[2] = (_12338 / _12293[2]) + float2(2.0);
                                }
                                int _14861 = _12345 ? 2 : 3;
                                int _14001;
                                float _14004;
                                _14004 = 0.0;
                                _14001 = 0;
                                float _14010;
                                for (; _14001 < _14861; _14004 = _14010, _14001++)
                                {
                                    _14010 = _14004;
                                    for (int _14007 = 0; _14007 < _14861; )
                                    {
                                        _14010 += ((_12293[_14007].x * _12293[_14001].y) * spvDepthCast(_633).sample_compare(_633Smplr, float3(fast::clamp(_615._m22.xy * (_12341 + float2(_12294[_14007].x, _12294[_14001].y)), _12144.xy, _12144.zw), _11705).xy, _11705));
                                        _14007++;
                                        continue;
                                    }
                                }
                                _14011 = _14004 * (_12345 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14015 = _14011;
                            break;
                        } while(false);
                        _14033 = _14015;
                        break;
                    } while(false);
                    _14149 = _11450 * _14033;
                }
                else
                {
                    _14149 = _11450;
                }
                float3 _4737 = fast::normalize(_11419 + _4133);
                float _4742 = fast::clamp(dot(_13254, _11419), 0.0, 1.0);
                float _4747 = fast::clamp(dot(_13254, _4737), 0.0, 1.0);
                float3 _12480 = _4404 + (_9739 * powr(1.0 - fast::clamp(dot(_4133, _4737), 0.0, 1.0), 5.0));
                float _12494 = ((_4747 * _4747) * _9754) + 1.0;
                _4785 = _14151 + (((((float3(1.0) - _12480) * _4398) + ((_12480 * ((_9749 / ((3.1415927410125732421875 * _12494) * _12494)) * (0.5 / fast::max((_4742 * _9780) + (_13560 * sqrt(((_4742 * _4742) * _9776) + _9749)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4742) * _14149);
            }
            _14347 = _14151;
        }
        else
        {
            _14347 = _14152;
        }
        _14348 = _13540;
        _14343 = _14347;
    }
    float _4811 = -length(_4132);
    float _14414;
    if (_615._m9.w != 0.0)
    {
        float _4835 = _615._m9.w * (in.m_2958 - _615._m6.xyz).y;
        float _14411;
        if (abs(_4835) < 9.9999997473787516355514526367188e-05)
        {
            _14411 = 1.0 - (0.5 * _4835);
        }
        else
        {
            _14411 = (1.0 - exp(fast::min(-_4835, 60.0))) / _4835;
        }
        _14414 = 1.0 - exp((_4811 * (_615._m7.w * exp(fast::min((-_615._m9.w) * (_615._m6.y - _615._m6.w), 30.0)))) * _14411);
    }
    else
    {
        _14414 = 1.0 - exp(_4811 * _615._m7.w);
    }
    float3 _4886 = mix(mix(_14343, _14348, float3(_4095._m1.y)), _615._m7.xyz, float3(_14414));
    float3 _14415;
    if (_615._m33.w > 0.5)
    {
        _14415 = _4886 / (float3(1.0) + _4886);
    }
    else
    {
        _14415 = _4886;
    }
    out.m_4898 = float4(_14415, in.m_3990.w);
    float2 _14551;
    do
    {
        if (in.m_4908.w <= 0.0)
        {
            _14551 = float2(0.0);
            break;
        }
        _14551 = ((in.m_4908.xy / float2(in.m_4908.w)) - (in.m_4907.xy / float2(in.m_4907.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4906 = _14551;
    return out;
}

