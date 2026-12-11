// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 1865643d175e2d1b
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

struct _258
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
};

struct _1383
{
    uint _m0[1];
};

struct _2090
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

struct _2774
{
    float4 _m0[1024];
};

struct _2808
{
    float4 _m0[1024];
};

struct _2816
{
    float4 _m0[1024];
};

struct _2910
{
    uint4 _m0[1024];
};

struct _2931
{
    uint4 _m0[1024];
};

constant float3 _11302 = {};
constant float2 _11340 = {};
constant float4 _11355 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1802 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4275 [[color(0)]];
    float2 m_4283 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2783 [[user(locn0)]];
    float3 m_2161 [[user(locn1)]];
    float2 m_3150 [[user(locn2)]];
    float4 m_3183 [[user(locn3)]];
    float3 m_2195 [[user(locn4)]];
    float4 m_3513 [[user(locn5)]];
    float4 m_4284 [[user(locn6)]];
    float4 m_4285 [[user(locn7)]];
    float4 m_2166 [[user(locn8)]];
    float4 m_3203 [[user(locn9)]];
    float4 m_3781 [[user(locn10)]];
    float3 m_2301 [[user(locn11)]];
    float3 m_2303 [[user(locn12)]];
    float3 m_2305 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2090& _2092 [[buffer(2)]], constant _2774& _2776 [[buffer(3)]], constant _2808& _2810 [[buffer(4)]], constant _2816& _2818 [[buffer(5)]], constant _2910& _2912 [[buffer(6)]], constant _2931& _2933 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1383& _1385 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3174 [[texture(1)]], texture2d<float> _3592 [[texture(2)]], texture2d<float> _2558 [[texture(3)]], texture2d<float> _3097 [[texture(4)]], texture2d<float> _4162 [[texture(5)]], texture2d<float> _1740 [[texture(6)]], texture2d<float> _1846 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1742 [[sampler(1)]], sampler _1848 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3164 = float2(dot(_2092._m2.xy, in.m_3150) + _2092._m2.z, dot(_2092._m3.xy, in.m_3150) + _2092._m3.z);
    bool _3168 = _2092._m7.x > 0.0;
    float4 _11271;
    float3 _11289;
    float3 _11309;
    float2 _11328;
    float4 _11347;
    float2 _11372;
    float4 _11392;
    float2 _11419;
    float4 _11441;
    if (_3168)
    {
        float3 _4412 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * fast::normalize(in.m_2161));
        float3 _4418 = fast::max(abs(_4412) - float3(0.5), float3(0.0));
        float3 _4421 = _4418 * _4418;
        float3 _4433 = _4421 / float3(fast::max((_4421.x + _4421.y) + _4421.z, 9.9999999392252902907785028219223e-09));
        float3 _4436 = in.m_2195 * _2092._m7.x;
        float3 _4438 = dfdx(in.m_2195);
        float3 _4440 = _4438 * _2092._m7.x;
        float3 _4442 = dfdy(in.m_2195);
        float3 _4444 = _4442 * _2092._m7.x;
        bool _4503 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float2 _11259;
        if (_4503)
        {
            _11259 = _4436.yz;
        }
        else
        {
            _11259 = float2(_4436.z, -_4436.y);
        }
        float2 _4452 = _11259 + _2092._m7.zw;
        bool _4520 = _2092._m7.y > 1.5;
        float2 _11260;
        if (_4520)
        {
            _11260 = _4436.zx;
        }
        else
        {
            _11260 = _4436.xz;
        }
        float2 _4457 = _11260 + _2092._m7.zw;
        float2 _11261;
        if (_4503)
        {
            _11261 = _4436.yx;
        }
        else
        {
            _11261 = float2(_4436.x, -_4436.y);
        }
        float2 _4462 = _11261 + _2092._m7.zw;
        float2 _11262;
        if (_4503)
        {
            _11262 = _4440.yz;
        }
        else
        {
            _11262 = float2(_4440.z, -_4440.y);
        }
        float2 _11263;
        if (_4503)
        {
            _11263 = _4444.yz;
        }
        else
        {
            _11263 = float2(_4444.z, -_4444.y);
        }
        float4 _4473 = float4(_11262, _11263);
        float2 _11264;
        if (_4520)
        {
            _11264 = _4440.zx;
        }
        else
        {
            _11264 = _4440.xz;
        }
        float2 _11265;
        if (_4520)
        {
            _11265 = _4444.zx;
        }
        else
        {
            _11265 = _4444.xz;
        }
        float4 _4484 = float4(_11264, _11265);
        float2 _11266;
        if (_4503)
        {
            _11266 = _4440.yx;
        }
        else
        {
            _11266 = float2(_4440.x, -_4440.y);
        }
        float2 _11267;
        if (_4503)
        {
            _11267 = _4444.yx;
        }
        else
        {
            _11267 = float2(_4444.x, -_4444.y);
        }
        float4 _4495 = float4(_11266, _11267);
        float _4659 = _4433.x;
        float4 _11268;
        if (_4659 > 0.0)
        {
            _11268 = _3174.sample(_1742, _4452, gradient2d(_4473.xy, _4473.zw)) * _4659;
        }
        else
        {
            _11268 = float4(0.0);
        }
        float _4678 = _4433.y;
        float4 _11269;
        if (_4678 > 0.0)
        {
            _11269 = _11268 + (_3174.sample(_1742, _4457, gradient2d(_4484.xy, _4484.zw)) * _4678);
        }
        else
        {
            _11269 = _11268;
        }
        float _4697 = _4433.z;
        float4 _11270;
        if (_4697 > 0.0)
        {
            _11270 = _11269 + (_3174.sample(_1742, _4462, gradient2d(_4495.xy, _4495.zw)) * _4697);
        }
        else
        {
            _11270 = _11269;
        }
        _11441 = _4495;
        _11419 = _4462;
        _11392 = _4484;
        _11372 = _4457;
        _11347 = _4473;
        _11328 = _4452;
        _11309 = _4433;
        _11289 = _4412;
        _11271 = _11270;
    }
    else
    {
        _11441 = _11355;
        _11419 = _11340;
        _11392 = _11355;
        _11372 = _11340;
        _11347 = _11355;
        _11328 = _11340;
        _11309 = _11302;
        _11289 = _11302;
        _11271 = _3174.sample(_1742, _3164);
    }
    float3 _3207 = ((in.m_3183.xyz * _2092._m0.xyz) * _11271.xyz) * in.m_3203.xyz;
    float3 _11274;
    if (_2092._m1.x > 0.5)
    {
        float2 _3222 = floor(in.m_2783.xz * float2(0.5));
        _11274 = _3207 * ((mod(abs(_3222.x + _3222.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11274 = _3207;
    }
    float3 _11646;
    float _12235;
    float2 _12309;
    if (_2092._m3.w > 0.5)
    {
        float3 _4774;
        float2 _4781;
        float _11272;
        do
        {
            float3 _4745 = float4(_2092._m2.w, _2092._m3.w, 0.0, 0.0).xyy;
            float3 _4748 = floor(_4745 * float3(1.52587890625e-05));
            float3 _4753 = _4745 - (_4748 * 65536.0);
            float3 _4756 = floor(_4753 * float3(0.00390625));
            float3 _4764 = _4753 - (_4756 * 256.0);
            _4774 = (float3(_4764.x, _4756.x, _4748.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4781 = float2(_4764.y, _4756.y) * float2(0.0039215688593685626983642578125);
            float _4784 = _4748.y - 128.0;
            float _4790 = floor(_4784 * 0.03125) * 0.3333333432674407958984375;
            float3 _4796 = fast::normalize(in.m_2161);
            float _4800 = dot(_4796, in.m_2166.xyz);
            float _4812 = (_4800 / fast::max(length(in.m_2166.xyz - (_4796 * _4800)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4812) < (-2.0))
            {
                _11272 = 0.0;
                break;
            }
            float3 _4820 = in.m_2195 * (4.0 * exp2(mod(_4784, 32.0) * 0.3333333432674407958984375));
            float3 _4864 = floor(_4820);
            float3 _4867 = _4820 - _4864;
            float3 _4875 = (_4867 * _4867) * (float3(3.0) - (_4867 * 2.0));
            uint3 _4942 = uint3(int3(_4864));
            uint _4955 = (((_4942.x * 1597334677u) ^ (_4942.y * 3812015801u)) ^ (_4942.z * 2798796415u)) * 1597334677u;
            uint3 _4970 = uint3(int3(_4864 + float3(1.0, 0.0, 0.0)));
            uint _4983 = (((_4970.x * 1597334677u) ^ (_4970.y * 3812015801u)) ^ (_4970.z * 2798796415u)) * 1597334677u;
            float _4884 = _4875.x;
            uint3 _4998 = uint3(int3(_4864 + float3(0.0, 1.0, 0.0)));
            uint _5011 = (((_4998.x * 1597334677u) ^ (_4998.y * 3812015801u)) ^ (_4998.z * 2798796415u)) * 1597334677u;
            uint3 _5026 = uint3(int3(_4864 + float3(1.0, 1.0, 0.0)));
            uint _5039 = (((_5026.x * 1597334677u) ^ (_5026.y * 3812015801u)) ^ (_5026.z * 2798796415u)) * 1597334677u;
            float _4900 = _4875.y;
            uint3 _5054 = uint3(int3(_4864 + float3(0.0, 0.0, 1.0)));
            uint _5067 = (((_5054.x * 1597334677u) ^ (_5054.y * 3812015801u)) ^ (_5054.z * 2798796415u)) * 1597334677u;
            uint3 _5082 = uint3(int3(_4864 + float3(1.0, 0.0, 1.0)));
            uint _5095 = (((_5082.x * 1597334677u) ^ (_5082.y * 3812015801u)) ^ (_5082.z * 2798796415u)) * 1597334677u;
            uint3 _5110 = uint3(int3(_4864 + float3(0.0, 1.0, 1.0)));
            uint _5123 = (((_5110.x * 1597334677u) ^ (_5110.y * 3812015801u)) ^ (_5110.z * 2798796415u)) * 1597334677u;
            uint3 _5138 = uint3(int3(_4864 + float3(1.0)));
            uint _5151 = (((_5138.x * 1597334677u) ^ (_5138.y * 3812015801u)) ^ (_5138.z * 2798796415u)) * 1597334677u;
            float3 _4826 = (_4820 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5177 = floor(_4826);
            float3 _5180 = _4826 - _5177;
            float3 _5188 = (_5180 * _5180) * (float3(3.0) - (_5180 * 2.0));
            uint3 _5255 = uint3(int3(_5177));
            uint _5268 = (((_5255.x * 1597334677u) ^ (_5255.y * 3812015801u)) ^ (_5255.z * 2798796415u)) * 1597334677u;
            uint3 _5283 = uint3(int3(_5177 + float3(1.0, 0.0, 0.0)));
            uint _5296 = (((_5283.x * 1597334677u) ^ (_5283.y * 3812015801u)) ^ (_5283.z * 2798796415u)) * 1597334677u;
            float _5197 = _5188.x;
            uint3 _5311 = uint3(int3(_5177 + float3(0.0, 1.0, 0.0)));
            uint _5324 = (((_5311.x * 1597334677u) ^ (_5311.y * 3812015801u)) ^ (_5311.z * 2798796415u)) * 1597334677u;
            uint3 _5339 = uint3(int3(_5177 + float3(1.0, 1.0, 0.0)));
            uint _5352 = (((_5339.x * 1597334677u) ^ (_5339.y * 3812015801u)) ^ (_5339.z * 2798796415u)) * 1597334677u;
            float _5213 = _5188.y;
            uint3 _5367 = uint3(int3(_5177 + float3(0.0, 0.0, 1.0)));
            uint _5380 = (((_5367.x * 1597334677u) ^ (_5367.y * 3812015801u)) ^ (_5367.z * 2798796415u)) * 1597334677u;
            uint3 _5395 = uint3(int3(_5177 + float3(1.0, 0.0, 1.0)));
            uint _5408 = (((_5395.x * 1597334677u) ^ (_5395.y * 3812015801u)) ^ (_5395.z * 2798796415u)) * 1597334677u;
            uint3 _5423 = uint3(int3(_5177 + float3(0.0, 1.0, 1.0)));
            uint _5436 = (((_5423.x * 1597334677u) ^ (_5423.y * 3812015801u)) ^ (_5423.z * 2798796415u)) * 1597334677u;
            uint3 _5451 = uint3(int3(_5177 + float3(1.0)));
            uint _5464 = (((_5451.x * 1597334677u) ^ (_5451.y * 3812015801u)) ^ (_5451.z * 2798796415u)) * 1597334677u;
            float _4831 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4790);
            float _4835 = ((mix(mix(mix(float((_4955 ^ (_4955 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4983 ^ (_4983 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4884), mix(float((_5011 ^ (_5011 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5039 ^ (_5039 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4884), _4900), mix(mix(float((_5067 ^ (_5067 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5095 ^ (_5095 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4884), mix(float((_5123 ^ (_5123 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5151 ^ (_5151 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4884), _4900), _4875.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5268 ^ (_5268 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5296 ^ (_5296 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5197), mix(float((_5324 ^ (_5324 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5352 ^ (_5352 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5197), _5213), mix(mix(float((_5380 ^ (_5380 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5408 ^ (_5408 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5197), mix(float((_5436 ^ (_5436 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5464 ^ (_5464 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5197), _5213), _5188.z) * 0.3499999940395355224609375)) - 0.5;
            _11272 = smoothstep(-_4831, _4831, (_4812 + (-24.450000762939453125)) + (_4835 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4790)));
            break;
        } while(false);
        _12309 = _4781;
        _12235 = _11272;
        _11646 = mix(_11274, (in.m_3183.xyz * _4774) * mix(float3(1.0), _11271.xyz * 2.0, float3(0.5)), float3(_11272));
    }
    else
    {
        _12309 = float2(0.0);
        _12235 = 0.0;
        _11646 = _11274;
    }
    float3 _3264 = fast::normalize(in.m_2161);
    bool _3268 = _2092._m6.w < (-0.5);
    float3 _11278;
    float3 _11286;
    float4 _12118;
    if (_3268)
    {
        float4 _3278 = _3097.sample(_1742, in.m_3150);
        float3 _3288 = in.m_2166.xyz - (_3264 * dot(_3264, in.m_2166.xyz));
        float3 _11277;
        if (dot(_3288, _3288) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3297 = fast::normalize(_3288);
            _11277 = fast::normalize(((_3297 * ((_3278.x * 2.0) - 1.0)) + ((cross(_3264, _3297) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * ((_3278.y * 2.0) - 1.0))) + (_3264 * ((_3278.z * 2.0) - 1.0)));
        }
        else
        {
            _11277 = _3264;
        }
        float3 _11304;
        if (_3168)
        {
            _11304 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * _11277);
        }
        else
        {
            _11304 = _11289;
        }
        _12118 = _3278;
        _11286 = _11304;
        _11278 = _11277;
    }
    else
    {
        _12118 = float4(0.5, 0.5, 1.0, 1.0);
        _11286 = _11289;
        _11278 = _3264;
    }
    bool _3353 = _2092._m6.y > 0.5;
    float3 _11464;
    if (_3353 && _3168)
    {
        bool _5511 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float3 _5514 = sign(_11286 + float3(9.9999999747524270787835121154785e-07));
        float3 _11410;
        if (_11309.x > 0.0)
        {
            bool3 _5520 = bool3(_5511);
            float3 _5521 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5520);
            float3 _5524 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5520);
            float3 _5529 = float3(_5514.x, 0.0, 0.0);
            float4 _5642 = _2558.sample(_1742, _11328, gradient2d(_11347.xy, _11347.zw));
            float3 _11360;
            if (_2092._m6.z > 0.5)
            {
                float2 _11359;
                if (_2092._m6.z > 1.5)
                {
                    _11359 = _5642.xw;
                }
                else
                {
                    _11359 = _5642.xy;
                }
                float2 _5704 = (_11359 * 2.0) - float2(1.0);
                _11360 = float3(_5704, sqrt(fast::clamp(1.0 - dot(_5704, _5704), 0.0, 1.0)));
            }
            else
            {
                _11360 = (_5642.xyz * 2.0) - float3(1.0);
            }
            float2 _5726 = _11360.xy * _2092._m4.z;
            float3 _10976 = _11360;
            _10976.x = _5726.x;
            _10976.y = _5726.y;
            float3 _5654 = float3(dot(_11286, _5521), dot(_11286, _5524), dot(_11286, _5529)) + float3(0.0, 0.0, 1.0);
            float3 _5656 = _10976 * float3(-1.0, -1.0, 1.0);
            float3 _5667 = ((_5654 * dot(_5654, _5656)) / float3(_5654.z)) - _5656;
            _11410 = (((_5521 * _5667.x) + (_5524 * _5667.y)) + (_5529 * _5667.z)) * _11309.x;
        }
        else
        {
            _11410 = float3(0.0);
        }
        float3 _11459;
        if (_11309.y > 0.0)
        {
            bool3 _5545 = bool3(_2092._m7.y > 1.5);
            float3 _5546 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5545);
            float3 _5550 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5545);
            float3 _5555 = float3(0.0, _5514.y, 0.0);
            float4 _5747 = _2558.sample(_1742, _11372, gradient2d(_11392.xy, _11392.zw));
            float3 _11404;
            if (_2092._m6.z > 0.5)
            {
                float2 _11403;
                if (_2092._m6.z > 1.5)
                {
                    _11403 = _5747.xw;
                }
                else
                {
                    _11403 = _5747.xy;
                }
                float2 _5809 = (_11403 * 2.0) - float2(1.0);
                _11404 = float3(_5809, sqrt(fast::clamp(1.0 - dot(_5809, _5809), 0.0, 1.0)));
            }
            else
            {
                _11404 = (_5747.xyz * 2.0) - float3(1.0);
            }
            float2 _5831 = _11404.xy * _2092._m4.z;
            float3 _10987 = _11404;
            _10987.x = _5831.x;
            _10987.y = _5831.y;
            float3 _5759 = float3(dot(_11286, _5546), dot(_11286, _5550), dot(_11286, _5555)) + float3(0.0, 0.0, 1.0);
            float3 _5761 = _10987 * float3(-1.0, -1.0, 1.0);
            float3 _5772 = ((_5759 * dot(_5759, _5761)) / float3(_5759.z)) - _5761;
            _11459 = _11410 + ((((_5546 * _5772.x) + (_5550 * _5772.y)) + (_5555 * _5772.z)) * _11309.y);
        }
        else
        {
            _11459 = _11410;
        }
        float3 _11460;
        if (_11309.z > 0.0)
        {
            bool3 _5570 = bool3(_5511);
            float3 _5571 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5570);
            float3 _5574 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5570);
            float3 _5579 = float3(0.0, 0.0, _5514.z);
            float4 _5852 = _2558.sample(_1742, _11419, gradient2d(_11441.xy, _11441.zw));
            float3 _11453;
            if (_2092._m6.z > 0.5)
            {
                float2 _11452;
                if (_2092._m6.z > 1.5)
                {
                    _11452 = _5852.xw;
                }
                else
                {
                    _11452 = _5852.xy;
                }
                float2 _5914 = (_11452 * 2.0) - float2(1.0);
                _11453 = float3(_5914, sqrt(fast::clamp(1.0 - dot(_5914, _5914), 0.0, 1.0)));
            }
            else
            {
                _11453 = (_5852.xyz * 2.0) - float3(1.0);
            }
            float2 _5936 = _11453.xy * _2092._m4.z;
            float3 _10998 = _11453;
            _10998.x = _5936.x;
            _10998.y = _5936.y;
            float3 _5864 = float3(dot(_11286, _5571), dot(_11286, _5574), dot(_11286, _5579)) + float3(0.0, 0.0, 1.0);
            float3 _5866 = _10998 * float3(-1.0, -1.0, 1.0);
            float3 _5877 = ((_5864 * dot(_5864, _5866)) / float3(_5864.z)) - _5866;
            _11460 = _11459 + ((((_5571 * _5877.x) + (_5574 * _5877.y)) + (_5579 * _5877.z)) * _11309.z);
        }
        else
        {
            _11460 = _11459;
        }
        float3 _5600 = cross(in.m_2301, in.m_2303);
        _11464 = fast::normalize((float3x3(cross(in.m_2303, in.m_2305), cross(in.m_2305, in.m_2301), _5600) * _11460) * ((dot(_5600, in.m_2305) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11465;
        if (_3353)
        {
            float3 _3374 = in.m_2166.xyz - (_11278 * dot(_11278, in.m_2166.xyz));
            float3 _11466;
            if (dot(_3374, _3374) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3382 = fast::normalize(_3374);
                float4 _3397 = _2558.sample(_1742, _3164);
                float3 _11281;
                if (_2092._m6.z > 0.5)
                {
                    float2 _11280;
                    if (_2092._m6.z > 1.5)
                    {
                        _11280 = _3397.xw;
                    }
                    else
                    {
                        _11280 = _3397.xy;
                    }
                    float2 _3418 = (_11280 * 2.0) - float2(1.0);
                    _11281 = float3(_3418, sqrt(fast::clamp(1.0 - dot(_3418, _3418), 0.0, 1.0)));
                }
                else
                {
                    _11281 = (_3397.xyz * 2.0) - float3(1.0);
                }
                float2 _3440 = _11281.xy * _2092._m4.z;
                _11466 = fast::normalize(((_3382 * _3440.x) + ((cross(_11278, _3382) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * _3440.y)) + (_11278 * _11281.z));
            }
            else
            {
                _11466 = _11278;
            }
            _11465 = _11466;
        }
        else
        {
            _11465 = _11278;
        }
        _11464 = _11465;
    }
    bool _3463 = _2092._m5.w > 0.5;
    float _11461;
    if (_3463)
    {
        _11461 = fast::clamp(_2092._m1.z, 0.0, 1.0);
    }
    else
    {
        _11461 = 0.0;
    }
    bool _3481;
    if (_3463)
    {
        _3481 = !gl_FrontFacing;
    }
    else
    {
        _3481 = _3463;
    }
    float3 _11576;
    if (_3481 && (_11461 <= 0.0))
    {
        _11576 = -_11464;
    }
    else
    {
        _11576 = _11464;
    }
    float3 _3493 = fast::normalize(_260._m4.xyz);
    float3 _3499 = _260._m6.xyz - in.m_2783;
    float3 _3500 = fast::normalize(_3499);
    float3 _3505 = fast::normalize(_3493 + _3500);
    float3 _3511 = _3264 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3516 = in.m_3513.x > 0.5;
    float3 _12376;
    float _12428;
    if ((_260._m5.w > 0.5) && _3516)
    {
        float _5978;
        float _11544;
        float3 _11545;
        do
        {
            int _5970 = int(_260._m21.x);
            _5978 = dot(_260._m20.xyz, in.m_2783) + _260._m20.w;
            int _11467;
            _11467 = 0;
            for (;;)
            {
                bool _5984 = _11467 < (_5970 - 1);
                bool _5992;
                if (_5984)
                {
                    _5992 = _5978 > _260._m16[_11467];
                }
                else
                {
                    _5992 = _5984;
                }
                if (_5992)
                {
                    _11467++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5978 > _260._m16[_11467])
            {
                _11545 = float3(1.0);
                _11544 = 1.0;
                break;
            }
            float _6113;
            bool _6114;
            float _6010 = dot(_3511, _3493);
            float _6016 = sqrt(fast::max(1.0 - (_6010 * _6010), 0.0));
            float _11469;
            do
            {
                _6113 = _260._m25.z;
                _6114 = _6113 <= 0.0;
                if (_6114)
                {
                    _11469 = _260._m22.z;
                    break;
                }
                _11469 = fast::max(_260._m25.w * (length(float3(_260._m14[_11467][0].x, _260._m14[_11467][1].x, _260._m14[_11467][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11487;
            do
            {
                float4 _6171 = _260._m14[_11467] * float4(in.m_2783 + (_3511 * (_260._m18[_11467] * (1.0 + (_11469 * _6016)))), 1.0);
                float _6174 = _6171.x;
                bool _6175 = _6174 < 0.0;
                bool _6182;
                if (!_6175)
                {
                    _6182 = _6174 > 1.0;
                }
                else
                {
                    _6182 = _6175;
                }
                bool _6189;
                if (!_6182)
                {
                    _6189 = _6171.y < 0.0;
                }
                else
                {
                    _6189 = _6182;
                }
                bool _6196;
                if (!_6189)
                {
                    _6196 = _6171.y > 1.0;
                }
                else
                {
                    _6196 = _6189;
                }
                if (_6196)
                {
                    _11487 = 1.0;
                    break;
                }
                float2 _6209 = float2(float(_11467 & 1), float(_11467 >> 1)) * _260._m23.xy;
                float _6216 = fast::min(_6171.z, 1.0) - _260._m19[_11467];
                float2 _6239 = _6209 + (_6171.xy * _260._m23.xy);
                float2 _6252 = _260._m22.xy * 0.5;
                float4 _6265 = float4(_6209 + _6252, (_6209 + _260._m23.xy) - _6252);
                float _11485;
                do
                {
                    int _6282 = int(_6113);
                    if (_6282 > 0)
                    {
                        float2 _6316 = _260._m22.xy * _11469;
                        float _6318 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6326 = 1.0 / float(_6282);
                        float _11483;
                        float _11484;
                        float2 _11486;
                        _11486 = float2(cos(_6318), sin(_6318));
                        _11484 = 0.0;
                        _11483 = 0.0;
                        for (int _11482 = 0; _11482 < _6282; )
                        {
                            float _6337 = (float(_11482) + 0.5) * _6326;
                            float _6344 = 1.0 - (0.5 * _6337);
                            float2 _6354 = fast::clamp(_6239 + ((_11486 * sqrt(_6337)) * _6316), _6265.xy, _6265.zw);
                            _11486 = float2((_11486.x * (-0.7373688220977783203125)) - (_11486.y * 0.675490319728851318359375), (_11486.x * 0.675490319728851318359375) + (_11486.y * (-0.7373688220977783203125)));
                            _11484 += _6344;
                            _11483 += (_6344 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6354, _6216).xy, _6216));
                            _11482++;
                            continue;
                        }
                        _11485 = _11483 / _11484;
                        break;
                    }
                    float _11481;
                    do
                    {
                        int _6430 = int(_260._m22.z);
                        if (_6430 <= 0)
                        {
                            _11481 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6239, _6265.xy, _6265.zw), _6216).xy, _6216);
                            break;
                        }
                        float2 _6453 = (_6239 / _260._m22.xy) + float2(0.5);
                        float2 _6454 = floor(_6453);
                        float2 _6459 = _6453 - _6454;
                        float2 _6462 = _6454 - float2(0.5);
                        bool _6466 = _6430 == 1;
                        spvUnsafeArray<float2, 3> _6414;
                        spvUnsafeArray<float2, 3> _6415;
                        if (_6466)
                        {
                            float2 _6469 = _6459 * 2.0;
                            _6414[0] = float2(3.0) - _6469;
                            _6414[1] = float2(1.0) + _6469;
                            _6415[0] = ((float2(2.0) - _6459) / _6414[0]) - float2(1.0);
                            _6415[1] = (_6459 / _6414[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6496 = _6459 * 3.0;
                            _6414[0] = float2(4.0) - _6496;
                            _6414[1] = float2(7.0);
                            _6414[2] = float2(1.0) + _6496;
                            _6415[0] = ((float2(3.0) - (_6459 * 2.0)) / _6414[0]) - float2(2.0);
                            _6415[1] = (float2(3.0) + _6459) / _6414[1];
                            _6415[2] = (_6459 / _6414[2]) + float2(2.0);
                        }
                        int _12979 = _6466 ? 2 : 3;
                        int _11471;
                        float _11474;
                        _11474 = 0.0;
                        _11471 = 0;
                        float _11480;
                        for (; _11471 < _12979; _11474 = _11480, _11471++)
                        {
                            _11480 = _11474;
                            for (int _11477 = 0; _11477 < _12979; )
                            {
                                float2 _6558 = fast::clamp(_260._m22.xy * (_6462 + float2(_6415[_11477].x, _6415[_11471].y)), _6265.xy, _6265.zw);
                                _11480 += ((_6414[_11477].x * _6414[_11471].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6558, _6216).xy, _6216));
                                _11477++;
                                continue;
                            }
                        }
                        _11481 = _11474 * (_6466 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11485 = _11481;
                    break;
                } while(false);
                _11487 = _11485;
                break;
            } while(false);
            float3 _11539;
            float _11542;
            if (_5978 > _260._m17[_11467])
            {
                float _6052 = (_5978 - _260._m17[_11467]) / (_260._m16[_11467] - _260._m17[_11467]);
                int _6054 = _11467 + 1;
                float3 _11540;
                float _11543;
                if (_6054 < _5970)
                {
                    float _11498;
                    do
                    {
                        if (_6114)
                        {
                            _11498 = _260._m22.z;
                            break;
                        }
                        _11498 = fast::max(_260._m25.w * (length(float3(_260._m14[_6054][0].x, _260._m14[_6054][1].x, _260._m14[_6054][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11517;
                    do
                    {
                        float4 _6657 = _260._m14[_6054] * float4(in.m_2783 + (_3511 * (_260._m18[_6054] * (1.0 + (_11498 * _6016)))), 1.0);
                        float _6660 = _6657.x;
                        bool _6661 = _6660 < 0.0;
                        bool _6668;
                        if (!_6661)
                        {
                            _6668 = _6660 > 1.0;
                        }
                        else
                        {
                            _6668 = _6661;
                        }
                        bool _6675;
                        if (!_6668)
                        {
                            _6675 = _6657.y < 0.0;
                        }
                        else
                        {
                            _6675 = _6668;
                        }
                        bool _6682;
                        if (!_6675)
                        {
                            _6682 = _6657.y > 1.0;
                        }
                        else
                        {
                            _6682 = _6675;
                        }
                        if (_6682)
                        {
                            _11517 = 1.0;
                            break;
                        }
                        float2 _6695 = float2(float(_6054 & 1), float(_6054 >> 1)) * _260._m23.xy;
                        float _6702 = fast::min(_6657.z, 1.0) - _260._m19[_6054];
                        float2 _6725 = _6695 + (_6657.xy * _260._m23.xy);
                        float2 _6738 = _260._m22.xy * 0.5;
                        float4 _6751 = float4(_6695 + _6738, (_6695 + _260._m23.xy) - _6738);
                        float _11515;
                        do
                        {
                            int _6768 = int(_6113);
                            if (_6768 > 0)
                            {
                                float2 _6802 = _260._m22.xy * _11498;
                                float _6804 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6812 = 1.0 / float(_6768);
                                float _11513;
                                float _11514;
                                float2 _11516;
                                _11516 = float2(cos(_6804), sin(_6804));
                                _11514 = 0.0;
                                _11513 = 0.0;
                                for (int _11512 = 0; _11512 < _6768; )
                                {
                                    float _6823 = (float(_11512) + 0.5) * _6812;
                                    float _6830 = 1.0 - (0.5 * _6823);
                                    float2 _6840 = fast::clamp(_6725 + ((_11516 * sqrt(_6823)) * _6802), _6751.xy, _6751.zw);
                                    _11516 = float2((_11516.x * (-0.7373688220977783203125)) - (_11516.y * 0.675490319728851318359375), (_11516.x * 0.675490319728851318359375) + (_11516.y * (-0.7373688220977783203125)));
                                    _11514 += _6830;
                                    _11513 += (_6830 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6840, _6702).xy, _6702));
                                    _11512++;
                                    continue;
                                }
                                _11515 = _11513 / _11514;
                                break;
                            }
                            float _11511;
                            do
                            {
                                int _6916 = int(_260._m22.z);
                                if (_6916 <= 0)
                                {
                                    _11511 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6725, _6751.xy, _6751.zw), _6702).xy, _6702);
                                    break;
                                }
                                float2 _6939 = (_6725 / _260._m22.xy) + float2(0.5);
                                float2 _6940 = floor(_6939);
                                float2 _6945 = _6939 - _6940;
                                float2 _6948 = _6940 - float2(0.5);
                                bool _6952 = _6916 == 1;
                                spvUnsafeArray<float2, 3> _6900;
                                spvUnsafeArray<float2, 3> _6901;
                                if (_6952)
                                {
                                    float2 _6955 = _6945 * 2.0;
                                    _6900[0] = float2(3.0) - _6955;
                                    _6900[1] = float2(1.0) + _6955;
                                    _6901[0] = ((float2(2.0) - _6945) / _6900[0]) - float2(1.0);
                                    _6901[1] = (_6945 / _6900[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6982 = _6945 * 3.0;
                                    _6900[0] = float2(4.0) - _6982;
                                    _6900[1] = float2(7.0);
                                    _6900[2] = float2(1.0) + _6982;
                                    _6901[0] = ((float2(3.0) - (_6945 * 2.0)) / _6900[0]) - float2(2.0);
                                    _6901[1] = (float2(3.0) + _6945) / _6900[1];
                                    _6901[2] = (_6945 / _6900[2]) + float2(2.0);
                                }
                                int _12981 = _6952 ? 2 : 3;
                                int _11501;
                                float _11504;
                                _11504 = 0.0;
                                _11501 = 0;
                                float _11510;
                                for (; _11501 < _12981; _11504 = _11510, _11501++)
                                {
                                    _11510 = _11504;
                                    for (int _11507 = 0; _11507 < _12981; )
                                    {
                                        float2 _7044 = fast::clamp(_260._m22.xy * (_6948 + float2(_6901[_11507].x, _6901[_11501].y)), _6751.xy, _6751.zw);
                                        _11510 += ((_6900[_11507].x * _6900[_11501].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7044, _6702).xy, _6702));
                                        _11507++;
                                        continue;
                                    }
                                }
                                _11511 = _11504 * (_6952 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11515 = _11511;
                            break;
                        } while(false);
                        _11517 = _11515;
                        break;
                    } while(false);
                    _11543 = mix(_11487, _11517, _6052);
                    _11540 = mix(_864[_11467], _864[_6054], float3(_6052));
                }
                else
                {
                    _11543 = mix(_11487, 1.0, _6052);
                    _11540 = _864[_11467];
                }
                _11542 = _11543;
                _11539 = _11540;
            }
            else
            {
                _11542 = _11487;
                _11539 = _864[_11467];
            }
            _11545 = select(float3(1.0), _11539, bool3(_260._m22.w > 0.5));
            _11544 = _11542;
            break;
        } while(false);
        float _12429;
        if (_11544 > 0.0)
        {
            float _11625;
            do
            {
                float _7105 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_11576, _3493));
                if ((_260._m21.y < 0.5) || (_7105 <= 0.0))
                {
                    _11625 = 1.0;
                    break;
                }
                int _7116 = int(_260._m24.w);
                int2 _7119 = int2(gl_FragCoord.xy);
                float2 _7126 = float2(_7119) / float2(float(1 << _7116));
                int2 _7130 = _7119 >> int2(_7116);
                int _7133 = int(_260._m21.y);
                float _7144 = (0.004999999888241291046142578125 * _5978) + 0.001000000047497451305389404296875;
                float _7146 = 0.100000001490116119384765625 * _5978;
                float _11603;
                float _11604;
                float _11605;
                _11605 = 0.0;
                _11604 = 255.0;
                _11603 = 0.0;
                float _11611;
                float _11616;
                float _11620;
                float _12918;
                int _11602 = -1;
                float _11612 = _7146;
                for (; _11602 <= 1; _11605 = _11616, _11604 = _12918, _11603 = _11620, _11602++, _11612 = _11611)
                {
                    _11620 = _11603;
                    _11616 = _11605;
                    _11611 = _11612;
                    _12918 = _11604;
                    float _12919;
                    float _12927;
                    float _12929;
                    float _12930;
                    for (int _11607 = -1; _11607 <= 1; _11620 = _12930, _11616 = _12929, _11611 = _12927, _11607++, _12918 = _12919)
                    {
                        int2 _7161 = _7130 + int2(_11607, _11602);
                        int _7163 = _7161.x;
                        bool _7164 = _7163 < 0;
                        bool _7171;
                        if (!_7164)
                        {
                            _7171 = _7161.y < 0;
                        }
                        else
                        {
                            _7171 = _7164;
                        }
                        bool _7179;
                        if (!_7171)
                        {
                            _7179 = _7163 >= _7133;
                        }
                        else
                        {
                            _7179 = _7171;
                        }
                        if (_7179)
                        {
                            _12930 = _11620;
                            _12929 = _11616;
                            _12927 = _11611;
                            _12919 = _12918;
                            continue;
                        }
                        float2 _7188 = fast::max(float2(1.5) - abs(_7126 - float2(_7161)), float2(0.0));
                        float _7193 = _7188.x * _7188.y;
                        int _7200 = (_7161.y * _7133) + _7163;
                        float _7208 = abs(as_type<float>(_1385._m0[_7200] & 4294967040u) - _5978);
                        bool _7211 = _7208 < _11611;
                        float _12922;
                        if (_7211)
                        {
                            _12922 = float(_1385._m0[_7200] & 255u);
                        }
                        else
                        {
                            _12922 = _12918;
                        }
                        float _12984 = _7211 ? _7208 : _11611;
                        if ((_7193 <= 0.0) || (_7208 > _7144))
                        {
                            _12930 = _11620;
                            _12929 = _11616;
                            _12927 = _12984;
                            _12919 = _12922;
                            continue;
                        }
                        _12930 = _11620 + _7193;
                        _12929 = _11616 + (_7193 * float(_1385._m0[_7200] & 255u));
                        _12927 = _12984;
                        _12919 = _12922;
                    }
                }
                float _11606;
                if (_11603 > 0.0)
                {
                    _11606 = _11605 / (255.0 * _11603);
                }
                else
                {
                    _11606 = _11604 * 0.0039215688593685626983642578125;
                }
                _11625 = mix(1.0, _11606, _7105);
                break;
            } while(false);
            _12429 = _11544 * _11625;
        }
        else
        {
            _12429 = _11544;
        }
        _12428 = _12429;
        _12376 = _11646 * _11545;
    }
    else
    {
        _12428 = 1.0;
        _12376 = _11646;
    }
    float3 _3555 = _260._m5.xyz * _260._m4.w;
    bool _3559 = _2092._m6.w > 0.5;
    float _12065;
    if (_3559)
    {
        _12065 = 1.0;
    }
    else
    {
        float4 _12064;
        if (_3168)
        {
            float4 _11958;
            if (_11309.x > 0.0)
            {
                _11958 = _3097.sample(_1742, _11328, gradient2d(_11347.xy, _11347.zw)) * _11309.x;
            }
            else
            {
                _11958 = float4(0.0);
            }
            float4 _12062;
            if (_11309.y > 0.0)
            {
                _12062 = _11958 + (_3097.sample(_1742, _11372, gradient2d(_11392.xy, _11392.zw)) * _11309.y);
            }
            else
            {
                _12062 = _11958;
            }
            float4 _12063;
            if (_11309.z > 0.0)
            {
                _12063 = _12062 + (_3097.sample(_1742, _11419, gradient2d(_11441.xy, _11441.zw)) * _11309.z);
            }
            else
            {
                _12063 = _12062;
            }
            _12064 = _12063;
        }
        else
        {
            _12064 = _3097.sample(_1742, _3164);
        }
        _12065 = 1.0 + (_2092._m4.w * (_12064.x - 1.0));
    }
    float _12172;
    if (_3268)
    {
        float4 _12104;
        if (_3168)
        {
            float4 _12090;
            if (_11309.x > 0.0)
            {
                _12090 = _3592.sample(_1742, _11328, gradient2d(_11347.xy, _11347.zw)) * _11309.x;
            }
            else
            {
                _12090 = float4(0.0);
            }
            float4 _12102;
            if (_11309.y > 0.0)
            {
                _12102 = _12090 + (_3592.sample(_1742, _11372, gradient2d(_11392.xy, _11392.zw)) * _11309.y);
            }
            else
            {
                _12102 = _12090;
            }
            float4 _12103;
            if (_11309.z > 0.0)
            {
                _12103 = _12102 + (_3592.sample(_1742, _11419, gradient2d(_11441.xy, _11441.zw)) * _11309.z);
            }
            else
            {
                _12103 = _12102;
            }
            _12104 = _12103;
        }
        else
        {
            _12104 = _3592.sample(_1742, _3164);
        }
        _12172 = (1.0 + (_2092._m4.w * (_12104.x - 1.0))) * _12118.w;
    }
    else
    {
        _12172 = _12065;
    }
    float _3611 = abs(in.m_2166.w);
    float _12531;
    if (_3611 > 0.0)
    {
        _12531 = _12172 * fast::min(_3611, 1.0);
    }
    else
    {
        _12531 = _12172;
    }
    float3 _12719;
    if (!_3463)
    {
        float _3627 = dot(_11576, _3493);
        float3 _12711;
        if (_260._m29.x > 0.5)
        {
            float _7440 = (_260._m29.z * _11576.x) - (_260._m29.w * _11576.z);
            float _7453 = (_260._m29.w * _11576.x) + (_260._m29.z * _11576.z);
            float _7471 = 1.09254801273345947265625 * _7440;
            spvUnsafeArray<float, 9> _10876 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11576.y, 0.48860299587249755859375 * _7453, 0.48860299587249755859375 * _7440, _7471 * _11576.y, (1.09254801273345947265625 * _11576.y) * _7453, 0.3153919875621795654296875 * (((3.0 * _7453) * _7453) - 1.0), _7471 * _7453, 0.546274006366729736328125 * ((_7440 * _7440) - (_11576.y * _11576.y)) });
            spvUnsafeArray<float, 9> _7385 = _10876;
            float3 _12710;
            _12710 = float3(0.0);
            for (int _12709 = 0; _12709 < 9; )
            {
                _12710 += (_1740.read(uint2((int2(496, 256) + int2(_12709, 0))), 0).xyz * _7385[_12709]);
                _12709++;
                continue;
            }
            _12711 = fast::max(_12710, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12711 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11576.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3677 = (_12376 * ((_12711 * _12531) + ((_3555 * fast::max(_3627, 0.0)) * _12428))) + ((_3555 * ((powr(fast::max(dot(_11576, _3505), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3627))) * _12428);
        float3 _12720;
        if (_260._m13.w > 0.5)
        {
            float2 _7556 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7584 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7556.y) * _260._m13.x) + _7556.x);
            uint _7586 = _7584 >> uint(2);
            uint _7588 = _7584 & 3u;
            uint _7592 = _2912._m0[_7586][_7588] & 65535u;
            uint _7594 = _2912._m0[_7586][_7588] >> uint(16);
            float3 _12721;
            _12721 = _3677;
            float3 _3758;
            spvUnsafeArray<float2, 3> _8158;
            spvUnsafeArray<float2, 3> _8159;
            spvUnsafeArray<float2, 3> _8521;
            spvUnsafeArray<float2, 3> _8522;
            for (uint _12718 = _7592; _12718 < (_7592 + _7594); _12721 = _3758, _12718++)
            {
                uint _7600 = _12718 / 3u;
                uint _7613 = (_2933._m0[_7600 >> uint(2)][_7600 & 3u] >> ((_12718 - (_7600 * 3u)) * 10u)) & 1023u;
                float3 _7630 = _2776._m0[_7613].xyz - in.m_2783;
                float _7633 = dot(_7630, _7630);
                float _7637 = _7633 * _2776._m0[_7613].w;
                float _7642 = fast::clamp(1.0 - (_7637 * _7637), 0.0, 1.0);
                float3 _7647 = _7630 * rsqrt(fast::max(_7633, 9.9999999392252902907785028219223e-09));
                float _7665 = fast::clamp((dot(-_7647, _2818._m0[_7613].xyz) * _2810._m0[_7613].w) + _2818._m0[_7613].w, 0.0, 1.0);
                float3 _7678 = _2810._m0[_7613].xyz * ((((_7642 * _7642) * _7665) * _7665) / fast::max(_7633, 9.9999997473787516355514526367188e-05));
                float3 _12873;
                if (_3516)
                {
                    float _12807;
                    do
                    {
                        uint _7716 = uint(_260._m21.z);
                        if (_7613 < _7716)
                        {
                            float _7738 = _260._m26[_7613].z * fast::max((_260._m15[_7613] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _7762 = _260._m15[_7613] * float4((in.m_2783 + (_3511 * (_7738 * _260._m25.x))) + (_7647 * (_7738 * _260._m25.y)), 1.0);
                            float _7764 = _7762.w;
                            if (_7764 <= 0.0)
                            {
                                _12807 = 1.0;
                                break;
                            }
                            float3 _7773 = _7762.xyz / float3(_7764);
                            float _7775 = _7773.x;
                            bool _7776 = _7775 < 0.0;
                            bool _7783;
                            if (!_7776)
                            {
                                _7783 = _7775 > 1.0;
                            }
                            else
                            {
                                _7783 = _7776;
                            }
                            bool _7790;
                            if (!_7783)
                            {
                                _7790 = _7773.y < 0.0;
                            }
                            else
                            {
                                _7790 = _7783;
                            }
                            bool _7797;
                            if (!_7790)
                            {
                                _7797 = _7773.y > 1.0;
                            }
                            else
                            {
                                _7797 = _7790;
                            }
                            bool _7804;
                            if (!_7797)
                            {
                                _7804 = _7773.z > 1.0;
                            }
                            else
                            {
                                _7804 = _7797;
                            }
                            if (_7804)
                            {
                                _12807 = 1.0;
                                break;
                            }
                            float _7810 = _7773.z;
                            float2 _7983 = _260._m26[_7613].xy + (_7773.xy * _260._m23.zw);
                            float2 _7996 = _260._m22.xy * 0.5;
                            float4 _8009 = float4(_260._m26[_7613].xy + _7996, (_260._m26[_7613].xy + _260._m23.zw) - _7996);
                            float _12805;
                            do
                            {
                                int _8026 = int(_260._m25.z);
                                if (_8026 > 0)
                                {
                                    float2 _8060 = _260._m22.xy * _260._m25.w;
                                    float _8062 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8070 = 1.0 / float(_8026);
                                    float _12803;
                                    float _12804;
                                    float2 _12806;
                                    _12806 = float2(cos(_8062), sin(_8062));
                                    _12804 = 0.0;
                                    _12803 = 0.0;
                                    for (int _12802 = 0; _12802 < _8026; )
                                    {
                                        float _8081 = (float(_12802) + 0.5) * _8070;
                                        float2 _8085 = _12806 * sqrt(_8081);
                                        float _8088 = 1.0 - (0.5 * _8081);
                                        _12806 = float2((_12806.x * (-0.7373688220977783203125)) - (_12806.y * 0.675490319728851318359375), (_12806.x * 0.675490319728851318359375) + (_12806.y * (-0.7373688220977783203125)));
                                        _12804 += _8088;
                                        _12803 += (_8088 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7983 + (_8085 * _8060), _8009.xy, _8009.zw), _7810).xy, _7810));
                                        _12802++;
                                        continue;
                                    }
                                    _12805 = _12803 / _12804;
                                    break;
                                }
                                float _12801;
                                do
                                {
                                    int _8174 = int(_260._m22.z);
                                    if (_8174 <= 0)
                                    {
                                        float2 _8184 = fast::clamp(_7983, _8009.xy, _8009.zw);
                                        _12801 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8184, _7810).xy, _7810);
                                        break;
                                    }
                                    float2 _8197 = (_7983 / _260._m22.xy) + float2(0.5);
                                    float2 _8198 = floor(_8197);
                                    float2 _8203 = _8197 - _8198;
                                    float2 _8206 = _8198 - float2(0.5);
                                    bool _8210 = _8174 == 1;
                                    if (_8210)
                                    {
                                        float2 _8213 = _8203 * 2.0;
                                        _8158[0] = float2(3.0) - _8213;
                                        _8158[1] = float2(1.0) + _8213;
                                        _8159[0] = ((float2(2.0) - _8203) / _8158[0]) - float2(1.0);
                                        _8159[1] = (_8203 / _8158[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8240 = _8203 * 3.0;
                                        _8158[0] = float2(4.0) - _8240;
                                        _8158[1] = float2(7.0);
                                        _8158[2] = float2(1.0) + _8240;
                                        _8159[0] = ((float2(3.0) - (_8203 * 2.0)) / _8158[0]) - float2(2.0);
                                        _8159[1] = (float2(3.0) + _8203) / _8158[1];
                                        _8159[2] = (_8203 / _8158[2]) + float2(2.0);
                                    }
                                    int _12986 = _8210 ? 2 : 3;
                                    int _12791;
                                    float _12794;
                                    _12794 = 0.0;
                                    _12791 = 0;
                                    float _12800;
                                    for (; _12791 < _12986; _12794 = _12800, _12791++)
                                    {
                                        _12800 = _12794;
                                        for (int _12797 = 0; _12797 < _12986; )
                                        {
                                            _12800 += ((_8158[_12797].x * _8158[_12791].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8206 + float2(_8159[_12797].x, _8159[_12791].y)), _8009.xy, _8009.zw), _7810).xy, _7810));
                                            _12797++;
                                            continue;
                                        }
                                    }
                                    _12801 = _12794 * (_8210 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12805 = _12801;
                                break;
                            } while(false);
                            _12807 = _12805;
                            break;
                        }
                        uint _7822 = _7613 - _7716;
                        if (_7822 >= uint(_260._m21.w))
                        {
                            _12807 = 1.0;
                            break;
                        }
                        float _7843 = _260._m27[_7822].w * length(in.m_2783 - _260._m27[_7822].xyz);
                        float3 _7861 = ((in.m_2783 + (_3511 * (_7843 * _260._m25.x))) + (_7647 * (_7843 * _260._m25.y))) - _260._m27[_7822].xyz;
                        float3 _7863 = abs(_7861);
                        float _7865 = _7863.x;
                        float _7867 = _7863.y;
                        bool _7868 = _7865 >= _7867;
                        bool _7876;
                        if (_7868)
                        {
                            _7876 = _7865 >= _7863.z;
                        }
                        else
                        {
                            _7876 = _7868;
                        }
                        float _12771;
                        int _12773;
                        if (_7876)
                        {
                            _12773 = (_7861.x > 0.0) ? 0 : 1;
                            _12771 = _7865;
                        }
                        else
                        {
                            float _7888 = _7863.z;
                            bool _7889 = _7867 >= _7888;
                            int _12774;
                            if (_7889)
                            {
                                _12774 = (_7861.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12774 = (_7861.z > 0.0) ? 4 : 5;
                            }
                            _12773 = _12774;
                            _12771 = _7889 ? _7867 : _7888;
                        }
                        if (_12771 <= 0.0)
                        {
                            _12807 = 1.0;
                            break;
                        }
                        float2 _7926 = float2(dot(_7861, _1181[_12773]), dot(_7861, _1190[_12773])) / float2(_12771 * _260._m24.z);
                        float _7933 = _260._m28[_7822].z + (_260._m28[_7822].w / _12771);
                        if (_7933 > 1.0)
                        {
                            _12807 = 1.0;
                            break;
                        }
                        float2 _7951 = _260._m28[_7822].xy + (float2(float(spvSMod(_12773, 3)), float(_12773 / 3)) * _260._m24.xy);
                        float2 _8346 = _7951 + (float2(0.5 + (0.5 * _7926.x), 0.5 - (0.5 * _7926.y)) * _260._m24.xy);
                        float2 _8359 = _260._m22.xy * 0.5;
                        float4 _8372 = float4(_7951 + _8359, (_7951 + _260._m24.xy) - _8359);
                        float _12789;
                        do
                        {
                            int _8389 = int(_260._m25.z);
                            if (_8389 > 0)
                            {
                                float2 _8423 = _260._m22.xy * _260._m25.w;
                                float _8425 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8433 = 1.0 / float(_8389);
                                float _12787;
                                float _12788;
                                float2 _12790;
                                _12790 = float2(cos(_8425), sin(_8425));
                                _12788 = 0.0;
                                _12787 = 0.0;
                                for (int _12786 = 0; _12786 < _8389; )
                                {
                                    float _8444 = (float(_12786) + 0.5) * _8433;
                                    float2 _8448 = _12790 * sqrt(_8444);
                                    float _8451 = 1.0 - (0.5 * _8444);
                                    _12790 = float2((_12790.x * (-0.7373688220977783203125)) - (_12790.y * 0.675490319728851318359375), (_12790.x * 0.675490319728851318359375) + (_12790.y * (-0.7373688220977783203125)));
                                    _12788 += _8451;
                                    _12787 += (_8451 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8346 + (_8448 * _8423), _8372.xy, _8372.zw), _7933).xy, _7933));
                                    _12786++;
                                    continue;
                                }
                                _12789 = _12787 / _12788;
                                break;
                            }
                            float _12785;
                            do
                            {
                                int _8537 = int(_260._m22.z);
                                if (_8537 <= 0)
                                {
                                    _12785 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8346, _8372.xy, _8372.zw), _7933).xy, _7933);
                                    break;
                                }
                                float2 _8560 = (_8346 / _260._m22.xy) + float2(0.5);
                                float2 _8561 = floor(_8560);
                                float2 _8566 = _8560 - _8561;
                                float2 _8569 = _8561 - float2(0.5);
                                bool _8573 = _8537 == 1;
                                if (_8573)
                                {
                                    float2 _8576 = _8566 * 2.0;
                                    _8521[0] = float2(3.0) - _8576;
                                    _8521[1] = float2(1.0) + _8576;
                                    _8522[0] = ((float2(2.0) - _8566) / _8521[0]) - float2(1.0);
                                    _8522[1] = (_8566 / _8521[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8603 = _8566 * 3.0;
                                    _8521[0] = float2(4.0) - _8603;
                                    _8521[1] = float2(7.0);
                                    _8521[2] = float2(1.0) + _8603;
                                    _8522[0] = ((float2(3.0) - (_8566 * 2.0)) / _8521[0]) - float2(2.0);
                                    _8522[1] = (float2(3.0) + _8566) / _8521[1];
                                    _8522[2] = (_8566 / _8521[2]) + float2(2.0);
                                }
                                int _12989 = _8573 ? 2 : 3;
                                int _12775;
                                float _12778;
                                _12778 = 0.0;
                                _12775 = 0;
                                float _12784;
                                for (; _12775 < _12989; _12778 = _12784, _12775++)
                                {
                                    _12784 = _12778;
                                    for (int _12781 = 0; _12781 < _12989; )
                                    {
                                        _12784 += ((_8521[_12781].x * _8521[_12775].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8569 + float2(_8522[_12781].x, _8522[_12775].y)), _8372.xy, _8372.zw), _7933).xy, _7933));
                                        _12781++;
                                        continue;
                                    }
                                }
                                _12785 = _12778 * (_8573 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12789 = _12785;
                            break;
                        } while(false);
                        _12807 = _12789;
                        break;
                    } while(false);
                    _12873 = _7678 * _12807;
                }
                else
                {
                    _12873 = _7678;
                }
                float _3729 = dot(_11576, _7647);
                _3758 = _12721 + (((_12376 * fast::max(_3729, 0.0)) * _12873) + (_12873 * ((powr(fast::max(dot(_11576, fast::normalize(_7647 + _3500)), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3729))));
            }
            _12720 = _12721;
        }
        else
        {
            _12720 = _3677;
        }
        _12719 = _12720;
    }
    else
    {
        float4 _12218;
        if (_3168)
        {
            float4 _12202;
            if (_11309.x > 0.0)
            {
                _12202 = _3592.sample(_1742, _11328, gradient2d(_11347.xy, _11347.zw)) * _11309.x;
            }
            else
            {
                _12202 = float4(0.0);
            }
            float4 _12216;
            if (_11309.y > 0.0)
            {
                _12216 = _12202 + (_3592.sample(_1742, _11372, gradient2d(_11392.xy, _11392.zw)) * _11309.y);
            }
            else
            {
                _12216 = _12202;
            }
            float4 _12217;
            if (_11309.z > 0.0)
            {
                _12217 = _12216 + (_3592.sample(_1742, _11419, gradient2d(_11441.xy, _11441.zw)) * _11309.z);
            }
            else
            {
                _12217 = _12216;
            }
            _12218 = _12217;
        }
        else
        {
            _12218 = _3592.sample(_1742, _3164);
        }
        float _3785 = fast::clamp((_2092._m4.x * _12218.z) * in.m_3781.y, 0.0, 1.0);
        float _3796 = fast::clamp((_2092._m4.y * _12218.y) * in.m_3781.x, 0.04500000178813934326171875, 1.0);
        float _12367;
        float _12385;
        if (_12235 > 0.0)
        {
            _12385 = mix(_3785, _12309.y, _12235);
            _12367 = mix(_3796, fast::max(_12309.x, 0.04500000178813934326171875), _12235);
        }
        else
        {
            _12385 = _3785;
            _12367 = _3796;
        }
        float _3815 = _12367 * _12367;
        float3 _3820 = _12376 * (1.0 - _12385);
        float3 _3826 = mix(float3(0.039999999105930328369140625), _12376, float3(_12385));
        bool _3830 = _11461 > 0.0;
        float3 _12412;
        if (_3830)
        {
            float3 _3835 = dfdx(in.m_2783);
            float3 _3837 = dfdy(in.m_2783);
            float3 _3838 = cross(_3835, _3837);
            float3 _12413;
            if (dot(_3838, _3838) > 9.9999996826552253889678874634872e-21)
            {
                _12413 = fast::normalize((fast::normalize(_3838) * ((dot(_3838, _3500) < 0.0) ? (-1.0) : 1.0)) + (_11576 - _3264));
            }
            else
            {
                _12413 = _11576;
            }
            _12412 = _12413;
        }
        else
        {
            _12412 = _11576;
        }
        float _3864 = fast::max(dot(_12412, _3500), 9.9999997473787516355514526367188e-05);
        float _3873 = dot(_12412, _3493);
        float _3874 = fast::clamp(_3873, 0.0, 1.0);
        float _3879 = fast::clamp(dot(_12412, _3505), 0.0, 1.0);
        float _3884 = fast::clamp(dot(_3500, _3505), 0.0, 1.0);
        float _12416;
        float _12417;
        if (_3830)
        {
            _12417 = fast::max(_3864, 0.5);
            _12416 = fast::max(_3884, 0.5);
        }
        else
        {
            _12417 = _3864;
            _12416 = _3884;
        }
        float3 _8766 = float3(1.0) - _3826;
        float3 _8769 = _3826 + (_8766 * powr(1.0 - _12416, 5.0));
        float _8776 = _3815 * _3815;
        float _8781 = _8776 - 1.0;
        float _8783 = ((_3879 * _3879) * _8781) + 1.0;
        float _8803 = 1.0 - _8776;
        float _8807 = sqrt(((_12417 * _12417) * _8803) + _8776);
        float3 _3930 = (((((float3(1.0) - _8769) * _3820) * fast::clamp(dot(_11576, _3493), 0.0, 1.0)) + (((_8769 * ((_8776 / ((3.1415927410125732421875 * _8783) * _8783)) * (0.5 / fast::max((_3874 * _8807) + (_12417 * sqrt(((_3874 * _3874) * _8803) + _8776)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3874)) * _3555) * _12428;
        float3 _12545;
        if (_3830)
        {
            _12545 = _3930 + (((((_3820 * _3555) * _12428) * _11461) * fast::clamp(-_3873, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3500, _3493), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12545 = _3930;
        }
        float3 _12467;
        float2 _12491;
        float3 _12503;
        if (_260._m29.x > 0.5)
        {
            float4 _8840 = _1846.sample(_1848, (((float2(_12417, _12367) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8899 = (_260._m29.z * _11576.x) - (_260._m29.w * _11576.z);
            float _8912 = (_260._m29.w * _11576.x) + (_260._m29.z * _11576.z);
            float _8930 = 1.09254801273345947265625 * _8899;
            spvUnsafeArray<float, 9> _10857 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11576.y, 0.48860299587249755859375 * _8912, 0.48860299587249755859375 * _8899, _8930 * _11576.y, (1.09254801273345947265625 * _11576.y) * _8912, 0.3153919875621795654296875 * (((3.0 * _8912) * _8912) - 1.0), _8930 * _8912, 0.546274006366729736328125 * ((_8899 * _8899) - (_11576.y * _11576.y)) });
            spvUnsafeArray<float, 9> _8844 = _10857;
            float3 _12449;
            _12449 = float3(0.0);
            for (int _12448 = 0; _12448 < 9; )
            {
                _12449 += (_1740.read(uint2((int2(496, 256) + int2(_12448, 0))), 0).xyz * _8844[_12448]);
                _12448++;
                continue;
            }
            float3 _3982 = reflect(-_3500, _12412);
            float _9025 = _3982.x;
            float _9030 = _3982.z;
            float2 _9062 = float2((precise::atan2((_260._m29.z * _9025) - (_260._m29.w * _9030), -((_260._m29.w * _9025) + (_260._m29.z * _9030))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3982.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8994 = _12367 * 5.0;
            int _8997 = min(int(_8994), 4);
            float2 _9083 = (_9062 * float2(_1802[_8997].zw)) - float2(0.5);
            float2 _9085 = floor(_9083);
            float2 _9088 = _9083 - _9085;
            int _9091 = int(_9085.x);
            int _9094 = int(_9085.y);
            int _12452;
            if (_9091 < 0)
            {
                _12452 = _9091 + _1802[_8997].z;
            }
            else
            {
                _12452 = _9091;
            }
            int _12453;
            if (_12452 >= _1802[_8997].z)
            {
                _12453 = _12452 - _1802[_8997].z;
            }
            else
            {
                _12453 = _12452;
            }
            int _9114 = _12453 + 1;
            int _12990 = (_9114 == _1802[_8997].z) ? 0 : _9114;
            int _9129 = min((_9094 + 1), (_1802[_8997].w - 1));
            int _9131 = max(_9094, 0);
            float3 _9184 = float3(_9088.x);
            int _9004 = _8997 + 1;
            float2 _9216 = (_9062 * float2(_1802[_9004].zw)) - float2(0.5);
            float2 _9218 = floor(_9216);
            float2 _9221 = _9216 - _9218;
            int _9224 = int(_9218.x);
            int _9227 = int(_9218.y);
            int _12459;
            if (_9224 < 0)
            {
                _12459 = _9224 + _1802[_9004].z;
            }
            else
            {
                _12459 = _9224;
            }
            int _12460;
            if (_12459 >= _1802[_9004].z)
            {
                _12460 = _12459 - _1802[_9004].z;
            }
            else
            {
                _12460 = _12459;
            }
            int _9247 = _12460 + 1;
            int _12991 = (_9247 == _1802[_9004].z) ? 0 : _9247;
            int _9262 = min((_9227 + 1), (_1802[_9004].w - 1));
            int _9264 = max(_9227, 0);
            float3 _9317 = float3(_9221.x);
            float3 _9019 = mix(mix(mix(_1740.read(uint2((_1802[_8997].xy + int2(_12453, _9131))), 0).xyz, _1740.read(uint2((_1802[_8997].xy + int2(_12990, _9131))), 0).xyz, _9184), mix(_1740.read(uint2((_1802[_8997].xy + int2(_12453, _9129))), 0).xyz, _1740.read(uint2((_1802[_8997].xy + int2(_12990, _9129))), 0).xyz, _9184), float3(_9088.y)), mix(mix(_1740.read(uint2((_1802[_9004].xy + int2(_12460, _9264))), 0).xyz, _1740.read(uint2((_1802[_9004].xy + int2(_12991, _9264))), 0).xyz, _9317), mix(_1740.read(uint2((_1802[_9004].xy + int2(_12460, _9262))), 0).xyz, _1740.read(uint2((_1802[_9004].xy + int2(_12991, _9262))), 0).xyz, _9317), float3(_9221.y)), float3(_8994 - float(_8997))) * _260._m29.y;
            _12503 = fast::max(_12449, float3(0.0)) * _260._m29.y;
            _12491 = _8840.xy;
            _12467 = _9019;
        }
        else
        {
            float4 _9335 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12367) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9337 = _9335.x;
            float3 _9372 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11576.y * 0.5) + 0.5)) * _260._m8.w;
            _12503 = _9372;
            _12491 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9337 * _9337, exp2((-9.27999973297119140625) * _12417)) * _9337) + _9335.y)) + _9335.zw;
            _12467 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3500, _12412).y * 0.5) + 0.5)) * _260._m8.w, _9372, float3(_12367));
        }
        bool _4014;
        if (_3559)
        {
            _4014 = _260._m33.z > 0.5;
        }
        else
        {
            _4014 = _3559;
        }
        float3 _12512;
        if (_4014)
        {
            float3 _12488;
            do
            {
                float _9451 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2783) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3511, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12367));
                if (_9451 <= 0.0)
                {
                    _12488 = _12467;
                    break;
                }
                float4 _9476 = _260._m30 * float4(in.m_2783 + ((_11576 - (_260._m31.xyz * dot(_11576, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9489 = ((float2(_9476.x, -_9476.y) / float2(_9476.w)) * 0.5) + float2(0.5);
                float _9493 = _260._m32.z * _12367;
                float3 _12486;
                float _12487;
                _12487 = 0.0;
                _12486 = float3(0.0);
                for (int _12485 = 0; _12485 < 12; )
                {
                    float _9500 = float(_12485);
                    float _9508 = _9500 * 2.3999631404876708984375;
                    float2 _9520 = _9489 + (float2(cos(_9508) * _260._m33.y, sin(_9508)) * (sqrt((_9500 + 0.5) * 0.083333335816860198974609375) * _9493));
                    float2 _9525 = fast::min(_9520, float2(1.0) - _9520);
                    float _9531 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9525.x, _9525.y));
                    float4 _9539 = _3097.sample(_1742, fast::clamp(_9520, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9541 = _9539.xyz;
                    _12487 += (_9539.w * _9531);
                    _12486 += ((_9541 / (float3(1.0) - fast::min(_9541, float3(0.99500000476837158203125)))) * _9531);
                    _12485++;
                    continue;
                }
                _12488 = mix(_12467, (_12486 * float3(0.083333335816860198974609375)) + (_12467 * (1.0 - (_12487 * 0.083333335816860198974609375))), float3(_9451));
                break;
            } while(false);
            _12512 = _12488;
        }
        else
        {
            _12512 = _12467;
        }
        float3 _4034 = (_3826 * _12491.x) + float3(_12491.y);
        float3 _4050 = _12545 + (((((float3(1.0) - _4034) * _3820) * _12503) + (_4034 * _12512)) * _12531);
        float3 _12722;
        if (_260._m13.w > 0.5)
        {
            float2 _9605 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9633 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9605.y) * _260._m13.x) + _9605.x);
            uint _9635 = _9633 >> uint(2);
            uint _9637 = _9633 & 3u;
            uint _9641 = _2912._m0[_9635][_9637] & 65535u;
            uint _9643 = _2912._m0[_9635][_9637] >> uint(16);
            float3 _12667;
            _12667 = _4050;
            float3 _4150;
            spvUnsafeArray<float2, 3> _10207;
            spvUnsafeArray<float2, 3> _10208;
            spvUnsafeArray<float2, 3> _10570;
            spvUnsafeArray<float2, 3> _10571;
            for (uint _12548 = _9641; _12548 < (_9641 + _9643); _12667 = _4150, _12548++)
            {
                uint _9649 = _12548 / 3u;
                uint _9662 = (_2933._m0[_9649 >> uint(2)][_9649 & 3u] >> ((_12548 - (_9649 * 3u)) * 10u)) & 1023u;
                float3 _9679 = _2776._m0[_9662].xyz - in.m_2783;
                float _9682 = dot(_9679, _9679);
                float _9686 = _9682 * _2776._m0[_9662].w;
                float _9691 = fast::clamp(1.0 - (_9686 * _9686), 0.0, 1.0);
                float3 _9696 = _9679 * rsqrt(fast::max(_9682, 9.9999999392252902907785028219223e-09));
                float _9714 = fast::clamp((dot(-_9696, _2818._m0[_9662].xyz) * _2810._m0[_9662].w) + _2818._m0[_9662].w, 0.0, 1.0);
                float3 _9727 = _2810._m0[_9662].xyz * ((((_9691 * _9691) * _9714) * _9714) / fast::max(_9682, 9.9999997473787516355514526367188e-05));
                float3 _12665;
                if (_3516)
                {
                    float _12585;
                    do
                    {
                        uint _9765 = uint(_260._m21.z);
                        if (_9662 < _9765)
                        {
                            float _9787 = _260._m26[_9662].z * fast::max((_260._m15[_9662] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _9811 = _260._m15[_9662] * float4((in.m_2783 + (_3511 * (_9787 * _260._m25.x))) + (_9696 * (_9787 * _260._m25.y)), 1.0);
                            float _9813 = _9811.w;
                            if (_9813 <= 0.0)
                            {
                                _12585 = 1.0;
                                break;
                            }
                            float3 _9822 = _9811.xyz / float3(_9813);
                            float _9824 = _9822.x;
                            bool _9825 = _9824 < 0.0;
                            bool _9832;
                            if (!_9825)
                            {
                                _9832 = _9824 > 1.0;
                            }
                            else
                            {
                                _9832 = _9825;
                            }
                            bool _9839;
                            if (!_9832)
                            {
                                _9839 = _9822.y < 0.0;
                            }
                            else
                            {
                                _9839 = _9832;
                            }
                            bool _9846;
                            if (!_9839)
                            {
                                _9846 = _9822.y > 1.0;
                            }
                            else
                            {
                                _9846 = _9839;
                            }
                            bool _9853;
                            if (!_9846)
                            {
                                _9853 = _9822.z > 1.0;
                            }
                            else
                            {
                                _9853 = _9846;
                            }
                            if (_9853)
                            {
                                _12585 = 1.0;
                                break;
                            }
                            float _9859 = _9822.z;
                            float2 _10032 = _260._m26[_9662].xy + (_9822.xy * _260._m23.zw);
                            float2 _10045 = _260._m22.xy * 0.5;
                            float4 _10058 = float4(_260._m26[_9662].xy + _10045, (_260._m26[_9662].xy + _260._m23.zw) - _10045);
                            float _12583;
                            do
                            {
                                int _10075 = int(_260._m25.z);
                                if (_10075 > 0)
                                {
                                    float2 _10109 = _260._m22.xy * _260._m25.w;
                                    float _10111 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10119 = 1.0 / float(_10075);
                                    float _12581;
                                    float _12582;
                                    float2 _12584;
                                    _12584 = float2(cos(_10111), sin(_10111));
                                    _12582 = 0.0;
                                    _12581 = 0.0;
                                    for (int _12580 = 0; _12580 < _10075; )
                                    {
                                        float _10130 = (float(_12580) + 0.5) * _10119;
                                        float2 _10134 = _12584 * sqrt(_10130);
                                        float _10137 = 1.0 - (0.5 * _10130);
                                        _12584 = float2((_12584.x * (-0.7373688220977783203125)) - (_12584.y * 0.675490319728851318359375), (_12584.x * 0.675490319728851318359375) + (_12584.y * (-0.7373688220977783203125)));
                                        _12582 += _10137;
                                        _12581 += (_10137 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10032 + (_10134 * _10109), _10058.xy, _10058.zw), _9859).xy, _9859));
                                        _12580++;
                                        continue;
                                    }
                                    _12583 = _12581 / _12582;
                                    break;
                                }
                                float _12579;
                                do
                                {
                                    int _10223 = int(_260._m22.z);
                                    if (_10223 <= 0)
                                    {
                                        float2 _10233 = fast::clamp(_10032, _10058.xy, _10058.zw);
                                        _12579 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10233, _9859).xy, _9859);
                                        break;
                                    }
                                    float2 _10246 = (_10032 / _260._m22.xy) + float2(0.5);
                                    float2 _10247 = floor(_10246);
                                    float2 _10252 = _10246 - _10247;
                                    float2 _10255 = _10247 - float2(0.5);
                                    bool _10259 = _10223 == 1;
                                    if (_10259)
                                    {
                                        float2 _10262 = _10252 * 2.0;
                                        _10207[0] = float2(3.0) - _10262;
                                        _10207[1] = float2(1.0) + _10262;
                                        _10208[0] = ((float2(2.0) - _10252) / _10207[0]) - float2(1.0);
                                        _10208[1] = (_10252 / _10207[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10289 = _10252 * 3.0;
                                        _10207[0] = float2(4.0) - _10289;
                                        _10207[1] = float2(7.0);
                                        _10207[2] = float2(1.0) + _10289;
                                        _10208[0] = ((float2(3.0) - (_10252 * 2.0)) / _10207[0]) - float2(2.0);
                                        _10208[1] = (float2(3.0) + _10252) / _10207[1];
                                        _10208[2] = (_10252 / _10207[2]) + float2(2.0);
                                    }
                                    int _12993 = _10259 ? 2 : 3;
                                    int _12569;
                                    float _12572;
                                    _12572 = 0.0;
                                    _12569 = 0;
                                    float _12578;
                                    for (; _12569 < _12993; _12572 = _12578, _12569++)
                                    {
                                        _12578 = _12572;
                                        for (int _12575 = 0; _12575 < _12993; )
                                        {
                                            _12578 += ((_10207[_12575].x * _10207[_12569].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10255 + float2(_10208[_12575].x, _10208[_12569].y)), _10058.xy, _10058.zw), _9859).xy, _9859));
                                            _12575++;
                                            continue;
                                        }
                                    }
                                    _12579 = _12572 * (_10259 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12583 = _12579;
                                break;
                            } while(false);
                            _12585 = _12583;
                            break;
                        }
                        uint _9871 = _9662 - _9765;
                        if (_9871 >= uint(_260._m21.w))
                        {
                            _12585 = 1.0;
                            break;
                        }
                        float _9892 = _260._m27[_9871].w * length(in.m_2783 - _260._m27[_9871].xyz);
                        float3 _9910 = ((in.m_2783 + (_3511 * (_9892 * _260._m25.x))) + (_9696 * (_9892 * _260._m25.y))) - _260._m27[_9871].xyz;
                        float3 _9912 = abs(_9910);
                        float _9914 = _9912.x;
                        float _9916 = _9912.y;
                        bool _9917 = _9914 >= _9916;
                        bool _9925;
                        if (_9917)
                        {
                            _9925 = _9914 >= _9912.z;
                        }
                        else
                        {
                            _9925 = _9917;
                        }
                        float _12549;
                        int _12551;
                        if (_9925)
                        {
                            _12551 = (_9910.x > 0.0) ? 0 : 1;
                            _12549 = _9914;
                        }
                        else
                        {
                            float _9937 = _9912.z;
                            bool _9938 = _9916 >= _9937;
                            int _12552;
                            if (_9938)
                            {
                                _12552 = (_9910.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12552 = (_9910.z > 0.0) ? 4 : 5;
                            }
                            _12551 = _12552;
                            _12549 = _9938 ? _9916 : _9937;
                        }
                        if (_12549 <= 0.0)
                        {
                            _12585 = 1.0;
                            break;
                        }
                        float2 _9975 = float2(dot(_9910, _1181[_12551]), dot(_9910, _1190[_12551])) / float2(_12549 * _260._m24.z);
                        float _9982 = _260._m28[_9871].z + (_260._m28[_9871].w / _12549);
                        if (_9982 > 1.0)
                        {
                            _12585 = 1.0;
                            break;
                        }
                        float2 _10000 = _260._m28[_9871].xy + (float2(float(spvSMod(_12551, 3)), float(_12551 / 3)) * _260._m24.xy);
                        float2 _10395 = _10000 + (float2(0.5 + (0.5 * _9975.x), 0.5 - (0.5 * _9975.y)) * _260._m24.xy);
                        float2 _10408 = _260._m22.xy * 0.5;
                        float4 _10421 = float4(_10000 + _10408, (_10000 + _260._m24.xy) - _10408);
                        float _12567;
                        do
                        {
                            int _10438 = int(_260._m25.z);
                            if (_10438 > 0)
                            {
                                float2 _10472 = _260._m22.xy * _260._m25.w;
                                float _10474 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10482 = 1.0 / float(_10438);
                                float _12565;
                                float _12566;
                                float2 _12568;
                                _12568 = float2(cos(_10474), sin(_10474));
                                _12566 = 0.0;
                                _12565 = 0.0;
                                for (int _12564 = 0; _12564 < _10438; )
                                {
                                    float _10493 = (float(_12564) + 0.5) * _10482;
                                    float2 _10497 = _12568 * sqrt(_10493);
                                    float _10500 = 1.0 - (0.5 * _10493);
                                    _12568 = float2((_12568.x * (-0.7373688220977783203125)) - (_12568.y * 0.675490319728851318359375), (_12568.x * 0.675490319728851318359375) + (_12568.y * (-0.7373688220977783203125)));
                                    _12566 += _10500;
                                    _12565 += (_10500 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10395 + (_10497 * _10472), _10421.xy, _10421.zw), _9982).xy, _9982));
                                    _12564++;
                                    continue;
                                }
                                _12567 = _12565 / _12566;
                                break;
                            }
                            float _12563;
                            do
                            {
                                int _10586 = int(_260._m22.z);
                                if (_10586 <= 0)
                                {
                                    _12563 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10395, _10421.xy, _10421.zw), _9982).xy, _9982);
                                    break;
                                }
                                float2 _10609 = (_10395 / _260._m22.xy) + float2(0.5);
                                float2 _10610 = floor(_10609);
                                float2 _10615 = _10609 - _10610;
                                float2 _10618 = _10610 - float2(0.5);
                                bool _10622 = _10586 == 1;
                                if (_10622)
                                {
                                    float2 _10625 = _10615 * 2.0;
                                    _10570[0] = float2(3.0) - _10625;
                                    _10570[1] = float2(1.0) + _10625;
                                    _10571[0] = ((float2(2.0) - _10615) / _10570[0]) - float2(1.0);
                                    _10571[1] = (_10615 / _10570[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10652 = _10615 * 3.0;
                                    _10570[0] = float2(4.0) - _10652;
                                    _10570[1] = float2(7.0);
                                    _10570[2] = float2(1.0) + _10652;
                                    _10571[0] = ((float2(3.0) - (_10615 * 2.0)) / _10570[0]) - float2(2.0);
                                    _10571[1] = (float2(3.0) + _10615) / _10570[1];
                                    _10571[2] = (_10615 / _10570[2]) + float2(2.0);
                                }
                                int _12996 = _10622 ? 2 : 3;
                                int _12553;
                                float _12556;
                                _12556 = 0.0;
                                _12553 = 0;
                                float _12562;
                                for (; _12553 < _12996; _12556 = _12562, _12553++)
                                {
                                    _12562 = _12556;
                                    for (int _12559 = 0; _12559 < _12996; )
                                    {
                                        _12562 += ((_10570[_12559].x * _10570[_12553].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10618 + float2(_10571[_12559].x, _10571[_12553].y)), _10421.xy, _10421.zw), _9982).xy, _9982));
                                        _12559++;
                                        continue;
                                    }
                                }
                                _12563 = _12556 * (_10622 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12567 = _12563;
                            break;
                        } while(false);
                        _12585 = _12567;
                        break;
                    } while(false);
                    _12665 = _9727 * _12585;
                }
                else
                {
                    _12665 = _9727;
                }
                float3 _4102 = fast::normalize(_9696 + _3500);
                float _4107 = fast::clamp(dot(_11576, _9696), 0.0, 1.0);
                float _4112 = fast::clamp(dot(_11576, _4102), 0.0, 1.0);
                float3 _10757 = _3826 + (_8766 * powr(1.0 - fast::clamp(dot(_3500, _4102), 0.0, 1.0), 5.0));
                float _10771 = ((_4112 * _4112) * _8781) + 1.0;
                _4150 = _12667 + (((((float3(1.0) - _10757) * _3820) + ((_10757 * ((_8776 / ((3.1415927410125732421875 * _10771) * _10771)) * (0.5 / fast::max((_4107 * _8807) + (_12417 * sqrt(((_4107 * _4107) * _8803) + _8776)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4107) * _12665);
            }
            _12722 = _12667;
        }
        else
        {
            _12722 = _4050;
        }
        _12719 = _12722;
    }
    float4 _4167 = _4162.sample(_1742, _3164);
    float _4188 = -length(_3499);
    float _12768;
    if (_260._m9.w != 0.0)
    {
        float _4212 = _260._m9.w * (in.m_2783 - _260._m6.xyz).y;
        float _12765;
        if (abs(_4212) < 9.9999997473787516355514526367188e-05)
        {
            _12765 = 1.0 - (0.5 * _4212);
        }
        else
        {
            _12765 = (1.0 - exp(fast::min(-_4212, 60.0))) / _4212;
        }
        _12768 = 1.0 - exp((_4188 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12765);
    }
    else
    {
        _12768 = 1.0 - exp(_4188 * _260._m7.w);
    }
    float3 _4263 = mix(mix(_12719, _12376, float3(_2092._m1.y)) + (((_2092._m5.xyz * _4167.xyz) * (float3(1.0) + in.m_3513.yzw)) * in.m_3781.z), _260._m7.xyz, float3(_12768));
    float3 _12769;
    if (_260._m33.w > 0.5)
    {
        _12769 = _4263 / (float3(1.0) + _4263);
    }
    else
    {
        _12769 = _4263;
    }
    out.m_4275 = float4(_12769, ((in.m_3183.w * _2092._m0.w) * _11271.w) * in.m_3203.w);
    float2 _12770;
    do
    {
        if (in.m_4285.w <= 0.0)
        {
            _12770 = float2(0.0);
            break;
        }
        _12770 = ((in.m_4285.xy / float2(in.m_4285.w)) - (in.m_4284.xy / float2(in.m_4284.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4283 = _12770;
    return out;
}

