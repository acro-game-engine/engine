// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d82a6e2219110e7b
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

struct _254
{
    float4 _m0[1];
};

struct _571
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
    float4x4 _m35;
    float4 _m36;
    float4 _m37;
};

struct _1685
{
    uint _m0[1];
};

struct _2168
{
    float _m0[1];
};

struct _2879
{
    float4 _m0[1024];
};

struct _2912
{
    float4 _m0[1024];
};

struct _2920
{
    float4 _m0[1024];
};

struct _3014
{
    uint4 _m0[1024];
};

struct _3035
{
    uint4 _m0[1024];
};

struct _3267
{
    float4 _m0;
};

struct _3367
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

constant spvUnsafeArray<float3, 4> _1167 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1483 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1492 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2716 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4090 [[color(0)]];
    float2 m_4098 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2368 [[user(locn0)]];
    float3 m_2359 [[user(locn1)]];
    float2 m_3248 [[user(locn2)]];
    float4 m_3264 [[user(locn3)]];
    float4 m_3420 [[user(locn5)]];
    float4 m_4099 [[user(locn6)]];
    float4 m_4100 [[user(locn7)]];
    float4 m_3305 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3367& _3369 [[buffer(2)]], constant _2879& _2881 [[buffer(3)]], constant _2912& _2914 [[buffer(4)]], constant _2920& _2922 [[buffer(5)]], constant _3014& _3016 [[buffer(6)]], constant _3035& _3037 [[buffer(7)]], constant _571& _573 [[buffer(15)]], constant _3267& _3269 [[buffer(16)]], const device _254& _256 [[buffer(20)]], const device _1685& _1687 [[buffer(22)]], const device _2168& _2170 [[buffer(23)]], texture2d<float> _591 [[texture(0)]], texture2d<float> _451 [[texture(1)]], texture2d<float> _338 [[texture(2)]], texture2d<float> _472 [[texture(3)]], texture2d<float> _3199 [[texture(4)]], texture2d<float> _354 [[texture(5)]], texture2d<float> _2655 [[texture(6)]], texture2d<float> _2760 [[texture(7)]], sampler _591Smplr [[sampler(0)]], sampler _340 [[sampler(1)]], sampler _2762 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _4223 = int(_256._m0[0].x + 0.5);
    int _4227 = int(_256._m0[0].y + 0.5);
    float2 _4235 = (in.m_3248 * _256._m0[0].z) + float2(_256._m0[0].w);
    float4 _4187 = _338.sample(_340, _4235, level(0.0));
    float4 _10814;
    if (_4223 > 4)
    {
        _10814 = _354.sample(_340, _4235, level(0.0));
    }
    else
    {
        _10814 = float4(0.0);
    }
    float4 _4188 = _10814;
    float2 _4257 = (in.m_3248 - float2(0.5)) * _256._m0[1].xy;
    float2 _4259 = dfdx(_4257);
    float2 _4261 = dfdy(_4257);
    float3 _10819;
    float3 _10823;
    float _10826;
    _10826 = 0.0;
    _10823 = float3(0.0);
    _10819 = float3(0.0);
    float3 _11880;
    float3 _11882;
    float _11883;
    for (int _10815 = 0; _10815 < 8; _10826 = _11883, _10823 = _11882, _10819 = _11880, _10815++)
    {
        if (_10815 >= _4223)
        {
            break;
        }
        float _10816;
        if (_10815 < 4)
        {
            _10816 = _4187[_10815];
        }
        else
        {
            _10816 = _4188[_10815 - 4];
        }
        if (_10816 < 0.001953125)
        {
            _11883 = _10826;
            _11882 = _10823;
            _11880 = _10819;
            continue;
        }
        int _4291 = 3 + (_10815 / 4);
        int _4293 = spvSMod(_10815, 4);
        float2 _4301 = _4259 * ((device float*)&_256._m0[_4291])[_4293];
        float2 _4304 = _4261 * ((device float*)&_256._m0[_4291])[_4293];
        float _4407 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_4301, _4301), dot(_4304, _4304)) * _256._m0[2].w) * _256._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_256._m0[2].w) - 2.0, 0.0));
        float _4420 = float(_10815);
        float _4435 = (0.5 * exp2(ceil(_4407))) / _256._m0[2].w;
        float2 _4449 = (float2(mod(_4420, _256._m0[2].y), floor(_4420 / _256._m0[2].y)) + fast::clamp(fract(_4257 * ((device float*)&_256._m0[_4291])[_4293]), float2(_4435), float2(1.0 - _4435))) / _256._m0[2].yz;
        float3 _10820;
        if (((_4227 >> _10815) & 1) != 0)
        {
            float3 _4338 = (_472.sample(_340, _4449, level(_4407)).xyz * 2.0) - float3(1.0);
            float2 _4343 = _4338.xy * _256._m0[1].z;
            float3 _10509 = _4338;
            _10509.x = _4343.x;
            _10509.y = _4343.y;
            _10820 = _10509;
        }
        else
        {
            _10820 = float3(0.0, 0.0, 1.0);
        }
        _11883 = _10826 + _10816;
        _11882 = _10823 + (_10820 * _10816);
        _11880 = _10819 + (_451.sample(_340, _4449, level(_4407)).xyz * _10816);
    }
    bool _4362 = _10826 > 0.0;
    float _10830;
    if (_4362)
    {
        _10830 = 1.0 / _10826;
    }
    else
    {
        _10830 = 0.0;
    }
    float3 _10836;
    if (_4362)
    {
        _10836 = _10823 * _10830;
    }
    else
    {
        _10836 = float3(0.0, 0.0, 1.0);
    }
    float3 _3279 = in.m_3264.xyz * fast::max(_10819 * _10830, float3(0.0));
    if (_3269._m0.y > 0.5)
    {
        if (1.0 < _3269._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _3303 = fast::normalize(in.m_2359);
    float3 _3314 = in.m_3305.xyz - (_3303 * dot(_3303, in.m_3305.xyz));
    bool _3319 = dot(_3314, _3314) > 9.9999999600419720025001879548654e-13;
    bool _3326;
    if (_3319)
    {
        _3326 = dot(_10836, _10836) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _3326 = _3319;
    }
    float3 _10839;
    if (_3326)
    {
        float3 _3330 = fast::normalize(_3314);
        float3 _3342 = fast::normalize(_10836);
        _10839 = fast::normalize(((_3330 * _3342.x) + ((cross(_3303, _3330) * ((in.m_3305.w < 0.0) ? (-1.0) : 1.0)) * _3342.y)) + (_3303 * _3342.z));
    }
    else
    {
        _10839 = _3303;
    }
    float3 _10872;
    float3 _10875;
    float _11094;
    float _11158;
    float _11218;
    do
    {
        if (((_573._m36.x + _573._m36.y) + _573._m36.z) <= 0.0)
        {
            _11218 = 0.0;
            _11158 = 0.0;
            _11094 = 0.0;
            _10875 = _3279;
            _10872 = _10839;
            break;
        }
        float3 _4496 = _3303 * (gl_FrontFacing ? 1.0 : (-1.0));
        float _10844;
        do
        {
            if (_573._m37.x < 0.5)
            {
                _10844 = 1.0;
                break;
            }
            float4 _4674 = _573._m35 * float4(in.m_2368 + (_4496 * 0.039999999105930328369140625), 1.0);
            float _4676 = _4674.x;
            bool _4677 = _4676 <= 0.0;
            bool _4684;
            if (!_4677)
            {
                _4684 = _4674.y <= 0.0;
            }
            else
            {
                _4684 = _4677;
            }
            bool _4691;
            if (!_4684)
            {
                _4691 = _4676 >= 1.0;
            }
            else
            {
                _4691 = _4684;
            }
            bool _4698;
            if (!_4691)
            {
                _4698 = _4674.y >= 1.0;
            }
            else
            {
                _4698 = _4691;
            }
            if (_4698)
            {
                _10844 = 1.0;
                break;
            }
            float2 _4706 = (_4674.xy * _573._m37.x) - float2(0.5);
            float2 _4708 = floor(_4706);
            float2 _4711 = _4706 - _4708;
            int _4713 = int(_573._m37.x);
            spvUnsafeArray<float, 4> _4654;
            for (int _10843 = 0; _10843 < 4; )
            {
                int2 _4730 = clamp(int2(_4708) + int2(_10843 & 1, _10843 >> 1), int2(0), int2(_4713 - 1));
                _4654[_10843] = float(_4674.z <= (_2170._m0[(_4730.y * _4713) + _4730.x] + _573._m37.w));
                _10843++;
                continue;
            }
            float _4759 = _4711.x;
            _10844 = mix(mix(_4654[0], _4654[1], _4759), mix(_4654[2], _4654[3], _4759), _4711.y);
            break;
        } while(false);
        if (_10844 <= 0.0)
        {
            _11218 = 0.0;
            _11158 = 0.0;
            _11094 = 0.0;
            _10875 = _3279;
            _10872 = _10839;
            break;
        }
        float _4505 = _4496.y;
        float2 _4509 = in.m_2368.xz * 1.2999999523162841796875;
        float2 _4783 = floor(_4509);
        float2 _4786 = _4509 - _4783;
        float2 _4794 = (_4786 * _4786) * (float2(3.0) - (_4786 * 2.0));
        uint2 _4823 = uint2(int2(floor(_4783)) + int2(32768));
        uint _4832 = ((_4823.x * 1597334677u) ^ (_4823.y * 3812015801u)) * 1597334677u;
        uint2 _4849 = uint2(int2(floor(_4783 + float2(1.0, 0.0))) + int2(32768));
        uint _4858 = ((_4849.x * 1597334677u) ^ (_4849.y * 3812015801u)) * 1597334677u;
        float _4801 = _4794.x;
        uint2 _4875 = uint2(int2(floor(_4783 + float2(0.0, 1.0))) + int2(32768));
        uint _4884 = ((_4875.x * 1597334677u) ^ (_4875.y * 3812015801u)) * 1597334677u;
        uint2 _4901 = uint2(int2(floor(_4783 + float2(1.0))) + int2(32768));
        uint _4910 = ((_4901.x * 1597334677u) ^ (_4901.y * 3812015801u)) * 1597334677u;
        float2 _4513 = in.m_2368.xz * 6.099999904632568359375;
        float2 _4929 = floor(_4513);
        float2 _4932 = _4513 - _4929;
        float2 _4940 = (_4932 * _4932) * (float2(3.0) - (_4932 * 2.0));
        uint2 _4969 = uint2(int2(floor(_4929)) + int2(32768));
        uint _4978 = ((_4969.x * 1597334677u) ^ (_4969.y * 3812015801u)) * 1597334677u;
        uint2 _4995 = uint2(int2(floor(_4929 + float2(1.0, 0.0))) + int2(32768));
        uint _5004 = ((_4995.x * 1597334677u) ^ (_4995.y * 3812015801u)) * 1597334677u;
        float _4947 = _4940.x;
        uint2 _5021 = uint2(int2(floor(_4929 + float2(0.0, 1.0))) + int2(32768));
        uint _5030 = ((_5021.x * 1597334677u) ^ (_5021.y * 3812015801u)) * 1597334677u;
        uint2 _5047 = uint2(int2(floor(_4929 + float2(1.0))) + int2(32768));
        uint _5056 = ((_5047.x * 1597334677u) ^ (_5047.y * 3812015801u)) * 1597334677u;
        float _4522 = ((mix(mix(float((_4832 ^ (_4832 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4858 ^ (_4858 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4801), mix(float((_4884 ^ (_4884 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4910 ^ (_4910 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4801), _4794.y) * 0.64999997615814208984375) + (mix(mix(float((_4978 ^ (_4978 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5004 ^ (_5004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4947), mix(float((_5030 ^ (_5030 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5056 ^ (_5056 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4947), _4940.y) * 0.3499999940395355224609375)) - 0.5;
        float _4533 = (_573._m36.z * _10844) * smoothstep(0.0, 0.180000007152557373046875, (mix(_4505, _10839.y, 0.3499999940395355224609375) + (_4522 * 0.4000000059604644775390625)) - mix(1.0499999523162841796875, 0.0500000007450580596923828125, _573._m36.z));
        float _4542 = 1.0 - _4533;
        float2 _4545 = in.m_2368.xz * 0.3499999940395355224609375;
        float2 _5075 = floor(_4545);
        float2 _5078 = _4545 - _5075;
        float2 _5086 = (_5078 * _5078) * (float2(3.0) - (_5078 * 2.0));
        uint2 _5115 = uint2(int2(floor(_5075)) + int2(32768));
        uint _5124 = ((_5115.x * 1597334677u) ^ (_5115.y * 3812015801u)) * 1597334677u;
        uint2 _5141 = uint2(int2(floor(_5075 + float2(1.0, 0.0))) + int2(32768));
        uint _5150 = ((_5141.x * 1597334677u) ^ (_5141.y * 3812015801u)) * 1597334677u;
        float _5093 = _5086.x;
        uint2 _5167 = uint2(int2(floor(_5075 + float2(0.0, 1.0))) + int2(32768));
        uint _5176 = ((_5167.x * 1597334677u) ^ (_5167.y * 3812015801u)) * 1597334677u;
        uint2 _5193 = uint2(int2(floor(_5075 + float2(1.0))) + int2(32768));
        uint _5202 = ((_5193.x * 1597334677u) ^ (_5193.y * 3812015801u)) * 1597334677u;
        float2 _4549 = in.m_2368.xz * 1.39999997615814208984375;
        float2 _5221 = floor(_4549);
        float2 _5224 = _4549 - _5221;
        float2 _5232 = (_5224 * _5224) * (float2(3.0) - (_5224 * 2.0));
        uint2 _5261 = uint2(int2(floor(_5221)) + int2(32768));
        uint _5270 = ((_5261.x * 1597334677u) ^ (_5261.y * 3812015801u)) * 1597334677u;
        uint2 _5287 = uint2(int2(floor(_5221 + float2(1.0, 0.0))) + int2(32768));
        uint _5296 = ((_5287.x * 1597334677u) ^ (_5287.y * 3812015801u)) * 1597334677u;
        float _5239 = _5232.x;
        uint2 _5313 = uint2(int2(floor(_5221 + float2(0.0, 1.0))) + int2(32768));
        uint _5322 = ((_5313.x * 1597334677u) ^ (_5313.y * 3812015801u)) * 1597334677u;
        uint2 _5339 = uint2(int2(floor(_5221 + float2(1.0))) + int2(32768));
        uint _5348 = ((_5339.x * 1597334677u) ^ (_5339.y * 3812015801u)) * 1597334677u;
        float _4557 = ((_573._m36.y * 0.85000002384185791015625) - ((mix(mix(float((_5124 ^ (_5124 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5150 ^ (_5150 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5093), mix(float((_5176 ^ (_5176 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5202 ^ (_5202 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5093), _5086.y) * 0.699999988079071044921875) + (mix(mix(float((_5270 ^ (_5270 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5296 ^ (_5296 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5239), mix(float((_5322 ^ (_5322 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5348 ^ (_5348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5239), _5232.y) * 0.300000011920928955078125))) * 8.3333339691162109375;
        float _4566 = ((fast::clamp(_4557, 0.0, 1.0) * smoothstep(0.939999997615814208984375, 0.9900000095367431640625, _4505)) * _10844) * _4542;
        float3 _10860;
        if (_4566 > 0.0)
        {
            float2 _10852;
            if (_573._m37.y > 0.0)
            {
                float2 _10851;
                _10851 = float2(0.0);
                for (int _10850 = 0; _10850 < 2; )
                {
                    float _5379 = float(_10850);
                    float2 _5384 = (in.m_2368.xz * 2.5) + (float2(0.37000000476837158203125, 0.709999978542327880859375) * _5379);
                    float2 _5386 = floor(_5384);
                    uint2 _5471 = uint2(int2(floor((_5386 + float2(3.099999904632568359375)) + float2(_5379 * 11.0))) + int2(32768));
                    uint _5480 = ((_5471.x * 1597334677u) ^ (_5471.y * 3812015801u)) * 1597334677u;
                    uint2 _5497 = uint2(int2(floor((_5386 + float2(5.69999980926513671875)) + float2(_5379 * 13.0))) + int2(32768));
                    uint _5506 = ((_5497.x * 1597334677u) ^ (_5497.y * 3812015801u)) * 1597334677u;
                    float2 _5410 = fract(_5384) - ((float2(float((_5480 ^ (_5480 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5506 ^ (_5506 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) * 0.5) + float2(0.25));
                    float _5412 = length(_5410);
                    float _5416 = fast::clamp(1.0 - (_5412 * 2.599999904632568359375), 0.0, 1.0);
                    uint2 _5523 = uint2(int2(floor(_5386 + float2(_5379 * 17.0))) + int2(32768));
                    uint _5532 = ((_5523.x * 1597334677u) ^ (_5523.y * 3812015801u)) * 1597334677u;
                    float _5429 = fract((float((_5532 ^ (_5532 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) + (_573._m36.w * (1.0 + (0.12999999523162841796875 * _5379))));
                    _10851 += (((_5410 / float2(fast::max(_5412, 9.9999997473787516355514526367188e-05))) * ((fast::clamp((0.20000000298023223876953125 + (_573._m37.y * 0.800000011920928955078125)) - _5429, 0.0, 1.0) * _5416) * sin(fast::clamp(((_5429 - 1.0) + _5416) * 9.0, 0.0, 3.0) * 3.1415927410125732421875))) * 0.3499999940395355224609375);
                    _10850++;
                    continue;
                }
                _10852 = _10851 * _573._m37.y;
            }
            else
            {
                _10852 = float2(0.0);
            }
            _10860 = fast::normalize(mix(_10839, fast::normalize(_4496 + float3(_10852.x, 0.0, _10852.y)), float3(_4566)));
        }
        else
        {
            _10860 = _10839;
        }
        float3 _10873;
        float3 _10876;
        if (_4533 > 0.0)
        {
            float2 _4611 = _4513 + float2(7.0);
            float2 _5551 = floor(_4611);
            float2 _5554 = _4611 - _5551;
            float2 _5562 = (_5554 * _5554) * (float2(3.0) - (_5554 * 2.0));
            uint2 _5591 = uint2(int2(floor(_5551)) + int2(32768));
            uint _5600 = ((_5591.x * 1597334677u) ^ (_5591.y * 3812015801u)) * 1597334677u;
            uint2 _5617 = uint2(int2(floor(_5551 + float2(1.0, 0.0))) + int2(32768));
            uint _5626 = ((_5617.x * 1597334677u) ^ (_5617.y * 3812015801u)) * 1597334677u;
            float _5569 = _5562.x;
            uint2 _5643 = uint2(int2(floor(_5551 + float2(0.0, 1.0))) + int2(32768));
            uint _5652 = ((_5643.x * 1597334677u) ^ (_5643.y * 3812015801u)) * 1597334677u;
            uint2 _5669 = uint2(int2(floor(_5551 + float2(1.0))) + int2(32768));
            uint _5678 = ((_5669.x * 1597334677u) ^ (_5669.y * 3812015801u)) * 1597334677u;
            float3 _10861;
            if (_573._m37.z > 0.0)
            {
                _10861 = float3(_573._m37.z) * float3(1.0, 0.949999988079071044921875, 0.89999997615814208984375);
            }
            else
            {
                _10861 = float3(0.86000001430511474609375, 0.87999999523162841796875, 0.920000016689300537109375);
            }
            _10876 = mix(_3279, _10861, float3(_4533));
            _10873 = fast::normalize(mix(_10860, fast::normalize(float3(0.0, 1.0, 0.0) + (float3(_4522, 0.0, mix(mix(float((_5600 ^ (_5600 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5626 ^ (_5626 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5569), mix(float((_5652 ^ (_5652 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5678 ^ (_5678 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5569), _5562.y) - 0.5) * 0.25)), float3(_4533 * 0.85000002384185791015625)));
        }
        else
        {
            _10876 = _3279;
            _10873 = _10860;
        }
        _11218 = _4566;
        _11158 = _4533;
        _11094 = fast::max(((_573._m36.x * _10844) * mix(0.550000011920928955078125, 1.0, fast::clamp(_4505, 0.0, 1.0))) * _4542, _4566);
        _10875 = _10876;
        _10872 = _10873;
        break;
    } while(false);
    bool _3372 = _3369._m5.w > 0.5;
    float _10877;
    if (_3372)
    {
        _10877 = fast::clamp(_3369._m1.z, 0.0, 1.0);
    }
    else
    {
        _10877 = 0.0;
    }
    bool _3388;
    if (_3372)
    {
        _3388 = !gl_FrontFacing;
    }
    else
    {
        _3388 = _3372;
    }
    float3 _10989;
    if (_3388 && (_10877 <= 0.0))
    {
        _10989 = -_10872;
    }
    else
    {
        _10989 = _10872;
    }
    float3 _3400 = fast::normalize(_573._m4.xyz);
    float3 _3406 = _573._m6.xyz - in.m_2368;
    float3 _3407 = fast::normalize(_3406);
    float3 _3412 = fast::normalize(_3400 + _3407);
    float3 _3418 = _3303 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3423 = in.m_3420.x > 0.5;
    float3 _11088;
    float _11300;
    if ((_573._m5.w > 0.5) && _3423)
    {
        float _5723;
        float _10957;
        float3 _10958;
        do
        {
            int _5715 = int(_573._m21.x);
            _5723 = dot(_573._m20.xyz, in.m_2368) + _573._m20.w;
            int _10880;
            _10880 = 0;
            for (;;)
            {
                bool _5729 = _10880 < (_5715 - 1);
                bool _5737;
                if (_5729)
                {
                    _5737 = _5723 > _573._m16[_10880];
                }
                else
                {
                    _5737 = _5729;
                }
                if (_5737)
                {
                    _10880++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5723 > _573._m16[_10880])
            {
                _10958 = float3(1.0);
                _10957 = 1.0;
                break;
            }
            float _5858;
            bool _5859;
            float _5755 = dot(_3418, _3400);
            float _5761 = sqrt(fast::max(1.0 - (_5755 * _5755), 0.0));
            float _10882;
            do
            {
                _5858 = _573._m25.z;
                _5859 = _5858 <= 0.0;
                if (_5859)
                {
                    _10882 = _573._m22.z;
                    break;
                }
                _10882 = fast::max(_573._m25.w * (length(float3(_573._m14[_10880][0].x, _573._m14[_10880][1].x, _573._m14[_10880][2].x)) / length(float3(_573._m14[0][0].x, _573._m14[0][1].x, _573._m14[0][2].x))), fast::min(_573._m25.w, 1.0));
                break;
            } while(false);
            float _10900;
            do
            {
                float4 _5916 = _573._m14[_10880] * float4(in.m_2368 + (_3418 * (_573._m18[_10880] * (1.0 + (_10882 * _5761)))), 1.0);
                float _5919 = _5916.x;
                bool _5920 = _5919 < 0.0;
                bool _5927;
                if (!_5920)
                {
                    _5927 = _5919 > 1.0;
                }
                else
                {
                    _5927 = _5920;
                }
                bool _5934;
                if (!_5927)
                {
                    _5934 = _5916.y < 0.0;
                }
                else
                {
                    _5934 = _5927;
                }
                bool _5941;
                if (!_5934)
                {
                    _5941 = _5916.y > 1.0;
                }
                else
                {
                    _5941 = _5934;
                }
                if (_5941)
                {
                    _10900 = 1.0;
                    break;
                }
                float2 _5954 = float2(float(_10880 & 1), float(_10880 >> 1)) * _573._m23.xy;
                float _5961 = fast::min(_5916.z, 1.0) - _573._m19[_10880];
                float2 _5984 = _5954 + (_5916.xy * _573._m23.xy);
                float2 _5997 = _573._m22.xy * 0.5;
                float4 _6010 = float4(_5954 + _5997, (_5954 + _573._m23.xy) - _5997);
                float _10898;
                do
                {
                    int _6027 = int(_5858);
                    if (_6027 > 0)
                    {
                        float2 _6061 = _573._m22.xy * _10882;
                        float _6063 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6071 = 1.0 / float(_6027);
                        float _10896;
                        float _10897;
                        float2 _10899;
                        _10899 = float2(cos(_6063), sin(_6063));
                        _10897 = 0.0;
                        _10896 = 0.0;
                        for (int _10895 = 0; _10895 < _6027; )
                        {
                            float _6082 = (float(_10895) + 0.5) * _6071;
                            float _6089 = 1.0 - (0.5 * _6082);
                            float2 _6099 = fast::clamp(_5984 + ((_10899 * sqrt(_6082)) * _6061), _6010.xy, _6010.zw);
                            _10899 = float2((_10899.x * (-0.7373688220977783203125)) - (_10899.y * 0.675490319728851318359375), (_10899.x * 0.675490319728851318359375) + (_10899.y * (-0.7373688220977783203125)));
                            _10897 += _6089;
                            _10896 += (_6089 * spvDepthCast(_591).sample_compare(_591Smplr, float3(_6099, _5961).xy, _5961));
                            _10895++;
                            continue;
                        }
                        _10898 = _10896 / _10897;
                        break;
                    }
                    float _10894;
                    do
                    {
                        int _6175 = int(_573._m22.z);
                        if (_6175 <= 0)
                        {
                            _10894 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_5984, _6010.xy, _6010.zw), _5961).xy, _5961);
                            break;
                        }
                        float2 _6198 = (_5984 / _573._m22.xy) + float2(0.5);
                        float2 _6199 = floor(_6198);
                        float2 _6204 = _6198 - _6199;
                        float2 _6207 = _6199 - float2(0.5);
                        bool _6211 = _6175 == 1;
                        spvUnsafeArray<float2, 3> _6159;
                        spvUnsafeArray<float2, 3> _6160;
                        if (_6211)
                        {
                            float2 _6214 = _6204 * 2.0;
                            _6159[0] = float2(3.0) - _6214;
                            _6159[1] = float2(1.0) + _6214;
                            _6160[0] = ((float2(2.0) - _6204) / _6159[0]) - float2(1.0);
                            _6160[1] = (_6204 / _6159[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6241 = _6204 * 3.0;
                            _6159[0] = float2(4.0) - _6241;
                            _6159[1] = float2(7.0);
                            _6159[2] = float2(1.0) + _6241;
                            _6160[0] = ((float2(3.0) - (_6204 * 2.0)) / _6159[0]) - float2(2.0);
                            _6160[1] = (float2(3.0) + _6204) / _6159[1];
                            _6160[2] = (_6204 / _6159[2]) + float2(2.0);
                        }
                        int _11956 = _6211 ? 2 : 3;
                        int _10884;
                        float _10887;
                        _10887 = 0.0;
                        _10884 = 0;
                        float _10893;
                        for (; _10884 < _11956; _10887 = _10893, _10884++)
                        {
                            _10893 = _10887;
                            for (int _10890 = 0; _10890 < _11956; )
                            {
                                float2 _6303 = fast::clamp(_573._m22.xy * (_6207 + float2(_6160[_10890].x, _6160[_10884].y)), _6010.xy, _6010.zw);
                                _10893 += ((_6159[_10890].x * _6159[_10884].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(_6303, _5961).xy, _5961));
                                _10890++;
                                continue;
                            }
                        }
                        _10894 = _10887 * (_6211 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _10898 = _10894;
                    break;
                } while(false);
                _10900 = _10898;
                break;
            } while(false);
            float3 _10952;
            float _10955;
            if (_5723 > _573._m17[_10880])
            {
                float _5797 = (_5723 - _573._m17[_10880]) / (_573._m16[_10880] - _573._m17[_10880]);
                int _5799 = _10880 + 1;
                float3 _10953;
                float _10956;
                if (_5799 < _5715)
                {
                    float _10911;
                    do
                    {
                        if (_5859)
                        {
                            _10911 = _573._m22.z;
                            break;
                        }
                        _10911 = fast::max(_573._m25.w * (length(float3(_573._m14[_5799][0].x, _573._m14[_5799][1].x, _573._m14[_5799][2].x)) / length(float3(_573._m14[0][0].x, _573._m14[0][1].x, _573._m14[0][2].x))), fast::min(_573._m25.w, 1.0));
                        break;
                    } while(false);
                    float _10930;
                    do
                    {
                        float4 _6402 = _573._m14[_5799] * float4(in.m_2368 + (_3418 * (_573._m18[_5799] * (1.0 + (_10911 * _5761)))), 1.0);
                        float _6405 = _6402.x;
                        bool _6406 = _6405 < 0.0;
                        bool _6413;
                        if (!_6406)
                        {
                            _6413 = _6405 > 1.0;
                        }
                        else
                        {
                            _6413 = _6406;
                        }
                        bool _6420;
                        if (!_6413)
                        {
                            _6420 = _6402.y < 0.0;
                        }
                        else
                        {
                            _6420 = _6413;
                        }
                        bool _6427;
                        if (!_6420)
                        {
                            _6427 = _6402.y > 1.0;
                        }
                        else
                        {
                            _6427 = _6420;
                        }
                        if (_6427)
                        {
                            _10930 = 1.0;
                            break;
                        }
                        float2 _6440 = float2(float(_5799 & 1), float(_5799 >> 1)) * _573._m23.xy;
                        float _6447 = fast::min(_6402.z, 1.0) - _573._m19[_5799];
                        float2 _6470 = _6440 + (_6402.xy * _573._m23.xy);
                        float2 _6483 = _573._m22.xy * 0.5;
                        float4 _6496 = float4(_6440 + _6483, (_6440 + _573._m23.xy) - _6483);
                        float _10928;
                        do
                        {
                            int _6513 = int(_5858);
                            if (_6513 > 0)
                            {
                                float2 _6547 = _573._m22.xy * _10911;
                                float _6549 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6557 = 1.0 / float(_6513);
                                float _10926;
                                float _10927;
                                float2 _10929;
                                _10929 = float2(cos(_6549), sin(_6549));
                                _10927 = 0.0;
                                _10926 = 0.0;
                                for (int _10925 = 0; _10925 < _6513; )
                                {
                                    float _6568 = (float(_10925) + 0.5) * _6557;
                                    float _6575 = 1.0 - (0.5 * _6568);
                                    float2 _6585 = fast::clamp(_6470 + ((_10929 * sqrt(_6568)) * _6547), _6496.xy, _6496.zw);
                                    _10929 = float2((_10929.x * (-0.7373688220977783203125)) - (_10929.y * 0.675490319728851318359375), (_10929.x * 0.675490319728851318359375) + (_10929.y * (-0.7373688220977783203125)));
                                    _10927 += _6575;
                                    _10926 += (_6575 * spvDepthCast(_591).sample_compare(_591Smplr, float3(_6585, _6447).xy, _6447));
                                    _10925++;
                                    continue;
                                }
                                _10928 = _10926 / _10927;
                                break;
                            }
                            float _10924;
                            do
                            {
                                int _6661 = int(_573._m22.z);
                                if (_6661 <= 0)
                                {
                                    _10924 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_6470, _6496.xy, _6496.zw), _6447).xy, _6447);
                                    break;
                                }
                                float2 _6684 = (_6470 / _573._m22.xy) + float2(0.5);
                                float2 _6685 = floor(_6684);
                                float2 _6690 = _6684 - _6685;
                                float2 _6693 = _6685 - float2(0.5);
                                bool _6697 = _6661 == 1;
                                spvUnsafeArray<float2, 3> _6645;
                                spvUnsafeArray<float2, 3> _6646;
                                if (_6697)
                                {
                                    float2 _6700 = _6690 * 2.0;
                                    _6645[0] = float2(3.0) - _6700;
                                    _6645[1] = float2(1.0) + _6700;
                                    _6646[0] = ((float2(2.0) - _6690) / _6645[0]) - float2(1.0);
                                    _6646[1] = (_6690 / _6645[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6727 = _6690 * 3.0;
                                    _6645[0] = float2(4.0) - _6727;
                                    _6645[1] = float2(7.0);
                                    _6645[2] = float2(1.0) + _6727;
                                    _6646[0] = ((float2(3.0) - (_6690 * 2.0)) / _6645[0]) - float2(2.0);
                                    _6646[1] = (float2(3.0) + _6690) / _6645[1];
                                    _6646[2] = (_6690 / _6645[2]) + float2(2.0);
                                }
                                int _11958 = _6697 ? 2 : 3;
                                int _10914;
                                float _10917;
                                _10917 = 0.0;
                                _10914 = 0;
                                float _10923;
                                for (; _10914 < _11958; _10917 = _10923, _10914++)
                                {
                                    _10923 = _10917;
                                    for (int _10920 = 0; _10920 < _11958; )
                                    {
                                        float2 _6789 = fast::clamp(_573._m22.xy * (_6693 + float2(_6646[_10920].x, _6646[_10914].y)), _6496.xy, _6496.zw);
                                        _10923 += ((_6645[_10920].x * _6645[_10914].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(_6789, _6447).xy, _6447));
                                        _10920++;
                                        continue;
                                    }
                                }
                                _10924 = _10917 * (_6697 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10928 = _10924;
                            break;
                        } while(false);
                        _10930 = _10928;
                        break;
                    } while(false);
                    _10956 = mix(_10900, _10930, _5797);
                    _10953 = mix(_1167[_10880], _1167[_5799], float3(_5797));
                }
                else
                {
                    _10956 = mix(_10900, 1.0, _5797);
                    _10953 = _1167[_10880];
                }
                _10955 = _10956;
                _10952 = _10953;
            }
            else
            {
                _10955 = _10900;
                _10952 = _1167[_10880];
            }
            _10958 = select(float3(1.0), _10952, bool3(_573._m22.w > 0.5));
            _10957 = _10955;
            break;
        } while(false);
        float _11301;
        if (_10957 > 0.0)
        {
            float _11038;
            do
            {
                float _6850 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_10989, _3400));
                if ((_573._m21.y < 0.5) || (_6850 <= 0.0))
                {
                    _11038 = 1.0;
                    break;
                }
                int _6861 = int(_573._m24.w);
                int2 _6864 = int2(gl_FragCoord.xy);
                float2 _6871 = float2(_6864) / float2(float(1 << _6861));
                int2 _6875 = _6864 >> int2(_6861);
                int _6878 = int(_573._m21.y);
                float _6889 = (0.004999999888241291046142578125 * _5723) + 0.001000000047497451305389404296875;
                float _6891 = 0.100000001490116119384765625 * _5723;
                float _11016;
                float _11017;
                float _11018;
                _11018 = 0.0;
                _11017 = 255.0;
                _11016 = 0.0;
                float _11024;
                float _11029;
                float _11033;
                float _11886;
                int _11015 = -1;
                float _11025 = _6891;
                for (; _11015 <= 1; _11018 = _11029, _11017 = _11886, _11016 = _11033, _11015++, _11025 = _11024)
                {
                    _11033 = _11016;
                    _11029 = _11018;
                    _11024 = _11025;
                    _11886 = _11017;
                    float _11887;
                    float _11895;
                    float _11897;
                    float _11898;
                    for (int _11020 = -1; _11020 <= 1; _11033 = _11898, _11029 = _11897, _11024 = _11895, _11020++, _11886 = _11887)
                    {
                        int2 _6906 = _6875 + int2(_11020, _11015);
                        int _6908 = _6906.x;
                        bool _6909 = _6908 < 0;
                        bool _6916;
                        if (!_6909)
                        {
                            _6916 = _6906.y < 0;
                        }
                        else
                        {
                            _6916 = _6909;
                        }
                        bool _6924;
                        if (!_6916)
                        {
                            _6924 = _6908 >= _6878;
                        }
                        else
                        {
                            _6924 = _6916;
                        }
                        if (_6924)
                        {
                            _11898 = _11033;
                            _11897 = _11029;
                            _11895 = _11024;
                            _11887 = _11886;
                            continue;
                        }
                        float2 _6933 = fast::max(float2(1.5) - abs(_6871 - float2(_6906)), float2(0.0));
                        float _6938 = _6933.x * _6933.y;
                        int _6945 = (_6906.y * _6878) + _6908;
                        float _6953 = abs(as_type<float>(_1687._m0[_6945] & 4294967040u) - _5723);
                        bool _6956 = _6953 < _11024;
                        float _11890;
                        if (_6956)
                        {
                            _11890 = float(_1687._m0[_6945] & 255u);
                        }
                        else
                        {
                            _11890 = _11886;
                        }
                        float _11962 = _6956 ? _6953 : _11024;
                        if ((_6938 <= 0.0) || (_6953 > _6889))
                        {
                            _11898 = _11033;
                            _11897 = _11029;
                            _11895 = _11962;
                            _11887 = _11890;
                            continue;
                        }
                        _11898 = _11033 + _6938;
                        _11897 = _11029 + (_6938 * float(_1687._m0[_6945] & 255u));
                        _11895 = _11962;
                        _11887 = _11890;
                    }
                }
                float _11019;
                if (_11016 > 0.0)
                {
                    _11019 = _11018 / (255.0 * _11016);
                }
                else
                {
                    _11019 = _11017 * 0.0039215688593685626983642578125;
                }
                _11038 = mix(1.0, _11019, _6850);
                break;
            } while(false);
            _11301 = _10957 * _11038;
        }
        else
        {
            _11301 = _10957;
        }
        _11300 = _11301;
        _11088 = _10875 * _10958;
    }
    else
    {
        _11300 = 1.0;
        _11088 = _10875;
    }
    float3 _3462 = _573._m5.xyz * _573._m4.w;
    float _3469 = abs(in.m_3305.w);
    float _11391;
    if (_3469 > 0.0)
    {
        _11391 = fast::min(_3469, 1.0);
    }
    else
    {
        _11391 = 1.0;
    }
    float3 _11579;
    float3 _11583;
    if (!_3372)
    {
        float3 _7010 = _11088 * mix(1.0, 0.550000011920928955078125, _11094);
        float _3489 = dot(_10989, _3400);
        float3 _11571;
        if (_573._m29.x > 0.5)
        {
            float _7068 = (_573._m29.z * _10989.x) - (_573._m29.w * _10989.z);
            float _7081 = (_573._m29.w * _10989.x) + (_573._m29.z * _10989.z);
            float _7099 = 1.09254801273345947265625 * _7068;
            spvUnsafeArray<float, 9> _10499 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10989.y, 0.48860299587249755859375 * _7081, 0.48860299587249755859375 * _7068, _7099 * _10989.y, (1.09254801273345947265625 * _10989.y) * _7081, 0.3153919875621795654296875 * (((3.0 * _7081) * _7081) - 1.0), _7099 * _7081, 0.546274006366729736328125 * ((_7068 * _7068) - (_10989.y * _10989.y)) });
            spvUnsafeArray<float, 9> _7013 = _10499;
            float3 _11570;
            _11570 = float3(0.0);
            for (int _11569 = 0; _11569 < 9; )
            {
                _11570 += (_2655.read(uint2((int2(496, 256) + int2(_11569, 0))), 0).xyz * _7013[_11569]);
                _11569++;
                continue;
            }
            _11571 = fast::max(_11570, float3(0.0)) * _573._m29.y;
        }
        else
        {
            _11571 = mix(_573._m9.xyz, _573._m8.xyz, float3((_10989.y * 0.5) + 0.5)) * _573._m8.w;
        }
        float3 _3539 = (_7010 * ((_11571 * _11391) + ((_3462 * fast::max(_3489, 0.0)) * _11300))) + ((_3462 * ((powr(fast::max(dot(_10989, _3412), 0.0), _3369._m1.w) * _3369._m1.z) * step(0.0, _3489))) * _11300);
        float3 _11580;
        if (_573._m13.w > 0.5)
        {
            float2 _7184 = fast::clamp(floor(gl_FragCoord.xy * _573._m12.xy), float2(0.0), _573._m13.xy - float2(1.0));
            uint _7212 = uint((((fast::clamp(floor((log2(fast::max(dot(_573._m11.xyz, in.m_2368) + _573._m11.w, 9.9999999747524270787835121154785e-07)) * _573._m12.z) + _573._m12.w), 0.0, _573._m13.z - 1.0) * _573._m13.y) + _7184.y) * _573._m13.x) + _7184.x);
            uint _7214 = _7212 >> uint(2);
            uint _7216 = _7212 & 3u;
            uint _7220 = _3016._m0[_7214][_7216] & 65535u;
            uint _7222 = _3016._m0[_7214][_7216] >> uint(16);
            float3 _11581;
            _11581 = _3539;
            float3 _3619;
            spvUnsafeArray<float2, 3> _7786;
            spvUnsafeArray<float2, 3> _7787;
            spvUnsafeArray<float2, 3> _8149;
            spvUnsafeArray<float2, 3> _8150;
            for (uint _11578 = _7220; _11578 < (_7220 + _7222); _11581 = _3619, _11578++)
            {
                uint _7228 = _11578 / 3u;
                uint _7241 = (_3037._m0[_7228 >> uint(2)][_7228 & 3u] >> ((_11578 - (_7228 * 3u)) * 10u)) & 1023u;
                float3 _7258 = _2881._m0[_7241].xyz - in.m_2368;
                float _7261 = dot(_7258, _7258);
                float _7265 = _7261 * _2881._m0[_7241].w;
                float _7270 = fast::clamp(1.0 - (_7265 * _7265), 0.0, 1.0);
                float3 _7275 = _7258 * rsqrt(fast::max(_7261, 9.9999999392252902907785028219223e-09));
                float _7293 = fast::clamp((dot(-_7275, _2922._m0[_7241].xyz) * _2914._m0[_7241].w) + _2922._m0[_7241].w, 0.0, 1.0);
                float3 _7306 = _2914._m0[_7241].xyz * ((((_7270 * _7270) * _7293) * _7293) / fast::max(_7261, 9.9999997473787516355514526367188e-05));
                float3 _11837;
                if (_3423)
                {
                    float _11771;
                    do
                    {
                        uint _7344 = uint(_573._m21.z);
                        if (_7241 < _7344)
                        {
                            float _7366 = _573._m26[_7241].z * fast::max((_573._m15[_7241] * float4(in.m_2368, 1.0)).w, 0.0);
                            float4 _7390 = _573._m15[_7241] * float4((in.m_2368 + (_3418 * (_7366 * _573._m25.x))) + (_7275 * (_7366 * _573._m25.y)), 1.0);
                            float _7392 = _7390.w;
                            if (_7392 <= 0.0)
                            {
                                _11771 = 1.0;
                                break;
                            }
                            float3 _7401 = _7390.xyz / float3(_7392);
                            float _7403 = _7401.x;
                            bool _7404 = _7403 < 0.0;
                            bool _7411;
                            if (!_7404)
                            {
                                _7411 = _7403 > 1.0;
                            }
                            else
                            {
                                _7411 = _7404;
                            }
                            bool _7418;
                            if (!_7411)
                            {
                                _7418 = _7401.y < 0.0;
                            }
                            else
                            {
                                _7418 = _7411;
                            }
                            bool _7425;
                            if (!_7418)
                            {
                                _7425 = _7401.y > 1.0;
                            }
                            else
                            {
                                _7425 = _7418;
                            }
                            bool _7432;
                            if (!_7425)
                            {
                                _7432 = _7401.z > 1.0;
                            }
                            else
                            {
                                _7432 = _7425;
                            }
                            if (_7432)
                            {
                                _11771 = 1.0;
                                break;
                            }
                            float _7438 = _7401.z;
                            float2 _7611 = _573._m26[_7241].xy + (_7401.xy * _573._m23.zw);
                            float2 _7624 = _573._m22.xy * 0.5;
                            float4 _7637 = float4(_573._m26[_7241].xy + _7624, (_573._m26[_7241].xy + _573._m23.zw) - _7624);
                            float _11769;
                            do
                            {
                                int _7654 = int(_573._m25.z);
                                if (_7654 > 0)
                                {
                                    float2 _7688 = _573._m22.xy * _573._m25.w;
                                    float _7690 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7698 = 1.0 / float(_7654);
                                    float _11767;
                                    float _11768;
                                    float2 _11770;
                                    _11770 = float2(cos(_7690), sin(_7690));
                                    _11768 = 0.0;
                                    _11767 = 0.0;
                                    for (int _11766 = 0; _11766 < _7654; )
                                    {
                                        float _7709 = (float(_11766) + 0.5) * _7698;
                                        float2 _7713 = _11770 * sqrt(_7709);
                                        float _7716 = 1.0 - (0.5 * _7709);
                                        _11770 = float2((_11770.x * (-0.7373688220977783203125)) - (_11770.y * 0.675490319728851318359375), (_11770.x * 0.675490319728851318359375) + (_11770.y * (-0.7373688220977783203125)));
                                        _11768 += _7716;
                                        _11767 += (_7716 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_7611 + (_7713 * _7688), _7637.xy, _7637.zw), _7438).xy, _7438));
                                        _11766++;
                                        continue;
                                    }
                                    _11769 = _11767 / _11768;
                                    break;
                                }
                                float _11765;
                                do
                                {
                                    int _7802 = int(_573._m22.z);
                                    if (_7802 <= 0)
                                    {
                                        float2 _7812 = fast::clamp(_7611, _7637.xy, _7637.zw);
                                        _11765 = spvDepthCast(_591).sample_compare(_591Smplr, float3(_7812, _7438).xy, _7438);
                                        break;
                                    }
                                    float2 _7825 = (_7611 / _573._m22.xy) + float2(0.5);
                                    float2 _7826 = floor(_7825);
                                    float2 _7831 = _7825 - _7826;
                                    float2 _7834 = _7826 - float2(0.5);
                                    bool _7838 = _7802 == 1;
                                    if (_7838)
                                    {
                                        float2 _7841 = _7831 * 2.0;
                                        _7786[0] = float2(3.0) - _7841;
                                        _7786[1] = float2(1.0) + _7841;
                                        _7787[0] = ((float2(2.0) - _7831) / _7786[0]) - float2(1.0);
                                        _7787[1] = (_7831 / _7786[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7868 = _7831 * 3.0;
                                        _7786[0] = float2(4.0) - _7868;
                                        _7786[1] = float2(7.0);
                                        _7786[2] = float2(1.0) + _7868;
                                        _7787[0] = ((float2(3.0) - (_7831 * 2.0)) / _7786[0]) - float2(2.0);
                                        _7787[1] = (float2(3.0) + _7831) / _7786[1];
                                        _7787[2] = (_7831 / _7786[2]) + float2(2.0);
                                    }
                                    int _11964 = _7838 ? 2 : 3;
                                    int _11755;
                                    float _11758;
                                    _11758 = 0.0;
                                    _11755 = 0;
                                    float _11764;
                                    for (; _11755 < _11964; _11758 = _11764, _11755++)
                                    {
                                        _11764 = _11758;
                                        for (int _11761 = 0; _11761 < _11964; )
                                        {
                                            _11764 += ((_7786[_11761].x * _7786[_11755].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_7834 + float2(_7787[_11761].x, _7787[_11755].y)), _7637.xy, _7637.zw), _7438).xy, _7438));
                                            _11761++;
                                            continue;
                                        }
                                    }
                                    _11765 = _11758 * (_7838 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11769 = _11765;
                                break;
                            } while(false);
                            _11771 = _11769;
                            break;
                        }
                        uint _7450 = _7241 - _7344;
                        if (_7450 >= uint(_573._m21.w))
                        {
                            _11771 = 1.0;
                            break;
                        }
                        float _7471 = _573._m27[_7450].w * length(in.m_2368 - _573._m27[_7450].xyz);
                        float3 _7489 = ((in.m_2368 + (_3418 * (_7471 * _573._m25.x))) + (_7275 * (_7471 * _573._m25.y))) - _573._m27[_7450].xyz;
                        float3 _7491 = abs(_7489);
                        float _7493 = _7491.x;
                        float _7495 = _7491.y;
                        bool _7496 = _7493 >= _7495;
                        bool _7504;
                        if (_7496)
                        {
                            _7504 = _7493 >= _7491.z;
                        }
                        else
                        {
                            _7504 = _7496;
                        }
                        float _11735;
                        int _11737;
                        if (_7504)
                        {
                            _11737 = (_7489.x > 0.0) ? 0 : 1;
                            _11735 = _7493;
                        }
                        else
                        {
                            float _7516 = _7491.z;
                            bool _7517 = _7495 >= _7516;
                            int _11738;
                            if (_7517)
                            {
                                _11738 = (_7489.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11738 = (_7489.z > 0.0) ? 4 : 5;
                            }
                            _11737 = _11738;
                            _11735 = _7517 ? _7495 : _7516;
                        }
                        if (_11735 <= 0.0)
                        {
                            _11771 = 1.0;
                            break;
                        }
                        float2 _7554 = float2(dot(_7489, _1483[_11737]), dot(_7489, _1492[_11737])) / float2(_11735 * _573._m24.z);
                        float _7561 = _573._m28[_7450].z + (_573._m28[_7450].w / _11735);
                        if (_7561 > 1.0)
                        {
                            _11771 = 1.0;
                            break;
                        }
                        float2 _7579 = _573._m28[_7450].xy + (float2(float(spvSMod(_11737, 3)), float(_11737 / 3)) * _573._m24.xy);
                        float2 _7974 = _7579 + (float2(0.5 + (0.5 * _7554.x), 0.5 - (0.5 * _7554.y)) * _573._m24.xy);
                        float2 _7987 = _573._m22.xy * 0.5;
                        float4 _8000 = float4(_7579 + _7987, (_7579 + _573._m24.xy) - _7987);
                        float _11753;
                        do
                        {
                            int _8017 = int(_573._m25.z);
                            if (_8017 > 0)
                            {
                                float2 _8051 = _573._m22.xy * _573._m25.w;
                                float _8053 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8061 = 1.0 / float(_8017);
                                float _11751;
                                float _11752;
                                float2 _11754;
                                _11754 = float2(cos(_8053), sin(_8053));
                                _11752 = 0.0;
                                _11751 = 0.0;
                                for (int _11750 = 0; _11750 < _8017; )
                                {
                                    float _8072 = (float(_11750) + 0.5) * _8061;
                                    float2 _8076 = _11754 * sqrt(_8072);
                                    float _8079 = 1.0 - (0.5 * _8072);
                                    _11754 = float2((_11754.x * (-0.7373688220977783203125)) - (_11754.y * 0.675490319728851318359375), (_11754.x * 0.675490319728851318359375) + (_11754.y * (-0.7373688220977783203125)));
                                    _11752 += _8079;
                                    _11751 += (_8079 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_7974 + (_8076 * _8051), _8000.xy, _8000.zw), _7561).xy, _7561));
                                    _11750++;
                                    continue;
                                }
                                _11753 = _11751 / _11752;
                                break;
                            }
                            float _11749;
                            do
                            {
                                int _8165 = int(_573._m22.z);
                                if (_8165 <= 0)
                                {
                                    _11749 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_7974, _8000.xy, _8000.zw), _7561).xy, _7561);
                                    break;
                                }
                                float2 _8188 = (_7974 / _573._m22.xy) + float2(0.5);
                                float2 _8189 = floor(_8188);
                                float2 _8194 = _8188 - _8189;
                                float2 _8197 = _8189 - float2(0.5);
                                bool _8201 = _8165 == 1;
                                if (_8201)
                                {
                                    float2 _8204 = _8194 * 2.0;
                                    _8149[0] = float2(3.0) - _8204;
                                    _8149[1] = float2(1.0) + _8204;
                                    _8150[0] = ((float2(2.0) - _8194) / _8149[0]) - float2(1.0);
                                    _8150[1] = (_8194 / _8149[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8231 = _8194 * 3.0;
                                    _8149[0] = float2(4.0) - _8231;
                                    _8149[1] = float2(7.0);
                                    _8149[2] = float2(1.0) + _8231;
                                    _8150[0] = ((float2(3.0) - (_8194 * 2.0)) / _8149[0]) - float2(2.0);
                                    _8150[1] = (float2(3.0) + _8194) / _8149[1];
                                    _8150[2] = (_8194 / _8149[2]) + float2(2.0);
                                }
                                int _11967 = _8201 ? 2 : 3;
                                int _11739;
                                float _11742;
                                _11742 = 0.0;
                                _11739 = 0;
                                float _11748;
                                for (; _11739 < _11967; _11742 = _11748, _11739++)
                                {
                                    _11748 = _11742;
                                    for (int _11745 = 0; _11745 < _11967; )
                                    {
                                        _11748 += ((_8149[_11745].x * _8149[_11739].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_8197 + float2(_8150[_11745].x, _8150[_11739].y)), _8000.xy, _8000.zw), _7561).xy, _7561));
                                        _11745++;
                                        continue;
                                    }
                                }
                                _11749 = _11742 * (_8201 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11753 = _11749;
                            break;
                        } while(false);
                        _11771 = _11753;
                        break;
                    } while(false);
                    _11837 = _7306 * _11771;
                }
                else
                {
                    _11837 = _7306;
                }
                float _3590 = dot(_10989, _7275);
                _3619 = _11581 + (((_7010 * fast::max(_3590, 0.0)) * _11837) + (_11837 * ((powr(fast::max(dot(_10989, fast::normalize(_7275 + _3407)), 0.0), _3369._m1.w) * _3369._m1.z) * step(0.0, _3590))));
            }
            _11580 = _11581;
        }
        else
        {
            _11580 = _3539;
        }
        _11583 = _7010;
        _11579 = _11580;
    }
    else
    {
        float _3625 = fast::clamp(_256._m0[2].x, 0.0, 1.0);
        float _3628 = fast::clamp(_256._m0[1].w, 0.04500000178813934326171875, 1.0);
        float3 _11275;
        float _11276;
        float _11277;
        do
        {
            if ((_11094 + _11158) <= 0.0)
            {
                _11277 = _3628;
                _11276 = _3625;
                _11275 = _11088;
                break;
            }
            float _8344 = mix(1.0, 0.20000000298023223876953125, (1.0 - _3625) * fast::clamp((_3628 - 0.5) * 2.5, 0.0, 1.0));
            float _8355 = _3628 * mix(1.0, _8344, 0.5 * _11094);
            _11277 = fast::clamp(mix(mix(mix(_8355, fast::min(_8355, 0.300000011920928955078125), _11094 * 0.60000002384185791015625), 0.02999999932944774627685546875, _11218), 0.75, _11158), 0.04500000178813934326171875, 1.0);
            _11276 = mix(mix(_3625, 0.0, _11218), 0.0, _11158);
            _11275 = (_11088 * mix(1.0, _8344, _11094)) * mix(1.0, 0.699999988079071044921875, _11218);
            break;
        } while(false);
        float _3642 = _11277 * _11277;
        float3 _3647 = _11275 * (1.0 - _11276);
        float3 _3653 = mix(float3(0.039999999105930328369140625), _11275, float3(_11276));
        bool _3657 = _10877 > 0.0;
        float3 _11290;
        if (_3657)
        {
            float3 _3662 = dfdx(in.m_2368);
            float3 _3664 = dfdy(in.m_2368);
            float3 _3665 = cross(_3662, _3664);
            float3 _11291;
            if (dot(_3665, _3665) > 9.9999996826552253889678874634872e-21)
            {
                _11291 = fast::normalize((fast::normalize(_3665) * ((dot(_3665, _3407) < 0.0) ? (-1.0) : 1.0)) + (_10989 - _3303));
            }
            else
            {
                _11291 = _10989;
            }
            _11290 = _11291;
        }
        else
        {
            _11290 = _10989;
        }
        float _3691 = fast::max(dot(_11290, _3407), 9.9999997473787516355514526367188e-05);
        float _3700 = dot(_11290, _3400);
        float _3701 = fast::clamp(_3700, 0.0, 1.0);
        float _3706 = fast::clamp(dot(_11290, _3412), 0.0, 1.0);
        float _3711 = fast::clamp(dot(_3407, _3412), 0.0, 1.0);
        float _11294;
        float _11295;
        if (_3657)
        {
            _11295 = fast::max(_3691, 0.5);
            _11294 = fast::max(_3711, 0.5);
        }
        else
        {
            _11295 = _3691;
            _11294 = _3711;
        }
        float3 _8389 = float3(1.0) - _3653;
        float3 _8392 = _3653 + (_8389 * powr(1.0 - _11294, 5.0));
        float _8399 = _3642 * _3642;
        float _8404 = _8399 - 1.0;
        float _8406 = ((_3706 * _3706) * _8404) + 1.0;
        float _8426 = 1.0 - _8399;
        float _8430 = sqrt(((_11295 * _11295) * _8426) + _8399);
        float3 _3757 = (((((float3(1.0) - _8392) * _3647) * fast::clamp(dot(_10989, _3400), 0.0, 1.0)) + (((_8392 * ((_8399 / ((3.1415927410125732421875 * _8406) * _8406)) * (0.5 / fast::max((_3701 * _8430) + (_11295 * sqrt(((_3701 * _3701) * _8426) + _8399)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3701)) * _3462) * _11300;
        float3 _11405;
        if (_3657)
        {
            _11405 = _3757 + (((((_3647 * _3462) * _11300) * _10877) * fast::clamp(-_3700, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3407, _3400), 0.0, 1.0), 3.0))));
        }
        else
        {
            _11405 = _3757;
        }
        float3 _11331;
        float2 _11355;
        float3 _11367;
        if (_573._m29.x > 0.5)
        {
            float4 _8463 = _2760.sample(_2762, (((float2(_11295, _11277) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8522 = (_573._m29.z * _10989.x) - (_573._m29.w * _10989.z);
            float _8535 = (_573._m29.w * _10989.x) + (_573._m29.z * _10989.z);
            float _8553 = 1.09254801273345947265625 * _8522;
            spvUnsafeArray<float, 9> _10480 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10989.y, 0.48860299587249755859375 * _8535, 0.48860299587249755859375 * _8522, _8553 * _10989.y, (1.09254801273345947265625 * _10989.y) * _8535, 0.3153919875621795654296875 * (((3.0 * _8535) * _8535) - 1.0), _8553 * _8535, 0.546274006366729736328125 * ((_8522 * _8522) - (_10989.y * _10989.y)) });
            spvUnsafeArray<float, 9> _8467 = _10480;
            float3 _11313;
            _11313 = float3(0.0);
            for (int _11312 = 0; _11312 < 9; )
            {
                _11313 += (_2655.read(uint2((int2(496, 256) + int2(_11312, 0))), 0).xyz * _8467[_11312]);
                _11312++;
                continue;
            }
            float3 _3809 = reflect(-_3407, _11290);
            float _8648 = _3809.x;
            float _8653 = _3809.z;
            float2 _8685 = float2((precise::atan2((_573._m29.z * _8648) - (_573._m29.w * _8653), -((_573._m29.w * _8648) + (_573._m29.z * _8653))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3809.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8617 = _11277 * 5.0;
            int _8620 = min(int(_8617), 4);
            float2 _8706 = (_8685 * float2(_2716[_8620].zw)) - float2(0.5);
            float2 _8708 = floor(_8706);
            float2 _8711 = _8706 - _8708;
            int _8714 = int(_8708.x);
            int _8717 = int(_8708.y);
            int _11316;
            if (_8714 < 0)
            {
                _11316 = _8714 + _2716[_8620].z;
            }
            else
            {
                _11316 = _8714;
            }
            int _11317;
            if (_11316 >= _2716[_8620].z)
            {
                _11317 = _11316 - _2716[_8620].z;
            }
            else
            {
                _11317 = _11316;
            }
            int _8737 = _11317 + 1;
            int _11968 = (_8737 == _2716[_8620].z) ? 0 : _8737;
            int _8752 = min((_8717 + 1), (_2716[_8620].w - 1));
            int _8754 = max(_8717, 0);
            float3 _8807 = float3(_8711.x);
            int _8627 = _8620 + 1;
            float2 _8839 = (_8685 * float2(_2716[_8627].zw)) - float2(0.5);
            float2 _8841 = floor(_8839);
            float2 _8844 = _8839 - _8841;
            int _8847 = int(_8841.x);
            int _8850 = int(_8841.y);
            int _11323;
            if (_8847 < 0)
            {
                _11323 = _8847 + _2716[_8627].z;
            }
            else
            {
                _11323 = _8847;
            }
            int _11324;
            if (_11323 >= _2716[_8627].z)
            {
                _11324 = _11323 - _2716[_8627].z;
            }
            else
            {
                _11324 = _11323;
            }
            int _8870 = _11324 + 1;
            int _11969 = (_8870 == _2716[_8627].z) ? 0 : _8870;
            int _8885 = min((_8850 + 1), (_2716[_8627].w - 1));
            int _8887 = max(_8850, 0);
            float3 _8940 = float3(_8844.x);
            float3 _8642 = mix(mix(mix(_2655.read(uint2((_2716[_8620].xy + int2(_11317, _8754))), 0).xyz, _2655.read(uint2((_2716[_8620].xy + int2(_11968, _8754))), 0).xyz, _8807), mix(_2655.read(uint2((_2716[_8620].xy + int2(_11317, _8752))), 0).xyz, _2655.read(uint2((_2716[_8620].xy + int2(_11968, _8752))), 0).xyz, _8807), float3(_8711.y)), mix(mix(_2655.read(uint2((_2716[_8627].xy + int2(_11324, _8887))), 0).xyz, _2655.read(uint2((_2716[_8627].xy + int2(_11969, _8887))), 0).xyz, _8940), mix(_2655.read(uint2((_2716[_8627].xy + int2(_11324, _8885))), 0).xyz, _2655.read(uint2((_2716[_8627].xy + int2(_11969, _8885))), 0).xyz, _8940), float3(_8844.y)), float3(_8617 - float(_8620))) * _573._m29.y;
            _11367 = fast::max(_11313, float3(0.0)) * _573._m29.y;
            _11355 = _8463.xy;
            _11331 = _8642;
        }
        else
        {
            float4 _8958 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _11277) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8960 = _8958.x;
            float3 _8995 = mix(_573._m9.xyz, _573._m8.xyz, float3((_10989.y * 0.5) + 0.5)) * _573._m8.w;
            _11367 = _8995;
            _11355 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8960 * _8960, exp2((-9.27999973297119140625) * _11295)) * _8960) + _8958.y)) + _8958.zw;
            _11331 = mix(mix(_573._m9.xyz, _573._m8.xyz, float3((reflect(-_3407, _11290).y * 0.5) + 0.5)) * _573._m8.w, _8995, float3(_11277));
        }
        bool _3835 = _3369._m6.w > 0.5;
        bool _3841;
        if (_3835)
        {
            _3841 = _573._m33.z > 0.5;
        }
        else
        {
            _3841 = _3835;
        }
        float3 _11376;
        if (_3841)
        {
            float3 _11352;
            do
            {
                float _9074 = ((_573._m32.x * (1.0 - smoothstep(_573._m33.x * 0.5, _573._m33.x, abs(dot(_573._m31.xyz, in.m_2368) - _573._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3418, _573._m31.xyz))) * (1.0 - smoothstep(_573._m32.y * 0.5, _573._m32.y, _11277));
                if (_9074 <= 0.0)
                {
                    _11352 = _11331;
                    break;
                }
                float4 _9099 = _573._m30 * float4(in.m_2368 + ((_10989 - (_573._m31.xyz * dot(_10989, _573._m31.xyz))) * _573._m32.w), 1.0);
                float2 _9112 = ((float2(_9099.x, -_9099.y) / float2(_9099.w)) * 0.5) + float2(0.5);
                float _9116 = _573._m32.z * _11277;
                float3 _11350;
                float _11351;
                _11351 = 0.0;
                _11350 = float3(0.0);
                for (int _11349 = 0; _11349 < 12; )
                {
                    float _9123 = float(_11349);
                    float _9131 = _9123 * 2.3999631404876708984375;
                    float2 _9143 = _9112 + (float2(cos(_9131) * _573._m33.y, sin(_9131)) * (sqrt((_9123 + 0.5) * 0.083333335816860198974609375) * _9116));
                    float2 _9148 = fast::min(_9143, float2(1.0) - _9143);
                    float _9154 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9148.x, _9148.y));
                    float4 _9162 = _3199.sample(_340, fast::clamp(_9143, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9164 = _9162.xyz;
                    _11351 += (_9162.w * _9154);
                    _11350 += ((_9164 / (float3(1.0) - fast::min(_9164, float3(0.99500000476837158203125)))) * _9154);
                    _11349++;
                    continue;
                }
                _11352 = mix(_11331, (_11350 * float3(0.083333335816860198974609375)) + (_11331 * (1.0 - (_11351 * 0.083333335816860198974609375))), float3(_9074));
                break;
            } while(false);
            _11376 = _11352;
        }
        else
        {
            _11376 = _11331;
        }
        float3 _3861 = (_3653 * _11355.x) + float3(_11355.y);
        float3 _3877 = _11405 + (((((float3(1.0) - _3861) * _3647) * _11367) + (_3861 * _11376)) * _11391);
        float3 _11582;
        if (_573._m13.w > 0.5)
        {
            float2 _9228 = fast::clamp(floor(gl_FragCoord.xy * _573._m12.xy), float2(0.0), _573._m13.xy - float2(1.0));
            uint _9256 = uint((((fast::clamp(floor((log2(fast::max(dot(_573._m11.xyz, in.m_2368) + _573._m11.w, 9.9999999747524270787835121154785e-07)) * _573._m12.z) + _573._m12.w), 0.0, _573._m13.z - 1.0) * _573._m13.y) + _9228.y) * _573._m13.x) + _9228.x);
            uint _9258 = _9256 >> uint(2);
            uint _9260 = _9256 & 3u;
            uint _9264 = _3016._m0[_9258][_9260] & 65535u;
            uint _9266 = _3016._m0[_9258][_9260] >> uint(16);
            float3 _11527;
            _11527 = _3877;
            float3 _3977;
            spvUnsafeArray<float2, 3> _9830;
            spvUnsafeArray<float2, 3> _9831;
            spvUnsafeArray<float2, 3> _10193;
            spvUnsafeArray<float2, 3> _10194;
            for (uint _11408 = _9264; _11408 < (_9264 + _9266); _11527 = _3977, _11408++)
            {
                uint _9272 = _11408 / 3u;
                uint _9285 = (_3037._m0[_9272 >> uint(2)][_9272 & 3u] >> ((_11408 - (_9272 * 3u)) * 10u)) & 1023u;
                float3 _9302 = _2881._m0[_9285].xyz - in.m_2368;
                float _9305 = dot(_9302, _9302);
                float _9309 = _9305 * _2881._m0[_9285].w;
                float _9314 = fast::clamp(1.0 - (_9309 * _9309), 0.0, 1.0);
                float3 _9319 = _9302 * rsqrt(fast::max(_9305, 9.9999999392252902907785028219223e-09));
                float _9337 = fast::clamp((dot(-_9319, _2922._m0[_9285].xyz) * _2914._m0[_9285].w) + _2922._m0[_9285].w, 0.0, 1.0);
                float3 _9350 = _2914._m0[_9285].xyz * ((((_9314 * _9314) * _9337) * _9337) / fast::max(_9305, 9.9999997473787516355514526367188e-05));
                float3 _11525;
                if (_3423)
                {
                    float _11445;
                    do
                    {
                        uint _9388 = uint(_573._m21.z);
                        if (_9285 < _9388)
                        {
                            float _9410 = _573._m26[_9285].z * fast::max((_573._m15[_9285] * float4(in.m_2368, 1.0)).w, 0.0);
                            float4 _9434 = _573._m15[_9285] * float4((in.m_2368 + (_3418 * (_9410 * _573._m25.x))) + (_9319 * (_9410 * _573._m25.y)), 1.0);
                            float _9436 = _9434.w;
                            if (_9436 <= 0.0)
                            {
                                _11445 = 1.0;
                                break;
                            }
                            float3 _9445 = _9434.xyz / float3(_9436);
                            float _9447 = _9445.x;
                            bool _9448 = _9447 < 0.0;
                            bool _9455;
                            if (!_9448)
                            {
                                _9455 = _9447 > 1.0;
                            }
                            else
                            {
                                _9455 = _9448;
                            }
                            bool _9462;
                            if (!_9455)
                            {
                                _9462 = _9445.y < 0.0;
                            }
                            else
                            {
                                _9462 = _9455;
                            }
                            bool _9469;
                            if (!_9462)
                            {
                                _9469 = _9445.y > 1.0;
                            }
                            else
                            {
                                _9469 = _9462;
                            }
                            bool _9476;
                            if (!_9469)
                            {
                                _9476 = _9445.z > 1.0;
                            }
                            else
                            {
                                _9476 = _9469;
                            }
                            if (_9476)
                            {
                                _11445 = 1.0;
                                break;
                            }
                            float _9482 = _9445.z;
                            float2 _9655 = _573._m26[_9285].xy + (_9445.xy * _573._m23.zw);
                            float2 _9668 = _573._m22.xy * 0.5;
                            float4 _9681 = float4(_573._m26[_9285].xy + _9668, (_573._m26[_9285].xy + _573._m23.zw) - _9668);
                            float _11443;
                            do
                            {
                                int _9698 = int(_573._m25.z);
                                if (_9698 > 0)
                                {
                                    float2 _9732 = _573._m22.xy * _573._m25.w;
                                    float _9734 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9742 = 1.0 / float(_9698);
                                    float _11441;
                                    float _11442;
                                    float2 _11444;
                                    _11444 = float2(cos(_9734), sin(_9734));
                                    _11442 = 0.0;
                                    _11441 = 0.0;
                                    for (int _11440 = 0; _11440 < _9698; )
                                    {
                                        float _9753 = (float(_11440) + 0.5) * _9742;
                                        float2 _9757 = _11444 * sqrt(_9753);
                                        float _9760 = 1.0 - (0.5 * _9753);
                                        _11444 = float2((_11444.x * (-0.7373688220977783203125)) - (_11444.y * 0.675490319728851318359375), (_11444.x * 0.675490319728851318359375) + (_11444.y * (-0.7373688220977783203125)));
                                        _11442 += _9760;
                                        _11441 += (_9760 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_9655 + (_9757 * _9732), _9681.xy, _9681.zw), _9482).xy, _9482));
                                        _11440++;
                                        continue;
                                    }
                                    _11443 = _11441 / _11442;
                                    break;
                                }
                                float _11439;
                                do
                                {
                                    int _9846 = int(_573._m22.z);
                                    if (_9846 <= 0)
                                    {
                                        float2 _9856 = fast::clamp(_9655, _9681.xy, _9681.zw);
                                        _11439 = spvDepthCast(_591).sample_compare(_591Smplr, float3(_9856, _9482).xy, _9482);
                                        break;
                                    }
                                    float2 _9869 = (_9655 / _573._m22.xy) + float2(0.5);
                                    float2 _9870 = floor(_9869);
                                    float2 _9875 = _9869 - _9870;
                                    float2 _9878 = _9870 - float2(0.5);
                                    bool _9882 = _9846 == 1;
                                    if (_9882)
                                    {
                                        float2 _9885 = _9875 * 2.0;
                                        _9830[0] = float2(3.0) - _9885;
                                        _9830[1] = float2(1.0) + _9885;
                                        _9831[0] = ((float2(2.0) - _9875) / _9830[0]) - float2(1.0);
                                        _9831[1] = (_9875 / _9830[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9912 = _9875 * 3.0;
                                        _9830[0] = float2(4.0) - _9912;
                                        _9830[1] = float2(7.0);
                                        _9830[2] = float2(1.0) + _9912;
                                        _9831[0] = ((float2(3.0) - (_9875 * 2.0)) / _9830[0]) - float2(2.0);
                                        _9831[1] = (float2(3.0) + _9875) / _9830[1];
                                        _9831[2] = (_9875 / _9830[2]) + float2(2.0);
                                    }
                                    int _11971 = _9882 ? 2 : 3;
                                    int _11429;
                                    float _11432;
                                    _11432 = 0.0;
                                    _11429 = 0;
                                    float _11438;
                                    for (; _11429 < _11971; _11432 = _11438, _11429++)
                                    {
                                        _11438 = _11432;
                                        for (int _11435 = 0; _11435 < _11971; )
                                        {
                                            _11438 += ((_9830[_11435].x * _9830[_11429].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_9878 + float2(_9831[_11435].x, _9831[_11429].y)), _9681.xy, _9681.zw), _9482).xy, _9482));
                                            _11435++;
                                            continue;
                                        }
                                    }
                                    _11439 = _11432 * (_9882 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11443 = _11439;
                                break;
                            } while(false);
                            _11445 = _11443;
                            break;
                        }
                        uint _9494 = _9285 - _9388;
                        if (_9494 >= uint(_573._m21.w))
                        {
                            _11445 = 1.0;
                            break;
                        }
                        float _9515 = _573._m27[_9494].w * length(in.m_2368 - _573._m27[_9494].xyz);
                        float3 _9533 = ((in.m_2368 + (_3418 * (_9515 * _573._m25.x))) + (_9319 * (_9515 * _573._m25.y))) - _573._m27[_9494].xyz;
                        float3 _9535 = abs(_9533);
                        float _9537 = _9535.x;
                        float _9539 = _9535.y;
                        bool _9540 = _9537 >= _9539;
                        bool _9548;
                        if (_9540)
                        {
                            _9548 = _9537 >= _9535.z;
                        }
                        else
                        {
                            _9548 = _9540;
                        }
                        float _11409;
                        int _11411;
                        if (_9548)
                        {
                            _11411 = (_9533.x > 0.0) ? 0 : 1;
                            _11409 = _9537;
                        }
                        else
                        {
                            float _9560 = _9535.z;
                            bool _9561 = _9539 >= _9560;
                            int _11412;
                            if (_9561)
                            {
                                _11412 = (_9533.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11412 = (_9533.z > 0.0) ? 4 : 5;
                            }
                            _11411 = _11412;
                            _11409 = _9561 ? _9539 : _9560;
                        }
                        if (_11409 <= 0.0)
                        {
                            _11445 = 1.0;
                            break;
                        }
                        float2 _9598 = float2(dot(_9533, _1483[_11411]), dot(_9533, _1492[_11411])) / float2(_11409 * _573._m24.z);
                        float _9605 = _573._m28[_9494].z + (_573._m28[_9494].w / _11409);
                        if (_9605 > 1.0)
                        {
                            _11445 = 1.0;
                            break;
                        }
                        float2 _9623 = _573._m28[_9494].xy + (float2(float(spvSMod(_11411, 3)), float(_11411 / 3)) * _573._m24.xy);
                        float2 _10018 = _9623 + (float2(0.5 + (0.5 * _9598.x), 0.5 - (0.5 * _9598.y)) * _573._m24.xy);
                        float2 _10031 = _573._m22.xy * 0.5;
                        float4 _10044 = float4(_9623 + _10031, (_9623 + _573._m24.xy) - _10031);
                        float _11427;
                        do
                        {
                            int _10061 = int(_573._m25.z);
                            if (_10061 > 0)
                            {
                                float2 _10095 = _573._m22.xy * _573._m25.w;
                                float _10097 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10105 = 1.0 / float(_10061);
                                float _11425;
                                float _11426;
                                float2 _11428;
                                _11428 = float2(cos(_10097), sin(_10097));
                                _11426 = 0.0;
                                _11425 = 0.0;
                                for (int _11424 = 0; _11424 < _10061; )
                                {
                                    float _10116 = (float(_11424) + 0.5) * _10105;
                                    float2 _10120 = _11428 * sqrt(_10116);
                                    float _10123 = 1.0 - (0.5 * _10116);
                                    _11428 = float2((_11428.x * (-0.7373688220977783203125)) - (_11428.y * 0.675490319728851318359375), (_11428.x * 0.675490319728851318359375) + (_11428.y * (-0.7373688220977783203125)));
                                    _11426 += _10123;
                                    _11425 += (_10123 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_10018 + (_10120 * _10095), _10044.xy, _10044.zw), _9605).xy, _9605));
                                    _11424++;
                                    continue;
                                }
                                _11427 = _11425 / _11426;
                                break;
                            }
                            float _11423;
                            do
                            {
                                int _10209 = int(_573._m22.z);
                                if (_10209 <= 0)
                                {
                                    _11423 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_10018, _10044.xy, _10044.zw), _9605).xy, _9605);
                                    break;
                                }
                                float2 _10232 = (_10018 / _573._m22.xy) + float2(0.5);
                                float2 _10233 = floor(_10232);
                                float2 _10238 = _10232 - _10233;
                                float2 _10241 = _10233 - float2(0.5);
                                bool _10245 = _10209 == 1;
                                if (_10245)
                                {
                                    float2 _10248 = _10238 * 2.0;
                                    _10193[0] = float2(3.0) - _10248;
                                    _10193[1] = float2(1.0) + _10248;
                                    _10194[0] = ((float2(2.0) - _10238) / _10193[0]) - float2(1.0);
                                    _10194[1] = (_10238 / _10193[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10275 = _10238 * 3.0;
                                    _10193[0] = float2(4.0) - _10275;
                                    _10193[1] = float2(7.0);
                                    _10193[2] = float2(1.0) + _10275;
                                    _10194[0] = ((float2(3.0) - (_10238 * 2.0)) / _10193[0]) - float2(2.0);
                                    _10194[1] = (float2(3.0) + _10238) / _10193[1];
                                    _10194[2] = (_10238 / _10193[2]) + float2(2.0);
                                }
                                int _11974 = _10245 ? 2 : 3;
                                int _11413;
                                float _11416;
                                _11416 = 0.0;
                                _11413 = 0;
                                float _11422;
                                for (; _11413 < _11974; _11416 = _11422, _11413++)
                                {
                                    _11422 = _11416;
                                    for (int _11419 = 0; _11419 < _11974; )
                                    {
                                        _11422 += ((_10193[_11419].x * _10193[_11413].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_10241 + float2(_10194[_11419].x, _10194[_11413].y)), _10044.xy, _10044.zw), _9605).xy, _9605));
                                        _11419++;
                                        continue;
                                    }
                                }
                                _11423 = _11416 * (_10245 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11427 = _11423;
                            break;
                        } while(false);
                        _11445 = _11427;
                        break;
                    } while(false);
                    _11525 = _9350 * _11445;
                }
                else
                {
                    _11525 = _9350;
                }
                float3 _3929 = fast::normalize(_9319 + _3407);
                float _3934 = fast::clamp(dot(_10989, _9319), 0.0, 1.0);
                float _3939 = fast::clamp(dot(_10989, _3929), 0.0, 1.0);
                float3 _10380 = _3653 + (_8389 * powr(1.0 - fast::clamp(dot(_3407, _3929), 0.0, 1.0), 5.0));
                float _10394 = ((_3939 * _3939) * _8404) + 1.0;
                _3977 = _11527 + (((((float3(1.0) - _10380) * _3647) + ((_10380 * ((_8399 / ((3.1415927410125732421875 * _10394) * _10394)) * (0.5 / fast::max((_3934 * _8430) + (_11295 * sqrt(((_3934 * _3934) * _8426) + _8399)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3934) * _11525);
            }
            _11582 = _11527;
        }
        else
        {
            _11582 = _3877;
        }
        _11583 = _11275;
        _11579 = _11582;
    }
    float _4003 = -length(_3406);
    float _11628;
    if (_573._m9.w != 0.0)
    {
        float _4027 = _573._m9.w * (in.m_2368 - _573._m6.xyz).y;
        float _11625;
        if (abs(_4027) < 9.9999997473787516355514526367188e-05)
        {
            _11625 = 1.0 - (0.5 * _4027);
        }
        else
        {
            _11625 = (1.0 - exp(fast::min(-_4027, 60.0))) / _4027;
        }
        _11628 = 1.0 - exp((_4003 * (_573._m7.w * exp(fast::min((-_573._m9.w) * (_573._m6.y - _573._m6.w), 30.0)))) * _11625);
    }
    else
    {
        _11628 = 1.0 - exp(_4003 * _573._m7.w);
    }
    float3 _4078 = mix(mix(_11579, _11583, float3(_3369._m1.y)), _573._m7.xyz, float3(_11628));
    float3 _11629;
    if (_573._m33.w > 0.5)
    {
        _11629 = _4078 / (float3(1.0) + _4078);
    }
    else
    {
        _11629 = _4078;
    }
    out.m_4090 = float4(_11629, in.m_3264.w);
    float2 _11734;
    do
    {
        if (in.m_4100.w <= 0.0)
        {
            _11734 = float2(0.0);
            break;
        }
        _11734 = ((in.m_4100.xy / float2(in.m_4100.w)) - (in.m_4099.xy / float2(in.m_4099.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4098 = _11734;
    return out;
}

