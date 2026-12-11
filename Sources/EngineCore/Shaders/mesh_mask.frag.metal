// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: a994c70b1e2c0e6a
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

constant float3 _11297 = {};
constant float2 _11335 = {};
constant float4 _11350 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1802 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4269 [[color(0)]];
    float2 m_4277 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2783 [[user(locn0)]];
    float3 m_2161 [[user(locn1)]];
    float2 m_3150 [[user(locn2)]];
    float4 m_3183 [[user(locn3)]];
    float3 m_2195 [[user(locn4)]];
    float4 m_3517 [[user(locn5)]];
    float4 m_4278 [[user(locn6)]];
    float4 m_4279 [[user(locn7)]];
    float4 m_2166 [[user(locn8)]];
    float3 m_2301 [[user(locn11)]];
    float3 m_2303 [[user(locn12)]];
    float3 m_2305 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2090& _2092 [[buffer(2)]], constant _2774& _2776 [[buffer(3)]], constant _2808& _2810 [[buffer(4)]], constant _2816& _2818 [[buffer(5)]], constant _2910& _2912 [[buffer(6)]], constant _2931& _2933 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1383& _1385 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3174 [[texture(1)]], texture2d<float> _3596 [[texture(2)]], texture2d<float> _2558 [[texture(3)]], texture2d<float> _3097 [[texture(4)]], texture2d<float> _4159 [[texture(5)]], texture2d<float> _1740 [[texture(6)]], texture2d<float> _1846 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1742 [[sampler(1)]], sampler _1848 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3164 = float2(dot(_2092._m2.xy, in.m_3150) + _2092._m2.z, dot(_2092._m3.xy, in.m_3150) + _2092._m3.z);
    bool _3168 = _2092._m7.x > 0.0;
    float4 _11266;
    float3 _11284;
    float3 _11304;
    float2 _11323;
    float4 _11342;
    float2 _11367;
    float4 _11387;
    float2 _11414;
    float4 _11436;
    if (_3168)
    {
        float3 _4406 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * fast::normalize(in.m_2161));
        float3 _4412 = fast::max(abs(_4406) - float3(0.5), float3(0.0));
        float3 _4415 = _4412 * _4412;
        float3 _4427 = _4415 / float3(fast::max((_4415.x + _4415.y) + _4415.z, 9.9999999392252902907785028219223e-09));
        float3 _4430 = in.m_2195 * _2092._m7.x;
        float3 _4432 = dfdx(in.m_2195);
        float3 _4434 = _4432 * _2092._m7.x;
        float3 _4436 = dfdy(in.m_2195);
        float3 _4438 = _4436 * _2092._m7.x;
        bool _4497 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float2 _11254;
        if (_4497)
        {
            _11254 = _4430.yz;
        }
        else
        {
            _11254 = float2(_4430.z, -_4430.y);
        }
        float2 _4446 = _11254 + _2092._m7.zw;
        bool _4514 = _2092._m7.y > 1.5;
        float2 _11255;
        if (_4514)
        {
            _11255 = _4430.zx;
        }
        else
        {
            _11255 = _4430.xz;
        }
        float2 _4451 = _11255 + _2092._m7.zw;
        float2 _11256;
        if (_4497)
        {
            _11256 = _4430.yx;
        }
        else
        {
            _11256 = float2(_4430.x, -_4430.y);
        }
        float2 _4456 = _11256 + _2092._m7.zw;
        float2 _11257;
        if (_4497)
        {
            _11257 = _4434.yz;
        }
        else
        {
            _11257 = float2(_4434.z, -_4434.y);
        }
        float2 _11258;
        if (_4497)
        {
            _11258 = _4438.yz;
        }
        else
        {
            _11258 = float2(_4438.z, -_4438.y);
        }
        float4 _4467 = float4(_11257, _11258);
        float2 _11259;
        if (_4514)
        {
            _11259 = _4434.zx;
        }
        else
        {
            _11259 = _4434.xz;
        }
        float2 _11260;
        if (_4514)
        {
            _11260 = _4438.zx;
        }
        else
        {
            _11260 = _4438.xz;
        }
        float4 _4478 = float4(_11259, _11260);
        float2 _11261;
        if (_4497)
        {
            _11261 = _4434.yx;
        }
        else
        {
            _11261 = float2(_4434.x, -_4434.y);
        }
        float2 _11262;
        if (_4497)
        {
            _11262 = _4438.yx;
        }
        else
        {
            _11262 = float2(_4438.x, -_4438.y);
        }
        float4 _4489 = float4(_11261, _11262);
        float _4653 = _4427.x;
        float4 _11263;
        if (_4653 > 0.0)
        {
            _11263 = _3174.sample(_1742, _4446, gradient2d(_4467.xy, _4467.zw)) * _4653;
        }
        else
        {
            _11263 = float4(0.0);
        }
        float _4672 = _4427.y;
        float4 _11264;
        if (_4672 > 0.0)
        {
            _11264 = _11263 + (_3174.sample(_1742, _4451, gradient2d(_4478.xy, _4478.zw)) * _4672);
        }
        else
        {
            _11264 = _11263;
        }
        float _4691 = _4427.z;
        float4 _11265;
        if (_4691 > 0.0)
        {
            _11265 = _11264 + (_3174.sample(_1742, _4456, gradient2d(_4489.xy, _4489.zw)) * _4691);
        }
        else
        {
            _11265 = _11264;
        }
        _11436 = _4489;
        _11414 = _4456;
        _11387 = _4478;
        _11367 = _4451;
        _11342 = _4467;
        _11323 = _4446;
        _11304 = _4427;
        _11284 = _4406;
        _11266 = _11265;
    }
    else
    {
        _11436 = _11350;
        _11414 = _11335;
        _11387 = _11350;
        _11367 = _11335;
        _11342 = _11350;
        _11323 = _11335;
        _11304 = _11297;
        _11284 = _11297;
        _11266 = _3174.sample(_1742, _3164);
    }
    float3 _3192 = (in.m_3183.xyz * _2092._m0.xyz) * _11266.xyz;
    if ((_2092._m0.w * _11266.w) < _2092._m6.x)
    {
        discard_fragment();
    }
    float3 _11269;
    if (_2092._m1.x > 0.5)
    {
        float2 _3226 = floor(in.m_2783.xz * float2(0.5));
        _11269 = _3192 * ((mod(abs(_3226.x + _3226.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11269 = _3192;
    }
    float3 _11641;
    float _12230;
    float2 _12304;
    if (_2092._m3.w > 0.5)
    {
        float3 _4768;
        float2 _4775;
        float _11267;
        do
        {
            float3 _4739 = float4(_2092._m2.w, _2092._m3.w, 0.0, 0.0).xyy;
            float3 _4742 = floor(_4739 * float3(1.52587890625e-05));
            float3 _4747 = _4739 - (_4742 * 65536.0);
            float3 _4750 = floor(_4747 * float3(0.00390625));
            float3 _4758 = _4747 - (_4750 * 256.0);
            _4768 = (float3(_4758.x, _4750.x, _4742.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4775 = float2(_4758.y, _4750.y) * float2(0.0039215688593685626983642578125);
            float _4778 = _4742.y - 128.0;
            float _4784 = floor(_4778 * 0.03125) * 0.3333333432674407958984375;
            float3 _4790 = fast::normalize(in.m_2161);
            float _4794 = dot(_4790, in.m_2166.xyz);
            float _4806 = (_4794 / fast::max(length(in.m_2166.xyz - (_4790 * _4794)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4806) < (-2.0))
            {
                _11267 = 0.0;
                break;
            }
            float3 _4814 = in.m_2195 * (4.0 * exp2(mod(_4778, 32.0) * 0.3333333432674407958984375));
            float3 _4858 = floor(_4814);
            float3 _4861 = _4814 - _4858;
            float3 _4869 = (_4861 * _4861) * (float3(3.0) - (_4861 * 2.0));
            uint3 _4936 = uint3(int3(_4858));
            uint _4949 = (((_4936.x * 1597334677u) ^ (_4936.y * 3812015801u)) ^ (_4936.z * 2798796415u)) * 1597334677u;
            uint3 _4964 = uint3(int3(_4858 + float3(1.0, 0.0, 0.0)));
            uint _4977 = (((_4964.x * 1597334677u) ^ (_4964.y * 3812015801u)) ^ (_4964.z * 2798796415u)) * 1597334677u;
            float _4878 = _4869.x;
            uint3 _4992 = uint3(int3(_4858 + float3(0.0, 1.0, 0.0)));
            uint _5005 = (((_4992.x * 1597334677u) ^ (_4992.y * 3812015801u)) ^ (_4992.z * 2798796415u)) * 1597334677u;
            uint3 _5020 = uint3(int3(_4858 + float3(1.0, 1.0, 0.0)));
            uint _5033 = (((_5020.x * 1597334677u) ^ (_5020.y * 3812015801u)) ^ (_5020.z * 2798796415u)) * 1597334677u;
            float _4894 = _4869.y;
            uint3 _5048 = uint3(int3(_4858 + float3(0.0, 0.0, 1.0)));
            uint _5061 = (((_5048.x * 1597334677u) ^ (_5048.y * 3812015801u)) ^ (_5048.z * 2798796415u)) * 1597334677u;
            uint3 _5076 = uint3(int3(_4858 + float3(1.0, 0.0, 1.0)));
            uint _5089 = (((_5076.x * 1597334677u) ^ (_5076.y * 3812015801u)) ^ (_5076.z * 2798796415u)) * 1597334677u;
            uint3 _5104 = uint3(int3(_4858 + float3(0.0, 1.0, 1.0)));
            uint _5117 = (((_5104.x * 1597334677u) ^ (_5104.y * 3812015801u)) ^ (_5104.z * 2798796415u)) * 1597334677u;
            uint3 _5132 = uint3(int3(_4858 + float3(1.0)));
            uint _5145 = (((_5132.x * 1597334677u) ^ (_5132.y * 3812015801u)) ^ (_5132.z * 2798796415u)) * 1597334677u;
            float3 _4820 = (_4814 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5171 = floor(_4820);
            float3 _5174 = _4820 - _5171;
            float3 _5182 = (_5174 * _5174) * (float3(3.0) - (_5174 * 2.0));
            uint3 _5249 = uint3(int3(_5171));
            uint _5262 = (((_5249.x * 1597334677u) ^ (_5249.y * 3812015801u)) ^ (_5249.z * 2798796415u)) * 1597334677u;
            uint3 _5277 = uint3(int3(_5171 + float3(1.0, 0.0, 0.0)));
            uint _5290 = (((_5277.x * 1597334677u) ^ (_5277.y * 3812015801u)) ^ (_5277.z * 2798796415u)) * 1597334677u;
            float _5191 = _5182.x;
            uint3 _5305 = uint3(int3(_5171 + float3(0.0, 1.0, 0.0)));
            uint _5318 = (((_5305.x * 1597334677u) ^ (_5305.y * 3812015801u)) ^ (_5305.z * 2798796415u)) * 1597334677u;
            uint3 _5333 = uint3(int3(_5171 + float3(1.0, 1.0, 0.0)));
            uint _5346 = (((_5333.x * 1597334677u) ^ (_5333.y * 3812015801u)) ^ (_5333.z * 2798796415u)) * 1597334677u;
            float _5207 = _5182.y;
            uint3 _5361 = uint3(int3(_5171 + float3(0.0, 0.0, 1.0)));
            uint _5374 = (((_5361.x * 1597334677u) ^ (_5361.y * 3812015801u)) ^ (_5361.z * 2798796415u)) * 1597334677u;
            uint3 _5389 = uint3(int3(_5171 + float3(1.0, 0.0, 1.0)));
            uint _5402 = (((_5389.x * 1597334677u) ^ (_5389.y * 3812015801u)) ^ (_5389.z * 2798796415u)) * 1597334677u;
            uint3 _5417 = uint3(int3(_5171 + float3(0.0, 1.0, 1.0)));
            uint _5430 = (((_5417.x * 1597334677u) ^ (_5417.y * 3812015801u)) ^ (_5417.z * 2798796415u)) * 1597334677u;
            uint3 _5445 = uint3(int3(_5171 + float3(1.0)));
            uint _5458 = (((_5445.x * 1597334677u) ^ (_5445.y * 3812015801u)) ^ (_5445.z * 2798796415u)) * 1597334677u;
            float _4825 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4784);
            float _4829 = ((mix(mix(mix(float((_4949 ^ (_4949 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4977 ^ (_4977 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4878), mix(float((_5005 ^ (_5005 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5033 ^ (_5033 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4878), _4894), mix(mix(float((_5061 ^ (_5061 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5089 ^ (_5089 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4878), mix(float((_5117 ^ (_5117 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5145 ^ (_5145 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4878), _4894), _4869.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5262 ^ (_5262 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5290 ^ (_5290 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5191), mix(float((_5318 ^ (_5318 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5346 ^ (_5346 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5191), _5207), mix(mix(float((_5374 ^ (_5374 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5402 ^ (_5402 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5191), mix(float((_5430 ^ (_5430 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5458 ^ (_5458 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5191), _5207), _5182.z) * 0.3499999940395355224609375)) - 0.5;
            _11267 = smoothstep(-_4825, _4825, (_4806 + (-24.450000762939453125)) + (_4829 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4784)));
            break;
        } while(false);
        _12304 = _4775;
        _12230 = _11267;
        _11641 = mix(_11269, (in.m_3183.xyz * _4768) * mix(float3(1.0), _11266.xyz * 2.0, float3(0.5)), float3(_11267));
    }
    else
    {
        _12304 = float2(0.0);
        _12230 = 0.0;
        _11641 = _11269;
    }
    float3 _3268 = fast::normalize(in.m_2161);
    bool _3272 = _2092._m6.w < (-0.5);
    float3 _11273;
    float3 _11281;
    float4 _12113;
    if (_3272)
    {
        float4 _3282 = _3097.sample(_1742, in.m_3150);
        float3 _3292 = in.m_2166.xyz - (_3268 * dot(_3268, in.m_2166.xyz));
        float3 _11272;
        if (dot(_3292, _3292) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3301 = fast::normalize(_3292);
            _11272 = fast::normalize(((_3301 * ((_3282.x * 2.0) - 1.0)) + ((cross(_3268, _3301) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * ((_3282.y * 2.0) - 1.0))) + (_3268 * ((_3282.z * 2.0) - 1.0)));
        }
        else
        {
            _11272 = _3268;
        }
        float3 _11299;
        if (_3168)
        {
            _11299 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * _11272);
        }
        else
        {
            _11299 = _11284;
        }
        _12113 = _3282;
        _11281 = _11299;
        _11273 = _11272;
    }
    else
    {
        _12113 = float4(0.5, 0.5, 1.0, 1.0);
        _11281 = _11284;
        _11273 = _3268;
    }
    bool _3357 = _2092._m6.y > 0.5;
    float3 _11459;
    if (_3357 && _3168)
    {
        bool _5505 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float3 _5508 = sign(_11281 + float3(9.9999999747524270787835121154785e-07));
        float3 _11405;
        if (_11304.x > 0.0)
        {
            bool3 _5514 = bool3(_5505);
            float3 _5515 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5514);
            float3 _5518 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5514);
            float3 _5523 = float3(_5508.x, 0.0, 0.0);
            float4 _5636 = _2558.sample(_1742, _11323, gradient2d(_11342.xy, _11342.zw));
            float3 _11355;
            if (_2092._m6.z > 0.5)
            {
                float2 _11354;
                if (_2092._m6.z > 1.5)
                {
                    _11354 = _5636.xw;
                }
                else
                {
                    _11354 = _5636.xy;
                }
                float2 _5698 = (_11354 * 2.0) - float2(1.0);
                _11355 = float3(_5698, sqrt(fast::clamp(1.0 - dot(_5698, _5698), 0.0, 1.0)));
            }
            else
            {
                _11355 = (_5636.xyz * 2.0) - float3(1.0);
            }
            float2 _5720 = _11355.xy * _2092._m4.z;
            float3 _10971 = _11355;
            _10971.x = _5720.x;
            _10971.y = _5720.y;
            float3 _5648 = float3(dot(_11281, _5515), dot(_11281, _5518), dot(_11281, _5523)) + float3(0.0, 0.0, 1.0);
            float3 _5650 = _10971 * float3(-1.0, -1.0, 1.0);
            float3 _5661 = ((_5648 * dot(_5648, _5650)) / float3(_5648.z)) - _5650;
            _11405 = (((_5515 * _5661.x) + (_5518 * _5661.y)) + (_5523 * _5661.z)) * _11304.x;
        }
        else
        {
            _11405 = float3(0.0);
        }
        float3 _11454;
        if (_11304.y > 0.0)
        {
            bool3 _5539 = bool3(_2092._m7.y > 1.5);
            float3 _5540 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5539);
            float3 _5544 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5539);
            float3 _5549 = float3(0.0, _5508.y, 0.0);
            float4 _5741 = _2558.sample(_1742, _11367, gradient2d(_11387.xy, _11387.zw));
            float3 _11399;
            if (_2092._m6.z > 0.5)
            {
                float2 _11398;
                if (_2092._m6.z > 1.5)
                {
                    _11398 = _5741.xw;
                }
                else
                {
                    _11398 = _5741.xy;
                }
                float2 _5803 = (_11398 * 2.0) - float2(1.0);
                _11399 = float3(_5803, sqrt(fast::clamp(1.0 - dot(_5803, _5803), 0.0, 1.0)));
            }
            else
            {
                _11399 = (_5741.xyz * 2.0) - float3(1.0);
            }
            float2 _5825 = _11399.xy * _2092._m4.z;
            float3 _10982 = _11399;
            _10982.x = _5825.x;
            _10982.y = _5825.y;
            float3 _5753 = float3(dot(_11281, _5540), dot(_11281, _5544), dot(_11281, _5549)) + float3(0.0, 0.0, 1.0);
            float3 _5755 = _10982 * float3(-1.0, -1.0, 1.0);
            float3 _5766 = ((_5753 * dot(_5753, _5755)) / float3(_5753.z)) - _5755;
            _11454 = _11405 + ((((_5540 * _5766.x) + (_5544 * _5766.y)) + (_5549 * _5766.z)) * _11304.y);
        }
        else
        {
            _11454 = _11405;
        }
        float3 _11455;
        if (_11304.z > 0.0)
        {
            bool3 _5564 = bool3(_5505);
            float3 _5565 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5564);
            float3 _5568 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5564);
            float3 _5573 = float3(0.0, 0.0, _5508.z);
            float4 _5846 = _2558.sample(_1742, _11414, gradient2d(_11436.xy, _11436.zw));
            float3 _11448;
            if (_2092._m6.z > 0.5)
            {
                float2 _11447;
                if (_2092._m6.z > 1.5)
                {
                    _11447 = _5846.xw;
                }
                else
                {
                    _11447 = _5846.xy;
                }
                float2 _5908 = (_11447 * 2.0) - float2(1.0);
                _11448 = float3(_5908, sqrt(fast::clamp(1.0 - dot(_5908, _5908), 0.0, 1.0)));
            }
            else
            {
                _11448 = (_5846.xyz * 2.0) - float3(1.0);
            }
            float2 _5930 = _11448.xy * _2092._m4.z;
            float3 _10993 = _11448;
            _10993.x = _5930.x;
            _10993.y = _5930.y;
            float3 _5858 = float3(dot(_11281, _5565), dot(_11281, _5568), dot(_11281, _5573)) + float3(0.0, 0.0, 1.0);
            float3 _5860 = _10993 * float3(-1.0, -1.0, 1.0);
            float3 _5871 = ((_5858 * dot(_5858, _5860)) / float3(_5858.z)) - _5860;
            _11455 = _11454 + ((((_5565 * _5871.x) + (_5568 * _5871.y)) + (_5573 * _5871.z)) * _11304.z);
        }
        else
        {
            _11455 = _11454;
        }
        float3 _5594 = cross(in.m_2301, in.m_2303);
        _11459 = fast::normalize((float3x3(cross(in.m_2303, in.m_2305), cross(in.m_2305, in.m_2301), _5594) * _11455) * ((dot(_5594, in.m_2305) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11460;
        if (_3357)
        {
            float3 _3378 = in.m_2166.xyz - (_11273 * dot(_11273, in.m_2166.xyz));
            float3 _11461;
            if (dot(_3378, _3378) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3386 = fast::normalize(_3378);
                float4 _3401 = _2558.sample(_1742, _3164);
                float3 _11276;
                if (_2092._m6.z > 0.5)
                {
                    float2 _11275;
                    if (_2092._m6.z > 1.5)
                    {
                        _11275 = _3401.xw;
                    }
                    else
                    {
                        _11275 = _3401.xy;
                    }
                    float2 _3422 = (_11275 * 2.0) - float2(1.0);
                    _11276 = float3(_3422, sqrt(fast::clamp(1.0 - dot(_3422, _3422), 0.0, 1.0)));
                }
                else
                {
                    _11276 = (_3401.xyz * 2.0) - float3(1.0);
                }
                float2 _3444 = _11276.xy * _2092._m4.z;
                _11461 = fast::normalize(((_3386 * _3444.x) + ((cross(_11273, _3386) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * _3444.y)) + (_11273 * _11276.z));
            }
            else
            {
                _11461 = _11273;
            }
            _11460 = _11461;
        }
        else
        {
            _11460 = _11273;
        }
        _11459 = _11460;
    }
    bool _3467 = _2092._m5.w > 0.5;
    float _11456;
    if (_3467)
    {
        _11456 = fast::clamp(_2092._m1.z, 0.0, 1.0);
    }
    else
    {
        _11456 = 0.0;
    }
    bool _3485;
    if (_3467)
    {
        _3485 = !gl_FrontFacing;
    }
    else
    {
        _3485 = _3467;
    }
    float3 _11571;
    if (_3485 && (_11456 <= 0.0))
    {
        _11571 = -_11459;
    }
    else
    {
        _11571 = _11459;
    }
    float3 _3497 = fast::normalize(_260._m4.xyz);
    float3 _3503 = _260._m6.xyz - in.m_2783;
    float3 _3504 = fast::normalize(_3503);
    float3 _3509 = fast::normalize(_3497 + _3504);
    float3 _3515 = _3268 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3520 = in.m_3517.x > 0.5;
    float3 _12371;
    float _12423;
    if ((_260._m5.w > 0.5) && _3520)
    {
        float _5972;
        float _11539;
        float3 _11540;
        do
        {
            int _5964 = int(_260._m21.x);
            _5972 = dot(_260._m20.xyz, in.m_2783) + _260._m20.w;
            int _11462;
            _11462 = 0;
            for (;;)
            {
                bool _5978 = _11462 < (_5964 - 1);
                bool _5986;
                if (_5978)
                {
                    _5986 = _5972 > _260._m16[_11462];
                }
                else
                {
                    _5986 = _5978;
                }
                if (_5986)
                {
                    _11462++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5972 > _260._m16[_11462])
            {
                _11540 = float3(1.0);
                _11539 = 1.0;
                break;
            }
            float _6107;
            bool _6108;
            float _6004 = dot(_3515, _3497);
            float _6010 = sqrt(fast::max(1.0 - (_6004 * _6004), 0.0));
            float _11464;
            do
            {
                _6107 = _260._m25.z;
                _6108 = _6107 <= 0.0;
                if (_6108)
                {
                    _11464 = _260._m22.z;
                    break;
                }
                _11464 = fast::max(_260._m25.w * (length(float3(_260._m14[_11462][0].x, _260._m14[_11462][1].x, _260._m14[_11462][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11482;
            do
            {
                float4 _6165 = _260._m14[_11462] * float4(in.m_2783 + (_3515 * (_260._m18[_11462] * (1.0 + (_11464 * _6010)))), 1.0);
                float _6168 = _6165.x;
                bool _6169 = _6168 < 0.0;
                bool _6176;
                if (!_6169)
                {
                    _6176 = _6168 > 1.0;
                }
                else
                {
                    _6176 = _6169;
                }
                bool _6183;
                if (!_6176)
                {
                    _6183 = _6165.y < 0.0;
                }
                else
                {
                    _6183 = _6176;
                }
                bool _6190;
                if (!_6183)
                {
                    _6190 = _6165.y > 1.0;
                }
                else
                {
                    _6190 = _6183;
                }
                if (_6190)
                {
                    _11482 = 1.0;
                    break;
                }
                float2 _6203 = float2(float(_11462 & 1), float(_11462 >> 1)) * _260._m23.xy;
                float _6210 = fast::min(_6165.z, 1.0) - _260._m19[_11462];
                float2 _6233 = _6203 + (_6165.xy * _260._m23.xy);
                float2 _6246 = _260._m22.xy * 0.5;
                float4 _6259 = float4(_6203 + _6246, (_6203 + _260._m23.xy) - _6246);
                float _11480;
                do
                {
                    int _6276 = int(_6107);
                    if (_6276 > 0)
                    {
                        float2 _6310 = _260._m22.xy * _11464;
                        float _6312 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6320 = 1.0 / float(_6276);
                        float _11478;
                        float _11479;
                        float2 _11481;
                        _11481 = float2(cos(_6312), sin(_6312));
                        _11479 = 0.0;
                        _11478 = 0.0;
                        for (int _11477 = 0; _11477 < _6276; )
                        {
                            float _6331 = (float(_11477) + 0.5) * _6320;
                            float _6338 = 1.0 - (0.5 * _6331);
                            float2 _6348 = fast::clamp(_6233 + ((_11481 * sqrt(_6331)) * _6310), _6259.xy, _6259.zw);
                            _11481 = float2((_11481.x * (-0.7373688220977783203125)) - (_11481.y * 0.675490319728851318359375), (_11481.x * 0.675490319728851318359375) + (_11481.y * (-0.7373688220977783203125)));
                            _11479 += _6338;
                            _11478 += (_6338 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6348, _6210).xy, _6210));
                            _11477++;
                            continue;
                        }
                        _11480 = _11478 / _11479;
                        break;
                    }
                    float _11476;
                    do
                    {
                        int _6424 = int(_260._m22.z);
                        if (_6424 <= 0)
                        {
                            _11476 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6233, _6259.xy, _6259.zw), _6210).xy, _6210);
                            break;
                        }
                        float2 _6447 = (_6233 / _260._m22.xy) + float2(0.5);
                        float2 _6448 = floor(_6447);
                        float2 _6453 = _6447 - _6448;
                        float2 _6456 = _6448 - float2(0.5);
                        bool _6460 = _6424 == 1;
                        spvUnsafeArray<float2, 3> _6408;
                        spvUnsafeArray<float2, 3> _6409;
                        if (_6460)
                        {
                            float2 _6463 = _6453 * 2.0;
                            _6408[0] = float2(3.0) - _6463;
                            _6408[1] = float2(1.0) + _6463;
                            _6409[0] = ((float2(2.0) - _6453) / _6408[0]) - float2(1.0);
                            _6409[1] = (_6453 / _6408[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6490 = _6453 * 3.0;
                            _6408[0] = float2(4.0) - _6490;
                            _6408[1] = float2(7.0);
                            _6408[2] = float2(1.0) + _6490;
                            _6409[0] = ((float2(3.0) - (_6453 * 2.0)) / _6408[0]) - float2(2.0);
                            _6409[1] = (float2(3.0) + _6453) / _6408[1];
                            _6409[2] = (_6453 / _6408[2]) + float2(2.0);
                        }
                        int _13119 = _6460 ? 2 : 3;
                        int _11466;
                        float _11469;
                        _11469 = 0.0;
                        _11466 = 0;
                        float _11475;
                        for (; _11466 < _13119; _11469 = _11475, _11466++)
                        {
                            _11475 = _11469;
                            for (int _11472 = 0; _11472 < _13119; )
                            {
                                float2 _6552 = fast::clamp(_260._m22.xy * (_6456 + float2(_6409[_11472].x, _6409[_11466].y)), _6259.xy, _6259.zw);
                                _11475 += ((_6408[_11472].x * _6408[_11466].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6552, _6210).xy, _6210));
                                _11472++;
                                continue;
                            }
                        }
                        _11476 = _11469 * (_6460 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11480 = _11476;
                    break;
                } while(false);
                _11482 = _11480;
                break;
            } while(false);
            float3 _11534;
            float _11537;
            if (_5972 > _260._m17[_11462])
            {
                float _6046 = (_5972 - _260._m17[_11462]) / (_260._m16[_11462] - _260._m17[_11462]);
                int _6048 = _11462 + 1;
                float3 _11535;
                float _11538;
                if (_6048 < _5964)
                {
                    float _11493;
                    do
                    {
                        if (_6108)
                        {
                            _11493 = _260._m22.z;
                            break;
                        }
                        _11493 = fast::max(_260._m25.w * (length(float3(_260._m14[_6048][0].x, _260._m14[_6048][1].x, _260._m14[_6048][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11512;
                    do
                    {
                        float4 _6651 = _260._m14[_6048] * float4(in.m_2783 + (_3515 * (_260._m18[_6048] * (1.0 + (_11493 * _6010)))), 1.0);
                        float _6654 = _6651.x;
                        bool _6655 = _6654 < 0.0;
                        bool _6662;
                        if (!_6655)
                        {
                            _6662 = _6654 > 1.0;
                        }
                        else
                        {
                            _6662 = _6655;
                        }
                        bool _6669;
                        if (!_6662)
                        {
                            _6669 = _6651.y < 0.0;
                        }
                        else
                        {
                            _6669 = _6662;
                        }
                        bool _6676;
                        if (!_6669)
                        {
                            _6676 = _6651.y > 1.0;
                        }
                        else
                        {
                            _6676 = _6669;
                        }
                        if (_6676)
                        {
                            _11512 = 1.0;
                            break;
                        }
                        float2 _6689 = float2(float(_6048 & 1), float(_6048 >> 1)) * _260._m23.xy;
                        float _6696 = fast::min(_6651.z, 1.0) - _260._m19[_6048];
                        float2 _6719 = _6689 + (_6651.xy * _260._m23.xy);
                        float2 _6732 = _260._m22.xy * 0.5;
                        float4 _6745 = float4(_6689 + _6732, (_6689 + _260._m23.xy) - _6732);
                        float _11510;
                        do
                        {
                            int _6762 = int(_6107);
                            if (_6762 > 0)
                            {
                                float2 _6796 = _260._m22.xy * _11493;
                                float _6798 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6806 = 1.0 / float(_6762);
                                float _11508;
                                float _11509;
                                float2 _11511;
                                _11511 = float2(cos(_6798), sin(_6798));
                                _11509 = 0.0;
                                _11508 = 0.0;
                                for (int _11507 = 0; _11507 < _6762; )
                                {
                                    float _6817 = (float(_11507) + 0.5) * _6806;
                                    float _6824 = 1.0 - (0.5 * _6817);
                                    float2 _6834 = fast::clamp(_6719 + ((_11511 * sqrt(_6817)) * _6796), _6745.xy, _6745.zw);
                                    _11511 = float2((_11511.x * (-0.7373688220977783203125)) - (_11511.y * 0.675490319728851318359375), (_11511.x * 0.675490319728851318359375) + (_11511.y * (-0.7373688220977783203125)));
                                    _11509 += _6824;
                                    _11508 += (_6824 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6834, _6696).xy, _6696));
                                    _11507++;
                                    continue;
                                }
                                _11510 = _11508 / _11509;
                                break;
                            }
                            float _11506;
                            do
                            {
                                int _6910 = int(_260._m22.z);
                                if (_6910 <= 0)
                                {
                                    _11506 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6719, _6745.xy, _6745.zw), _6696).xy, _6696);
                                    break;
                                }
                                float2 _6933 = (_6719 / _260._m22.xy) + float2(0.5);
                                float2 _6934 = floor(_6933);
                                float2 _6939 = _6933 - _6934;
                                float2 _6942 = _6934 - float2(0.5);
                                bool _6946 = _6910 == 1;
                                spvUnsafeArray<float2, 3> _6894;
                                spvUnsafeArray<float2, 3> _6895;
                                if (_6946)
                                {
                                    float2 _6949 = _6939 * 2.0;
                                    _6894[0] = float2(3.0) - _6949;
                                    _6894[1] = float2(1.0) + _6949;
                                    _6895[0] = ((float2(2.0) - _6939) / _6894[0]) - float2(1.0);
                                    _6895[1] = (_6939 / _6894[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6976 = _6939 * 3.0;
                                    _6894[0] = float2(4.0) - _6976;
                                    _6894[1] = float2(7.0);
                                    _6894[2] = float2(1.0) + _6976;
                                    _6895[0] = ((float2(3.0) - (_6939 * 2.0)) / _6894[0]) - float2(2.0);
                                    _6895[1] = (float2(3.0) + _6939) / _6894[1];
                                    _6895[2] = (_6939 / _6894[2]) + float2(2.0);
                                }
                                int _13121 = _6946 ? 2 : 3;
                                int _11496;
                                float _11499;
                                _11499 = 0.0;
                                _11496 = 0;
                                float _11505;
                                for (; _11496 < _13121; _11499 = _11505, _11496++)
                                {
                                    _11505 = _11499;
                                    for (int _11502 = 0; _11502 < _13121; )
                                    {
                                        float2 _7038 = fast::clamp(_260._m22.xy * (_6942 + float2(_6895[_11502].x, _6895[_11496].y)), _6745.xy, _6745.zw);
                                        _11505 += ((_6894[_11502].x * _6894[_11496].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7038, _6696).xy, _6696));
                                        _11502++;
                                        continue;
                                    }
                                }
                                _11506 = _11499 * (_6946 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11510 = _11506;
                            break;
                        } while(false);
                        _11512 = _11510;
                        break;
                    } while(false);
                    _11538 = mix(_11482, _11512, _6046);
                    _11535 = mix(_864[_11462], _864[_6048], float3(_6046));
                }
                else
                {
                    _11538 = mix(_11482, 1.0, _6046);
                    _11535 = _864[_11462];
                }
                _11537 = _11538;
                _11534 = _11535;
            }
            else
            {
                _11537 = _11482;
                _11534 = _864[_11462];
            }
            _11540 = select(float3(1.0), _11534, bool3(_260._m22.w > 0.5));
            _11539 = _11537;
            break;
        } while(false);
        float _12424;
        if (_11539 > 0.0)
        {
            float _11620;
            do
            {
                float _7099 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_11571, _3497));
                if ((_260._m21.y < 0.5) || (_7099 <= 0.0))
                {
                    _11620 = 1.0;
                    break;
                }
                int _7110 = int(_260._m24.w);
                int2 _7113 = int2(gl_FragCoord.xy);
                float2 _7120 = float2(_7113) / float2(float(1 << _7110));
                int2 _7124 = _7113 >> int2(_7110);
                int _7127 = int(_260._m21.y);
                float _7138 = (0.004999999888241291046142578125 * _5972) + 0.001000000047497451305389404296875;
                float _7140 = 0.100000001490116119384765625 * _5972;
                float _11598;
                float _11599;
                float _11600;
                _11600 = 0.0;
                _11599 = 255.0;
                _11598 = 0.0;
                float _11606;
                float _11611;
                float _11615;
                float _13037;
                int _11597 = -1;
                float _11607 = _7140;
                for (; _11597 <= 1; _11600 = _11611, _11599 = _13037, _11598 = _11615, _11597++, _11607 = _11606)
                {
                    _11615 = _11598;
                    _11611 = _11600;
                    _11606 = _11607;
                    _13037 = _11599;
                    float _13038;
                    float _13046;
                    float _13048;
                    float _13049;
                    for (int _11602 = -1; _11602 <= 1; _11615 = _13049, _11611 = _13048, _11606 = _13046, _11602++, _13037 = _13038)
                    {
                        int2 _7155 = _7124 + int2(_11602, _11597);
                        int _7157 = _7155.x;
                        bool _7158 = _7157 < 0;
                        bool _7165;
                        if (!_7158)
                        {
                            _7165 = _7155.y < 0;
                        }
                        else
                        {
                            _7165 = _7158;
                        }
                        bool _7173;
                        if (!_7165)
                        {
                            _7173 = _7157 >= _7127;
                        }
                        else
                        {
                            _7173 = _7165;
                        }
                        if (_7173)
                        {
                            _13049 = _11615;
                            _13048 = _11611;
                            _13046 = _11606;
                            _13038 = _13037;
                            continue;
                        }
                        float2 _7182 = fast::max(float2(1.5) - abs(_7120 - float2(_7155)), float2(0.0));
                        float _7187 = _7182.x * _7182.y;
                        int _7194 = (_7155.y * _7127) + _7157;
                        float _7202 = abs(as_type<float>(_1385._m0[_7194] & 4294967040u) - _5972);
                        bool _7205 = _7202 < _11606;
                        float _13041;
                        if (_7205)
                        {
                            _13041 = float(_1385._m0[_7194] & 255u);
                        }
                        else
                        {
                            _13041 = _13037;
                        }
                        float _13124 = _7205 ? _7202 : _11606;
                        if ((_7187 <= 0.0) || (_7202 > _7138))
                        {
                            _13049 = _11615;
                            _13048 = _11611;
                            _13046 = _13124;
                            _13038 = _13041;
                            continue;
                        }
                        _13049 = _11615 + _7187;
                        _13048 = _11611 + (_7187 * float(_1385._m0[_7194] & 255u));
                        _13046 = _13124;
                        _13038 = _13041;
                    }
                }
                float _11601;
                if (_11598 > 0.0)
                {
                    _11601 = _11600 / (255.0 * _11598);
                }
                else
                {
                    _11601 = _11599 * 0.0039215688593685626983642578125;
                }
                _11620 = mix(1.0, _11601, _7099);
                break;
            } while(false);
            _12424 = _11539 * _11620;
        }
        else
        {
            _12424 = _11539;
        }
        _12423 = _12424;
        _12371 = _11641 * _11540;
    }
    else
    {
        _12423 = 1.0;
        _12371 = _11641;
    }
    float3 _3559 = _260._m5.xyz * _260._m4.w;
    bool _3563 = _2092._m6.w > 0.5;
    float _12060;
    if (_3563)
    {
        _12060 = 1.0;
    }
    else
    {
        float4 _12059;
        if (_3168)
        {
            float4 _11953;
            if (_11304.x > 0.0)
            {
                _11953 = _3097.sample(_1742, _11323, gradient2d(_11342.xy, _11342.zw)) * _11304.x;
            }
            else
            {
                _11953 = float4(0.0);
            }
            float4 _12057;
            if (_11304.y > 0.0)
            {
                _12057 = _11953 + (_3097.sample(_1742, _11367, gradient2d(_11387.xy, _11387.zw)) * _11304.y);
            }
            else
            {
                _12057 = _11953;
            }
            float4 _12058;
            if (_11304.z > 0.0)
            {
                _12058 = _12057 + (_3097.sample(_1742, _11414, gradient2d(_11436.xy, _11436.zw)) * _11304.z);
            }
            else
            {
                _12058 = _12057;
            }
            _12059 = _12058;
        }
        else
        {
            _12059 = _3097.sample(_1742, _3164);
        }
        _12060 = 1.0 + (_2092._m4.w * (_12059.x - 1.0));
    }
    float _12167;
    if (_3272)
    {
        float4 _12099;
        if (_3168)
        {
            float4 _12085;
            if (_11304.x > 0.0)
            {
                _12085 = _3596.sample(_1742, _11323, gradient2d(_11342.xy, _11342.zw)) * _11304.x;
            }
            else
            {
                _12085 = float4(0.0);
            }
            float4 _12097;
            if (_11304.y > 0.0)
            {
                _12097 = _12085 + (_3596.sample(_1742, _11367, gradient2d(_11387.xy, _11387.zw)) * _11304.y);
            }
            else
            {
                _12097 = _12085;
            }
            float4 _12098;
            if (_11304.z > 0.0)
            {
                _12098 = _12097 + (_3596.sample(_1742, _11414, gradient2d(_11436.xy, _11436.zw)) * _11304.z);
            }
            else
            {
                _12098 = _12097;
            }
            _12099 = _12098;
        }
        else
        {
            _12099 = _3596.sample(_1742, _3164);
        }
        _12167 = (1.0 + (_2092._m4.w * (_12099.x - 1.0))) * _12113.w;
    }
    else
    {
        _12167 = _12060;
    }
    float _3615 = abs(in.m_2166.w);
    float _12526;
    if (_3615 > 0.0)
    {
        _12526 = _12167 * fast::min(_3615, 1.0);
    }
    else
    {
        _12526 = _12167;
    }
    float3 _12714;
    if (!_3467)
    {
        float _3631 = dot(_11571, _3497);
        float3 _12706;
        if (_260._m29.x > 0.5)
        {
            float _7434 = (_260._m29.z * _11571.x) - (_260._m29.w * _11571.z);
            float _7447 = (_260._m29.w * _11571.x) + (_260._m29.z * _11571.z);
            float _7465 = 1.09254801273345947265625 * _7434;
            spvUnsafeArray<float, 9> _10870 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11571.y, 0.48860299587249755859375 * _7447, 0.48860299587249755859375 * _7434, _7465 * _11571.y, (1.09254801273345947265625 * _11571.y) * _7447, 0.3153919875621795654296875 * (((3.0 * _7447) * _7447) - 1.0), _7465 * _7447, 0.546274006366729736328125 * ((_7434 * _7434) - (_11571.y * _11571.y)) });
            spvUnsafeArray<float, 9> _7379 = _10870;
            float3 _12705;
            _12705 = float3(0.0);
            for (int _12704 = 0; _12704 < 9; )
            {
                _12705 += (_1740.read(uint2((int2(496, 256) + int2(_12704, 0))), 0).xyz * _7379[_12704]);
                _12704++;
                continue;
            }
            _12706 = fast::max(_12705, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12706 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11571.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3681 = (_12371 * ((_12706 * _12526) + ((_3559 * fast::max(_3631, 0.0)) * _12423))) + ((_3559 * ((powr(fast::max(dot(_11571, _3509), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3631))) * _12423);
        float3 _12715;
        if (_260._m13.w > 0.5)
        {
            float2 _7550 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7578 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7550.y) * _260._m13.x) + _7550.x);
            uint _7580 = _7578 >> uint(2);
            uint _7582 = _7578 & 3u;
            uint _7586 = _2912._m0[_7580][_7582] & 65535u;
            uint _7588 = _2912._m0[_7580][_7582] >> uint(16);
            float3 _12716;
            _12716 = _3681;
            float3 _3762;
            spvUnsafeArray<float2, 3> _8152;
            spvUnsafeArray<float2, 3> _8153;
            spvUnsafeArray<float2, 3> _8515;
            spvUnsafeArray<float2, 3> _8516;
            for (uint _12713 = _7586; _12713 < (_7586 + _7588); _12716 = _3762, _12713++)
            {
                uint _7594 = _12713 / 3u;
                uint _7607 = (_2933._m0[_7594 >> uint(2)][_7594 & 3u] >> ((_12713 - (_7594 * 3u)) * 10u)) & 1023u;
                float3 _7624 = _2776._m0[_7607].xyz - in.m_2783;
                float _7627 = dot(_7624, _7624);
                float _7631 = _7627 * _2776._m0[_7607].w;
                float _7636 = fast::clamp(1.0 - (_7631 * _7631), 0.0, 1.0);
                float3 _7641 = _7624 * rsqrt(fast::max(_7627, 9.9999999392252902907785028219223e-09));
                float _7659 = fast::clamp((dot(-_7641, _2818._m0[_7607].xyz) * _2810._m0[_7607].w) + _2818._m0[_7607].w, 0.0, 1.0);
                float3 _7672 = _2810._m0[_7607].xyz * ((((_7636 * _7636) * _7659) * _7659) / fast::max(_7627, 9.9999997473787516355514526367188e-05));
                float3 _12992;
                if (_3520)
                {
                    float _12926;
                    do
                    {
                        uint _7710 = uint(_260._m21.z);
                        if (_7607 < _7710)
                        {
                            float _7732 = _260._m26[_7607].z * fast::max((_260._m15[_7607] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _7756 = _260._m15[_7607] * float4((in.m_2783 + (_3515 * (_7732 * _260._m25.x))) + (_7641 * (_7732 * _260._m25.y)), 1.0);
                            float _7758 = _7756.w;
                            if (_7758 <= 0.0)
                            {
                                _12926 = 1.0;
                                break;
                            }
                            float3 _7767 = _7756.xyz / float3(_7758);
                            float _7769 = _7767.x;
                            bool _7770 = _7769 < 0.0;
                            bool _7777;
                            if (!_7770)
                            {
                                _7777 = _7769 > 1.0;
                            }
                            else
                            {
                                _7777 = _7770;
                            }
                            bool _7784;
                            if (!_7777)
                            {
                                _7784 = _7767.y < 0.0;
                            }
                            else
                            {
                                _7784 = _7777;
                            }
                            bool _7791;
                            if (!_7784)
                            {
                                _7791 = _7767.y > 1.0;
                            }
                            else
                            {
                                _7791 = _7784;
                            }
                            bool _7798;
                            if (!_7791)
                            {
                                _7798 = _7767.z > 1.0;
                            }
                            else
                            {
                                _7798 = _7791;
                            }
                            if (_7798)
                            {
                                _12926 = 1.0;
                                break;
                            }
                            float _7804 = _7767.z;
                            float2 _7977 = _260._m26[_7607].xy + (_7767.xy * _260._m23.zw);
                            float2 _7990 = _260._m22.xy * 0.5;
                            float4 _8003 = float4(_260._m26[_7607].xy + _7990, (_260._m26[_7607].xy + _260._m23.zw) - _7990);
                            float _12924;
                            do
                            {
                                int _8020 = int(_260._m25.z);
                                if (_8020 > 0)
                                {
                                    float2 _8054 = _260._m22.xy * _260._m25.w;
                                    float _8056 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8064 = 1.0 / float(_8020);
                                    float _12922;
                                    float _12923;
                                    float2 _12925;
                                    _12925 = float2(cos(_8056), sin(_8056));
                                    _12923 = 0.0;
                                    _12922 = 0.0;
                                    for (int _12921 = 0; _12921 < _8020; )
                                    {
                                        float _8075 = (float(_12921) + 0.5) * _8064;
                                        float2 _8079 = _12925 * sqrt(_8075);
                                        float _8082 = 1.0 - (0.5 * _8075);
                                        _12925 = float2((_12925.x * (-0.7373688220977783203125)) - (_12925.y * 0.675490319728851318359375), (_12925.x * 0.675490319728851318359375) + (_12925.y * (-0.7373688220977783203125)));
                                        _12923 += _8082;
                                        _12922 += (_8082 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7977 + (_8079 * _8054), _8003.xy, _8003.zw), _7804).xy, _7804));
                                        _12921++;
                                        continue;
                                    }
                                    _12924 = _12922 / _12923;
                                    break;
                                }
                                float _12920;
                                do
                                {
                                    int _8168 = int(_260._m22.z);
                                    if (_8168 <= 0)
                                    {
                                        float2 _8178 = fast::clamp(_7977, _8003.xy, _8003.zw);
                                        _12920 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8178, _7804).xy, _7804);
                                        break;
                                    }
                                    float2 _8191 = (_7977 / _260._m22.xy) + float2(0.5);
                                    float2 _8192 = floor(_8191);
                                    float2 _8197 = _8191 - _8192;
                                    float2 _8200 = _8192 - float2(0.5);
                                    bool _8204 = _8168 == 1;
                                    if (_8204)
                                    {
                                        float2 _8207 = _8197 * 2.0;
                                        _8152[0] = float2(3.0) - _8207;
                                        _8152[1] = float2(1.0) + _8207;
                                        _8153[0] = ((float2(2.0) - _8197) / _8152[0]) - float2(1.0);
                                        _8153[1] = (_8197 / _8152[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8234 = _8197 * 3.0;
                                        _8152[0] = float2(4.0) - _8234;
                                        _8152[1] = float2(7.0);
                                        _8152[2] = float2(1.0) + _8234;
                                        _8153[0] = ((float2(3.0) - (_8197 * 2.0)) / _8152[0]) - float2(2.0);
                                        _8153[1] = (float2(3.0) + _8197) / _8152[1];
                                        _8153[2] = (_8197 / _8152[2]) + float2(2.0);
                                    }
                                    int _13126 = _8204 ? 2 : 3;
                                    int _12910;
                                    float _12913;
                                    _12913 = 0.0;
                                    _12910 = 0;
                                    float _12919;
                                    for (; _12910 < _13126; _12913 = _12919, _12910++)
                                    {
                                        _12919 = _12913;
                                        for (int _12916 = 0; _12916 < _13126; )
                                        {
                                            _12919 += ((_8152[_12916].x * _8152[_12910].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8200 + float2(_8153[_12916].x, _8153[_12910].y)), _8003.xy, _8003.zw), _7804).xy, _7804));
                                            _12916++;
                                            continue;
                                        }
                                    }
                                    _12920 = _12913 * (_8204 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12924 = _12920;
                                break;
                            } while(false);
                            _12926 = _12924;
                            break;
                        }
                        uint _7816 = _7607 - _7710;
                        if (_7816 >= uint(_260._m21.w))
                        {
                            _12926 = 1.0;
                            break;
                        }
                        float _7837 = _260._m27[_7816].w * length(in.m_2783 - _260._m27[_7816].xyz);
                        float3 _7855 = ((in.m_2783 + (_3515 * (_7837 * _260._m25.x))) + (_7641 * (_7837 * _260._m25.y))) - _260._m27[_7816].xyz;
                        float3 _7857 = abs(_7855);
                        float _7859 = _7857.x;
                        float _7861 = _7857.y;
                        bool _7862 = _7859 >= _7861;
                        bool _7870;
                        if (_7862)
                        {
                            _7870 = _7859 >= _7857.z;
                        }
                        else
                        {
                            _7870 = _7862;
                        }
                        float _12890;
                        int _12892;
                        if (_7870)
                        {
                            _12892 = (_7855.x > 0.0) ? 0 : 1;
                            _12890 = _7859;
                        }
                        else
                        {
                            float _7882 = _7857.z;
                            bool _7883 = _7861 >= _7882;
                            int _12893;
                            if (_7883)
                            {
                                _12893 = (_7855.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12893 = (_7855.z > 0.0) ? 4 : 5;
                            }
                            _12892 = _12893;
                            _12890 = _7883 ? _7861 : _7882;
                        }
                        if (_12890 <= 0.0)
                        {
                            _12926 = 1.0;
                            break;
                        }
                        float2 _7920 = float2(dot(_7855, _1181[_12892]), dot(_7855, _1190[_12892])) / float2(_12890 * _260._m24.z);
                        float _7927 = _260._m28[_7816].z + (_260._m28[_7816].w / _12890);
                        if (_7927 > 1.0)
                        {
                            _12926 = 1.0;
                            break;
                        }
                        float2 _7945 = _260._m28[_7816].xy + (float2(float(spvSMod(_12892, 3)), float(_12892 / 3)) * _260._m24.xy);
                        float2 _8340 = _7945 + (float2(0.5 + (0.5 * _7920.x), 0.5 - (0.5 * _7920.y)) * _260._m24.xy);
                        float2 _8353 = _260._m22.xy * 0.5;
                        float4 _8366 = float4(_7945 + _8353, (_7945 + _260._m24.xy) - _8353);
                        float _12908;
                        do
                        {
                            int _8383 = int(_260._m25.z);
                            if (_8383 > 0)
                            {
                                float2 _8417 = _260._m22.xy * _260._m25.w;
                                float _8419 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8427 = 1.0 / float(_8383);
                                float _12906;
                                float _12907;
                                float2 _12909;
                                _12909 = float2(cos(_8419), sin(_8419));
                                _12907 = 0.0;
                                _12906 = 0.0;
                                for (int _12905 = 0; _12905 < _8383; )
                                {
                                    float _8438 = (float(_12905) + 0.5) * _8427;
                                    float2 _8442 = _12909 * sqrt(_8438);
                                    float _8445 = 1.0 - (0.5 * _8438);
                                    _12909 = float2((_12909.x * (-0.7373688220977783203125)) - (_12909.y * 0.675490319728851318359375), (_12909.x * 0.675490319728851318359375) + (_12909.y * (-0.7373688220977783203125)));
                                    _12907 += _8445;
                                    _12906 += (_8445 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8340 + (_8442 * _8417), _8366.xy, _8366.zw), _7927).xy, _7927));
                                    _12905++;
                                    continue;
                                }
                                _12908 = _12906 / _12907;
                                break;
                            }
                            float _12904;
                            do
                            {
                                int _8531 = int(_260._m22.z);
                                if (_8531 <= 0)
                                {
                                    _12904 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8340, _8366.xy, _8366.zw), _7927).xy, _7927);
                                    break;
                                }
                                float2 _8554 = (_8340 / _260._m22.xy) + float2(0.5);
                                float2 _8555 = floor(_8554);
                                float2 _8560 = _8554 - _8555;
                                float2 _8563 = _8555 - float2(0.5);
                                bool _8567 = _8531 == 1;
                                if (_8567)
                                {
                                    float2 _8570 = _8560 * 2.0;
                                    _8515[0] = float2(3.0) - _8570;
                                    _8515[1] = float2(1.0) + _8570;
                                    _8516[0] = ((float2(2.0) - _8560) / _8515[0]) - float2(1.0);
                                    _8516[1] = (_8560 / _8515[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8597 = _8560 * 3.0;
                                    _8515[0] = float2(4.0) - _8597;
                                    _8515[1] = float2(7.0);
                                    _8515[2] = float2(1.0) + _8597;
                                    _8516[0] = ((float2(3.0) - (_8560 * 2.0)) / _8515[0]) - float2(2.0);
                                    _8516[1] = (float2(3.0) + _8560) / _8515[1];
                                    _8516[2] = (_8560 / _8515[2]) + float2(2.0);
                                }
                                int _13129 = _8567 ? 2 : 3;
                                int _12894;
                                float _12897;
                                _12897 = 0.0;
                                _12894 = 0;
                                float _12903;
                                for (; _12894 < _13129; _12897 = _12903, _12894++)
                                {
                                    _12903 = _12897;
                                    for (int _12900 = 0; _12900 < _13129; )
                                    {
                                        _12903 += ((_8515[_12900].x * _8515[_12894].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8563 + float2(_8516[_12900].x, _8516[_12894].y)), _8366.xy, _8366.zw), _7927).xy, _7927));
                                        _12900++;
                                        continue;
                                    }
                                }
                                _12904 = _12897 * (_8567 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12908 = _12904;
                            break;
                        } while(false);
                        _12926 = _12908;
                        break;
                    } while(false);
                    _12992 = _7672 * _12926;
                }
                else
                {
                    _12992 = _7672;
                }
                float _3733 = dot(_11571, _7641);
                _3762 = _12716 + (((_12371 * fast::max(_3733, 0.0)) * _12992) + (_12992 * ((powr(fast::max(dot(_11571, fast::normalize(_7641 + _3504)), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3733))));
            }
            _12715 = _12716;
        }
        else
        {
            _12715 = _3681;
        }
        _12714 = _12715;
    }
    else
    {
        float4 _12213;
        if (_3168)
        {
            float4 _12197;
            if (_11304.x > 0.0)
            {
                _12197 = _3596.sample(_1742, _11323, gradient2d(_11342.xy, _11342.zw)) * _11304.x;
            }
            else
            {
                _12197 = float4(0.0);
            }
            float4 _12211;
            if (_11304.y > 0.0)
            {
                _12211 = _12197 + (_3596.sample(_1742, _11367, gradient2d(_11387.xy, _11387.zw)) * _11304.y);
            }
            else
            {
                _12211 = _12197;
            }
            float4 _12212;
            if (_11304.z > 0.0)
            {
                _12212 = _12211 + (_3596.sample(_1742, _11414, gradient2d(_11436.xy, _11436.zw)) * _11304.z);
            }
            else
            {
                _12212 = _12211;
            }
            _12213 = _12212;
        }
        else
        {
            _12213 = _3596.sample(_1742, _3164);
        }
        float _3785 = fast::clamp(_2092._m4.x * _12213.z, 0.0, 1.0);
        float _3793 = fast::clamp(_2092._m4.y * _12213.y, 0.04500000178813934326171875, 1.0);
        float _12362;
        float _12380;
        if (_12230 > 0.0)
        {
            _12380 = mix(_3785, _12304.y, _12230);
            _12362 = mix(_3793, fast::max(_12304.x, 0.04500000178813934326171875), _12230);
        }
        else
        {
            _12380 = _3785;
            _12362 = _3793;
        }
        float _3812 = _12362 * _12362;
        float3 _3817 = _12371 * (1.0 - _12380);
        float3 _3823 = mix(float3(0.039999999105930328369140625), _12371, float3(_12380));
        bool _3827 = _11456 > 0.0;
        float3 _12407;
        if (_3827)
        {
            float3 _3832 = dfdx(in.m_2783);
            float3 _3834 = dfdy(in.m_2783);
            float3 _3835 = cross(_3832, _3834);
            float3 _12408;
            if (dot(_3835, _3835) > 9.9999996826552253889678874634872e-21)
            {
                _12408 = fast::normalize((fast::normalize(_3835) * ((dot(_3835, _3504) < 0.0) ? (-1.0) : 1.0)) + (_11571 - _3268));
            }
            else
            {
                _12408 = _11571;
            }
            _12407 = _12408;
        }
        else
        {
            _12407 = _11571;
        }
        float _3861 = fast::max(dot(_12407, _3504), 9.9999997473787516355514526367188e-05);
        float _3870 = dot(_12407, _3497);
        float _3871 = fast::clamp(_3870, 0.0, 1.0);
        float _3876 = fast::clamp(dot(_12407, _3509), 0.0, 1.0);
        float _3881 = fast::clamp(dot(_3504, _3509), 0.0, 1.0);
        float _12411;
        float _12412;
        if (_3827)
        {
            _12412 = fast::max(_3861, 0.5);
            _12411 = fast::max(_3881, 0.5);
        }
        else
        {
            _12412 = _3861;
            _12411 = _3881;
        }
        float3 _8760 = float3(1.0) - _3823;
        float3 _8763 = _3823 + (_8760 * powr(1.0 - _12411, 5.0));
        float _8770 = _3812 * _3812;
        float _8775 = _8770 - 1.0;
        float _8777 = ((_3876 * _3876) * _8775) + 1.0;
        float _8797 = 1.0 - _8770;
        float _8801 = sqrt(((_12412 * _12412) * _8797) + _8770);
        float3 _3927 = (((((float3(1.0) - _8763) * _3817) * fast::clamp(dot(_11571, _3497), 0.0, 1.0)) + (((_8763 * ((_8770 / ((3.1415927410125732421875 * _8777) * _8777)) * (0.5 / fast::max((_3871 * _8801) + (_12412 * sqrt(((_3871 * _3871) * _8797) + _8770)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3871)) * _3559) * _12423;
        float3 _12540;
        if (_3827)
        {
            _12540 = _3927 + (((((_3817 * _3559) * _12423) * _11456) * fast::clamp(-_3870, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3504, _3497), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12540 = _3927;
        }
        float3 _12462;
        float2 _12486;
        float3 _12498;
        if (_260._m29.x > 0.5)
        {
            float4 _8834 = _1846.sample(_1848, (((float2(_12412, _12362) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8893 = (_260._m29.z * _11571.x) - (_260._m29.w * _11571.z);
            float _8906 = (_260._m29.w * _11571.x) + (_260._m29.z * _11571.z);
            float _8924 = 1.09254801273345947265625 * _8893;
            spvUnsafeArray<float, 9> _10851 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11571.y, 0.48860299587249755859375 * _8906, 0.48860299587249755859375 * _8893, _8924 * _11571.y, (1.09254801273345947265625 * _11571.y) * _8906, 0.3153919875621795654296875 * (((3.0 * _8906) * _8906) - 1.0), _8924 * _8906, 0.546274006366729736328125 * ((_8893 * _8893) - (_11571.y * _11571.y)) });
            spvUnsafeArray<float, 9> _8838 = _10851;
            float3 _12444;
            _12444 = float3(0.0);
            for (int _12443 = 0; _12443 < 9; )
            {
                _12444 += (_1740.read(uint2((int2(496, 256) + int2(_12443, 0))), 0).xyz * _8838[_12443]);
                _12443++;
                continue;
            }
            float3 _3979 = reflect(-_3504, _12407);
            float _9019 = _3979.x;
            float _9024 = _3979.z;
            float2 _9056 = float2((precise::atan2((_260._m29.z * _9019) - (_260._m29.w * _9024), -((_260._m29.w * _9019) + (_260._m29.z * _9024))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3979.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8988 = _12362 * 5.0;
            int _8991 = min(int(_8988), 4);
            float2 _9077 = (_9056 * float2(_1802[_8991].zw)) - float2(0.5);
            float2 _9079 = floor(_9077);
            float2 _9082 = _9077 - _9079;
            int _9085 = int(_9079.x);
            int _9088 = int(_9079.y);
            int _12447;
            if (_9085 < 0)
            {
                _12447 = _9085 + _1802[_8991].z;
            }
            else
            {
                _12447 = _9085;
            }
            int _12448;
            if (_12447 >= _1802[_8991].z)
            {
                _12448 = _12447 - _1802[_8991].z;
            }
            else
            {
                _12448 = _12447;
            }
            int _9108 = _12448 + 1;
            int _13130 = (_9108 == _1802[_8991].z) ? 0 : _9108;
            int _9123 = min((_9088 + 1), (_1802[_8991].w - 1));
            int _9125 = max(_9088, 0);
            float3 _9178 = float3(_9082.x);
            int _8998 = _8991 + 1;
            float2 _9210 = (_9056 * float2(_1802[_8998].zw)) - float2(0.5);
            float2 _9212 = floor(_9210);
            float2 _9215 = _9210 - _9212;
            int _9218 = int(_9212.x);
            int _9221 = int(_9212.y);
            int _12454;
            if (_9218 < 0)
            {
                _12454 = _9218 + _1802[_8998].z;
            }
            else
            {
                _12454 = _9218;
            }
            int _12455;
            if (_12454 >= _1802[_8998].z)
            {
                _12455 = _12454 - _1802[_8998].z;
            }
            else
            {
                _12455 = _12454;
            }
            int _9241 = _12455 + 1;
            int _13131 = (_9241 == _1802[_8998].z) ? 0 : _9241;
            int _9256 = min((_9221 + 1), (_1802[_8998].w - 1));
            int _9258 = max(_9221, 0);
            float3 _9311 = float3(_9215.x);
            float3 _9013 = mix(mix(mix(_1740.read(uint2((_1802[_8991].xy + int2(_12448, _9125))), 0).xyz, _1740.read(uint2((_1802[_8991].xy + int2(_13130, _9125))), 0).xyz, _9178), mix(_1740.read(uint2((_1802[_8991].xy + int2(_12448, _9123))), 0).xyz, _1740.read(uint2((_1802[_8991].xy + int2(_13130, _9123))), 0).xyz, _9178), float3(_9082.y)), mix(mix(_1740.read(uint2((_1802[_8998].xy + int2(_12455, _9258))), 0).xyz, _1740.read(uint2((_1802[_8998].xy + int2(_13131, _9258))), 0).xyz, _9311), mix(_1740.read(uint2((_1802[_8998].xy + int2(_12455, _9256))), 0).xyz, _1740.read(uint2((_1802[_8998].xy + int2(_13131, _9256))), 0).xyz, _9311), float3(_9215.y)), float3(_8988 - float(_8991))) * _260._m29.y;
            _12498 = fast::max(_12444, float3(0.0)) * _260._m29.y;
            _12486 = _8834.xy;
            _12462 = _9013;
        }
        else
        {
            float4 _9329 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12362) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9331 = _9329.x;
            float3 _9366 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11571.y * 0.5) + 0.5)) * _260._m8.w;
            _12498 = _9366;
            _12486 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9331 * _9331, exp2((-9.27999973297119140625) * _12412)) * _9331) + _9329.y)) + _9329.zw;
            _12462 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3504, _12407).y * 0.5) + 0.5)) * _260._m8.w, _9366, float3(_12362));
        }
        bool _4011;
        if (_3563)
        {
            _4011 = _260._m33.z > 0.5;
        }
        else
        {
            _4011 = _3563;
        }
        float3 _12507;
        if (_4011)
        {
            float3 _12483;
            do
            {
                float _9445 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2783) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3515, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12362));
                if (_9445 <= 0.0)
                {
                    _12483 = _12462;
                    break;
                }
                float4 _9470 = _260._m30 * float4(in.m_2783 + ((_11571 - (_260._m31.xyz * dot(_11571, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9483 = ((float2(_9470.x, -_9470.y) / float2(_9470.w)) * 0.5) + float2(0.5);
                float _9487 = _260._m32.z * _12362;
                float3 _12481;
                float _12482;
                _12482 = 0.0;
                _12481 = float3(0.0);
                for (int _12480 = 0; _12480 < 12; )
                {
                    float _9494 = float(_12480);
                    float _9502 = _9494 * 2.3999631404876708984375;
                    float2 _9514 = _9483 + (float2(cos(_9502) * _260._m33.y, sin(_9502)) * (sqrt((_9494 + 0.5) * 0.083333335816860198974609375) * _9487));
                    float2 _9519 = fast::min(_9514, float2(1.0) - _9514);
                    float _9525 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9519.x, _9519.y));
                    float4 _9533 = _3097.sample(_1742, fast::clamp(_9514, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9535 = _9533.xyz;
                    _12482 += (_9533.w * _9525);
                    _12481 += ((_9535 / (float3(1.0) - fast::min(_9535, float3(0.99500000476837158203125)))) * _9525);
                    _12480++;
                    continue;
                }
                _12483 = mix(_12462, (_12481 * float3(0.083333335816860198974609375)) + (_12462 * (1.0 - (_12482 * 0.083333335816860198974609375))), float3(_9445));
                break;
            } while(false);
            _12507 = _12483;
        }
        else
        {
            _12507 = _12462;
        }
        float3 _4031 = (_3823 * _12486.x) + float3(_12486.y);
        float3 _4047 = _12540 + (((((float3(1.0) - _4031) * _3817) * _12498) + (_4031 * _12507)) * _12526);
        float3 _12717;
        if (_260._m13.w > 0.5)
        {
            float2 _9599 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9627 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9599.y) * _260._m13.x) + _9599.x);
            uint _9629 = _9627 >> uint(2);
            uint _9631 = _9627 & 3u;
            uint _9635 = _2912._m0[_9629][_9631] & 65535u;
            uint _9637 = _2912._m0[_9629][_9631] >> uint(16);
            float3 _12662;
            _12662 = _4047;
            float3 _4147;
            spvUnsafeArray<float2, 3> _10201;
            spvUnsafeArray<float2, 3> _10202;
            spvUnsafeArray<float2, 3> _10564;
            spvUnsafeArray<float2, 3> _10565;
            for (uint _12543 = _9635; _12543 < (_9635 + _9637); _12662 = _4147, _12543++)
            {
                uint _9643 = _12543 / 3u;
                uint _9656 = (_2933._m0[_9643 >> uint(2)][_9643 & 3u] >> ((_12543 - (_9643 * 3u)) * 10u)) & 1023u;
                float3 _9673 = _2776._m0[_9656].xyz - in.m_2783;
                float _9676 = dot(_9673, _9673);
                float _9680 = _9676 * _2776._m0[_9656].w;
                float _9685 = fast::clamp(1.0 - (_9680 * _9680), 0.0, 1.0);
                float3 _9690 = _9673 * rsqrt(fast::max(_9676, 9.9999999392252902907785028219223e-09));
                float _9708 = fast::clamp((dot(-_9690, _2818._m0[_9656].xyz) * _2810._m0[_9656].w) + _2818._m0[_9656].w, 0.0, 1.0);
                float3 _9721 = _2810._m0[_9656].xyz * ((((_9685 * _9685) * _9708) * _9708) / fast::max(_9676, 9.9999997473787516355514526367188e-05));
                float3 _12660;
                if (_3520)
                {
                    float _12580;
                    do
                    {
                        uint _9759 = uint(_260._m21.z);
                        if (_9656 < _9759)
                        {
                            float _9781 = _260._m26[_9656].z * fast::max((_260._m15[_9656] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _9805 = _260._m15[_9656] * float4((in.m_2783 + (_3515 * (_9781 * _260._m25.x))) + (_9690 * (_9781 * _260._m25.y)), 1.0);
                            float _9807 = _9805.w;
                            if (_9807 <= 0.0)
                            {
                                _12580 = 1.0;
                                break;
                            }
                            float3 _9816 = _9805.xyz / float3(_9807);
                            float _9818 = _9816.x;
                            bool _9819 = _9818 < 0.0;
                            bool _9826;
                            if (!_9819)
                            {
                                _9826 = _9818 > 1.0;
                            }
                            else
                            {
                                _9826 = _9819;
                            }
                            bool _9833;
                            if (!_9826)
                            {
                                _9833 = _9816.y < 0.0;
                            }
                            else
                            {
                                _9833 = _9826;
                            }
                            bool _9840;
                            if (!_9833)
                            {
                                _9840 = _9816.y > 1.0;
                            }
                            else
                            {
                                _9840 = _9833;
                            }
                            bool _9847;
                            if (!_9840)
                            {
                                _9847 = _9816.z > 1.0;
                            }
                            else
                            {
                                _9847 = _9840;
                            }
                            if (_9847)
                            {
                                _12580 = 1.0;
                                break;
                            }
                            float _9853 = _9816.z;
                            float2 _10026 = _260._m26[_9656].xy + (_9816.xy * _260._m23.zw);
                            float2 _10039 = _260._m22.xy * 0.5;
                            float4 _10052 = float4(_260._m26[_9656].xy + _10039, (_260._m26[_9656].xy + _260._m23.zw) - _10039);
                            float _12578;
                            do
                            {
                                int _10069 = int(_260._m25.z);
                                if (_10069 > 0)
                                {
                                    float2 _10103 = _260._m22.xy * _260._m25.w;
                                    float _10105 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10113 = 1.0 / float(_10069);
                                    float _12576;
                                    float _12577;
                                    float2 _12579;
                                    _12579 = float2(cos(_10105), sin(_10105));
                                    _12577 = 0.0;
                                    _12576 = 0.0;
                                    for (int _12575 = 0; _12575 < _10069; )
                                    {
                                        float _10124 = (float(_12575) + 0.5) * _10113;
                                        float2 _10128 = _12579 * sqrt(_10124);
                                        float _10131 = 1.0 - (0.5 * _10124);
                                        _12579 = float2((_12579.x * (-0.7373688220977783203125)) - (_12579.y * 0.675490319728851318359375), (_12579.x * 0.675490319728851318359375) + (_12579.y * (-0.7373688220977783203125)));
                                        _12577 += _10131;
                                        _12576 += (_10131 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10026 + (_10128 * _10103), _10052.xy, _10052.zw), _9853).xy, _9853));
                                        _12575++;
                                        continue;
                                    }
                                    _12578 = _12576 / _12577;
                                    break;
                                }
                                float _12574;
                                do
                                {
                                    int _10217 = int(_260._m22.z);
                                    if (_10217 <= 0)
                                    {
                                        float2 _10227 = fast::clamp(_10026, _10052.xy, _10052.zw);
                                        _12574 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10227, _9853).xy, _9853);
                                        break;
                                    }
                                    float2 _10240 = (_10026 / _260._m22.xy) + float2(0.5);
                                    float2 _10241 = floor(_10240);
                                    float2 _10246 = _10240 - _10241;
                                    float2 _10249 = _10241 - float2(0.5);
                                    bool _10253 = _10217 == 1;
                                    if (_10253)
                                    {
                                        float2 _10256 = _10246 * 2.0;
                                        _10201[0] = float2(3.0) - _10256;
                                        _10201[1] = float2(1.0) + _10256;
                                        _10202[0] = ((float2(2.0) - _10246) / _10201[0]) - float2(1.0);
                                        _10202[1] = (_10246 / _10201[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10283 = _10246 * 3.0;
                                        _10201[0] = float2(4.0) - _10283;
                                        _10201[1] = float2(7.0);
                                        _10201[2] = float2(1.0) + _10283;
                                        _10202[0] = ((float2(3.0) - (_10246 * 2.0)) / _10201[0]) - float2(2.0);
                                        _10202[1] = (float2(3.0) + _10246) / _10201[1];
                                        _10202[2] = (_10246 / _10201[2]) + float2(2.0);
                                    }
                                    int _13133 = _10253 ? 2 : 3;
                                    int _12564;
                                    float _12567;
                                    _12567 = 0.0;
                                    _12564 = 0;
                                    float _12573;
                                    for (; _12564 < _13133; _12567 = _12573, _12564++)
                                    {
                                        _12573 = _12567;
                                        for (int _12570 = 0; _12570 < _13133; )
                                        {
                                            _12573 += ((_10201[_12570].x * _10201[_12564].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10249 + float2(_10202[_12570].x, _10202[_12564].y)), _10052.xy, _10052.zw), _9853).xy, _9853));
                                            _12570++;
                                            continue;
                                        }
                                    }
                                    _12574 = _12567 * (_10253 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12578 = _12574;
                                break;
                            } while(false);
                            _12580 = _12578;
                            break;
                        }
                        uint _9865 = _9656 - _9759;
                        if (_9865 >= uint(_260._m21.w))
                        {
                            _12580 = 1.0;
                            break;
                        }
                        float _9886 = _260._m27[_9865].w * length(in.m_2783 - _260._m27[_9865].xyz);
                        float3 _9904 = ((in.m_2783 + (_3515 * (_9886 * _260._m25.x))) + (_9690 * (_9886 * _260._m25.y))) - _260._m27[_9865].xyz;
                        float3 _9906 = abs(_9904);
                        float _9908 = _9906.x;
                        float _9910 = _9906.y;
                        bool _9911 = _9908 >= _9910;
                        bool _9919;
                        if (_9911)
                        {
                            _9919 = _9908 >= _9906.z;
                        }
                        else
                        {
                            _9919 = _9911;
                        }
                        float _12544;
                        int _12546;
                        if (_9919)
                        {
                            _12546 = (_9904.x > 0.0) ? 0 : 1;
                            _12544 = _9908;
                        }
                        else
                        {
                            float _9931 = _9906.z;
                            bool _9932 = _9910 >= _9931;
                            int _12547;
                            if (_9932)
                            {
                                _12547 = (_9904.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12547 = (_9904.z > 0.0) ? 4 : 5;
                            }
                            _12546 = _12547;
                            _12544 = _9932 ? _9910 : _9931;
                        }
                        if (_12544 <= 0.0)
                        {
                            _12580 = 1.0;
                            break;
                        }
                        float2 _9969 = float2(dot(_9904, _1181[_12546]), dot(_9904, _1190[_12546])) / float2(_12544 * _260._m24.z);
                        float _9976 = _260._m28[_9865].z + (_260._m28[_9865].w / _12544);
                        if (_9976 > 1.0)
                        {
                            _12580 = 1.0;
                            break;
                        }
                        float2 _9994 = _260._m28[_9865].xy + (float2(float(spvSMod(_12546, 3)), float(_12546 / 3)) * _260._m24.xy);
                        float2 _10389 = _9994 + (float2(0.5 + (0.5 * _9969.x), 0.5 - (0.5 * _9969.y)) * _260._m24.xy);
                        float2 _10402 = _260._m22.xy * 0.5;
                        float4 _10415 = float4(_9994 + _10402, (_9994 + _260._m24.xy) - _10402);
                        float _12562;
                        do
                        {
                            int _10432 = int(_260._m25.z);
                            if (_10432 > 0)
                            {
                                float2 _10466 = _260._m22.xy * _260._m25.w;
                                float _10468 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10476 = 1.0 / float(_10432);
                                float _12560;
                                float _12561;
                                float2 _12563;
                                _12563 = float2(cos(_10468), sin(_10468));
                                _12561 = 0.0;
                                _12560 = 0.0;
                                for (int _12559 = 0; _12559 < _10432; )
                                {
                                    float _10487 = (float(_12559) + 0.5) * _10476;
                                    float2 _10491 = _12563 * sqrt(_10487);
                                    float _10494 = 1.0 - (0.5 * _10487);
                                    _12563 = float2((_12563.x * (-0.7373688220977783203125)) - (_12563.y * 0.675490319728851318359375), (_12563.x * 0.675490319728851318359375) + (_12563.y * (-0.7373688220977783203125)));
                                    _12561 += _10494;
                                    _12560 += (_10494 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10389 + (_10491 * _10466), _10415.xy, _10415.zw), _9976).xy, _9976));
                                    _12559++;
                                    continue;
                                }
                                _12562 = _12560 / _12561;
                                break;
                            }
                            float _12558;
                            do
                            {
                                int _10580 = int(_260._m22.z);
                                if (_10580 <= 0)
                                {
                                    _12558 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10389, _10415.xy, _10415.zw), _9976).xy, _9976);
                                    break;
                                }
                                float2 _10603 = (_10389 / _260._m22.xy) + float2(0.5);
                                float2 _10604 = floor(_10603);
                                float2 _10609 = _10603 - _10604;
                                float2 _10612 = _10604 - float2(0.5);
                                bool _10616 = _10580 == 1;
                                if (_10616)
                                {
                                    float2 _10619 = _10609 * 2.0;
                                    _10564[0] = float2(3.0) - _10619;
                                    _10564[1] = float2(1.0) + _10619;
                                    _10565[0] = ((float2(2.0) - _10609) / _10564[0]) - float2(1.0);
                                    _10565[1] = (_10609 / _10564[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10646 = _10609 * 3.0;
                                    _10564[0] = float2(4.0) - _10646;
                                    _10564[1] = float2(7.0);
                                    _10564[2] = float2(1.0) + _10646;
                                    _10565[0] = ((float2(3.0) - (_10609 * 2.0)) / _10564[0]) - float2(2.0);
                                    _10565[1] = (float2(3.0) + _10609) / _10564[1];
                                    _10565[2] = (_10609 / _10564[2]) + float2(2.0);
                                }
                                int _13136 = _10616 ? 2 : 3;
                                int _12548;
                                float _12551;
                                _12551 = 0.0;
                                _12548 = 0;
                                float _12557;
                                for (; _12548 < _13136; _12551 = _12557, _12548++)
                                {
                                    _12557 = _12551;
                                    for (int _12554 = 0; _12554 < _13136; )
                                    {
                                        _12557 += ((_10564[_12554].x * _10564[_12548].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10612 + float2(_10565[_12554].x, _10565[_12548].y)), _10415.xy, _10415.zw), _9976).xy, _9976));
                                        _12554++;
                                        continue;
                                    }
                                }
                                _12558 = _12551 * (_10616 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12562 = _12558;
                            break;
                        } while(false);
                        _12580 = _12562;
                        break;
                    } while(false);
                    _12660 = _9721 * _12580;
                }
                else
                {
                    _12660 = _9721;
                }
                float3 _4099 = fast::normalize(_9690 + _3504);
                float _4104 = fast::clamp(dot(_11571, _9690), 0.0, 1.0);
                float _4109 = fast::clamp(dot(_11571, _4099), 0.0, 1.0);
                float3 _10751 = _3823 + (_8760 * powr(1.0 - fast::clamp(dot(_3504, _4099), 0.0, 1.0), 5.0));
                float _10765 = ((_4109 * _4109) * _8775) + 1.0;
                _4147 = _12662 + (((((float3(1.0) - _10751) * _3817) + ((_10751 * ((_8770 / ((3.1415927410125732421875 * _10765) * _10765)) * (0.5 / fast::max((_4104 * _8801) + (_12412 * sqrt(((_4104 * _4104) * _8797) + _8770)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4104) * _12660);
            }
            _12717 = _12662;
        }
        else
        {
            _12717 = _4047;
        }
        _12714 = _12717;
    }
    float4 _4164 = _4159.sample(_1742, _3164);
    float _4182 = -length(_3503);
    float _12763;
    if (_260._m9.w != 0.0)
    {
        float _4206 = _260._m9.w * (in.m_2783 - _260._m6.xyz).y;
        float _12760;
        if (abs(_4206) < 9.9999997473787516355514526367188e-05)
        {
            _12760 = 1.0 - (0.5 * _4206);
        }
        else
        {
            _12760 = (1.0 - exp(fast::min(-_4206, 60.0))) / _4206;
        }
        _12763 = 1.0 - exp((_4182 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12760);
    }
    else
    {
        _12763 = 1.0 - exp(_4182 * _260._m7.w);
    }
    float3 _4257 = mix(mix(_12714, _12371, float3(_2092._m1.y)) + ((_2092._m5.xyz * _4164.xyz) * (float3(1.0) + in.m_3517.yzw)), _260._m7.xyz, float3(_12763));
    float3 _12764;
    if (_260._m33.w > 0.5)
    {
        _12764 = _4257 / (float3(1.0) + _4257);
    }
    else
    {
        _12764 = _4257;
    }
    out.m_4269 = float4(_12764, in.m_3183.w);
    float2 _12889;
    do
    {
        if (in.m_4279.w <= 0.0)
        {
            _12889 = float2(0.0);
            break;
        }
        _12889 = ((in.m_4279.xy / float2(in.m_4279.w)) - (in.m_4278.xy / float2(in.m_4278.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4277 = _12889;
    return out;
}

