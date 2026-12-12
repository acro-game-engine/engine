// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: a818f9ddd00ae917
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

struct _291
{
    float4 _m0[1];
};

struct _607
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

struct _1721
{
    uint _m0[1];
};

struct _1982
{
    uint _m0[1];
};

struct _2751
{
    float _m0[1];
};

struct _3458
{
    float4 _m0[1024];
};

struct _3491
{
    float4 _m0[1024];
};

struct _3499
{
    float4 _m0[1024];
};

struct _3593
{
    uint4 _m0[1024];
};

struct _3614
{
    uint4 _m0[1024];
};

struct _3846
{
    float4 _m0;
};

struct _3946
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

constant spvUnsafeArray<float3, 4> _1203 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1519 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1528 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _3296 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4745 [[color(0)]];
    float2 m_4753 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2949 [[user(locn0)]];
    float3 m_2940 [[user(locn1)]];
    float2 m_3827 [[user(locn2)]];
    float4 m_3843 [[user(locn3)]];
    float4 m_3999 [[user(locn5)]];
    float4 m_4754 [[user(locn6)]];
    float4 m_4755 [[user(locn7)]];
    float4 m_3884 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3946& _3948 [[buffer(2)]], constant _3458& _3460 [[buffer(3)]], constant _3491& _3493 [[buffer(4)]], constant _3499& _3501 [[buffer(5)]], constant _3593& _3595 [[buffer(6)]], constant _3614& _3616 [[buffer(7)]], constant _607& _609 [[buffer(15)]], constant _3846& _3848 [[buffer(16)]], const device _291& _293 [[buffer(20)]], const device _1721& _1723 [[buffer(22)]], const device _2751& _2753 [[buffer(23)]], const device _1982& _1984 [[buffer(24)]], texture2d<float> _627 [[texture(0)]], texture2d<float> _487 [[texture(1)]], texture2d<float> _375 [[texture(2)]], texture2d<float> _508 [[texture(3)]], texture2d<float> _3778 [[texture(4)]], texture2d<float> _390 [[texture(5)]], texture2d<float> _3235 [[texture(6)]], texture2d<float> _3340 [[texture(7)]], sampler _627Smplr [[sampler(0)]], sampler _377 [[sampler(1)]], sampler _3342 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _4891 = int(_293._m0[0].x + 0.5);
    int _4895 = int(_293._m0[0].y + 0.5);
    float2 _4903 = (in.m_3827 * _293._m0[0].z) + float2(_293._m0[0].w);
    float4 _4855 = _375.sample(_377, _4903, level(0.0));
    float4 _12686;
    if (_4891 > 4)
    {
        _12686 = _390.sample(_377, _4903, level(0.0));
    }
    else
    {
        _12686 = float4(0.0);
    }
    float4 _4856 = _12686;
    float2 _4925 = (in.m_3827 - float2(0.5)) * _293._m0[1].xy;
    float2 _4927 = dfdx(_4925);
    float2 _4929 = dfdy(_4925);
    float3 _12691;
    float3 _12695;
    float _12698;
    _12698 = 0.0;
    _12695 = float3(0.0);
    _12691 = float3(0.0);
    float3 _14155;
    float3 _14157;
    float _14158;
    for (int _12687 = 0; _12687 < 8; _12698 = _14158, _12695 = _14157, _12691 = _14155, _12687++)
    {
        if (_12687 >= _4891)
        {
            break;
        }
        float _12688;
        if (_12687 < 4)
        {
            _12688 = _4855[_12687];
        }
        else
        {
            _12688 = _4856[_12687 - 4];
        }
        if (_12688 < 0.001953125)
        {
            _14158 = _12698;
            _14157 = _12695;
            _14155 = _12691;
            continue;
        }
        int _4959 = 3 + (_12687 / 4);
        int _4961 = spvSMod(_12687, 4);
        float2 _4969 = _4927 * ((device float*)&_293._m0[_4959])[_4961];
        float2 _4972 = _4929 * ((device float*)&_293._m0[_4959])[_4961];
        float _5075 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_4969, _4969), dot(_4972, _4972)) * _293._m0[2].w) * _293._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_293._m0[2].w) - 2.0, 0.0));
        float _5088 = float(_12687);
        float _5103 = (0.5 * exp2(ceil(_5075))) / _293._m0[2].w;
        float2 _5117 = (float2(mod(_5088, _293._m0[2].y), floor(_5088 / _293._m0[2].y)) + fast::clamp(fract(_4925 * ((device float*)&_293._m0[_4959])[_4961]), float2(_5103), float2(1.0 - _5103))) / _293._m0[2].yz;
        float3 _12692;
        if (((_4895 >> _12687) & 1) != 0)
        {
            float3 _5006 = (_508.sample(_377, _5117, level(_5075)).xyz * 2.0) - float3(1.0);
            float2 _5011 = _5006.xy * _293._m0[1].z;
            float3 _12341 = _5006;
            _12341.x = _5011.x;
            _12341.y = _5011.y;
            _12692 = _12341;
        }
        else
        {
            _12692 = float3(0.0, 0.0, 1.0);
        }
        _14158 = _12698 + _12688;
        _14157 = _12695 + (_12692 * _12688);
        _14155 = _12691 + (_487.sample(_377, _5117, level(_5075)).xyz * _12688);
    }
    bool _5030 = _12698 > 0.0;
    float _12702;
    if (_5030)
    {
        _12702 = 1.0 / _12698;
    }
    else
    {
        _12702 = 0.0;
    }
    float3 _12708;
    if (_5030)
    {
        _12708 = _12695 * _12702;
    }
    else
    {
        _12708 = float3(0.0, 0.0, 1.0);
    }
    float3 _3858 = in.m_3843.xyz * fast::max(_12691 * _12702, float3(0.0));
    if (_3848._m0.y > 0.5)
    {
        if (1.0 < _3848._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _3882 = fast::normalize(in.m_2940);
    float3 _3893 = in.m_3884.xyz - (_3882 * dot(_3882, in.m_3884.xyz));
    bool _3898 = dot(_3893, _3893) > 9.9999999600419720025001879548654e-13;
    bool _3905;
    if (_3898)
    {
        _3905 = dot(_12708, _12708) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _3905 = _3898;
    }
    float3 _12711;
    if (_3905)
    {
        float3 _3909 = fast::normalize(_3893);
        float3 _3921 = fast::normalize(_12708);
        _12711 = fast::normalize(((_3909 * _3921.x) + ((cross(_3882, _3909) * ((in.m_3884.w < 0.0) ? (-1.0) : 1.0)) * _3921.y)) + (_3882 * _3921.z));
    }
    else
    {
        _12711 = _3882;
    }
    float3 _12744;
    float3 _12747;
    float _12966;
    float _13030;
    float _13090;
    do
    {
        if (((_609._m38.x + _609._m38.y) + _609._m38.z) <= 0.0)
        {
            _13090 = 0.0;
            _13030 = 0.0;
            _12966 = 0.0;
            _12747 = _3858;
            _12744 = _12711;
            break;
        }
        float3 _5164 = _3882 * (gl_FrontFacing ? 1.0 : (-1.0));
        float _12716;
        do
        {
            if (_609._m39.x < 0.5)
            {
                _12716 = 1.0;
                break;
            }
            float4 _5342 = _609._m37 * float4(in.m_2949 + (_5164 * 0.039999999105930328369140625), 1.0);
            float _5344 = _5342.x;
            bool _5345 = _5344 <= 0.0;
            bool _5352;
            if (!_5345)
            {
                _5352 = _5342.y <= 0.0;
            }
            else
            {
                _5352 = _5345;
            }
            bool _5359;
            if (!_5352)
            {
                _5359 = _5344 >= 1.0;
            }
            else
            {
                _5359 = _5352;
            }
            bool _5366;
            if (!_5359)
            {
                _5366 = _5342.y >= 1.0;
            }
            else
            {
                _5366 = _5359;
            }
            if (_5366)
            {
                _12716 = 1.0;
                break;
            }
            float2 _5374 = (_5342.xy * _609._m39.x) - float2(0.5);
            float2 _5376 = floor(_5374);
            float2 _5379 = _5374 - _5376;
            int _5381 = int(_609._m39.x);
            spvUnsafeArray<float, 4> _5322;
            for (int _12715 = 0; _12715 < 4; )
            {
                int2 _5398 = clamp(int2(_5376) + int2(_12715 & 1, _12715 >> 1), int2(0), int2(_5381 - 1));
                _5322[_12715] = float(_5342.z <= (_2753._m0[(_5398.y * _5381) + _5398.x] + _609._m39.w));
                _12715++;
                continue;
            }
            float _5427 = _5379.x;
            _12716 = mix(mix(_5322[0], _5322[1], _5427), mix(_5322[2], _5322[3], _5427), _5379.y);
            break;
        } while(false);
        if (_12716 <= 0.0)
        {
            _13090 = 0.0;
            _13030 = 0.0;
            _12966 = 0.0;
            _12747 = _3858;
            _12744 = _12711;
            break;
        }
        float _5173 = _5164.y;
        float2 _5177 = in.m_2949.xz * 1.2999999523162841796875;
        float2 _5451 = floor(_5177);
        float2 _5454 = _5177 - _5451;
        float2 _5462 = (_5454 * _5454) * (float2(3.0) - (_5454 * 2.0));
        uint2 _5491 = uint2(int2(floor(_5451)) + int2(32768));
        uint _5500 = ((_5491.x * 1597334677u) ^ (_5491.y * 3812015801u)) * 1597334677u;
        uint2 _5517 = uint2(int2(floor(_5451 + float2(1.0, 0.0))) + int2(32768));
        uint _5526 = ((_5517.x * 1597334677u) ^ (_5517.y * 3812015801u)) * 1597334677u;
        float _5469 = _5462.x;
        uint2 _5543 = uint2(int2(floor(_5451 + float2(0.0, 1.0))) + int2(32768));
        uint _5552 = ((_5543.x * 1597334677u) ^ (_5543.y * 3812015801u)) * 1597334677u;
        uint2 _5569 = uint2(int2(floor(_5451 + float2(1.0))) + int2(32768));
        uint _5578 = ((_5569.x * 1597334677u) ^ (_5569.y * 3812015801u)) * 1597334677u;
        float2 _5181 = in.m_2949.xz * 6.099999904632568359375;
        float2 _5597 = floor(_5181);
        float2 _5600 = _5181 - _5597;
        float2 _5608 = (_5600 * _5600) * (float2(3.0) - (_5600 * 2.0));
        uint2 _5637 = uint2(int2(floor(_5597)) + int2(32768));
        uint _5646 = ((_5637.x * 1597334677u) ^ (_5637.y * 3812015801u)) * 1597334677u;
        uint2 _5663 = uint2(int2(floor(_5597 + float2(1.0, 0.0))) + int2(32768));
        uint _5672 = ((_5663.x * 1597334677u) ^ (_5663.y * 3812015801u)) * 1597334677u;
        float _5615 = _5608.x;
        uint2 _5689 = uint2(int2(floor(_5597 + float2(0.0, 1.0))) + int2(32768));
        uint _5698 = ((_5689.x * 1597334677u) ^ (_5689.y * 3812015801u)) * 1597334677u;
        uint2 _5715 = uint2(int2(floor(_5597 + float2(1.0))) + int2(32768));
        uint _5724 = ((_5715.x * 1597334677u) ^ (_5715.y * 3812015801u)) * 1597334677u;
        float _5190 = ((mix(mix(float((_5500 ^ (_5500 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5526 ^ (_5526 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5469), mix(float((_5552 ^ (_5552 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5578 ^ (_5578 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5469), _5462.y) * 0.64999997615814208984375) + (mix(mix(float((_5646 ^ (_5646 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5672 ^ (_5672 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5615), mix(float((_5698 ^ (_5698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5724 ^ (_5724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5615), _5608.y) * 0.3499999940395355224609375)) - 0.5;
        float _5201 = (_609._m38.z * _12716) * smoothstep(0.0, 0.180000007152557373046875, (mix(_5173, _12711.y, 0.3499999940395355224609375) + (_5190 * 0.4000000059604644775390625)) - mix(1.0499999523162841796875, 0.0500000007450580596923828125, _609._m38.z));
        float _5210 = 1.0 - _5201;
        float2 _5213 = in.m_2949.xz * 0.3499999940395355224609375;
        float2 _5743 = floor(_5213);
        float2 _5746 = _5213 - _5743;
        float2 _5754 = (_5746 * _5746) * (float2(3.0) - (_5746 * 2.0));
        uint2 _5783 = uint2(int2(floor(_5743)) + int2(32768));
        uint _5792 = ((_5783.x * 1597334677u) ^ (_5783.y * 3812015801u)) * 1597334677u;
        uint2 _5809 = uint2(int2(floor(_5743 + float2(1.0, 0.0))) + int2(32768));
        uint _5818 = ((_5809.x * 1597334677u) ^ (_5809.y * 3812015801u)) * 1597334677u;
        float _5761 = _5754.x;
        uint2 _5835 = uint2(int2(floor(_5743 + float2(0.0, 1.0))) + int2(32768));
        uint _5844 = ((_5835.x * 1597334677u) ^ (_5835.y * 3812015801u)) * 1597334677u;
        uint2 _5861 = uint2(int2(floor(_5743 + float2(1.0))) + int2(32768));
        uint _5870 = ((_5861.x * 1597334677u) ^ (_5861.y * 3812015801u)) * 1597334677u;
        float2 _5217 = in.m_2949.xz * 1.39999997615814208984375;
        float2 _5889 = floor(_5217);
        float2 _5892 = _5217 - _5889;
        float2 _5900 = (_5892 * _5892) * (float2(3.0) - (_5892 * 2.0));
        uint2 _5929 = uint2(int2(floor(_5889)) + int2(32768));
        uint _5938 = ((_5929.x * 1597334677u) ^ (_5929.y * 3812015801u)) * 1597334677u;
        uint2 _5955 = uint2(int2(floor(_5889 + float2(1.0, 0.0))) + int2(32768));
        uint _5964 = ((_5955.x * 1597334677u) ^ (_5955.y * 3812015801u)) * 1597334677u;
        float _5907 = _5900.x;
        uint2 _5981 = uint2(int2(floor(_5889 + float2(0.0, 1.0))) + int2(32768));
        uint _5990 = ((_5981.x * 1597334677u) ^ (_5981.y * 3812015801u)) * 1597334677u;
        uint2 _6007 = uint2(int2(floor(_5889 + float2(1.0))) + int2(32768));
        uint _6016 = ((_6007.x * 1597334677u) ^ (_6007.y * 3812015801u)) * 1597334677u;
        float _5225 = ((_609._m38.y * 0.85000002384185791015625) - ((mix(mix(float((_5792 ^ (_5792 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5818 ^ (_5818 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5761), mix(float((_5844 ^ (_5844 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5870 ^ (_5870 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5761), _5754.y) * 0.699999988079071044921875) + (mix(mix(float((_5938 ^ (_5938 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5964 ^ (_5964 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5907), mix(float((_5990 ^ (_5990 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6016 ^ (_6016 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5907), _5900.y) * 0.300000011920928955078125))) * 8.3333339691162109375;
        float _5234 = ((fast::clamp(_5225, 0.0, 1.0) * smoothstep(0.939999997615814208984375, 0.9900000095367431640625, _5173)) * _12716) * _5210;
        float3 _12732;
        if (_5234 > 0.0)
        {
            float2 _12724;
            if (_609._m39.y > 0.0)
            {
                float2 _12723;
                _12723 = float2(0.0);
                for (int _12722 = 0; _12722 < 2; )
                {
                    float _6047 = float(_12722);
                    float2 _6052 = (in.m_2949.xz * 2.5) + (float2(0.37000000476837158203125, 0.709999978542327880859375) * _6047);
                    float2 _6054 = floor(_6052);
                    uint2 _6139 = uint2(int2(floor((_6054 + float2(3.099999904632568359375)) + float2(_6047 * 11.0))) + int2(32768));
                    uint _6148 = ((_6139.x * 1597334677u) ^ (_6139.y * 3812015801u)) * 1597334677u;
                    uint2 _6165 = uint2(int2(floor((_6054 + float2(5.69999980926513671875)) + float2(_6047 * 13.0))) + int2(32768));
                    uint _6174 = ((_6165.x * 1597334677u) ^ (_6165.y * 3812015801u)) * 1597334677u;
                    float2 _6078 = fract(_6052) - ((float2(float((_6148 ^ (_6148 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6174 ^ (_6174 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) * 0.5) + float2(0.25));
                    float _6080 = length(_6078);
                    float _6084 = fast::clamp(1.0 - (_6080 * 2.599999904632568359375), 0.0, 1.0);
                    uint2 _6191 = uint2(int2(floor(_6054 + float2(_6047 * 17.0))) + int2(32768));
                    uint _6200 = ((_6191.x * 1597334677u) ^ (_6191.y * 3812015801u)) * 1597334677u;
                    float _6097 = fract((float((_6200 ^ (_6200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05) + (_609._m38.w * (1.0 + (0.12999999523162841796875 * _6047))));
                    _12723 += (((_6078 / float2(fast::max(_6080, 9.9999997473787516355514526367188e-05))) * ((fast::clamp((0.20000000298023223876953125 + (_609._m39.y * 0.800000011920928955078125)) - _6097, 0.0, 1.0) * _6084) * sin(fast::clamp(((_6097 - 1.0) + _6084) * 9.0, 0.0, 3.0) * 3.1415927410125732421875))) * 0.3499999940395355224609375);
                    _12722++;
                    continue;
                }
                _12724 = _12723 * _609._m39.y;
            }
            else
            {
                _12724 = float2(0.0);
            }
            _12732 = fast::normalize(mix(_12711, fast::normalize(_5164 + float3(_12724.x, 0.0, _12724.y)), float3(_5234)));
        }
        else
        {
            _12732 = _12711;
        }
        float3 _12745;
        float3 _12748;
        if (_5201 > 0.0)
        {
            float2 _5279 = _5181 + float2(7.0);
            float2 _6219 = floor(_5279);
            float2 _6222 = _5279 - _6219;
            float2 _6230 = (_6222 * _6222) * (float2(3.0) - (_6222 * 2.0));
            uint2 _6259 = uint2(int2(floor(_6219)) + int2(32768));
            uint _6268 = ((_6259.x * 1597334677u) ^ (_6259.y * 3812015801u)) * 1597334677u;
            uint2 _6285 = uint2(int2(floor(_6219 + float2(1.0, 0.0))) + int2(32768));
            uint _6294 = ((_6285.x * 1597334677u) ^ (_6285.y * 3812015801u)) * 1597334677u;
            float _6237 = _6230.x;
            uint2 _6311 = uint2(int2(floor(_6219 + float2(0.0, 1.0))) + int2(32768));
            uint _6320 = ((_6311.x * 1597334677u) ^ (_6311.y * 3812015801u)) * 1597334677u;
            uint2 _6337 = uint2(int2(floor(_6219 + float2(1.0))) + int2(32768));
            uint _6346 = ((_6337.x * 1597334677u) ^ (_6337.y * 3812015801u)) * 1597334677u;
            float3 _12733;
            if (_609._m39.z > 0.0)
            {
                _12733 = float3(_609._m39.z) * float3(1.0, 0.949999988079071044921875, 0.89999997615814208984375);
            }
            else
            {
                _12733 = float3(0.86000001430511474609375, 0.87999999523162841796875, 0.920000016689300537109375);
            }
            _12748 = mix(_3858, _12733, float3(_5201));
            _12745 = fast::normalize(mix(_12732, fast::normalize(float3(0.0, 1.0, 0.0) + (float3(_5190, 0.0, mix(mix(float((_6268 ^ (_6268 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6294 ^ (_6294 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6237), mix(float((_6320 ^ (_6320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6346 ^ (_6346 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6237), _6230.y) - 0.5) * 0.25)), float3(_5201 * 0.85000002384185791015625)));
        }
        else
        {
            _12748 = _3858;
            _12745 = _12732;
        }
        _13090 = _5234;
        _13030 = _5201;
        _12966 = fast::max(((_609._m38.x * _12716) * mix(0.550000011920928955078125, 1.0, fast::clamp(_5173, 0.0, 1.0))) * _5210, _5234);
        _12747 = _12748;
        _12744 = _12745;
        break;
    } while(false);
    bool _3951 = _3948._m5.w > 0.5;
    float _12749;
    if (_3951)
    {
        _12749 = fast::clamp(_3948._m1.z, 0.0, 1.0);
    }
    else
    {
        _12749 = 0.0;
    }
    bool _3967;
    if (_3951)
    {
        _3967 = !gl_FrontFacing;
    }
    else
    {
        _3967 = _3951;
    }
    float3 _12861;
    if (_3967 && (_12749 <= 0.0))
    {
        _12861 = -_12744;
    }
    else
    {
        _12861 = _12744;
    }
    float3 _3979 = fast::normalize(_609._m4.xyz);
    float3 _3985 = _609._m6.xyz - in.m_2949;
    float3 _3986 = fast::normalize(_3985);
    float3 _3991 = fast::normalize(_3979 + _3986);
    float3 _3997 = _3882 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4002 = in.m_3999.x > 0.5;
    float3 _12960;
    float _13172;
    if ((_609._m5.w > 0.5) && _4002)
    {
        float _6391;
        float _12829;
        float3 _12830;
        do
        {
            int _6383 = int(_609._m21.x);
            _6391 = dot(_609._m20.xyz, in.m_2949) + _609._m20.w;
            int _12752;
            _12752 = 0;
            for (;;)
            {
                bool _6397 = _12752 < (_6383 - 1);
                bool _6405;
                if (_6397)
                {
                    _6405 = _6391 > _609._m16[_12752];
                }
                else
                {
                    _6405 = _6397;
                }
                if (_6405)
                {
                    _12752++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6391 > _609._m16[_12752])
            {
                _12830 = float3(1.0);
                _12829 = 1.0;
                break;
            }
            float _6526;
            bool _6527;
            float _6423 = dot(_3997, _3979);
            float _6429 = sqrt(fast::max(1.0 - (_6423 * _6423), 0.0));
            float _12754;
            do
            {
                _6526 = _609._m25.z;
                _6527 = _6526 <= 0.0;
                if (_6527)
                {
                    _12754 = _609._m22.z;
                    break;
                }
                _12754 = fast::max(_609._m25.w * (length(float3(_609._m14[_12752][0].x, _609._m14[_12752][1].x, _609._m14[_12752][2].x)) / length(float3(_609._m14[0][0].x, _609._m14[0][1].x, _609._m14[0][2].x))), fast::min(_609._m25.w, 1.0));
                break;
            } while(false);
            float _12772;
            do
            {
                float4 _6584 = _609._m14[_12752] * float4(in.m_2949 + (_3997 * (_609._m18[_12752] * (1.0 + (_12754 * _6429)))), 1.0);
                float _6587 = _6584.x;
                bool _6588 = _6587 < 0.0;
                bool _6595;
                if (!_6588)
                {
                    _6595 = _6587 > 1.0;
                }
                else
                {
                    _6595 = _6588;
                }
                bool _6602;
                if (!_6595)
                {
                    _6602 = _6584.y < 0.0;
                }
                else
                {
                    _6602 = _6595;
                }
                bool _6609;
                if (!_6602)
                {
                    _6609 = _6584.y > 1.0;
                }
                else
                {
                    _6609 = _6602;
                }
                if (_6609)
                {
                    _12772 = 1.0;
                    break;
                }
                float2 _6622 = float2(float(_12752 & 1), float(_12752 >> 1)) * _609._m23.xy;
                float _6629 = fast::min(_6584.z, 1.0) - _609._m19[_12752];
                float2 _6652 = _6622 + (_6584.xy * _609._m23.xy);
                float2 _6665 = _609._m22.xy * 0.5;
                float4 _6678 = float4(_6622 + _6665, (_6622 + _609._m23.xy) - _6665);
                float _12770;
                do
                {
                    int _6695 = int(_6526);
                    if (_6695 > 0)
                    {
                        float2 _6729 = _609._m22.xy * _12754;
                        float _6731 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6739 = 1.0 / float(_6695);
                        float _12768;
                        float _12769;
                        float2 _12771;
                        _12771 = float2(cos(_6731), sin(_6731));
                        _12769 = 0.0;
                        _12768 = 0.0;
                        for (int _12767 = 0; _12767 < _6695; )
                        {
                            float _6750 = (float(_12767) + 0.5) * _6739;
                            float _6757 = 1.0 - (0.5 * _6750);
                            float2 _6767 = fast::clamp(_6652 + ((_12771 * sqrt(_6750)) * _6729), _6678.xy, _6678.zw);
                            _12771 = float2((_12771.x * (-0.7373688220977783203125)) - (_12771.y * 0.675490319728851318359375), (_12771.x * 0.675490319728851318359375) + (_12771.y * (-0.7373688220977783203125)));
                            _12769 += _6757;
                            _12768 += (_6757 * spvDepthCast(_627).sample_compare(_627Smplr, float3(_6767, _6629).xy, _6629));
                            _12767++;
                            continue;
                        }
                        _12770 = _12768 / _12769;
                        break;
                    }
                    float _12766;
                    do
                    {
                        int _6843 = int(_609._m22.z);
                        if (_6843 <= 0)
                        {
                            _12766 = spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_6652, _6678.xy, _6678.zw), _6629).xy, _6629);
                            break;
                        }
                        float2 _6866 = (_6652 / _609._m22.xy) + float2(0.5);
                        float2 _6867 = floor(_6866);
                        float2 _6872 = _6866 - _6867;
                        float2 _6875 = _6867 - float2(0.5);
                        bool _6879 = _6843 == 1;
                        spvUnsafeArray<float2, 3> _6827;
                        spvUnsafeArray<float2, 3> _6828;
                        if (_6879)
                        {
                            float2 _6882 = _6872 * 2.0;
                            _6827[0] = float2(3.0) - _6882;
                            _6827[1] = float2(1.0) + _6882;
                            _6828[0] = ((float2(2.0) - _6872) / _6827[0]) - float2(1.0);
                            _6828[1] = (_6872 / _6827[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6909 = _6872 * 3.0;
                            _6827[0] = float2(4.0) - _6909;
                            _6827[1] = float2(7.0);
                            _6827[2] = float2(1.0) + _6909;
                            _6828[0] = ((float2(3.0) - (_6872 * 2.0)) / _6827[0]) - float2(2.0);
                            _6828[1] = (float2(3.0) + _6872) / _6827[1];
                            _6828[2] = (_6872 / _6827[2]) + float2(2.0);
                        }
                        int _14285 = _6879 ? 2 : 3;
                        int _12756;
                        float _12759;
                        _12759 = 0.0;
                        _12756 = 0;
                        float _12765;
                        for (; _12756 < _14285; _12759 = _12765, _12756++)
                        {
                            _12765 = _12759;
                            for (int _12762 = 0; _12762 < _14285; )
                            {
                                float2 _6971 = fast::clamp(_609._m22.xy * (_6875 + float2(_6828[_12762].x, _6828[_12756].y)), _6678.xy, _6678.zw);
                                _12765 += ((_6827[_12762].x * _6827[_12756].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(_6971, _6629).xy, _6629));
                                _12762++;
                                continue;
                            }
                        }
                        _12766 = _12759 * (_6879 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _12770 = _12766;
                    break;
                } while(false);
                _12772 = _12770;
                break;
            } while(false);
            float3 _12824;
            float _12827;
            if (_6391 > _609._m17[_12752])
            {
                float _6465 = (_6391 - _609._m17[_12752]) / (_609._m16[_12752] - _609._m17[_12752]);
                int _6467 = _12752 + 1;
                float3 _12825;
                float _12828;
                if (_6467 < _6383)
                {
                    float _12783;
                    do
                    {
                        if (_6527)
                        {
                            _12783 = _609._m22.z;
                            break;
                        }
                        _12783 = fast::max(_609._m25.w * (length(float3(_609._m14[_6467][0].x, _609._m14[_6467][1].x, _609._m14[_6467][2].x)) / length(float3(_609._m14[0][0].x, _609._m14[0][1].x, _609._m14[0][2].x))), fast::min(_609._m25.w, 1.0));
                        break;
                    } while(false);
                    float _12802;
                    do
                    {
                        float4 _7070 = _609._m14[_6467] * float4(in.m_2949 + (_3997 * (_609._m18[_6467] * (1.0 + (_12783 * _6429)))), 1.0);
                        float _7073 = _7070.x;
                        bool _7074 = _7073 < 0.0;
                        bool _7081;
                        if (!_7074)
                        {
                            _7081 = _7073 > 1.0;
                        }
                        else
                        {
                            _7081 = _7074;
                        }
                        bool _7088;
                        if (!_7081)
                        {
                            _7088 = _7070.y < 0.0;
                        }
                        else
                        {
                            _7088 = _7081;
                        }
                        bool _7095;
                        if (!_7088)
                        {
                            _7095 = _7070.y > 1.0;
                        }
                        else
                        {
                            _7095 = _7088;
                        }
                        if (_7095)
                        {
                            _12802 = 1.0;
                            break;
                        }
                        float2 _7108 = float2(float(_6467 & 1), float(_6467 >> 1)) * _609._m23.xy;
                        float _7115 = fast::min(_7070.z, 1.0) - _609._m19[_6467];
                        float2 _7138 = _7108 + (_7070.xy * _609._m23.xy);
                        float2 _7151 = _609._m22.xy * 0.5;
                        float4 _7164 = float4(_7108 + _7151, (_7108 + _609._m23.xy) - _7151);
                        float _12800;
                        do
                        {
                            int _7181 = int(_6526);
                            if (_7181 > 0)
                            {
                                float2 _7215 = _609._m22.xy * _12783;
                                float _7217 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7225 = 1.0 / float(_7181);
                                float _12798;
                                float _12799;
                                float2 _12801;
                                _12801 = float2(cos(_7217), sin(_7217));
                                _12799 = 0.0;
                                _12798 = 0.0;
                                for (int _12797 = 0; _12797 < _7181; )
                                {
                                    float _7236 = (float(_12797) + 0.5) * _7225;
                                    float _7243 = 1.0 - (0.5 * _7236);
                                    float2 _7253 = fast::clamp(_7138 + ((_12801 * sqrt(_7236)) * _7215), _7164.xy, _7164.zw);
                                    _12801 = float2((_12801.x * (-0.7373688220977783203125)) - (_12801.y * 0.675490319728851318359375), (_12801.x * 0.675490319728851318359375) + (_12801.y * (-0.7373688220977783203125)));
                                    _12799 += _7243;
                                    _12798 += (_7243 * spvDepthCast(_627).sample_compare(_627Smplr, float3(_7253, _7115).xy, _7115));
                                    _12797++;
                                    continue;
                                }
                                _12800 = _12798 / _12799;
                                break;
                            }
                            float _12796;
                            do
                            {
                                int _7329 = int(_609._m22.z);
                                if (_7329 <= 0)
                                {
                                    _12796 = spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_7138, _7164.xy, _7164.zw), _7115).xy, _7115);
                                    break;
                                }
                                float2 _7352 = (_7138 / _609._m22.xy) + float2(0.5);
                                float2 _7353 = floor(_7352);
                                float2 _7358 = _7352 - _7353;
                                float2 _7361 = _7353 - float2(0.5);
                                bool _7365 = _7329 == 1;
                                spvUnsafeArray<float2, 3> _7313;
                                spvUnsafeArray<float2, 3> _7314;
                                if (_7365)
                                {
                                    float2 _7368 = _7358 * 2.0;
                                    _7313[0] = float2(3.0) - _7368;
                                    _7313[1] = float2(1.0) + _7368;
                                    _7314[0] = ((float2(2.0) - _7358) / _7313[0]) - float2(1.0);
                                    _7314[1] = (_7358 / _7313[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7395 = _7358 * 3.0;
                                    _7313[0] = float2(4.0) - _7395;
                                    _7313[1] = float2(7.0);
                                    _7313[2] = float2(1.0) + _7395;
                                    _7314[0] = ((float2(3.0) - (_7358 * 2.0)) / _7313[0]) - float2(2.0);
                                    _7314[1] = (float2(3.0) + _7358) / _7313[1];
                                    _7314[2] = (_7358 / _7313[2]) + float2(2.0);
                                }
                                int _14287 = _7365 ? 2 : 3;
                                int _12786;
                                float _12789;
                                _12789 = 0.0;
                                _12786 = 0;
                                float _12795;
                                for (; _12786 < _14287; _12789 = _12795, _12786++)
                                {
                                    _12795 = _12789;
                                    for (int _12792 = 0; _12792 < _14287; )
                                    {
                                        float2 _7457 = fast::clamp(_609._m22.xy * (_7361 + float2(_7314[_12792].x, _7314[_12786].y)), _7164.xy, _7164.zw);
                                        _12795 += ((_7313[_12792].x * _7313[_12786].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(_7457, _7115).xy, _7115));
                                        _12792++;
                                        continue;
                                    }
                                }
                                _12796 = _12789 * (_7365 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12800 = _12796;
                            break;
                        } while(false);
                        _12802 = _12800;
                        break;
                    } while(false);
                    _12828 = mix(_12772, _12802, _6465);
                    _12825 = mix(_1203[_12752], _1203[_6467], float3(_6465));
                }
                else
                {
                    _12828 = mix(_12772, 1.0, _6465);
                    _12825 = _1203[_12752];
                }
                _12827 = _12828;
                _12824 = _12825;
            }
            else
            {
                _12827 = _12772;
                _12824 = _1203[_12752];
            }
            _12830 = select(float3(1.0), _12824, bool3(_609._m22.w > 0.5));
            _12829 = _12827;
            break;
        } while(false);
        float _13173;
        if (_12829 > 0.0)
        {
            float _12910;
            do
            {
                float _7518 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_12861, _3979));
                if ((_609._m21.y < 0.5) || (_7518 <= 0.0))
                {
                    _12910 = 1.0;
                    break;
                }
                int _7529 = int(_609._m24.w);
                int2 _7532 = int2(gl_FragCoord.xy);
                float2 _7539 = float2(_7532) / float2(float(1 << _7529));
                int2 _7543 = _7532 >> int2(_7529);
                int _7546 = int(_609._m21.y);
                float _7557 = (0.004999999888241291046142578125 * _6391) + 0.001000000047497451305389404296875;
                float _7559 = 0.100000001490116119384765625 * _6391;
                float _12888;
                float _12889;
                float _12890;
                _12890 = 0.0;
                _12889 = 255.0;
                _12888 = 0.0;
                float _12896;
                float _12901;
                float _12905;
                float _14161;
                int _12887 = -1;
                float _12897 = _7559;
                for (; _12887 <= 1; _12890 = _12901, _12889 = _14161, _12888 = _12905, _12887++, _12897 = _12896)
                {
                    _12905 = _12888;
                    _12901 = _12890;
                    _12896 = _12897;
                    _14161 = _12889;
                    float _14162;
                    float _14170;
                    float _14172;
                    float _14173;
                    for (int _12892 = -1; _12892 <= 1; _12905 = _14173, _12901 = _14172, _12896 = _14170, _12892++, _14161 = _14162)
                    {
                        int2 _7574 = _7543 + int2(_12892, _12887);
                        int _7576 = _7574.x;
                        bool _7577 = _7576 < 0;
                        bool _7584;
                        if (!_7577)
                        {
                            _7584 = _7574.y < 0;
                        }
                        else
                        {
                            _7584 = _7577;
                        }
                        bool _7592;
                        if (!_7584)
                        {
                            _7592 = _7576 >= _7546;
                        }
                        else
                        {
                            _7592 = _7584;
                        }
                        if (_7592)
                        {
                            _14173 = _12905;
                            _14172 = _12901;
                            _14170 = _12896;
                            _14162 = _14161;
                            continue;
                        }
                        float2 _7601 = fast::max(float2(1.5) - abs(_7539 - float2(_7574)), float2(0.0));
                        float _7606 = _7601.x * _7601.y;
                        int _7613 = (_7574.y * _7546) + _7576;
                        float _7621 = abs(as_type<float>(_1723._m0[_7613] & 4294967040u) - _6391);
                        bool _7624 = _7621 < _12896;
                        float _14165;
                        if (_7624)
                        {
                            _14165 = float(_1723._m0[_7613] & 255u);
                        }
                        else
                        {
                            _14165 = _14161;
                        }
                        float _14291 = _7624 ? _7621 : _12896;
                        if ((_7606 <= 0.0) || (_7621 > _7557))
                        {
                            _14173 = _12905;
                            _14172 = _12901;
                            _14170 = _14291;
                            _14162 = _14165;
                            continue;
                        }
                        _14173 = _12905 + _7606;
                        _14172 = _12901 + (_7606 * float(_1723._m0[_7613] & 255u));
                        _14170 = _14291;
                        _14162 = _14165;
                    }
                }
                float _12891;
                if (_12888 > 0.0)
                {
                    _12891 = _12890 / (255.0 * _12888);
                }
                else
                {
                    _12891 = _12889 * 0.0039215688593685626983642578125;
                }
                _12910 = mix(1.0, _12891, _7518);
                break;
            } while(false);
            _13173 = _12829 * _12910;
        }
        else
        {
            _13173 = _12829;
        }
        _13172 = _13173;
        _12960 = _12747 * _12830;
    }
    else
    {
        _13172 = 1.0;
        _12960 = _12747;
    }
    float3 _4041 = _609._m5.xyz * _609._m4.w;
    float _4048 = abs(in.m_3884.w);
    float _13263;
    if (_4048 > 0.0)
    {
        _13263 = fast::min(_4048, 1.0);
    }
    else
    {
        _13263 = 1.0;
    }
    float3 _13794;
    float3 _13799;
    if (!_3951)
    {
        float3 _7678 = _12960 * mix(1.0, 0.550000011920928955078125, _12966);
        float _4068 = dot(_12861, _3979);
        float3 _13647;
        if (_609._m29.x > 0.5)
        {
            float _7736 = (_609._m29.z * _12861.x) - (_609._m29.w * _12861.z);
            float _7749 = (_609._m29.w * _12861.x) + (_609._m29.z * _12861.z);
            float _7767 = 1.09254801273345947265625 * _7736;
            spvUnsafeArray<float, 9> _12274 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12861.y, 0.48860299587249755859375 * _7749, 0.48860299587249755859375 * _7736, _7767 * _12861.y, (1.09254801273345947265625 * _12861.y) * _7749, 0.3153919875621795654296875 * (((3.0 * _7749) * _7749) - 1.0), _7767 * _7749, 0.546274006366729736328125 * ((_7736 * _7736) - (_12861.y * _12861.y)) });
            spvUnsafeArray<float, 9> _7681 = _12274;
            float3 _13646;
            _13646 = float3(0.0);
            for (int _13645 = 0; _13645 < 9; )
            {
                _13646 += (_3235.read(uint2((int2(496, 256) + int2(_13645, 0))), 0).xyz * _7681[_13645]);
                _13645++;
                continue;
            }
            _13647 = fast::max(_13646, float3(0.0)) * _609._m29.y;
        }
        else
        {
            _13647 = mix(_609._m9.xyz, _609._m8.xyz, float3((_12861.y * 0.5) + 0.5)) * _609._m8.w;
        }
        float3 _4118 = (_7678 * ((_13647 * _13263) + ((_4041 * fast::max(_4068, 0.0)) * _13172))) + ((_4041 * ((powr(fast::max(dot(_12861, _3991), 0.0), _3948._m1.w) * _3948._m1.z) * step(0.0, _4068))) * _13172);
        bool _13696;
        float _13719;
        float3 _13728;
        float _13747;
        do
        {
            if (_609._m35.x < 0.5)
            {
                _13747 = 1.0;
                _13728 = float3(0.0);
                _13719 = 1.0;
                _13696 = false;
                break;
            }
            int _7875 = int(_609._m35.x);
            int _7878 = int(_609._m35.y);
            int _7881 = _7875 * _7878;
            int _8138 = int(_609._m35.w + 0.5);
            float _7891 = float(1 << int(_609._m35.z));
            float2 _7893 = float2(int2(gl_FragCoord.xy)) / float2(_7891);
            int2 _7896 = int2(floor(_7893));
            float2 _7900 = _7893 - float2(_7896);
            float _7906 = length(_3985);
            float _7911 = fwidth(_7906);
            float _7919 = ((0.00999999977648258209228515625 * _7906) + 0.00999999977648258209228515625) + ((1.5 * _7911) * _7891);
            float _13655;
            float _13656;
            float3 _13659;
            float _13662;
            _13662 = 0.0;
            _13659 = float3(0.0);
            _13656 = 0.0;
            _13655 = 0.0;
            float _14202;
            float _14207;
            float3 _14216;
            float _14219;
            for (int _13654 = 0; _13654 < 4; _13662 = _14219, _13659 = _14216, _13656 = _14207, _13655 = _14202, _13654++)
            {
                int2 _7929 = int2(_13654 & 1, _13654 >> 1);
                int2 _7938 = min((_7896 + _7929), int2(_7875 - 1, _7878 - 1));
                int _7945 = (_7938.y * _7875) + _7938.x;
                if (abs(as_type<float>(_1984._m0[_7945] & 4294967040u) - _7906) > _7919)
                {
                    _14219 = _13662;
                    _14216 = _13659;
                    _14207 = _13656;
                    _14202 = _13655;
                    continue;
                }
                float2 _7964 = mix(float2(1.0) - _7900, _7900, float2(_7929));
                float _7970 = fast::max(_7964.x * _7964.y, 0.00999999977648258209228515625);
                float3 _14218;
                float _14221;
                if ((_8138 & 2) != 0)
                {
                    int _8005 = (2 * _7881) + _7945;
                    _14221 = _13662 + (_7970 * as_type<float>(_1984._m0[(3 * _7881) + _7945]));
                    _14218 = _13659 + ((float3(float(_1984._m0[_8005] & 511u), float((_1984._m0[_8005] >> uint(9)) & 511u), float((_1984._m0[_8005] >> uint(18)) & 511u)) * exp2(float(int(_1984._m0[_8005] >> uint(27)) - 24))) * _7970);
                }
                else
                {
                    _14221 = _13662;
                    _14218 = _13659;
                }
                _14219 = _14221;
                _14216 = _14218;
                _14207 = _13656 + (_7970 * float(_1984._m0[_7945] & 255u));
                _14202 = _13655 + _7970;
            }
            if (_13655 < 9.9999997473787516355514526367188e-05)
            {
                _13747 = 1.0;
                _13728 = float3(0.0);
                _13719 = 1.0;
                _13696 = false;
                break;
            }
            _13747 = _13656 / (255.0 * _13655);
            _13728 = _13659 / float3(_13655);
            _13719 = _13662 / _13655;
            _13696 = true;
            break;
        } while(false);
        float3 _13796;
        if (_13696)
        {
            float3 _13768;
            do
            {
                int _8303 = int(_609._m35.w + 0.5);
                float3 _13767;
                if ((_8303 & 1) != 0)
                {
                    _13767 = fast::max(float3(_13747), ((((((_7678 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _13747) + ((_7678 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _13747) + ((_7678 * 2.755199909210205078125) + float3(0.69029998779296875))) * _13747);
                }
                else
                {
                    _13767 = float3(1.0);
                }
                float3 _8277 = _13647 * _13767;
                if ((_8303 & 2) == 0)
                {
                    _13768 = _8277;
                    break;
                }
                _13768 = mix(_8277, _13728 + (_8277 * _13719), float3(_609._m36.y));
                break;
            } while(false);
            _13796 = _4118 + ((_7678 * (_13768 - _13647)) * _13263);
        }
        else
        {
            _13796 = _4118;
        }
        float3 _13795;
        if (_609._m13.w > 0.5)
        {
            float2 _8362 = fast::clamp(floor(gl_FragCoord.xy * _609._m12.xy), float2(0.0), _609._m13.xy - float2(1.0));
            uint _8390 = uint((((fast::clamp(floor((log2(fast::max(dot(_609._m11.xyz, in.m_2949) + _609._m11.w, 9.9999999747524270787835121154785e-07)) * _609._m12.z) + _609._m12.w), 0.0, _609._m13.z - 1.0) * _609._m13.y) + _8362.y) * _609._m13.x) + _8362.x);
            uint _8392 = _8390 >> uint(2);
            uint _8394 = _8390 & 3u;
            uint _8398 = _3595._m0[_8392][_8394] & 65535u;
            uint _8400 = _3595._m0[_8392][_8394] >> uint(16);
            float3 _13797;
            _13797 = _13796;
            float3 _4223;
            spvUnsafeArray<float2, 3> _8964;
            spvUnsafeArray<float2, 3> _8965;
            spvUnsafeArray<float2, 3> _9327;
            spvUnsafeArray<float2, 3> _9328;
            for (uint _13793 = _8398; _13793 < (_8398 + _8400); _13797 = _4223, _13793++)
            {
                uint _8406 = _13793 / 3u;
                uint _8419 = (_3616._m0[_8406 >> uint(2)][_8406 & 3u] >> ((_13793 - (_8406 * 3u)) * 10u)) & 1023u;
                float3 _8436 = _3460._m0[_8419].xyz - in.m_2949;
                float _8439 = dot(_8436, _8436);
                float _8443 = _8439 * _3460._m0[_8419].w;
                float _8448 = fast::clamp(1.0 - (_8443 * _8443), 0.0, 1.0);
                float3 _8453 = _8436 * rsqrt(fast::max(_8439, 9.9999999392252902907785028219223e-09));
                float _8471 = fast::clamp((dot(-_8453, _3501._m0[_8419].xyz) * _3493._m0[_8419].w) + _3501._m0[_8419].w, 0.0, 1.0);
                float3 _8484 = _3493._m0[_8419].xyz * ((((_8448 * _8448) * _8471) * _8471) / fast::max(_8439, 9.9999997473787516355514526367188e-05));
                float3 _14112;
                if (_4002)
                {
                    float _14033;
                    do
                    {
                        uint _8522 = uint(_609._m21.z);
                        if (_8419 < _8522)
                        {
                            float _8544 = _609._m26[_8419].z * fast::max((_609._m15[_8419] * float4(in.m_2949, 1.0)).w, 0.0);
                            float4 _8568 = _609._m15[_8419] * float4((in.m_2949 + (_3997 * (_8544 * _609._m25.x))) + (_8453 * (_8544 * _609._m25.y)), 1.0);
                            float _8570 = _8568.w;
                            if (_8570 <= 0.0)
                            {
                                _14033 = 1.0;
                                break;
                            }
                            float3 _8579 = _8568.xyz / float3(_8570);
                            float _8581 = _8579.x;
                            bool _8582 = _8581 < 0.0;
                            bool _8589;
                            if (!_8582)
                            {
                                _8589 = _8581 > 1.0;
                            }
                            else
                            {
                                _8589 = _8582;
                            }
                            bool _8596;
                            if (!_8589)
                            {
                                _8596 = _8579.y < 0.0;
                            }
                            else
                            {
                                _8596 = _8589;
                            }
                            bool _8603;
                            if (!_8596)
                            {
                                _8603 = _8579.y > 1.0;
                            }
                            else
                            {
                                _8603 = _8596;
                            }
                            bool _8610;
                            if (!_8603)
                            {
                                _8610 = _8579.z > 1.0;
                            }
                            else
                            {
                                _8610 = _8603;
                            }
                            if (_8610)
                            {
                                _14033 = 1.0;
                                break;
                            }
                            float _8616 = _8579.z;
                            float2 _8789 = _609._m26[_8419].xy + (_8579.xy * _609._m23.zw);
                            float2 _8802 = _609._m22.xy * 0.5;
                            float4 _8815 = float4(_609._m26[_8419].xy + _8802, (_609._m26[_8419].xy + _609._m23.zw) - _8802);
                            float _14031;
                            do
                            {
                                int _8832 = int(_609._m25.z);
                                if (_8832 > 0)
                                {
                                    float2 _8866 = _609._m22.xy * _609._m25.w;
                                    float _8868 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8876 = 1.0 / float(_8832);
                                    float _14029;
                                    float _14030;
                                    float2 _14032;
                                    _14032 = float2(cos(_8868), sin(_8868));
                                    _14030 = 0.0;
                                    _14029 = 0.0;
                                    for (int _14028 = 0; _14028 < _8832; )
                                    {
                                        float _8887 = (float(_14028) + 0.5) * _8876;
                                        float2 _8891 = _14032 * sqrt(_8887);
                                        float _8894 = 1.0 - (0.5 * _8887);
                                        _14032 = float2((_14032.x * (-0.7373688220977783203125)) - (_14032.y * 0.675490319728851318359375), (_14032.x * 0.675490319728851318359375) + (_14032.y * (-0.7373688220977783203125)));
                                        _14030 += _8894;
                                        _14029 += (_8894 * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_8789 + (_8891 * _8866), _8815.xy, _8815.zw), _8616).xy, _8616));
                                        _14028++;
                                        continue;
                                    }
                                    _14031 = _14029 / _14030;
                                    break;
                                }
                                float _14027;
                                do
                                {
                                    int _8980 = int(_609._m22.z);
                                    if (_8980 <= 0)
                                    {
                                        float2 _8990 = fast::clamp(_8789, _8815.xy, _8815.zw);
                                        _14027 = spvDepthCast(_627).sample_compare(_627Smplr, float3(_8990, _8616).xy, _8616);
                                        break;
                                    }
                                    float2 _9003 = (_8789 / _609._m22.xy) + float2(0.5);
                                    float2 _9004 = floor(_9003);
                                    float2 _9009 = _9003 - _9004;
                                    float2 _9012 = _9004 - float2(0.5);
                                    bool _9016 = _8980 == 1;
                                    if (_9016)
                                    {
                                        float2 _9019 = _9009 * 2.0;
                                        _8964[0] = float2(3.0) - _9019;
                                        _8964[1] = float2(1.0) + _9019;
                                        _8965[0] = ((float2(2.0) - _9009) / _8964[0]) - float2(1.0);
                                        _8965[1] = (_9009 / _8964[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9046 = _9009 * 3.0;
                                        _8964[0] = float2(4.0) - _9046;
                                        _8964[1] = float2(7.0);
                                        _8964[2] = float2(1.0) + _9046;
                                        _8965[0] = ((float2(3.0) - (_9009 * 2.0)) / _8964[0]) - float2(2.0);
                                        _8965[1] = (float2(3.0) + _9009) / _8964[1];
                                        _8965[2] = (_9009 / _8964[2]) + float2(2.0);
                                    }
                                    int _14293 = _9016 ? 2 : 3;
                                    int _14017;
                                    float _14020;
                                    _14020 = 0.0;
                                    _14017 = 0;
                                    float _14026;
                                    for (; _14017 < _14293; _14020 = _14026, _14017++)
                                    {
                                        _14026 = _14020;
                                        for (int _14023 = 0; _14023 < _14293; )
                                        {
                                            _14026 += ((_8964[_14023].x * _8964[_14017].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_609._m22.xy * (_9012 + float2(_8965[_14023].x, _8965[_14017].y)), _8815.xy, _8815.zw), _8616).xy, _8616));
                                            _14023++;
                                            continue;
                                        }
                                    }
                                    _14027 = _14020 * (_9016 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _14031 = _14027;
                                break;
                            } while(false);
                            _14033 = _14031;
                            break;
                        }
                        uint _8628 = _8419 - _8522;
                        if (_8628 >= uint(_609._m21.w))
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float _8649 = _609._m27[_8628].w * length(in.m_2949 - _609._m27[_8628].xyz);
                        float3 _8667 = ((in.m_2949 + (_3997 * (_8649 * _609._m25.x))) + (_8453 * (_8649 * _609._m25.y))) - _609._m27[_8628].xyz;
                        float3 _8669 = abs(_8667);
                        float _8671 = _8669.x;
                        float _8673 = _8669.y;
                        bool _8674 = _8671 >= _8673;
                        bool _8682;
                        if (_8674)
                        {
                            _8682 = _8671 >= _8669.z;
                        }
                        else
                        {
                            _8682 = _8674;
                        }
                        float _13997;
                        int _13999;
                        if (_8682)
                        {
                            _13999 = (_8667.x > 0.0) ? 0 : 1;
                            _13997 = _8671;
                        }
                        else
                        {
                            float _8694 = _8669.z;
                            bool _8695 = _8673 >= _8694;
                            int _14000;
                            if (_8695)
                            {
                                _14000 = (_8667.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _14000 = (_8667.z > 0.0) ? 4 : 5;
                            }
                            _13999 = _14000;
                            _13997 = _8695 ? _8673 : _8694;
                        }
                        if (_13997 <= 0.0)
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float2 _8732 = float2(dot(_8667, _1519[_13999]), dot(_8667, _1528[_13999])) / float2(_13997 * _609._m24.z);
                        float _8739 = _609._m28[_8628].z + (_609._m28[_8628].w / _13997);
                        if (_8739 > 1.0)
                        {
                            _14033 = 1.0;
                            break;
                        }
                        float2 _8757 = _609._m28[_8628].xy + (float2(float(spvSMod(_13999, 3)), float(_13999 / 3)) * _609._m24.xy);
                        float2 _9152 = _8757 + (float2(0.5 + (0.5 * _8732.x), 0.5 - (0.5 * _8732.y)) * _609._m24.xy);
                        float2 _9165 = _609._m22.xy * 0.5;
                        float4 _9178 = float4(_8757 + _9165, (_8757 + _609._m24.xy) - _9165);
                        float _14015;
                        do
                        {
                            int _9195 = int(_609._m25.z);
                            if (_9195 > 0)
                            {
                                float2 _9229 = _609._m22.xy * _609._m25.w;
                                float _9231 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9239 = 1.0 / float(_9195);
                                float _14013;
                                float _14014;
                                float2 _14016;
                                _14016 = float2(cos(_9231), sin(_9231));
                                _14014 = 0.0;
                                _14013 = 0.0;
                                for (int _14012 = 0; _14012 < _9195; )
                                {
                                    float _9250 = (float(_14012) + 0.5) * _9239;
                                    float2 _9254 = _14016 * sqrt(_9250);
                                    float _9257 = 1.0 - (0.5 * _9250);
                                    _14016 = float2((_14016.x * (-0.7373688220977783203125)) - (_14016.y * 0.675490319728851318359375), (_14016.x * 0.675490319728851318359375) + (_14016.y * (-0.7373688220977783203125)));
                                    _14014 += _9257;
                                    _14013 += (_9257 * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_9152 + (_9254 * _9229), _9178.xy, _9178.zw), _8739).xy, _8739));
                                    _14012++;
                                    continue;
                                }
                                _14015 = _14013 / _14014;
                                break;
                            }
                            float _14011;
                            do
                            {
                                int _9343 = int(_609._m22.z);
                                if (_9343 <= 0)
                                {
                                    _14011 = spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_9152, _9178.xy, _9178.zw), _8739).xy, _8739);
                                    break;
                                }
                                float2 _9366 = (_9152 / _609._m22.xy) + float2(0.5);
                                float2 _9367 = floor(_9366);
                                float2 _9372 = _9366 - _9367;
                                float2 _9375 = _9367 - float2(0.5);
                                bool _9379 = _9343 == 1;
                                if (_9379)
                                {
                                    float2 _9382 = _9372 * 2.0;
                                    _9327[0] = float2(3.0) - _9382;
                                    _9327[1] = float2(1.0) + _9382;
                                    _9328[0] = ((float2(2.0) - _9372) / _9327[0]) - float2(1.0);
                                    _9328[1] = (_9372 / _9327[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9409 = _9372 * 3.0;
                                    _9327[0] = float2(4.0) - _9409;
                                    _9327[1] = float2(7.0);
                                    _9327[2] = float2(1.0) + _9409;
                                    _9328[0] = ((float2(3.0) - (_9372 * 2.0)) / _9327[0]) - float2(2.0);
                                    _9328[1] = (float2(3.0) + _9372) / _9327[1];
                                    _9328[2] = (_9372 / _9327[2]) + float2(2.0);
                                }
                                int _14296 = _9379 ? 2 : 3;
                                int _14001;
                                float _14004;
                                _14004 = 0.0;
                                _14001 = 0;
                                float _14010;
                                for (; _14001 < _14296; _14004 = _14010, _14001++)
                                {
                                    _14010 = _14004;
                                    for (int _14007 = 0; _14007 < _14296; )
                                    {
                                        _14010 += ((_9327[_14007].x * _9327[_14001].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_609._m22.xy * (_9375 + float2(_9328[_14007].x, _9328[_14001].y)), _9178.xy, _9178.zw), _8739).xy, _8739));
                                        _14007++;
                                        continue;
                                    }
                                }
                                _14011 = _14004 * (_9379 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _14015 = _14011;
                            break;
                        } while(false);
                        _14033 = _14015;
                        break;
                    } while(false);
                    _14112 = _8484 * _14033;
                }
                else
                {
                    _14112 = _8484;
                }
                float _4194 = dot(_12861, _8453);
                _4223 = _13797 + (((_7678 * fast::max(_4194, 0.0)) * _14112) + (_14112 * ((powr(fast::max(dot(_12861, fast::normalize(_8453 + _3986)), 0.0), _3948._m1.w) * _3948._m1.z) * step(0.0, _4194))));
            }
            _13795 = _13797;
        }
        else
        {
            _13795 = _13796;
        }
        _13799 = _7678;
        _13794 = _13795;
    }
    else
    {
        float _4229 = fast::clamp(_293._m0[2].x, 0.0, 1.0);
        float _4232 = fast::clamp(_293._m0[1].w, 0.04500000178813934326171875, 1.0);
        float3 _13147;
        float _13148;
        float _13149;
        do
        {
            if ((_12966 + _13030) <= 0.0)
            {
                _13149 = _4232;
                _13148 = _4229;
                _13147 = _12960;
                break;
            }
            float _9522 = mix(1.0, 0.20000000298023223876953125, (1.0 - _4229) * fast::clamp((_4232 - 0.5) * 2.5, 0.0, 1.0));
            float _9533 = _4232 * mix(1.0, _9522, 0.5 * _12966);
            _13149 = fast::clamp(mix(mix(mix(_9533, fast::min(_9533, 0.300000011920928955078125), _12966 * 0.60000002384185791015625), 0.02999999932944774627685546875, _13090), 0.75, _13030), 0.04500000178813934326171875, 1.0);
            _13148 = mix(mix(_4229, 0.0, _13090), 0.0, _13030);
            _13147 = (_12960 * mix(1.0, _9522, _12966)) * mix(1.0, 0.699999988079071044921875, _13090);
            break;
        } while(false);
        float _4246 = _13149 * _13149;
        float3 _4251 = _13147 * (1.0 - _13148);
        float3 _4257 = mix(float3(0.039999999105930328369140625), _13147, float3(_13148));
        bool _4261 = _12749 > 0.0;
        float3 _13162;
        if (_4261)
        {
            float3 _4266 = dfdx(in.m_2949);
            float3 _4268 = dfdy(in.m_2949);
            float3 _4269 = cross(_4266, _4268);
            float3 _13163;
            if (dot(_4269, _4269) > 9.9999996826552253889678874634872e-21)
            {
                _13163 = fast::normalize((fast::normalize(_4269) * ((dot(_4269, _3986) < 0.0) ? (-1.0) : 1.0)) + (_12861 - _3882));
            }
            else
            {
                _13163 = _12861;
            }
            _13162 = _13163;
        }
        else
        {
            _13162 = _12861;
        }
        float _4295 = fast::max(dot(_13162, _3986), 9.9999997473787516355514526367188e-05);
        float _4304 = dot(_13162, _3979);
        float _4305 = fast::clamp(_4304, 0.0, 1.0);
        float _4310 = fast::clamp(dot(_13162, _3991), 0.0, 1.0);
        float _4315 = fast::clamp(dot(_3986, _3991), 0.0, 1.0);
        float _13166;
        float _13167;
        if (_4261)
        {
            _13167 = fast::max(_4295, 0.5);
            _13166 = fast::max(_4315, 0.5);
        }
        else
        {
            _13167 = _4295;
            _13166 = _4315;
        }
        float3 _9567 = float3(1.0) - _4257;
        float3 _9570 = _4257 + (_9567 * powr(1.0 - _13166, 5.0));
        float _9577 = _4246 * _4246;
        float _9582 = _9577 - 1.0;
        float _9584 = ((_4310 * _4310) * _9582) + 1.0;
        float _9604 = 1.0 - _9577;
        float _9608 = sqrt(((_13167 * _13167) * _9604) + _9577);
        float3 _4361 = (((((float3(1.0) - _9570) * _4251) * fast::clamp(dot(_12861, _3979), 0.0, 1.0)) + (((_9570 * ((_9577 / ((3.1415927410125732421875 * _9584) * _9584)) * (0.5 / fast::max((_4305 * _9608) + (_13167 * sqrt(((_4305 * _4305) * _9604) + _9577)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4305)) * _4041) * _13172;
        float3 _13277;
        if (_4261)
        {
            _13277 = _4361 + (((((_4251 * _4041) * _13172) * _12749) * fast::clamp(-_4304, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3986, _3979), 0.0, 1.0), 3.0))));
        }
        else
        {
            _13277 = _4361;
        }
        float3 _13203;
        float2 _13227;
        float3 _13239;
        if (_609._m29.x > 0.5)
        {
            float4 _9641 = _3340.sample(_3342, (((float2(_13167, _13149) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _9700 = (_609._m29.z * _12861.x) - (_609._m29.w * _12861.z);
            float _9713 = (_609._m29.w * _12861.x) + (_609._m29.z * _12861.z);
            float _9731 = 1.09254801273345947265625 * _9700;
            spvUnsafeArray<float, 9> _12255 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12861.y, 0.48860299587249755859375 * _9713, 0.48860299587249755859375 * _9700, _9731 * _12861.y, (1.09254801273345947265625 * _12861.y) * _9713, 0.3153919875621795654296875 * (((3.0 * _9713) * _9713) - 1.0), _9731 * _9713, 0.546274006366729736328125 * ((_9700 * _9700) - (_12861.y * _12861.y)) });
            spvUnsafeArray<float, 9> _9645 = _12255;
            float3 _13185;
            _13185 = float3(0.0);
            for (int _13184 = 0; _13184 < 9; )
            {
                _13185 += (_3235.read(uint2((int2(496, 256) + int2(_13184, 0))), 0).xyz * _9645[_13184]);
                _13184++;
                continue;
            }
            float3 _4413 = reflect(-_3986, _13162);
            float _9826 = _4413.x;
            float _9831 = _4413.z;
            float2 _9863 = float2((precise::atan2((_609._m29.z * _9826) - (_609._m29.w * _9831), -((_609._m29.w * _9826) + (_609._m29.z * _9831))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4413.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _9795 = _13149 * 5.0;
            int _9798 = min(int(_9795), 4);
            float2 _9884 = (_9863 * float2(_3296[_9798].zw)) - float2(0.5);
            float2 _9886 = floor(_9884);
            float2 _9889 = _9884 - _9886;
            int _9892 = int(_9886.x);
            int _9895 = int(_9886.y);
            int _13188;
            if (_9892 < 0)
            {
                _13188 = _9892 + _3296[_9798].z;
            }
            else
            {
                _13188 = _9892;
            }
            int _13189;
            if (_13188 >= _3296[_9798].z)
            {
                _13189 = _13188 - _3296[_9798].z;
            }
            else
            {
                _13189 = _13188;
            }
            int _9915 = _13189 + 1;
            int _14297 = (_9915 == _3296[_9798].z) ? 0 : _9915;
            int _9930 = min((_9895 + 1), (_3296[_9798].w - 1));
            int _9932 = max(_9895, 0);
            float3 _9985 = float3(_9889.x);
            int _9805 = _9798 + 1;
            float2 _10017 = (_9863 * float2(_3296[_9805].zw)) - float2(0.5);
            float2 _10019 = floor(_10017);
            float2 _10022 = _10017 - _10019;
            int _10025 = int(_10019.x);
            int _10028 = int(_10019.y);
            int _13195;
            if (_10025 < 0)
            {
                _13195 = _10025 + _3296[_9805].z;
            }
            else
            {
                _13195 = _10025;
            }
            int _13196;
            if (_13195 >= _3296[_9805].z)
            {
                _13196 = _13195 - _3296[_9805].z;
            }
            else
            {
                _13196 = _13195;
            }
            int _10048 = _13196 + 1;
            int _14298 = (_10048 == _3296[_9805].z) ? 0 : _10048;
            int _10063 = min((_10028 + 1), (_3296[_9805].w - 1));
            int _10065 = max(_10028, 0);
            float3 _10118 = float3(_10022.x);
            float3 _9820 = mix(mix(mix(_3235.read(uint2((_3296[_9798].xy + int2(_13189, _9932))), 0).xyz, _3235.read(uint2((_3296[_9798].xy + int2(_14297, _9932))), 0).xyz, _9985), mix(_3235.read(uint2((_3296[_9798].xy + int2(_13189, _9930))), 0).xyz, _3235.read(uint2((_3296[_9798].xy + int2(_14297, _9930))), 0).xyz, _9985), float3(_9889.y)), mix(mix(_3235.read(uint2((_3296[_9805].xy + int2(_13196, _10065))), 0).xyz, _3235.read(uint2((_3296[_9805].xy + int2(_14298, _10065))), 0).xyz, _10118), mix(_3235.read(uint2((_3296[_9805].xy + int2(_13196, _10063))), 0).xyz, _3235.read(uint2((_3296[_9805].xy + int2(_14298, _10063))), 0).xyz, _10118), float3(_10022.y)), float3(_9795 - float(_9798))) * _609._m29.y;
            _13239 = fast::max(_13185, float3(0.0)) * _609._m29.y;
            _13227 = _9641.xy;
            _13203 = _9820;
        }
        else
        {
            float4 _10136 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _13149) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _10138 = _10136.x;
            float3 _10173 = mix(_609._m9.xyz, _609._m8.xyz, float3((_12861.y * 0.5) + 0.5)) * _609._m8.w;
            _13239 = _10173;
            _13227 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_10138 * _10138, exp2((-9.27999973297119140625) * _13167)) * _10138) + _10136.y)) + _10136.zw;
            _13203 = mix(mix(_609._m9.xyz, _609._m8.xyz, float3((reflect(-_3986, _13162).y * 0.5) + 0.5)) * _609._m8.w, _10173, float3(_13149));
        }
        bool _4439 = _3948._m6.w > 0.5;
        bool _4445;
        if (_4439)
        {
            _4445 = _609._m33.z > 0.5;
        }
        else
        {
            _4445 = _4439;
        }
        float3 _13248;
        if (_4445)
        {
            float3 _13224;
            do
            {
                float _10252 = ((_609._m32.x * (1.0 - smoothstep(_609._m33.x * 0.5, _609._m33.x, abs(dot(_609._m31.xyz, in.m_2949) - _609._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3997, _609._m31.xyz))) * (1.0 - smoothstep(_609._m32.y * 0.5, _609._m32.y, _13149));
                if (_10252 <= 0.0)
                {
                    _13224 = _13203;
                    break;
                }
                float4 _10277 = _609._m30 * float4(in.m_2949 + ((_12861 - (_609._m31.xyz * dot(_12861, _609._m31.xyz))) * _609._m32.w), 1.0);
                float2 _10290 = ((float2(_10277.x, -_10277.y) / float2(_10277.w)) * 0.5) + float2(0.5);
                float _10294 = _609._m32.z * _13149;
                float3 _13222;
                float _13223;
                _13223 = 0.0;
                _13222 = float3(0.0);
                for (int _13221 = 0; _13221 < 12; )
                {
                    float _10301 = float(_13221);
                    float _10309 = _10301 * 2.3999631404876708984375;
                    float2 _10321 = _10290 + (float2(cos(_10309) * _609._m33.y, sin(_10309)) * (sqrt((_10301 + 0.5) * 0.083333335816860198974609375) * _10294));
                    float2 _10326 = fast::min(_10321, float2(1.0) - _10321);
                    float _10332 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_10326.x, _10326.y));
                    float4 _10340 = _3778.sample(_377, fast::clamp(_10321, float2(0.0), float2(1.0)), level(0.0));
                    float3 _10342 = _10340.xyz;
                    _13223 += (_10340.w * _10332);
                    _13222 += ((_10342 / (float3(1.0) - fast::min(_10342, float3(0.99500000476837158203125)))) * _10332);
                    _13221++;
                    continue;
                }
                _13224 = mix(_13203, (_13222 * float3(0.083333335816860198974609375)) + (_13203 * (1.0 - (_13223 * 0.083333335816860198974609375))), float3(_10252));
                break;
            } while(false);
            _13248 = _13224;
        }
        else
        {
            _13248 = _13203;
        }
        float3 _4465 = (_4257 * _13227.x) + float3(_13227.y);
        float3 _4470 = (float3(1.0) - _4465) * _4251;
        float3 _4481 = _13277 + (((_4470 * _13239) + (_4465 * _13248)) * _13263);
        bool _13322;
        float2 _13323;
        float3 _13330;
        float3 _13337;
        float _13345;
        float3 _13354;
        float3 _13363;
        float _13373;
        do
        {
            if (_609._m35.x < 0.5)
            {
                _13373 = 1.0;
                _13363 = float3(0.0, 1.0, 0.0);
                _13354 = float3(0.0);
                _13345 = 1.0;
                _13337 = float3(0.0);
                _13330 = float3(0.0);
                _13323 = float2(0.0);
                _13322 = false;
                break;
            }
            int _10429 = int(_609._m35.x);
            int _10432 = int(_609._m35.y);
            int _10435 = _10429 * _10432;
            int _10692 = int(_609._m35.w + 0.5);
            float _10445 = float(1 << int(_609._m35.z));
            float2 _10447 = float2(int2(gl_FragCoord.xy)) / float2(_10445);
            int2 _10450 = int2(floor(_10447));
            float2 _10454 = _10447 - float2(_10450);
            float _10460 = length(_3985);
            float _10465 = fwidth(_10460);
            float _10473 = ((0.00999999977648258209228515625 * _10460) + 0.00999999977648258209228515625) + ((1.5 * _10465) * _10445);
            float _13281;
            float _13282;
            float3 _13283;
            float3 _13285;
            float _13288;
            float2 _13290;
            float3 _13292;
            float3 _13297;
            _13297 = float3(0.0);
            _13292 = float3(0.0);
            _13290 = float2(0.0);
            _13288 = 0.0;
            _13285 = float3(0.0);
            _13283 = float3(0.0);
            _13282 = 0.0;
            _13281 = 0.0;
            float _14174;
            float _14179;
            float3 _14184;
            float3 _14188;
            float _14191;
            float2 _14194;
            float3 _14196;
            float3 _14198;
            for (int _13280 = 0; _13280 < 4; _13297 = _14198, _13292 = _14196, _13290 = _14194, _13288 = _14191, _13285 = _14188, _13283 = _14184, _13282 = _14179, _13281 = _14174, _13280++)
            {
                int2 _10483 = int2(_13280 & 1, _13280 >> 1);
                int2 _10492 = min((_10450 + _10483), int2(_10429 - 1, _10432 - 1));
                int _10499 = (_10492.y * _10429) + _10492.x;
                if (abs(as_type<float>(_1984._m0[_10499] & 4294967040u) - _10460) > _10473)
                {
                    _14198 = _13297;
                    _14196 = _13292;
                    _14194 = _13290;
                    _14191 = _13288;
                    _14188 = _13285;
                    _14184 = _13283;
                    _14179 = _13282;
                    _14174 = _13281;
                    continue;
                }
                float2 _10518 = mix(float2(1.0) - _10454, _10454, float2(_10483));
                float _10524 = fast::max(_10518.x * _10518.y, 0.00999999977648258209228515625);
                float3 _14187;
                if ((_10692 & 1) != 0)
                {
                    float2 _10545 = unpack_snorm2x16_to_float(_1984._m0[_10435 + _10499]);
                    float _10698 = _10545.x;
                    float _10702 = _10545.y;
                    float _10704 = (1.0 - abs(_10698)) - abs(_10702);
                    float3 _10707 = float3(_10698, _10702, _10704);
                    float3 _13302;
                    if (_10704 < 0.0)
                    {
                        float2 _10726 = (float2(1.0) - abs(_10707.yx)) * float2((_10698 >= 0.0) ? 1.0 : (-1.0), (_10702 >= 0.0) ? 1.0 : (-1.0));
                        float3 _12628 = _10707;
                        _12628.x = _10726.x;
                        _12628.y = _10726.y;
                        _13302 = _12628;
                    }
                    else
                    {
                        _13302 = _10707;
                    }
                    _14187 = _13283 + (fast::normalize(_13302) * _10524);
                }
                else
                {
                    _14187 = _13283;
                }
                float3 _14190;
                float _14193;
                if ((_10692 & 2) != 0)
                {
                    int _10559 = (2 * _10435) + _10499;
                    _14193 = _13288 + (_10524 * as_type<float>(_1984._m0[(3 * _10435) + _10499]));
                    _14190 = _13285 + ((float3(float(_1984._m0[_10559] & 511u), float((_1984._m0[_10559] >> uint(9)) & 511u), float((_1984._m0[_10559] >> uint(18)) & 511u)) * exp2(float(int(_1984._m0[_10559] >> uint(27)) - 24))) * _10524);
                }
                else
                {
                    _14193 = _13288;
                    _14190 = _13285;
                }
                float2 _14195;
                float3 _14197;
                float3 _14199;
                if ((_10692 & 4) != 0)
                {
                    float2 _10588 = float2(as_type<half2>(_1984._m0[(5 * _10435) + _10499]));
                    int _10596 = (4 * _10435) + _10499;
                    int _10610 = (6 * _10435) + _10499;
                    _14199 = _13297 + ((float3(float(_1984._m0[_10610] & 511u), float((_1984._m0[_10610] >> uint(9)) & 511u), float((_1984._m0[_10610] >> uint(18)) & 511u)) * exp2(float(int(_1984._m0[_10610] >> uint(27)) - 24))) * (_10524 * _10588.y));
                    _14197 = _13292 + ((float3(float(_1984._m0[_10596] & 511u), float((_1984._m0[_10596] >> uint(9)) & 511u), float((_1984._m0[_10596] >> uint(18)) & 511u)) * exp2(float(int(_1984._m0[_10596] >> uint(27)) - 24))) * (_10524 * _10588.x));
                    _14195 = _13290 + (_10588 * _10524);
                }
                else
                {
                    _14199 = _13297;
                    _14197 = _13292;
                    _14195 = _13290;
                }
                _14198 = _14199;
                _14196 = _14197;
                _14194 = _14195;
                _14191 = _14193;
                _14188 = _14190;
                _14184 = _14187;
                _14179 = _13282 + (_10524 * float(_1984._m0[_10499] & 255u));
                _14174 = _13281 + _10524;
            }
            if (_13281 < 9.9999997473787516355514526367188e-05)
            {
                _13373 = 1.0;
                _13363 = float3(0.0, 1.0, 0.0);
                _13354 = float3(0.0);
                _13345 = 1.0;
                _13337 = float3(0.0);
                _13330 = float3(0.0);
                _13323 = float2(0.0);
                _13322 = false;
                break;
            }
            float3 _13372;
            if (dot(_13283, _13283) > 9.9999999392252902907785028219223e-09)
            {
                _13372 = fast::normalize(_13283);
            }
            else
            {
                _13372 = float3(0.0, 1.0, 0.0);
            }
            float3 _13293;
            if (_13290.x > 9.9999997473787516355514526367188e-06)
            {
                _13293 = _13292 / float3(_13290.x);
            }
            else
            {
                _13293 = float3(0.0);
            }
            float3 _13298;
            if (_13290.y > 9.9999997473787516355514526367188e-06)
            {
                _13298 = _13297 / float3(_13290.y);
            }
            else
            {
                _13298 = float3(0.0);
            }
            _13373 = _13282 / (255.0 * _13281);
            _13363 = _13372;
            _13354 = _13285 / float3(_13281);
            _13345 = _13288 / _13281;
            _13337 = _13293;
            _13330 = _13298;
            _13323 = _13290 / float2(_13281);
            _13322 = true;
            break;
        } while(false);
        float3 _13603;
        if (_13322)
        {
            bool _10820;
            int _10857;
            float3 _13384;
            do
            {
                _10857 = int(_609._m35.w + 0.5);
                _10820 = (_10857 & 1) != 0;
                float3 _13383;
                if (_10820)
                {
                    _13383 = fast::max(float3(_13373), ((((((_4251 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _13373) + ((_4251 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _13373) + ((_4251 * 2.755199909210205078125) + float3(0.69029998779296875))) * _13373);
                }
                else
                {
                    _13383 = float3(1.0);
                }
                float3 _10831 = _13239 * _13383;
                if ((_10857 & 2) == 0)
                {
                    _13384 = _10831;
                    break;
                }
                _13384 = mix(_10831, _13354 + (_10831 * _13345), float3(_609._m36.y));
                break;
            } while(false);
            float3 _13424;
            do
            {
                float3 _13423;
                if (_10820)
                {
                    float _10911 = sqrt(fast::clamp(1.0 - _13373, 0.0, 1.0));
                    _13423 = _13248 * smoothstep((_10911 - 0.20000000298023223876953125) - _13149, _10911, dot(_13363, reflect(-_3986, _13162)));
                }
                else
                {
                    _13423 = _13248;
                }
                if ((_10857 & 4) == 0)
                {
                    _13424 = _13423;
                    break;
                }
                float _10933 = fast::max(_609._m36.w, 0.00999999977648258209228515625);
                float _10938 = fast::clamp(_13149 / (0.5 * _10933), 0.0, 1.0);
                _13424 = mix(_13423, mix(_13337, _13330, float3(_10938)), float3(fast::clamp((mix(_13323.x, _13323.y, _10938) * (1.0 - smoothstep(0.60000002384185791015625 * _10933, _10933, _13149))) * _609._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _13603 = _4481 + (((_4470 * (_13384 - _13239)) + (_4465 * (_13424 - _13248))) * _13263);
        }
        else
        {
            _13603 = _4481;
        }
        float3 _13798;
        if (_609._m13.w > 0.5)
        {
            float2 _11003 = fast::clamp(floor(gl_FragCoord.xy * _609._m12.xy), float2(0.0), _609._m13.xy - float2(1.0));
            uint _11031 = uint((((fast::clamp(floor((log2(fast::max(dot(_609._m11.xyz, in.m_2949) + _609._m11.w, 9.9999999747524270787835121154785e-07)) * _609._m12.z) + _609._m12.w), 0.0, _609._m13.z - 1.0) * _609._m13.y) + _11003.y) * _609._m13.x) + _11003.x);
            uint _11033 = _11031 >> uint(2);
            uint _11035 = _11031 & 3u;
            uint _11039 = _3595._m0[_11033][_11035] & 65535u;
            uint _11041 = _3595._m0[_11033][_11035] >> uint(16);
            float3 _13602;
            _13602 = _13603;
            float3 _4632;
            spvUnsafeArray<float2, 3> _11605;
            spvUnsafeArray<float2, 3> _11606;
            spvUnsafeArray<float2, 3> _11968;
            spvUnsafeArray<float2, 3> _11969;
            for (uint _13453 = _11039; _13453 < (_11039 + _11041); _13602 = _4632, _13453++)
            {
                uint _11047 = _13453 / 3u;
                uint _11060 = (_3616._m0[_11047 >> uint(2)][_11047 & 3u] >> ((_13453 - (_11047 * 3u)) * 10u)) & 1023u;
                float3 _11077 = _3460._m0[_11060].xyz - in.m_2949;
                float _11080 = dot(_11077, _11077);
                float _11084 = _11080 * _3460._m0[_11060].w;
                float _11089 = fast::clamp(1.0 - (_11084 * _11084), 0.0, 1.0);
                float3 _11094 = _11077 * rsqrt(fast::max(_11080, 9.9999999392252902907785028219223e-09));
                float _11112 = fast::clamp((dot(-_11094, _3501._m0[_11060].xyz) * _3493._m0[_11060].w) + _3501._m0[_11060].w, 0.0, 1.0);
                float3 _11125 = _3493._m0[_11060].xyz * ((((_11089 * _11089) * _11112) * _11112) / fast::max(_11080, 9.9999997473787516355514526367188e-05));
                float3 _13600;
                if (_4002)
                {
                    float _13490;
                    do
                    {
                        uint _11163 = uint(_609._m21.z);
                        if (_11060 < _11163)
                        {
                            float _11185 = _609._m26[_11060].z * fast::max((_609._m15[_11060] * float4(in.m_2949, 1.0)).w, 0.0);
                            float4 _11209 = _609._m15[_11060] * float4((in.m_2949 + (_3997 * (_11185 * _609._m25.x))) + (_11094 * (_11185 * _609._m25.y)), 1.0);
                            float _11211 = _11209.w;
                            if (_11211 <= 0.0)
                            {
                                _13490 = 1.0;
                                break;
                            }
                            float3 _11220 = _11209.xyz / float3(_11211);
                            float _11222 = _11220.x;
                            bool _11223 = _11222 < 0.0;
                            bool _11230;
                            if (!_11223)
                            {
                                _11230 = _11222 > 1.0;
                            }
                            else
                            {
                                _11230 = _11223;
                            }
                            bool _11237;
                            if (!_11230)
                            {
                                _11237 = _11220.y < 0.0;
                            }
                            else
                            {
                                _11237 = _11230;
                            }
                            bool _11244;
                            if (!_11237)
                            {
                                _11244 = _11220.y > 1.0;
                            }
                            else
                            {
                                _11244 = _11237;
                            }
                            bool _11251;
                            if (!_11244)
                            {
                                _11251 = _11220.z > 1.0;
                            }
                            else
                            {
                                _11251 = _11244;
                            }
                            if (_11251)
                            {
                                _13490 = 1.0;
                                break;
                            }
                            float _11257 = _11220.z;
                            float2 _11430 = _609._m26[_11060].xy + (_11220.xy * _609._m23.zw);
                            float2 _11443 = _609._m22.xy * 0.5;
                            float4 _11456 = float4(_609._m26[_11060].xy + _11443, (_609._m26[_11060].xy + _609._m23.zw) - _11443);
                            float _13488;
                            do
                            {
                                int _11473 = int(_609._m25.z);
                                if (_11473 > 0)
                                {
                                    float2 _11507 = _609._m22.xy * _609._m25.w;
                                    float _11509 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11517 = 1.0 / float(_11473);
                                    float _13486;
                                    float _13487;
                                    float2 _13489;
                                    _13489 = float2(cos(_11509), sin(_11509));
                                    _13487 = 0.0;
                                    _13486 = 0.0;
                                    for (int _13485 = 0; _13485 < _11473; )
                                    {
                                        float _11528 = (float(_13485) + 0.5) * _11517;
                                        float2 _11532 = _13489 * sqrt(_11528);
                                        float _11535 = 1.0 - (0.5 * _11528);
                                        _13489 = float2((_13489.x * (-0.7373688220977783203125)) - (_13489.y * 0.675490319728851318359375), (_13489.x * 0.675490319728851318359375) + (_13489.y * (-0.7373688220977783203125)));
                                        _13487 += _11535;
                                        _13486 += (_11535 * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_11430 + (_11532 * _11507), _11456.xy, _11456.zw), _11257).xy, _11257));
                                        _13485++;
                                        continue;
                                    }
                                    _13488 = _13486 / _13487;
                                    break;
                                }
                                float _13484;
                                do
                                {
                                    int _11621 = int(_609._m22.z);
                                    if (_11621 <= 0)
                                    {
                                        float2 _11631 = fast::clamp(_11430, _11456.xy, _11456.zw);
                                        _13484 = spvDepthCast(_627).sample_compare(_627Smplr, float3(_11631, _11257).xy, _11257);
                                        break;
                                    }
                                    float2 _11644 = (_11430 / _609._m22.xy) + float2(0.5);
                                    float2 _11645 = floor(_11644);
                                    float2 _11650 = _11644 - _11645;
                                    float2 _11653 = _11645 - float2(0.5);
                                    bool _11657 = _11621 == 1;
                                    if (_11657)
                                    {
                                        float2 _11660 = _11650 * 2.0;
                                        _11605[0] = float2(3.0) - _11660;
                                        _11605[1] = float2(1.0) + _11660;
                                        _11606[0] = ((float2(2.0) - _11650) / _11605[0]) - float2(1.0);
                                        _11606[1] = (_11650 / _11605[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _11687 = _11650 * 3.0;
                                        _11605[0] = float2(4.0) - _11687;
                                        _11605[1] = float2(7.0);
                                        _11605[2] = float2(1.0) + _11687;
                                        _11606[0] = ((float2(3.0) - (_11650 * 2.0)) / _11605[0]) - float2(2.0);
                                        _11606[1] = (float2(3.0) + _11650) / _11605[1];
                                        _11606[2] = (_11650 / _11605[2]) + float2(2.0);
                                    }
                                    int _14300 = _11657 ? 2 : 3;
                                    int _13474;
                                    float _13477;
                                    _13477 = 0.0;
                                    _13474 = 0;
                                    float _13483;
                                    for (; _13474 < _14300; _13477 = _13483, _13474++)
                                    {
                                        _13483 = _13477;
                                        for (int _13480 = 0; _13480 < _14300; )
                                        {
                                            _13483 += ((_11605[_13480].x * _11605[_13474].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_609._m22.xy * (_11653 + float2(_11606[_13480].x, _11606[_13474].y)), _11456.xy, _11456.zw), _11257).xy, _11257));
                                            _13480++;
                                            continue;
                                        }
                                    }
                                    _13484 = _13477 * (_11657 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _13488 = _13484;
                                break;
                            } while(false);
                            _13490 = _13488;
                            break;
                        }
                        uint _11269 = _11060 - _11163;
                        if (_11269 >= uint(_609._m21.w))
                        {
                            _13490 = 1.0;
                            break;
                        }
                        float _11290 = _609._m27[_11269].w * length(in.m_2949 - _609._m27[_11269].xyz);
                        float3 _11308 = ((in.m_2949 + (_3997 * (_11290 * _609._m25.x))) + (_11094 * (_11290 * _609._m25.y))) - _609._m27[_11269].xyz;
                        float3 _11310 = abs(_11308);
                        float _11312 = _11310.x;
                        float _11314 = _11310.y;
                        bool _11315 = _11312 >= _11314;
                        bool _11323;
                        if (_11315)
                        {
                            _11323 = _11312 >= _11310.z;
                        }
                        else
                        {
                            _11323 = _11315;
                        }
                        float _13454;
                        int _13456;
                        if (_11323)
                        {
                            _13456 = (_11308.x > 0.0) ? 0 : 1;
                            _13454 = _11312;
                        }
                        else
                        {
                            float _11335 = _11310.z;
                            bool _11336 = _11314 >= _11335;
                            int _13457;
                            if (_11336)
                            {
                                _13457 = (_11308.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _13457 = (_11308.z > 0.0) ? 4 : 5;
                            }
                            _13456 = _13457;
                            _13454 = _11336 ? _11314 : _11335;
                        }
                        if (_13454 <= 0.0)
                        {
                            _13490 = 1.0;
                            break;
                        }
                        float2 _11373 = float2(dot(_11308, _1519[_13456]), dot(_11308, _1528[_13456])) / float2(_13454 * _609._m24.z);
                        float _11380 = _609._m28[_11269].z + (_609._m28[_11269].w / _13454);
                        if (_11380 > 1.0)
                        {
                            _13490 = 1.0;
                            break;
                        }
                        float2 _11398 = _609._m28[_11269].xy + (float2(float(spvSMod(_13456, 3)), float(_13456 / 3)) * _609._m24.xy);
                        float2 _11793 = _11398 + (float2(0.5 + (0.5 * _11373.x), 0.5 - (0.5 * _11373.y)) * _609._m24.xy);
                        float2 _11806 = _609._m22.xy * 0.5;
                        float4 _11819 = float4(_11398 + _11806, (_11398 + _609._m24.xy) - _11806);
                        float _13472;
                        do
                        {
                            int _11836 = int(_609._m25.z);
                            if (_11836 > 0)
                            {
                                float2 _11870 = _609._m22.xy * _609._m25.w;
                                float _11872 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _609._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _11880 = 1.0 / float(_11836);
                                float _13470;
                                float _13471;
                                float2 _13473;
                                _13473 = float2(cos(_11872), sin(_11872));
                                _13471 = 0.0;
                                _13470 = 0.0;
                                for (int _13469 = 0; _13469 < _11836; )
                                {
                                    float _11891 = (float(_13469) + 0.5) * _11880;
                                    float2 _11895 = _13473 * sqrt(_11891);
                                    float _11898 = 1.0 - (0.5 * _11891);
                                    _13473 = float2((_13473.x * (-0.7373688220977783203125)) - (_13473.y * 0.675490319728851318359375), (_13473.x * 0.675490319728851318359375) + (_13473.y * (-0.7373688220977783203125)));
                                    _13471 += _11898;
                                    _13470 += (_11898 * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_11793 + (_11895 * _11870), _11819.xy, _11819.zw), _11380).xy, _11380));
                                    _13469++;
                                    continue;
                                }
                                _13472 = _13470 / _13471;
                                break;
                            }
                            float _13468;
                            do
                            {
                                int _11984 = int(_609._m22.z);
                                if (_11984 <= 0)
                                {
                                    _13468 = spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_11793, _11819.xy, _11819.zw), _11380).xy, _11380);
                                    break;
                                }
                                float2 _12007 = (_11793 / _609._m22.xy) + float2(0.5);
                                float2 _12008 = floor(_12007);
                                float2 _12013 = _12007 - _12008;
                                float2 _12016 = _12008 - float2(0.5);
                                bool _12020 = _11984 == 1;
                                if (_12020)
                                {
                                    float2 _12023 = _12013 * 2.0;
                                    _11968[0] = float2(3.0) - _12023;
                                    _11968[1] = float2(1.0) + _12023;
                                    _11969[0] = ((float2(2.0) - _12013) / _11968[0]) - float2(1.0);
                                    _11969[1] = (_12013 / _11968[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12050 = _12013 * 3.0;
                                    _11968[0] = float2(4.0) - _12050;
                                    _11968[1] = float2(7.0);
                                    _11968[2] = float2(1.0) + _12050;
                                    _11969[0] = ((float2(3.0) - (_12013 * 2.0)) / _11968[0]) - float2(2.0);
                                    _11969[1] = (float2(3.0) + _12013) / _11968[1];
                                    _11969[2] = (_12013 / _11968[2]) + float2(2.0);
                                }
                                int _14303 = _12020 ? 2 : 3;
                                int _13458;
                                float _13461;
                                _13461 = 0.0;
                                _13458 = 0;
                                float _13467;
                                for (; _13458 < _14303; _13461 = _13467, _13458++)
                                {
                                    _13467 = _13461;
                                    for (int _13464 = 0; _13464 < _14303; )
                                    {
                                        _13467 += ((_11968[_13464].x * _11968[_13458].y) * spvDepthCast(_627).sample_compare(_627Smplr, float3(fast::clamp(_609._m22.xy * (_12016 + float2(_11969[_13464].x, _11969[_13458].y)), _11819.xy, _11819.zw), _11380).xy, _11380));
                                        _13464++;
                                        continue;
                                    }
                                }
                                _13468 = _13461 * (_12020 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13472 = _13468;
                            break;
                        } while(false);
                        _13490 = _13472;
                        break;
                    } while(false);
                    _13600 = _11125 * _13490;
                }
                else
                {
                    _13600 = _11125;
                }
                float3 _4584 = fast::normalize(_11094 + _3986);
                float _4589 = fast::clamp(dot(_12861, _11094), 0.0, 1.0);
                float _4594 = fast::clamp(dot(_12861, _4584), 0.0, 1.0);
                float3 _12155 = _4257 + (_9567 * powr(1.0 - fast::clamp(dot(_3986, _4584), 0.0, 1.0), 5.0));
                float _12169 = ((_4594 * _4594) * _9582) + 1.0;
                _4632 = _13602 + (((((float3(1.0) - _12155) * _4251) + ((_12155 * ((_9577 / ((3.1415927410125732421875 * _12169) * _12169)) * (0.5 / fast::max((_4589 * _9608) + (_13167 * sqrt(((_4589 * _4589) * _9604) + _9577)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4589) * _13600);
            }
            _13798 = _13602;
        }
        else
        {
            _13798 = _13603;
        }
        _13799 = _13147;
        _13794 = _13798;
    }
    float _4658 = -length(_3985);
    float _13862;
    if (_609._m9.w != 0.0)
    {
        float _4682 = _609._m9.w * (in.m_2949 - _609._m6.xyz).y;
        float _13859;
        if (abs(_4682) < 9.9999997473787516355514526367188e-05)
        {
            _13859 = 1.0 - (0.5 * _4682);
        }
        else
        {
            _13859 = (1.0 - exp(fast::min(-_4682, 60.0))) / _4682;
        }
        _13862 = 1.0 - exp((_4658 * (_609._m7.w * exp(fast::min((-_609._m9.w) * (_609._m6.y - _609._m6.w), 30.0)))) * _13859);
    }
    else
    {
        _13862 = 1.0 - exp(_4658 * _609._m7.w);
    }
    float3 _4733 = mix(mix(_13794, _13799, float3(_3948._m1.y)), _609._m7.xyz, float3(_13862));
    float3 _13863;
    if (_609._m33.w > 0.5)
    {
        _13863 = _4733 / (float3(1.0) + _4733);
    }
    else
    {
        _13863 = _4733;
    }
    out.m_4745 = float4(_13863, in.m_3843.w);
    float2 _13996;
    do
    {
        if (in.m_4755.w <= 0.0)
        {
            _13996 = float2(0.0);
            break;
        }
        _13996 = ((in.m_4755.xy / float2(in.m_4755.w)) - (in.m_4754.xy / float2(in.m_4754.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4753 = _13996;
    return out;
}

