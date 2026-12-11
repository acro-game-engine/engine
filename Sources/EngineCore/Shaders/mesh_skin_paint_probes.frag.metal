// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: cc3e1d6e7635a6fa
// glsl-fnv1a64: 3e99cbfaaa810ad9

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

struct _456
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

struct _1651
{
    uint _m0[1];
};

struct _1969
{
    uint4 _m0[1];
};

struct _3563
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

struct _4243
{
    float4 _m0[1024];
};

struct _4277
{
    float4 _m0[1024];
};

struct _4285
{
    float4 _m0[1024];
};

struct _4378
{
    uint4 _m0[1024];
};

struct _4399
{
    uint4 _m0[1024];
};

struct _4493
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _40125 = {};
constant float2 _40163 = {};
constant float4 _40178 = {};
constant float _43870 = {};

constant spvUnsafeArray<float3, 4> _1132 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1449 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1458 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2042 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3277 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4601 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7707 [[color(0)]];
    float2 m_7715 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4252 [[user(locn0)]];
    float3 m_3634 [[user(locn1)]];
    float2 m_6220 [[user(locn2)]];
    float4 m_6815 [[user(locn3)]];
    float3 m_3667 [[user(locn4)]];
    float4 m_7143 [[user(locn5)]];
    float4 m_7716 [[user(locn6)]];
    float4 m_7717 [[user(locn7)]];
    float4 m_3639 [[user(locn8)]];
    float4 m_6835 [[user(locn9)]];
    float4 m_7448 [[user(locn10)]];
    float3 m_3773 [[user(locn11)]];
    float3 m_3775 [[user(locn12)]];
    float3 m_3777 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3563& _3565 [[buffer(2)]], constant _4243& _4245 [[buffer(3)]], constant _4277& _4279 [[buffer(4)]], constant _4285& _4287 [[buffer(5)]], constant _4378& _4380 [[buffer(6)]], constant _4399& _4401 [[buffer(7)]], constant _456& _458 [[buffer(15)]], constant _4493& _4495 [[buffer(16)]], const device _1969& _1971 [[buffer(21)]], const device _1651& _1653 [[buffer(22)]], texture2d<float> _478 [[texture(0)]], texture2d<float> _6806 [[texture(1)]], texture2d<float> _7222 [[texture(2)]], texture2d<float> _4029 [[texture(3)]], texture2d<float> _6906 [[texture(4)]], texture2d<float> _7533 [[texture(5)]], texture2d<float> _3220 [[texture(6)]], texture2d<float> _3321 [[texture(7)]], sampler _478Smplr [[sampler(0)]], sampler _3222 [[sampler(1)]], sampler _3323 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6796 = float2(dot(_3565._m2.xy, in.m_6220) + _3565._m2.z, dot(_3565._m3.xy, in.m_6220) + _3565._m3.z);
    bool _6800 = _3565._m7.x > 0.0;
    float4 _40094;
    float3 _40112;
    float3 _40132;
    float2 _40151;
    float4 _40170;
    float2 _40195;
    float4 _40215;
    float2 _40242;
    float4 _40264;
    if (_6800)
    {
        float3 _7857 = fast::normalize(transpose(float3x3(in.m_3773, in.m_3775, in.m_3777)) * fast::normalize(in.m_3634));
        float3 _7863 = fast::max(abs(_7857) - float3(0.5), float3(0.0));
        float3 _7866 = _7863 * _7863;
        float3 _7878 = _7866 / float3(fast::max((_7866.x + _7866.y) + _7866.z, 9.9999999392252902907785028219223e-09));
        float3 _7881 = in.m_3667 * _3565._m7.x;
        float3 _7883 = dfdx(in.m_3667);
        float3 _7885 = _7883 * _3565._m7.x;
        float3 _7887 = dfdy(in.m_3667);
        float3 _7889 = _7887 * _3565._m7.x;
        bool _7948 = (_3565._m7.y > 0.5) && (_3565._m7.y < 1.5);
        float2 _40082;
        if (_7948)
        {
            _40082 = _7881.yz;
        }
        else
        {
            _40082 = float2(_7881.z, -_7881.y);
        }
        float2 _7897 = _40082 + _3565._m7.zw;
        bool _7965 = _3565._m7.y > 1.5;
        float2 _40083;
        if (_7965)
        {
            _40083 = _7881.zx;
        }
        else
        {
            _40083 = _7881.xz;
        }
        float2 _7902 = _40083 + _3565._m7.zw;
        float2 _40084;
        if (_7948)
        {
            _40084 = _7881.yx;
        }
        else
        {
            _40084 = float2(_7881.x, -_7881.y);
        }
        float2 _7907 = _40084 + _3565._m7.zw;
        float2 _40085;
        if (_7948)
        {
            _40085 = _7885.yz;
        }
        else
        {
            _40085 = float2(_7885.z, -_7885.y);
        }
        float2 _40086;
        if (_7948)
        {
            _40086 = _7889.yz;
        }
        else
        {
            _40086 = float2(_7889.z, -_7889.y);
        }
        float4 _7918 = float4(_40085, _40086);
        float2 _40087;
        if (_7965)
        {
            _40087 = _7885.zx;
        }
        else
        {
            _40087 = _7885.xz;
        }
        float2 _40088;
        if (_7965)
        {
            _40088 = _7889.zx;
        }
        else
        {
            _40088 = _7889.xz;
        }
        float4 _7929 = float4(_40087, _40088);
        float2 _40089;
        if (_7948)
        {
            _40089 = _7885.yx;
        }
        else
        {
            _40089 = float2(_7885.x, -_7885.y);
        }
        float2 _40090;
        if (_7948)
        {
            _40090 = _7889.yx;
        }
        else
        {
            _40090 = float2(_7889.x, -_7889.y);
        }
        float4 _7940 = float4(_40089, _40090);
        float _8104 = _7878.x;
        float4 _40091;
        if (_8104 > 0.0)
        {
            _40091 = _6806.sample(_3222, _7897, gradient2d(_7918.xy, _7918.zw)) * _8104;
        }
        else
        {
            _40091 = float4(0.0);
        }
        float _8123 = _7878.y;
        float4 _40092;
        if (_8123 > 0.0)
        {
            _40092 = _40091 + (_6806.sample(_3222, _7902, gradient2d(_7929.xy, _7929.zw)) * _8123);
        }
        else
        {
            _40092 = _40091;
        }
        float _8142 = _7878.z;
        float4 _40093;
        if (_8142 > 0.0)
        {
            _40093 = _40092 + (_6806.sample(_3222, _7907, gradient2d(_7940.xy, _7940.zw)) * _8142);
        }
        else
        {
            _40093 = _40092;
        }
        _40264 = _7940;
        _40242 = _7907;
        _40215 = _7929;
        _40195 = _7902;
        _40170 = _7918;
        _40151 = _7897;
        _40132 = _7878;
        _40112 = _7857;
        _40094 = _40093;
    }
    else
    {
        _40264 = _40178;
        _40242 = _40163;
        _40215 = _40178;
        _40195 = _40163;
        _40170 = _40178;
        _40151 = _40163;
        _40132 = _40125;
        _40112 = _40125;
        _40094 = _6806.sample(_3222, _6796);
    }
    float3 _6839 = ((in.m_6815.xyz * _3565._m0.xyz) * _40094.xyz) * in.m_6835.xyz;
    float3 _40097;
    if (_3565._m1.x > 0.5)
    {
        float2 _6854 = floor(in.m_4252.xz * float2(0.5));
        _40097 = _6839 * ((mod(abs(_6854.x + _6854.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40097 = _6839;
    }
    float3 _40469;
    float _41058;
    float2 _41132;
    if (_3565._m3.w > 0.5)
    {
        float3 _8219;
        float2 _8226;
        float _40095;
        do
        {
            float3 _8190 = float4(_3565._m2.w, _3565._m3.w, 0.0, 0.0).xyy;
            float3 _8193 = floor(_8190 * float3(1.52587890625e-05));
            float3 _8198 = _8190 - (_8193 * 65536.0);
            float3 _8201 = floor(_8198 * float3(0.00390625));
            float3 _8209 = _8198 - (_8201 * 256.0);
            _8219 = (float3(_8209.x, _8201.x, _8193.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8226 = float2(_8209.y, _8201.y) * float2(0.0039215688593685626983642578125);
            float _8229 = _8193.y - 128.0;
            float _8235 = floor(_8229 * 0.03125) * 0.3333333432674407958984375;
            float3 _8241 = fast::normalize(in.m_3634);
            float _8245 = dot(_8241, in.m_3639.xyz);
            float _8257 = (_8245 / fast::max(length(in.m_3639.xyz - (_8241 * _8245)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8257) < (-2.0))
            {
                _40095 = 0.0;
                break;
            }
            float3 _8265 = in.m_3667 * (4.0 * exp2(mod(_8229, 32.0) * 0.3333333432674407958984375));
            float3 _8309 = floor(_8265);
            float3 _8312 = _8265 - _8309;
            float3 _8320 = (_8312 * _8312) * (float3(3.0) - (_8312 * 2.0));
            uint3 _8387 = uint3(int3(_8309));
            uint _8400 = (((_8387.x * 1597334677u) ^ (_8387.y * 3812015801u)) ^ (_8387.z * 2798796415u)) * 1597334677u;
            uint3 _8415 = uint3(int3(_8309 + float3(1.0, 0.0, 0.0)));
            uint _8428 = (((_8415.x * 1597334677u) ^ (_8415.y * 3812015801u)) ^ (_8415.z * 2798796415u)) * 1597334677u;
            float _8329 = _8320.x;
            uint3 _8443 = uint3(int3(_8309 + float3(0.0, 1.0, 0.0)));
            uint _8456 = (((_8443.x * 1597334677u) ^ (_8443.y * 3812015801u)) ^ (_8443.z * 2798796415u)) * 1597334677u;
            uint3 _8471 = uint3(int3(_8309 + float3(1.0, 1.0, 0.0)));
            uint _8484 = (((_8471.x * 1597334677u) ^ (_8471.y * 3812015801u)) ^ (_8471.z * 2798796415u)) * 1597334677u;
            float _8345 = _8320.y;
            uint3 _8499 = uint3(int3(_8309 + float3(0.0, 0.0, 1.0)));
            uint _8512 = (((_8499.x * 1597334677u) ^ (_8499.y * 3812015801u)) ^ (_8499.z * 2798796415u)) * 1597334677u;
            uint3 _8527 = uint3(int3(_8309 + float3(1.0, 0.0, 1.0)));
            uint _8540 = (((_8527.x * 1597334677u) ^ (_8527.y * 3812015801u)) ^ (_8527.z * 2798796415u)) * 1597334677u;
            uint3 _8555 = uint3(int3(_8309 + float3(0.0, 1.0, 1.0)));
            uint _8568 = (((_8555.x * 1597334677u) ^ (_8555.y * 3812015801u)) ^ (_8555.z * 2798796415u)) * 1597334677u;
            uint3 _8583 = uint3(int3(_8309 + float3(1.0)));
            uint _8596 = (((_8583.x * 1597334677u) ^ (_8583.y * 3812015801u)) ^ (_8583.z * 2798796415u)) * 1597334677u;
            float3 _8271 = (_8265 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8622 = floor(_8271);
            float3 _8625 = _8271 - _8622;
            float3 _8633 = (_8625 * _8625) * (float3(3.0) - (_8625 * 2.0));
            uint3 _8700 = uint3(int3(_8622));
            uint _8713 = (((_8700.x * 1597334677u) ^ (_8700.y * 3812015801u)) ^ (_8700.z * 2798796415u)) * 1597334677u;
            uint3 _8728 = uint3(int3(_8622 + float3(1.0, 0.0, 0.0)));
            uint _8741 = (((_8728.x * 1597334677u) ^ (_8728.y * 3812015801u)) ^ (_8728.z * 2798796415u)) * 1597334677u;
            float _8642 = _8633.x;
            uint3 _8756 = uint3(int3(_8622 + float3(0.0, 1.0, 0.0)));
            uint _8769 = (((_8756.x * 1597334677u) ^ (_8756.y * 3812015801u)) ^ (_8756.z * 2798796415u)) * 1597334677u;
            uint3 _8784 = uint3(int3(_8622 + float3(1.0, 1.0, 0.0)));
            uint _8797 = (((_8784.x * 1597334677u) ^ (_8784.y * 3812015801u)) ^ (_8784.z * 2798796415u)) * 1597334677u;
            float _8658 = _8633.y;
            uint3 _8812 = uint3(int3(_8622 + float3(0.0, 0.0, 1.0)));
            uint _8825 = (((_8812.x * 1597334677u) ^ (_8812.y * 3812015801u)) ^ (_8812.z * 2798796415u)) * 1597334677u;
            uint3 _8840 = uint3(int3(_8622 + float3(1.0, 0.0, 1.0)));
            uint _8853 = (((_8840.x * 1597334677u) ^ (_8840.y * 3812015801u)) ^ (_8840.z * 2798796415u)) * 1597334677u;
            uint3 _8868 = uint3(int3(_8622 + float3(0.0, 1.0, 1.0)));
            uint _8881 = (((_8868.x * 1597334677u) ^ (_8868.y * 3812015801u)) ^ (_8868.z * 2798796415u)) * 1597334677u;
            uint3 _8896 = uint3(int3(_8622 + float3(1.0)));
            uint _8909 = (((_8896.x * 1597334677u) ^ (_8896.y * 3812015801u)) ^ (_8896.z * 2798796415u)) * 1597334677u;
            float _8276 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8235);
            float _8280 = ((mix(mix(mix(float((_8400 ^ (_8400 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8428 ^ (_8428 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8329), mix(float((_8456 ^ (_8456 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8484 ^ (_8484 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8329), _8345), mix(mix(float((_8512 ^ (_8512 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8540 ^ (_8540 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8329), mix(float((_8568 ^ (_8568 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8596 ^ (_8596 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8329), _8345), _8320.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8713 ^ (_8713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8741 ^ (_8741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8642), mix(float((_8769 ^ (_8769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8797 ^ (_8797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8642), _8658), mix(mix(float((_8825 ^ (_8825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8853 ^ (_8853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8642), mix(float((_8881 ^ (_8881 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8909 ^ (_8909 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8642), _8658), _8633.z) * 0.3499999940395355224609375)) - 0.5;
            _40095 = smoothstep(-_8276, _8276, (_8257 + (-24.450000762939453125)) + (_8280 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8235)));
            break;
        } while(false);
        _41132 = _8226;
        _41058 = _40095;
        _40469 = mix(_40097, (in.m_6815.xyz * _8219) * mix(float3(1.0), _40094.xyz * 2.0, float3(0.5)), float3(_40095));
    }
    else
    {
        _41132 = float2(0.0);
        _41058 = 0.0;
        _40469 = _40097;
    }
    float3 _6896 = fast::normalize(in.m_3634);
    bool _6900 = _3565._m6.w < (-0.5);
    float3 _40101;
    float3 _40109;
    float4 _40941;
    if (_6900)
    {
        float4 _6911 = _6906.sample(_3222, in.m_6220);
        float3 _6921 = in.m_3639.xyz - (_6896 * dot(_6896, in.m_3639.xyz));
        float3 _40100;
        if (dot(_6921, _6921) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6929 = fast::normalize(_6921);
            _40100 = fast::normalize(((_6929 * ((_6911.x * 2.0) - 1.0)) + ((cross(_6896, _6929) * ((in.m_3639.w < 0.0) ? (-1.0) : 1.0)) * ((_6911.y * 2.0) - 1.0))) + (_6896 * ((_6911.z * 2.0) - 1.0)));
        }
        else
        {
            _40100 = _6896;
        }
        float3 _40127;
        if (_6800)
        {
            _40127 = fast::normalize(transpose(float3x3(in.m_3773, in.m_3775, in.m_3777)) * _40100);
        }
        else
        {
            _40127 = _40112;
        }
        _40941 = _6911;
        _40109 = _40127;
        _40101 = _40100;
    }
    else
    {
        _40941 = float4(0.5, 0.5, 1.0, 1.0);
        _40109 = _40112;
        _40101 = _6896;
    }
    bool _6985 = _3565._m6.y > 0.5;
    float3 _40287;
    if (_6985 && _6800)
    {
        bool _8956 = (_3565._m7.y > 0.5) && (_3565._m7.y < 1.5);
        float3 _8959 = sign(_40109 + float3(9.9999999747524270787835121154785e-07));
        float3 _40233;
        if (_40132.x > 0.0)
        {
            bool3 _8965 = bool3(_8956);
            float3 _8966 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8965);
            float3 _8969 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8965);
            float3 _8974 = float3(_8959.x, 0.0, 0.0);
            float4 _9087 = _4029.sample(_3222, _40151, gradient2d(_40170.xy, _40170.zw));
            float3 _40183;
            if (_3565._m6.z > 0.5)
            {
                float2 _40182;
                if (_3565._m6.z > 1.5)
                {
                    _40182 = _9087.xw;
                }
                else
                {
                    _40182 = _9087.xy;
                }
                float2 _9149 = (_40182 * 2.0) - float2(1.0);
                _40183 = float3(_9149, sqrt(fast::clamp(1.0 - dot(_9149, _9149), 0.0, 1.0)));
            }
            else
            {
                _40183 = (_9087.xyz * 2.0) - float3(1.0);
            }
            float2 _9171 = _40183.xy * _3565._m4.z;
            float3 _37761 = _40183;
            _37761.x = _9171.x;
            _37761.y = _9171.y;
            float3 _9099 = float3(dot(_40109, _8966), dot(_40109, _8969), dot(_40109, _8974)) + float3(0.0, 0.0, 1.0);
            float3 _9101 = _37761 * float3(-1.0, -1.0, 1.0);
            float3 _9112 = ((_9099 * dot(_9099, _9101)) / float3(_9099.z)) - _9101;
            _40233 = (((_8966 * _9112.x) + (_8969 * _9112.y)) + (_8974 * _9112.z)) * _40132.x;
        }
        else
        {
            _40233 = float3(0.0);
        }
        float3 _40282;
        if (_40132.y > 0.0)
        {
            bool3 _8990 = bool3(_3565._m7.y > 1.5);
            float3 _8991 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8990);
            float3 _8995 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8990);
            float3 _9000 = float3(0.0, _8959.y, 0.0);
            float4 _9192 = _4029.sample(_3222, _40195, gradient2d(_40215.xy, _40215.zw));
            float3 _40227;
            if (_3565._m6.z > 0.5)
            {
                float2 _40226;
                if (_3565._m6.z > 1.5)
                {
                    _40226 = _9192.xw;
                }
                else
                {
                    _40226 = _9192.xy;
                }
                float2 _9254 = (_40226 * 2.0) - float2(1.0);
                _40227 = float3(_9254, sqrt(fast::clamp(1.0 - dot(_9254, _9254), 0.0, 1.0)));
            }
            else
            {
                _40227 = (_9192.xyz * 2.0) - float3(1.0);
            }
            float2 _9276 = _40227.xy * _3565._m4.z;
            float3 _37772 = _40227;
            _37772.x = _9276.x;
            _37772.y = _9276.y;
            float3 _9204 = float3(dot(_40109, _8991), dot(_40109, _8995), dot(_40109, _9000)) + float3(0.0, 0.0, 1.0);
            float3 _9206 = _37772 * float3(-1.0, -1.0, 1.0);
            float3 _9217 = ((_9204 * dot(_9204, _9206)) / float3(_9204.z)) - _9206;
            _40282 = _40233 + ((((_8991 * _9217.x) + (_8995 * _9217.y)) + (_9000 * _9217.z)) * _40132.y);
        }
        else
        {
            _40282 = _40233;
        }
        float3 _40283;
        if (_40132.z > 0.0)
        {
            bool3 _9015 = bool3(_8956);
            float3 _9016 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _9015);
            float3 _9019 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _9015);
            float3 _9024 = float3(0.0, 0.0, _8959.z);
            float4 _9297 = _4029.sample(_3222, _40242, gradient2d(_40264.xy, _40264.zw));
            float3 _40276;
            if (_3565._m6.z > 0.5)
            {
                float2 _40275;
                if (_3565._m6.z > 1.5)
                {
                    _40275 = _9297.xw;
                }
                else
                {
                    _40275 = _9297.xy;
                }
                float2 _9359 = (_40275 * 2.0) - float2(1.0);
                _40276 = float3(_9359, sqrt(fast::clamp(1.0 - dot(_9359, _9359), 0.0, 1.0)));
            }
            else
            {
                _40276 = (_9297.xyz * 2.0) - float3(1.0);
            }
            float2 _9381 = _40276.xy * _3565._m4.z;
            float3 _37783 = _40276;
            _37783.x = _9381.x;
            _37783.y = _9381.y;
            float3 _9309 = float3(dot(_40109, _9016), dot(_40109, _9019), dot(_40109, _9024)) + float3(0.0, 0.0, 1.0);
            float3 _9311 = _37783 * float3(-1.0, -1.0, 1.0);
            float3 _9322 = ((_9309 * dot(_9309, _9311)) / float3(_9309.z)) - _9311;
            _40283 = _40282 + ((((_9016 * _9322.x) + (_9019 * _9322.y)) + (_9024 * _9322.z)) * _40132.z);
        }
        else
        {
            _40283 = _40282;
        }
        float3 _9045 = cross(in.m_3773, in.m_3775);
        _40287 = fast::normalize((float3x3(cross(in.m_3775, in.m_3777), cross(in.m_3777, in.m_3773), _9045) * _40283) * ((dot(_9045, in.m_3777) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _40288;
        if (_6985)
        {
            float3 _7006 = in.m_3639.xyz - (_40101 * dot(_40101, in.m_3639.xyz));
            float3 _40289;
            if (dot(_7006, _7006) > 9.9999999600419720025001879548654e-13)
            {
                float3 _7014 = fast::normalize(_7006);
                float4 _7029 = _4029.sample(_3222, _6796);
                float3 _40104;
                if (_3565._m6.z > 0.5)
                {
                    float2 _40103;
                    if (_3565._m6.z > 1.5)
                    {
                        _40103 = _7029.xw;
                    }
                    else
                    {
                        _40103 = _7029.xy;
                    }
                    float2 _7050 = (_40103 * 2.0) - float2(1.0);
                    _40104 = float3(_7050, sqrt(fast::clamp(1.0 - dot(_7050, _7050), 0.0, 1.0)));
                }
                else
                {
                    _40104 = (_7029.xyz * 2.0) - float3(1.0);
                }
                float2 _7072 = _40104.xy * _3565._m4.z;
                _40289 = fast::normalize(((_7014 * _7072.x) + ((cross(_40101, _7014) * ((in.m_3639.w < 0.0) ? (-1.0) : 1.0)) * _7072.y)) + (_40101 * _40104.z));
            }
            else
            {
                _40289 = _40101;
            }
            _40288 = _40289;
        }
        else
        {
            _40288 = _40101;
        }
        _40287 = _40288;
    }
    bool _7095 = _3565._m5.w > 0.5;
    float _40284;
    if (_7095)
    {
        _40284 = fast::clamp(_3565._m1.z, 0.0, 1.0);
    }
    else
    {
        _40284 = 0.0;
    }
    bool _7111;
    if (_7095)
    {
        _7111 = !gl_FrontFacing;
    }
    else
    {
        _7111 = _7095;
    }
    float3 _40399;
    if (_7111 && (_40284 <= 0.0))
    {
        _40399 = -_40287;
    }
    else
    {
        _40399 = _40287;
    }
    float3 _7123 = fast::normalize(_458._m4.xyz);
    float3 _7129 = _458._m6.xyz - in.m_4252;
    float3 _7130 = fast::normalize(_7129);
    float3 _7135 = fast::normalize(_7123 + _7130);
    float3 _7141 = _6896 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7146 = in.m_7143.x > 0.5;
    float3 _41198;
    float _41241;
    if ((_458._m5.w > 0.5) && _7146)
    {
        float _9423;
        float _40367;
        float3 _40368;
        do
        {
            int _9415 = int(_458._m21.x);
            _9423 = dot(_458._m20.xyz, in.m_4252) + _458._m20.w;
            int _40290;
            _40290 = 0;
            for (;;)
            {
                bool _9429 = _40290 < (_9415 - 1);
                bool _9437;
                if (_9429)
                {
                    _9437 = _9423 > _458._m16[_40290];
                }
                else
                {
                    _9437 = _9429;
                }
                if (_9437)
                {
                    _40290++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9423 > _458._m16[_40290])
            {
                _40368 = float3(1.0);
                _40367 = 1.0;
                break;
            }
            float _9558;
            bool _9559;
            float _9455 = dot(_7141, _7123);
            float _9461 = sqrt(fast::max(1.0 - (_9455 * _9455), 0.0));
            float _40292;
            do
            {
                _9558 = _458._m25.z;
                _9559 = _9558 <= 0.0;
                if (_9559)
                {
                    _40292 = _458._m22.z;
                    break;
                }
                _40292 = fast::max(_458._m25.w * (length(float3(_458._m14[_40290][0].x, _458._m14[_40290][1].x, _458._m14[_40290][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                break;
            } while(false);
            float _40310;
            do
            {
                float4 _9616 = _458._m14[_40290] * float4(in.m_4252 + (_7141 * (_458._m18[_40290] * (1.0 + (_40292 * _9461)))), 1.0);
                float _9619 = _9616.x;
                bool _9620 = _9619 < 0.0;
                bool _9627;
                if (!_9620)
                {
                    _9627 = _9619 > 1.0;
                }
                else
                {
                    _9627 = _9620;
                }
                bool _9634;
                if (!_9627)
                {
                    _9634 = _9616.y < 0.0;
                }
                else
                {
                    _9634 = _9627;
                }
                bool _9641;
                if (!_9634)
                {
                    _9641 = _9616.y > 1.0;
                }
                else
                {
                    _9641 = _9634;
                }
                if (_9641)
                {
                    _40310 = 1.0;
                    break;
                }
                float2 _9654 = float2(float(_40290 & 1), float(_40290 >> 1)) * _458._m23.xy;
                float _9661 = fast::min(_9616.z, 1.0) - _458._m19[_40290];
                float2 _9684 = _9654 + (_9616.xy * _458._m23.xy);
                float2 _9697 = _458._m22.xy * 0.5;
                float4 _9710 = float4(_9654 + _9697, (_9654 + _458._m23.xy) - _9697);
                float _40308;
                do
                {
                    int _9727 = int(_9558);
                    if (_9727 > 0)
                    {
                        float2 _9761 = _458._m22.xy * _40292;
                        float _9763 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9771 = 1.0 / float(_9727);
                        float _40306;
                        float _40307;
                        float2 _40309;
                        _40309 = float2(cos(_9763), sin(_9763));
                        _40307 = 0.0;
                        _40306 = 0.0;
                        for (int _40305 = 0; _40305 < _9727; )
                        {
                            float _9782 = (float(_40305) + 0.5) * _9771;
                            float _9789 = 1.0 - (0.5 * _9782);
                            float2 _9799 = fast::clamp(_9684 + ((_40309 * sqrt(_9782)) * _9761), _9710.xy, _9710.zw);
                            _40309 = float2((_40309.x * (-0.7373688220977783203125)) - (_40309.y * 0.675490319728851318359375), (_40309.x * 0.675490319728851318359375) + (_40309.y * (-0.7373688220977783203125)));
                            _40307 += _9789;
                            _40306 += (_9789 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9799, _9661).xy, _9661));
                            _40305++;
                            continue;
                        }
                        _40308 = _40306 / _40307;
                        break;
                    }
                    float _40304;
                    do
                    {
                        int _9875 = int(_458._m22.z);
                        if (_9875 <= 0)
                        {
                            _40304 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_9684, _9710.xy, _9710.zw), _9661).xy, _9661);
                            break;
                        }
                        float2 _9898 = (_9684 / _458._m22.xy) + float2(0.5);
                        float2 _9899 = floor(_9898);
                        float2 _9904 = _9898 - _9899;
                        float2 _9907 = _9899 - float2(0.5);
                        bool _9911 = _9875 == 1;
                        spvUnsafeArray<float2, 3> _9859;
                        spvUnsafeArray<float2, 3> _9860;
                        if (_9911)
                        {
                            float2 _9914 = _9904 * 2.0;
                            _9859[0] = float2(3.0) - _9914;
                            _9859[1] = float2(1.0) + _9914;
                            _9860[0] = ((float2(2.0) - _9904) / _9859[0]) - float2(1.0);
                            _9860[1] = (_9904 / _9859[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9941 = _9904 * 3.0;
                            _9859[0] = float2(4.0) - _9941;
                            _9859[1] = float2(7.0);
                            _9859[2] = float2(1.0) + _9941;
                            _9860[0] = ((float2(3.0) - (_9904 * 2.0)) / _9859[0]) - float2(2.0);
                            _9860[1] = (float2(3.0) + _9904) / _9859[1];
                            _9860[2] = (_9904 / _9859[2]) + float2(2.0);
                        }
                        int _43885 = _9911 ? 2 : 3;
                        int _40294;
                        float _40297;
                        _40297 = 0.0;
                        _40294 = 0;
                        float _40303;
                        for (; _40294 < _43885; _40297 = _40303, _40294++)
                        {
                            _40303 = _40297;
                            for (int _40300 = 0; _40300 < _43885; )
                            {
                                float2 _10003 = fast::clamp(_458._m22.xy * (_9907 + float2(_9860[_40300].x, _9860[_40294].y)), _9710.xy, _9710.zw);
                                _40303 += ((_9859[_40300].x * _9859[_40294].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10003, _9661).xy, _9661));
                                _40300++;
                                continue;
                            }
                        }
                        _40304 = _40297 * (_9911 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _40308 = _40304;
                    break;
                } while(false);
                _40310 = _40308;
                break;
            } while(false);
            float3 _40362;
            float _40365;
            if (_9423 > _458._m17[_40290])
            {
                float _9497 = (_9423 - _458._m17[_40290]) / (_458._m16[_40290] - _458._m17[_40290]);
                int _9499 = _40290 + 1;
                float3 _40363;
                float _40366;
                if (_9499 < _9415)
                {
                    float _40321;
                    do
                    {
                        if (_9559)
                        {
                            _40321 = _458._m22.z;
                            break;
                        }
                        _40321 = fast::max(_458._m25.w * (length(float3(_458._m14[_9499][0].x, _458._m14[_9499][1].x, _458._m14[_9499][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                        break;
                    } while(false);
                    float _40340;
                    do
                    {
                        float4 _10102 = _458._m14[_9499] * float4(in.m_4252 + (_7141 * (_458._m18[_9499] * (1.0 + (_40321 * _9461)))), 1.0);
                        float _10105 = _10102.x;
                        bool _10106 = _10105 < 0.0;
                        bool _10113;
                        if (!_10106)
                        {
                            _10113 = _10105 > 1.0;
                        }
                        else
                        {
                            _10113 = _10106;
                        }
                        bool _10120;
                        if (!_10113)
                        {
                            _10120 = _10102.y < 0.0;
                        }
                        else
                        {
                            _10120 = _10113;
                        }
                        bool _10127;
                        if (!_10120)
                        {
                            _10127 = _10102.y > 1.0;
                        }
                        else
                        {
                            _10127 = _10120;
                        }
                        if (_10127)
                        {
                            _40340 = 1.0;
                            break;
                        }
                        float2 _10140 = float2(float(_9499 & 1), float(_9499 >> 1)) * _458._m23.xy;
                        float _10147 = fast::min(_10102.z, 1.0) - _458._m19[_9499];
                        float2 _10170 = _10140 + (_10102.xy * _458._m23.xy);
                        float2 _10183 = _458._m22.xy * 0.5;
                        float4 _10196 = float4(_10140 + _10183, (_10140 + _458._m23.xy) - _10183);
                        float _40338;
                        do
                        {
                            int _10213 = int(_9558);
                            if (_10213 > 0)
                            {
                                float2 _10247 = _458._m22.xy * _40321;
                                float _10249 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10257 = 1.0 / float(_10213);
                                float _40336;
                                float _40337;
                                float2 _40339;
                                _40339 = float2(cos(_10249), sin(_10249));
                                _40337 = 0.0;
                                _40336 = 0.0;
                                for (int _40335 = 0; _40335 < _10213; )
                                {
                                    float _10268 = (float(_40335) + 0.5) * _10257;
                                    float _10275 = 1.0 - (0.5 * _10268);
                                    float2 _10285 = fast::clamp(_10170 + ((_40339 * sqrt(_10268)) * _10247), _10196.xy, _10196.zw);
                                    _40339 = float2((_40339.x * (-0.7373688220977783203125)) - (_40339.y * 0.675490319728851318359375), (_40339.x * 0.675490319728851318359375) + (_40339.y * (-0.7373688220977783203125)));
                                    _40337 += _10275;
                                    _40336 += (_10275 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10285, _10147).xy, _10147));
                                    _40335++;
                                    continue;
                                }
                                _40338 = _40336 / _40337;
                                break;
                            }
                            float _40334;
                            do
                            {
                                int _10361 = int(_458._m22.z);
                                if (_10361 <= 0)
                                {
                                    _40334 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_10170, _10196.xy, _10196.zw), _10147).xy, _10147);
                                    break;
                                }
                                float2 _10384 = (_10170 / _458._m22.xy) + float2(0.5);
                                float2 _10385 = floor(_10384);
                                float2 _10390 = _10384 - _10385;
                                float2 _10393 = _10385 - float2(0.5);
                                bool _10397 = _10361 == 1;
                                spvUnsafeArray<float2, 3> _10345;
                                spvUnsafeArray<float2, 3> _10346;
                                if (_10397)
                                {
                                    float2 _10400 = _10390 * 2.0;
                                    _10345[0] = float2(3.0) - _10400;
                                    _10345[1] = float2(1.0) + _10400;
                                    _10346[0] = ((float2(2.0) - _10390) / _10345[0]) - float2(1.0);
                                    _10346[1] = (_10390 / _10345[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10427 = _10390 * 3.0;
                                    _10345[0] = float2(4.0) - _10427;
                                    _10345[1] = float2(7.0);
                                    _10345[2] = float2(1.0) + _10427;
                                    _10346[0] = ((float2(3.0) - (_10390 * 2.0)) / _10345[0]) - float2(2.0);
                                    _10346[1] = (float2(3.0) + _10390) / _10345[1];
                                    _10346[2] = (_10390 / _10345[2]) + float2(2.0);
                                }
                                int _43887 = _10397 ? 2 : 3;
                                int _40324;
                                float _40327;
                                _40327 = 0.0;
                                _40324 = 0;
                                float _40333;
                                for (; _40324 < _43887; _40327 = _40333, _40324++)
                                {
                                    _40333 = _40327;
                                    for (int _40330 = 0; _40330 < _43887; )
                                    {
                                        float2 _10489 = fast::clamp(_458._m22.xy * (_10393 + float2(_10346[_40330].x, _10346[_40324].y)), _10196.xy, _10196.zw);
                                        _40333 += ((_10345[_40330].x * _10345[_40324].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10489, _10147).xy, _10147));
                                        _40330++;
                                        continue;
                                    }
                                }
                                _40334 = _40327 * (_10397 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _40338 = _40334;
                            break;
                        } while(false);
                        _40340 = _40338;
                        break;
                    } while(false);
                    _40366 = mix(_40310, _40340, _9497);
                    _40363 = mix(_1132[_40290], _1132[_9499], float3(_9497));
                }
                else
                {
                    _40366 = mix(_40310, 1.0, _9497);
                    _40363 = _1132[_40290];
                }
                _40365 = _40366;
                _40362 = _40363;
            }
            else
            {
                _40365 = _40310;
                _40362 = _1132[_40290];
            }
            _40368 = select(float3(1.0), _40362, bool3(_458._m22.w > 0.5));
            _40367 = _40365;
            break;
        } while(false);
        float _41242;
        if (_40367 > 0.0)
        {
            float _40448;
            do
            {
                float _10550 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_40399, _7123));
                if ((_458._m21.y < 0.5) || (_10550 <= 0.0))
                {
                    _40448 = 1.0;
                    break;
                }
                int _10561 = int(_458._m24.w);
                int2 _10564 = int2(gl_FragCoord.xy);
                float2 _10571 = float2(_10564) / float2(float(1 << _10561));
                int2 _10575 = _10564 >> int2(_10561);
                int _10578 = int(_458._m21.y);
                float _10589 = (0.004999999888241291046142578125 * _9423) + 0.001000000047497451305389404296875;
                float _10591 = 0.100000001490116119384765625 * _9423;
                float _40426;
                float _40427;
                float _40428;
                _40428 = 0.0;
                _40427 = 255.0;
                _40426 = 0.0;
                float _40434;
                float _40439;
                float _40443;
                float _43487;
                int _40425 = -1;
                float _40435 = _10591;
                for (; _40425 <= 1; _40428 = _40439, _40427 = _43487, _40426 = _40443, _40425++, _40435 = _40434)
                {
                    _40443 = _40426;
                    _40439 = _40428;
                    _40434 = _40435;
                    _43487 = _40427;
                    float _43488;
                    float _43496;
                    float _43498;
                    float _43499;
                    for (int _40430 = -1; _40430 <= 1; _40443 = _43499, _40439 = _43498, _40434 = _43496, _40430++, _43487 = _43488)
                    {
                        int2 _10606 = _10575 + int2(_40430, _40425);
                        int _10608 = _10606.x;
                        bool _10609 = _10608 < 0;
                        bool _10616;
                        if (!_10609)
                        {
                            _10616 = _10606.y < 0;
                        }
                        else
                        {
                            _10616 = _10609;
                        }
                        bool _10624;
                        if (!_10616)
                        {
                            _10624 = _10608 >= _10578;
                        }
                        else
                        {
                            _10624 = _10616;
                        }
                        if (_10624)
                        {
                            _43499 = _40443;
                            _43498 = _40439;
                            _43496 = _40434;
                            _43488 = _43487;
                            continue;
                        }
                        float2 _10633 = fast::max(float2(1.5) - abs(_10571 - float2(_10606)), float2(0.0));
                        float _10638 = _10633.x * _10633.y;
                        int _10645 = (_10606.y * _10578) + _10608;
                        float _10653 = abs(as_type<float>(_1653._m0[_10645] & 4294967040u) - _9423);
                        bool _10656 = _10653 < _40434;
                        float _43491;
                        if (_10656)
                        {
                            _43491 = float(_1653._m0[_10645] & 255u);
                        }
                        else
                        {
                            _43491 = _43487;
                        }
                        float _43890 = _10656 ? _10653 : _40434;
                        if ((_10638 <= 0.0) || (_10653 > _10589))
                        {
                            _43499 = _40443;
                            _43498 = _40439;
                            _43496 = _43890;
                            _43488 = _43491;
                            continue;
                        }
                        _43499 = _40443 + _10638;
                        _43498 = _40439 + (_10638 * float(_1653._m0[_10645] & 255u));
                        _43496 = _43890;
                        _43488 = _43491;
                    }
                }
                float _40429;
                if (_40426 > 0.0)
                {
                    _40429 = _40428 / (255.0 * _40426);
                }
                else
                {
                    _40429 = _40427 * 0.0039215688593685626983642578125;
                }
                _40448 = mix(1.0, _40429, _10550);
                break;
            } while(false);
            _41242 = _40367 * _40448;
        }
        else
        {
            _41242 = _40367;
        }
        _41241 = _41242;
        _41198 = _40469 * _40368;
    }
    else
    {
        _41241 = 1.0;
        _41198 = _40469;
    }
    float3 _7185 = _458._m5.xyz * _458._m4.w;
    float _40888;
    if (_3565._m6.w > 0.5)
    {
        _40888 = 1.0;
    }
    else
    {
        float4 _40887;
        if (_6800)
        {
            float4 _40781;
            if (_40132.x > 0.0)
            {
                _40781 = _6906.sample(_3222, _40151, gradient2d(_40170.xy, _40170.zw)) * _40132.x;
            }
            else
            {
                _40781 = float4(0.0);
            }
            float4 _40885;
            if (_40132.y > 0.0)
            {
                _40885 = _40781 + (_6906.sample(_3222, _40195, gradient2d(_40215.xy, _40215.zw)) * _40132.y);
            }
            else
            {
                _40885 = _40781;
            }
            float4 _40886;
            if (_40132.z > 0.0)
            {
                _40886 = _40885 + (_6906.sample(_3222, _40242, gradient2d(_40264.xy, _40264.zw)) * _40132.z);
            }
            else
            {
                _40886 = _40885;
            }
            _40887 = _40886;
        }
        else
        {
            _40887 = _6906.sample(_3222, _6796);
        }
        _40888 = 1.0 + (_3565._m4.w * (_40887.x - 1.0));
    }
    float _40995;
    if (_6900)
    {
        float4 _40927;
        if (_6800)
        {
            float4 _40913;
            if (_40132.x > 0.0)
            {
                _40913 = _7222.sample(_3222, _40151, gradient2d(_40170.xy, _40170.zw)) * _40132.x;
            }
            else
            {
                _40913 = float4(0.0);
            }
            float4 _40925;
            if (_40132.y > 0.0)
            {
                _40925 = _40913 + (_7222.sample(_3222, _40195, gradient2d(_40215.xy, _40215.zw)) * _40132.y);
            }
            else
            {
                _40925 = _40913;
            }
            float4 _40926;
            if (_40132.z > 0.0)
            {
                _40926 = _40925 + (_7222.sample(_3222, _40242, gradient2d(_40264.xy, _40264.zw)) * _40132.z);
            }
            else
            {
                _40926 = _40925;
            }
            _40927 = _40926;
        }
        else
        {
            _40927 = _7222.sample(_3222, _6796);
        }
        _40995 = (1.0 + (_3565._m4.w * (_40927.x - 1.0))) * _40941.w;
    }
    else
    {
        _40995 = _40888;
    }
    float _7241 = abs(in.m_3639.w);
    float _41256;
    if (_7241 > 0.0)
    {
        _41256 = _40995 * fast::min(_7241, 1.0);
    }
    else
    {
        _41256 = _40995;
    }
    float3 _42383;
    float3 _43015;
    if (!_7095)
    {
        float _7258 = dot(_40399, _7123);
        bool _7283 = _458._m29.x > 0.5;
        float3 _42358;
        if (_7283)
        {
            float _10885 = (_458._m29.z * _40399.x) - (_458._m29.w * _40399.z);
            float _10898 = (_458._m29.w * _40399.x) + (_458._m29.z * _40399.z);
            float _10916 = 1.09254801273345947265625 * _10885;
            spvUnsafeArray<float, 9> _37661 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40399.y, 0.48860299587249755859375 * _10898, 0.48860299587249755859375 * _10885, _10916 * _40399.y, (1.09254801273345947265625 * _40399.y) * _10898, 0.3153919875621795654296875 * (((3.0 * _10898) * _10898) - 1.0), _10916 * _10898, 0.546274006366729736328125 * ((_10885 * _10885) - (_40399.y * _40399.y)) });
            spvUnsafeArray<float, 9> _10830 = _37661;
            float3 _42357;
            _42357 = float3(0.0);
            for (int _42356 = 0; _42356 < 9; )
            {
                _42357 += (_3220.read(uint2((int2(496, 256) + int2(_42356, 0))), 0).xyz * _10830[_42356]);
                _42356++;
                continue;
            }
            _42358 = fast::max(_42357, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42358 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40399.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _7308 = (_41198 * ((_42358 * _41256) + ((_7185 * fast::max(_7258, 0.0)) * _41241))) + ((_7185 * ((powr(fast::max(dot(_40399, _7135), 0.0), _3565._m1.w) * _3565._m1.z) * step(0.0, _7258))) * _41241);
        float3 _42385;
        if (_458._m34.y > 0.5)
        {
            float3 _42369;
            if (_7283)
            {
                float _11031 = (_458._m29.z * _40399.x) - (_458._m29.w * _40399.z);
                float _11044 = (_458._m29.w * _40399.x) + (_458._m29.z * _40399.z);
                float _11062 = 1.09254801273345947265625 * _11031;
                spvUnsafeArray<float, 9> _37642 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40399.y, 0.48860299587249755859375 * _11044, 0.48860299587249755859375 * _11031, _11062 * _40399.y, (1.09254801273345947265625 * _40399.y) * _11044, 0.3153919875621795654296875 * (((3.0 * _11044) * _11044) - 1.0), _11062 * _11044, 0.546274006366729736328125 * ((_11031 * _11031) - (_40399.y * _40399.y)) });
                spvUnsafeArray<float, 9> _10976 = _37642;
                float3 _42368;
                _42368 = float3(0.0);
                for (int _42367 = 0; _42367 < 9; )
                {
                    _42368 += (_3220.read(uint2((int2(496, 256) + int2(_42367, 0))), 0).xyz * _10976[_42367]);
                    _42367++;
                    continue;
                }
                _42369 = fast::max(_42368, float3(0.0)) * _458._m29.y;
            }
            else
            {
                _42369 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40399.y * 0.5) + 0.5)) * _458._m8.w;
            }
            int _11239 = int(_458._m34.y);
            int _11242 = int(_458._m34.x);
            float3 _42375;
            _42375 = _42369;
            float3 _43647;
            for (int _42374 = 0; _42374 < _11239; _42375 = _43647, _42374++)
            {
                int _11254 = 8 * (_11242 + _42374);
                float4 _11463 = as_type<float4>(_1971._m0[_11254 + 3]);
                float4 _11507 = as_type<float4>(_1971._m0[_11254]);
                float4 _11513 = as_type<float4>(_1971._m0[_11254 + 1]);
                float4 _11519 = as_type<float4>(_1971._m0[_11254 + 2]);
                float3 _11481 = _11507.xyz;
                float _11485 = _11507.w;
                float3 _11488 = _11513.xyz;
                float _11492 = _11513.w;
                float3 _11495 = _11519.xyz;
                float _11499 = _11519.w;
                float3 _11501 = float3(dot(_11481, in.m_4252) + _11485, dot(_11488, in.m_4252) + _11492, dot(_11495, in.m_4252) + _11499);
                float3 _11263 = _11463.xyz;
                float _11265 = _11463.w;
                float _43480;
                do
                {
                    float3 _11531 = _11263 - abs(_11501);
                    float _11539 = fast::min(_11531.x, fast::min(_11531.y, _11531.z));
                    if (_11539 <= 0.0)
                    {
                        _43480 = 0.0;
                        break;
                    }
                    if (_11265 <= 0.0)
                    {
                        _43480 = 1.0;
                        break;
                    }
                    float _11551 = fast::min(_11539 / _11265, 1.0);
                    _43480 = (_11551 * _11551) * (3.0 - (2.0 * _11551));
                    break;
                } while(false);
                if (_43480 <= 0.0)
                {
                    _43647 = _42375;
                    continue;
                }
                float3 _11274 = as_type<float4>(_1971._m0[_11254 + 4]).xyz;
                float4 _11572 = as_type<float4>(_1971._m0[_11254 + 5]);
                int _11578 = int(((device uint*)&_1971._m0[_11254 + 6])[0u]);
                float _11588 = dot(_11481, _40399);
                float _11594 = dot(_11488, _40399);
                float _11600 = dot(_11495, _40399);
                float3 _11601 = float3(_11588, _11594, _11600);
                float3 _11294 = (in.m_4252 + (_40399 * _11572.x)) + (_7130 * _11572.y);
                float3 _11313 = fast::clamp((((float3(dot(_11481, _11294) + _11485, dot(_11488, _11294) + _11492, dot(_11495, _11294) + _11499) + _11263) / fast::max(_11263 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11274) - float3(0.5), float3(0.0), _11274 - float3(1.0));
                int3 _11315 = int3(_11274);
                int3 _11322 = min(int3(_11313), max((_11315 - int3(2)), int3(0)));
                float3 _11326 = _11313 - float3(_11322);
                float _11681 = 0.48860299587249755859375 * _11594;
                float _11684 = 0.48860299587249755859375 * _11600;
                float _11687 = 0.48860299587249755859375 * _11588;
                float _11692 = 1.09254801273345947265625 * _11588;
                float _11695 = _11692 * _11594;
                float _11701 = (1.09254801273345947265625 * _11594) * _11600;
                float _11709 = 0.3153919875621795654296875 * (((3.0 * _11600) * _11600) - 1.0);
                float _11715 = _11692 * _11600;
                float _11729 = 0.546274006366729736328125 * ((_11588 * _11588) - (_11594 * _11594));
                int3 _11748 = _11315 - int3(1);
                int3 _11749 = min(_11322, _11748);
                int _11754 = _11315.x;
                int _11758 = _11315.y;
                int _11766 = _11578 + ((_11749.x + (_11754 * (_11749.y + (_11758 * _11749.z)))) * 4);
                float3 _11769 = float3(1.0) - _11326;
                float3 _11787 = (((((float3(_11749) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _11797 = dot(_11787 * rsqrt(fast::max(dot(_11787, _11787), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                float _11800 = _11769.x;
                float _11802 = _11769.y;
                float _11803 = _11800 * _11802;
                float _11805 = _11769.z;
                int _11829 = _11766 + 3;
                float _11815 = ((_11803 * _11805) * ((0.25 * (_11797 * _11797)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_11829])[1u])).y > 0.5);
                int _11859 = _11766 + 1;
                int _11863 = _11766 + 2;
                float2 _11875 = float2(as_type<half2>(_1971._m0[_11766].y));
                float2 _11884 = float2(as_type<half2>(_1971._m0[_11859].x));
                float2 _11893 = float2(as_type<half2>(_1971._m0[_11859].w));
                float2 _11902 = float2(as_type<half2>(_1971._m0[_11863].z));
                float3 _11990 = (((((((float3(float2(as_type<half2>(_1971._m0[_11766].x)), _11875.x) * 0.2820949852466583251953125) + (float3(_11875.y, float2(as_type<half2>(_1971._m0[_11766].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_11766].w)), _11884.x) * _11684)) + (float3(_11884.y, float2(as_type<half2>(_1971._m0[_11859].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_11859].z)), _11893.x) * _11695)) + (float3(_11893.y, float2(as_type<half2>(_1971._m0[_11863].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_11863].y)), _11902.x) * _11709)) + (float3(_11902.y, float2(as_type<half2>(_1971._m0[_11863].w))) * _11715);
                int3 _12018 = min((_11322 + int3(1, 0, 0)), _11748);
                int _12035 = _11578 + ((_12018.x + (_11754 * (_12018.y + (_11758 * _12018.z)))) * 4);
                float3 _12056 = (((((float3(_12018) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _12066 = dot(_12056 * rsqrt(fast::max(dot(_12056, _12056), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                float _12072 = _11326.x * _11802;
                int _12098 = _12035 + 3;
                float _12084 = ((_12072 * _11805) * ((0.25 * (_12066 * _12066)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12098])[1u])).y > 0.5);
                int _12128 = _12035 + 1;
                int _12132 = _12035 + 2;
                float2 _12144 = float2(as_type<half2>(_1971._m0[_12035].y));
                float2 _12153 = float2(as_type<half2>(_1971._m0[_12128].x));
                float2 _12162 = float2(as_type<half2>(_1971._m0[_12128].w));
                float2 _12171 = float2(as_type<half2>(_1971._m0[_12132].z));
                float3 _12259 = (((((((float3(float2(as_type<half2>(_1971._m0[_12035].x)), _12144.x) * 0.2820949852466583251953125) + (float3(_12144.y, float2(as_type<half2>(_1971._m0[_12035].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_12035].w)), _12153.x) * _11684)) + (float3(_12153.y, float2(as_type<half2>(_1971._m0[_12128].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_12128].z)), _12162.x) * _11695)) + (float3(_12162.y, float2(as_type<half2>(_1971._m0[_12132].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_12132].y)), _12171.x) * _11709)) + (float3(_12171.y, float2(as_type<half2>(_1971._m0[_12132].w))) * _11715);
                int3 _12287 = min((_11322 + int3(0, 1, 0)), _11748);
                int _12304 = _11578 + ((_12287.x + (_11754 * (_12287.y + (_11758 * _12287.z)))) * 4);
                float3 _12325 = (((((float3(_12287) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _12335 = dot(_12325 * rsqrt(fast::max(dot(_12325, _12325), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                float _12341 = _11800 * _11326.y;
                int _12367 = _12304 + 3;
                float _12353 = ((_12341 * _11805) * ((0.25 * (_12335 * _12335)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12367])[1u])).y > 0.5);
                int _12397 = _12304 + 1;
                int _12401 = _12304 + 2;
                float2 _12413 = float2(as_type<half2>(_1971._m0[_12304].y));
                float2 _12422 = float2(as_type<half2>(_1971._m0[_12397].x));
                float2 _12431 = float2(as_type<half2>(_1971._m0[_12397].w));
                float2 _12440 = float2(as_type<half2>(_1971._m0[_12401].z));
                float3 _12528 = (((((((float3(float2(as_type<half2>(_1971._m0[_12304].x)), _12413.x) * 0.2820949852466583251953125) + (float3(_12413.y, float2(as_type<half2>(_1971._m0[_12304].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_12304].w)), _12422.x) * _11684)) + (float3(_12422.y, float2(as_type<half2>(_1971._m0[_12397].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_12397].z)), _12431.x) * _11695)) + (float3(_12431.y, float2(as_type<half2>(_1971._m0[_12401].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_12401].y)), _12440.x) * _11709)) + (float3(_12440.y, float2(as_type<half2>(_1971._m0[_12401].w))) * _11715);
                int3 _12556 = min((_11322 + int3(1, 1, 0)), _11748);
                int _12573 = _11578 + ((_12556.x + (_11754 * (_12556.y + (_11758 * _12556.z)))) * 4);
                float3 _12594 = (((((float3(_12556) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _12604 = dot(_12594 * rsqrt(fast::max(dot(_12594, _12594), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                float _12610 = _11326.x * _11326.y;
                int _12636 = _12573 + 3;
                float _12622 = ((_12610 * _11805) * ((0.25 * (_12604 * _12604)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12636])[1u])).y > 0.5);
                int _12666 = _12573 + 1;
                int _12670 = _12573 + 2;
                float2 _12682 = float2(as_type<half2>(_1971._m0[_12573].y));
                float2 _12691 = float2(as_type<half2>(_1971._m0[_12666].x));
                float2 _12700 = float2(as_type<half2>(_1971._m0[_12666].w));
                float2 _12709 = float2(as_type<half2>(_1971._m0[_12670].z));
                float3 _12797 = (((((((float3(float2(as_type<half2>(_1971._m0[_12573].x)), _12682.x) * 0.2820949852466583251953125) + (float3(_12682.y, float2(as_type<half2>(_1971._m0[_12573].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_12573].w)), _12691.x) * _11684)) + (float3(_12691.y, float2(as_type<half2>(_1971._m0[_12666].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_12666].z)), _12700.x) * _11695)) + (float3(_12700.y, float2(as_type<half2>(_1971._m0[_12670].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_12670].y)), _12709.x) * _11709)) + (float3(_12709.y, float2(as_type<half2>(_1971._m0[_12670].w))) * _11715);
                int3 _12825 = min((_11322 + int3(0, 0, 1)), _11748);
                int _12842 = _11578 + ((_12825.x + (_11754 * (_12825.y + (_11758 * _12825.z)))) * 4);
                float3 _12863 = (((((float3(_12825) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _12873 = dot(_12863 * rsqrt(fast::max(dot(_12863, _12863), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                int _12905 = _12842 + 3;
                float _12891 = ((_11803 * _11326.z) * ((0.25 * (_12873 * _12873)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12905])[1u])).y > 0.5);
                int _12935 = _12842 + 1;
                int _12939 = _12842 + 2;
                float2 _12951 = float2(as_type<half2>(_1971._m0[_12842].y));
                float2 _12960 = float2(as_type<half2>(_1971._m0[_12935].x));
                float2 _12969 = float2(as_type<half2>(_1971._m0[_12935].w));
                float2 _12978 = float2(as_type<half2>(_1971._m0[_12939].z));
                float3 _13066 = (((((((float3(float2(as_type<half2>(_1971._m0[_12842].x)), _12951.x) * 0.2820949852466583251953125) + (float3(_12951.y, float2(as_type<half2>(_1971._m0[_12842].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_12842].w)), _12960.x) * _11684)) + (float3(_12960.y, float2(as_type<half2>(_1971._m0[_12935].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_12935].z)), _12969.x) * _11695)) + (float3(_12969.y, float2(as_type<half2>(_1971._m0[_12939].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_12939].y)), _12978.x) * _11709)) + (float3(_12978.y, float2(as_type<half2>(_1971._m0[_12939].w))) * _11715);
                float4 _11393 = (((float4((_11990 + (float3(float2(as_type<half2>(_1971._m0[_11829].x)), float2(as_type<half2>(_1971._m0[_11829].y)).x) * _11729)) * _11815, _11815) + float4((_12259 + (float3(float2(as_type<half2>(_1971._m0[_12098].x)), float2(as_type<half2>(_1971._m0[_12098].y)).x) * _11729)) * _12084, _12084)) + float4((_12528 + (float3(float2(as_type<half2>(_1971._m0[_12367].x)), float2(as_type<half2>(_1971._m0[_12367].y)).x) * _11729)) * _12353, _12353)) + float4((_12797 + (float3(float2(as_type<half2>(_1971._m0[_12636].x)), float2(as_type<half2>(_1971._m0[_12636].y)).x) * _11729)) * _12622, _12622)) + float4((_13066 + (float3(float2(as_type<half2>(_1971._m0[_12905].x)), float2(as_type<half2>(_1971._m0[_12905].y)).x) * _11729)) * _12891, _12891);
                int3 _13094 = min((_11322 + int3(1, 0, 1)), _11748);
                int _13111 = _11578 + ((_13094.x + (_11754 * (_13094.y + (_11758 * _13094.z)))) * 4);
                float3 _13132 = (((((float3(_13094) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _13142 = dot(_13132 * rsqrt(fast::max(dot(_13132, _13132), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                int _13174 = _13111 + 3;
                float _13160 = ((_12072 * _11326.z) * ((0.25 * (_13142 * _13142)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13174])[1u])).y > 0.5);
                int _13204 = _13111 + 1;
                int _13208 = _13111 + 2;
                float2 _13220 = float2(as_type<half2>(_1971._m0[_13111].y));
                float2 _13229 = float2(as_type<half2>(_1971._m0[_13204].x));
                float2 _13238 = float2(as_type<half2>(_1971._m0[_13204].w));
                float2 _13247 = float2(as_type<half2>(_1971._m0[_13208].z));
                float3 _13335 = (((((((float3(float2(as_type<half2>(_1971._m0[_13111].x)), _13220.x) * 0.2820949852466583251953125) + (float3(_13220.y, float2(as_type<half2>(_1971._m0[_13111].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_13111].w)), _13229.x) * _11684)) + (float3(_13229.y, float2(as_type<half2>(_1971._m0[_13204].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_13204].z)), _13238.x) * _11695)) + (float3(_13238.y, float2(as_type<half2>(_1971._m0[_13208].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_13208].y)), _13247.x) * _11709)) + (float3(_13247.y, float2(as_type<half2>(_1971._m0[_13208].w))) * _11715);
                int3 _13363 = min((_11322 + int3(0, 1, 1)), _11748);
                int _13380 = _11578 + ((_13363.x + (_11754 * (_13363.y + (_11758 * _13363.z)))) * 4);
                float3 _13401 = (((((float3(_13363) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _13411 = dot(_13401 * rsqrt(fast::max(dot(_13401, _13401), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                int _13443 = _13380 + 3;
                float _13429 = ((_12341 * _11326.z) * ((0.25 * (_13411 * _13411)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13443])[1u])).y > 0.5);
                int _13473 = _13380 + 1;
                int _13477 = _13380 + 2;
                float2 _13489 = float2(as_type<half2>(_1971._m0[_13380].y));
                float2 _13498 = float2(as_type<half2>(_1971._m0[_13473].x));
                float2 _13507 = float2(as_type<half2>(_1971._m0[_13473].w));
                float2 _13516 = float2(as_type<half2>(_1971._m0[_13477].z));
                float3 _13604 = (((((((float3(float2(as_type<half2>(_1971._m0[_13380].x)), _13489.x) * 0.2820949852466583251953125) + (float3(_13489.y, float2(as_type<half2>(_1971._m0[_13380].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_13380].w)), _13498.x) * _11684)) + (float3(_13498.y, float2(as_type<half2>(_1971._m0[_13473].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_13473].z)), _13507.x) * _11695)) + (float3(_13507.y, float2(as_type<half2>(_1971._m0[_13477].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_13477].y)), _13516.x) * _11709)) + (float3(_13516.y, float2(as_type<half2>(_1971._m0[_13477].w))) * _11715);
                int3 _13632 = min((_11322 + int3(1)), _11748);
                int _13649 = _11578 + ((_13632.x + (_11754 * (_13632.y + (_11758 * _13632.z)))) * 4);
                float3 _13670 = (((((float3(_13632) + float3(0.5)) / _11274) * _11263) * 2.0) - _11263) - _11501;
                float _13680 = dot(_13670 * rsqrt(fast::max(dot(_13670, _13670), 1.0000000133514319600180897396058e-10)), _11601) + 1.0;
                int _13712 = _13649 + 3;
                float _13698 = ((_12610 * _11326.z) * ((0.25 * (_13680 * _13680)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13712])[1u])).y > 0.5);
                int _13742 = _13649 + 1;
                int _13746 = _13649 + 2;
                float2 _13758 = float2(as_type<half2>(_1971._m0[_13649].y));
                float2 _13767 = float2(as_type<half2>(_1971._m0[_13742].x));
                float2 _13776 = float2(as_type<half2>(_1971._m0[_13742].w));
                float2 _13785 = float2(as_type<half2>(_1971._m0[_13746].z));
                float3 _13873 = (((((((float3(float2(as_type<half2>(_1971._m0[_13649].x)), _13758.x) * 0.2820949852466583251953125) + (float3(_13758.y, float2(as_type<half2>(_1971._m0[_13649].z))) * _11681)) + (float3(float2(as_type<half2>(_1971._m0[_13649].w)), _13767.x) * _11684)) + (float3(_13767.y, float2(as_type<half2>(_1971._m0[_13742].y))) * _11687)) + (float3(float2(as_type<half2>(_1971._m0[_13742].z)), _13776.x) * _11695)) + (float3(_13776.y, float2(as_type<half2>(_1971._m0[_13746].x))) * _11701)) + (float3(float2(as_type<half2>(_1971._m0[_13746].y)), _13785.x) * _11709)) + (float3(_13785.y, float2(as_type<half2>(_1971._m0[_13746].w))) * _11715);
                float4 _11432 = ((_11393 + float4((_13335 + (float3(float2(as_type<half2>(_1971._m0[_13174].x)), float2(as_type<half2>(_1971._m0[_13174].y)).x) * _11729)) * _13160, _13160)) + float4((_13604 + (float3(float2(as_type<half2>(_1971._m0[_13443].x)), float2(as_type<half2>(_1971._m0[_13443].y)).x) * _11729)) * _13429, _13429)) + float4((_13873 + (float3(float2(as_type<half2>(_1971._m0[_13712].x)), float2(as_type<half2>(_1971._m0[_13712].y)).x) * _11729)) * _13698, _13698);
                float _11436 = _11432.w;
                float3 _43648;
                if (_11436 > 9.9999997473787516355514526367188e-06)
                {
                    _43648 = mix(_42375, (fast::max(_11432.xyz, float3(0.0)) / float3(_11436)) * _11572.z, float3(_43480));
                }
                else
                {
                    _43648 = _42375;
                }
                _43647 = _43648;
            }
            _42385 = _7308 + ((_41198 * (_42375 - _42369)) * _41256);
        }
        else
        {
            _42385 = _7308;
        }
        float3 _42384;
        if (_458._m13.w > 0.5)
        {
            float2 _13911 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
            uint _13939 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _13911.y) * _458._m13.x) + _13911.x);
            uint _13941 = _13939 >> uint(2);
            uint _13943 = _13939 & 3u;
            uint _13947 = _4380._m0[_13941][_13943] & 65535u;
            uint _13949 = _4380._m0[_13941][_13943] >> uint(16);
            float3 _42386;
            _42386 = _42385;
            float3 _7425;
            spvUnsafeArray<float2, 3> _14513;
            spvUnsafeArray<float2, 3> _14514;
            spvUnsafeArray<float2, 3> _14876;
            spvUnsafeArray<float2, 3> _14877;
            for (uint _42382 = _13947; _42382 < (_13947 + _13949); _42386 = _7425, _42382++)
            {
                uint _13955 = _42382 / 3u;
                uint _13968 = (_4401._m0[_13955 >> uint(2)][_13955 & 3u] >> ((_42382 - (_13955 * 3u)) * 10u)) & 1023u;
                float3 _13985 = _4245._m0[_13968].xyz - in.m_4252;
                float _13988 = dot(_13985, _13985);
                float _13992 = _13988 * _4245._m0[_13968].w;
                float _13997 = fast::clamp(1.0 - (_13992 * _13992), 0.0, 1.0);
                float3 _14002 = _13985 * rsqrt(fast::max(_13988, 9.9999999392252902907785028219223e-09));
                float _14020 = fast::clamp((dot(-_14002, _4287._m0[_13968].xyz) * _4279._m0[_13968].w) + _4287._m0[_13968].w, 0.0, 1.0);
                float3 _14033 = _4279._m0[_13968].xyz * ((((_13997 * _13997) * _14020) * _14020) / fast::max(_13988, 9.9999997473787516355514526367188e-05));
                float3 _43437;
                if (_7146)
                {
                    float _43374;
                    do
                    {
                        uint _14071 = uint(_458._m21.z);
                        if (_13968 < _14071)
                        {
                            float _14093 = _458._m26[_13968].z * fast::max((_458._m15[_13968] * float4(in.m_4252, 1.0)).w, 0.0);
                            float4 _14117 = _458._m15[_13968] * float4((in.m_4252 + (_7141 * (_14093 * _458._m25.x))) + (_14002 * (_14093 * _458._m25.y)), 1.0);
                            float _14119 = _14117.w;
                            if (_14119 <= 0.0)
                            {
                                _43374 = 1.0;
                                break;
                            }
                            float3 _14128 = _14117.xyz / float3(_14119);
                            float _14130 = _14128.x;
                            bool _14131 = _14130 < 0.0;
                            bool _14138;
                            if (!_14131)
                            {
                                _14138 = _14130 > 1.0;
                            }
                            else
                            {
                                _14138 = _14131;
                            }
                            bool _14145;
                            if (!_14138)
                            {
                                _14145 = _14128.y < 0.0;
                            }
                            else
                            {
                                _14145 = _14138;
                            }
                            bool _14152;
                            if (!_14145)
                            {
                                _14152 = _14128.y > 1.0;
                            }
                            else
                            {
                                _14152 = _14145;
                            }
                            bool _14159;
                            if (!_14152)
                            {
                                _14159 = _14128.z > 1.0;
                            }
                            else
                            {
                                _14159 = _14152;
                            }
                            if (_14159)
                            {
                                _43374 = 1.0;
                                break;
                            }
                            float _14165 = _14128.z;
                            float2 _14338 = _458._m26[_13968].xy + (_14128.xy * _458._m23.zw);
                            float2 _14351 = _458._m22.xy * 0.5;
                            float4 _14364 = float4(_458._m26[_13968].xy + _14351, (_458._m26[_13968].xy + _458._m23.zw) - _14351);
                            float _43372;
                            do
                            {
                                int _14381 = int(_458._m25.z);
                                if (_14381 > 0)
                                {
                                    float2 _14415 = _458._m22.xy * _458._m25.w;
                                    float _14417 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _14425 = 1.0 / float(_14381);
                                    float _43370;
                                    float _43371;
                                    float2 _43373;
                                    _43373 = float2(cos(_14417), sin(_14417));
                                    _43371 = 0.0;
                                    _43370 = 0.0;
                                    for (int _43369 = 0; _43369 < _14381; )
                                    {
                                        float _14436 = (float(_43369) + 0.5) * _14425;
                                        float2 _14440 = _43373 * sqrt(_14436);
                                        float _14443 = 1.0 - (0.5 * _14436);
                                        _43373 = float2((_43373.x * (-0.7373688220977783203125)) - (_43373.y * 0.675490319728851318359375), (_43373.x * 0.675490319728851318359375) + (_43373.y * (-0.7373688220977783203125)));
                                        _43371 += _14443;
                                        _43370 += (_14443 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14338 + (_14440 * _14415), _14364.xy, _14364.zw), _14165).xy, _14165));
                                        _43369++;
                                        continue;
                                    }
                                    _43372 = _43370 / _43371;
                                    break;
                                }
                                float _43368;
                                do
                                {
                                    int _14529 = int(_458._m22.z);
                                    if (_14529 <= 0)
                                    {
                                        float2 _14539 = fast::clamp(_14338, _14364.xy, _14364.zw);
                                        _43368 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_14539, _14165).xy, _14165);
                                        break;
                                    }
                                    float2 _14552 = (_14338 / _458._m22.xy) + float2(0.5);
                                    float2 _14553 = floor(_14552);
                                    float2 _14558 = _14552 - _14553;
                                    float2 _14561 = _14553 - float2(0.5);
                                    bool _14565 = _14529 == 1;
                                    if (_14565)
                                    {
                                        float2 _14568 = _14558 * 2.0;
                                        _14513[0] = float2(3.0) - _14568;
                                        _14513[1] = float2(1.0) + _14568;
                                        _14514[0] = ((float2(2.0) - _14558) / _14513[0]) - float2(1.0);
                                        _14514[1] = (_14558 / _14513[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14595 = _14558 * 3.0;
                                        _14513[0] = float2(4.0) - _14595;
                                        _14513[1] = float2(7.0);
                                        _14513[2] = float2(1.0) + _14595;
                                        _14514[0] = ((float2(3.0) - (_14558 * 2.0)) / _14513[0]) - float2(2.0);
                                        _14514[1] = (float2(3.0) + _14558) / _14513[1];
                                        _14514[2] = (_14558 / _14513[2]) + float2(2.0);
                                    }
                                    int _43892 = _14565 ? 2 : 3;
                                    int _43358;
                                    float _43361;
                                    _43361 = 0.0;
                                    _43358 = 0;
                                    float _43367;
                                    for (; _43358 < _43892; _43361 = _43367, _43358++)
                                    {
                                        _43367 = _43361;
                                        for (int _43364 = 0; _43364 < _43892; )
                                        {
                                            _43367 += ((_14513[_43364].x * _14513[_43358].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14561 + float2(_14514[_43364].x, _14514[_43358].y)), _14364.xy, _14364.zw), _14165).xy, _14165));
                                            _43364++;
                                            continue;
                                        }
                                    }
                                    _43368 = _43361 * (_14565 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _43372 = _43368;
                                break;
                            } while(false);
                            _43374 = _43372;
                            break;
                        }
                        uint _14177 = _13968 - _14071;
                        if (_14177 >= uint(_458._m21.w))
                        {
                            _43374 = 1.0;
                            break;
                        }
                        float _14198 = _458._m27[_14177].w * length(in.m_4252 - _458._m27[_14177].xyz);
                        float3 _14216 = ((in.m_4252 + (_7141 * (_14198 * _458._m25.x))) + (_14002 * (_14198 * _458._m25.y))) - _458._m27[_14177].xyz;
                        float3 _14218 = abs(_14216);
                        float _14220 = _14218.x;
                        float _14222 = _14218.y;
                        bool _14223 = _14220 >= _14222;
                        bool _14231;
                        if (_14223)
                        {
                            _14231 = _14220 >= _14218.z;
                        }
                        else
                        {
                            _14231 = _14223;
                        }
                        float _43338;
                        int _43340;
                        if (_14231)
                        {
                            _43340 = (_14216.x > 0.0) ? 0 : 1;
                            _43338 = _14220;
                        }
                        else
                        {
                            float _14243 = _14218.z;
                            bool _14244 = _14222 >= _14243;
                            int _43341;
                            if (_14244)
                            {
                                _43341 = (_14216.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _43341 = (_14216.z > 0.0) ? 4 : 5;
                            }
                            _43340 = _43341;
                            _43338 = _14244 ? _14222 : _14243;
                        }
                        if (_43338 <= 0.0)
                        {
                            _43374 = 1.0;
                            break;
                        }
                        float2 _14281 = float2(dot(_14216, _1449[_43340]), dot(_14216, _1458[_43340])) / float2(_43338 * _458._m24.z);
                        float _14288 = _458._m28[_14177].z + (_458._m28[_14177].w / _43338);
                        if (_14288 > 1.0)
                        {
                            _43374 = 1.0;
                            break;
                        }
                        float2 _14306 = _458._m28[_14177].xy + (float2(float(spvSMod(_43340, 3)), float(_43340 / 3)) * _458._m24.xy);
                        float2 _14701 = _14306 + (float2(0.5 + (0.5 * _14281.x), 0.5 - (0.5 * _14281.y)) * _458._m24.xy);
                        float2 _14714 = _458._m22.xy * 0.5;
                        float4 _14727 = float4(_14306 + _14714, (_14306 + _458._m24.xy) - _14714);
                        float _43356;
                        do
                        {
                            int _14744 = int(_458._m25.z);
                            if (_14744 > 0)
                            {
                                float2 _14778 = _458._m22.xy * _458._m25.w;
                                float _14780 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14788 = 1.0 / float(_14744);
                                float _43354;
                                float _43355;
                                float2 _43357;
                                _43357 = float2(cos(_14780), sin(_14780));
                                _43355 = 0.0;
                                _43354 = 0.0;
                                for (int _43353 = 0; _43353 < _14744; )
                                {
                                    float _14799 = (float(_43353) + 0.5) * _14788;
                                    float2 _14803 = _43357 * sqrt(_14799);
                                    float _14806 = 1.0 - (0.5 * _14799);
                                    _43357 = float2((_43357.x * (-0.7373688220977783203125)) - (_43357.y * 0.675490319728851318359375), (_43357.x * 0.675490319728851318359375) + (_43357.y * (-0.7373688220977783203125)));
                                    _43355 += _14806;
                                    _43354 += (_14806 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14701 + (_14803 * _14778), _14727.xy, _14727.zw), _14288).xy, _14288));
                                    _43353++;
                                    continue;
                                }
                                _43356 = _43354 / _43355;
                                break;
                            }
                            float _43352;
                            do
                            {
                                int _14892 = int(_458._m22.z);
                                if (_14892 <= 0)
                                {
                                    _43352 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14701, _14727.xy, _14727.zw), _14288).xy, _14288);
                                    break;
                                }
                                float2 _14915 = (_14701 / _458._m22.xy) + float2(0.5);
                                float2 _14916 = floor(_14915);
                                float2 _14921 = _14915 - _14916;
                                float2 _14924 = _14916 - float2(0.5);
                                bool _14928 = _14892 == 1;
                                if (_14928)
                                {
                                    float2 _14931 = _14921 * 2.0;
                                    _14876[0] = float2(3.0) - _14931;
                                    _14876[1] = float2(1.0) + _14931;
                                    _14877[0] = ((float2(2.0) - _14921) / _14876[0]) - float2(1.0);
                                    _14877[1] = (_14921 / _14876[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14958 = _14921 * 3.0;
                                    _14876[0] = float2(4.0) - _14958;
                                    _14876[1] = float2(7.0);
                                    _14876[2] = float2(1.0) + _14958;
                                    _14877[0] = ((float2(3.0) - (_14921 * 2.0)) / _14876[0]) - float2(2.0);
                                    _14877[1] = (float2(3.0) + _14921) / _14876[1];
                                    _14877[2] = (_14921 / _14876[2]) + float2(2.0);
                                }
                                int _43895 = _14928 ? 2 : 3;
                                int _43342;
                                float _43345;
                                _43345 = 0.0;
                                _43342 = 0;
                                float _43351;
                                for (; _43342 < _43895; _43345 = _43351, _43342++)
                                {
                                    _43351 = _43345;
                                    for (int _43348 = 0; _43348 < _43895; )
                                    {
                                        _43351 += ((_14876[_43348].x * _14876[_43342].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14924 + float2(_14877[_43348].x, _14877[_43342].y)), _14727.xy, _14727.zw), _14288).xy, _14288));
                                        _43348++;
                                        continue;
                                    }
                                }
                                _43352 = _43345 * (_14928 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _43356 = _43352;
                            break;
                        } while(false);
                        _43374 = _43356;
                        break;
                    } while(false);
                    _43437 = _14033 * _43374;
                }
                else
                {
                    _43437 = _14033;
                }
                float _7396 = dot(_40399, _14002);
                _7425 = _42386 + (((_41198 * fast::max(_7396, 0.0)) * _43437) + (_43437 * ((powr(fast::max(dot(_40399, fast::normalize(_14002 + _7130)), 0.0), _3565._m1.w) * _3565._m1.z) * step(0.0, _7396))));
            }
            _42384 = _42386;
        }
        else
        {
            _42384 = _42385;
        }
        _43015 = float3(0.0);
        _42383 = _42384;
    }
    else
    {
        float4 _41041;
        if (_6800)
        {
            float4 _41025;
            if (_40132.x > 0.0)
            {
                _41025 = _7222.sample(_3222, _40151, gradient2d(_40170.xy, _40170.zw)) * _40132.x;
            }
            else
            {
                _41025 = float4(0.0);
            }
            float4 _41039;
            if (_40132.y > 0.0)
            {
                _41039 = _41025 + (_7222.sample(_3222, _40195, gradient2d(_40215.xy, _40215.zw)) * _40132.y);
            }
            else
            {
                _41039 = _41025;
            }
            float4 _41040;
            if (_40132.z > 0.0)
            {
                _41040 = _41039 + (_7222.sample(_3222, _40242, gradient2d(_40264.xy, _40264.zw)) * _40132.z);
            }
            else
            {
                _41040 = _41039;
            }
            _41041 = _41040;
        }
        else
        {
            _41041 = _7222.sample(_3222, _6796);
        }
        float _7452 = fast::clamp((_3565._m4.x * _41041.z) * in.m_7448.y, 0.0, 1.0);
        float _7462 = fast::clamp((_3565._m4.y * _41041.y) * in.m_7448.x, 0.04500000178813934326171875, 1.0);
        float _41257;
        float _41258;
        if (_41058 > 0.0)
        {
            _41258 = mix(_7452, _41132.y, _41058);
            _41257 = mix(_7462, fast::max(_41132.x, 0.04500000178813934326171875), _41058);
        }
        else
        {
            _41258 = _7452;
            _41257 = _7462;
        }
        float3 _42387;
        float3 _43024;
        if (_4495._m1.z > 0.5)
        {
            float2 _15222 = (in.m_6220 - float2(0.5)) * 2.0;
            float _15224 = length(_15222);
            bool _15230 = _15224 > 1.0;
            float2 _42023;
            if (_15230)
            {
                _42023 = _15222 / float2(_15224);
            }
            else
            {
                _42023 = _15222;
            }
            float3 _15729;
            float3 _42024;
            do
            {
                float _15689 = asin(fast::min(length(_42023), 1.0));
                float _15692 = asin(fast::clamp(_4495._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15696 = fast::min(_15689 / _15692, 1.0);
                float _15700 = 1.0 - (_15696 * _15696);
                float _15712 = precise::atan2(_42023.y, _42023.x + 9.999999717180685365747194737196e-10);
                float _15714 = sin(_15689);
                float _15716 = cos(_15712);
                float _15721 = sin(_15712);
                float _15724 = cos(_15689);
                float3 _15725 = float3(_15714 * _15716, _15714 * _15721, _15724);
                float _15728 = 1.0 + ((0.07999999821186065673828125 * _15700) * _15700);
                _15729 = _15725 * _15728;
                if (_15689 >= _15692)
                {
                    _42024 = _15725;
                    break;
                }
                _42024 = fast::normalize(_15725 + ((float3(_15724 * _15716, _15724 * _15721, -_15714) * (((0.319999992847442626953125 * _15696) * _15700) / _15692)) / float3(_15728)));
                break;
            } while(false);
            float3 _42025;
            if (_15230)
            {
                _42025 = float3(_42024.xy, -_42024.z);
            }
            else
            {
                _42025 = _42024;
            }
            float3 _42028;
            float3 _42029;
            float3 _42030;
            if (dot(in.m_3639.xyz, in.m_3639.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _15266 = fast::normalize(cross(_7141, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _42030 = _7141;
                _42029 = _15266;
                _42028 = cross(_15266, _7141);
            }
            else
            {
                float3 _15272 = fast::normalize(in.m_3639.xyz);
                float3 _15278 = _7141 - (_15272 * _42025.x);
                float _15280 = length(_15278);
                float2 _15288 = _42025.yz / float2(fast::max(length(_42025.yz), 9.9999999747524270787835121154785e-07));
                float3 _42026;
                if (_15280 > 9.9999999747524270787835121154785e-07)
                {
                    _42026 = _15278 / float3(_15280);
                }
                else
                {
                    _42026 = _7141;
                }
                float3 _15302 = cross(_15272, _42026);
                float _15304 = _15288.x;
                float _15308 = _15288.y;
                _42030 = (_42026 * _15308) + (_15302 * _15304);
                _42029 = (_42026 * _15304) - (_15302 * _15308);
                _42028 = _15272;
            }
            float _15334 = 1.08000004291534423828125 - _4495._m6.z;
            bool _15336 = _15224 < 1.0;
            bool _15343;
            if (_15336)
            {
                _15343 = _15729.z > _15334;
            }
            else
            {
                _15343 = _15336;
            }
            float3 _42035;
            float _42039;
            float _42041;
            if (_15343)
            {
                float3 _15348 = refract(-float3(dot(_7130, _42028), dot(_7130, _42029), dot(_7130, _42030)), _42025, 0.7485029697418212890625);
                float _15351 = _15348.z;
                float2 _42034;
                if (_15351 < (-0.001000000047497451305389404296875))
                {
                    _42034 = _15729.xy + (_15348.xy * ((_15334 - _15729.z) / _15351));
                }
                else
                {
                    _42034 = _15222;
                }
                float _15373 = length(_42034);
                float _15374 = smoothstep(_4495._m4.w - 0.0350000001490116119384765625, _4495._m4.w + 0.014999999664723873138427734375, _15373);
                float _15786 = _15373 / _4495._m4.w;
                float _15792 = precise::atan2(_42034.y, _42034.x + 9.999999717180685365747194737196e-10);
                float2 _15797 = float2(cos(_15792), sin(_15792));
                float3 _15804 = float3(_15797 * 26.0, _15786 * 2.2000000476837158203125);
                float3 _15889 = floor(_15804);
                float3 _15892 = _15804 - _15889;
                float3 _15900 = (_15892 * _15892) * (float3(3.0) - (_15892 * 2.0));
                uint3 _15967 = uint3(int3(_15889));
                uint _15980 = (((_15967.x * 1597334677u) ^ (_15967.y * 3812015801u)) ^ (_15967.z * 2798796415u)) * 1597334677u;
                uint3 _15995 = uint3(int3(_15889 + float3(1.0, 0.0, 0.0)));
                uint _16008 = (((_15995.x * 1597334677u) ^ (_15995.y * 3812015801u)) ^ (_15995.z * 2798796415u)) * 1597334677u;
                float _15909 = _15900.x;
                uint3 _16023 = uint3(int3(_15889 + float3(0.0, 1.0, 0.0)));
                uint _16036 = (((_16023.x * 1597334677u) ^ (_16023.y * 3812015801u)) ^ (_16023.z * 2798796415u)) * 1597334677u;
                uint3 _16051 = uint3(int3(_15889 + float3(1.0, 1.0, 0.0)));
                uint _16064 = (((_16051.x * 1597334677u) ^ (_16051.y * 3812015801u)) ^ (_16051.z * 2798796415u)) * 1597334677u;
                float _15925 = _15900.y;
                uint3 _16079 = uint3(int3(_15889 + float3(0.0, 0.0, 1.0)));
                uint _16092 = (((_16079.x * 1597334677u) ^ (_16079.y * 3812015801u)) ^ (_16079.z * 2798796415u)) * 1597334677u;
                uint3 _16107 = uint3(int3(_15889 + float3(1.0, 0.0, 1.0)));
                uint _16120 = (((_16107.x * 1597334677u) ^ (_16107.y * 3812015801u)) ^ (_16107.z * 2798796415u)) * 1597334677u;
                uint3 _16135 = uint3(int3(_15889 + float3(0.0, 1.0, 1.0)));
                uint _16148 = (((_16135.x * 1597334677u) ^ (_16135.y * 3812015801u)) ^ (_16135.z * 2798796415u)) * 1597334677u;
                uint3 _16163 = uint3(int3(_15889 + float3(1.0)));
                uint _16176 = (((_16163.x * 1597334677u) ^ (_16163.y * 3812015801u)) ^ (_16163.z * 2798796415u)) * 1597334677u;
                float3 _15814 = float3(_15797 * 61.0, (_15786 * 4.0) + 7.0);
                float3 _16202 = floor(_15814);
                float3 _16205 = _15814 - _16202;
                float3 _16213 = (_16205 * _16205) * (float3(3.0) - (_16205 * 2.0));
                uint3 _16280 = uint3(int3(_16202));
                uint _16293 = (((_16280.x * 1597334677u) ^ (_16280.y * 3812015801u)) ^ (_16280.z * 2798796415u)) * 1597334677u;
                uint3 _16308 = uint3(int3(_16202 + float3(1.0, 0.0, 0.0)));
                uint _16321 = (((_16308.x * 1597334677u) ^ (_16308.y * 3812015801u)) ^ (_16308.z * 2798796415u)) * 1597334677u;
                float _16222 = _16213.x;
                uint3 _16336 = uint3(int3(_16202 + float3(0.0, 1.0, 0.0)));
                uint _16349 = (((_16336.x * 1597334677u) ^ (_16336.y * 3812015801u)) ^ (_16336.z * 2798796415u)) * 1597334677u;
                uint3 _16364 = uint3(int3(_16202 + float3(1.0, 1.0, 0.0)));
                uint _16377 = (((_16364.x * 1597334677u) ^ (_16364.y * 3812015801u)) ^ (_16364.z * 2798796415u)) * 1597334677u;
                float _16238 = _16213.y;
                uint3 _16392 = uint3(int3(_16202 + float3(0.0, 0.0, 1.0)));
                uint _16405 = (((_16392.x * 1597334677u) ^ (_16392.y * 3812015801u)) ^ (_16392.z * 2798796415u)) * 1597334677u;
                uint3 _16420 = uint3(int3(_16202 + float3(1.0, 0.0, 1.0)));
                uint _16433 = (((_16420.x * 1597334677u) ^ (_16420.y * 3812015801u)) ^ (_16420.z * 2798796415u)) * 1597334677u;
                uint3 _16448 = uint3(int3(_16202 + float3(0.0, 1.0, 1.0)));
                uint _16461 = (((_16448.x * 1597334677u) ^ (_16448.y * 3812015801u)) ^ (_16448.z * 2798796415u)) * 1597334677u;
                uint3 _16476 = uint3(int3(_16202 + float3(1.0)));
                uint _16489 = (((_16476.x * 1597334677u) ^ (_16476.y * 3812015801u)) ^ (_16476.z * 2798796415u)) * 1597334677u;
                float3 _15825 = float3(_15797 * 9.0, (_15786 * 7.0) + 3.0);
                float3 _16515 = floor(_15825);
                float3 _16518 = _15825 - _16515;
                float3 _16526 = (_16518 * _16518) * (float3(3.0) - (_16518 * 2.0));
                uint3 _16593 = uint3(int3(_16515));
                uint _16606 = (((_16593.x * 1597334677u) ^ (_16593.y * 3812015801u)) ^ (_16593.z * 2798796415u)) * 1597334677u;
                uint3 _16621 = uint3(int3(_16515 + float3(1.0, 0.0, 0.0)));
                uint _16634 = (((_16621.x * 1597334677u) ^ (_16621.y * 3812015801u)) ^ (_16621.z * 2798796415u)) * 1597334677u;
                float _16535 = _16526.x;
                uint3 _16649 = uint3(int3(_16515 + float3(0.0, 1.0, 0.0)));
                uint _16662 = (((_16649.x * 1597334677u) ^ (_16649.y * 3812015801u)) ^ (_16649.z * 2798796415u)) * 1597334677u;
                uint3 _16677 = uint3(int3(_16515 + float3(1.0, 1.0, 0.0)));
                uint _16690 = (((_16677.x * 1597334677u) ^ (_16677.y * 3812015801u)) ^ (_16677.z * 2798796415u)) * 1597334677u;
                float _16551 = _16526.y;
                uint3 _16705 = uint3(int3(_16515 + float3(0.0, 0.0, 1.0)));
                uint _16718 = (((_16705.x * 1597334677u) ^ (_16705.y * 3812015801u)) ^ (_16705.z * 2798796415u)) * 1597334677u;
                uint3 _16733 = uint3(int3(_16515 + float3(1.0, 0.0, 1.0)));
                uint _16746 = (((_16733.x * 1597334677u) ^ (_16733.y * 3812015801u)) ^ (_16733.z * 2798796415u)) * 1597334677u;
                uint3 _16761 = uint3(int3(_16515 + float3(0.0, 1.0, 1.0)));
                uint _16774 = (((_16761.x * 1597334677u) ^ (_16761.y * 3812015801u)) ^ (_16761.z * 2798796415u)) * 1597334677u;
                uint3 _16789 = uint3(int3(_16515 + float3(1.0)));
                uint _16802 = (((_16789.x * 1597334677u) ^ (_16789.y * 3812015801u)) ^ (_16789.z * 2798796415u)) * 1597334677u;
                float _15829 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15980 ^ (_15980 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16008 ^ (_16008 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15909), mix(float((_16036 ^ (_16036 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16064 ^ (_16064 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15909), _15925), mix(mix(float((_16092 ^ (_16092 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16120 ^ (_16120 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15909), mix(float((_16148 ^ (_16148 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16176 ^ (_16176 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15909), _15925), _15900.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_16293 ^ (_16293 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16321 ^ (_16321 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16222), mix(float((_16349 ^ (_16349 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16377 ^ (_16377 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16222), _16238), mix(mix(float((_16405 ^ (_16405 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16433 ^ (_16433 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16222), mix(float((_16461 ^ (_16461 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16489 ^ (_16489 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16222), _16238), _16213.z) * 0.3499999940395355224609375));
                float3 _15852 = mix((_4495._m4.xyz * (0.449999988079071044921875 + _15829)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16606 ^ (_16606 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16634 ^ (_16634 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16535), mix(float((_16662 ^ (_16662 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16690 ^ (_16690 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16535), _16551), mix(mix(float((_16718 ^ (_16718 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16746 ^ (_16746 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16535), mix(float((_16774 ^ (_16774 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16802 ^ (_16802 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16535), _16551), _16526.z))), (_4495._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15786 - (_4495._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16832 = _15222 / float2(fast::max(_15224, 9.9999997473787516355514526367188e-05));
                float3 _16840 = float3(_16832 * 6.0, (_15224 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16901 = floor(_16840);
                float3 _16904 = _16840 - _16901;
                float3 _16912 = (_16904 * _16904) * (float3(3.0) - (_16904 * 2.0));
                uint3 _16979 = uint3(int3(_16901));
                uint _16992 = (((_16979.x * 1597334677u) ^ (_16979.y * 3812015801u)) ^ (_16979.z * 2798796415u)) * 1597334677u;
                uint3 _17007 = uint3(int3(_16901 + float3(1.0, 0.0, 0.0)));
                uint _17020 = (((_17007.x * 1597334677u) ^ (_17007.y * 3812015801u)) ^ (_17007.z * 2798796415u)) * 1597334677u;
                float _16921 = _16912.x;
                uint3 _17035 = uint3(int3(_16901 + float3(0.0, 1.0, 0.0)));
                uint _17048 = (((_17035.x * 1597334677u) ^ (_17035.y * 3812015801u)) ^ (_17035.z * 2798796415u)) * 1597334677u;
                uint3 _17063 = uint3(int3(_16901 + float3(1.0, 1.0, 0.0)));
                uint _17076 = (((_17063.x * 1597334677u) ^ (_17063.y * 3812015801u)) ^ (_17063.z * 2798796415u)) * 1597334677u;
                float _16937 = _16912.y;
                uint3 _17091 = uint3(int3(_16901 + float3(0.0, 0.0, 1.0)));
                uint _17104 = (((_17091.x * 1597334677u) ^ (_17091.y * 3812015801u)) ^ (_17091.z * 2798796415u)) * 1597334677u;
                uint3 _17119 = uint3(int3(_16901 + float3(1.0, 0.0, 1.0)));
                uint _17132 = (((_17119.x * 1597334677u) ^ (_17119.y * 3812015801u)) ^ (_17119.z * 2798796415u)) * 1597334677u;
                uint3 _17147 = uint3(int3(_16901 + float3(0.0, 1.0, 1.0)));
                uint _17160 = (((_17147.x * 1597334677u) ^ (_17147.y * 3812015801u)) ^ (_17147.z * 2798796415u)) * 1597334677u;
                uint3 _17175 = uint3(int3(_16901 + float3(1.0)));
                uint _17188 = (((_17175.x * 1597334677u) ^ (_17175.y * 3812015801u)) ^ (_17175.z * 2798796415u)) * 1597334677u;
                float3 _16849 = float3(_16832 * 15.0, (_15224 * 5.0) + 9.30000019073486328125);
                float3 _17214 = floor(_16849);
                float3 _17217 = _16849 - _17214;
                float3 _17225 = (_17217 * _17217) * (float3(3.0) - (_17217 * 2.0));
                uint3 _17292 = uint3(int3(_17214));
                uint _17305 = (((_17292.x * 1597334677u) ^ (_17292.y * 3812015801u)) ^ (_17292.z * 2798796415u)) * 1597334677u;
                uint3 _17320 = uint3(int3(_17214 + float3(1.0, 0.0, 0.0)));
                uint _17333 = (((_17320.x * 1597334677u) ^ (_17320.y * 3812015801u)) ^ (_17320.z * 2798796415u)) * 1597334677u;
                float _17234 = _17225.x;
                uint3 _17348 = uint3(int3(_17214 + float3(0.0, 1.0, 0.0)));
                uint _17361 = (((_17348.x * 1597334677u) ^ (_17348.y * 3812015801u)) ^ (_17348.z * 2798796415u)) * 1597334677u;
                uint3 _17376 = uint3(int3(_17214 + float3(1.0, 1.0, 0.0)));
                uint _17389 = (((_17376.x * 1597334677u) ^ (_17376.y * 3812015801u)) ^ (_17376.z * 2798796415u)) * 1597334677u;
                float _17250 = _17225.y;
                uint3 _17404 = uint3(int3(_17214 + float3(0.0, 0.0, 1.0)));
                uint _17417 = (((_17404.x * 1597334677u) ^ (_17404.y * 3812015801u)) ^ (_17404.z * 2798796415u)) * 1597334677u;
                uint3 _17432 = uint3(int3(_17214 + float3(1.0, 0.0, 1.0)));
                uint _17445 = (((_17432.x * 1597334677u) ^ (_17432.y * 3812015801u)) ^ (_17432.z * 2798796415u)) * 1597334677u;
                uint3 _17460 = uint3(int3(_17214 + float3(0.0, 1.0, 1.0)));
                uint _17473 = (((_17460.x * 1597334677u) ^ (_17460.y * 3812015801u)) ^ (_17460.z * 2798796415u)) * 1597334677u;
                uint3 _17488 = uint3(int3(_17214 + float3(1.0)));
                uint _17501 = (((_17488.x * 1597334677u) ^ (_17488.y * 3812015801u)) ^ (_17488.z * 2798796415u)) * 1597334677u;
                float _16866 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17305 ^ (_17305 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17333 ^ (_17333 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17234), mix(float((_17361 ^ (_17361 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17389 ^ (_17389 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17234), _17250), mix(mix(float((_17417 ^ (_17417 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17445 ^ (_17445 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17234), mix(float((_17473 ^ (_17473 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17501 ^ (_17501 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17234), _17250), _17225.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15224);
                float _16875 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16992 ^ (_16992 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17020 ^ (_17020 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16921), mix(float((_17048 ^ (_17048 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17076 ^ (_17076 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16921), _16937), mix(mix(float((_17104 ^ (_17104 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17132 ^ (_17132 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16921), mix(float((_17160 ^ (_17160 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17188 ^ (_17188 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16921), _16937), _16912.z)) - 1.0), 24.0) + _16866) * smoothstep(_4495._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15224);
                _42041 = _15374;
                _42039 = 1.0 - _15374;
                _42035 = mix(mix(float3(0.0040000001899898052215576171875), _15852 * (1.0 - ((_4495._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15786))), float3(smoothstep(_4495._m5.w - 0.02500000037252902984619140625, _4495._m5.w + 0.02500000037252902984619140625, _15786))), mix(_4495._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15224))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16875 * _4495._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4495._m6.x)), float3(_15374));
            }
            else
            {
                float2 _17531 = _15222 / float2(fast::max(_15224, 9.9999997473787516355514526367188e-05));
                float3 _17539 = float3(_17531 * 6.0, (_15224 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17600 = floor(_17539);
                float3 _17603 = _17539 - _17600;
                float3 _17611 = (_17603 * _17603) * (float3(3.0) - (_17603 * 2.0));
                uint3 _17678 = uint3(int3(_17600));
                uint _17691 = (((_17678.x * 1597334677u) ^ (_17678.y * 3812015801u)) ^ (_17678.z * 2798796415u)) * 1597334677u;
                uint3 _17706 = uint3(int3(_17600 + float3(1.0, 0.0, 0.0)));
                uint _17719 = (((_17706.x * 1597334677u) ^ (_17706.y * 3812015801u)) ^ (_17706.z * 2798796415u)) * 1597334677u;
                float _17620 = _17611.x;
                uint3 _17734 = uint3(int3(_17600 + float3(0.0, 1.0, 0.0)));
                uint _17747 = (((_17734.x * 1597334677u) ^ (_17734.y * 3812015801u)) ^ (_17734.z * 2798796415u)) * 1597334677u;
                uint3 _17762 = uint3(int3(_17600 + float3(1.0, 1.0, 0.0)));
                uint _17775 = (((_17762.x * 1597334677u) ^ (_17762.y * 3812015801u)) ^ (_17762.z * 2798796415u)) * 1597334677u;
                float _17636 = _17611.y;
                uint3 _17790 = uint3(int3(_17600 + float3(0.0, 0.0, 1.0)));
                uint _17803 = (((_17790.x * 1597334677u) ^ (_17790.y * 3812015801u)) ^ (_17790.z * 2798796415u)) * 1597334677u;
                uint3 _17818 = uint3(int3(_17600 + float3(1.0, 0.0, 1.0)));
                uint _17831 = (((_17818.x * 1597334677u) ^ (_17818.y * 3812015801u)) ^ (_17818.z * 2798796415u)) * 1597334677u;
                uint3 _17846 = uint3(int3(_17600 + float3(0.0, 1.0, 1.0)));
                uint _17859 = (((_17846.x * 1597334677u) ^ (_17846.y * 3812015801u)) ^ (_17846.z * 2798796415u)) * 1597334677u;
                uint3 _17874 = uint3(int3(_17600 + float3(1.0)));
                uint _17887 = (((_17874.x * 1597334677u) ^ (_17874.y * 3812015801u)) ^ (_17874.z * 2798796415u)) * 1597334677u;
                float3 _17548 = float3(_17531 * 15.0, (_15224 * 5.0) + 9.30000019073486328125);
                float3 _17913 = floor(_17548);
                float3 _17916 = _17548 - _17913;
                float3 _17924 = (_17916 * _17916) * (float3(3.0) - (_17916 * 2.0));
                uint3 _17991 = uint3(int3(_17913));
                uint _18004 = (((_17991.x * 1597334677u) ^ (_17991.y * 3812015801u)) ^ (_17991.z * 2798796415u)) * 1597334677u;
                uint3 _18019 = uint3(int3(_17913 + float3(1.0, 0.0, 0.0)));
                uint _18032 = (((_18019.x * 1597334677u) ^ (_18019.y * 3812015801u)) ^ (_18019.z * 2798796415u)) * 1597334677u;
                float _17933 = _17924.x;
                uint3 _18047 = uint3(int3(_17913 + float3(0.0, 1.0, 0.0)));
                uint _18060 = (((_18047.x * 1597334677u) ^ (_18047.y * 3812015801u)) ^ (_18047.z * 2798796415u)) * 1597334677u;
                uint3 _18075 = uint3(int3(_17913 + float3(1.0, 1.0, 0.0)));
                uint _18088 = (((_18075.x * 1597334677u) ^ (_18075.y * 3812015801u)) ^ (_18075.z * 2798796415u)) * 1597334677u;
                float _17949 = _17924.y;
                uint3 _18103 = uint3(int3(_17913 + float3(0.0, 0.0, 1.0)));
                uint _18116 = (((_18103.x * 1597334677u) ^ (_18103.y * 3812015801u)) ^ (_18103.z * 2798796415u)) * 1597334677u;
                uint3 _18131 = uint3(int3(_17913 + float3(1.0, 0.0, 1.0)));
                uint _18144 = (((_18131.x * 1597334677u) ^ (_18131.y * 3812015801u)) ^ (_18131.z * 2798796415u)) * 1597334677u;
                uint3 _18159 = uint3(int3(_17913 + float3(0.0, 1.0, 1.0)));
                uint _18172 = (((_18159.x * 1597334677u) ^ (_18159.y * 3812015801u)) ^ (_18159.z * 2798796415u)) * 1597334677u;
                uint3 _18187 = uint3(int3(_17913 + float3(1.0)));
                uint _18200 = (((_18187.x * 1597334677u) ^ (_18187.y * 3812015801u)) ^ (_18187.z * 2798796415u)) * 1597334677u;
                float _17565 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_18004 ^ (_18004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18032 ^ (_18032 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17933), mix(float((_18060 ^ (_18060 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18088 ^ (_18088 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17933), _17949), mix(mix(float((_18116 ^ (_18116 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18144 ^ (_18144 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17933), mix(float((_18172 ^ (_18172 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18200 ^ (_18200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17933), _17949), _17924.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15224);
                float _17574 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17691 ^ (_17691 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17719 ^ (_17719 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17620), mix(float((_17747 ^ (_17747 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17775 ^ (_17775 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17620), _17636), mix(mix(float((_17803 ^ (_17803 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17831 ^ (_17831 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17620), mix(float((_17859 ^ (_17859 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17887 ^ (_17887 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17620), _17636), _17611.z)) - 1.0), 24.0) + _17565) * smoothstep(_4495._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15224);
                _42041 = 1.0;
                _42039 = 0.0;
                _42035 = mix(_4495._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15224))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17574 * _4495._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4495._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4495._m4.w, _4495._m4.w + 0.070000000298023223876953125, _15224))));
            }
            float _15434 = _15222.y;
            float _15449 = _15230 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_15222.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _15434)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_15434))));
            float _15451 = mix(1.0, _15449, 0.60000002384185791015625);
            float _15454 = dot(_7141, _7123);
            float3 _15488 = mix(_7141, _42030, float3(_42039));
            float3 _15492 = reflect(-_7130, _7141);
            bool _18225 = _458._m29.x > 0.5;
            float3 _42059;
            float3 _42069;
            if (_18225)
            {
                float _18312 = _15488.x;
                float _18317 = _15488.z;
                float _18319 = (_458._m29.z * _18312) - (_458._m29.w * _18317);
                float _18321 = _15488.y;
                float _18332 = (_458._m29.w * _18312) + (_458._m29.z * _18317);
                float _18350 = 1.09254801273345947265625 * _18319;
                spvUnsafeArray<float, 9> _37504 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _18321, 0.48860299587249755859375 * _18332, 0.48860299587249755859375 * _18319, _18350 * _18321, (1.09254801273345947265625 * _18321) * _18332, 0.3153919875621795654296875 * (((3.0 * _18332) * _18332) - 1.0), _18350 * _18332, 0.546274006366729736328125 * ((_18319 * _18319) - (_18321 * _18321)) });
                spvUnsafeArray<float, 9> _18264 = _37504;
                float3 _42044;
                _42044 = float3(0.0);
                for (int _42043 = 0; _42043 < 9; )
                {
                    _42044 += (_3220.read(uint2((int2(496, 256) + int2(_42043, 0))), 0).xyz * _18264[_42043]);
                    _42043++;
                    continue;
                }
                float _18445 = _15492.x;
                float _18450 = _15492.z;
                float2 _18482 = float2((precise::atan2((_458._m29.z * _18445) - (_458._m29.w * _18450), -((_458._m29.w * _18445) + (_458._m29.z * _18450))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15492.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18503 = (_18482 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18505 = floor(_18503);
                float2 _18508 = _18503 - _18505;
                int _18511 = int(_18505.x);
                int _18514 = int(_18505.y);
                int _42045;
                if (_18511 < 0)
                {
                    _42045 = _18511 + 512;
                }
                else
                {
                    _42045 = _18511;
                }
                int _42046;
                if (_42045 >= 512)
                {
                    _42046 = _42045 - 512;
                }
                else
                {
                    _42046 = _42045;
                }
                int _18534 = _42046 + 1;
                int _43896 = (_18534 == 512) ? 0 : _18534;
                int _18549 = min((_18514 + 1), 255);
                int _18551 = max(_18514, 0);
                float3 _18604 = float3(_18508.x);
                float2 _18636 = (_18482 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18638 = floor(_18636);
                float2 _18641 = _18636 - _18638;
                int _18644 = int(_18638.x);
                int _18647 = int(_18638.y);
                int _42052;
                if (_18644 < 0)
                {
                    _42052 = _18644 + 256;
                }
                else
                {
                    _42052 = _18644;
                }
                int _42053;
                if (_42052 >= 256)
                {
                    _42053 = _42052 - 256;
                }
                else
                {
                    _42053 = _42052;
                }
                int _18667 = _42053 + 1;
                int _43897 = (_18667 == 256) ? 0 : _18667;
                int _18682 = min((_18647 + 1), 127);
                int _18684 = max(_18647, 0);
                float3 _18737 = float3(_18641.x);
                _42069 = mix(mix(mix(_3220.read(uint2(int2(_42046, _18551)), 0).xyz, _3220.read(uint2(int2(_43896, _18551)), 0).xyz, _18604), mix(_3220.read(uint2(int2(_42046, _18549)), 0).xyz, _3220.read(uint2(int2(_43896, _18549)), 0).xyz, _18604), float3(_18508.y)), mix(mix(_3220.read(uint2((int2(0, 256) + int2(_42053, _18684))), 0).xyz, _3220.read(uint2((int2(0, 256) + int2(_43897, _18684))), 0).xyz, _18737), mix(_3220.read(uint2((int2(0, 256) + int2(_42053, _18682))), 0).xyz, _3220.read(uint2((int2(0, 256) + int2(_43897, _18682))), 0).xyz, _18737), float3(_18641.y)), float3(0.3499999940395355224609375)) * _458._m29.y;
                _42059 = fast::max(_42044, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _18765 = mix(_458._m9.xyz, _458._m8.xyz, float3((_15488.y * 0.5) + 0.5)) * _458._m8.w;
                _42069 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_15492.y * 0.5) + 0.5)) * _458._m8.w, _18765, float3(0.070000000298023223876953125));
                _42059 = _18765;
            }
            float3 _42160;
            if (_458._m34.y > 0.5)
            {
                int _18902 = int(_458._m34.y);
                int _18905 = int(_458._m34.x);
                float3 _42067;
                _42067 = _42059;
                float3 _43625;
                for (int _42066 = 0; _42066 < _18902; _42067 = _43625, _42066++)
                {
                    int _18917 = 8 * (_18905 + _42066);
                    float4 _19126 = as_type<float4>(_1971._m0[_18917 + 3]);
                    float4 _19170 = as_type<float4>(_1971._m0[_18917]);
                    float4 _19176 = as_type<float4>(_1971._m0[_18917 + 1]);
                    float4 _19182 = as_type<float4>(_1971._m0[_18917 + 2]);
                    float3 _19144 = _19170.xyz;
                    float _19148 = _19170.w;
                    float3 _19151 = _19176.xyz;
                    float _19155 = _19176.w;
                    float3 _19158 = _19182.xyz;
                    float _19162 = _19182.w;
                    float3 _19164 = float3(dot(_19144, in.m_4252) + _19148, dot(_19151, in.m_4252) + _19155, dot(_19158, in.m_4252) + _19162);
                    float3 _18926 = _19126.xyz;
                    float _18928 = _19126.w;
                    float _42351;
                    do
                    {
                        float3 _19194 = _18926 - abs(_19164);
                        float _19202 = fast::min(_19194.x, fast::min(_19194.y, _19194.z));
                        if (_19202 <= 0.0)
                        {
                            _42351 = 0.0;
                            break;
                        }
                        if (_18928 <= 0.0)
                        {
                            _42351 = 1.0;
                            break;
                        }
                        float _19214 = fast::min(_19202 / _18928, 1.0);
                        _42351 = (_19214 * _19214) * (3.0 - (2.0 * _19214));
                        break;
                    } while(false);
                    if (_42351 <= 0.0)
                    {
                        _43625 = _42067;
                        continue;
                    }
                    float3 _18937 = as_type<float4>(_1971._m0[_18917 + 4]).xyz;
                    float4 _19235 = as_type<float4>(_1971._m0[_18917 + 5]);
                    int _19241 = int(((device uint*)&_1971._m0[_18917 + 6])[0u]);
                    float _19251 = dot(_19144, _15488);
                    float _19257 = dot(_19151, _15488);
                    float _19263 = dot(_19158, _15488);
                    float3 _19264 = float3(_19251, _19257, _19263);
                    float3 _18957 = (in.m_4252 + (_15488 * _19235.x)) + (_7130 * _19235.y);
                    float3 _18976 = fast::clamp((((float3(dot(_19144, _18957) + _19148, dot(_19151, _18957) + _19155, dot(_19158, _18957) + _19162) + _18926) / fast::max(_18926 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18937) - float3(0.5), float3(0.0), _18937 - float3(1.0));
                    int3 _18978 = int3(_18937);
                    int3 _18985 = min(int3(_18976), max((_18978 - int3(2)), int3(0)));
                    float3 _18989 = _18976 - float3(_18985);
                    float _19344 = 0.48860299587249755859375 * _19257;
                    float _19347 = 0.48860299587249755859375 * _19263;
                    float _19350 = 0.48860299587249755859375 * _19251;
                    float _19355 = 1.09254801273345947265625 * _19251;
                    float _19358 = _19355 * _19257;
                    float _19364 = (1.09254801273345947265625 * _19257) * _19263;
                    float _19372 = 0.3153919875621795654296875 * (((3.0 * _19263) * _19263) - 1.0);
                    float _19378 = _19355 * _19263;
                    float _19392 = 0.546274006366729736328125 * ((_19251 * _19251) - (_19257 * _19257));
                    int3 _19411 = _18978 - int3(1);
                    int3 _19412 = min(_18985, _19411);
                    int _19417 = _18978.x;
                    int _19421 = _18978.y;
                    int _19429 = _19241 + ((_19412.x + (_19417 * (_19412.y + (_19421 * _19412.z)))) * 4);
                    float3 _19432 = float3(1.0) - _18989;
                    float3 _19450 = (((((float3(_19412) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _19460 = dot(_19450 * rsqrt(fast::max(dot(_19450, _19450), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    float _19463 = _19432.x;
                    float _19465 = _19432.y;
                    float _19466 = _19463 * _19465;
                    float _19468 = _19432.z;
                    int _19492 = _19429 + 3;
                    float _19478 = ((_19466 * _19468) * ((0.25 * (_19460 * _19460)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_19492])[1u])).y > 0.5);
                    int _19522 = _19429 + 1;
                    int _19526 = _19429 + 2;
                    float2 _19538 = float2(as_type<half2>(_1971._m0[_19429].y));
                    float2 _19547 = float2(as_type<half2>(_1971._m0[_19522].x));
                    float2 _19556 = float2(as_type<half2>(_1971._m0[_19522].w));
                    float2 _19565 = float2(as_type<half2>(_1971._m0[_19526].z));
                    float3 _19653 = (((((((float3(float2(as_type<half2>(_1971._m0[_19429].x)), _19538.x) * 0.2820949852466583251953125) + (float3(_19538.y, float2(as_type<half2>(_1971._m0[_19429].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_19429].w)), _19547.x) * _19347)) + (float3(_19547.y, float2(as_type<half2>(_1971._m0[_19522].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_19522].z)), _19556.x) * _19358)) + (float3(_19556.y, float2(as_type<half2>(_1971._m0[_19526].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_19526].y)), _19565.x) * _19372)) + (float3(_19565.y, float2(as_type<half2>(_1971._m0[_19526].w))) * _19378);
                    int3 _19681 = min((_18985 + int3(1, 0, 0)), _19411);
                    int _19698 = _19241 + ((_19681.x + (_19417 * (_19681.y + (_19421 * _19681.z)))) * 4);
                    float3 _19719 = (((((float3(_19681) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _19729 = dot(_19719 * rsqrt(fast::max(dot(_19719, _19719), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    float _19732 = _18989.x;
                    float _19735 = _19732 * _19465;
                    int _19761 = _19698 + 3;
                    float _19747 = ((_19735 * _19468) * ((0.25 * (_19729 * _19729)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_19761])[1u])).y > 0.5);
                    int _19791 = _19698 + 1;
                    int _19795 = _19698 + 2;
                    float2 _19807 = float2(as_type<half2>(_1971._m0[_19698].y));
                    float2 _19816 = float2(as_type<half2>(_1971._m0[_19791].x));
                    float2 _19825 = float2(as_type<half2>(_1971._m0[_19791].w));
                    float2 _19834 = float2(as_type<half2>(_1971._m0[_19795].z));
                    float3 _19922 = (((((((float3(float2(as_type<half2>(_1971._m0[_19698].x)), _19807.x) * 0.2820949852466583251953125) + (float3(_19807.y, float2(as_type<half2>(_1971._m0[_19698].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_19698].w)), _19816.x) * _19347)) + (float3(_19816.y, float2(as_type<half2>(_1971._m0[_19791].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_19791].z)), _19825.x) * _19358)) + (float3(_19825.y, float2(as_type<half2>(_1971._m0[_19795].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_19795].y)), _19834.x) * _19372)) + (float3(_19834.y, float2(as_type<half2>(_1971._m0[_19795].w))) * _19378);
                    int3 _19950 = min((_18985 + int3(0, 1, 0)), _19411);
                    int _19967 = _19241 + ((_19950.x + (_19417 * (_19950.y + (_19421 * _19950.z)))) * 4);
                    float3 _19988 = (((((float3(_19950) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _19998 = dot(_19988 * rsqrt(fast::max(dot(_19988, _19988), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    float _20003 = _18989.y;
                    float _20004 = _19463 * _20003;
                    int _20030 = _19967 + 3;
                    float _20016 = ((_20004 * _19468) * ((0.25 * (_19998 * _19998)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20030])[1u])).y > 0.5);
                    int _20060 = _19967 + 1;
                    int _20064 = _19967 + 2;
                    float2 _20076 = float2(as_type<half2>(_1971._m0[_19967].y));
                    float2 _20085 = float2(as_type<half2>(_1971._m0[_20060].x));
                    float2 _20094 = float2(as_type<half2>(_1971._m0[_20060].w));
                    float2 _20103 = float2(as_type<half2>(_1971._m0[_20064].z));
                    float3 _20191 = (((((((float3(float2(as_type<half2>(_1971._m0[_19967].x)), _20076.x) * 0.2820949852466583251953125) + (float3(_20076.y, float2(as_type<half2>(_1971._m0[_19967].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_19967].w)), _20085.x) * _19347)) + (float3(_20085.y, float2(as_type<half2>(_1971._m0[_20060].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_20060].z)), _20094.x) * _19358)) + (float3(_20094.y, float2(as_type<half2>(_1971._m0[_20064].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_20064].y)), _20103.x) * _19372)) + (float3(_20103.y, float2(as_type<half2>(_1971._m0[_20064].w))) * _19378);
                    int3 _20219 = min((_18985 + int3(1, 1, 0)), _19411);
                    int _20236 = _19241 + ((_20219.x + (_19417 * (_20219.y + (_19421 * _20219.z)))) * 4);
                    float3 _20257 = (((((float3(_20219) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _20267 = dot(_20257 * rsqrt(fast::max(dot(_20257, _20257), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    float _20273 = _19732 * _20003;
                    int _20299 = _20236 + 3;
                    float _20285 = ((_20273 * _19468) * ((0.25 * (_20267 * _20267)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20299])[1u])).y > 0.5);
                    int _20329 = _20236 + 1;
                    int _20333 = _20236 + 2;
                    float2 _20345 = float2(as_type<half2>(_1971._m0[_20236].y));
                    float2 _20354 = float2(as_type<half2>(_1971._m0[_20329].x));
                    float2 _20363 = float2(as_type<half2>(_1971._m0[_20329].w));
                    float2 _20372 = float2(as_type<half2>(_1971._m0[_20333].z));
                    float3 _20460 = (((((((float3(float2(as_type<half2>(_1971._m0[_20236].x)), _20345.x) * 0.2820949852466583251953125) + (float3(_20345.y, float2(as_type<half2>(_1971._m0[_20236].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_20236].w)), _20354.x) * _19347)) + (float3(_20354.y, float2(as_type<half2>(_1971._m0[_20329].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_20329].z)), _20363.x) * _19358)) + (float3(_20363.y, float2(as_type<half2>(_1971._m0[_20333].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_20333].y)), _20372.x) * _19372)) + (float3(_20372.y, float2(as_type<half2>(_1971._m0[_20333].w))) * _19378);
                    int3 _20488 = min((_18985 + int3(0, 0, 1)), _19411);
                    int _20505 = _19241 + ((_20488.x + (_19417 * (_20488.y + (_19421 * _20488.z)))) * 4);
                    float3 _20526 = (((((float3(_20488) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _20536 = dot(_20526 * rsqrt(fast::max(dot(_20526, _20526), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    float _20544 = _18989.z;
                    int _20568 = _20505 + 3;
                    float _20554 = ((_19466 * _20544) * ((0.25 * (_20536 * _20536)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20568])[1u])).y > 0.5);
                    int _20598 = _20505 + 1;
                    int _20602 = _20505 + 2;
                    float2 _20614 = float2(as_type<half2>(_1971._m0[_20505].y));
                    float2 _20623 = float2(as_type<half2>(_1971._m0[_20598].x));
                    float2 _20632 = float2(as_type<half2>(_1971._m0[_20598].w));
                    float2 _20641 = float2(as_type<half2>(_1971._m0[_20602].z));
                    float3 _20729 = (((((((float3(float2(as_type<half2>(_1971._m0[_20505].x)), _20614.x) * 0.2820949852466583251953125) + (float3(_20614.y, float2(as_type<half2>(_1971._m0[_20505].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_20505].w)), _20623.x) * _19347)) + (float3(_20623.y, float2(as_type<half2>(_1971._m0[_20598].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_20598].z)), _20632.x) * _19358)) + (float3(_20632.y, float2(as_type<half2>(_1971._m0[_20602].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_20602].y)), _20641.x) * _19372)) + (float3(_20641.y, float2(as_type<half2>(_1971._m0[_20602].w))) * _19378);
                    float4 _19056 = (((float4((_19653 + (float3(float2(as_type<half2>(_1971._m0[_19492].x)), float2(as_type<half2>(_1971._m0[_19492].y)).x) * _19392)) * _19478, _19478) + float4((_19922 + (float3(float2(as_type<half2>(_1971._m0[_19761].x)), float2(as_type<half2>(_1971._m0[_19761].y)).x) * _19392)) * _19747, _19747)) + float4((_20191 + (float3(float2(as_type<half2>(_1971._m0[_20030].x)), float2(as_type<half2>(_1971._m0[_20030].y)).x) * _19392)) * _20016, _20016)) + float4((_20460 + (float3(float2(as_type<half2>(_1971._m0[_20299].x)), float2(as_type<half2>(_1971._m0[_20299].y)).x) * _19392)) * _20285, _20285)) + float4((_20729 + (float3(float2(as_type<half2>(_1971._m0[_20568].x)), float2(as_type<half2>(_1971._m0[_20568].y)).x) * _19392)) * _20554, _20554);
                    int3 _20757 = min((_18985 + int3(1, 0, 1)), _19411);
                    int _20774 = _19241 + ((_20757.x + (_19417 * (_20757.y + (_19421 * _20757.z)))) * 4);
                    float3 _20795 = (((((float3(_20757) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _20805 = dot(_20795 * rsqrt(fast::max(dot(_20795, _20795), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    int _20837 = _20774 + 3;
                    float _20823 = ((_19735 * _20544) * ((0.25 * (_20805 * _20805)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20837])[1u])).y > 0.5);
                    int _20867 = _20774 + 1;
                    int _20871 = _20774 + 2;
                    float2 _20883 = float2(as_type<half2>(_1971._m0[_20774].y));
                    float2 _20892 = float2(as_type<half2>(_1971._m0[_20867].x));
                    float2 _20901 = float2(as_type<half2>(_1971._m0[_20867].w));
                    float2 _20910 = float2(as_type<half2>(_1971._m0[_20871].z));
                    float3 _20998 = (((((((float3(float2(as_type<half2>(_1971._m0[_20774].x)), _20883.x) * 0.2820949852466583251953125) + (float3(_20883.y, float2(as_type<half2>(_1971._m0[_20774].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_20774].w)), _20892.x) * _19347)) + (float3(_20892.y, float2(as_type<half2>(_1971._m0[_20867].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_20867].z)), _20901.x) * _19358)) + (float3(_20901.y, float2(as_type<half2>(_1971._m0[_20871].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_20871].y)), _20910.x) * _19372)) + (float3(_20910.y, float2(as_type<half2>(_1971._m0[_20871].w))) * _19378);
                    int3 _21026 = min((_18985 + int3(0, 1, 1)), _19411);
                    int _21043 = _19241 + ((_21026.x + (_19417 * (_21026.y + (_19421 * _21026.z)))) * 4);
                    float3 _21064 = (((((float3(_21026) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _21074 = dot(_21064 * rsqrt(fast::max(dot(_21064, _21064), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    int _21106 = _21043 + 3;
                    float _21092 = ((_20004 * _20544) * ((0.25 * (_21074 * _21074)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_21106])[1u])).y > 0.5);
                    int _21136 = _21043 + 1;
                    int _21140 = _21043 + 2;
                    float2 _21152 = float2(as_type<half2>(_1971._m0[_21043].y));
                    float2 _21161 = float2(as_type<half2>(_1971._m0[_21136].x));
                    float2 _21170 = float2(as_type<half2>(_1971._m0[_21136].w));
                    float2 _21179 = float2(as_type<half2>(_1971._m0[_21140].z));
                    float3 _21267 = (((((((float3(float2(as_type<half2>(_1971._m0[_21043].x)), _21152.x) * 0.2820949852466583251953125) + (float3(_21152.y, float2(as_type<half2>(_1971._m0[_21043].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_21043].w)), _21161.x) * _19347)) + (float3(_21161.y, float2(as_type<half2>(_1971._m0[_21136].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_21136].z)), _21170.x) * _19358)) + (float3(_21170.y, float2(as_type<half2>(_1971._m0[_21140].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_21140].y)), _21179.x) * _19372)) + (float3(_21179.y, float2(as_type<half2>(_1971._m0[_21140].w))) * _19378);
                    int3 _21295 = min((_18985 + int3(1)), _19411);
                    int _21312 = _19241 + ((_21295.x + (_19417 * (_21295.y + (_19421 * _21295.z)))) * 4);
                    float3 _21333 = (((((float3(_21295) + float3(0.5)) / _18937) * _18926) * 2.0) - _18926) - _19164;
                    float _21343 = dot(_21333 * rsqrt(fast::max(dot(_21333, _21333), 1.0000000133514319600180897396058e-10)), _19264) + 1.0;
                    int _21375 = _21312 + 3;
                    float _21361 = ((_20273 * _20544) * ((0.25 * (_21343 * _21343)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_21375])[1u])).y > 0.5);
                    int _21405 = _21312 + 1;
                    int _21409 = _21312 + 2;
                    float2 _21421 = float2(as_type<half2>(_1971._m0[_21312].y));
                    float2 _21430 = float2(as_type<half2>(_1971._m0[_21405].x));
                    float2 _21439 = float2(as_type<half2>(_1971._m0[_21405].w));
                    float2 _21448 = float2(as_type<half2>(_1971._m0[_21409].z));
                    float3 _21536 = (((((((float3(float2(as_type<half2>(_1971._m0[_21312].x)), _21421.x) * 0.2820949852466583251953125) + (float3(_21421.y, float2(as_type<half2>(_1971._m0[_21312].z))) * _19344)) + (float3(float2(as_type<half2>(_1971._m0[_21312].w)), _21430.x) * _19347)) + (float3(_21430.y, float2(as_type<half2>(_1971._m0[_21405].y))) * _19350)) + (float3(float2(as_type<half2>(_1971._m0[_21405].z)), _21439.x) * _19358)) + (float3(_21439.y, float2(as_type<half2>(_1971._m0[_21409].x))) * _19364)) + (float3(float2(as_type<half2>(_1971._m0[_21409].y)), _21448.x) * _19372)) + (float3(_21448.y, float2(as_type<half2>(_1971._m0[_21409].w))) * _19378);
                    float4 _19095 = ((_19056 + float4((_20998 + (float3(float2(as_type<half2>(_1971._m0[_20837].x)), float2(as_type<half2>(_1971._m0[_20837].y)).x) * _19392)) * _20823, _20823)) + float4((_21267 + (float3(float2(as_type<half2>(_1971._m0[_21106].x)), float2(as_type<half2>(_1971._m0[_21106].y)).x) * _19392)) * _21092, _21092)) + float4((_21536 + (float3(float2(as_type<half2>(_1971._m0[_21375].x)), float2(as_type<half2>(_1971._m0[_21375].y)).x) * _19392)) * _21361, _21361);
                    float _19099 = _19095.w;
                    float3 _43626;
                    if (_19099 > 9.9999997473787516355514526367188e-06)
                    {
                        _43626 = mix(_42067, (fast::max(_19095.xyz, float3(0.0)) / float3(_19099)) * _19235.z, float3(_42351));
                    }
                    else
                    {
                        _43626 = _42067;
                    }
                    _43625 = _43626;
                }
                _42160 = _42067;
            }
            else
            {
                _42160 = _42059;
            }
            float3 _42181;
            if (_458._m34.x > 0.5)
            {
                int _21584 = int(_458._m34.x);
                float _42072;
                float3 _42138;
                _42138 = float3(0.0);
                _42072 = 0.0;
                float _43630;
                float3 _43631;
                for (int _42071 = 0; _42071 < _21584; _42138 = _43631, _42072 = _43630, _42071++)
                {
                    if (_42072 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21596 = _42071 * 8;
                    float4 _21711 = as_type<float4>(_1971._m0[_21596]);
                    float4 _21717 = as_type<float4>(_1971._m0[_21596 + 1]);
                    float4 _21723 = as_type<float4>(_1971._m0[_21596 + 2]);
                    float3 _21685 = _21711.xyz;
                    float3 _21692 = _21717.xyz;
                    float3 _21699 = _21723.xyz;
                    float3 _21705 = float3(dot(_21685, in.m_4252) + _21711.w, dot(_21692, in.m_4252) + _21717.w, dot(_21699, in.m_4252) + _21723.w);
                    float4 _21729 = as_type<float4>(_1971._m0[_21596 + 3]);
                    float _21607 = _21729.w;
                    float _42073;
                    do
                    {
                        float3 _21741 = _21729.xyz - abs(_21705);
                        float _21749 = fast::min(_21741.x, fast::min(_21741.y, _21741.z));
                        if (_21749 <= 0.0)
                        {
                            _42073 = 0.0;
                            break;
                        }
                        if (_21607 <= 0.0)
                        {
                            _42073 = 1.0;
                            break;
                        }
                        float _21761 = fast::min(_21749 / _21607, 1.0);
                        _42073 = (_21761 * _21761) * (3.0 - (2.0 * _21761));
                        break;
                    } while(false);
                    if (_42073 <= 0.0)
                    {
                        _43631 = _42138;
                        _43630 = _42072;
                        continue;
                    }
                    float4 _21776 = as_type<float4>(_1971._m0[_21596 + 4]);
                    float4 _21782 = as_type<float4>(_1971._m0[_21596 + 5]);
                    float3 _21805 = float3(dot(_21685, _15492), dot(_21692, _15492), dot(_21699, _15492));
                    float3 _42075;
                    if (_21776.w > 0.5)
                    {
                        float3 _21629 = _21776.xyz;
                        float3 _21835 = -_21629;
                        float3 _21837 = fast::clamp(_21705, _21835, _21629);
                        float3 _21847 = step(float3(9.9999999747524270787835121154785e-07), abs(_21805));
                        float3 _21857 = mix(float3(1000000015047466219876688855040.0), (mix(_21835, _21629, step(float3(0.0), _21805)) - _21837) / mix(float3(9.9999999747524270787835121154785e-07), _21805, _21847), _21847);
                        float3 _21873 = (_21837 + (_21805 * fast::max(fast::min(_21857.x, fast::min(_21857.y, _21857.z)), 0.0))) - _21782.xyz;
                        float3 _42074;
                        if (dot(_21873, _21873) > 9.9999999600419720025001879548654e-13)
                        {
                            _42074 = fast::normalize(_21873);
                        }
                        else
                        {
                            _42074 = _21805;
                        }
                        _42075 = _42074;
                    }
                    else
                    {
                        _42075 = _21805;
                    }
                    int _21890 = int(((device uint*)&_1971._m0[_21596 + 6])[0u]);
                    float2 _21940 = float2((precise::atan2(_42075.x, -_42075.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42075.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21987 = (_21940 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21989 = floor(_21987);
                    float2 _21992 = _21987 - _21989;
                    int _21995 = int(_21989.x);
                    int _21998 = int(_21989.y);
                    int _42076;
                    if (_21995 < 0)
                    {
                        _42076 = _21995 + 256;
                    }
                    else
                    {
                        _42076 = _21995;
                    }
                    int _42077;
                    if (_42076 >= 256)
                    {
                        _42077 = _42076 - 256;
                    }
                    else
                    {
                        _42077 = _42076;
                    }
                    int _22018 = _42077 + 1;
                    int _43898 = (_22018 == 256) ? 0 : _22018;
                    int _22086 = _21890 + (max(_21998, 0) * 256);
                    int _22088 = _22086 + _42077;
                    int _22090 = _22088 >> 1;
                    uint2 _42083;
                    if ((_22088 & 1) == 0)
                    {
                        _42083 = _1971._m0[_22090].xy;
                    }
                    else
                    {
                        _42083 = _1971._m0[_22090].zw;
                    }
                    int _22126 = _22086 + _43898;
                    int _22128 = _22126 >> 1;
                    uint2 _42085;
                    if ((_22126 & 1) == 0)
                    {
                        _42085 = _1971._m0[_22128].xy;
                    }
                    else
                    {
                        _42085 = _1971._m0[_22128].zw;
                    }
                    int _22162 = _21890 + (min((_21998 + 1), 127) * 256);
                    int _22164 = _22162 + _42077;
                    int _22166 = _22164 >> 1;
                    uint2 _42088;
                    if ((_22164 & 1) == 0)
                    {
                        _42088 = _1971._m0[_22166].xy;
                    }
                    else
                    {
                        _42088 = _1971._m0[_22166].zw;
                    }
                    int _22202 = _22162 + _43898;
                    int _22204 = _22202 >> 1;
                    uint2 _42089;
                    if ((_22202 & 1) == 0)
                    {
                        _42089 = _1971._m0[_22204].xy;
                    }
                    else
                    {
                        _42089 = _1971._m0[_22204].zw;
                    }
                    float3 _22064 = float3(_21992.x);
                    int _22267 = _21890 + 32768;
                    float2 _22274 = (_21940 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _22276 = floor(_22274);
                    float2 _22279 = _22274 - _22276;
                    int _22282 = int(_22276.x);
                    int _22285 = int(_22276.y);
                    int _42090;
                    if (_22282 < 0)
                    {
                        _42090 = _22282 + 128;
                    }
                    else
                    {
                        _42090 = _22282;
                    }
                    int _42091;
                    if (_42090 >= 128)
                    {
                        _42091 = _42090 - 128;
                    }
                    else
                    {
                        _42091 = _42090;
                    }
                    int _22305 = _42091 + 1;
                    int _43899 = (_22305 == 128) ? 0 : _22305;
                    int _22373 = _22267 + (max(_22285, 0) * 128);
                    int _22375 = _22373 + _42091;
                    int _22377 = _22375 >> 1;
                    uint2 _42097;
                    if ((_22375 & 1) == 0)
                    {
                        _42097 = _1971._m0[_22377].xy;
                    }
                    else
                    {
                        _42097 = _1971._m0[_22377].zw;
                    }
                    int _22413 = _22373 + _43899;
                    int _22415 = _22413 >> 1;
                    uint2 _42099;
                    if ((_22413 & 1) == 0)
                    {
                        _42099 = _1971._m0[_22415].xy;
                    }
                    else
                    {
                        _42099 = _1971._m0[_22415].zw;
                    }
                    int _22449 = _22267 + (min((_22285 + 1), 63) * 128);
                    int _22451 = _22449 + _42091;
                    int _22453 = _22451 >> 1;
                    uint2 _42102;
                    if ((_22451 & 1) == 0)
                    {
                        _42102 = _1971._m0[_22453].xy;
                    }
                    else
                    {
                        _42102 = _1971._m0[_22453].zw;
                    }
                    int _22489 = _22449 + _43899;
                    int _22491 = _22489 >> 1;
                    uint2 _42103;
                    if ((_22489 & 1) == 0)
                    {
                        _42103 = _1971._m0[_22491].xy;
                    }
                    else
                    {
                        _42103 = _1971._m0[_22491].zw;
                    }
                    float3 _22351 = float3(_22279.x);
                    float3 _21645 = mix(mix(mix(float3(float2(as_type<half2>(_42083.x)), float2(as_type<half2>(_42083.y)).x), float3(float2(as_type<half2>(_42085.x)), float2(as_type<half2>(_42085.y)).x), _22064), mix(float3(float2(as_type<half2>(_42088.x)), float2(as_type<half2>(_42088.y)).x), float3(float2(as_type<half2>(_42089.x)), float2(as_type<half2>(_42089.y)).x), _22064), float3(_21992.y)), mix(mix(float3(float2(as_type<half2>(_42097.x)), float2(as_type<half2>(_42097.y)).x), float3(float2(as_type<half2>(_42099.x)), float2(as_type<half2>(_42099.y)).x), _22351), mix(float3(float2(as_type<half2>(_42102.x)), float2(as_type<half2>(_42102.y)).x), float3(float2(as_type<half2>(_42103.x)), float2(as_type<half2>(_42103.y)).x), _22351), float3(_22279.y)), float3(0.3499999940395355224609375)) * _21782.w;
                    float _21649 = _42073 * (1.0 - _42072);
                    _43631 = _42138 + (_21645 * _21649);
                    _43630 = _42072 + _21649;
                }
                _42181 = _42138 + (_42069 * (1.0 - _42072));
            }
            else
            {
                _42181 = _42069;
            }
            float3 _15504 = (((float3((fast::max((dot(_42030, _7123) * 0.64999997615814208984375) + (_15454 * 0.3499999940395355224609375), 0.0) * _42039) + (fast::max((_15454 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42041)) * _7185) * _41241) * _15451) + ((_42160 * _41256) * _15449);
            float _15508 = fast::max(dot(_7141, _7130), 9.9999997473787516355514526367188e-05);
            float _15514 = fast::clamp(_15454, 0.0, 1.0);
            float _15527 = fast::clamp(dot(_7141, _7135), 0.0, 1.0);
            float _22540 = ((_15527 * _15527) * (-0.999975979328155517578125)) + 1.0;
            float _22564 = sqrt(((_15508 * _15508) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15545 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7130, _7135), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22540) * _22540) * fast::max((_15514 * _22564) + (_15508 * sqrt(((_15514 * _15514) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15514) * _7185) * _41241) * _15451;
            float3 _42216;
            float3 _42253;
            if (_458._m13.w > 0.5)
            {
                float2 _22609 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _22637 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _22609.y) * _458._m13.x) + _22609.x);
                uint _22639 = _22637 >> uint(2);
                uint _22641 = _22637 & 3u;
                uint _22645 = _4380._m0[_22639][_22641] & 65535u;
                uint _22647 = _4380._m0[_22639][_22641] >> uint(16);
                float3 _42217;
                float3 _42254;
                _42254 = _15504;
                _42217 = _15545;
                for (uint _42213 = _22645; _42213 < (_22645 + _22647); )
                {
                    uint _22653 = _42213 / 3u;
                    uint _22666 = (_4401._m0[_22653 >> uint(2)][_22653 & 3u] >> ((_42213 - (_22653 * 3u)) * 10u)) & 1023u;
                    float3 _22683 = _4245._m0[_22666].xyz - in.m_4252;
                    float _22686 = dot(_22683, _22683);
                    float _22690 = _22686 * _4245._m0[_22666].w;
                    float _22695 = fast::clamp(1.0 - (_22690 * _22690), 0.0, 1.0);
                    float3 _22700 = _22683 * rsqrt(fast::max(_22686, 9.9999999392252902907785028219223e-09));
                    float _22718 = fast::clamp((dot(-_22700, _4287._m0[_22666].xyz) * _4279._m0[_22666].w) + _4287._m0[_22666].w, 0.0, 1.0);
                    float3 _15571 = (_4279._m0[_22666].xyz * ((((_22695 * _22695) * _22718) * _22718) / fast::max(_22686, 9.9999997473787516355514526367188e-05))) * _15451;
                    float _15575 = dot(_7141, _22700);
                    float3 _15606 = fast::normalize(_22700 + _7130);
                    float _15608 = fast::clamp(_15575, 0.0, 1.0);
                    float _15621 = fast::clamp(dot(_7141, _15606), 0.0, 1.0);
                    float _22757 = ((_15621 * _15621) * (-0.999975979328155517578125)) + 1.0;
                    _42254 += (float3((fast::max((dot(_42030, _22700) * 0.64999997615814208984375) + (_15575 * 0.3499999940395355224609375), 0.0) * _42039) + (fast::max((_15575 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42041)) * _15571);
                    _42217 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7130, _15606), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22757) * _22757) * fast::max((_15608 * _22564) + (_15508 * sqrt(((_15608 * _15608) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15608) * _15571);
                    _42213++;
                    continue;
                }
                _42253 = _42254;
                _42216 = _42217;
            }
            else
            {
                _42253 = _15504;
                _42216 = _15545;
            }
            float2 _42214;
            if (_18225)
            {
                _42214 = _3321.sample(_3323, (((float2(_15508, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _42214 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15508)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15653 = (float3(0.02500000037252902984619140625) * _42214.x) + float3(_42214.y);
            float3 _15661 = _42216 + ((_15653 * _42181) * mix(1.0, _15449, 0.699999988079071044921875));
            _43024 = _15661;
            _42387 = (((_42035 * _41198) * _42253) * (float3(1.0) - _15653)) + _15661;
        }
        else
        {
            float3 _41259;
            do
            {
                if ((_4495._m3.x <= 0.0) || (_4495._m3.y <= 0.0))
                {
                    _41259 = _40399;
                    break;
                }
                float3 _23367 = dfdx(in.m_3667);
                float3 _23369 = dfdy(in.m_3667);
                float _23376 = fast::max(length(_23367), length(_23369)) * _4495._m3.y;
                float _23379 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _23376);
                if (_23379 <= 0.0)
                {
                    _41259 = _40399;
                    break;
                }
                float3 _23387 = in.m_3667 * _4495._m3.y;
                float3 _23498 = floor(_23387);
                float3 _23501 = _23387 - _23498;
                float3 _23509 = (_23501 * _23501) * (float3(3.0) - (_23501 * 2.0));
                uint3 _23708 = uint3(int3(_23498));
                uint _23721 = (((_23708.x * 1597334677u) ^ (_23708.y * 3812015801u)) ^ (_23708.z * 2798796415u)) * 1597334677u;
                float _23728 = float((_23721 ^ (_23721 >> uint(16))) & 65535u);
                float _23729 = _23728 * 1.525902189314365386962890625e-05;
                uint3 _23736 = uint3(int3(_23498 + float3(1.0, 0.0, 0.0)));
                uint _23749 = (((_23736.x * 1597334677u) ^ (_23736.y * 3812015801u)) ^ (_23736.z * 2798796415u)) * 1597334677u;
                float _23757 = float((_23749 ^ (_23749 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23764 = uint3(int3(_23498 + float3(0.0, 1.0, 0.0)));
                uint _23777 = (((_23764.x * 1597334677u) ^ (_23764.y * 3812015801u)) ^ (_23764.z * 2798796415u)) * 1597334677u;
                float _23785 = float((_23777 ^ (_23777 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23792 = uint3(int3(_23498 + float3(1.0, 1.0, 0.0)));
                uint _23805 = (((_23792.x * 1597334677u) ^ (_23792.y * 3812015801u)) ^ (_23792.z * 2798796415u)) * 1597334677u;
                float _23813 = float((_23805 ^ (_23805 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23820 = uint3(int3(_23498 + float3(0.0, 0.0, 1.0)));
                uint _23833 = (((_23820.x * 1597334677u) ^ (_23820.y * 3812015801u)) ^ (_23820.z * 2798796415u)) * 1597334677u;
                float _23841 = float((_23833 ^ (_23833 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23848 = uint3(int3(_23498 + float3(1.0, 0.0, 1.0)));
                uint _23861 = (((_23848.x * 1597334677u) ^ (_23848.y * 3812015801u)) ^ (_23848.z * 2798796415u)) * 1597334677u;
                float _23869 = float((_23861 ^ (_23861 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23876 = uint3(int3(_23498 + float3(0.0, 1.0, 1.0)));
                uint _23889 = (((_23876.x * 1597334677u) ^ (_23876.y * 3812015801u)) ^ (_23876.z * 2798796415u)) * 1597334677u;
                float _23897 = float((_23889 ^ (_23889 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23904 = uint3(int3(_23498 + float3(1.0)));
                uint _23917 = (((_23904.x * 1597334677u) ^ (_23904.y * 3812015801u)) ^ (_23904.z * 2798796415u)) * 1597334677u;
                float _23541 = _23757 - _23729;
                float _23544 = _23785 - _23729;
                float _23547 = _23841 - _23729;
                float _23550 = _23729 - _23757;
                float _23554 = (_23550 - _23785) + _23813;
                float _23561 = ((_23729 - _23785) - _23841) + _23897;
                float _23568 = (_23550 - _23841) + _23869;
                float _23584 = (((((((_23728 * (-1.525902189314365386962890625e-05)) + _23757) + _23785) - _23813) + _23841) - _23869) - _23897) + (float((_23917 ^ (_23917 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23588 = _23509.x;
                float _23593 = _23509.y;
                float _23598 = _23509.z;
                float _23604 = _23554 * _23588;
                float _23612 = _23561 * _23593;
                float _23620 = _23568 * _23598;
                float _23631 = (_23584 * _23588) * _23593;
                float _23635 = ((((((_23729 + (_23541 * _23588)) + (_23544 * _23593)) + (_23547 * _23598)) + (_23604 * _23593)) + (_23612 * _23598)) + (_23620 * _23588)) + (_23631 * _23598);
                float _23392 = 1.0 - _23635;
                float3 _23404 = (_23387 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23958 = floor(_23404);
                float3 _23961 = _23404 - _23958;
                float3 _23969 = (_23961 * _23961) * (float3(3.0) - (_23961 * 2.0));
                uint3 _24168 = uint3(int3(_23958));
                uint _24181 = (((_24168.x * 1597334677u) ^ (_24168.y * 3812015801u)) ^ (_24168.z * 2798796415u)) * 1597334677u;
                float _24188 = float((_24181 ^ (_24181 >> uint(16))) & 65535u);
                float _24189 = _24188 * 1.525902189314365386962890625e-05;
                uint3 _24196 = uint3(int3(_23958 + float3(1.0, 0.0, 0.0)));
                uint _24209 = (((_24196.x * 1597334677u) ^ (_24196.y * 3812015801u)) ^ (_24196.z * 2798796415u)) * 1597334677u;
                float _24217 = float((_24209 ^ (_24209 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24224 = uint3(int3(_23958 + float3(0.0, 1.0, 0.0)));
                uint _24237 = (((_24224.x * 1597334677u) ^ (_24224.y * 3812015801u)) ^ (_24224.z * 2798796415u)) * 1597334677u;
                float _24245 = float((_24237 ^ (_24237 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24252 = uint3(int3(_23958 + float3(1.0, 1.0, 0.0)));
                uint _24265 = (((_24252.x * 1597334677u) ^ (_24252.y * 3812015801u)) ^ (_24252.z * 2798796415u)) * 1597334677u;
                float _24273 = float((_24265 ^ (_24265 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24280 = uint3(int3(_23958 + float3(0.0, 0.0, 1.0)));
                uint _24293 = (((_24280.x * 1597334677u) ^ (_24280.y * 3812015801u)) ^ (_24280.z * 2798796415u)) * 1597334677u;
                float _24301 = float((_24293 ^ (_24293 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24308 = uint3(int3(_23958 + float3(1.0, 0.0, 1.0)));
                uint _24321 = (((_24308.x * 1597334677u) ^ (_24308.y * 3812015801u)) ^ (_24308.z * 2798796415u)) * 1597334677u;
                float _24329 = float((_24321 ^ (_24321 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24336 = uint3(int3(_23958 + float3(0.0, 1.0, 1.0)));
                uint _24349 = (((_24336.x * 1597334677u) ^ (_24336.y * 3812015801u)) ^ (_24336.z * 2798796415u)) * 1597334677u;
                float _24357 = float((_24349 ^ (_24349 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24364 = uint3(int3(_23958 + float3(1.0)));
                uint _24377 = (((_24364.x * 1597334677u) ^ (_24364.y * 3812015801u)) ^ (_24364.z * 2798796415u)) * 1597334677u;
                float _24010 = _24189 - _24217;
                float _24014 = (_24010 - _24245) + _24273;
                float _24021 = ((_24189 - _24245) - _24301) + _24357;
                float _24028 = (_24010 - _24301) + _24329;
                float _24044 = (((((((_24188 * (-1.525902189314365386962890625e-05)) + _24217) + _24245) - _24273) + _24301) - _24329) - _24357) + (float((_24377 ^ (_24377 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24048 = _23969.x;
                float _24053 = _23969.y;
                float _24058 = _23969.z;
                float3 _23421 = ((float4(_23635, ((_23501 * 6.0) * (float3(1.0) - _23501)) * float3(((_23541 + (_23554 * _23593)) + _23620) + ((_23584 * _23593) * _23598), ((_23544 + (_23561 * _23598)) + _23604) + ((_23584 * _23598) * _23588), ((_23547 + (_23568 * _23588)) + _23612) + _23631)).yzw * (((4.0 * _23392) * _23392) * _23392)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43870, ((_23961 * 6.0) * (float3(1.0) - _23961)) * float3((((_24217 - _24189) + (_24014 * _24053)) + (_24028 * _24058)) + ((_24044 * _24053) * _24058), (((_24245 - _24189) + (_24021 * _24058)) + (_24014 * _24048)) + ((_24044 * _24058) * _24048), (((_24301 - _24189) + (_24028 * _24048)) + (_24021 * _24053)) + ((_24044 * _24048) * _24053))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _23376 * 2.900000095367431640625)))) * ((0.25 * _4495._m3.x) * _23379);
                float3 _23429 = dfdx(in.m_4252);
                float3 _23431 = dfdy(in.m_4252);
                float3 _23434 = cross(_23431, _40399);
                float _23440 = dot(_23429, _23434);
                float _23442 = abs(_23440);
                if (_23442 < 9.9999996826552253889678874634872e-21)
                {
                    _41259 = _40399;
                    break;
                }
                _41259 = fast::normalize((_40399 * _23442) - (((_23434 * dot(_23421, _23367)) + (cross(_40399, _23429) * dot(_23421, _23369))) * sign(_23440)));
                break;
            } while(false);
            float _22967 = fast::max(dot(_41259, _7130), 9.9999997473787516355514526367188e-05);
            float3 _22975 = mix(float3(0.0280000008642673492431640625), _41198, float3(_41258));
            float3 _22981 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4495._m0.w, float3(0.0), float3(1.0));
            bool _22984 = _4495._m0.w > 0.0;
            bool _22990;
            if (_22984)
            {
                _22990 = _4495._m1.x > 0.0;
            }
            else
            {
                _22990 = _22984;
            }
            bool _22997 = _22990 && (isunordered(_4495._m1.w, 0.5) || _4495._m1.w <= 0.5);
            float _41260;
            if (_22990)
            {
                _41260 = _4495._m1.y;
            }
            else
            {
                _41260 = 0.0;
            }
            bool _23007 = _41260 > 0.0;
            float _41261;
            if (_22997 || _23007)
            {
                _41261 = fast::clamp(length(fwidth(_7141)) / fast::max(length(fwidth(in.m_4252)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _41261 = 0.0;
            }
            float _23021 = fast::max(_41261, 2.0);
            spvUnsafeArray<float3, 2> _4748;
            spvUnsafeArray<float3, 2> _4755;
            spvUnsafeArray<float3, 2> _4761;
            spvUnsafeArray<float3, 2> _4768;
            if (_22997)
            {
                float3 _24398 = (_4495._m0.xyz * (_4495._m1.x * 0.5)) * _41261;
                for (int _41262 = 0; _41262 < 2; )
                {
                    float3 _24408 = _24398 * ((_41262 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _24411 = _24408 * 1.35562622547149658203125;
                    _4748[_41262] = cos(_24411);
                    _4755[_41262] = sin(_24411);
                    float3 _24421 = _24408 * 2.8569700717926025390625;
                    _4761[_41262] = cos(_24421);
                    _4768[_41262] = sin(_24421);
                    _41262++;
                    continue;
                }
            }
            float3 _41268;
            if (_22997)
            {
                _41268 = fast::normalize(mix(_41259, _7141, float3(_22981.x)));
            }
            else
            {
                _41268 = _41259;
            }
            float3 _41270;
            if (_22997)
            {
                _41270 = fast::normalize(mix(_41259, _7141, float3(_22981.y * 0.60000002384185791015625)));
            }
            else
            {
                _41270 = _41259;
            }
            float3 _41272;
            if (_22997)
            {
                _41272 = fast::normalize(mix(_41259, _7141, float3(_22981.z * 0.4000000059604644775390625)));
            }
            else
            {
                _41272 = _41259;
            }
            float _23074 = dot(_41270, _7123);
            float3 _23078 = float3(dot(_41268, _7123), _23074, dot(_41272, _7123));
            float3 _41275;
            if (_22997)
            {
                float3 _24443 = fast::clamp(_23078, float3(-1.0), float3(1.0));
                float3 _24450 = sqrt(fast::max(float3(1.0) - (_24443 * _24443), float3(0.0)));
                float3 _41274;
                _41274 = float3(0.0);
                for (int _41273 = 0; _41273 < 2; )
                {
                    _41274 += ((((fast::max(_24443, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24443 * _4748[_41273]) - (_24450 * _4755[_41273]), float3(0.0)) + fast::max((_24443 * _4748[_41273]) + (_24450 * _4755[_41273]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24443 * _4761[_41273]) - (_24450 * _4768[_41273]), float3(0.0)) + fast::max((_24443 * _4761[_41273]) + (_24450 * _4768[_41273]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41273 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _41273++;
                    continue;
                }
                _41275 = mix(fast::max(_23078, float3(0.0)), _41274, _22981);
            }
            else
            {
                _41275 = float3(fast::max(_23074, 0.0));
            }
            float3 _23095 = (_41275 * _7185) * _41241;
            float3 _41282;
            do
            {
                float _24564 = fast::clamp(dot(_41259, _7123), 0.0, 1.0);
                if (_24564 <= 0.0)
                {
                    _41282 = float3(0.0);
                    break;
                }
                float _24572 = fast::clamp(dot(_41259, _7135), 0.0, 1.0);
                float _24583 = fast::clamp(_41257 * _4495._m2.x, 0.04500000178813934326171875, 1.0);
                float _24586 = _24583 * _24583;
                float _24646 = _24586 * _24586;
                float _24649 = _24572 * _24572;
                float _24653 = (_24649 * (_24646 - 1.0)) + 1.0;
                float _24671 = _22967 * _22967;
                float _24673 = 1.0 - _24646;
                float _24682 = _24564 * _24564;
                float _24594 = (_24646 / ((3.1415927410125732421875 * _24653) * _24653)) * (0.5 / fast::max((_24564 * sqrt((_24671 * _24673) + _24646)) + (_22967 * sqrt((_24682 * _24673) + _24646)), 9.9999997473787516355514526367188e-06));
                float _41281;
                if (_4495._m2.w > 0.5)
                {
                    float _24603 = fast::clamp(_41257 * _4495._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24606 = _24603 * _24603;
                    float _24701 = _24606 * _24606;
                    float _24708 = (_24649 * (_24701 - 1.0)) + 1.0;
                    float _24728 = 1.0 - _24701;
                    _41281 = mix(_24594, (_24701 / ((3.1415927410125732421875 * _24708) * _24708)) * (0.5 / fast::max((_24564 * sqrt((_24671 * _24728) + _24701)) + (_22967 * sqrt((_24682 * _24728) + _24701)), 9.9999997473787516355514526367188e-06)), _4495._m2.z);
                }
                else
                {
                    _41281 = _24594;
                }
                _41282 = (_22975 + ((float3(1.0) - _22975) * powr(1.0 - fast::clamp(dot(_7130, _7135), 0.0, 1.0), 5.0))) * ((_41281 * 3.1415927410125732421875) * _24564);
                break;
            } while(false);
            float3 _23108 = (_41282 * _7185) * _41241;
            bool _23119;
            if (_23007)
            {
                _23119 = dot(_7141, _7123) < 0.100000001490116119384765625;
            }
            else
            {
                _23119 = _23007;
            }
            bool _23125;
            if (_23119)
            {
                _23125 = _458._m4.w > 0.0;
            }
            else
            {
                _23125 = _23119;
            }
            float3 _41582;
            if (_23125)
            {
                float3 _41363;
                if (_7146)
                {
                    float3 _41362;
                    do
                    {
                        int _24777 = int(_458._m21.x);
                        if ((_458._m5.w < 0.5) || (_24777 == 0))
                        {
                            float _24885 = (1200.0 / _23021) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _24892 = (-_24885) * _24885;
                            _41362 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24892 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24892 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24892 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24892 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24892 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24892 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24796 = dot(_458._m20.xyz, in.m_4252) + _458._m20.w;
                        int _41287;
                        _41287 = 0;
                        for (;;)
                        {
                            bool _24802 = _41287 < (_24777 - 1);
                            bool _24810;
                            if (_24802)
                            {
                                _24810 = _24796 > _458._m16[_41287];
                            }
                            else
                            {
                                _24810 = _24802;
                            }
                            if (_24810)
                            {
                                _41287++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24796 > _458._m16[_41287])
                        {
                            float _24930 = (1200.0 / _23021) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _24937 = (-_24930) * _24930;
                            _41362 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24937 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24937 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24937 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24937 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24937 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24937 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24982;
                        float3 _24834 = in.m_4252 - (_7141 * fast::max(_458._m18[_41287] * 2.0, 0.0040000001899898052215576171875));
                        float _41306;
                        do
                        {
                            _24982 = _458._m14[_41287];
                            float4 _24988 = _24982 * float4(_24834 + (_7123 * 0.0199999995529651641845703125), 1.0);
                            float _24991 = _24988.x;
                            bool _24992 = _24991 < 0.0;
                            bool _24999;
                            if (!_24992)
                            {
                                _24999 = _24991 > 1.0;
                            }
                            else
                            {
                                _24999 = _24992;
                            }
                            bool _25006;
                            if (!_24999)
                            {
                                _25006 = _24988.y < 0.0;
                            }
                            else
                            {
                                _25006 = _24999;
                            }
                            bool _25013;
                            if (!_25006)
                            {
                                _25013 = _24988.y > 1.0;
                            }
                            else
                            {
                                _25013 = _25006;
                            }
                            if (_25013)
                            {
                                _41306 = 1.0;
                                break;
                            }
                            float _25050;
                            float2 _25026 = float2(float(_41287 & 1), float(_41287 >> 1)) * _458._m23.xy;
                            float _25029 = fast::min(_24988.z, 1.0);
                            float _41289;
                            do
                            {
                                _25050 = _458._m25.z;
                                if (_25050 <= 0.0)
                                {
                                    _41289 = _458._m22.z;
                                    break;
                                }
                                _41289 = fast::max(_458._m25.w * (length(float3(_24982[0].x, _24982[1].x, _24982[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25100 = _25026 + (_24988.xy * _458._m23.xy);
                            float2 _25113 = _458._m22.xy * 0.5;
                            float4 _25126 = float4(_25026 + _25113, (_25026 + _458._m23.xy) - _25113);
                            float _41304;
                            do
                            {
                                int _25143 = int(_25050);
                                if (_25143 > 0)
                                {
                                    float2 _25177 = _458._m22.xy * _41289;
                                    float _25179 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _25187 = 1.0 / float(_25143);
                                    float _41302;
                                    float _41303;
                                    float2 _41305;
                                    _41305 = float2(cos(_25179), sin(_25179));
                                    _41303 = 0.0;
                                    _41302 = 0.0;
                                    for (int _41301 = 0; _41301 < _25143; )
                                    {
                                        float _25198 = (float(_41301) + 0.5) * _25187;
                                        float2 _25202 = _41305 * sqrt(_25198);
                                        float _25205 = 1.0 - (0.5 * _25198);
                                        _41305 = float2((_41305.x * (-0.7373688220977783203125)) - (_41305.y * 0.675490319728851318359375), (_41305.x * 0.675490319728851318359375) + (_41305.y * (-0.7373688220977783203125)));
                                        _41303 += _25205;
                                        _41302 += (_25205 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25100 + (_25202 * _25177), _25126.xy, _25126.zw), _25029).xy, _25029));
                                        _41301++;
                                        continue;
                                    }
                                    _41304 = _41302 / _41303;
                                    break;
                                }
                                float _41300;
                                do
                                {
                                    int _25291 = int(_458._m22.z);
                                    if (_25291 <= 0)
                                    {
                                        _41300 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25100, _25126.xy, _25126.zw), _25029).xy, _25029);
                                        break;
                                    }
                                    float2 _25314 = (_25100 / _458._m22.xy) + float2(0.5);
                                    float2 _25315 = floor(_25314);
                                    float2 _25320 = _25314 - _25315;
                                    float2 _25323 = _25315 - float2(0.5);
                                    bool _25327 = _25291 == 1;
                                    spvUnsafeArray<float2, 3> _25275;
                                    spvUnsafeArray<float2, 3> _25276;
                                    if (_25327)
                                    {
                                        float2 _25330 = _25320 * 2.0;
                                        _25275[0] = float2(3.0) - _25330;
                                        _25275[1] = float2(1.0) + _25330;
                                        _25276[0] = ((float2(2.0) - _25320) / _25275[0]) - float2(1.0);
                                        _25276[1] = (_25320 / _25275[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _25357 = _25320 * 3.0;
                                        _25275[0] = float2(4.0) - _25357;
                                        _25275[1] = float2(7.0);
                                        _25275[2] = float2(1.0) + _25357;
                                        _25276[0] = ((float2(3.0) - (_25320 * 2.0)) / _25275[0]) - float2(2.0);
                                        _25276[1] = (float2(3.0) + _25320) / _25275[1];
                                        _25276[2] = (_25320 / _25275[2]) + float2(2.0);
                                    }
                                    int _43901 = _25327 ? 2 : 3;
                                    int _41290;
                                    float _41293;
                                    _41293 = 0.0;
                                    _41290 = 0;
                                    float _41299;
                                    for (; _41290 < _43901; _41293 = _41299, _41290++)
                                    {
                                        _41299 = _41293;
                                        for (int _41296 = 0; _41296 < _43901; )
                                        {
                                            _41299 += ((_25275[_41296].x * _25275[_41290].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25323 + float2(_25276[_41296].x, _25276[_41290].y)), _25126.xy, _25126.zw), _25029).xy, _25029));
                                            _41296++;
                                            continue;
                                        }
                                    }
                                    _41300 = _41293 * (_25327 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41304 = _41300;
                                break;
                            } while(false);
                            _41306 = _41304;
                            break;
                        } while(false);
                        if (_41306 <= 0.0)
                        {
                            _41362 = float3(0.0);
                            break;
                        }
                        float3 _41308;
                        float3 _41309;
                        _41309 = float3(1.0);
                        _41308 = float3(0.0);
                        float3 _24868;
                        float3 _25495;
                        spvUnsafeArray<float2, 3> _25804;
                        spvUnsafeArray<float2, 3> _25805;
                        for (int _41307 = 0; _41307 < 4; _41309 = _25495, _41308 = _24868, _41307++)
                        {
                            float _25459 = (_4601[_41307] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _25466 = (-_25459) * _25459;
                            _25495 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25466 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25466 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25466 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25466 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25466 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25466 * 0.13495276868343353271484375));
                            float _41339;
                            do
                            {
                                float4 _25517 = _24982 * float4(_24834 + (_7123 * _4601[_41307]), 1.0);
                                float _25520 = _25517.x;
                                bool _25521 = _25520 < 0.0;
                                bool _25528;
                                if (!_25521)
                                {
                                    _25528 = _25520 > 1.0;
                                }
                                else
                                {
                                    _25528 = _25521;
                                }
                                bool _25535;
                                if (!_25528)
                                {
                                    _25535 = _25517.y < 0.0;
                                }
                                else
                                {
                                    _25535 = _25528;
                                }
                                bool _25542;
                                if (!_25535)
                                {
                                    _25542 = _25517.y > 1.0;
                                }
                                else
                                {
                                    _25542 = _25535;
                                }
                                if (_25542)
                                {
                                    _41339 = 1.0;
                                    break;
                                }
                                float _25579;
                                float2 _25555 = float2(float(_41287 & 1), float(_41287 >> 1)) * _458._m23.xy;
                                float _25558 = fast::min(_25517.z, 1.0);
                                float _41322;
                                do
                                {
                                    _25579 = _458._m25.z;
                                    if (_25579 <= 0.0)
                                    {
                                        _41322 = _458._m22.z;
                                        break;
                                    }
                                    _41322 = fast::max(_458._m25.w * (length(float3(_24982[0].x, _24982[1].x, _24982[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25629 = _25555 + (_25517.xy * _458._m23.xy);
                                float2 _25642 = _458._m22.xy * 0.5;
                                float4 _25655 = float4(_25555 + _25642, (_25555 + _458._m23.xy) - _25642);
                                float _41337;
                                do
                                {
                                    int _25672 = int(_25579);
                                    if (_25672 > 0)
                                    {
                                        float2 _25706 = _458._m22.xy * _41322;
                                        float _25708 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25716 = 1.0 / float(_25672);
                                        float _41335;
                                        float _41336;
                                        float2 _41338;
                                        _41338 = float2(cos(_25708), sin(_25708));
                                        _41336 = 0.0;
                                        _41335 = 0.0;
                                        for (int _41334 = 0; _41334 < _25672; )
                                        {
                                            float _25727 = (float(_41334) + 0.5) * _25716;
                                            float _25734 = 1.0 - (0.5 * _25727);
                                            float2 _25744 = fast::clamp(_25629 + ((_41338 * sqrt(_25727)) * _25706), _25655.xy, _25655.zw);
                                            _41338 = float2((_41338.x * (-0.7373688220977783203125)) - (_41338.y * 0.675490319728851318359375), (_41338.x * 0.675490319728851318359375) + (_41338.y * (-0.7373688220977783203125)));
                                            _41336 += _25734;
                                            _41335 += (_25734 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_25744, _25558).xy, _25558));
                                            _41334++;
                                            continue;
                                        }
                                        _41337 = _41335 / _41336;
                                        break;
                                    }
                                    float _41333;
                                    do
                                    {
                                        int _25820 = int(_458._m22.z);
                                        if (_25820 <= 0)
                                        {
                                            _41333 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25629, _25655.xy, _25655.zw), _25558).xy, _25558);
                                            break;
                                        }
                                        float2 _25843 = (_25629 / _458._m22.xy) + float2(0.5);
                                        float2 _25844 = floor(_25843);
                                        float2 _25849 = _25843 - _25844;
                                        float2 _25852 = _25844 - float2(0.5);
                                        bool _25856 = _25820 == 1;
                                        if (_25856)
                                        {
                                            float2 _25859 = _25849 * 2.0;
                                            _25804[0] = float2(3.0) - _25859;
                                            _25804[1] = float2(1.0) + _25859;
                                            _25805[0] = ((float2(2.0) - _25849) / _25804[0]) - float2(1.0);
                                            _25805[1] = (_25849 / _25804[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25886 = _25849 * 3.0;
                                            _25804[0] = float2(4.0) - _25886;
                                            _25804[1] = float2(7.0);
                                            _25804[2] = float2(1.0) + _25886;
                                            _25805[0] = ((float2(3.0) - (_25849 * 2.0)) / _25804[0]) - float2(2.0);
                                            _25805[1] = (float2(3.0) + _25849) / _25804[1];
                                            _25805[2] = (_25849 / _25804[2]) + float2(2.0);
                                        }
                                        int _43903 = _25856 ? 2 : 3;
                                        int _41323;
                                        float _41326;
                                        _41326 = 0.0;
                                        _41323 = 0;
                                        float _41332;
                                        for (; _41323 < _43903; _41326 = _41332, _41323++)
                                        {
                                            _41332 = _41326;
                                            for (int _41329 = 0; _41329 < _43903; )
                                            {
                                                _41332 += ((_25804[_41329].x * _25804[_41323].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25852 + float2(_25805[_41329].x, _25805[_41323].y)), _25655.xy, _25655.zw), _25558).xy, _25558));
                                                _41329++;
                                                continue;
                                            }
                                        }
                                        _41333 = _41326 * (_25856 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41337 = _41333;
                                    break;
                                } while(false);
                                _41339 = _41337;
                                break;
                            } while(false);
                            _24868 = _41308 + ((_41309 - _25495) * _41339);
                        }
                        _41362 = _41308;
                        break;
                    } while(false);
                    _41363 = _41362;
                }
                else
                {
                    float _25988 = (1200.0 / _23021) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                    float _25995 = (-_25988) * _25988;
                    _41363 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25995 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25995 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25995 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25995 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25995 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25995 * 0.13495276868343353271484375));
                }
                float _23142 = dot(_7141, _7123);
                _41582 = _23095 + ((_41363 * _7185) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23142) * fast::clamp(0.300000011920928955078125 - _23142, 0.0, 1.0)) * _41260) * 2.0));
            }
            else
            {
                _41582 = _23095;
            }
            float3 _41581;
            float3 _41616;
            if (_458._m13.w > 0.5)
            {
                float2 _26060 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _26088 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _26060.y) * _458._m13.x) + _26060.x);
                uint _26090 = _26088 >> uint(2);
                uint _26092 = _26088 & 3u;
                uint _26096 = _4380._m0[_26090][_26092] & 65535u;
                uint _26098 = _4380._m0[_26090][_26092] >> uint(16);
                float3 _41583;
                float3 _41647;
                _41647 = _23108;
                _41583 = _41582;
                float3 _23228;
                spvUnsafeArray<float2, 3> _26662;
                spvUnsafeArray<float2, 3> _26663;
                spvUnsafeArray<float2, 3> _27025;
                spvUnsafeArray<float2, 3> _27026;
                spvUnsafeArray<float2, 3> _28129;
                spvUnsafeArray<float2, 3> _28130;
                spvUnsafeArray<float2, 3> _28492;
                spvUnsafeArray<float2, 3> _28493;
                spvUnsafeArray<float2, 3> _29192;
                spvUnsafeArray<float2, 3> _29193;
                spvUnsafeArray<float2, 3> _29555;
                spvUnsafeArray<float2, 3> _29556;
                float3 _43567;
                for (uint _41395 = _26096; _41395 < (_26096 + _26098); _41647 = _23228, _41583 = _43567, _41395++)
                {
                    uint _26104 = _41395 / 3u;
                    uint _26117 = (_4401._m0[_26104 >> uint(2)][_26104 & 3u] >> ((_41395 - (_26104 * 3u)) * 10u)) & 1023u;
                    float3 _26134 = _4245._m0[_26117].xyz - in.m_4252;
                    float _26137 = dot(_26134, _26134);
                    float _26141 = _26137 * _4245._m0[_26117].w;
                    float _26146 = fast::clamp(1.0 - (_26141 * _26141), 0.0, 1.0);
                    float3 _26151 = _26134 * rsqrt(fast::max(_26137, 9.9999999392252902907785028219223e-09));
                    float _26169 = fast::clamp((dot(-_26151, _4287._m0[_26117].xyz) * _4279._m0[_26117].w) + _4287._m0[_26117].w, 0.0, 1.0);
                    float3 _26182 = _4279._m0[_26117].xyz * ((((_26146 * _26146) * _26169) * _26169) / fast::max(_26137, 9.9999997473787516355514526367188e-05));
                    float _41711;
                    if (_7146)
                    {
                        float _41710;
                        do
                        {
                            uint _26220 = uint(_458._m21.z);
                            if (_26117 < _26220)
                            {
                                float _26242 = _458._m26[_26117].z * fast::max((_458._m15[_26117] * float4(in.m_4252, 1.0)).w, 0.0);
                                float4 _26266 = _458._m15[_26117] * float4((in.m_4252 + (_7141 * (_26242 * _458._m25.x))) + (_26151 * (_26242 * _458._m25.y)), 1.0);
                                float _26268 = _26266.w;
                                if (_26268 <= 0.0)
                                {
                                    _41710 = 1.0;
                                    break;
                                }
                                float3 _26277 = _26266.xyz / float3(_26268);
                                float _26279 = _26277.x;
                                bool _26280 = _26279 < 0.0;
                                bool _26287;
                                if (!_26280)
                                {
                                    _26287 = _26279 > 1.0;
                                }
                                else
                                {
                                    _26287 = _26280;
                                }
                                bool _26294;
                                if (!_26287)
                                {
                                    _26294 = _26277.y < 0.0;
                                }
                                else
                                {
                                    _26294 = _26287;
                                }
                                bool _26301;
                                if (!_26294)
                                {
                                    _26301 = _26277.y > 1.0;
                                }
                                else
                                {
                                    _26301 = _26294;
                                }
                                bool _26308;
                                if (!_26301)
                                {
                                    _26308 = _26277.z > 1.0;
                                }
                                else
                                {
                                    _26308 = _26301;
                                }
                                if (_26308)
                                {
                                    _41710 = 1.0;
                                    break;
                                }
                                float _26314 = _26277.z;
                                float2 _26487 = _458._m26[_26117].xy + (_26277.xy * _458._m23.zw);
                                float2 _26500 = _458._m22.xy * 0.5;
                                float4 _26513 = float4(_458._m26[_26117].xy + _26500, (_458._m26[_26117].xy + _458._m23.zw) - _26500);
                                float _41708;
                                do
                                {
                                    int _26530 = int(_458._m25.z);
                                    if (_26530 > 0)
                                    {
                                        float2 _26564 = _458._m22.xy * _458._m25.w;
                                        float _26566 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26574 = 1.0 / float(_26530);
                                        float _41706;
                                        float _41707;
                                        float2 _41709;
                                        _41709 = float2(cos(_26566), sin(_26566));
                                        _41707 = 0.0;
                                        _41706 = 0.0;
                                        for (int _41705 = 0; _41705 < _26530; )
                                        {
                                            float _26585 = (float(_41705) + 0.5) * _26574;
                                            float2 _26589 = _41709 * sqrt(_26585);
                                            float _26592 = 1.0 - (0.5 * _26585);
                                            _41709 = float2((_41709.x * (-0.7373688220977783203125)) - (_41709.y * 0.675490319728851318359375), (_41709.x * 0.675490319728851318359375) + (_41709.y * (-0.7373688220977783203125)));
                                            _41707 += _26592;
                                            _41706 += (_26592 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26487 + (_26589 * _26564), _26513.xy, _26513.zw), _26314).xy, _26314));
                                            _41705++;
                                            continue;
                                        }
                                        _41708 = _41706 / _41707;
                                        break;
                                    }
                                    float _41704;
                                    do
                                    {
                                        int _26678 = int(_458._m22.z);
                                        if (_26678 <= 0)
                                        {
                                            float2 _26688 = fast::clamp(_26487, _26513.xy, _26513.zw);
                                            _41704 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_26688, _26314).xy, _26314);
                                            break;
                                        }
                                        float2 _26701 = (_26487 / _458._m22.xy) + float2(0.5);
                                        float2 _26702 = floor(_26701);
                                        float2 _26707 = _26701 - _26702;
                                        float2 _26710 = _26702 - float2(0.5);
                                        bool _26714 = _26678 == 1;
                                        if (_26714)
                                        {
                                            float2 _26717 = _26707 * 2.0;
                                            _26662[0] = float2(3.0) - _26717;
                                            _26662[1] = float2(1.0) + _26717;
                                            _26663[0] = ((float2(2.0) - _26707) / _26662[0]) - float2(1.0);
                                            _26663[1] = (_26707 / _26662[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26744 = _26707 * 3.0;
                                            _26662[0] = float2(4.0) - _26744;
                                            _26662[1] = float2(7.0);
                                            _26662[2] = float2(1.0) + _26744;
                                            _26663[0] = ((float2(3.0) - (_26707 * 2.0)) / _26662[0]) - float2(2.0);
                                            _26663[1] = (float2(3.0) + _26707) / _26662[1];
                                            _26663[2] = (_26707 / _26662[2]) + float2(2.0);
                                        }
                                        int _43905 = _26714 ? 2 : 3;
                                        int _41694;
                                        float _41697;
                                        _41697 = 0.0;
                                        _41694 = 0;
                                        float _41703;
                                        for (; _41694 < _43905; _41697 = _41703, _41694++)
                                        {
                                            _41703 = _41697;
                                            for (int _41700 = 0; _41700 < _43905; )
                                            {
                                                _41703 += ((_26662[_41700].x * _26662[_41694].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_26710 + float2(_26663[_41700].x, _26663[_41694].y)), _26513.xy, _26513.zw), _26314).xy, _26314));
                                                _41700++;
                                                continue;
                                            }
                                        }
                                        _41704 = _41697 * (_26714 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41708 = _41704;
                                    break;
                                } while(false);
                                _41710 = _41708;
                                break;
                            }
                            uint _26326 = _26117 - _26220;
                            if (_26326 >= uint(_458._m21.w))
                            {
                                _41710 = 1.0;
                                break;
                            }
                            float _26347 = _458._m27[_26326].w * length(in.m_4252 - _458._m27[_26326].xyz);
                            float3 _26365 = ((in.m_4252 + (_7141 * (_26347 * _458._m25.x))) + (_26151 * (_26347 * _458._m25.y))) - _458._m27[_26326].xyz;
                            float3 _26367 = abs(_26365);
                            float _26369 = _26367.x;
                            float _26371 = _26367.y;
                            bool _26372 = _26369 >= _26371;
                            bool _26380;
                            if (_26372)
                            {
                                _26380 = _26369 >= _26367.z;
                            }
                            else
                            {
                                _26380 = _26372;
                            }
                            float _41674;
                            int _41676;
                            if (_26380)
                            {
                                _41676 = (_26365.x > 0.0) ? 0 : 1;
                                _41674 = _26369;
                            }
                            else
                            {
                                float _26392 = _26367.z;
                                bool _26393 = _26371 >= _26392;
                                int _41677;
                                if (_26393)
                                {
                                    _41677 = (_26365.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41677 = (_26365.z > 0.0) ? 4 : 5;
                                }
                                _41676 = _41677;
                                _41674 = _26393 ? _26371 : _26392;
                            }
                            if (_41674 <= 0.0)
                            {
                                _41710 = 1.0;
                                break;
                            }
                            float2 _26430 = float2(dot(_26365, _1449[_41676]), dot(_26365, _1458[_41676])) / float2(_41674 * _458._m24.z);
                            float _26437 = _458._m28[_26326].z + (_458._m28[_26326].w / _41674);
                            if (_26437 > 1.0)
                            {
                                _41710 = 1.0;
                                break;
                            }
                            float2 _26455 = _458._m28[_26326].xy + (float2(float(spvSMod(_41676, 3)), float(_41676 / 3)) * _458._m24.xy);
                            float2 _26850 = _26455 + (float2(0.5 + (0.5 * _26430.x), 0.5 - (0.5 * _26430.y)) * _458._m24.xy);
                            float2 _26863 = _458._m22.xy * 0.5;
                            float4 _26876 = float4(_26455 + _26863, (_26455 + _458._m24.xy) - _26863);
                            float _41692;
                            do
                            {
                                int _26893 = int(_458._m25.z);
                                if (_26893 > 0)
                                {
                                    float2 _26927 = _458._m22.xy * _458._m25.w;
                                    float _26929 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26937 = 1.0 / float(_26893);
                                    float _41690;
                                    float _41691;
                                    float2 _41693;
                                    _41693 = float2(cos(_26929), sin(_26929));
                                    _41691 = 0.0;
                                    _41690 = 0.0;
                                    for (int _41689 = 0; _41689 < _26893; )
                                    {
                                        float _26948 = (float(_41689) + 0.5) * _26937;
                                        float2 _26952 = _41693 * sqrt(_26948);
                                        float _26955 = 1.0 - (0.5 * _26948);
                                        _41693 = float2((_41693.x * (-0.7373688220977783203125)) - (_41693.y * 0.675490319728851318359375), (_41693.x * 0.675490319728851318359375) + (_41693.y * (-0.7373688220977783203125)));
                                        _41691 += _26955;
                                        _41690 += (_26955 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26850 + (_26952 * _26927), _26876.xy, _26876.zw), _26437).xy, _26437));
                                        _41689++;
                                        continue;
                                    }
                                    _41692 = _41690 / _41691;
                                    break;
                                }
                                float _41688;
                                do
                                {
                                    int _27041 = int(_458._m22.z);
                                    if (_27041 <= 0)
                                    {
                                        _41688 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26850, _26876.xy, _26876.zw), _26437).xy, _26437);
                                        break;
                                    }
                                    float2 _27064 = (_26850 / _458._m22.xy) + float2(0.5);
                                    float2 _27065 = floor(_27064);
                                    float2 _27070 = _27064 - _27065;
                                    float2 _27073 = _27065 - float2(0.5);
                                    bool _27077 = _27041 == 1;
                                    if (_27077)
                                    {
                                        float2 _27080 = _27070 * 2.0;
                                        _27025[0] = float2(3.0) - _27080;
                                        _27025[1] = float2(1.0) + _27080;
                                        _27026[0] = ((float2(2.0) - _27070) / _27025[0]) - float2(1.0);
                                        _27026[1] = (_27070 / _27025[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27107 = _27070 * 3.0;
                                        _27025[0] = float2(4.0) - _27107;
                                        _27025[1] = float2(7.0);
                                        _27025[2] = float2(1.0) + _27107;
                                        _27026[0] = ((float2(3.0) - (_27070 * 2.0)) / _27025[0]) - float2(2.0);
                                        _27026[1] = (float2(3.0) + _27070) / _27025[1];
                                        _27026[2] = (_27070 / _27025[2]) + float2(2.0);
                                    }
                                    int _43908 = _27077 ? 2 : 3;
                                    int _41678;
                                    float _41681;
                                    _41681 = 0.0;
                                    _41678 = 0;
                                    float _41687;
                                    for (; _41678 < _43908; _41681 = _41687, _41678++)
                                    {
                                        _41687 = _41681;
                                        for (int _41684 = 0; _41684 < _43908; )
                                        {
                                            _41687 += ((_27025[_41684].x * _27025[_41678].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_27073 + float2(_27026[_41684].x, _27026[_41678].y)), _26876.xy, _26876.zw), _26437).xy, _26437));
                                            _41684++;
                                            continue;
                                        }
                                    }
                                    _41688 = _41681 * (_27077 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41692 = _41688;
                                break;
                            } while(false);
                            _41710 = _41692;
                            break;
                        } while(false);
                        _41711 = _41710;
                    }
                    else
                    {
                        _41711 = 1.0;
                    }
                    float _23192 = dot(_41270, _26151);
                    float3 _23196 = float3(dot(_41268, _26151), _23192, dot(_41272, _26151));
                    float3 _41714;
                    if (_22997)
                    {
                        float3 _27211 = fast::clamp(_23196, float3(-1.0), float3(1.0));
                        float3 _27218 = sqrt(fast::max(float3(1.0) - (_27211 * _27211), float3(0.0)));
                        float3 _41713;
                        _41713 = float3(0.0);
                        for (int _41712 = 0; _41712 < 2; )
                        {
                            _41713 += ((((fast::max(_27211, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_27211 * _4748[_41712]) - (_27218 * _4755[_41712]), float3(0.0)) + fast::max((_27211 * _4748[_41712]) + (_27218 * _4755[_41712]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_27211 * _4761[_41712]) - (_27218 * _4768[_41712]), float3(0.0)) + fast::max((_27211 * _4761[_41712]) + (_27218 * _4768[_41712]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41712 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41712++;
                            continue;
                        }
                        _41714 = mix(fast::max(_23196, float3(0.0)), _41713, _22981);
                    }
                    else
                    {
                        _41714 = float3(fast::max(_23192, 0.0));
                    }
                    float3 _23215 = _41583 + ((_41714 * _26182) * _41711);
                    float3 _41762;
                    do
                    {
                        float3 _27328 = fast::normalize(_26151 + _7130);
                        float _27332 = fast::clamp(dot(_41259, _26151), 0.0, 1.0);
                        if (_27332 <= 0.0)
                        {
                            _41762 = float3(0.0);
                            break;
                        }
                        float _27340 = fast::clamp(dot(_41259, _27328), 0.0, 1.0);
                        float _27351 = fast::clamp(_41257 * _4495._m2.x, 0.04500000178813934326171875, 1.0);
                        float _27354 = _27351 * _27351;
                        float _27414 = _27354 * _27354;
                        float _27417 = _27340 * _27340;
                        float _27421 = (_27417 * (_27414 - 1.0)) + 1.0;
                        float _27439 = _22967 * _22967;
                        float _27441 = 1.0 - _27414;
                        float _27450 = _27332 * _27332;
                        float _27362 = (_27414 / ((3.1415927410125732421875 * _27421) * _27421)) * (0.5 / fast::max((_27332 * sqrt((_27439 * _27441) + _27414)) + (_22967 * sqrt((_27450 * _27441) + _27414)), 9.9999997473787516355514526367188e-06));
                        float _41761;
                        if (_4495._m2.w > 0.5)
                        {
                            float _27371 = fast::clamp(_41257 * _4495._m2.y, 0.04500000178813934326171875, 1.0);
                            float _27374 = _27371 * _27371;
                            float _27469 = _27374 * _27374;
                            float _27476 = (_27417 * (_27469 - 1.0)) + 1.0;
                            float _27496 = 1.0 - _27469;
                            _41761 = mix(_27362, (_27469 / ((3.1415927410125732421875 * _27476) * _27476)) * (0.5 / fast::max((_27332 * sqrt((_27439 * _27496) + _27469)) + (_22967 * sqrt((_27450 * _27496) + _27469)), 9.9999997473787516355514526367188e-06)), _4495._m2.z);
                        }
                        else
                        {
                            _41761 = _27362;
                        }
                        _41762 = (_22975 + ((float3(1.0) - _22975) * powr(1.0 - fast::clamp(dot(_7130, _27328), 0.0, 1.0), 5.0))) * ((_41761 * 3.1415927410125732421875) * _27332);
                        break;
                    } while(false);
                    _23228 = _41647 + ((_41762 * _26182) * _41711);
                    bool _23237;
                    if (_23007)
                    {
                        _23237 = dot(_7141, _26151) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _23237 = _23007;
                    }
                    if (_23237)
                    {
                        float3 _41906;
                        if (_7146)
                        {
                            float3 _41905;
                            do
                            {
                                if (_26117 >= uint(_458._m21.z + _458._m21.w))
                                {
                                    float _27613 = (1200.0 / _23021) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                                    float _27620 = (-_27613) * _27613;
                                    _41905 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27620 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27620 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27620 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27620 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27620 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27620 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27687;
                                bool _27690;
                                float3 _27558 = in.m_4252 - (_7141 * 0.0040000001899898052215576171875);
                                float3 _27562 = _27558 + (_26151 * 0.0199999995529651641845703125);
                                float _41824;
                                do
                                {
                                    _27687 = uint(_458._m21.z);
                                    _27690 = _26117 < _27687;
                                    if (_27690)
                                    {
                                        float _27709 = _458._m26[_26117].z * fast::max((_458._m15[_26117] * float4(_27562, 1.0)).w, 0.0);
                                        float4 _27733 = _458._m15[_26117] * float4((_27562 + (_7141 * (_27709 * _458._m25.x))) + (_26151 * (_27709 * _458._m25.y)), 1.0);
                                        float _27735 = _27733.w;
                                        if (_27735 <= 0.0)
                                        {
                                            _41824 = 1.0;
                                            break;
                                        }
                                        float3 _27744 = _27733.xyz / float3(_27735);
                                        float _27746 = _27744.x;
                                        bool _27747 = _27746 < 0.0;
                                        bool _27754;
                                        if (!_27747)
                                        {
                                            _27754 = _27746 > 1.0;
                                        }
                                        else
                                        {
                                            _27754 = _27747;
                                        }
                                        bool _27761;
                                        if (!_27754)
                                        {
                                            _27761 = _27744.y < 0.0;
                                        }
                                        else
                                        {
                                            _27761 = _27754;
                                        }
                                        bool _27768;
                                        if (!_27761)
                                        {
                                            _27768 = _27744.y > 1.0;
                                        }
                                        else
                                        {
                                            _27768 = _27761;
                                        }
                                        bool _27775;
                                        if (!_27768)
                                        {
                                            _27775 = _27744.z > 1.0;
                                        }
                                        else
                                        {
                                            _27775 = _27768;
                                        }
                                        if (_27775)
                                        {
                                            _41824 = 1.0;
                                            break;
                                        }
                                        float _27781 = _27744.z;
                                        float2 _27954 = _458._m26[_26117].xy + (_27744.xy * _458._m23.zw);
                                        float2 _27967 = _458._m22.xy * 0.5;
                                        float4 _27980 = float4(_458._m26[_26117].xy + _27967, (_458._m26[_26117].xy + _458._m23.zw) - _27967);
                                        float _41822;
                                        do
                                        {
                                            int _27997 = int(_458._m25.z);
                                            if (_27997 > 0)
                                            {
                                                float2 _28031 = _458._m22.xy * _458._m25.w;
                                                float _28033 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28041 = 1.0 / float(_27997);
                                                float _41820;
                                                float _41821;
                                                float2 _41823;
                                                _41823 = float2(cos(_28033), sin(_28033));
                                                _41821 = 0.0;
                                                _41820 = 0.0;
                                                for (int _41819 = 0; _41819 < _27997; )
                                                {
                                                    float _28052 = (float(_41819) + 0.5) * _28041;
                                                    float2 _28056 = _41823 * sqrt(_28052);
                                                    float _28059 = 1.0 - (0.5 * _28052);
                                                    _41823 = float2((_41823.x * (-0.7373688220977783203125)) - (_41823.y * 0.675490319728851318359375), (_41823.x * 0.675490319728851318359375) + (_41823.y * (-0.7373688220977783203125)));
                                                    _41821 += _28059;
                                                    _41820 += (_28059 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27954 + (_28056 * _28031), _27980.xy, _27980.zw), _27781).xy, _27781));
                                                    _41819++;
                                                    continue;
                                                }
                                                _41822 = _41820 / _41821;
                                                break;
                                            }
                                            float _41818;
                                            do
                                            {
                                                int _28145 = int(_458._m22.z);
                                                if (_28145 <= 0)
                                                {
                                                    _41818 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27954, _27980.xy, _27980.zw), _27781).xy, _27781);
                                                    break;
                                                }
                                                float2 _28168 = (_27954 / _458._m22.xy) + float2(0.5);
                                                float2 _28169 = floor(_28168);
                                                float2 _28174 = _28168 - _28169;
                                                float2 _28177 = _28169 - float2(0.5);
                                                bool _28181 = _28145 == 1;
                                                if (_28181)
                                                {
                                                    float2 _28184 = _28174 * 2.0;
                                                    _28129[0] = float2(3.0) - _28184;
                                                    _28129[1] = float2(1.0) + _28184;
                                                    _28130[0] = ((float2(2.0) - _28174) / _28129[0]) - float2(1.0);
                                                    _28130[1] = (_28174 / _28129[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _28211 = _28174 * 3.0;
                                                    _28129[0] = float2(4.0) - _28211;
                                                    _28129[1] = float2(7.0);
                                                    _28129[2] = float2(1.0) + _28211;
                                                    _28130[0] = ((float2(3.0) - (_28174 * 2.0)) / _28129[0]) - float2(2.0);
                                                    _28130[1] = (float2(3.0) + _28174) / _28129[1];
                                                    _28130[2] = (_28174 / _28129[2]) + float2(2.0);
                                                }
                                                int _43910 = _28181 ? 2 : 3;
                                                int _41808;
                                                float _41811;
                                                _41811 = 0.0;
                                                _41808 = 0;
                                                float _41817;
                                                for (; _41808 < _43910; _41811 = _41817, _41808++)
                                                {
                                                    _41817 = _41811;
                                                    for (int _41814 = 0; _41814 < _43910; )
                                                    {
                                                        _41817 += ((_28129[_41814].x * _28129[_41808].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28177 + float2(_28130[_41814].x, _28130[_41808].y)), _27980.xy, _27980.zw), _27781).xy, _27781));
                                                        _41814++;
                                                        continue;
                                                    }
                                                }
                                                _41818 = _41811 * (_28181 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41822 = _41818;
                                            break;
                                        } while(false);
                                        _41824 = _41822;
                                        break;
                                    }
                                    uint _27793 = _26117 - _27687;
                                    if (_27793 >= uint(_458._m21.w))
                                    {
                                        _41824 = 1.0;
                                        break;
                                    }
                                    float _27814 = _458._m27[_27793].w * length(_27562 - _458._m27[_27793].xyz);
                                    float3 _27832 = ((_27562 + (_7141 * (_27814 * _458._m25.x))) + (_26151 * (_27814 * _458._m25.y))) - _458._m27[_27793].xyz;
                                    float3 _27834 = abs(_27832);
                                    float _27836 = _27834.x;
                                    float _27838 = _27834.y;
                                    bool _27839 = _27836 >= _27838;
                                    bool _27847;
                                    if (_27839)
                                    {
                                        _27847 = _27836 >= _27834.z;
                                    }
                                    else
                                    {
                                        _27847 = _27839;
                                    }
                                    float _41788;
                                    int _41790;
                                    if (_27847)
                                    {
                                        _41790 = (_27832.x > 0.0) ? 0 : 1;
                                        _41788 = _27836;
                                    }
                                    else
                                    {
                                        float _27859 = _27834.z;
                                        bool _27860 = _27838 >= _27859;
                                        int _41791;
                                        if (_27860)
                                        {
                                            _41791 = (_27832.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41791 = (_27832.z > 0.0) ? 4 : 5;
                                        }
                                        _41790 = _41791;
                                        _41788 = _27860 ? _27838 : _27859;
                                    }
                                    if (_41788 <= 0.0)
                                    {
                                        _41824 = 1.0;
                                        break;
                                    }
                                    float2 _27897 = float2(dot(_27832, _1449[_41790]), dot(_27832, _1458[_41790])) / float2(_41788 * _458._m24.z);
                                    float _27904 = _458._m28[_27793].z + (_458._m28[_27793].w / _41788);
                                    if (_27904 > 1.0)
                                    {
                                        _41824 = 1.0;
                                        break;
                                    }
                                    float2 _27922 = _458._m28[_27793].xy + (float2(float(spvSMod(_41790, 3)), float(_41790 / 3)) * _458._m24.xy);
                                    float2 _28317 = _27922 + (float2(0.5 + (0.5 * _27897.x), 0.5 - (0.5 * _27897.y)) * _458._m24.xy);
                                    float2 _28330 = _458._m22.xy * 0.5;
                                    float4 _28343 = float4(_27922 + _28330, (_27922 + _458._m24.xy) - _28330);
                                    float _41806;
                                    do
                                    {
                                        int _28360 = int(_458._m25.z);
                                        if (_28360 > 0)
                                        {
                                            float2 _28394 = _458._m22.xy * _458._m25.w;
                                            float _28396 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _28404 = 1.0 / float(_28360);
                                            float _41804;
                                            float _41805;
                                            float2 _41807;
                                            _41807 = float2(cos(_28396), sin(_28396));
                                            _41805 = 0.0;
                                            _41804 = 0.0;
                                            for (int _41803 = 0; _41803 < _28360; )
                                            {
                                                float _28415 = (float(_41803) + 0.5) * _28404;
                                                float2 _28419 = _41807 * sqrt(_28415);
                                                float _28422 = 1.0 - (0.5 * _28415);
                                                _41807 = float2((_41807.x * (-0.7373688220977783203125)) - (_41807.y * 0.675490319728851318359375), (_41807.x * 0.675490319728851318359375) + (_41807.y * (-0.7373688220977783203125)));
                                                _41805 += _28422;
                                                _41804 += (_28422 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28317 + (_28419 * _28394), _28343.xy, _28343.zw), _27904).xy, _27904));
                                                _41803++;
                                                continue;
                                            }
                                            _41806 = _41804 / _41805;
                                            break;
                                        }
                                        float _41802;
                                        do
                                        {
                                            int _28508 = int(_458._m22.z);
                                            if (_28508 <= 0)
                                            {
                                                _41802 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28317, _28343.xy, _28343.zw), _27904).xy, _27904);
                                                break;
                                            }
                                            float2 _28531 = (_28317 / _458._m22.xy) + float2(0.5);
                                            float2 _28532 = floor(_28531);
                                            float2 _28537 = _28531 - _28532;
                                            float2 _28540 = _28532 - float2(0.5);
                                            bool _28544 = _28508 == 1;
                                            if (_28544)
                                            {
                                                float2 _28547 = _28537 * 2.0;
                                                _28492[0] = float2(3.0) - _28547;
                                                _28492[1] = float2(1.0) + _28547;
                                                _28493[0] = ((float2(2.0) - _28537) / _28492[0]) - float2(1.0);
                                                _28493[1] = (_28537 / _28492[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28574 = _28537 * 3.0;
                                                _28492[0] = float2(4.0) - _28574;
                                                _28492[1] = float2(7.0);
                                                _28492[2] = float2(1.0) + _28574;
                                                _28493[0] = ((float2(3.0) - (_28537 * 2.0)) / _28492[0]) - float2(2.0);
                                                _28493[1] = (float2(3.0) + _28537) / _28492[1];
                                                _28493[2] = (_28537 / _28492[2]) + float2(2.0);
                                            }
                                            int _43913 = _28544 ? 2 : 3;
                                            int _41792;
                                            float _41795;
                                            _41795 = 0.0;
                                            _41792 = 0;
                                            float _41801;
                                            for (; _41792 < _43913; _41795 = _41801, _41792++)
                                            {
                                                _41801 = _41795;
                                                for (int _41798 = 0; _41798 < _43913; )
                                                {
                                                    _41801 += ((_28492[_41798].x * _28492[_41792].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28540 + float2(_28493[_41798].x, _28493[_41792].y)), _28343.xy, _28343.zw), _27904).xy, _27904));
                                                    _41798++;
                                                    continue;
                                                }
                                            }
                                            _41802 = _41795 * (_28544 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41806 = _41802;
                                        break;
                                    } while(false);
                                    _41824 = _41806;
                                    break;
                                } while(false);
                                if (_41824 <= 0.0)
                                {
                                    _41905 = float3(0.0);
                                    break;
                                }
                                float3 _41826;
                                float3 _41827;
                                _41827 = float3(1.0);
                                _41826 = float3(0.0);
                                float3 _27596;
                                float3 _28712;
                                for (int _41825 = 0; _41825 < 4; _41827 = _28712, _41826 = _27596, _41825++)
                                {
                                    float _28676 = (_4601[_41825] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                                    float _28683 = (-_28676) * _28676;
                                    _28712 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28683 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28683 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28683 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28683 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28683 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28683 * 0.13495276868343353271484375));
                                    float3 _27589 = _27558 + (_26151 * _4601[_41825]);
                                    float _41864;
                                    do
                                    {
                                        if (_27690)
                                        {
                                            float _28772 = _458._m26[_26117].z * fast::max((_458._m15[_26117] * float4(_27589, 1.0)).w, 0.0);
                                            float4 _28796 = _458._m15[_26117] * float4((_27589 + (_7141 * (_28772 * _458._m25.x))) + (_26151 * (_28772 * _458._m25.y)), 1.0);
                                            float _28798 = _28796.w;
                                            if (_28798 <= 0.0)
                                            {
                                                _41864 = 1.0;
                                                break;
                                            }
                                            float3 _28807 = _28796.xyz / float3(_28798);
                                            float _28809 = _28807.x;
                                            bool _28810 = _28809 < 0.0;
                                            bool _28817;
                                            if (!_28810)
                                            {
                                                _28817 = _28809 > 1.0;
                                            }
                                            else
                                            {
                                                _28817 = _28810;
                                            }
                                            bool _28824;
                                            if (!_28817)
                                            {
                                                _28824 = _28807.y < 0.0;
                                            }
                                            else
                                            {
                                                _28824 = _28817;
                                            }
                                            bool _28831;
                                            if (!_28824)
                                            {
                                                _28831 = _28807.y > 1.0;
                                            }
                                            else
                                            {
                                                _28831 = _28824;
                                            }
                                            bool _28838;
                                            if (!_28831)
                                            {
                                                _28838 = _28807.z > 1.0;
                                            }
                                            else
                                            {
                                                _28838 = _28831;
                                            }
                                            if (_28838)
                                            {
                                                _41864 = 1.0;
                                                break;
                                            }
                                            float _28844 = _28807.z;
                                            float2 _29017 = _458._m26[_26117].xy + (_28807.xy * _458._m23.zw);
                                            float2 _29030 = _458._m22.xy * 0.5;
                                            float4 _29043 = float4(_458._m26[_26117].xy + _29030, (_458._m26[_26117].xy + _458._m23.zw) - _29030);
                                            float _41862;
                                            do
                                            {
                                                int _29060 = int(_458._m25.z);
                                                if (_29060 > 0)
                                                {
                                                    float2 _29094 = _458._m22.xy * _458._m25.w;
                                                    float _29096 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29104 = 1.0 / float(_29060);
                                                    float _41860;
                                                    float _41861;
                                                    float2 _41863;
                                                    _41863 = float2(cos(_29096), sin(_29096));
                                                    _41861 = 0.0;
                                                    _41860 = 0.0;
                                                    for (int _41859 = 0; _41859 < _29060; )
                                                    {
                                                        float _29115 = (float(_41859) + 0.5) * _29104;
                                                        float2 _29119 = _41863 * sqrt(_29115);
                                                        float _29122 = 1.0 - (0.5 * _29115);
                                                        _41863 = float2((_41863.x * (-0.7373688220977783203125)) - (_41863.y * 0.675490319728851318359375), (_41863.x * 0.675490319728851318359375) + (_41863.y * (-0.7373688220977783203125)));
                                                        _41861 += _29122;
                                                        _41860 += (_29122 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29017 + (_29119 * _29094), _29043.xy, _29043.zw), _28844).xy, _28844));
                                                        _41859++;
                                                        continue;
                                                    }
                                                    _41862 = _41860 / _41861;
                                                    break;
                                                }
                                                float _41858;
                                                do
                                                {
                                                    int _29208 = int(_458._m22.z);
                                                    if (_29208 <= 0)
                                                    {
                                                        _41858 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29017, _29043.xy, _29043.zw), _28844).xy, _28844);
                                                        break;
                                                    }
                                                    float2 _29231 = (_29017 / _458._m22.xy) + float2(0.5);
                                                    float2 _29232 = floor(_29231);
                                                    float2 _29237 = _29231 - _29232;
                                                    float2 _29240 = _29232 - float2(0.5);
                                                    bool _29244 = _29208 == 1;
                                                    if (_29244)
                                                    {
                                                        float2 _29247 = _29237 * 2.0;
                                                        _29192[0] = float2(3.0) - _29247;
                                                        _29192[1] = float2(1.0) + _29247;
                                                        _29193[0] = ((float2(2.0) - _29237) / _29192[0]) - float2(1.0);
                                                        _29193[1] = (_29237 / _29192[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _29274 = _29237 * 3.0;
                                                        _29192[0] = float2(4.0) - _29274;
                                                        _29192[1] = float2(7.0);
                                                        _29192[2] = float2(1.0) + _29274;
                                                        _29193[0] = ((float2(3.0) - (_29237 * 2.0)) / _29192[0]) - float2(2.0);
                                                        _29193[1] = (float2(3.0) + _29237) / _29192[1];
                                                        _29193[2] = (_29237 / _29192[2]) + float2(2.0);
                                                    }
                                                    int _43915 = _29244 ? 2 : 3;
                                                    int _41848;
                                                    float _41851;
                                                    _41851 = 0.0;
                                                    _41848 = 0;
                                                    float _41857;
                                                    for (; _41848 < _43915; _41851 = _41857, _41848++)
                                                    {
                                                        _41857 = _41851;
                                                        for (int _41854 = 0; _41854 < _43915; )
                                                        {
                                                            _41857 += ((_29192[_41854].x * _29192[_41848].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29240 + float2(_29193[_41854].x, _29193[_41848].y)), _29043.xy, _29043.zw), _28844).xy, _28844));
                                                            _41854++;
                                                            continue;
                                                        }
                                                    }
                                                    _41858 = _41851 * (_29244 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41862 = _41858;
                                                break;
                                            } while(false);
                                            _41864 = _41862;
                                            break;
                                        }
                                        uint _28856 = _26117 - _27687;
                                        if (_28856 >= uint(_458._m21.w))
                                        {
                                            _41864 = 1.0;
                                            break;
                                        }
                                        float _28877 = _458._m27[_28856].w * length(_27589 - _458._m27[_28856].xyz);
                                        float3 _28895 = ((_27589 + (_7141 * (_28877 * _458._m25.x))) + (_26151 * (_28877 * _458._m25.y))) - _458._m27[_28856].xyz;
                                        float3 _28897 = abs(_28895);
                                        float _28899 = _28897.x;
                                        float _28901 = _28897.y;
                                        bool _28902 = _28899 >= _28901;
                                        bool _28910;
                                        if (_28902)
                                        {
                                            _28910 = _28899 >= _28897.z;
                                        }
                                        else
                                        {
                                            _28910 = _28902;
                                        }
                                        float _41828;
                                        int _41830;
                                        if (_28910)
                                        {
                                            _41830 = (_28895.x > 0.0) ? 0 : 1;
                                            _41828 = _28899;
                                        }
                                        else
                                        {
                                            float _28922 = _28897.z;
                                            bool _28923 = _28901 >= _28922;
                                            int _41831;
                                            if (_28923)
                                            {
                                                _41831 = (_28895.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41831 = (_28895.z > 0.0) ? 4 : 5;
                                            }
                                            _41830 = _41831;
                                            _41828 = _28923 ? _28901 : _28922;
                                        }
                                        if (_41828 <= 0.0)
                                        {
                                            _41864 = 1.0;
                                            break;
                                        }
                                        float2 _28960 = float2(dot(_28895, _1449[_41830]), dot(_28895, _1458[_41830])) / float2(_41828 * _458._m24.z);
                                        float _28967 = _458._m28[_28856].z + (_458._m28[_28856].w / _41828);
                                        if (_28967 > 1.0)
                                        {
                                            _41864 = 1.0;
                                            break;
                                        }
                                        float2 _28985 = _458._m28[_28856].xy + (float2(float(spvSMod(_41830, 3)), float(_41830 / 3)) * _458._m24.xy);
                                        float2 _29380 = _28985 + (float2(0.5 + (0.5 * _28960.x), 0.5 - (0.5 * _28960.y)) * _458._m24.xy);
                                        float2 _29393 = _458._m22.xy * 0.5;
                                        float4 _29406 = float4(_28985 + _29393, (_28985 + _458._m24.xy) - _29393);
                                        float _41846;
                                        do
                                        {
                                            int _29423 = int(_458._m25.z);
                                            if (_29423 > 0)
                                            {
                                                float2 _29457 = _458._m22.xy * _458._m25.w;
                                                float _29459 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _29467 = 1.0 / float(_29423);
                                                float _41844;
                                                float _41845;
                                                float2 _41847;
                                                _41847 = float2(cos(_29459), sin(_29459));
                                                _41845 = 0.0;
                                                _41844 = 0.0;
                                                for (int _41843 = 0; _41843 < _29423; )
                                                {
                                                    float _29478 = (float(_41843) + 0.5) * _29467;
                                                    float2 _29482 = _41847 * sqrt(_29478);
                                                    float _29485 = 1.0 - (0.5 * _29478);
                                                    _41847 = float2((_41847.x * (-0.7373688220977783203125)) - (_41847.y * 0.675490319728851318359375), (_41847.x * 0.675490319728851318359375) + (_41847.y * (-0.7373688220977783203125)));
                                                    _41845 += _29485;
                                                    _41844 += (_29485 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29380 + (_29482 * _29457), _29406.xy, _29406.zw), _28967).xy, _28967));
                                                    _41843++;
                                                    continue;
                                                }
                                                _41846 = _41844 / _41845;
                                                break;
                                            }
                                            float _41842;
                                            do
                                            {
                                                int _29571 = int(_458._m22.z);
                                                if (_29571 <= 0)
                                                {
                                                    _41842 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29380, _29406.xy, _29406.zw), _28967).xy, _28967);
                                                    break;
                                                }
                                                float2 _29594 = (_29380 / _458._m22.xy) + float2(0.5);
                                                float2 _29595 = floor(_29594);
                                                float2 _29600 = _29594 - _29595;
                                                float2 _29603 = _29595 - float2(0.5);
                                                bool _29607 = _29571 == 1;
                                                if (_29607)
                                                {
                                                    float2 _29610 = _29600 * 2.0;
                                                    _29555[0] = float2(3.0) - _29610;
                                                    _29555[1] = float2(1.0) + _29610;
                                                    _29556[0] = ((float2(2.0) - _29600) / _29555[0]) - float2(1.0);
                                                    _29556[1] = (_29600 / _29555[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29637 = _29600 * 3.0;
                                                    _29555[0] = float2(4.0) - _29637;
                                                    _29555[1] = float2(7.0);
                                                    _29555[2] = float2(1.0) + _29637;
                                                    _29556[0] = ((float2(3.0) - (_29600 * 2.0)) / _29555[0]) - float2(2.0);
                                                    _29556[1] = (float2(3.0) + _29600) / _29555[1];
                                                    _29556[2] = (_29600 / _29555[2]) + float2(2.0);
                                                }
                                                int _43918 = _29607 ? 2 : 3;
                                                int _41832;
                                                float _41835;
                                                _41835 = 0.0;
                                                _41832 = 0;
                                                float _41841;
                                                for (; _41832 < _43918; _41835 = _41841, _41832++)
                                                {
                                                    _41841 = _41835;
                                                    for (int _41838 = 0; _41838 < _43918; )
                                                    {
                                                        _41841 += ((_29555[_41838].x * _29555[_41832].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29603 + float2(_29556[_41838].x, _29556[_41832].y)), _29406.xy, _29406.zw), _28967).xy, _28967));
                                                        _41838++;
                                                        continue;
                                                    }
                                                }
                                                _41842 = _41835 * (_29607 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41846 = _41842;
                                            break;
                                        } while(false);
                                        _41864 = _41846;
                                        break;
                                    } while(false);
                                    _27596 = _41826 + ((_41827 - _28712) * _41864);
                                }
                                _41905 = _41826;
                                break;
                            } while(false);
                            _41906 = _41905;
                        }
                        else
                        {
                            float _29739 = (1200.0 / _23021) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _29746 = (-_29739) * _29739;
                            _41906 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29746 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29746 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29746 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29746 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29746 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29746 * 0.13495276868343353271484375));
                        }
                        float _23255 = dot(_7141, _26151);
                        _43567 = _23215 + ((_41906 * _26182) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23255) * fast::clamp(0.300000011920928955078125 - _23255, 0.0, 1.0)) * _41260) * 2.0));
                    }
                    else
                    {
                        _43567 = _23215;
                    }
                }
                _41616 = _41647;
                _41581 = _41583;
            }
            else
            {
                _41616 = _23108;
                _41581 = _41582;
            }
            float _23282 = fast::clamp(_41257 * mix(_4495._m2.x, _4495._m2.y, _4495._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _23286 = reflect(-_7130, _41259);
            bool _29800 = _458._m29.x > 0.5;
            float3 _41446;
            float3 _41456;
            if (_29800)
            {
                float _29894 = (_458._m29.z * _41259.x) - (_458._m29.w * _41259.z);
                float _29907 = (_458._m29.w * _41259.x) + (_458._m29.z * _41259.z);
                float _29925 = 1.09254801273345947265625 * _29894;
                spvUnsafeArray<float, 9> _37366 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41259.y, 0.48860299587249755859375 * _29907, 0.48860299587249755859375 * _29894, _29925 * _41259.y, (1.09254801273345947265625 * _41259.y) * _29907, 0.3153919875621795654296875 * (((3.0 * _29907) * _29907) - 1.0), _29925 * _29907, 0.546274006366729736328125 * ((_29894 * _29894) - (_41259.y * _41259.y)) });
                spvUnsafeArray<float, 9> _29839 = _37366;
                float3 _41431;
                _41431 = float3(0.0);
                for (int _41430 = 0; _41430 < 9; )
                {
                    _41431 += (_3220.read(uint2((int2(496, 256) + int2(_41430, 0))), 0).xyz * _29839[_41430]);
                    _41430++;
                    continue;
                }
                float _30020 = _23286.x;
                float _30025 = _23286.z;
                float2 _30057 = float2((precise::atan2((_458._m29.z * _30020) - (_458._m29.w * _30025), -((_458._m29.w * _30020) + (_458._m29.z * _30025))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23286.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29989 = _23282 * 5.0;
                int _29992 = min(int(_29989), 4);
                float2 _30078 = (_30057 * float2(_3277[_29992].zw)) - float2(0.5);
                float2 _30080 = floor(_30078);
                float2 _30083 = _30078 - _30080;
                int _30086 = int(_30080.x);
                int _30089 = int(_30080.y);
                int _41432;
                if (_30086 < 0)
                {
                    _41432 = _30086 + _3277[_29992].z;
                }
                else
                {
                    _41432 = _30086;
                }
                int _41433;
                if (_41432 >= _3277[_29992].z)
                {
                    _41433 = _41432 - _3277[_29992].z;
                }
                else
                {
                    _41433 = _41432;
                }
                int _30109 = _41433 + 1;
                int _43919 = (_30109 == _3277[_29992].z) ? 0 : _30109;
                int _30124 = min((_30089 + 1), (_3277[_29992].w - 1));
                int _30126 = max(_30089, 0);
                float3 _30179 = float3(_30083.x);
                int _29999 = _29992 + 1;
                float2 _30211 = (_30057 * float2(_3277[_29999].zw)) - float2(0.5);
                float2 _30213 = floor(_30211);
                float2 _30216 = _30211 - _30213;
                int _30219 = int(_30213.x);
                int _30222 = int(_30213.y);
                int _41439;
                if (_30219 < 0)
                {
                    _41439 = _30219 + _3277[_29999].z;
                }
                else
                {
                    _41439 = _30219;
                }
                int _41440;
                if (_41439 >= _3277[_29999].z)
                {
                    _41440 = _41439 - _3277[_29999].z;
                }
                else
                {
                    _41440 = _41439;
                }
                int _30242 = _41440 + 1;
                int _43920 = (_30242 == _3277[_29999].z) ? 0 : _30242;
                int _30257 = min((_30222 + 1), (_3277[_29999].w - 1));
                int _30259 = max(_30222, 0);
                float3 _30312 = float3(_30216.x);
                float3 _30014 = mix(mix(mix(_3220.read(uint2((_3277[_29992].xy + int2(_41433, _30126))), 0).xyz, _3220.read(uint2((_3277[_29992].xy + int2(_43919, _30126))), 0).xyz, _30179), mix(_3220.read(uint2((_3277[_29992].xy + int2(_41433, _30124))), 0).xyz, _3220.read(uint2((_3277[_29992].xy + int2(_43919, _30124))), 0).xyz, _30179), float3(_30083.y)), mix(mix(_3220.read(uint2((_3277[_29999].xy + int2(_41440, _30259))), 0).xyz, _3220.read(uint2((_3277[_29999].xy + int2(_43920, _30259))), 0).xyz, _30312), mix(_3220.read(uint2((_3277[_29999].xy + int2(_41440, _30257))), 0).xyz, _3220.read(uint2((_3277[_29999].xy + int2(_43920, _30257))), 0).xyz, _30312), float3(_30216.y)), float3(_29989 - float(_29992))) * _458._m29.y;
                _41456 = _30014;
                _41446 = fast::max(_41431, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _30340 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41259.y * 0.5) + 0.5)) * _458._m8.w;
                _41456 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_23286.y * 0.5) + 0.5)) * _458._m8.w, _30340, float3(_23282));
                _41446 = _30340;
            }
            float3 _41547;
            if (_458._m34.y > 0.5)
            {
                int _30477 = int(_458._m34.y);
                int _30480 = int(_458._m34.x);
                float3 _41454;
                _41454 = _41446;
                float3 _43560;
                for (int _41453 = 0; _41453 < _30477; _41454 = _43560, _41453++)
                {
                    int _30492 = 8 * (_30480 + _41453);
                    float4 _30701 = as_type<float4>(_1971._m0[_30492 + 3]);
                    float4 _30745 = as_type<float4>(_1971._m0[_30492]);
                    float4 _30751 = as_type<float4>(_1971._m0[_30492 + 1]);
                    float4 _30757 = as_type<float4>(_1971._m0[_30492 + 2]);
                    float3 _30719 = _30745.xyz;
                    float _30723 = _30745.w;
                    float3 _30726 = _30751.xyz;
                    float _30730 = _30751.w;
                    float3 _30733 = _30757.xyz;
                    float _30737 = _30757.w;
                    float3 _30739 = float3(dot(_30719, in.m_4252) + _30723, dot(_30726, in.m_4252) + _30730, dot(_30733, in.m_4252) + _30737);
                    float3 _30501 = _30701.xyz;
                    float _30503 = _30701.w;
                    float _41669;
                    do
                    {
                        float3 _30769 = _30501 - abs(_30739);
                        float _30777 = fast::min(_30769.x, fast::min(_30769.y, _30769.z));
                        if (_30777 <= 0.0)
                        {
                            _41669 = 0.0;
                            break;
                        }
                        if (_30503 <= 0.0)
                        {
                            _41669 = 1.0;
                            break;
                        }
                        float _30789 = fast::min(_30777 / _30503, 1.0);
                        _41669 = (_30789 * _30789) * (3.0 - (2.0 * _30789));
                        break;
                    } while(false);
                    if (_41669 <= 0.0)
                    {
                        _43560 = _41454;
                        continue;
                    }
                    float3 _30512 = as_type<float4>(_1971._m0[_30492 + 4]).xyz;
                    float4 _30810 = as_type<float4>(_1971._m0[_30492 + 5]);
                    int _30816 = int(((device uint*)&_1971._m0[_30492 + 6])[0u]);
                    float _30826 = dot(_30719, _41259);
                    float _30832 = dot(_30726, _41259);
                    float _30838 = dot(_30733, _41259);
                    float3 _30839 = float3(_30826, _30832, _30838);
                    float3 _30532 = (in.m_4252 + (_41259 * _30810.x)) + (_7130 * _30810.y);
                    float3 _30551 = fast::clamp((((float3(dot(_30719, _30532) + _30723, dot(_30726, _30532) + _30730, dot(_30733, _30532) + _30737) + _30501) / fast::max(_30501 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _30512) - float3(0.5), float3(0.0), _30512 - float3(1.0));
                    int3 _30553 = int3(_30512);
                    int3 _30560 = min(int3(_30551), max((_30553 - int3(2)), int3(0)));
                    float3 _30564 = _30551 - float3(_30560);
                    float _30919 = 0.48860299587249755859375 * _30832;
                    float _30922 = 0.48860299587249755859375 * _30838;
                    float _30925 = 0.48860299587249755859375 * _30826;
                    float _30930 = 1.09254801273345947265625 * _30826;
                    float _30933 = _30930 * _30832;
                    float _30939 = (1.09254801273345947265625 * _30832) * _30838;
                    float _30947 = 0.3153919875621795654296875 * (((3.0 * _30838) * _30838) - 1.0);
                    float _30953 = _30930 * _30838;
                    float _30967 = 0.546274006366729736328125 * ((_30826 * _30826) - (_30832 * _30832));
                    int3 _30986 = _30553 - int3(1);
                    int3 _30987 = min(_30560, _30986);
                    int _30992 = _30553.x;
                    int _30996 = _30553.y;
                    int _31004 = _30816 + ((_30987.x + (_30992 * (_30987.y + (_30996 * _30987.z)))) * 4);
                    float3 _31007 = float3(1.0) - _30564;
                    float3 _31025 = (((((float3(_30987) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _31035 = dot(_31025 * rsqrt(fast::max(dot(_31025, _31025), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    float _31038 = _31007.x;
                    float _31040 = _31007.y;
                    float _31041 = _31038 * _31040;
                    float _31043 = _31007.z;
                    int _31067 = _31004 + 3;
                    float _31053 = ((_31041 * _31043) * ((0.25 * (_31035 * _31035)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31067])[1u])).y > 0.5);
                    int _31097 = _31004 + 1;
                    int _31101 = _31004 + 2;
                    float2 _31113 = float2(as_type<half2>(_1971._m0[_31004].y));
                    float2 _31122 = float2(as_type<half2>(_1971._m0[_31097].x));
                    float2 _31131 = float2(as_type<half2>(_1971._m0[_31097].w));
                    float2 _31140 = float2(as_type<half2>(_1971._m0[_31101].z));
                    float3 _31228 = (((((((float3(float2(as_type<half2>(_1971._m0[_31004].x)), _31113.x) * 0.2820949852466583251953125) + (float3(_31113.y, float2(as_type<half2>(_1971._m0[_31004].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_31004].w)), _31122.x) * _30922)) + (float3(_31122.y, float2(as_type<half2>(_1971._m0[_31097].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_31097].z)), _31131.x) * _30933)) + (float3(_31131.y, float2(as_type<half2>(_1971._m0[_31101].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_31101].y)), _31140.x) * _30947)) + (float3(_31140.y, float2(as_type<half2>(_1971._m0[_31101].w))) * _30953);
                    int3 _31256 = min((_30560 + int3(1, 0, 0)), _30986);
                    int _31273 = _30816 + ((_31256.x + (_30992 * (_31256.y + (_30996 * _31256.z)))) * 4);
                    float3 _31294 = (((((float3(_31256) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _31304 = dot(_31294 * rsqrt(fast::max(dot(_31294, _31294), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    float _31310 = _30564.x * _31040;
                    int _31336 = _31273 + 3;
                    float _31322 = ((_31310 * _31043) * ((0.25 * (_31304 * _31304)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31336])[1u])).y > 0.5);
                    int _31366 = _31273 + 1;
                    int _31370 = _31273 + 2;
                    float2 _31382 = float2(as_type<half2>(_1971._m0[_31273].y));
                    float2 _31391 = float2(as_type<half2>(_1971._m0[_31366].x));
                    float2 _31400 = float2(as_type<half2>(_1971._m0[_31366].w));
                    float2 _31409 = float2(as_type<half2>(_1971._m0[_31370].z));
                    float3 _31497 = (((((((float3(float2(as_type<half2>(_1971._m0[_31273].x)), _31382.x) * 0.2820949852466583251953125) + (float3(_31382.y, float2(as_type<half2>(_1971._m0[_31273].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_31273].w)), _31391.x) * _30922)) + (float3(_31391.y, float2(as_type<half2>(_1971._m0[_31366].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_31366].z)), _31400.x) * _30933)) + (float3(_31400.y, float2(as_type<half2>(_1971._m0[_31370].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_31370].y)), _31409.x) * _30947)) + (float3(_31409.y, float2(as_type<half2>(_1971._m0[_31370].w))) * _30953);
                    int3 _31525 = min((_30560 + int3(0, 1, 0)), _30986);
                    int _31542 = _30816 + ((_31525.x + (_30992 * (_31525.y + (_30996 * _31525.z)))) * 4);
                    float3 _31563 = (((((float3(_31525) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _31573 = dot(_31563 * rsqrt(fast::max(dot(_31563, _31563), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    float _31579 = _31038 * _30564.y;
                    int _31605 = _31542 + 3;
                    float _31591 = ((_31579 * _31043) * ((0.25 * (_31573 * _31573)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31605])[1u])).y > 0.5);
                    int _31635 = _31542 + 1;
                    int _31639 = _31542 + 2;
                    float2 _31651 = float2(as_type<half2>(_1971._m0[_31542].y));
                    float2 _31660 = float2(as_type<half2>(_1971._m0[_31635].x));
                    float2 _31669 = float2(as_type<half2>(_1971._m0[_31635].w));
                    float2 _31678 = float2(as_type<half2>(_1971._m0[_31639].z));
                    float3 _31766 = (((((((float3(float2(as_type<half2>(_1971._m0[_31542].x)), _31651.x) * 0.2820949852466583251953125) + (float3(_31651.y, float2(as_type<half2>(_1971._m0[_31542].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_31542].w)), _31660.x) * _30922)) + (float3(_31660.y, float2(as_type<half2>(_1971._m0[_31635].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_31635].z)), _31669.x) * _30933)) + (float3(_31669.y, float2(as_type<half2>(_1971._m0[_31639].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_31639].y)), _31678.x) * _30947)) + (float3(_31678.y, float2(as_type<half2>(_1971._m0[_31639].w))) * _30953);
                    int3 _31794 = min((_30560 + int3(1, 1, 0)), _30986);
                    int _31811 = _30816 + ((_31794.x + (_30992 * (_31794.y + (_30996 * _31794.z)))) * 4);
                    float3 _31832 = (((((float3(_31794) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _31842 = dot(_31832 * rsqrt(fast::max(dot(_31832, _31832), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    float _31848 = _30564.x * _30564.y;
                    int _31874 = _31811 + 3;
                    float _31860 = ((_31848 * _31043) * ((0.25 * (_31842 * _31842)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31874])[1u])).y > 0.5);
                    int _31904 = _31811 + 1;
                    int _31908 = _31811 + 2;
                    float2 _31920 = float2(as_type<half2>(_1971._m0[_31811].y));
                    float2 _31929 = float2(as_type<half2>(_1971._m0[_31904].x));
                    float2 _31938 = float2(as_type<half2>(_1971._m0[_31904].w));
                    float2 _31947 = float2(as_type<half2>(_1971._m0[_31908].z));
                    float3 _32035 = (((((((float3(float2(as_type<half2>(_1971._m0[_31811].x)), _31920.x) * 0.2820949852466583251953125) + (float3(_31920.y, float2(as_type<half2>(_1971._m0[_31811].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_31811].w)), _31929.x) * _30922)) + (float3(_31929.y, float2(as_type<half2>(_1971._m0[_31904].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_31904].z)), _31938.x) * _30933)) + (float3(_31938.y, float2(as_type<half2>(_1971._m0[_31908].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_31908].y)), _31947.x) * _30947)) + (float3(_31947.y, float2(as_type<half2>(_1971._m0[_31908].w))) * _30953);
                    int3 _32063 = min((_30560 + int3(0, 0, 1)), _30986);
                    int _32080 = _30816 + ((_32063.x + (_30992 * (_32063.y + (_30996 * _32063.z)))) * 4);
                    float3 _32101 = (((((float3(_32063) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _32111 = dot(_32101 * rsqrt(fast::max(dot(_32101, _32101), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    int _32143 = _32080 + 3;
                    float _32129 = ((_31041 * _30564.z) * ((0.25 * (_32111 * _32111)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32143])[1u])).y > 0.5);
                    int _32173 = _32080 + 1;
                    int _32177 = _32080 + 2;
                    float2 _32189 = float2(as_type<half2>(_1971._m0[_32080].y));
                    float2 _32198 = float2(as_type<half2>(_1971._m0[_32173].x));
                    float2 _32207 = float2(as_type<half2>(_1971._m0[_32173].w));
                    float2 _32216 = float2(as_type<half2>(_1971._m0[_32177].z));
                    float3 _32304 = (((((((float3(float2(as_type<half2>(_1971._m0[_32080].x)), _32189.x) * 0.2820949852466583251953125) + (float3(_32189.y, float2(as_type<half2>(_1971._m0[_32080].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_32080].w)), _32198.x) * _30922)) + (float3(_32198.y, float2(as_type<half2>(_1971._m0[_32173].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_32173].z)), _32207.x) * _30933)) + (float3(_32207.y, float2(as_type<half2>(_1971._m0[_32177].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_32177].y)), _32216.x) * _30947)) + (float3(_32216.y, float2(as_type<half2>(_1971._m0[_32177].w))) * _30953);
                    float4 _30631 = (((float4((_31228 + (float3(float2(as_type<half2>(_1971._m0[_31067].x)), float2(as_type<half2>(_1971._m0[_31067].y)).x) * _30967)) * _31053, _31053) + float4((_31497 + (float3(float2(as_type<half2>(_1971._m0[_31336].x)), float2(as_type<half2>(_1971._m0[_31336].y)).x) * _30967)) * _31322, _31322)) + float4((_31766 + (float3(float2(as_type<half2>(_1971._m0[_31605].x)), float2(as_type<half2>(_1971._m0[_31605].y)).x) * _30967)) * _31591, _31591)) + float4((_32035 + (float3(float2(as_type<half2>(_1971._m0[_31874].x)), float2(as_type<half2>(_1971._m0[_31874].y)).x) * _30967)) * _31860, _31860)) + float4((_32304 + (float3(float2(as_type<half2>(_1971._m0[_32143].x)), float2(as_type<half2>(_1971._m0[_32143].y)).x) * _30967)) * _32129, _32129);
                    int3 _32332 = min((_30560 + int3(1, 0, 1)), _30986);
                    int _32349 = _30816 + ((_32332.x + (_30992 * (_32332.y + (_30996 * _32332.z)))) * 4);
                    float3 _32370 = (((((float3(_32332) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _32380 = dot(_32370 * rsqrt(fast::max(dot(_32370, _32370), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    int _32412 = _32349 + 3;
                    float _32398 = ((_31310 * _30564.z) * ((0.25 * (_32380 * _32380)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32412])[1u])).y > 0.5);
                    int _32442 = _32349 + 1;
                    int _32446 = _32349 + 2;
                    float2 _32458 = float2(as_type<half2>(_1971._m0[_32349].y));
                    float2 _32467 = float2(as_type<half2>(_1971._m0[_32442].x));
                    float2 _32476 = float2(as_type<half2>(_1971._m0[_32442].w));
                    float2 _32485 = float2(as_type<half2>(_1971._m0[_32446].z));
                    float3 _32573 = (((((((float3(float2(as_type<half2>(_1971._m0[_32349].x)), _32458.x) * 0.2820949852466583251953125) + (float3(_32458.y, float2(as_type<half2>(_1971._m0[_32349].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_32349].w)), _32467.x) * _30922)) + (float3(_32467.y, float2(as_type<half2>(_1971._m0[_32442].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_32442].z)), _32476.x) * _30933)) + (float3(_32476.y, float2(as_type<half2>(_1971._m0[_32446].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_32446].y)), _32485.x) * _30947)) + (float3(_32485.y, float2(as_type<half2>(_1971._m0[_32446].w))) * _30953);
                    int3 _32601 = min((_30560 + int3(0, 1, 1)), _30986);
                    int _32618 = _30816 + ((_32601.x + (_30992 * (_32601.y + (_30996 * _32601.z)))) * 4);
                    float3 _32639 = (((((float3(_32601) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _32649 = dot(_32639 * rsqrt(fast::max(dot(_32639, _32639), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    int _32681 = _32618 + 3;
                    float _32667 = ((_31579 * _30564.z) * ((0.25 * (_32649 * _32649)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32681])[1u])).y > 0.5);
                    int _32711 = _32618 + 1;
                    int _32715 = _32618 + 2;
                    float2 _32727 = float2(as_type<half2>(_1971._m0[_32618].y));
                    float2 _32736 = float2(as_type<half2>(_1971._m0[_32711].x));
                    float2 _32745 = float2(as_type<half2>(_1971._m0[_32711].w));
                    float2 _32754 = float2(as_type<half2>(_1971._m0[_32715].z));
                    float3 _32842 = (((((((float3(float2(as_type<half2>(_1971._m0[_32618].x)), _32727.x) * 0.2820949852466583251953125) + (float3(_32727.y, float2(as_type<half2>(_1971._m0[_32618].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_32618].w)), _32736.x) * _30922)) + (float3(_32736.y, float2(as_type<half2>(_1971._m0[_32711].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_32711].z)), _32745.x) * _30933)) + (float3(_32745.y, float2(as_type<half2>(_1971._m0[_32715].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_32715].y)), _32754.x) * _30947)) + (float3(_32754.y, float2(as_type<half2>(_1971._m0[_32715].w))) * _30953);
                    int3 _32870 = min((_30560 + int3(1)), _30986);
                    int _32887 = _30816 + ((_32870.x + (_30992 * (_32870.y + (_30996 * _32870.z)))) * 4);
                    float3 _32908 = (((((float3(_32870) + float3(0.5)) / _30512) * _30501) * 2.0) - _30501) - _30739;
                    float _32918 = dot(_32908 * rsqrt(fast::max(dot(_32908, _32908), 1.0000000133514319600180897396058e-10)), _30839) + 1.0;
                    int _32950 = _32887 + 3;
                    float _32936 = ((_31848 * _30564.z) * ((0.25 * (_32918 * _32918)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32950])[1u])).y > 0.5);
                    int _32980 = _32887 + 1;
                    int _32984 = _32887 + 2;
                    float2 _32996 = float2(as_type<half2>(_1971._m0[_32887].y));
                    float2 _33005 = float2(as_type<half2>(_1971._m0[_32980].x));
                    float2 _33014 = float2(as_type<half2>(_1971._m0[_32980].w));
                    float2 _33023 = float2(as_type<half2>(_1971._m0[_32984].z));
                    float3 _33111 = (((((((float3(float2(as_type<half2>(_1971._m0[_32887].x)), _32996.x) * 0.2820949852466583251953125) + (float3(_32996.y, float2(as_type<half2>(_1971._m0[_32887].z))) * _30919)) + (float3(float2(as_type<half2>(_1971._m0[_32887].w)), _33005.x) * _30922)) + (float3(_33005.y, float2(as_type<half2>(_1971._m0[_32980].y))) * _30925)) + (float3(float2(as_type<half2>(_1971._m0[_32980].z)), _33014.x) * _30933)) + (float3(_33014.y, float2(as_type<half2>(_1971._m0[_32984].x))) * _30939)) + (float3(float2(as_type<half2>(_1971._m0[_32984].y)), _33023.x) * _30947)) + (float3(_33023.y, float2(as_type<half2>(_1971._m0[_32984].w))) * _30953);
                    float4 _30670 = ((_30631 + float4((_32573 + (float3(float2(as_type<half2>(_1971._m0[_32412].x)), float2(as_type<half2>(_1971._m0[_32412].y)).x) * _30967)) * _32398, _32398)) + float4((_32842 + (float3(float2(as_type<half2>(_1971._m0[_32681].x)), float2(as_type<half2>(_1971._m0[_32681].y)).x) * _30967)) * _32667, _32667)) + float4((_33111 + (float3(float2(as_type<half2>(_1971._m0[_32950].x)), float2(as_type<half2>(_1971._m0[_32950].y)).x) * _30967)) * _32936, _32936);
                    float _30674 = _30670.w;
                    float3 _43561;
                    if (_30674 > 9.9999997473787516355514526367188e-06)
                    {
                        _43561 = mix(_41454, (fast::max(_30670.xyz, float3(0.0)) / float3(_30674)) * _30810.z, float3(_41669));
                    }
                    else
                    {
                        _43561 = _41454;
                    }
                    _43560 = _43561;
                }
                _41547 = _41454;
            }
            else
            {
                _41547 = _41446;
            }
            float3 _41568;
            if (_458._m34.x > 0.5)
            {
                int _33159 = int(_458._m34.x);
                float _41459;
                float3 _41525;
                _41525 = float3(0.0);
                _41459 = 0.0;
                float _43565;
                float3 _43566;
                for (int _41458 = 0; _41458 < _33159; _41525 = _43566, _41459 = _43565, _41458++)
                {
                    if (_41459 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _33171 = _41458 * 8;
                    float4 _33286 = as_type<float4>(_1971._m0[_33171]);
                    float4 _33292 = as_type<float4>(_1971._m0[_33171 + 1]);
                    float4 _33298 = as_type<float4>(_1971._m0[_33171 + 2]);
                    float3 _33260 = _33286.xyz;
                    float3 _33267 = _33292.xyz;
                    float3 _33274 = _33298.xyz;
                    float3 _33280 = float3(dot(_33260, in.m_4252) + _33286.w, dot(_33267, in.m_4252) + _33292.w, dot(_33274, in.m_4252) + _33298.w);
                    float4 _33304 = as_type<float4>(_1971._m0[_33171 + 3]);
                    float _33182 = _33304.w;
                    float _41460;
                    do
                    {
                        float3 _33316 = _33304.xyz - abs(_33280);
                        float _33324 = fast::min(_33316.x, fast::min(_33316.y, _33316.z));
                        if (_33324 <= 0.0)
                        {
                            _41460 = 0.0;
                            break;
                        }
                        if (_33182 <= 0.0)
                        {
                            _41460 = 1.0;
                            break;
                        }
                        float _33336 = fast::min(_33324 / _33182, 1.0);
                        _41460 = (_33336 * _33336) * (3.0 - (2.0 * _33336));
                        break;
                    } while(false);
                    if (_41460 <= 0.0)
                    {
                        _43566 = _41525;
                        _43565 = _41459;
                        continue;
                    }
                    float4 _33351 = as_type<float4>(_1971._m0[_33171 + 4]);
                    float4 _33357 = as_type<float4>(_1971._m0[_33171 + 5]);
                    float3 _33380 = float3(dot(_33260, _23286), dot(_33267, _23286), dot(_33274, _23286));
                    float3 _41462;
                    if (_33351.w > 0.5)
                    {
                        float3 _33204 = _33351.xyz;
                        float3 _33410 = -_33204;
                        float3 _33412 = fast::clamp(_33280, _33410, _33204);
                        float3 _33422 = step(float3(9.9999999747524270787835121154785e-07), abs(_33380));
                        float3 _33432 = mix(float3(1000000015047466219876688855040.0), (mix(_33410, _33204, step(float3(0.0), _33380)) - _33412) / mix(float3(9.9999999747524270787835121154785e-07), _33380, _33422), _33422);
                        float3 _33448 = (_33412 + (_33380 * fast::max(fast::min(_33432.x, fast::min(_33432.y, _33432.z)), 0.0))) - _33357.xyz;
                        float3 _41461;
                        if (dot(_33448, _33448) > 9.9999999600419720025001879548654e-13)
                        {
                            _41461 = fast::normalize(_33448);
                        }
                        else
                        {
                            _41461 = _33380;
                        }
                        _41462 = _41461;
                    }
                    else
                    {
                        _41462 = _33380;
                    }
                    int _33465 = int(((device uint*)&_1971._m0[_33171 + 6])[0u]);
                    float2 _33515 = float2((precise::atan2(_41462.x, -_41462.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41462.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _33481 = _23282 * 5.0;
                    int _33484 = min(int(_33481), 4);
                    int _33555 = _33465 + _2042[_33484].x;
                    float2 _33562 = (_33515 * float2(_2042[_33484].yz)) - float2(0.5);
                    float2 _33564 = floor(_33562);
                    float2 _33567 = _33562 - _33564;
                    int _33570 = int(_33564.x);
                    int _33573 = int(_33564.y);
                    int _41463;
                    if (_33570 < 0)
                    {
                        _41463 = _33570 + _2042[_33484].y;
                    }
                    else
                    {
                        _41463 = _33570;
                    }
                    int _41464;
                    if (_41463 >= _2042[_33484].y)
                    {
                        _41464 = _41463 - _2042[_33484].y;
                    }
                    else
                    {
                        _41464 = _41463;
                    }
                    int _33593 = _41464 + 1;
                    int _43921 = (_33593 == _2042[_33484].y) ? 0 : _33593;
                    int _33661 = _33555 + (max(_33573, 0) * _2042[_33484].y);
                    int _33663 = _33661 + _41464;
                    int _33665 = _33663 >> 1;
                    uint2 _41470;
                    if ((_33663 & 1) == 0)
                    {
                        _41470 = _1971._m0[_33665].xy;
                    }
                    else
                    {
                        _41470 = _1971._m0[_33665].zw;
                    }
                    int _33701 = _33661 + _43921;
                    int _33703 = _33701 >> 1;
                    uint2 _41472;
                    if ((_33701 & 1) == 0)
                    {
                        _41472 = _1971._m0[_33703].xy;
                    }
                    else
                    {
                        _41472 = _1971._m0[_33703].zw;
                    }
                    int _33737 = _33555 + (min((_33573 + 1), (_2042[_33484].z - 1)) * _2042[_33484].y);
                    int _33739 = _33737 + _41464;
                    int _33741 = _33739 >> 1;
                    uint2 _41475;
                    if ((_33739 & 1) == 0)
                    {
                        _41475 = _1971._m0[_33741].xy;
                    }
                    else
                    {
                        _41475 = _1971._m0[_33741].zw;
                    }
                    int _33777 = _33737 + _43921;
                    int _33779 = _33777 >> 1;
                    uint2 _41476;
                    if ((_33777 & 1) == 0)
                    {
                        _41476 = _1971._m0[_33779].xy;
                    }
                    else
                    {
                        _41476 = _1971._m0[_33779].zw;
                    }
                    float3 _33639 = float3(_33567.x);
                    int _33490 = _33484 + 1;
                    int _33842 = _33465 + _2042[_33490].x;
                    float2 _33849 = (_33515 * float2(_2042[_33490].yz)) - float2(0.5);
                    float2 _33851 = floor(_33849);
                    float2 _33854 = _33849 - _33851;
                    int _33857 = int(_33851.x);
                    int _33860 = int(_33851.y);
                    int _41477;
                    if (_33857 < 0)
                    {
                        _41477 = _33857 + _2042[_33490].y;
                    }
                    else
                    {
                        _41477 = _33857;
                    }
                    int _41478;
                    if (_41477 >= _2042[_33490].y)
                    {
                        _41478 = _41477 - _2042[_33490].y;
                    }
                    else
                    {
                        _41478 = _41477;
                    }
                    int _33880 = _41478 + 1;
                    int _43922 = (_33880 == _2042[_33490].y) ? 0 : _33880;
                    int _33948 = _33842 + (max(_33860, 0) * _2042[_33490].y);
                    int _33950 = _33948 + _41478;
                    int _33952 = _33950 >> 1;
                    uint2 _41484;
                    if ((_33950 & 1) == 0)
                    {
                        _41484 = _1971._m0[_33952].xy;
                    }
                    else
                    {
                        _41484 = _1971._m0[_33952].zw;
                    }
                    int _33988 = _33948 + _43922;
                    int _33990 = _33988 >> 1;
                    uint2 _41486;
                    if ((_33988 & 1) == 0)
                    {
                        _41486 = _1971._m0[_33990].xy;
                    }
                    else
                    {
                        _41486 = _1971._m0[_33990].zw;
                    }
                    int _34024 = _33842 + (min((_33860 + 1), (_2042[_33490].z - 1)) * _2042[_33490].y);
                    int _34026 = _34024 + _41478;
                    int _34028 = _34026 >> 1;
                    uint2 _41489;
                    if ((_34026 & 1) == 0)
                    {
                        _41489 = _1971._m0[_34028].xy;
                    }
                    else
                    {
                        _41489 = _1971._m0[_34028].zw;
                    }
                    int _34064 = _34024 + _43922;
                    int _34066 = _34064 >> 1;
                    uint2 _41490;
                    if ((_34064 & 1) == 0)
                    {
                        _41490 = _1971._m0[_34066].xy;
                    }
                    else
                    {
                        _41490 = _1971._m0[_34066].zw;
                    }
                    float3 _33926 = float3(_33854.x);
                    float3 _33220 = mix(mix(mix(float3(float2(as_type<half2>(_41470.x)), float2(as_type<half2>(_41470.y)).x), float3(float2(as_type<half2>(_41472.x)), float2(as_type<half2>(_41472.y)).x), _33639), mix(float3(float2(as_type<half2>(_41475.x)), float2(as_type<half2>(_41475.y)).x), float3(float2(as_type<half2>(_41476.x)), float2(as_type<half2>(_41476.y)).x), _33639), float3(_33567.y)), mix(mix(float3(float2(as_type<half2>(_41484.x)), float2(as_type<half2>(_41484.y)).x), float3(float2(as_type<half2>(_41486.x)), float2(as_type<half2>(_41486.y)).x), _33926), mix(float3(float2(as_type<half2>(_41489.x)), float2(as_type<half2>(_41489.y)).x), float3(float2(as_type<half2>(_41490.x)), float2(as_type<half2>(_41490.y)).x), _33926), float3(_33854.y)), float3(_33481 - float(_33484))) * _33357.w;
                    float _33224 = _41460 * (1.0 - _41459);
                    _43566 = _41525 + (_33220 * _33224);
                    _43565 = _41459 + _33224;
                }
                _41568 = _41525 + (_41456 * (1.0 - _41459));
            }
            else
            {
                _41568 = _41456;
            }
            float2 _41569;
            if (_29800)
            {
                _41569 = _3321.sample(_3323, (((float2(_22967, _23282) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _34133 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23282) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _34135 = _34133.x;
                _41569 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_34135 * _34135, exp2((-9.27999973297119140625) * _22967)) * _34135) + _34133.y)) + _34133.zw;
            }
            float3 _23303 = (_22975 * _41569.x) + float3(_41569.y);
            float3 _23321 = _41616 + ((_23303 * _41568) * _41256);
            _43024 = _23321;
            _42387 = ((_41198 * (1.0 - _41258)) * ((_41581 * (float3(1.0) - _22975)) + (((float3(1.0) - _23303) * _41547) * _41256))) + _23321;
        }
        _43015 = _43024;
        _42383 = _42387;
    }
    float4 _7538 = _7533.sample(_3222, _6796);
    float _7559 = -length(_7129);
    float _42592;
    if (_458._m9.w != 0.0)
    {
        float _7583 = _458._m9.w * (in.m_4252 - _458._m6.xyz).y;
        float _42589;
        if (abs(_7583) < 9.9999997473787516355514526367188e-05)
        {
            _42589 = 1.0 - (0.5 * _7583);
        }
        else
        {
            _42589 = (1.0 - exp(fast::min(-_7583, 60.0))) / _7583;
        }
        _42592 = 1.0 - exp((_7559 * (_458._m7.w * exp(fast::min((-_458._m9.w) * (_458._m6.y - _458._m6.w), 30.0)))) * _42589);
    }
    else
    {
        _42592 = 1.0 - exp(_7559 * _458._m7.w);
    }
    float3 _43010;
    if (_458._m34.z > 0.5)
    {
        float3 _42798;
        if (_458._m29.x > 0.5)
        {
            float _34211 = (_458._m29.z * _40399.x) - (_458._m29.w * _40399.z);
            float _34224 = (_458._m29.w * _40399.x) + (_458._m29.z * _40399.z);
            float _34242 = 1.09254801273345947265625 * _34211;
            spvUnsafeArray<float, 9> _37228 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40399.y, 0.48860299587249755859375 * _34224, 0.48860299587249755859375 * _34211, _34242 * _40399.y, (1.09254801273345947265625 * _40399.y) * _34224, 0.3153919875621795654296875 * (((3.0 * _34224) * _34224) - 1.0), _34242 * _34224, 0.546274006366729736328125 * ((_34211 * _34211) - (_40399.y * _40399.y)) });
            spvUnsafeArray<float, 9> _34156 = _37228;
            float3 _42797;
            _42797 = float3(0.0);
            for (int _42796 = 0; _42796 < 9; )
            {
                _42797 += (_3220.read(uint2((int2(496, 256) + int2(_42796, 0))), 0).xyz * _34156[_42796]);
                _42796++;
                continue;
            }
            _42798 = fast::max(_42797, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42798 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40399.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _42803;
        if (_458._m34.y > 0.5)
        {
            int _34419 = int(_458._m34.y);
            int _34422 = int(_458._m34.x);
            float3 _42802;
            _42802 = _42798;
            float3 _43661;
            for (int _42801 = 0; _42801 < _34419; _42802 = _43661, _42801++)
            {
                int _34434 = 8 * (_34422 + _42801);
                float4 _34643 = as_type<float4>(_1971._m0[_34434 + 3]);
                float4 _34687 = as_type<float4>(_1971._m0[_34434]);
                float4 _34693 = as_type<float4>(_1971._m0[_34434 + 1]);
                float4 _34699 = as_type<float4>(_1971._m0[_34434 + 2]);
                float3 _34661 = _34687.xyz;
                float _34665 = _34687.w;
                float3 _34668 = _34693.xyz;
                float _34672 = _34693.w;
                float3 _34675 = _34699.xyz;
                float _34679 = _34699.w;
                float3 _34681 = float3(dot(_34661, in.m_4252) + _34665, dot(_34668, in.m_4252) + _34672, dot(_34675, in.m_4252) + _34679);
                float3 _34443 = _34643.xyz;
                float _34445 = _34643.w;
                float _43333;
                do
                {
                    float3 _34711 = _34443 - abs(_34681);
                    float _34719 = fast::min(_34711.x, fast::min(_34711.y, _34711.z));
                    if (_34719 <= 0.0)
                    {
                        _43333 = 0.0;
                        break;
                    }
                    if (_34445 <= 0.0)
                    {
                        _43333 = 1.0;
                        break;
                    }
                    float _34731 = fast::min(_34719 / _34445, 1.0);
                    _43333 = (_34731 * _34731) * (3.0 - (2.0 * _34731));
                    break;
                } while(false);
                if (_43333 <= 0.0)
                {
                    _43661 = _42802;
                    continue;
                }
                float3 _34454 = as_type<float4>(_1971._m0[_34434 + 4]).xyz;
                float4 _34752 = as_type<float4>(_1971._m0[_34434 + 5]);
                int _34758 = int(((device uint*)&_1971._m0[_34434 + 6])[0u]);
                float _34768 = dot(_34661, _40399);
                float _34774 = dot(_34668, _40399);
                float _34780 = dot(_34675, _40399);
                float3 _34781 = float3(_34768, _34774, _34780);
                float3 _34474 = (in.m_4252 + (_40399 * _34752.x)) + (_7130 * _34752.y);
                float3 _34493 = fast::clamp((((float3(dot(_34661, _34474) + _34665, dot(_34668, _34474) + _34672, dot(_34675, _34474) + _34679) + _34443) / fast::max(_34443 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _34454) - float3(0.5), float3(0.0), _34454 - float3(1.0));
                int3 _34495 = int3(_34454);
                int3 _34502 = min(int3(_34493), max((_34495 - int3(2)), int3(0)));
                float3 _34506 = _34493 - float3(_34502);
                float _34861 = 0.48860299587249755859375 * _34774;
                float _34864 = 0.48860299587249755859375 * _34780;
                float _34867 = 0.48860299587249755859375 * _34768;
                float _34872 = 1.09254801273345947265625 * _34768;
                float _34875 = _34872 * _34774;
                float _34881 = (1.09254801273345947265625 * _34774) * _34780;
                float _34889 = 0.3153919875621795654296875 * (((3.0 * _34780) * _34780) - 1.0);
                float _34895 = _34872 * _34780;
                float _34909 = 0.546274006366729736328125 * ((_34768 * _34768) - (_34774 * _34774));
                int3 _34928 = _34495 - int3(1);
                int3 _34929 = min(_34502, _34928);
                int _34934 = _34495.x;
                int _34938 = _34495.y;
                int _34946 = _34758 + ((_34929.x + (_34934 * (_34929.y + (_34938 * _34929.z)))) * 4);
                float3 _34949 = float3(1.0) - _34506;
                float3 _34967 = (((((float3(_34929) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _34977 = dot(_34967 * rsqrt(fast::max(dot(_34967, _34967), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                float _34980 = _34949.x;
                float _34982 = _34949.y;
                float _34983 = _34980 * _34982;
                float _34985 = _34949.z;
                int _35009 = _34946 + 3;
                float _34995 = ((_34983 * _34985) * ((0.25 * (_34977 * _34977)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35009])[1u])).y > 0.5);
                int _35039 = _34946 + 1;
                int _35043 = _34946 + 2;
                float2 _35055 = float2(as_type<half2>(_1971._m0[_34946].y));
                float2 _35064 = float2(as_type<half2>(_1971._m0[_35039].x));
                float2 _35073 = float2(as_type<half2>(_1971._m0[_35039].w));
                float2 _35082 = float2(as_type<half2>(_1971._m0[_35043].z));
                float3 _35170 = (((((((float3(float2(as_type<half2>(_1971._m0[_34946].x)), _35055.x) * 0.2820949852466583251953125) + (float3(_35055.y, float2(as_type<half2>(_1971._m0[_34946].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_34946].w)), _35064.x) * _34864)) + (float3(_35064.y, float2(as_type<half2>(_1971._m0[_35039].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_35039].z)), _35073.x) * _34875)) + (float3(_35073.y, float2(as_type<half2>(_1971._m0[_35043].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_35043].y)), _35082.x) * _34889)) + (float3(_35082.y, float2(as_type<half2>(_1971._m0[_35043].w))) * _34895);
                int3 _35198 = min((_34502 + int3(1, 0, 0)), _34928);
                int _35215 = _34758 + ((_35198.x + (_34934 * (_35198.y + (_34938 * _35198.z)))) * 4);
                float3 _35236 = (((((float3(_35198) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _35246 = dot(_35236 * rsqrt(fast::max(dot(_35236, _35236), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                float _35252 = _34506.x * _34982;
                int _35278 = _35215 + 3;
                float _35264 = ((_35252 * _34985) * ((0.25 * (_35246 * _35246)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35278])[1u])).y > 0.5);
                int _35308 = _35215 + 1;
                int _35312 = _35215 + 2;
                float2 _35324 = float2(as_type<half2>(_1971._m0[_35215].y));
                float2 _35333 = float2(as_type<half2>(_1971._m0[_35308].x));
                float2 _35342 = float2(as_type<half2>(_1971._m0[_35308].w));
                float2 _35351 = float2(as_type<half2>(_1971._m0[_35312].z));
                float3 _35439 = (((((((float3(float2(as_type<half2>(_1971._m0[_35215].x)), _35324.x) * 0.2820949852466583251953125) + (float3(_35324.y, float2(as_type<half2>(_1971._m0[_35215].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_35215].w)), _35333.x) * _34864)) + (float3(_35333.y, float2(as_type<half2>(_1971._m0[_35308].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_35308].z)), _35342.x) * _34875)) + (float3(_35342.y, float2(as_type<half2>(_1971._m0[_35312].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_35312].y)), _35351.x) * _34889)) + (float3(_35351.y, float2(as_type<half2>(_1971._m0[_35312].w))) * _34895);
                int3 _35467 = min((_34502 + int3(0, 1, 0)), _34928);
                int _35484 = _34758 + ((_35467.x + (_34934 * (_35467.y + (_34938 * _35467.z)))) * 4);
                float3 _35505 = (((((float3(_35467) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _35515 = dot(_35505 * rsqrt(fast::max(dot(_35505, _35505), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                float _35521 = _34980 * _34506.y;
                int _35547 = _35484 + 3;
                float _35533 = ((_35521 * _34985) * ((0.25 * (_35515 * _35515)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35547])[1u])).y > 0.5);
                int _35577 = _35484 + 1;
                int _35581 = _35484 + 2;
                float2 _35593 = float2(as_type<half2>(_1971._m0[_35484].y));
                float2 _35602 = float2(as_type<half2>(_1971._m0[_35577].x));
                float2 _35611 = float2(as_type<half2>(_1971._m0[_35577].w));
                float2 _35620 = float2(as_type<half2>(_1971._m0[_35581].z));
                float3 _35708 = (((((((float3(float2(as_type<half2>(_1971._m0[_35484].x)), _35593.x) * 0.2820949852466583251953125) + (float3(_35593.y, float2(as_type<half2>(_1971._m0[_35484].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_35484].w)), _35602.x) * _34864)) + (float3(_35602.y, float2(as_type<half2>(_1971._m0[_35577].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_35577].z)), _35611.x) * _34875)) + (float3(_35611.y, float2(as_type<half2>(_1971._m0[_35581].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_35581].y)), _35620.x) * _34889)) + (float3(_35620.y, float2(as_type<half2>(_1971._m0[_35581].w))) * _34895);
                int3 _35736 = min((_34502 + int3(1, 1, 0)), _34928);
                int _35753 = _34758 + ((_35736.x + (_34934 * (_35736.y + (_34938 * _35736.z)))) * 4);
                float3 _35774 = (((((float3(_35736) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _35784 = dot(_35774 * rsqrt(fast::max(dot(_35774, _35774), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                float _35790 = _34506.x * _34506.y;
                int _35816 = _35753 + 3;
                float _35802 = ((_35790 * _34985) * ((0.25 * (_35784 * _35784)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35816])[1u])).y > 0.5);
                int _35846 = _35753 + 1;
                int _35850 = _35753 + 2;
                float2 _35862 = float2(as_type<half2>(_1971._m0[_35753].y));
                float2 _35871 = float2(as_type<half2>(_1971._m0[_35846].x));
                float2 _35880 = float2(as_type<half2>(_1971._m0[_35846].w));
                float2 _35889 = float2(as_type<half2>(_1971._m0[_35850].z));
                float3 _35977 = (((((((float3(float2(as_type<half2>(_1971._m0[_35753].x)), _35862.x) * 0.2820949852466583251953125) + (float3(_35862.y, float2(as_type<half2>(_1971._m0[_35753].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_35753].w)), _35871.x) * _34864)) + (float3(_35871.y, float2(as_type<half2>(_1971._m0[_35846].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_35846].z)), _35880.x) * _34875)) + (float3(_35880.y, float2(as_type<half2>(_1971._m0[_35850].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_35850].y)), _35889.x) * _34889)) + (float3(_35889.y, float2(as_type<half2>(_1971._m0[_35850].w))) * _34895);
                int3 _36005 = min((_34502 + int3(0, 0, 1)), _34928);
                int _36022 = _34758 + ((_36005.x + (_34934 * (_36005.y + (_34938 * _36005.z)))) * 4);
                float3 _36043 = (((((float3(_36005) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _36053 = dot(_36043 * rsqrt(fast::max(dot(_36043, _36043), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                int _36085 = _36022 + 3;
                float _36071 = ((_34983 * _34506.z) * ((0.25 * (_36053 * _36053)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36085])[1u])).y > 0.5);
                int _36115 = _36022 + 1;
                int _36119 = _36022 + 2;
                float2 _36131 = float2(as_type<half2>(_1971._m0[_36022].y));
                float2 _36140 = float2(as_type<half2>(_1971._m0[_36115].x));
                float2 _36149 = float2(as_type<half2>(_1971._m0[_36115].w));
                float2 _36158 = float2(as_type<half2>(_1971._m0[_36119].z));
                float3 _36246 = (((((((float3(float2(as_type<half2>(_1971._m0[_36022].x)), _36131.x) * 0.2820949852466583251953125) + (float3(_36131.y, float2(as_type<half2>(_1971._m0[_36022].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_36022].w)), _36140.x) * _34864)) + (float3(_36140.y, float2(as_type<half2>(_1971._m0[_36115].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_36115].z)), _36149.x) * _34875)) + (float3(_36149.y, float2(as_type<half2>(_1971._m0[_36119].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_36119].y)), _36158.x) * _34889)) + (float3(_36158.y, float2(as_type<half2>(_1971._m0[_36119].w))) * _34895);
                float4 _34573 = (((float4((_35170 + (float3(float2(as_type<half2>(_1971._m0[_35009].x)), float2(as_type<half2>(_1971._m0[_35009].y)).x) * _34909)) * _34995, _34995) + float4((_35439 + (float3(float2(as_type<half2>(_1971._m0[_35278].x)), float2(as_type<half2>(_1971._m0[_35278].y)).x) * _34909)) * _35264, _35264)) + float4((_35708 + (float3(float2(as_type<half2>(_1971._m0[_35547].x)), float2(as_type<half2>(_1971._m0[_35547].y)).x) * _34909)) * _35533, _35533)) + float4((_35977 + (float3(float2(as_type<half2>(_1971._m0[_35816].x)), float2(as_type<half2>(_1971._m0[_35816].y)).x) * _34909)) * _35802, _35802)) + float4((_36246 + (float3(float2(as_type<half2>(_1971._m0[_36085].x)), float2(as_type<half2>(_1971._m0[_36085].y)).x) * _34909)) * _36071, _36071);
                int3 _36274 = min((_34502 + int3(1, 0, 1)), _34928);
                int _36291 = _34758 + ((_36274.x + (_34934 * (_36274.y + (_34938 * _36274.z)))) * 4);
                float3 _36312 = (((((float3(_36274) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _36322 = dot(_36312 * rsqrt(fast::max(dot(_36312, _36312), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                int _36354 = _36291 + 3;
                float _36340 = ((_35252 * _34506.z) * ((0.25 * (_36322 * _36322)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36354])[1u])).y > 0.5);
                int _36384 = _36291 + 1;
                int _36388 = _36291 + 2;
                float2 _36400 = float2(as_type<half2>(_1971._m0[_36291].y));
                float2 _36409 = float2(as_type<half2>(_1971._m0[_36384].x));
                float2 _36418 = float2(as_type<half2>(_1971._m0[_36384].w));
                float2 _36427 = float2(as_type<half2>(_1971._m0[_36388].z));
                float3 _36515 = (((((((float3(float2(as_type<half2>(_1971._m0[_36291].x)), _36400.x) * 0.2820949852466583251953125) + (float3(_36400.y, float2(as_type<half2>(_1971._m0[_36291].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_36291].w)), _36409.x) * _34864)) + (float3(_36409.y, float2(as_type<half2>(_1971._m0[_36384].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_36384].z)), _36418.x) * _34875)) + (float3(_36418.y, float2(as_type<half2>(_1971._m0[_36388].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_36388].y)), _36427.x) * _34889)) + (float3(_36427.y, float2(as_type<half2>(_1971._m0[_36388].w))) * _34895);
                int3 _36543 = min((_34502 + int3(0, 1, 1)), _34928);
                int _36560 = _34758 + ((_36543.x + (_34934 * (_36543.y + (_34938 * _36543.z)))) * 4);
                float3 _36581 = (((((float3(_36543) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _36591 = dot(_36581 * rsqrt(fast::max(dot(_36581, _36581), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                int _36623 = _36560 + 3;
                float _36609 = ((_35521 * _34506.z) * ((0.25 * (_36591 * _36591)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36623])[1u])).y > 0.5);
                int _36653 = _36560 + 1;
                int _36657 = _36560 + 2;
                float2 _36669 = float2(as_type<half2>(_1971._m0[_36560].y));
                float2 _36678 = float2(as_type<half2>(_1971._m0[_36653].x));
                float2 _36687 = float2(as_type<half2>(_1971._m0[_36653].w));
                float2 _36696 = float2(as_type<half2>(_1971._m0[_36657].z));
                float3 _36784 = (((((((float3(float2(as_type<half2>(_1971._m0[_36560].x)), _36669.x) * 0.2820949852466583251953125) + (float3(_36669.y, float2(as_type<half2>(_1971._m0[_36560].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_36560].w)), _36678.x) * _34864)) + (float3(_36678.y, float2(as_type<half2>(_1971._m0[_36653].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_36653].z)), _36687.x) * _34875)) + (float3(_36687.y, float2(as_type<half2>(_1971._m0[_36657].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_36657].y)), _36696.x) * _34889)) + (float3(_36696.y, float2(as_type<half2>(_1971._m0[_36657].w))) * _34895);
                int3 _36812 = min((_34502 + int3(1)), _34928);
                int _36829 = _34758 + ((_36812.x + (_34934 * (_36812.y + (_34938 * _36812.z)))) * 4);
                float3 _36850 = (((((float3(_36812) + float3(0.5)) / _34454) * _34443) * 2.0) - _34443) - _34681;
                float _36860 = dot(_36850 * rsqrt(fast::max(dot(_36850, _36850), 1.0000000133514319600180897396058e-10)), _34781) + 1.0;
                int _36892 = _36829 + 3;
                float _36878 = ((_35790 * _34506.z) * ((0.25 * (_36860 * _36860)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36892])[1u])).y > 0.5);
                int _36922 = _36829 + 1;
                int _36926 = _36829 + 2;
                float2 _36938 = float2(as_type<half2>(_1971._m0[_36829].y));
                float2 _36947 = float2(as_type<half2>(_1971._m0[_36922].x));
                float2 _36956 = float2(as_type<half2>(_1971._m0[_36922].w));
                float2 _36965 = float2(as_type<half2>(_1971._m0[_36926].z));
                float3 _37053 = (((((((float3(float2(as_type<half2>(_1971._m0[_36829].x)), _36938.x) * 0.2820949852466583251953125) + (float3(_36938.y, float2(as_type<half2>(_1971._m0[_36829].z))) * _34861)) + (float3(float2(as_type<half2>(_1971._m0[_36829].w)), _36947.x) * _34864)) + (float3(_36947.y, float2(as_type<half2>(_1971._m0[_36922].y))) * _34867)) + (float3(float2(as_type<half2>(_1971._m0[_36922].z)), _36956.x) * _34875)) + (float3(_36956.y, float2(as_type<half2>(_1971._m0[_36926].x))) * _34881)) + (float3(float2(as_type<half2>(_1971._m0[_36926].y)), _36965.x) * _34889)) + (float3(_36965.y, float2(as_type<half2>(_1971._m0[_36926].w))) * _34895);
                float4 _34612 = ((_34573 + float4((_36515 + (float3(float2(as_type<half2>(_1971._m0[_36354].x)), float2(as_type<half2>(_1971._m0[_36354].y)).x) * _34909)) * _36340, _36340)) + float4((_36784 + (float3(float2(as_type<half2>(_1971._m0[_36623].x)), float2(as_type<half2>(_1971._m0[_36623].y)).x) * _34909)) * _36609, _36609)) + float4((_37053 + (float3(float2(as_type<half2>(_1971._m0[_36892].x)), float2(as_type<half2>(_1971._m0[_36892].y)).x) * _34909)) * _36878, _36878);
                float _34616 = _34612.w;
                float3 _43662;
                if (_34616 > 9.9999997473787516355514526367188e-06)
                {
                    _43662 = mix(_42802, (fast::max(_34612.xyz, float3(0.0)) / float3(_34616)) * _34752.z, float3(_43333));
                }
                else
                {
                    _43662 = _42802;
                }
                _43661 = _43662;
            }
            _42803 = _42802;
        }
        else
        {
            _42803 = _42798;
        }
        _43010 = _42803 * _41256;
    }
    else
    {
        _43010 = mix(mix(_42383, _41198, float3(_3565._m1.y)) + (((_3565._m5.xyz * _7538.xyz) * (float3(1.0) + in.m_7143.yzw)) * in.m_7448.z), _458._m7.xyz, float3(_42592));
    }
    float3 _43039;
    if (_458._m33.w > 0.5)
    {
        _43039 = _43010 / (float3(1.0) + _43010);
    }
    else
    {
        _43039 = _43010;
    }
    bool _7684 = _4495._m1.w > 0.5;
    bool _7690;
    if (_7684)
    {
        _7690 = _458._m33.w < 0.5;
    }
    else
    {
        _7690 = _7684;
    }
    float _43040;
    if (_7690)
    {
        _43040 = (-1.0) - fast::max(dot(_43015 * (1.0 - _42592), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _43040 = ((in.m_6815.w * _3565._m0.w) * _40094.w) * in.m_6835.w;
    }
    out.m_7707 = float4(_43039, _43040);
    float2 _43332;
    do
    {
        if (in.m_7717.w <= 0.0)
        {
            _43332 = float2(0.0);
            break;
        }
        _43332 = ((in.m_7717.xy / float2(in.m_7717.w)) - (in.m_7716.xy / float2(in.m_7716.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7715 = _43332;
    return out;
}

