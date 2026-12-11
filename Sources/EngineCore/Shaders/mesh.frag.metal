// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7d00968d26fd3dcf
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

constant float3 _11283 = {};
constant float2 _11321 = {};
constant float4 _11336 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1802 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4256 [[color(0)]];
    float2 m_4264 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2783 [[user(locn0)]];
    float3 m_2161 [[user(locn1)]];
    float2 m_3150 [[user(locn2)]];
    float4 m_3183 [[user(locn3)]];
    float3 m_2195 [[user(locn4)]];
    float4 m_3504 [[user(locn5)]];
    float4 m_4265 [[user(locn6)]];
    float4 m_4266 [[user(locn7)]];
    float4 m_2166 [[user(locn8)]];
    float3 m_2301 [[user(locn11)]];
    float3 m_2303 [[user(locn12)]];
    float3 m_2305 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2090& _2092 [[buffer(2)]], constant _2774& _2776 [[buffer(3)]], constant _2808& _2810 [[buffer(4)]], constant _2816& _2818 [[buffer(5)]], constant _2910& _2912 [[buffer(6)]], constant _2931& _2933 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1383& _1385 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3174 [[texture(1)]], texture2d<float> _3583 [[texture(2)]], texture2d<float> _2558 [[texture(3)]], texture2d<float> _3097 [[texture(4)]], texture2d<float> _4146 [[texture(5)]], texture2d<float> _1740 [[texture(6)]], texture2d<float> _1846 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1742 [[sampler(1)]], sampler _1848 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3164 = float2(dot(_2092._m2.xy, in.m_3150) + _2092._m2.z, dot(_2092._m3.xy, in.m_3150) + _2092._m3.z);
    bool _3168 = _2092._m7.x > 0.0;
    float4 _11252;
    float3 _11270;
    float3 _11290;
    float2 _11309;
    float4 _11328;
    float2 _11353;
    float4 _11373;
    float2 _11400;
    float4 _11422;
    if (_3168)
    {
        float3 _4393 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * fast::normalize(in.m_2161));
        float3 _4399 = fast::max(abs(_4393) - float3(0.5), float3(0.0));
        float3 _4402 = _4399 * _4399;
        float3 _4414 = _4402 / float3(fast::max((_4402.x + _4402.y) + _4402.z, 9.9999999392252902907785028219223e-09));
        float3 _4417 = in.m_2195 * _2092._m7.x;
        float3 _4419 = dfdx(in.m_2195);
        float3 _4421 = _4419 * _2092._m7.x;
        float3 _4423 = dfdy(in.m_2195);
        float3 _4425 = _4423 * _2092._m7.x;
        bool _4484 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float2 _11240;
        if (_4484)
        {
            _11240 = _4417.yz;
        }
        else
        {
            _11240 = float2(_4417.z, -_4417.y);
        }
        float2 _4433 = _11240 + _2092._m7.zw;
        bool _4501 = _2092._m7.y > 1.5;
        float2 _11241;
        if (_4501)
        {
            _11241 = _4417.zx;
        }
        else
        {
            _11241 = _4417.xz;
        }
        float2 _4438 = _11241 + _2092._m7.zw;
        float2 _11242;
        if (_4484)
        {
            _11242 = _4417.yx;
        }
        else
        {
            _11242 = float2(_4417.x, -_4417.y);
        }
        float2 _4443 = _11242 + _2092._m7.zw;
        float2 _11243;
        if (_4484)
        {
            _11243 = _4421.yz;
        }
        else
        {
            _11243 = float2(_4421.z, -_4421.y);
        }
        float2 _11244;
        if (_4484)
        {
            _11244 = _4425.yz;
        }
        else
        {
            _11244 = float2(_4425.z, -_4425.y);
        }
        float4 _4454 = float4(_11243, _11244);
        float2 _11245;
        if (_4501)
        {
            _11245 = _4421.zx;
        }
        else
        {
            _11245 = _4421.xz;
        }
        float2 _11246;
        if (_4501)
        {
            _11246 = _4425.zx;
        }
        else
        {
            _11246 = _4425.xz;
        }
        float4 _4465 = float4(_11245, _11246);
        float2 _11247;
        if (_4484)
        {
            _11247 = _4421.yx;
        }
        else
        {
            _11247 = float2(_4421.x, -_4421.y);
        }
        float2 _11248;
        if (_4484)
        {
            _11248 = _4425.yx;
        }
        else
        {
            _11248 = float2(_4425.x, -_4425.y);
        }
        float4 _4476 = float4(_11247, _11248);
        float _4640 = _4414.x;
        float4 _11249;
        if (_4640 > 0.0)
        {
            _11249 = _3174.sample(_1742, _4433, gradient2d(_4454.xy, _4454.zw)) * _4640;
        }
        else
        {
            _11249 = float4(0.0);
        }
        float _4659 = _4414.y;
        float4 _11250;
        if (_4659 > 0.0)
        {
            _11250 = _11249 + (_3174.sample(_1742, _4438, gradient2d(_4465.xy, _4465.zw)) * _4659);
        }
        else
        {
            _11250 = _11249;
        }
        float _4678 = _4414.z;
        float4 _11251;
        if (_4678 > 0.0)
        {
            _11251 = _11250 + (_3174.sample(_1742, _4443, gradient2d(_4476.xy, _4476.zw)) * _4678);
        }
        else
        {
            _11251 = _11250;
        }
        _11422 = _4476;
        _11400 = _4443;
        _11373 = _4465;
        _11353 = _4438;
        _11328 = _4454;
        _11309 = _4433;
        _11290 = _4414;
        _11270 = _4393;
        _11252 = _11251;
    }
    else
    {
        _11422 = _11336;
        _11400 = _11321;
        _11373 = _11336;
        _11353 = _11321;
        _11328 = _11336;
        _11309 = _11321;
        _11290 = _11283;
        _11270 = _11283;
        _11252 = _3174.sample(_1742, _3164);
    }
    float3 _3192 = (in.m_3183.xyz * _2092._m0.xyz) * _11252.xyz;
    float3 _11255;
    if (_2092._m1.x > 0.5)
    {
        float2 _3213 = floor(in.m_2783.xz * float2(0.5));
        _11255 = _3192 * ((mod(abs(_3213.x + _3213.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11255 = _3192;
    }
    float3 _11627;
    float _12216;
    float2 _12290;
    if (_2092._m3.w > 0.5)
    {
        float3 _4755;
        float2 _4762;
        float _11253;
        do
        {
            float3 _4726 = float4(_2092._m2.w, _2092._m3.w, 0.0, 0.0).xyy;
            float3 _4729 = floor(_4726 * float3(1.52587890625e-05));
            float3 _4734 = _4726 - (_4729 * 65536.0);
            float3 _4737 = floor(_4734 * float3(0.00390625));
            float3 _4745 = _4734 - (_4737 * 256.0);
            _4755 = (float3(_4745.x, _4737.x, _4729.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4762 = float2(_4745.y, _4737.y) * float2(0.0039215688593685626983642578125);
            float _4765 = _4729.y - 128.0;
            float _4771 = floor(_4765 * 0.03125) * 0.3333333432674407958984375;
            float3 _4777 = fast::normalize(in.m_2161);
            float _4781 = dot(_4777, in.m_2166.xyz);
            float _4793 = (_4781 / fast::max(length(in.m_2166.xyz - (_4777 * _4781)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4793) < (-2.0))
            {
                _11253 = 0.0;
                break;
            }
            float3 _4801 = in.m_2195 * (4.0 * exp2(mod(_4765, 32.0) * 0.3333333432674407958984375));
            float3 _4845 = floor(_4801);
            float3 _4848 = _4801 - _4845;
            float3 _4856 = (_4848 * _4848) * (float3(3.0) - (_4848 * 2.0));
            uint3 _4923 = uint3(int3(_4845));
            uint _4936 = (((_4923.x * 1597334677u) ^ (_4923.y * 3812015801u)) ^ (_4923.z * 2798796415u)) * 1597334677u;
            uint3 _4951 = uint3(int3(_4845 + float3(1.0, 0.0, 0.0)));
            uint _4964 = (((_4951.x * 1597334677u) ^ (_4951.y * 3812015801u)) ^ (_4951.z * 2798796415u)) * 1597334677u;
            float _4865 = _4856.x;
            uint3 _4979 = uint3(int3(_4845 + float3(0.0, 1.0, 0.0)));
            uint _4992 = (((_4979.x * 1597334677u) ^ (_4979.y * 3812015801u)) ^ (_4979.z * 2798796415u)) * 1597334677u;
            uint3 _5007 = uint3(int3(_4845 + float3(1.0, 1.0, 0.0)));
            uint _5020 = (((_5007.x * 1597334677u) ^ (_5007.y * 3812015801u)) ^ (_5007.z * 2798796415u)) * 1597334677u;
            float _4881 = _4856.y;
            uint3 _5035 = uint3(int3(_4845 + float3(0.0, 0.0, 1.0)));
            uint _5048 = (((_5035.x * 1597334677u) ^ (_5035.y * 3812015801u)) ^ (_5035.z * 2798796415u)) * 1597334677u;
            uint3 _5063 = uint3(int3(_4845 + float3(1.0, 0.0, 1.0)));
            uint _5076 = (((_5063.x * 1597334677u) ^ (_5063.y * 3812015801u)) ^ (_5063.z * 2798796415u)) * 1597334677u;
            uint3 _5091 = uint3(int3(_4845 + float3(0.0, 1.0, 1.0)));
            uint _5104 = (((_5091.x * 1597334677u) ^ (_5091.y * 3812015801u)) ^ (_5091.z * 2798796415u)) * 1597334677u;
            uint3 _5119 = uint3(int3(_4845 + float3(1.0)));
            uint _5132 = (((_5119.x * 1597334677u) ^ (_5119.y * 3812015801u)) ^ (_5119.z * 2798796415u)) * 1597334677u;
            float3 _4807 = (_4801 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5158 = floor(_4807);
            float3 _5161 = _4807 - _5158;
            float3 _5169 = (_5161 * _5161) * (float3(3.0) - (_5161 * 2.0));
            uint3 _5236 = uint3(int3(_5158));
            uint _5249 = (((_5236.x * 1597334677u) ^ (_5236.y * 3812015801u)) ^ (_5236.z * 2798796415u)) * 1597334677u;
            uint3 _5264 = uint3(int3(_5158 + float3(1.0, 0.0, 0.0)));
            uint _5277 = (((_5264.x * 1597334677u) ^ (_5264.y * 3812015801u)) ^ (_5264.z * 2798796415u)) * 1597334677u;
            float _5178 = _5169.x;
            uint3 _5292 = uint3(int3(_5158 + float3(0.0, 1.0, 0.0)));
            uint _5305 = (((_5292.x * 1597334677u) ^ (_5292.y * 3812015801u)) ^ (_5292.z * 2798796415u)) * 1597334677u;
            uint3 _5320 = uint3(int3(_5158 + float3(1.0, 1.0, 0.0)));
            uint _5333 = (((_5320.x * 1597334677u) ^ (_5320.y * 3812015801u)) ^ (_5320.z * 2798796415u)) * 1597334677u;
            float _5194 = _5169.y;
            uint3 _5348 = uint3(int3(_5158 + float3(0.0, 0.0, 1.0)));
            uint _5361 = (((_5348.x * 1597334677u) ^ (_5348.y * 3812015801u)) ^ (_5348.z * 2798796415u)) * 1597334677u;
            uint3 _5376 = uint3(int3(_5158 + float3(1.0, 0.0, 1.0)));
            uint _5389 = (((_5376.x * 1597334677u) ^ (_5376.y * 3812015801u)) ^ (_5376.z * 2798796415u)) * 1597334677u;
            uint3 _5404 = uint3(int3(_5158 + float3(0.0, 1.0, 1.0)));
            uint _5417 = (((_5404.x * 1597334677u) ^ (_5404.y * 3812015801u)) ^ (_5404.z * 2798796415u)) * 1597334677u;
            uint3 _5432 = uint3(int3(_5158 + float3(1.0)));
            uint _5445 = (((_5432.x * 1597334677u) ^ (_5432.y * 3812015801u)) ^ (_5432.z * 2798796415u)) * 1597334677u;
            float _4812 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4771);
            float _4816 = ((mix(mix(mix(float((_4936 ^ (_4936 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4964 ^ (_4964 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4865), mix(float((_4992 ^ (_4992 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5020 ^ (_5020 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4865), _4881), mix(mix(float((_5048 ^ (_5048 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5076 ^ (_5076 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4865), mix(float((_5104 ^ (_5104 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5132 ^ (_5132 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4865), _4881), _4856.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5249 ^ (_5249 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5277 ^ (_5277 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5178), mix(float((_5305 ^ (_5305 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5333 ^ (_5333 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5178), _5194), mix(mix(float((_5361 ^ (_5361 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5389 ^ (_5389 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5178), mix(float((_5417 ^ (_5417 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5445 ^ (_5445 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5178), _5194), _5169.z) * 0.3499999940395355224609375)) - 0.5;
            _11253 = smoothstep(-_4812, _4812, (_4793 + (-24.450000762939453125)) + (_4816 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4771)));
            break;
        } while(false);
        _12290 = _4762;
        _12216 = _11253;
        _11627 = mix(_11255, (in.m_3183.xyz * _4755) * mix(float3(1.0), _11252.xyz * 2.0, float3(0.5)), float3(_11253));
    }
    else
    {
        _12290 = float2(0.0);
        _12216 = 0.0;
        _11627 = _11255;
    }
    float3 _3255 = fast::normalize(in.m_2161);
    bool _3259 = _2092._m6.w < (-0.5);
    float3 _11259;
    float3 _11267;
    float4 _12099;
    if (_3259)
    {
        float4 _3269 = _3097.sample(_1742, in.m_3150);
        float3 _3279 = in.m_2166.xyz - (_3255 * dot(_3255, in.m_2166.xyz));
        float3 _11258;
        if (dot(_3279, _3279) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3288 = fast::normalize(_3279);
            _11258 = fast::normalize(((_3288 * ((_3269.x * 2.0) - 1.0)) + ((cross(_3255, _3288) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * ((_3269.y * 2.0) - 1.0))) + (_3255 * ((_3269.z * 2.0) - 1.0)));
        }
        else
        {
            _11258 = _3255;
        }
        float3 _11285;
        if (_3168)
        {
            _11285 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * _11258);
        }
        else
        {
            _11285 = _11270;
        }
        _12099 = _3269;
        _11267 = _11285;
        _11259 = _11258;
    }
    else
    {
        _12099 = float4(0.5, 0.5, 1.0, 1.0);
        _11267 = _11270;
        _11259 = _3255;
    }
    bool _3344 = _2092._m6.y > 0.5;
    float3 _11445;
    if (_3344 && _3168)
    {
        bool _5492 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float3 _5495 = sign(_11267 + float3(9.9999999747524270787835121154785e-07));
        float3 _11391;
        if (_11290.x > 0.0)
        {
            bool3 _5501 = bool3(_5492);
            float3 _5502 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5501);
            float3 _5505 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5501);
            float3 _5510 = float3(_5495.x, 0.0, 0.0);
            float4 _5623 = _2558.sample(_1742, _11309, gradient2d(_11328.xy, _11328.zw));
            float3 _11341;
            if (_2092._m6.z > 0.5)
            {
                float2 _11340;
                if (_2092._m6.z > 1.5)
                {
                    _11340 = _5623.xw;
                }
                else
                {
                    _11340 = _5623.xy;
                }
                float2 _5685 = (_11340 * 2.0) - float2(1.0);
                _11341 = float3(_5685, sqrt(fast::clamp(1.0 - dot(_5685, _5685), 0.0, 1.0)));
            }
            else
            {
                _11341 = (_5623.xyz * 2.0) - float3(1.0);
            }
            float2 _5707 = _11341.xy * _2092._m4.z;
            float3 _10957 = _11341;
            _10957.x = _5707.x;
            _10957.y = _5707.y;
            float3 _5635 = float3(dot(_11267, _5502), dot(_11267, _5505), dot(_11267, _5510)) + float3(0.0, 0.0, 1.0);
            float3 _5637 = _10957 * float3(-1.0, -1.0, 1.0);
            float3 _5648 = ((_5635 * dot(_5635, _5637)) / float3(_5635.z)) - _5637;
            _11391 = (((_5502 * _5648.x) + (_5505 * _5648.y)) + (_5510 * _5648.z)) * _11290.x;
        }
        else
        {
            _11391 = float3(0.0);
        }
        float3 _11440;
        if (_11290.y > 0.0)
        {
            bool3 _5526 = bool3(_2092._m7.y > 1.5);
            float3 _5527 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5526);
            float3 _5531 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5526);
            float3 _5536 = float3(0.0, _5495.y, 0.0);
            float4 _5728 = _2558.sample(_1742, _11353, gradient2d(_11373.xy, _11373.zw));
            float3 _11385;
            if (_2092._m6.z > 0.5)
            {
                float2 _11384;
                if (_2092._m6.z > 1.5)
                {
                    _11384 = _5728.xw;
                }
                else
                {
                    _11384 = _5728.xy;
                }
                float2 _5790 = (_11384 * 2.0) - float2(1.0);
                _11385 = float3(_5790, sqrt(fast::clamp(1.0 - dot(_5790, _5790), 0.0, 1.0)));
            }
            else
            {
                _11385 = (_5728.xyz * 2.0) - float3(1.0);
            }
            float2 _5812 = _11385.xy * _2092._m4.z;
            float3 _10968 = _11385;
            _10968.x = _5812.x;
            _10968.y = _5812.y;
            float3 _5740 = float3(dot(_11267, _5527), dot(_11267, _5531), dot(_11267, _5536)) + float3(0.0, 0.0, 1.0);
            float3 _5742 = _10968 * float3(-1.0, -1.0, 1.0);
            float3 _5753 = ((_5740 * dot(_5740, _5742)) / float3(_5740.z)) - _5742;
            _11440 = _11391 + ((((_5527 * _5753.x) + (_5531 * _5753.y)) + (_5536 * _5753.z)) * _11290.y);
        }
        else
        {
            _11440 = _11391;
        }
        float3 _11441;
        if (_11290.z > 0.0)
        {
            bool3 _5551 = bool3(_5492);
            float3 _5552 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5551);
            float3 _5555 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5551);
            float3 _5560 = float3(0.0, 0.0, _5495.z);
            float4 _5833 = _2558.sample(_1742, _11400, gradient2d(_11422.xy, _11422.zw));
            float3 _11434;
            if (_2092._m6.z > 0.5)
            {
                float2 _11433;
                if (_2092._m6.z > 1.5)
                {
                    _11433 = _5833.xw;
                }
                else
                {
                    _11433 = _5833.xy;
                }
                float2 _5895 = (_11433 * 2.0) - float2(1.0);
                _11434 = float3(_5895, sqrt(fast::clamp(1.0 - dot(_5895, _5895), 0.0, 1.0)));
            }
            else
            {
                _11434 = (_5833.xyz * 2.0) - float3(1.0);
            }
            float2 _5917 = _11434.xy * _2092._m4.z;
            float3 _10979 = _11434;
            _10979.x = _5917.x;
            _10979.y = _5917.y;
            float3 _5845 = float3(dot(_11267, _5552), dot(_11267, _5555), dot(_11267, _5560)) + float3(0.0, 0.0, 1.0);
            float3 _5847 = _10979 * float3(-1.0, -1.0, 1.0);
            float3 _5858 = ((_5845 * dot(_5845, _5847)) / float3(_5845.z)) - _5847;
            _11441 = _11440 + ((((_5552 * _5858.x) + (_5555 * _5858.y)) + (_5560 * _5858.z)) * _11290.z);
        }
        else
        {
            _11441 = _11440;
        }
        float3 _5581 = cross(in.m_2301, in.m_2303);
        _11445 = fast::normalize((float3x3(cross(in.m_2303, in.m_2305), cross(in.m_2305, in.m_2301), _5581) * _11441) * ((dot(_5581, in.m_2305) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11446;
        if (_3344)
        {
            float3 _3365 = in.m_2166.xyz - (_11259 * dot(_11259, in.m_2166.xyz));
            float3 _11447;
            if (dot(_3365, _3365) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3373 = fast::normalize(_3365);
                float4 _3388 = _2558.sample(_1742, _3164);
                float3 _11262;
                if (_2092._m6.z > 0.5)
                {
                    float2 _11261;
                    if (_2092._m6.z > 1.5)
                    {
                        _11261 = _3388.xw;
                    }
                    else
                    {
                        _11261 = _3388.xy;
                    }
                    float2 _3409 = (_11261 * 2.0) - float2(1.0);
                    _11262 = float3(_3409, sqrt(fast::clamp(1.0 - dot(_3409, _3409), 0.0, 1.0)));
                }
                else
                {
                    _11262 = (_3388.xyz * 2.0) - float3(1.0);
                }
                float2 _3431 = _11262.xy * _2092._m4.z;
                _11447 = fast::normalize(((_3373 * _3431.x) + ((cross(_11259, _3373) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * _3431.y)) + (_11259 * _11262.z));
            }
            else
            {
                _11447 = _11259;
            }
            _11446 = _11447;
        }
        else
        {
            _11446 = _11259;
        }
        _11445 = _11446;
    }
    bool _3454 = _2092._m5.w > 0.5;
    float _11442;
    if (_3454)
    {
        _11442 = fast::clamp(_2092._m1.z, 0.0, 1.0);
    }
    else
    {
        _11442 = 0.0;
    }
    bool _3472;
    if (_3454)
    {
        _3472 = !gl_FrontFacing;
    }
    else
    {
        _3472 = _3454;
    }
    float3 _11557;
    if (_3472 && (_11442 <= 0.0))
    {
        _11557 = -_11445;
    }
    else
    {
        _11557 = _11445;
    }
    float3 _3484 = fast::normalize(_260._m4.xyz);
    float3 _3490 = _260._m6.xyz - in.m_2783;
    float3 _3491 = fast::normalize(_3490);
    float3 _3496 = fast::normalize(_3484 + _3491);
    float3 _3502 = _3255 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3507 = in.m_3504.x > 0.5;
    float3 _12357;
    float _12409;
    if ((_260._m5.w > 0.5) && _3507)
    {
        float _5959;
        float _11525;
        float3 _11526;
        do
        {
            int _5951 = int(_260._m21.x);
            _5959 = dot(_260._m20.xyz, in.m_2783) + _260._m20.w;
            int _11448;
            _11448 = 0;
            for (;;)
            {
                bool _5965 = _11448 < (_5951 - 1);
                bool _5973;
                if (_5965)
                {
                    _5973 = _5959 > _260._m16[_11448];
                }
                else
                {
                    _5973 = _5965;
                }
                if (_5973)
                {
                    _11448++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5959 > _260._m16[_11448])
            {
                _11526 = float3(1.0);
                _11525 = 1.0;
                break;
            }
            float _6094;
            bool _6095;
            float _5991 = dot(_3502, _3484);
            float _5997 = sqrt(fast::max(1.0 - (_5991 * _5991), 0.0));
            float _11450;
            do
            {
                _6094 = _260._m25.z;
                _6095 = _6094 <= 0.0;
                if (_6095)
                {
                    _11450 = _260._m22.z;
                    break;
                }
                _11450 = fast::max(_260._m25.w * (length(float3(_260._m14[_11448][0].x, _260._m14[_11448][1].x, _260._m14[_11448][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11468;
            do
            {
                float4 _6152 = _260._m14[_11448] * float4(in.m_2783 + (_3502 * (_260._m18[_11448] * (1.0 + (_11450 * _5997)))), 1.0);
                float _6155 = _6152.x;
                bool _6156 = _6155 < 0.0;
                bool _6163;
                if (!_6156)
                {
                    _6163 = _6155 > 1.0;
                }
                else
                {
                    _6163 = _6156;
                }
                bool _6170;
                if (!_6163)
                {
                    _6170 = _6152.y < 0.0;
                }
                else
                {
                    _6170 = _6163;
                }
                bool _6177;
                if (!_6170)
                {
                    _6177 = _6152.y > 1.0;
                }
                else
                {
                    _6177 = _6170;
                }
                if (_6177)
                {
                    _11468 = 1.0;
                    break;
                }
                float2 _6190 = float2(float(_11448 & 1), float(_11448 >> 1)) * _260._m23.xy;
                float _6197 = fast::min(_6152.z, 1.0) - _260._m19[_11448];
                float2 _6220 = _6190 + (_6152.xy * _260._m23.xy);
                float2 _6233 = _260._m22.xy * 0.5;
                float4 _6246 = float4(_6190 + _6233, (_6190 + _260._m23.xy) - _6233);
                float _11466;
                do
                {
                    int _6263 = int(_6094);
                    if (_6263 > 0)
                    {
                        float2 _6297 = _260._m22.xy * _11450;
                        float _6299 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6307 = 1.0 / float(_6263);
                        float _11464;
                        float _11465;
                        float2 _11467;
                        _11467 = float2(cos(_6299), sin(_6299));
                        _11465 = 0.0;
                        _11464 = 0.0;
                        for (int _11463 = 0; _11463 < _6263; )
                        {
                            float _6318 = (float(_11463) + 0.5) * _6307;
                            float _6325 = 1.0 - (0.5 * _6318);
                            float2 _6335 = fast::clamp(_6220 + ((_11467 * sqrt(_6318)) * _6297), _6246.xy, _6246.zw);
                            _11467 = float2((_11467.x * (-0.7373688220977783203125)) - (_11467.y * 0.675490319728851318359375), (_11467.x * 0.675490319728851318359375) + (_11467.y * (-0.7373688220977783203125)));
                            _11465 += _6325;
                            _11464 += (_6325 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6335, _6197).xy, _6197));
                            _11463++;
                            continue;
                        }
                        _11466 = _11464 / _11465;
                        break;
                    }
                    float _11462;
                    do
                    {
                        int _6411 = int(_260._m22.z);
                        if (_6411 <= 0)
                        {
                            _11462 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6220, _6246.xy, _6246.zw), _6197).xy, _6197);
                            break;
                        }
                        float2 _6434 = (_6220 / _260._m22.xy) + float2(0.5);
                        float2 _6435 = floor(_6434);
                        float2 _6440 = _6434 - _6435;
                        float2 _6443 = _6435 - float2(0.5);
                        bool _6447 = _6411 == 1;
                        spvUnsafeArray<float2, 3> _6395;
                        spvUnsafeArray<float2, 3> _6396;
                        if (_6447)
                        {
                            float2 _6450 = _6440 * 2.0;
                            _6395[0] = float2(3.0) - _6450;
                            _6395[1] = float2(1.0) + _6450;
                            _6396[0] = ((float2(2.0) - _6440) / _6395[0]) - float2(1.0);
                            _6396[1] = (_6440 / _6395[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6477 = _6440 * 3.0;
                            _6395[0] = float2(4.0) - _6477;
                            _6395[1] = float2(7.0);
                            _6395[2] = float2(1.0) + _6477;
                            _6396[0] = ((float2(3.0) - (_6440 * 2.0)) / _6395[0]) - float2(2.0);
                            _6396[1] = (float2(3.0) + _6440) / _6395[1];
                            _6396[2] = (_6440 / _6395[2]) + float2(2.0);
                        }
                        int _12960 = _6447 ? 2 : 3;
                        int _11452;
                        float _11455;
                        _11455 = 0.0;
                        _11452 = 0;
                        float _11461;
                        for (; _11452 < _12960; _11455 = _11461, _11452++)
                        {
                            _11461 = _11455;
                            for (int _11458 = 0; _11458 < _12960; )
                            {
                                float2 _6539 = fast::clamp(_260._m22.xy * (_6443 + float2(_6396[_11458].x, _6396[_11452].y)), _6246.xy, _6246.zw);
                                _11461 += ((_6395[_11458].x * _6395[_11452].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6539, _6197).xy, _6197));
                                _11458++;
                                continue;
                            }
                        }
                        _11462 = _11455 * (_6447 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11466 = _11462;
                    break;
                } while(false);
                _11468 = _11466;
                break;
            } while(false);
            float3 _11520;
            float _11523;
            if (_5959 > _260._m17[_11448])
            {
                float _6033 = (_5959 - _260._m17[_11448]) / (_260._m16[_11448] - _260._m17[_11448]);
                int _6035 = _11448 + 1;
                float3 _11521;
                float _11524;
                if (_6035 < _5951)
                {
                    float _11479;
                    do
                    {
                        if (_6095)
                        {
                            _11479 = _260._m22.z;
                            break;
                        }
                        _11479 = fast::max(_260._m25.w * (length(float3(_260._m14[_6035][0].x, _260._m14[_6035][1].x, _260._m14[_6035][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11498;
                    do
                    {
                        float4 _6638 = _260._m14[_6035] * float4(in.m_2783 + (_3502 * (_260._m18[_6035] * (1.0 + (_11479 * _5997)))), 1.0);
                        float _6641 = _6638.x;
                        bool _6642 = _6641 < 0.0;
                        bool _6649;
                        if (!_6642)
                        {
                            _6649 = _6641 > 1.0;
                        }
                        else
                        {
                            _6649 = _6642;
                        }
                        bool _6656;
                        if (!_6649)
                        {
                            _6656 = _6638.y < 0.0;
                        }
                        else
                        {
                            _6656 = _6649;
                        }
                        bool _6663;
                        if (!_6656)
                        {
                            _6663 = _6638.y > 1.0;
                        }
                        else
                        {
                            _6663 = _6656;
                        }
                        if (_6663)
                        {
                            _11498 = 1.0;
                            break;
                        }
                        float2 _6676 = float2(float(_6035 & 1), float(_6035 >> 1)) * _260._m23.xy;
                        float _6683 = fast::min(_6638.z, 1.0) - _260._m19[_6035];
                        float2 _6706 = _6676 + (_6638.xy * _260._m23.xy);
                        float2 _6719 = _260._m22.xy * 0.5;
                        float4 _6732 = float4(_6676 + _6719, (_6676 + _260._m23.xy) - _6719);
                        float _11496;
                        do
                        {
                            int _6749 = int(_6094);
                            if (_6749 > 0)
                            {
                                float2 _6783 = _260._m22.xy * _11479;
                                float _6785 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6793 = 1.0 / float(_6749);
                                float _11494;
                                float _11495;
                                float2 _11497;
                                _11497 = float2(cos(_6785), sin(_6785));
                                _11495 = 0.0;
                                _11494 = 0.0;
                                for (int _11493 = 0; _11493 < _6749; )
                                {
                                    float _6804 = (float(_11493) + 0.5) * _6793;
                                    float _6811 = 1.0 - (0.5 * _6804);
                                    float2 _6821 = fast::clamp(_6706 + ((_11497 * sqrt(_6804)) * _6783), _6732.xy, _6732.zw);
                                    _11497 = float2((_11497.x * (-0.7373688220977783203125)) - (_11497.y * 0.675490319728851318359375), (_11497.x * 0.675490319728851318359375) + (_11497.y * (-0.7373688220977783203125)));
                                    _11495 += _6811;
                                    _11494 += (_6811 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6821, _6683).xy, _6683));
                                    _11493++;
                                    continue;
                                }
                                _11496 = _11494 / _11495;
                                break;
                            }
                            float _11492;
                            do
                            {
                                int _6897 = int(_260._m22.z);
                                if (_6897 <= 0)
                                {
                                    _11492 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6706, _6732.xy, _6732.zw), _6683).xy, _6683);
                                    break;
                                }
                                float2 _6920 = (_6706 / _260._m22.xy) + float2(0.5);
                                float2 _6921 = floor(_6920);
                                float2 _6926 = _6920 - _6921;
                                float2 _6929 = _6921 - float2(0.5);
                                bool _6933 = _6897 == 1;
                                spvUnsafeArray<float2, 3> _6881;
                                spvUnsafeArray<float2, 3> _6882;
                                if (_6933)
                                {
                                    float2 _6936 = _6926 * 2.0;
                                    _6881[0] = float2(3.0) - _6936;
                                    _6881[1] = float2(1.0) + _6936;
                                    _6882[0] = ((float2(2.0) - _6926) / _6881[0]) - float2(1.0);
                                    _6882[1] = (_6926 / _6881[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6963 = _6926 * 3.0;
                                    _6881[0] = float2(4.0) - _6963;
                                    _6881[1] = float2(7.0);
                                    _6881[2] = float2(1.0) + _6963;
                                    _6882[0] = ((float2(3.0) - (_6926 * 2.0)) / _6881[0]) - float2(2.0);
                                    _6882[1] = (float2(3.0) + _6926) / _6881[1];
                                    _6882[2] = (_6926 / _6881[2]) + float2(2.0);
                                }
                                int _12962 = _6933 ? 2 : 3;
                                int _11482;
                                float _11485;
                                _11485 = 0.0;
                                _11482 = 0;
                                float _11491;
                                for (; _11482 < _12962; _11485 = _11491, _11482++)
                                {
                                    _11491 = _11485;
                                    for (int _11488 = 0; _11488 < _12962; )
                                    {
                                        float2 _7025 = fast::clamp(_260._m22.xy * (_6929 + float2(_6882[_11488].x, _6882[_11482].y)), _6732.xy, _6732.zw);
                                        _11491 += ((_6881[_11488].x * _6881[_11482].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7025, _6683).xy, _6683));
                                        _11488++;
                                        continue;
                                    }
                                }
                                _11492 = _11485 * (_6933 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11496 = _11492;
                            break;
                        } while(false);
                        _11498 = _11496;
                        break;
                    } while(false);
                    _11524 = mix(_11468, _11498, _6033);
                    _11521 = mix(_864[_11448], _864[_6035], float3(_6033));
                }
                else
                {
                    _11524 = mix(_11468, 1.0, _6033);
                    _11521 = _864[_11448];
                }
                _11523 = _11524;
                _11520 = _11521;
            }
            else
            {
                _11523 = _11468;
                _11520 = _864[_11448];
            }
            _11526 = select(float3(1.0), _11520, bool3(_260._m22.w > 0.5));
            _11525 = _11523;
            break;
        } while(false);
        float _12410;
        if (_11525 > 0.0)
        {
            float _11606;
            do
            {
                float _7086 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_11557, _3484));
                if ((_260._m21.y < 0.5) || (_7086 <= 0.0))
                {
                    _11606 = 1.0;
                    break;
                }
                int _7097 = int(_260._m24.w);
                int2 _7100 = int2(gl_FragCoord.xy);
                float2 _7107 = float2(_7100) / float2(float(1 << _7097));
                int2 _7111 = _7100 >> int2(_7097);
                int _7114 = int(_260._m21.y);
                float _7125 = (0.004999999888241291046142578125 * _5959) + 0.001000000047497451305389404296875;
                float _7127 = 0.100000001490116119384765625 * _5959;
                float _11584;
                float _11585;
                float _11586;
                _11586 = 0.0;
                _11585 = 255.0;
                _11584 = 0.0;
                float _11592;
                float _11597;
                float _11601;
                float _12899;
                int _11583 = -1;
                float _11593 = _7127;
                for (; _11583 <= 1; _11586 = _11597, _11585 = _12899, _11584 = _11601, _11583++, _11593 = _11592)
                {
                    _11601 = _11584;
                    _11597 = _11586;
                    _11592 = _11593;
                    _12899 = _11585;
                    float _12900;
                    float _12908;
                    float _12910;
                    float _12911;
                    for (int _11588 = -1; _11588 <= 1; _11601 = _12911, _11597 = _12910, _11592 = _12908, _11588++, _12899 = _12900)
                    {
                        int2 _7142 = _7111 + int2(_11588, _11583);
                        int _7144 = _7142.x;
                        bool _7145 = _7144 < 0;
                        bool _7152;
                        if (!_7145)
                        {
                            _7152 = _7142.y < 0;
                        }
                        else
                        {
                            _7152 = _7145;
                        }
                        bool _7160;
                        if (!_7152)
                        {
                            _7160 = _7144 >= _7114;
                        }
                        else
                        {
                            _7160 = _7152;
                        }
                        if (_7160)
                        {
                            _12911 = _11601;
                            _12910 = _11597;
                            _12908 = _11592;
                            _12900 = _12899;
                            continue;
                        }
                        float2 _7169 = fast::max(float2(1.5) - abs(_7107 - float2(_7142)), float2(0.0));
                        float _7174 = _7169.x * _7169.y;
                        int _7181 = (_7142.y * _7114) + _7144;
                        float _7189 = abs(as_type<float>(_1385._m0[_7181] & 4294967040u) - _5959);
                        bool _7192 = _7189 < _11592;
                        float _12903;
                        if (_7192)
                        {
                            _12903 = float(_1385._m0[_7181] & 255u);
                        }
                        else
                        {
                            _12903 = _12899;
                        }
                        float _12965 = _7192 ? _7189 : _11592;
                        if ((_7174 <= 0.0) || (_7189 > _7125))
                        {
                            _12911 = _11601;
                            _12910 = _11597;
                            _12908 = _12965;
                            _12900 = _12903;
                            continue;
                        }
                        _12911 = _11601 + _7174;
                        _12910 = _11597 + (_7174 * float(_1385._m0[_7181] & 255u));
                        _12908 = _12965;
                        _12900 = _12903;
                    }
                }
                float _11587;
                if (_11584 > 0.0)
                {
                    _11587 = _11586 / (255.0 * _11584);
                }
                else
                {
                    _11587 = _11585 * 0.0039215688593685626983642578125;
                }
                _11606 = mix(1.0, _11587, _7086);
                break;
            } while(false);
            _12410 = _11525 * _11606;
        }
        else
        {
            _12410 = _11525;
        }
        _12409 = _12410;
        _12357 = _11627 * _11526;
    }
    else
    {
        _12409 = 1.0;
        _12357 = _11627;
    }
    float3 _3546 = _260._m5.xyz * _260._m4.w;
    bool _3550 = _2092._m6.w > 0.5;
    float _12046;
    if (_3550)
    {
        _12046 = 1.0;
    }
    else
    {
        float4 _12045;
        if (_3168)
        {
            float4 _11939;
            if (_11290.x > 0.0)
            {
                _11939 = _3097.sample(_1742, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _11939 = float4(0.0);
            }
            float4 _12043;
            if (_11290.y > 0.0)
            {
                _12043 = _11939 + (_3097.sample(_1742, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _12043 = _11939;
            }
            float4 _12044;
            if (_11290.z > 0.0)
            {
                _12044 = _12043 + (_3097.sample(_1742, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12044 = _12043;
            }
            _12045 = _12044;
        }
        else
        {
            _12045 = _3097.sample(_1742, _3164);
        }
        _12046 = 1.0 + (_2092._m4.w * (_12045.x - 1.0));
    }
    float _12153;
    if (_3259)
    {
        float4 _12085;
        if (_3168)
        {
            float4 _12071;
            if (_11290.x > 0.0)
            {
                _12071 = _3583.sample(_1742, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _12071 = float4(0.0);
            }
            float4 _12083;
            if (_11290.y > 0.0)
            {
                _12083 = _12071 + (_3583.sample(_1742, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _12083 = _12071;
            }
            float4 _12084;
            if (_11290.z > 0.0)
            {
                _12084 = _12083 + (_3583.sample(_1742, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12084 = _12083;
            }
            _12085 = _12084;
        }
        else
        {
            _12085 = _3583.sample(_1742, _3164);
        }
        _12153 = (1.0 + (_2092._m4.w * (_12085.x - 1.0))) * _12099.w;
    }
    else
    {
        _12153 = _12046;
    }
    float _3602 = abs(in.m_2166.w);
    float _12512;
    if (_3602 > 0.0)
    {
        _12512 = _12153 * fast::min(_3602, 1.0);
    }
    else
    {
        _12512 = _12153;
    }
    float3 _12700;
    if (!_3454)
    {
        float _3618 = dot(_11557, _3484);
        float3 _12692;
        if (_260._m29.x > 0.5)
        {
            float _7421 = (_260._m29.z * _11557.x) - (_260._m29.w * _11557.z);
            float _7434 = (_260._m29.w * _11557.x) + (_260._m29.z * _11557.z);
            float _7452 = 1.09254801273345947265625 * _7421;
            spvUnsafeArray<float, 9> _10857 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11557.y, 0.48860299587249755859375 * _7434, 0.48860299587249755859375 * _7421, _7452 * _11557.y, (1.09254801273345947265625 * _11557.y) * _7434, 0.3153919875621795654296875 * (((3.0 * _7434) * _7434) - 1.0), _7452 * _7434, 0.546274006366729736328125 * ((_7421 * _7421) - (_11557.y * _11557.y)) });
            spvUnsafeArray<float, 9> _7366 = _10857;
            float3 _12691;
            _12691 = float3(0.0);
            for (int _12690 = 0; _12690 < 9; )
            {
                _12691 += (_1740.read(uint2((int2(496, 256) + int2(_12690, 0))), 0).xyz * _7366[_12690]);
                _12690++;
                continue;
            }
            _12692 = fast::max(_12691, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12692 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11557.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3668 = (_12357 * ((_12692 * _12512) + ((_3546 * fast::max(_3618, 0.0)) * _12409))) + ((_3546 * ((powr(fast::max(dot(_11557, _3496), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3618))) * _12409);
        float3 _12701;
        if (_260._m13.w > 0.5)
        {
            float2 _7537 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7565 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7537.y) * _260._m13.x) + _7537.x);
            uint _7567 = _7565 >> uint(2);
            uint _7569 = _7565 & 3u;
            uint _7573 = _2912._m0[_7567][_7569] & 65535u;
            uint _7575 = _2912._m0[_7567][_7569] >> uint(16);
            float3 _12702;
            _12702 = _3668;
            float3 _3749;
            spvUnsafeArray<float2, 3> _8139;
            spvUnsafeArray<float2, 3> _8140;
            spvUnsafeArray<float2, 3> _8502;
            spvUnsafeArray<float2, 3> _8503;
            for (uint _12699 = _7573; _12699 < (_7573 + _7575); _12702 = _3749, _12699++)
            {
                uint _7581 = _12699 / 3u;
                uint _7594 = (_2933._m0[_7581 >> uint(2)][_7581 & 3u] >> ((_12699 - (_7581 * 3u)) * 10u)) & 1023u;
                float3 _7611 = _2776._m0[_7594].xyz - in.m_2783;
                float _7614 = dot(_7611, _7611);
                float _7618 = _7614 * _2776._m0[_7594].w;
                float _7623 = fast::clamp(1.0 - (_7618 * _7618), 0.0, 1.0);
                float3 _7628 = _7611 * rsqrt(fast::max(_7614, 9.9999999392252902907785028219223e-09));
                float _7646 = fast::clamp((dot(-_7628, _2818._m0[_7594].xyz) * _2810._m0[_7594].w) + _2818._m0[_7594].w, 0.0, 1.0);
                float3 _7659 = _2810._m0[_7594].xyz * ((((_7623 * _7623) * _7646) * _7646) / fast::max(_7614, 9.9999997473787516355514526367188e-05));
                float3 _12854;
                if (_3507)
                {
                    float _12788;
                    do
                    {
                        uint _7697 = uint(_260._m21.z);
                        if (_7594 < _7697)
                        {
                            float _7719 = _260._m26[_7594].z * fast::max((_260._m15[_7594] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _7743 = _260._m15[_7594] * float4((in.m_2783 + (_3502 * (_7719 * _260._m25.x))) + (_7628 * (_7719 * _260._m25.y)), 1.0);
                            float _7745 = _7743.w;
                            if (_7745 <= 0.0)
                            {
                                _12788 = 1.0;
                                break;
                            }
                            float3 _7754 = _7743.xyz / float3(_7745);
                            float _7756 = _7754.x;
                            bool _7757 = _7756 < 0.0;
                            bool _7764;
                            if (!_7757)
                            {
                                _7764 = _7756 > 1.0;
                            }
                            else
                            {
                                _7764 = _7757;
                            }
                            bool _7771;
                            if (!_7764)
                            {
                                _7771 = _7754.y < 0.0;
                            }
                            else
                            {
                                _7771 = _7764;
                            }
                            bool _7778;
                            if (!_7771)
                            {
                                _7778 = _7754.y > 1.0;
                            }
                            else
                            {
                                _7778 = _7771;
                            }
                            bool _7785;
                            if (!_7778)
                            {
                                _7785 = _7754.z > 1.0;
                            }
                            else
                            {
                                _7785 = _7778;
                            }
                            if (_7785)
                            {
                                _12788 = 1.0;
                                break;
                            }
                            float _7791 = _7754.z;
                            float2 _7964 = _260._m26[_7594].xy + (_7754.xy * _260._m23.zw);
                            float2 _7977 = _260._m22.xy * 0.5;
                            float4 _7990 = float4(_260._m26[_7594].xy + _7977, (_260._m26[_7594].xy + _260._m23.zw) - _7977);
                            float _12786;
                            do
                            {
                                int _8007 = int(_260._m25.z);
                                if (_8007 > 0)
                                {
                                    float2 _8041 = _260._m22.xy * _260._m25.w;
                                    float _8043 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8051 = 1.0 / float(_8007);
                                    float _12784;
                                    float _12785;
                                    float2 _12787;
                                    _12787 = float2(cos(_8043), sin(_8043));
                                    _12785 = 0.0;
                                    _12784 = 0.0;
                                    for (int _12783 = 0; _12783 < _8007; )
                                    {
                                        float _8062 = (float(_12783) + 0.5) * _8051;
                                        float2 _8066 = _12787 * sqrt(_8062);
                                        float _8069 = 1.0 - (0.5 * _8062);
                                        _12787 = float2((_12787.x * (-0.7373688220977783203125)) - (_12787.y * 0.675490319728851318359375), (_12787.x * 0.675490319728851318359375) + (_12787.y * (-0.7373688220977783203125)));
                                        _12785 += _8069;
                                        _12784 += (_8069 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7964 + (_8066 * _8041), _7990.xy, _7990.zw), _7791).xy, _7791));
                                        _12783++;
                                        continue;
                                    }
                                    _12786 = _12784 / _12785;
                                    break;
                                }
                                float _12782;
                                do
                                {
                                    int _8155 = int(_260._m22.z);
                                    if (_8155 <= 0)
                                    {
                                        float2 _8165 = fast::clamp(_7964, _7990.xy, _7990.zw);
                                        _12782 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8165, _7791).xy, _7791);
                                        break;
                                    }
                                    float2 _8178 = (_7964 / _260._m22.xy) + float2(0.5);
                                    float2 _8179 = floor(_8178);
                                    float2 _8184 = _8178 - _8179;
                                    float2 _8187 = _8179 - float2(0.5);
                                    bool _8191 = _8155 == 1;
                                    if (_8191)
                                    {
                                        float2 _8194 = _8184 * 2.0;
                                        _8139[0] = float2(3.0) - _8194;
                                        _8139[1] = float2(1.0) + _8194;
                                        _8140[0] = ((float2(2.0) - _8184) / _8139[0]) - float2(1.0);
                                        _8140[1] = (_8184 / _8139[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8221 = _8184 * 3.0;
                                        _8139[0] = float2(4.0) - _8221;
                                        _8139[1] = float2(7.0);
                                        _8139[2] = float2(1.0) + _8221;
                                        _8140[0] = ((float2(3.0) - (_8184 * 2.0)) / _8139[0]) - float2(2.0);
                                        _8140[1] = (float2(3.0) + _8184) / _8139[1];
                                        _8140[2] = (_8184 / _8139[2]) + float2(2.0);
                                    }
                                    int _12967 = _8191 ? 2 : 3;
                                    int _12772;
                                    float _12775;
                                    _12775 = 0.0;
                                    _12772 = 0;
                                    float _12781;
                                    for (; _12772 < _12967; _12775 = _12781, _12772++)
                                    {
                                        _12781 = _12775;
                                        for (int _12778 = 0; _12778 < _12967; )
                                        {
                                            _12781 += ((_8139[_12778].x * _8139[_12772].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8187 + float2(_8140[_12778].x, _8140[_12772].y)), _7990.xy, _7990.zw), _7791).xy, _7791));
                                            _12778++;
                                            continue;
                                        }
                                    }
                                    _12782 = _12775 * (_8191 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12786 = _12782;
                                break;
                            } while(false);
                            _12788 = _12786;
                            break;
                        }
                        uint _7803 = _7594 - _7697;
                        if (_7803 >= uint(_260._m21.w))
                        {
                            _12788 = 1.0;
                            break;
                        }
                        float _7824 = _260._m27[_7803].w * length(in.m_2783 - _260._m27[_7803].xyz);
                        float3 _7842 = ((in.m_2783 + (_3502 * (_7824 * _260._m25.x))) + (_7628 * (_7824 * _260._m25.y))) - _260._m27[_7803].xyz;
                        float3 _7844 = abs(_7842);
                        float _7846 = _7844.x;
                        float _7848 = _7844.y;
                        bool _7849 = _7846 >= _7848;
                        bool _7857;
                        if (_7849)
                        {
                            _7857 = _7846 >= _7844.z;
                        }
                        else
                        {
                            _7857 = _7849;
                        }
                        float _12752;
                        int _12754;
                        if (_7857)
                        {
                            _12754 = (_7842.x > 0.0) ? 0 : 1;
                            _12752 = _7846;
                        }
                        else
                        {
                            float _7869 = _7844.z;
                            bool _7870 = _7848 >= _7869;
                            int _12755;
                            if (_7870)
                            {
                                _12755 = (_7842.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12755 = (_7842.z > 0.0) ? 4 : 5;
                            }
                            _12754 = _12755;
                            _12752 = _7870 ? _7848 : _7869;
                        }
                        if (_12752 <= 0.0)
                        {
                            _12788 = 1.0;
                            break;
                        }
                        float2 _7907 = float2(dot(_7842, _1181[_12754]), dot(_7842, _1190[_12754])) / float2(_12752 * _260._m24.z);
                        float _7914 = _260._m28[_7803].z + (_260._m28[_7803].w / _12752);
                        if (_7914 > 1.0)
                        {
                            _12788 = 1.0;
                            break;
                        }
                        float2 _7932 = _260._m28[_7803].xy + (float2(float(spvSMod(_12754, 3)), float(_12754 / 3)) * _260._m24.xy);
                        float2 _8327 = _7932 + (float2(0.5 + (0.5 * _7907.x), 0.5 - (0.5 * _7907.y)) * _260._m24.xy);
                        float2 _8340 = _260._m22.xy * 0.5;
                        float4 _8353 = float4(_7932 + _8340, (_7932 + _260._m24.xy) - _8340);
                        float _12770;
                        do
                        {
                            int _8370 = int(_260._m25.z);
                            if (_8370 > 0)
                            {
                                float2 _8404 = _260._m22.xy * _260._m25.w;
                                float _8406 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8414 = 1.0 / float(_8370);
                                float _12768;
                                float _12769;
                                float2 _12771;
                                _12771 = float2(cos(_8406), sin(_8406));
                                _12769 = 0.0;
                                _12768 = 0.0;
                                for (int _12767 = 0; _12767 < _8370; )
                                {
                                    float _8425 = (float(_12767) + 0.5) * _8414;
                                    float2 _8429 = _12771 * sqrt(_8425);
                                    float _8432 = 1.0 - (0.5 * _8425);
                                    _12771 = float2((_12771.x * (-0.7373688220977783203125)) - (_12771.y * 0.675490319728851318359375), (_12771.x * 0.675490319728851318359375) + (_12771.y * (-0.7373688220977783203125)));
                                    _12769 += _8432;
                                    _12768 += (_8432 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8327 + (_8429 * _8404), _8353.xy, _8353.zw), _7914).xy, _7914));
                                    _12767++;
                                    continue;
                                }
                                _12770 = _12768 / _12769;
                                break;
                            }
                            float _12766;
                            do
                            {
                                int _8518 = int(_260._m22.z);
                                if (_8518 <= 0)
                                {
                                    _12766 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8327, _8353.xy, _8353.zw), _7914).xy, _7914);
                                    break;
                                }
                                float2 _8541 = (_8327 / _260._m22.xy) + float2(0.5);
                                float2 _8542 = floor(_8541);
                                float2 _8547 = _8541 - _8542;
                                float2 _8550 = _8542 - float2(0.5);
                                bool _8554 = _8518 == 1;
                                if (_8554)
                                {
                                    float2 _8557 = _8547 * 2.0;
                                    _8502[0] = float2(3.0) - _8557;
                                    _8502[1] = float2(1.0) + _8557;
                                    _8503[0] = ((float2(2.0) - _8547) / _8502[0]) - float2(1.0);
                                    _8503[1] = (_8547 / _8502[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8584 = _8547 * 3.0;
                                    _8502[0] = float2(4.0) - _8584;
                                    _8502[1] = float2(7.0);
                                    _8502[2] = float2(1.0) + _8584;
                                    _8503[0] = ((float2(3.0) - (_8547 * 2.0)) / _8502[0]) - float2(2.0);
                                    _8503[1] = (float2(3.0) + _8547) / _8502[1];
                                    _8503[2] = (_8547 / _8502[2]) + float2(2.0);
                                }
                                int _12970 = _8554 ? 2 : 3;
                                int _12756;
                                float _12759;
                                _12759 = 0.0;
                                _12756 = 0;
                                float _12765;
                                for (; _12756 < _12970; _12759 = _12765, _12756++)
                                {
                                    _12765 = _12759;
                                    for (int _12762 = 0; _12762 < _12970; )
                                    {
                                        _12765 += ((_8502[_12762].x * _8502[_12756].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8550 + float2(_8503[_12762].x, _8503[_12756].y)), _8353.xy, _8353.zw), _7914).xy, _7914));
                                        _12762++;
                                        continue;
                                    }
                                }
                                _12766 = _12759 * (_8554 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12770 = _12766;
                            break;
                        } while(false);
                        _12788 = _12770;
                        break;
                    } while(false);
                    _12854 = _7659 * _12788;
                }
                else
                {
                    _12854 = _7659;
                }
                float _3720 = dot(_11557, _7628);
                _3749 = _12702 + (((_12357 * fast::max(_3720, 0.0)) * _12854) + (_12854 * ((powr(fast::max(dot(_11557, fast::normalize(_7628 + _3491)), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3720))));
            }
            _12701 = _12702;
        }
        else
        {
            _12701 = _3668;
        }
        _12700 = _12701;
    }
    else
    {
        float4 _12199;
        if (_3168)
        {
            float4 _12183;
            if (_11290.x > 0.0)
            {
                _12183 = _3583.sample(_1742, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _12183 = float4(0.0);
            }
            float4 _12197;
            if (_11290.y > 0.0)
            {
                _12197 = _12183 + (_3583.sample(_1742, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _12197 = _12183;
            }
            float4 _12198;
            if (_11290.z > 0.0)
            {
                _12198 = _12197 + (_3583.sample(_1742, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12198 = _12197;
            }
            _12199 = _12198;
        }
        else
        {
            _12199 = _3583.sample(_1742, _3164);
        }
        float _3772 = fast::clamp(_2092._m4.x * _12199.z, 0.0, 1.0);
        float _3780 = fast::clamp(_2092._m4.y * _12199.y, 0.04500000178813934326171875, 1.0);
        float _12348;
        float _12366;
        if (_12216 > 0.0)
        {
            _12366 = mix(_3772, _12290.y, _12216);
            _12348 = mix(_3780, fast::max(_12290.x, 0.04500000178813934326171875), _12216);
        }
        else
        {
            _12366 = _3772;
            _12348 = _3780;
        }
        float _3799 = _12348 * _12348;
        float3 _3804 = _12357 * (1.0 - _12366);
        float3 _3810 = mix(float3(0.039999999105930328369140625), _12357, float3(_12366));
        bool _3814 = _11442 > 0.0;
        float3 _12393;
        if (_3814)
        {
            float3 _3819 = dfdx(in.m_2783);
            float3 _3821 = dfdy(in.m_2783);
            float3 _3822 = cross(_3819, _3821);
            float3 _12394;
            if (dot(_3822, _3822) > 9.9999996826552253889678874634872e-21)
            {
                _12394 = fast::normalize((fast::normalize(_3822) * ((dot(_3822, _3491) < 0.0) ? (-1.0) : 1.0)) + (_11557 - _3255));
            }
            else
            {
                _12394 = _11557;
            }
            _12393 = _12394;
        }
        else
        {
            _12393 = _11557;
        }
        float _3848 = fast::max(dot(_12393, _3491), 9.9999997473787516355514526367188e-05);
        float _3857 = dot(_12393, _3484);
        float _3858 = fast::clamp(_3857, 0.0, 1.0);
        float _3863 = fast::clamp(dot(_12393, _3496), 0.0, 1.0);
        float _3868 = fast::clamp(dot(_3491, _3496), 0.0, 1.0);
        float _12397;
        float _12398;
        if (_3814)
        {
            _12398 = fast::max(_3848, 0.5);
            _12397 = fast::max(_3868, 0.5);
        }
        else
        {
            _12398 = _3848;
            _12397 = _3868;
        }
        float3 _8747 = float3(1.0) - _3810;
        float3 _8750 = _3810 + (_8747 * powr(1.0 - _12397, 5.0));
        float _8757 = _3799 * _3799;
        float _8762 = _8757 - 1.0;
        float _8764 = ((_3863 * _3863) * _8762) + 1.0;
        float _8784 = 1.0 - _8757;
        float _8788 = sqrt(((_12398 * _12398) * _8784) + _8757);
        float3 _3914 = (((((float3(1.0) - _8750) * _3804) * fast::clamp(dot(_11557, _3484), 0.0, 1.0)) + (((_8750 * ((_8757 / ((3.1415927410125732421875 * _8764) * _8764)) * (0.5 / fast::max((_3858 * _8788) + (_12398 * sqrt(((_3858 * _3858) * _8784) + _8757)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3858)) * _3546) * _12409;
        float3 _12526;
        if (_3814)
        {
            _12526 = _3914 + (((((_3804 * _3546) * _12409) * _11442) * fast::clamp(-_3857, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3491, _3484), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12526 = _3914;
        }
        float3 _12448;
        float2 _12472;
        float3 _12484;
        if (_260._m29.x > 0.5)
        {
            float4 _8821 = _1846.sample(_1848, (((float2(_12398, _12348) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8880 = (_260._m29.z * _11557.x) - (_260._m29.w * _11557.z);
            float _8893 = (_260._m29.w * _11557.x) + (_260._m29.z * _11557.z);
            float _8911 = 1.09254801273345947265625 * _8880;
            spvUnsafeArray<float, 9> _10838 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11557.y, 0.48860299587249755859375 * _8893, 0.48860299587249755859375 * _8880, _8911 * _11557.y, (1.09254801273345947265625 * _11557.y) * _8893, 0.3153919875621795654296875 * (((3.0 * _8893) * _8893) - 1.0), _8911 * _8893, 0.546274006366729736328125 * ((_8880 * _8880) - (_11557.y * _11557.y)) });
            spvUnsafeArray<float, 9> _8825 = _10838;
            float3 _12430;
            _12430 = float3(0.0);
            for (int _12429 = 0; _12429 < 9; )
            {
                _12430 += (_1740.read(uint2((int2(496, 256) + int2(_12429, 0))), 0).xyz * _8825[_12429]);
                _12429++;
                continue;
            }
            float3 _3966 = reflect(-_3491, _12393);
            float _9006 = _3966.x;
            float _9011 = _3966.z;
            float2 _9043 = float2((precise::atan2((_260._m29.z * _9006) - (_260._m29.w * _9011), -((_260._m29.w * _9006) + (_260._m29.z * _9011))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3966.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8975 = _12348 * 5.0;
            int _8978 = min(int(_8975), 4);
            float2 _9064 = (_9043 * float2(_1802[_8978].zw)) - float2(0.5);
            float2 _9066 = floor(_9064);
            float2 _9069 = _9064 - _9066;
            int _9072 = int(_9066.x);
            int _9075 = int(_9066.y);
            int _12433;
            if (_9072 < 0)
            {
                _12433 = _9072 + _1802[_8978].z;
            }
            else
            {
                _12433 = _9072;
            }
            int _12434;
            if (_12433 >= _1802[_8978].z)
            {
                _12434 = _12433 - _1802[_8978].z;
            }
            else
            {
                _12434 = _12433;
            }
            int _9095 = _12434 + 1;
            int _12971 = (_9095 == _1802[_8978].z) ? 0 : _9095;
            int _9110 = min((_9075 + 1), (_1802[_8978].w - 1));
            int _9112 = max(_9075, 0);
            float3 _9165 = float3(_9069.x);
            int _8985 = _8978 + 1;
            float2 _9197 = (_9043 * float2(_1802[_8985].zw)) - float2(0.5);
            float2 _9199 = floor(_9197);
            float2 _9202 = _9197 - _9199;
            int _9205 = int(_9199.x);
            int _9208 = int(_9199.y);
            int _12440;
            if (_9205 < 0)
            {
                _12440 = _9205 + _1802[_8985].z;
            }
            else
            {
                _12440 = _9205;
            }
            int _12441;
            if (_12440 >= _1802[_8985].z)
            {
                _12441 = _12440 - _1802[_8985].z;
            }
            else
            {
                _12441 = _12440;
            }
            int _9228 = _12441 + 1;
            int _12972 = (_9228 == _1802[_8985].z) ? 0 : _9228;
            int _9243 = min((_9208 + 1), (_1802[_8985].w - 1));
            int _9245 = max(_9208, 0);
            float3 _9298 = float3(_9202.x);
            float3 _9000 = mix(mix(mix(_1740.read(uint2((_1802[_8978].xy + int2(_12434, _9112))), 0).xyz, _1740.read(uint2((_1802[_8978].xy + int2(_12971, _9112))), 0).xyz, _9165), mix(_1740.read(uint2((_1802[_8978].xy + int2(_12434, _9110))), 0).xyz, _1740.read(uint2((_1802[_8978].xy + int2(_12971, _9110))), 0).xyz, _9165), float3(_9069.y)), mix(mix(_1740.read(uint2((_1802[_8985].xy + int2(_12441, _9245))), 0).xyz, _1740.read(uint2((_1802[_8985].xy + int2(_12972, _9245))), 0).xyz, _9298), mix(_1740.read(uint2((_1802[_8985].xy + int2(_12441, _9243))), 0).xyz, _1740.read(uint2((_1802[_8985].xy + int2(_12972, _9243))), 0).xyz, _9298), float3(_9202.y)), float3(_8975 - float(_8978))) * _260._m29.y;
            _12484 = fast::max(_12430, float3(0.0)) * _260._m29.y;
            _12472 = _8821.xy;
            _12448 = _9000;
        }
        else
        {
            float4 _9316 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12348) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9318 = _9316.x;
            float3 _9353 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11557.y * 0.5) + 0.5)) * _260._m8.w;
            _12484 = _9353;
            _12472 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9318 * _9318, exp2((-9.27999973297119140625) * _12398)) * _9318) + _9316.y)) + _9316.zw;
            _12448 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3491, _12393).y * 0.5) + 0.5)) * _260._m8.w, _9353, float3(_12348));
        }
        bool _3998;
        if (_3550)
        {
            _3998 = _260._m33.z > 0.5;
        }
        else
        {
            _3998 = _3550;
        }
        float3 _12493;
        if (_3998)
        {
            float3 _12469;
            do
            {
                float _9432 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2783) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3502, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12348));
                if (_9432 <= 0.0)
                {
                    _12469 = _12448;
                    break;
                }
                float4 _9457 = _260._m30 * float4(in.m_2783 + ((_11557 - (_260._m31.xyz * dot(_11557, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9470 = ((float2(_9457.x, -_9457.y) / float2(_9457.w)) * 0.5) + float2(0.5);
                float _9474 = _260._m32.z * _12348;
                float3 _12467;
                float _12468;
                _12468 = 0.0;
                _12467 = float3(0.0);
                for (int _12466 = 0; _12466 < 12; )
                {
                    float _9481 = float(_12466);
                    float _9489 = _9481 * 2.3999631404876708984375;
                    float2 _9501 = _9470 + (float2(cos(_9489) * _260._m33.y, sin(_9489)) * (sqrt((_9481 + 0.5) * 0.083333335816860198974609375) * _9474));
                    float2 _9506 = fast::min(_9501, float2(1.0) - _9501);
                    float _9512 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9506.x, _9506.y));
                    float4 _9520 = _3097.sample(_1742, fast::clamp(_9501, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9522 = _9520.xyz;
                    _12468 += (_9520.w * _9512);
                    _12467 += ((_9522 / (float3(1.0) - fast::min(_9522, float3(0.99500000476837158203125)))) * _9512);
                    _12466++;
                    continue;
                }
                _12469 = mix(_12448, (_12467 * float3(0.083333335816860198974609375)) + (_12448 * (1.0 - (_12468 * 0.083333335816860198974609375))), float3(_9432));
                break;
            } while(false);
            _12493 = _12469;
        }
        else
        {
            _12493 = _12448;
        }
        float3 _4018 = (_3810 * _12472.x) + float3(_12472.y);
        float3 _4034 = _12526 + (((((float3(1.0) - _4018) * _3804) * _12484) + (_4018 * _12493)) * _12512);
        float3 _12703;
        if (_260._m13.w > 0.5)
        {
            float2 _9586 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9614 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9586.y) * _260._m13.x) + _9586.x);
            uint _9616 = _9614 >> uint(2);
            uint _9618 = _9614 & 3u;
            uint _9622 = _2912._m0[_9616][_9618] & 65535u;
            uint _9624 = _2912._m0[_9616][_9618] >> uint(16);
            float3 _12648;
            _12648 = _4034;
            float3 _4134;
            spvUnsafeArray<float2, 3> _10188;
            spvUnsafeArray<float2, 3> _10189;
            spvUnsafeArray<float2, 3> _10551;
            spvUnsafeArray<float2, 3> _10552;
            for (uint _12529 = _9622; _12529 < (_9622 + _9624); _12648 = _4134, _12529++)
            {
                uint _9630 = _12529 / 3u;
                uint _9643 = (_2933._m0[_9630 >> uint(2)][_9630 & 3u] >> ((_12529 - (_9630 * 3u)) * 10u)) & 1023u;
                float3 _9660 = _2776._m0[_9643].xyz - in.m_2783;
                float _9663 = dot(_9660, _9660);
                float _9667 = _9663 * _2776._m0[_9643].w;
                float _9672 = fast::clamp(1.0 - (_9667 * _9667), 0.0, 1.0);
                float3 _9677 = _9660 * rsqrt(fast::max(_9663, 9.9999999392252902907785028219223e-09));
                float _9695 = fast::clamp((dot(-_9677, _2818._m0[_9643].xyz) * _2810._m0[_9643].w) + _2818._m0[_9643].w, 0.0, 1.0);
                float3 _9708 = _2810._m0[_9643].xyz * ((((_9672 * _9672) * _9695) * _9695) / fast::max(_9663, 9.9999997473787516355514526367188e-05));
                float3 _12646;
                if (_3507)
                {
                    float _12566;
                    do
                    {
                        uint _9746 = uint(_260._m21.z);
                        if (_9643 < _9746)
                        {
                            float _9768 = _260._m26[_9643].z * fast::max((_260._m15[_9643] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _9792 = _260._m15[_9643] * float4((in.m_2783 + (_3502 * (_9768 * _260._m25.x))) + (_9677 * (_9768 * _260._m25.y)), 1.0);
                            float _9794 = _9792.w;
                            if (_9794 <= 0.0)
                            {
                                _12566 = 1.0;
                                break;
                            }
                            float3 _9803 = _9792.xyz / float3(_9794);
                            float _9805 = _9803.x;
                            bool _9806 = _9805 < 0.0;
                            bool _9813;
                            if (!_9806)
                            {
                                _9813 = _9805 > 1.0;
                            }
                            else
                            {
                                _9813 = _9806;
                            }
                            bool _9820;
                            if (!_9813)
                            {
                                _9820 = _9803.y < 0.0;
                            }
                            else
                            {
                                _9820 = _9813;
                            }
                            bool _9827;
                            if (!_9820)
                            {
                                _9827 = _9803.y > 1.0;
                            }
                            else
                            {
                                _9827 = _9820;
                            }
                            bool _9834;
                            if (!_9827)
                            {
                                _9834 = _9803.z > 1.0;
                            }
                            else
                            {
                                _9834 = _9827;
                            }
                            if (_9834)
                            {
                                _12566 = 1.0;
                                break;
                            }
                            float _9840 = _9803.z;
                            float2 _10013 = _260._m26[_9643].xy + (_9803.xy * _260._m23.zw);
                            float2 _10026 = _260._m22.xy * 0.5;
                            float4 _10039 = float4(_260._m26[_9643].xy + _10026, (_260._m26[_9643].xy + _260._m23.zw) - _10026);
                            float _12564;
                            do
                            {
                                int _10056 = int(_260._m25.z);
                                if (_10056 > 0)
                                {
                                    float2 _10090 = _260._m22.xy * _260._m25.w;
                                    float _10092 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10100 = 1.0 / float(_10056);
                                    float _12562;
                                    float _12563;
                                    float2 _12565;
                                    _12565 = float2(cos(_10092), sin(_10092));
                                    _12563 = 0.0;
                                    _12562 = 0.0;
                                    for (int _12561 = 0; _12561 < _10056; )
                                    {
                                        float _10111 = (float(_12561) + 0.5) * _10100;
                                        float2 _10115 = _12565 * sqrt(_10111);
                                        float _10118 = 1.0 - (0.5 * _10111);
                                        _12565 = float2((_12565.x * (-0.7373688220977783203125)) - (_12565.y * 0.675490319728851318359375), (_12565.x * 0.675490319728851318359375) + (_12565.y * (-0.7373688220977783203125)));
                                        _12563 += _10118;
                                        _12562 += (_10118 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10013 + (_10115 * _10090), _10039.xy, _10039.zw), _9840).xy, _9840));
                                        _12561++;
                                        continue;
                                    }
                                    _12564 = _12562 / _12563;
                                    break;
                                }
                                float _12560;
                                do
                                {
                                    int _10204 = int(_260._m22.z);
                                    if (_10204 <= 0)
                                    {
                                        float2 _10214 = fast::clamp(_10013, _10039.xy, _10039.zw);
                                        _12560 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10214, _9840).xy, _9840);
                                        break;
                                    }
                                    float2 _10227 = (_10013 / _260._m22.xy) + float2(0.5);
                                    float2 _10228 = floor(_10227);
                                    float2 _10233 = _10227 - _10228;
                                    float2 _10236 = _10228 - float2(0.5);
                                    bool _10240 = _10204 == 1;
                                    if (_10240)
                                    {
                                        float2 _10243 = _10233 * 2.0;
                                        _10188[0] = float2(3.0) - _10243;
                                        _10188[1] = float2(1.0) + _10243;
                                        _10189[0] = ((float2(2.0) - _10233) / _10188[0]) - float2(1.0);
                                        _10189[1] = (_10233 / _10188[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10270 = _10233 * 3.0;
                                        _10188[0] = float2(4.0) - _10270;
                                        _10188[1] = float2(7.0);
                                        _10188[2] = float2(1.0) + _10270;
                                        _10189[0] = ((float2(3.0) - (_10233 * 2.0)) / _10188[0]) - float2(2.0);
                                        _10189[1] = (float2(3.0) + _10233) / _10188[1];
                                        _10189[2] = (_10233 / _10188[2]) + float2(2.0);
                                    }
                                    int _12974 = _10240 ? 2 : 3;
                                    int _12550;
                                    float _12553;
                                    _12553 = 0.0;
                                    _12550 = 0;
                                    float _12559;
                                    for (; _12550 < _12974; _12553 = _12559, _12550++)
                                    {
                                        _12559 = _12553;
                                        for (int _12556 = 0; _12556 < _12974; )
                                        {
                                            _12559 += ((_10188[_12556].x * _10188[_12550].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10236 + float2(_10189[_12556].x, _10189[_12550].y)), _10039.xy, _10039.zw), _9840).xy, _9840));
                                            _12556++;
                                            continue;
                                        }
                                    }
                                    _12560 = _12553 * (_10240 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12564 = _12560;
                                break;
                            } while(false);
                            _12566 = _12564;
                            break;
                        }
                        uint _9852 = _9643 - _9746;
                        if (_9852 >= uint(_260._m21.w))
                        {
                            _12566 = 1.0;
                            break;
                        }
                        float _9873 = _260._m27[_9852].w * length(in.m_2783 - _260._m27[_9852].xyz);
                        float3 _9891 = ((in.m_2783 + (_3502 * (_9873 * _260._m25.x))) + (_9677 * (_9873 * _260._m25.y))) - _260._m27[_9852].xyz;
                        float3 _9893 = abs(_9891);
                        float _9895 = _9893.x;
                        float _9897 = _9893.y;
                        bool _9898 = _9895 >= _9897;
                        bool _9906;
                        if (_9898)
                        {
                            _9906 = _9895 >= _9893.z;
                        }
                        else
                        {
                            _9906 = _9898;
                        }
                        float _12530;
                        int _12532;
                        if (_9906)
                        {
                            _12532 = (_9891.x > 0.0) ? 0 : 1;
                            _12530 = _9895;
                        }
                        else
                        {
                            float _9918 = _9893.z;
                            bool _9919 = _9897 >= _9918;
                            int _12533;
                            if (_9919)
                            {
                                _12533 = (_9891.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12533 = (_9891.z > 0.0) ? 4 : 5;
                            }
                            _12532 = _12533;
                            _12530 = _9919 ? _9897 : _9918;
                        }
                        if (_12530 <= 0.0)
                        {
                            _12566 = 1.0;
                            break;
                        }
                        float2 _9956 = float2(dot(_9891, _1181[_12532]), dot(_9891, _1190[_12532])) / float2(_12530 * _260._m24.z);
                        float _9963 = _260._m28[_9852].z + (_260._m28[_9852].w / _12530);
                        if (_9963 > 1.0)
                        {
                            _12566 = 1.0;
                            break;
                        }
                        float2 _9981 = _260._m28[_9852].xy + (float2(float(spvSMod(_12532, 3)), float(_12532 / 3)) * _260._m24.xy);
                        float2 _10376 = _9981 + (float2(0.5 + (0.5 * _9956.x), 0.5 - (0.5 * _9956.y)) * _260._m24.xy);
                        float2 _10389 = _260._m22.xy * 0.5;
                        float4 _10402 = float4(_9981 + _10389, (_9981 + _260._m24.xy) - _10389);
                        float _12548;
                        do
                        {
                            int _10419 = int(_260._m25.z);
                            if (_10419 > 0)
                            {
                                float2 _10453 = _260._m22.xy * _260._m25.w;
                                float _10455 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10463 = 1.0 / float(_10419);
                                float _12546;
                                float _12547;
                                float2 _12549;
                                _12549 = float2(cos(_10455), sin(_10455));
                                _12547 = 0.0;
                                _12546 = 0.0;
                                for (int _12545 = 0; _12545 < _10419; )
                                {
                                    float _10474 = (float(_12545) + 0.5) * _10463;
                                    float2 _10478 = _12549 * sqrt(_10474);
                                    float _10481 = 1.0 - (0.5 * _10474);
                                    _12549 = float2((_12549.x * (-0.7373688220977783203125)) - (_12549.y * 0.675490319728851318359375), (_12549.x * 0.675490319728851318359375) + (_12549.y * (-0.7373688220977783203125)));
                                    _12547 += _10481;
                                    _12546 += (_10481 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10376 + (_10478 * _10453), _10402.xy, _10402.zw), _9963).xy, _9963));
                                    _12545++;
                                    continue;
                                }
                                _12548 = _12546 / _12547;
                                break;
                            }
                            float _12544;
                            do
                            {
                                int _10567 = int(_260._m22.z);
                                if (_10567 <= 0)
                                {
                                    _12544 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10376, _10402.xy, _10402.zw), _9963).xy, _9963);
                                    break;
                                }
                                float2 _10590 = (_10376 / _260._m22.xy) + float2(0.5);
                                float2 _10591 = floor(_10590);
                                float2 _10596 = _10590 - _10591;
                                float2 _10599 = _10591 - float2(0.5);
                                bool _10603 = _10567 == 1;
                                if (_10603)
                                {
                                    float2 _10606 = _10596 * 2.0;
                                    _10551[0] = float2(3.0) - _10606;
                                    _10551[1] = float2(1.0) + _10606;
                                    _10552[0] = ((float2(2.0) - _10596) / _10551[0]) - float2(1.0);
                                    _10552[1] = (_10596 / _10551[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10633 = _10596 * 3.0;
                                    _10551[0] = float2(4.0) - _10633;
                                    _10551[1] = float2(7.0);
                                    _10551[2] = float2(1.0) + _10633;
                                    _10552[0] = ((float2(3.0) - (_10596 * 2.0)) / _10551[0]) - float2(2.0);
                                    _10552[1] = (float2(3.0) + _10596) / _10551[1];
                                    _10552[2] = (_10596 / _10551[2]) + float2(2.0);
                                }
                                int _12977 = _10603 ? 2 : 3;
                                int _12534;
                                float _12537;
                                _12537 = 0.0;
                                _12534 = 0;
                                float _12543;
                                for (; _12534 < _12977; _12537 = _12543, _12534++)
                                {
                                    _12543 = _12537;
                                    for (int _12540 = 0; _12540 < _12977; )
                                    {
                                        _12543 += ((_10551[_12540].x * _10551[_12534].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10599 + float2(_10552[_12540].x, _10552[_12534].y)), _10402.xy, _10402.zw), _9963).xy, _9963));
                                        _12540++;
                                        continue;
                                    }
                                }
                                _12544 = _12537 * (_10603 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12548 = _12544;
                            break;
                        } while(false);
                        _12566 = _12548;
                        break;
                    } while(false);
                    _12646 = _9708 * _12566;
                }
                else
                {
                    _12646 = _9708;
                }
                float3 _4086 = fast::normalize(_9677 + _3491);
                float _4091 = fast::clamp(dot(_11557, _9677), 0.0, 1.0);
                float _4096 = fast::clamp(dot(_11557, _4086), 0.0, 1.0);
                float3 _10738 = _3810 + (_8747 * powr(1.0 - fast::clamp(dot(_3491, _4086), 0.0, 1.0), 5.0));
                float _10752 = ((_4096 * _4096) * _8762) + 1.0;
                _4134 = _12648 + (((((float3(1.0) - _10738) * _3804) + ((_10738 * ((_8757 / ((3.1415927410125732421875 * _10752) * _10752)) * (0.5 / fast::max((_4091 * _8788) + (_12398 * sqrt(((_4091 * _4091) * _8784) + _8757)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4091) * _12646);
            }
            _12703 = _12648;
        }
        else
        {
            _12703 = _4034;
        }
        _12700 = _12703;
    }
    float4 _4151 = _4146.sample(_1742, _3164);
    float _4169 = -length(_3490);
    float _12749;
    if (_260._m9.w != 0.0)
    {
        float _4193 = _260._m9.w * (in.m_2783 - _260._m6.xyz).y;
        float _12746;
        if (abs(_4193) < 9.9999997473787516355514526367188e-05)
        {
            _12746 = 1.0 - (0.5 * _4193);
        }
        else
        {
            _12746 = (1.0 - exp(fast::min(-_4193, 60.0))) / _4193;
        }
        _12749 = 1.0 - exp((_4169 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12746);
    }
    else
    {
        _12749 = 1.0 - exp(_4169 * _260._m7.w);
    }
    float3 _4244 = mix(mix(_12700, _12357, float3(_2092._m1.y)) + ((_2092._m5.xyz * _4151.xyz) * (float3(1.0) + in.m_3504.yzw)), _260._m7.xyz, float3(_12749));
    float3 _12750;
    if (_260._m33.w > 0.5)
    {
        _12750 = _4244 / (float3(1.0) + _4244);
    }
    else
    {
        _12750 = _4244;
    }
    out.m_4256 = float4(_12750, (in.m_3183.w * _2092._m0.w) * _11252.w);
    float2 _12751;
    do
    {
        if (in.m_4266.w <= 0.0)
        {
            _12751 = float2(0.0);
            break;
        }
        _12751 = ((in.m_4266.xy / float2(in.m_4266.w)) - (in.m_4265.xy / float2(in.m_4265.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4264 = _12751;
    return out;
}

