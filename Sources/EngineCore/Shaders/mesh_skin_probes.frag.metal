// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 207e2c0958439985
// glsl-fnv1a64: 85dc6b26f875615b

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

constant float3 _40106 = {};
constant float2 _40144 = {};
constant float4 _40159 = {};
constant float _43851 = {};

constant spvUnsafeArray<float3, 4> _1132 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1449 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1458 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2042 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3277 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4601 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7688 [[color(0)]];
    float2 m_7696 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4252 [[user(locn0)]];
    float3 m_3634 [[user(locn1)]];
    float2 m_6220 [[user(locn2)]];
    float4 m_6815 [[user(locn3)]];
    float3 m_3667 [[user(locn4)]];
    float4 m_7134 [[user(locn5)]];
    float4 m_7697 [[user(locn6)]];
    float4 m_7698 [[user(locn7)]];
    float4 m_3639 [[user(locn8)]];
    float3 m_3773 [[user(locn11)]];
    float3 m_3775 [[user(locn12)]];
    float3 m_3777 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3563& _3565 [[buffer(2)]], constant _4243& _4245 [[buffer(3)]], constant _4277& _4279 [[buffer(4)]], constant _4285& _4287 [[buffer(5)]], constant _4378& _4380 [[buffer(6)]], constant _4399& _4401 [[buffer(7)]], constant _456& _458 [[buffer(15)]], constant _4493& _4495 [[buffer(16)]], const device _1969& _1971 [[buffer(21)]], const device _1651& _1653 [[buffer(22)]], texture2d<float> _478 [[texture(0)]], texture2d<float> _6806 [[texture(1)]], texture2d<float> _7213 [[texture(2)]], texture2d<float> _4029 [[texture(3)]], texture2d<float> _6897 [[texture(4)]], texture2d<float> _7517 [[texture(5)]], texture2d<float> _3220 [[texture(6)]], texture2d<float> _3321 [[texture(7)]], sampler _478Smplr [[sampler(0)]], sampler _3222 [[sampler(1)]], sampler _3323 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6796 = float2(dot(_3565._m2.xy, in.m_6220) + _3565._m2.z, dot(_3565._m3.xy, in.m_6220) + _3565._m3.z);
    bool _6800 = _3565._m7.x > 0.0;
    float4 _40075;
    float3 _40093;
    float3 _40113;
    float2 _40132;
    float4 _40151;
    float2 _40176;
    float4 _40196;
    float2 _40223;
    float4 _40245;
    if (_6800)
    {
        float3 _7838 = fast::normalize(transpose(float3x3(in.m_3773, in.m_3775, in.m_3777)) * fast::normalize(in.m_3634));
        float3 _7844 = fast::max(abs(_7838) - float3(0.5), float3(0.0));
        float3 _7847 = _7844 * _7844;
        float3 _7859 = _7847 / float3(fast::max((_7847.x + _7847.y) + _7847.z, 9.9999999392252902907785028219223e-09));
        float3 _7862 = in.m_3667 * _3565._m7.x;
        float3 _7864 = dfdx(in.m_3667);
        float3 _7866 = _7864 * _3565._m7.x;
        float3 _7868 = dfdy(in.m_3667);
        float3 _7870 = _7868 * _3565._m7.x;
        bool _7929 = (_3565._m7.y > 0.5) && (_3565._m7.y < 1.5);
        float2 _40063;
        if (_7929)
        {
            _40063 = _7862.yz;
        }
        else
        {
            _40063 = float2(_7862.z, -_7862.y);
        }
        float2 _7878 = _40063 + _3565._m7.zw;
        bool _7946 = _3565._m7.y > 1.5;
        float2 _40064;
        if (_7946)
        {
            _40064 = _7862.zx;
        }
        else
        {
            _40064 = _7862.xz;
        }
        float2 _7883 = _40064 + _3565._m7.zw;
        float2 _40065;
        if (_7929)
        {
            _40065 = _7862.yx;
        }
        else
        {
            _40065 = float2(_7862.x, -_7862.y);
        }
        float2 _7888 = _40065 + _3565._m7.zw;
        float2 _40066;
        if (_7929)
        {
            _40066 = _7866.yz;
        }
        else
        {
            _40066 = float2(_7866.z, -_7866.y);
        }
        float2 _40067;
        if (_7929)
        {
            _40067 = _7870.yz;
        }
        else
        {
            _40067 = float2(_7870.z, -_7870.y);
        }
        float4 _7899 = float4(_40066, _40067);
        float2 _40068;
        if (_7946)
        {
            _40068 = _7866.zx;
        }
        else
        {
            _40068 = _7866.xz;
        }
        float2 _40069;
        if (_7946)
        {
            _40069 = _7870.zx;
        }
        else
        {
            _40069 = _7870.xz;
        }
        float4 _7910 = float4(_40068, _40069);
        float2 _40070;
        if (_7929)
        {
            _40070 = _7866.yx;
        }
        else
        {
            _40070 = float2(_7866.x, -_7866.y);
        }
        float2 _40071;
        if (_7929)
        {
            _40071 = _7870.yx;
        }
        else
        {
            _40071 = float2(_7870.x, -_7870.y);
        }
        float4 _7921 = float4(_40070, _40071);
        float _8085 = _7859.x;
        float4 _40072;
        if (_8085 > 0.0)
        {
            _40072 = _6806.sample(_3222, _7878, gradient2d(_7899.xy, _7899.zw)) * _8085;
        }
        else
        {
            _40072 = float4(0.0);
        }
        float _8104 = _7859.y;
        float4 _40073;
        if (_8104 > 0.0)
        {
            _40073 = _40072 + (_6806.sample(_3222, _7883, gradient2d(_7910.xy, _7910.zw)) * _8104);
        }
        else
        {
            _40073 = _40072;
        }
        float _8123 = _7859.z;
        float4 _40074;
        if (_8123 > 0.0)
        {
            _40074 = _40073 + (_6806.sample(_3222, _7888, gradient2d(_7921.xy, _7921.zw)) * _8123);
        }
        else
        {
            _40074 = _40073;
        }
        _40245 = _7921;
        _40223 = _7888;
        _40196 = _7910;
        _40176 = _7883;
        _40151 = _7899;
        _40132 = _7878;
        _40113 = _7859;
        _40093 = _7838;
        _40075 = _40074;
    }
    else
    {
        _40245 = _40159;
        _40223 = _40144;
        _40196 = _40159;
        _40176 = _40144;
        _40151 = _40159;
        _40132 = _40144;
        _40113 = _40106;
        _40093 = _40106;
        _40075 = _6806.sample(_3222, _6796);
    }
    float3 _6824 = (in.m_6815.xyz * _3565._m0.xyz) * _40075.xyz;
    float3 _40078;
    if (_3565._m1.x > 0.5)
    {
        float2 _6845 = floor(in.m_4252.xz * float2(0.5));
        _40078 = _6824 * ((mod(abs(_6845.x + _6845.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40078 = _6824;
    }
    float3 _40450;
    float _41039;
    float2 _41113;
    if (_3565._m3.w > 0.5)
    {
        float3 _8200;
        float2 _8207;
        float _40076;
        do
        {
            float3 _8171 = float4(_3565._m2.w, _3565._m3.w, 0.0, 0.0).xyy;
            float3 _8174 = floor(_8171 * float3(1.52587890625e-05));
            float3 _8179 = _8171 - (_8174 * 65536.0);
            float3 _8182 = floor(_8179 * float3(0.00390625));
            float3 _8190 = _8179 - (_8182 * 256.0);
            _8200 = (float3(_8190.x, _8182.x, _8174.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8207 = float2(_8190.y, _8182.y) * float2(0.0039215688593685626983642578125);
            float _8210 = _8174.y - 128.0;
            float _8216 = floor(_8210 * 0.03125) * 0.3333333432674407958984375;
            float3 _8222 = fast::normalize(in.m_3634);
            float _8226 = dot(_8222, in.m_3639.xyz);
            float _8238 = (_8226 / fast::max(length(in.m_3639.xyz - (_8222 * _8226)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8238) < (-2.0))
            {
                _40076 = 0.0;
                break;
            }
            float3 _8246 = in.m_3667 * (4.0 * exp2(mod(_8210, 32.0) * 0.3333333432674407958984375));
            float3 _8290 = floor(_8246);
            float3 _8293 = _8246 - _8290;
            float3 _8301 = (_8293 * _8293) * (float3(3.0) - (_8293 * 2.0));
            uint3 _8368 = uint3(int3(_8290));
            uint _8381 = (((_8368.x * 1597334677u) ^ (_8368.y * 3812015801u)) ^ (_8368.z * 2798796415u)) * 1597334677u;
            uint3 _8396 = uint3(int3(_8290 + float3(1.0, 0.0, 0.0)));
            uint _8409 = (((_8396.x * 1597334677u) ^ (_8396.y * 3812015801u)) ^ (_8396.z * 2798796415u)) * 1597334677u;
            float _8310 = _8301.x;
            uint3 _8424 = uint3(int3(_8290 + float3(0.0, 1.0, 0.0)));
            uint _8437 = (((_8424.x * 1597334677u) ^ (_8424.y * 3812015801u)) ^ (_8424.z * 2798796415u)) * 1597334677u;
            uint3 _8452 = uint3(int3(_8290 + float3(1.0, 1.0, 0.0)));
            uint _8465 = (((_8452.x * 1597334677u) ^ (_8452.y * 3812015801u)) ^ (_8452.z * 2798796415u)) * 1597334677u;
            float _8326 = _8301.y;
            uint3 _8480 = uint3(int3(_8290 + float3(0.0, 0.0, 1.0)));
            uint _8493 = (((_8480.x * 1597334677u) ^ (_8480.y * 3812015801u)) ^ (_8480.z * 2798796415u)) * 1597334677u;
            uint3 _8508 = uint3(int3(_8290 + float3(1.0, 0.0, 1.0)));
            uint _8521 = (((_8508.x * 1597334677u) ^ (_8508.y * 3812015801u)) ^ (_8508.z * 2798796415u)) * 1597334677u;
            uint3 _8536 = uint3(int3(_8290 + float3(0.0, 1.0, 1.0)));
            uint _8549 = (((_8536.x * 1597334677u) ^ (_8536.y * 3812015801u)) ^ (_8536.z * 2798796415u)) * 1597334677u;
            uint3 _8564 = uint3(int3(_8290 + float3(1.0)));
            uint _8577 = (((_8564.x * 1597334677u) ^ (_8564.y * 3812015801u)) ^ (_8564.z * 2798796415u)) * 1597334677u;
            float3 _8252 = (_8246 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8603 = floor(_8252);
            float3 _8606 = _8252 - _8603;
            float3 _8614 = (_8606 * _8606) * (float3(3.0) - (_8606 * 2.0));
            uint3 _8681 = uint3(int3(_8603));
            uint _8694 = (((_8681.x * 1597334677u) ^ (_8681.y * 3812015801u)) ^ (_8681.z * 2798796415u)) * 1597334677u;
            uint3 _8709 = uint3(int3(_8603 + float3(1.0, 0.0, 0.0)));
            uint _8722 = (((_8709.x * 1597334677u) ^ (_8709.y * 3812015801u)) ^ (_8709.z * 2798796415u)) * 1597334677u;
            float _8623 = _8614.x;
            uint3 _8737 = uint3(int3(_8603 + float3(0.0, 1.0, 0.0)));
            uint _8750 = (((_8737.x * 1597334677u) ^ (_8737.y * 3812015801u)) ^ (_8737.z * 2798796415u)) * 1597334677u;
            uint3 _8765 = uint3(int3(_8603 + float3(1.0, 1.0, 0.0)));
            uint _8778 = (((_8765.x * 1597334677u) ^ (_8765.y * 3812015801u)) ^ (_8765.z * 2798796415u)) * 1597334677u;
            float _8639 = _8614.y;
            uint3 _8793 = uint3(int3(_8603 + float3(0.0, 0.0, 1.0)));
            uint _8806 = (((_8793.x * 1597334677u) ^ (_8793.y * 3812015801u)) ^ (_8793.z * 2798796415u)) * 1597334677u;
            uint3 _8821 = uint3(int3(_8603 + float3(1.0, 0.0, 1.0)));
            uint _8834 = (((_8821.x * 1597334677u) ^ (_8821.y * 3812015801u)) ^ (_8821.z * 2798796415u)) * 1597334677u;
            uint3 _8849 = uint3(int3(_8603 + float3(0.0, 1.0, 1.0)));
            uint _8862 = (((_8849.x * 1597334677u) ^ (_8849.y * 3812015801u)) ^ (_8849.z * 2798796415u)) * 1597334677u;
            uint3 _8877 = uint3(int3(_8603 + float3(1.0)));
            uint _8890 = (((_8877.x * 1597334677u) ^ (_8877.y * 3812015801u)) ^ (_8877.z * 2798796415u)) * 1597334677u;
            float _8257 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8216);
            float _8261 = ((mix(mix(mix(float((_8381 ^ (_8381 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8409 ^ (_8409 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8310), mix(float((_8437 ^ (_8437 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8465 ^ (_8465 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8310), _8326), mix(mix(float((_8493 ^ (_8493 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8521 ^ (_8521 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8310), mix(float((_8549 ^ (_8549 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8577 ^ (_8577 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8310), _8326), _8301.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8694 ^ (_8694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8722 ^ (_8722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8623), mix(float((_8750 ^ (_8750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8778 ^ (_8778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8623), _8639), mix(mix(float((_8806 ^ (_8806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8834 ^ (_8834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8623), mix(float((_8862 ^ (_8862 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8890 ^ (_8890 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8623), _8639), _8614.z) * 0.3499999940395355224609375)) - 0.5;
            _40076 = smoothstep(-_8257, _8257, (_8238 + (-24.450000762939453125)) + (_8261 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8216)));
            break;
        } while(false);
        _41113 = _8207;
        _41039 = _40076;
        _40450 = mix(_40078, (in.m_6815.xyz * _8200) * mix(float3(1.0), _40075.xyz * 2.0, float3(0.5)), float3(_40076));
    }
    else
    {
        _41113 = float2(0.0);
        _41039 = 0.0;
        _40450 = _40078;
    }
    float3 _6887 = fast::normalize(in.m_3634);
    bool _6891 = _3565._m6.w < (-0.5);
    float3 _40082;
    float3 _40090;
    float4 _40922;
    if (_6891)
    {
        float4 _6902 = _6897.sample(_3222, in.m_6220);
        float3 _6912 = in.m_3639.xyz - (_6887 * dot(_6887, in.m_3639.xyz));
        float3 _40081;
        if (dot(_6912, _6912) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6920 = fast::normalize(_6912);
            _40081 = fast::normalize(((_6920 * ((_6902.x * 2.0) - 1.0)) + ((cross(_6887, _6920) * ((in.m_3639.w < 0.0) ? (-1.0) : 1.0)) * ((_6902.y * 2.0) - 1.0))) + (_6887 * ((_6902.z * 2.0) - 1.0)));
        }
        else
        {
            _40081 = _6887;
        }
        float3 _40108;
        if (_6800)
        {
            _40108 = fast::normalize(transpose(float3x3(in.m_3773, in.m_3775, in.m_3777)) * _40081);
        }
        else
        {
            _40108 = _40093;
        }
        _40922 = _6902;
        _40090 = _40108;
        _40082 = _40081;
    }
    else
    {
        _40922 = float4(0.5, 0.5, 1.0, 1.0);
        _40090 = _40093;
        _40082 = _6887;
    }
    bool _6976 = _3565._m6.y > 0.5;
    float3 _40268;
    if (_6976 && _6800)
    {
        bool _8937 = (_3565._m7.y > 0.5) && (_3565._m7.y < 1.5);
        float3 _8940 = sign(_40090 + float3(9.9999999747524270787835121154785e-07));
        float3 _40214;
        if (_40113.x > 0.0)
        {
            bool3 _8946 = bool3(_8937);
            float3 _8947 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8946);
            float3 _8950 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8946);
            float3 _8955 = float3(_8940.x, 0.0, 0.0);
            float4 _9068 = _4029.sample(_3222, _40132, gradient2d(_40151.xy, _40151.zw));
            float3 _40164;
            if (_3565._m6.z > 0.5)
            {
                float2 _40163;
                if (_3565._m6.z > 1.5)
                {
                    _40163 = _9068.xw;
                }
                else
                {
                    _40163 = _9068.xy;
                }
                float2 _9130 = (_40163 * 2.0) - float2(1.0);
                _40164 = float3(_9130, sqrt(fast::clamp(1.0 - dot(_9130, _9130), 0.0, 1.0)));
            }
            else
            {
                _40164 = (_9068.xyz * 2.0) - float3(1.0);
            }
            float2 _9152 = _40164.xy * _3565._m4.z;
            float3 _37742 = _40164;
            _37742.x = _9152.x;
            _37742.y = _9152.y;
            float3 _9080 = float3(dot(_40090, _8947), dot(_40090, _8950), dot(_40090, _8955)) + float3(0.0, 0.0, 1.0);
            float3 _9082 = _37742 * float3(-1.0, -1.0, 1.0);
            float3 _9093 = ((_9080 * dot(_9080, _9082)) / float3(_9080.z)) - _9082;
            _40214 = (((_8947 * _9093.x) + (_8950 * _9093.y)) + (_8955 * _9093.z)) * _40113.x;
        }
        else
        {
            _40214 = float3(0.0);
        }
        float3 _40263;
        if (_40113.y > 0.0)
        {
            bool3 _8971 = bool3(_3565._m7.y > 1.5);
            float3 _8972 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8971);
            float3 _8976 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8971);
            float3 _8981 = float3(0.0, _8940.y, 0.0);
            float4 _9173 = _4029.sample(_3222, _40176, gradient2d(_40196.xy, _40196.zw));
            float3 _40208;
            if (_3565._m6.z > 0.5)
            {
                float2 _40207;
                if (_3565._m6.z > 1.5)
                {
                    _40207 = _9173.xw;
                }
                else
                {
                    _40207 = _9173.xy;
                }
                float2 _9235 = (_40207 * 2.0) - float2(1.0);
                _40208 = float3(_9235, sqrt(fast::clamp(1.0 - dot(_9235, _9235), 0.0, 1.0)));
            }
            else
            {
                _40208 = (_9173.xyz * 2.0) - float3(1.0);
            }
            float2 _9257 = _40208.xy * _3565._m4.z;
            float3 _37753 = _40208;
            _37753.x = _9257.x;
            _37753.y = _9257.y;
            float3 _9185 = float3(dot(_40090, _8972), dot(_40090, _8976), dot(_40090, _8981)) + float3(0.0, 0.0, 1.0);
            float3 _9187 = _37753 * float3(-1.0, -1.0, 1.0);
            float3 _9198 = ((_9185 * dot(_9185, _9187)) / float3(_9185.z)) - _9187;
            _40263 = _40214 + ((((_8972 * _9198.x) + (_8976 * _9198.y)) + (_8981 * _9198.z)) * _40113.y);
        }
        else
        {
            _40263 = _40214;
        }
        float3 _40264;
        if (_40113.z > 0.0)
        {
            bool3 _8996 = bool3(_8937);
            float3 _8997 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8996);
            float3 _9000 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8996);
            float3 _9005 = float3(0.0, 0.0, _8940.z);
            float4 _9278 = _4029.sample(_3222, _40223, gradient2d(_40245.xy, _40245.zw));
            float3 _40257;
            if (_3565._m6.z > 0.5)
            {
                float2 _40256;
                if (_3565._m6.z > 1.5)
                {
                    _40256 = _9278.xw;
                }
                else
                {
                    _40256 = _9278.xy;
                }
                float2 _9340 = (_40256 * 2.0) - float2(1.0);
                _40257 = float3(_9340, sqrt(fast::clamp(1.0 - dot(_9340, _9340), 0.0, 1.0)));
            }
            else
            {
                _40257 = (_9278.xyz * 2.0) - float3(1.0);
            }
            float2 _9362 = _40257.xy * _3565._m4.z;
            float3 _37764 = _40257;
            _37764.x = _9362.x;
            _37764.y = _9362.y;
            float3 _9290 = float3(dot(_40090, _8997), dot(_40090, _9000), dot(_40090, _9005)) + float3(0.0, 0.0, 1.0);
            float3 _9292 = _37764 * float3(-1.0, -1.0, 1.0);
            float3 _9303 = ((_9290 * dot(_9290, _9292)) / float3(_9290.z)) - _9292;
            _40264 = _40263 + ((((_8997 * _9303.x) + (_9000 * _9303.y)) + (_9005 * _9303.z)) * _40113.z);
        }
        else
        {
            _40264 = _40263;
        }
        float3 _9026 = cross(in.m_3773, in.m_3775);
        _40268 = fast::normalize((float3x3(cross(in.m_3775, in.m_3777), cross(in.m_3777, in.m_3773), _9026) * _40264) * ((dot(_9026, in.m_3777) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _40269;
        if (_6976)
        {
            float3 _6997 = in.m_3639.xyz - (_40082 * dot(_40082, in.m_3639.xyz));
            float3 _40270;
            if (dot(_6997, _6997) > 9.9999999600419720025001879548654e-13)
            {
                float3 _7005 = fast::normalize(_6997);
                float4 _7020 = _4029.sample(_3222, _6796);
                float3 _40085;
                if (_3565._m6.z > 0.5)
                {
                    float2 _40084;
                    if (_3565._m6.z > 1.5)
                    {
                        _40084 = _7020.xw;
                    }
                    else
                    {
                        _40084 = _7020.xy;
                    }
                    float2 _7041 = (_40084 * 2.0) - float2(1.0);
                    _40085 = float3(_7041, sqrt(fast::clamp(1.0 - dot(_7041, _7041), 0.0, 1.0)));
                }
                else
                {
                    _40085 = (_7020.xyz * 2.0) - float3(1.0);
                }
                float2 _7063 = _40085.xy * _3565._m4.z;
                _40270 = fast::normalize(((_7005 * _7063.x) + ((cross(_40082, _7005) * ((in.m_3639.w < 0.0) ? (-1.0) : 1.0)) * _7063.y)) + (_40082 * _40085.z));
            }
            else
            {
                _40270 = _40082;
            }
            _40269 = _40270;
        }
        else
        {
            _40269 = _40082;
        }
        _40268 = _40269;
    }
    bool _7086 = _3565._m5.w > 0.5;
    float _40265;
    if (_7086)
    {
        _40265 = fast::clamp(_3565._m1.z, 0.0, 1.0);
    }
    else
    {
        _40265 = 0.0;
    }
    bool _7102;
    if (_7086)
    {
        _7102 = !gl_FrontFacing;
    }
    else
    {
        _7102 = _7086;
    }
    float3 _40380;
    if (_7102 && (_40265 <= 0.0))
    {
        _40380 = -_40268;
    }
    else
    {
        _40380 = _40268;
    }
    float3 _7114 = fast::normalize(_458._m4.xyz);
    float3 _7120 = _458._m6.xyz - in.m_4252;
    float3 _7121 = fast::normalize(_7120);
    float3 _7126 = fast::normalize(_7114 + _7121);
    float3 _7132 = _6887 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7137 = in.m_7134.x > 0.5;
    float3 _41179;
    float _41222;
    if ((_458._m5.w > 0.5) && _7137)
    {
        float _9404;
        float _40348;
        float3 _40349;
        do
        {
            int _9396 = int(_458._m21.x);
            _9404 = dot(_458._m20.xyz, in.m_4252) + _458._m20.w;
            int _40271;
            _40271 = 0;
            for (;;)
            {
                bool _9410 = _40271 < (_9396 - 1);
                bool _9418;
                if (_9410)
                {
                    _9418 = _9404 > _458._m16[_40271];
                }
                else
                {
                    _9418 = _9410;
                }
                if (_9418)
                {
                    _40271++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9404 > _458._m16[_40271])
            {
                _40349 = float3(1.0);
                _40348 = 1.0;
                break;
            }
            float _9539;
            bool _9540;
            float _9436 = dot(_7132, _7114);
            float _9442 = sqrt(fast::max(1.0 - (_9436 * _9436), 0.0));
            float _40273;
            do
            {
                _9539 = _458._m25.z;
                _9540 = _9539 <= 0.0;
                if (_9540)
                {
                    _40273 = _458._m22.z;
                    break;
                }
                _40273 = fast::max(_458._m25.w * (length(float3(_458._m14[_40271][0].x, _458._m14[_40271][1].x, _458._m14[_40271][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                break;
            } while(false);
            float _40291;
            do
            {
                float4 _9597 = _458._m14[_40271] * float4(in.m_4252 + (_7132 * (_458._m18[_40271] * (1.0 + (_40273 * _9442)))), 1.0);
                float _9600 = _9597.x;
                bool _9601 = _9600 < 0.0;
                bool _9608;
                if (!_9601)
                {
                    _9608 = _9600 > 1.0;
                }
                else
                {
                    _9608 = _9601;
                }
                bool _9615;
                if (!_9608)
                {
                    _9615 = _9597.y < 0.0;
                }
                else
                {
                    _9615 = _9608;
                }
                bool _9622;
                if (!_9615)
                {
                    _9622 = _9597.y > 1.0;
                }
                else
                {
                    _9622 = _9615;
                }
                if (_9622)
                {
                    _40291 = 1.0;
                    break;
                }
                float2 _9635 = float2(float(_40271 & 1), float(_40271 >> 1)) * _458._m23.xy;
                float _9642 = fast::min(_9597.z, 1.0) - _458._m19[_40271];
                float2 _9665 = _9635 + (_9597.xy * _458._m23.xy);
                float2 _9678 = _458._m22.xy * 0.5;
                float4 _9691 = float4(_9635 + _9678, (_9635 + _458._m23.xy) - _9678);
                float _40289;
                do
                {
                    int _9708 = int(_9539);
                    if (_9708 > 0)
                    {
                        float2 _9742 = _458._m22.xy * _40273;
                        float _9744 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9752 = 1.0 / float(_9708);
                        float _40287;
                        float _40288;
                        float2 _40290;
                        _40290 = float2(cos(_9744), sin(_9744));
                        _40288 = 0.0;
                        _40287 = 0.0;
                        for (int _40286 = 0; _40286 < _9708; )
                        {
                            float _9763 = (float(_40286) + 0.5) * _9752;
                            float _9770 = 1.0 - (0.5 * _9763);
                            float2 _9780 = fast::clamp(_9665 + ((_40290 * sqrt(_9763)) * _9742), _9691.xy, _9691.zw);
                            _40290 = float2((_40290.x * (-0.7373688220977783203125)) - (_40290.y * 0.675490319728851318359375), (_40290.x * 0.675490319728851318359375) + (_40290.y * (-0.7373688220977783203125)));
                            _40288 += _9770;
                            _40287 += (_9770 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9780, _9642).xy, _9642));
                            _40286++;
                            continue;
                        }
                        _40289 = _40287 / _40288;
                        break;
                    }
                    float _40285;
                    do
                    {
                        int _9856 = int(_458._m22.z);
                        if (_9856 <= 0)
                        {
                            _40285 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_9665, _9691.xy, _9691.zw), _9642).xy, _9642);
                            break;
                        }
                        float2 _9879 = (_9665 / _458._m22.xy) + float2(0.5);
                        float2 _9880 = floor(_9879);
                        float2 _9885 = _9879 - _9880;
                        float2 _9888 = _9880 - float2(0.5);
                        bool _9892 = _9856 == 1;
                        spvUnsafeArray<float2, 3> _9840;
                        spvUnsafeArray<float2, 3> _9841;
                        if (_9892)
                        {
                            float2 _9895 = _9885 * 2.0;
                            _9840[0] = float2(3.0) - _9895;
                            _9840[1] = float2(1.0) + _9895;
                            _9841[0] = ((float2(2.0) - _9885) / _9840[0]) - float2(1.0);
                            _9841[1] = (_9885 / _9840[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9922 = _9885 * 3.0;
                            _9840[0] = float2(4.0) - _9922;
                            _9840[1] = float2(7.0);
                            _9840[2] = float2(1.0) + _9922;
                            _9841[0] = ((float2(3.0) - (_9885 * 2.0)) / _9840[0]) - float2(2.0);
                            _9841[1] = (float2(3.0) + _9885) / _9840[1];
                            _9841[2] = (_9885 / _9840[2]) + float2(2.0);
                        }
                        int _43866 = _9892 ? 2 : 3;
                        int _40275;
                        float _40278;
                        _40278 = 0.0;
                        _40275 = 0;
                        float _40284;
                        for (; _40275 < _43866; _40278 = _40284, _40275++)
                        {
                            _40284 = _40278;
                            for (int _40281 = 0; _40281 < _43866; )
                            {
                                float2 _9984 = fast::clamp(_458._m22.xy * (_9888 + float2(_9841[_40281].x, _9841[_40275].y)), _9691.xy, _9691.zw);
                                _40284 += ((_9840[_40281].x * _9840[_40275].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9984, _9642).xy, _9642));
                                _40281++;
                                continue;
                            }
                        }
                        _40285 = _40278 * (_9892 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _40289 = _40285;
                    break;
                } while(false);
                _40291 = _40289;
                break;
            } while(false);
            float3 _40343;
            float _40346;
            if (_9404 > _458._m17[_40271])
            {
                float _9478 = (_9404 - _458._m17[_40271]) / (_458._m16[_40271] - _458._m17[_40271]);
                int _9480 = _40271 + 1;
                float3 _40344;
                float _40347;
                if (_9480 < _9396)
                {
                    float _40302;
                    do
                    {
                        if (_9540)
                        {
                            _40302 = _458._m22.z;
                            break;
                        }
                        _40302 = fast::max(_458._m25.w * (length(float3(_458._m14[_9480][0].x, _458._m14[_9480][1].x, _458._m14[_9480][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                        break;
                    } while(false);
                    float _40321;
                    do
                    {
                        float4 _10083 = _458._m14[_9480] * float4(in.m_4252 + (_7132 * (_458._m18[_9480] * (1.0 + (_40302 * _9442)))), 1.0);
                        float _10086 = _10083.x;
                        bool _10087 = _10086 < 0.0;
                        bool _10094;
                        if (!_10087)
                        {
                            _10094 = _10086 > 1.0;
                        }
                        else
                        {
                            _10094 = _10087;
                        }
                        bool _10101;
                        if (!_10094)
                        {
                            _10101 = _10083.y < 0.0;
                        }
                        else
                        {
                            _10101 = _10094;
                        }
                        bool _10108;
                        if (!_10101)
                        {
                            _10108 = _10083.y > 1.0;
                        }
                        else
                        {
                            _10108 = _10101;
                        }
                        if (_10108)
                        {
                            _40321 = 1.0;
                            break;
                        }
                        float2 _10121 = float2(float(_9480 & 1), float(_9480 >> 1)) * _458._m23.xy;
                        float _10128 = fast::min(_10083.z, 1.0) - _458._m19[_9480];
                        float2 _10151 = _10121 + (_10083.xy * _458._m23.xy);
                        float2 _10164 = _458._m22.xy * 0.5;
                        float4 _10177 = float4(_10121 + _10164, (_10121 + _458._m23.xy) - _10164);
                        float _40319;
                        do
                        {
                            int _10194 = int(_9539);
                            if (_10194 > 0)
                            {
                                float2 _10228 = _458._m22.xy * _40302;
                                float _10230 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10238 = 1.0 / float(_10194);
                                float _40317;
                                float _40318;
                                float2 _40320;
                                _40320 = float2(cos(_10230), sin(_10230));
                                _40318 = 0.0;
                                _40317 = 0.0;
                                for (int _40316 = 0; _40316 < _10194; )
                                {
                                    float _10249 = (float(_40316) + 0.5) * _10238;
                                    float _10256 = 1.0 - (0.5 * _10249);
                                    float2 _10266 = fast::clamp(_10151 + ((_40320 * sqrt(_10249)) * _10228), _10177.xy, _10177.zw);
                                    _40320 = float2((_40320.x * (-0.7373688220977783203125)) - (_40320.y * 0.675490319728851318359375), (_40320.x * 0.675490319728851318359375) + (_40320.y * (-0.7373688220977783203125)));
                                    _40318 += _10256;
                                    _40317 += (_10256 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10266, _10128).xy, _10128));
                                    _40316++;
                                    continue;
                                }
                                _40319 = _40317 / _40318;
                                break;
                            }
                            float _40315;
                            do
                            {
                                int _10342 = int(_458._m22.z);
                                if (_10342 <= 0)
                                {
                                    _40315 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_10151, _10177.xy, _10177.zw), _10128).xy, _10128);
                                    break;
                                }
                                float2 _10365 = (_10151 / _458._m22.xy) + float2(0.5);
                                float2 _10366 = floor(_10365);
                                float2 _10371 = _10365 - _10366;
                                float2 _10374 = _10366 - float2(0.5);
                                bool _10378 = _10342 == 1;
                                spvUnsafeArray<float2, 3> _10326;
                                spvUnsafeArray<float2, 3> _10327;
                                if (_10378)
                                {
                                    float2 _10381 = _10371 * 2.0;
                                    _10326[0] = float2(3.0) - _10381;
                                    _10326[1] = float2(1.0) + _10381;
                                    _10327[0] = ((float2(2.0) - _10371) / _10326[0]) - float2(1.0);
                                    _10327[1] = (_10371 / _10326[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10408 = _10371 * 3.0;
                                    _10326[0] = float2(4.0) - _10408;
                                    _10326[1] = float2(7.0);
                                    _10326[2] = float2(1.0) + _10408;
                                    _10327[0] = ((float2(3.0) - (_10371 * 2.0)) / _10326[0]) - float2(2.0);
                                    _10327[1] = (float2(3.0) + _10371) / _10326[1];
                                    _10327[2] = (_10371 / _10326[2]) + float2(2.0);
                                }
                                int _43868 = _10378 ? 2 : 3;
                                int _40305;
                                float _40308;
                                _40308 = 0.0;
                                _40305 = 0;
                                float _40314;
                                for (; _40305 < _43868; _40308 = _40314, _40305++)
                                {
                                    _40314 = _40308;
                                    for (int _40311 = 0; _40311 < _43868; )
                                    {
                                        float2 _10470 = fast::clamp(_458._m22.xy * (_10374 + float2(_10327[_40311].x, _10327[_40305].y)), _10177.xy, _10177.zw);
                                        _40314 += ((_10326[_40311].x * _10326[_40305].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10470, _10128).xy, _10128));
                                        _40311++;
                                        continue;
                                    }
                                }
                                _40315 = _40308 * (_10378 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _40319 = _40315;
                            break;
                        } while(false);
                        _40321 = _40319;
                        break;
                    } while(false);
                    _40347 = mix(_40291, _40321, _9478);
                    _40344 = mix(_1132[_40271], _1132[_9480], float3(_9478));
                }
                else
                {
                    _40347 = mix(_40291, 1.0, _9478);
                    _40344 = _1132[_40271];
                }
                _40346 = _40347;
                _40343 = _40344;
            }
            else
            {
                _40346 = _40291;
                _40343 = _1132[_40271];
            }
            _40349 = select(float3(1.0), _40343, bool3(_458._m22.w > 0.5));
            _40348 = _40346;
            break;
        } while(false);
        float _41223;
        if (_40348 > 0.0)
        {
            float _40429;
            do
            {
                float _10531 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_40380, _7114));
                if ((_458._m21.y < 0.5) || (_10531 <= 0.0))
                {
                    _40429 = 1.0;
                    break;
                }
                int _10542 = int(_458._m24.w);
                int2 _10545 = int2(gl_FragCoord.xy);
                float2 _10552 = float2(_10545) / float2(float(1 << _10542));
                int2 _10556 = _10545 >> int2(_10542);
                int _10559 = int(_458._m21.y);
                float _10570 = (0.004999999888241291046142578125 * _9404) + 0.001000000047497451305389404296875;
                float _10572 = 0.100000001490116119384765625 * _9404;
                float _40407;
                float _40408;
                float _40409;
                _40409 = 0.0;
                _40408 = 255.0;
                _40407 = 0.0;
                float _40415;
                float _40420;
                float _40424;
                float _43468;
                int _40406 = -1;
                float _40416 = _10572;
                for (; _40406 <= 1; _40409 = _40420, _40408 = _43468, _40407 = _40424, _40406++, _40416 = _40415)
                {
                    _40424 = _40407;
                    _40420 = _40409;
                    _40415 = _40416;
                    _43468 = _40408;
                    float _43469;
                    float _43477;
                    float _43479;
                    float _43480;
                    for (int _40411 = -1; _40411 <= 1; _40424 = _43480, _40420 = _43479, _40415 = _43477, _40411++, _43468 = _43469)
                    {
                        int2 _10587 = _10556 + int2(_40411, _40406);
                        int _10589 = _10587.x;
                        bool _10590 = _10589 < 0;
                        bool _10597;
                        if (!_10590)
                        {
                            _10597 = _10587.y < 0;
                        }
                        else
                        {
                            _10597 = _10590;
                        }
                        bool _10605;
                        if (!_10597)
                        {
                            _10605 = _10589 >= _10559;
                        }
                        else
                        {
                            _10605 = _10597;
                        }
                        if (_10605)
                        {
                            _43480 = _40424;
                            _43479 = _40420;
                            _43477 = _40415;
                            _43469 = _43468;
                            continue;
                        }
                        float2 _10614 = fast::max(float2(1.5) - abs(_10552 - float2(_10587)), float2(0.0));
                        float _10619 = _10614.x * _10614.y;
                        int _10626 = (_10587.y * _10559) + _10589;
                        float _10634 = abs(as_type<float>(_1653._m0[_10626] & 4294967040u) - _9404);
                        bool _10637 = _10634 < _40415;
                        float _43472;
                        if (_10637)
                        {
                            _43472 = float(_1653._m0[_10626] & 255u);
                        }
                        else
                        {
                            _43472 = _43468;
                        }
                        float _43871 = _10637 ? _10634 : _40415;
                        if ((_10619 <= 0.0) || (_10634 > _10570))
                        {
                            _43480 = _40424;
                            _43479 = _40420;
                            _43477 = _43871;
                            _43469 = _43472;
                            continue;
                        }
                        _43480 = _40424 + _10619;
                        _43479 = _40420 + (_10619 * float(_1653._m0[_10626] & 255u));
                        _43477 = _43871;
                        _43469 = _43472;
                    }
                }
                float _40410;
                if (_40407 > 0.0)
                {
                    _40410 = _40409 / (255.0 * _40407);
                }
                else
                {
                    _40410 = _40408 * 0.0039215688593685626983642578125;
                }
                _40429 = mix(1.0, _40410, _10531);
                break;
            } while(false);
            _41223 = _40348 * _40429;
        }
        else
        {
            _41223 = _40348;
        }
        _41222 = _41223;
        _41179 = _40450 * _40349;
    }
    else
    {
        _41222 = 1.0;
        _41179 = _40450;
    }
    float3 _7176 = _458._m5.xyz * _458._m4.w;
    float _40869;
    if (_3565._m6.w > 0.5)
    {
        _40869 = 1.0;
    }
    else
    {
        float4 _40868;
        if (_6800)
        {
            float4 _40762;
            if (_40113.x > 0.0)
            {
                _40762 = _6897.sample(_3222, _40132, gradient2d(_40151.xy, _40151.zw)) * _40113.x;
            }
            else
            {
                _40762 = float4(0.0);
            }
            float4 _40866;
            if (_40113.y > 0.0)
            {
                _40866 = _40762 + (_6897.sample(_3222, _40176, gradient2d(_40196.xy, _40196.zw)) * _40113.y);
            }
            else
            {
                _40866 = _40762;
            }
            float4 _40867;
            if (_40113.z > 0.0)
            {
                _40867 = _40866 + (_6897.sample(_3222, _40223, gradient2d(_40245.xy, _40245.zw)) * _40113.z);
            }
            else
            {
                _40867 = _40866;
            }
            _40868 = _40867;
        }
        else
        {
            _40868 = _6897.sample(_3222, _6796);
        }
        _40869 = 1.0 + (_3565._m4.w * (_40868.x - 1.0));
    }
    float _40976;
    if (_6891)
    {
        float4 _40908;
        if (_6800)
        {
            float4 _40894;
            if (_40113.x > 0.0)
            {
                _40894 = _7213.sample(_3222, _40132, gradient2d(_40151.xy, _40151.zw)) * _40113.x;
            }
            else
            {
                _40894 = float4(0.0);
            }
            float4 _40906;
            if (_40113.y > 0.0)
            {
                _40906 = _40894 + (_7213.sample(_3222, _40176, gradient2d(_40196.xy, _40196.zw)) * _40113.y);
            }
            else
            {
                _40906 = _40894;
            }
            float4 _40907;
            if (_40113.z > 0.0)
            {
                _40907 = _40906 + (_7213.sample(_3222, _40223, gradient2d(_40245.xy, _40245.zw)) * _40113.z);
            }
            else
            {
                _40907 = _40906;
            }
            _40908 = _40907;
        }
        else
        {
            _40908 = _7213.sample(_3222, _6796);
        }
        _40976 = (1.0 + (_3565._m4.w * (_40908.x - 1.0))) * _40922.w;
    }
    else
    {
        _40976 = _40869;
    }
    float _7232 = abs(in.m_3639.w);
    float _41237;
    if (_7232 > 0.0)
    {
        _41237 = _40976 * fast::min(_7232, 1.0);
    }
    else
    {
        _41237 = _40976;
    }
    float3 _42364;
    float3 _42996;
    if (!_7086)
    {
        float _7249 = dot(_40380, _7114);
        bool _7274 = _458._m29.x > 0.5;
        float3 _42339;
        if (_7274)
        {
            float _10866 = (_458._m29.z * _40380.x) - (_458._m29.w * _40380.z);
            float _10879 = (_458._m29.w * _40380.x) + (_458._m29.z * _40380.z);
            float _10897 = 1.09254801273345947265625 * _10866;
            spvUnsafeArray<float, 9> _37642 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40380.y, 0.48860299587249755859375 * _10879, 0.48860299587249755859375 * _10866, _10897 * _40380.y, (1.09254801273345947265625 * _40380.y) * _10879, 0.3153919875621795654296875 * (((3.0 * _10879) * _10879) - 1.0), _10897 * _10879, 0.546274006366729736328125 * ((_10866 * _10866) - (_40380.y * _40380.y)) });
            spvUnsafeArray<float, 9> _10811 = _37642;
            float3 _42338;
            _42338 = float3(0.0);
            for (int _42337 = 0; _42337 < 9; )
            {
                _42338 += (_3220.read(uint2((int2(496, 256) + int2(_42337, 0))), 0).xyz * _10811[_42337]);
                _42337++;
                continue;
            }
            _42339 = fast::max(_42338, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42339 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40380.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _7299 = (_41179 * ((_42339 * _41237) + ((_7176 * fast::max(_7249, 0.0)) * _41222))) + ((_7176 * ((powr(fast::max(dot(_40380, _7126), 0.0), _3565._m1.w) * _3565._m1.z) * step(0.0, _7249))) * _41222);
        float3 _42366;
        if (_458._m34.y > 0.5)
        {
            float3 _42350;
            if (_7274)
            {
                float _11012 = (_458._m29.z * _40380.x) - (_458._m29.w * _40380.z);
                float _11025 = (_458._m29.w * _40380.x) + (_458._m29.z * _40380.z);
                float _11043 = 1.09254801273345947265625 * _11012;
                spvUnsafeArray<float, 9> _37623 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40380.y, 0.48860299587249755859375 * _11025, 0.48860299587249755859375 * _11012, _11043 * _40380.y, (1.09254801273345947265625 * _40380.y) * _11025, 0.3153919875621795654296875 * (((3.0 * _11025) * _11025) - 1.0), _11043 * _11025, 0.546274006366729736328125 * ((_11012 * _11012) - (_40380.y * _40380.y)) });
                spvUnsafeArray<float, 9> _10957 = _37623;
                float3 _42349;
                _42349 = float3(0.0);
                for (int _42348 = 0; _42348 < 9; )
                {
                    _42349 += (_3220.read(uint2((int2(496, 256) + int2(_42348, 0))), 0).xyz * _10957[_42348]);
                    _42348++;
                    continue;
                }
                _42350 = fast::max(_42349, float3(0.0)) * _458._m29.y;
            }
            else
            {
                _42350 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40380.y * 0.5) + 0.5)) * _458._m8.w;
            }
            int _11220 = int(_458._m34.y);
            int _11223 = int(_458._m34.x);
            float3 _42356;
            _42356 = _42350;
            float3 _43628;
            for (int _42355 = 0; _42355 < _11220; _42356 = _43628, _42355++)
            {
                int _11235 = 8 * (_11223 + _42355);
                float4 _11444 = as_type<float4>(_1971._m0[_11235 + 3]);
                float4 _11488 = as_type<float4>(_1971._m0[_11235]);
                float4 _11494 = as_type<float4>(_1971._m0[_11235 + 1]);
                float4 _11500 = as_type<float4>(_1971._m0[_11235 + 2]);
                float3 _11462 = _11488.xyz;
                float _11466 = _11488.w;
                float3 _11469 = _11494.xyz;
                float _11473 = _11494.w;
                float3 _11476 = _11500.xyz;
                float _11480 = _11500.w;
                float3 _11482 = float3(dot(_11462, in.m_4252) + _11466, dot(_11469, in.m_4252) + _11473, dot(_11476, in.m_4252) + _11480);
                float3 _11244 = _11444.xyz;
                float _11246 = _11444.w;
                float _43461;
                do
                {
                    float3 _11512 = _11244 - abs(_11482);
                    float _11520 = fast::min(_11512.x, fast::min(_11512.y, _11512.z));
                    if (_11520 <= 0.0)
                    {
                        _43461 = 0.0;
                        break;
                    }
                    if (_11246 <= 0.0)
                    {
                        _43461 = 1.0;
                        break;
                    }
                    float _11532 = fast::min(_11520 / _11246, 1.0);
                    _43461 = (_11532 * _11532) * (3.0 - (2.0 * _11532));
                    break;
                } while(false);
                if (_43461 <= 0.0)
                {
                    _43628 = _42356;
                    continue;
                }
                float3 _11255 = as_type<float4>(_1971._m0[_11235 + 4]).xyz;
                float4 _11553 = as_type<float4>(_1971._m0[_11235 + 5]);
                int _11559 = int(((device uint*)&_1971._m0[_11235 + 6])[0u]);
                float _11569 = dot(_11462, _40380);
                float _11575 = dot(_11469, _40380);
                float _11581 = dot(_11476, _40380);
                float3 _11582 = float3(_11569, _11575, _11581);
                float3 _11275 = (in.m_4252 + (_40380 * _11553.x)) + (_7121 * _11553.y);
                float3 _11294 = fast::clamp((((float3(dot(_11462, _11275) + _11466, dot(_11469, _11275) + _11473, dot(_11476, _11275) + _11480) + _11244) / fast::max(_11244 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11255) - float3(0.5), float3(0.0), _11255 - float3(1.0));
                int3 _11296 = int3(_11255);
                int3 _11303 = min(int3(_11294), max((_11296 - int3(2)), int3(0)));
                float3 _11307 = _11294 - float3(_11303);
                float _11662 = 0.48860299587249755859375 * _11575;
                float _11665 = 0.48860299587249755859375 * _11581;
                float _11668 = 0.48860299587249755859375 * _11569;
                float _11673 = 1.09254801273345947265625 * _11569;
                float _11676 = _11673 * _11575;
                float _11682 = (1.09254801273345947265625 * _11575) * _11581;
                float _11690 = 0.3153919875621795654296875 * (((3.0 * _11581) * _11581) - 1.0);
                float _11696 = _11673 * _11581;
                float _11710 = 0.546274006366729736328125 * ((_11569 * _11569) - (_11575 * _11575));
                int3 _11729 = _11296 - int3(1);
                int3 _11730 = min(_11303, _11729);
                int _11735 = _11296.x;
                int _11739 = _11296.y;
                int _11747 = _11559 + ((_11730.x + (_11735 * (_11730.y + (_11739 * _11730.z)))) * 4);
                float3 _11750 = float3(1.0) - _11307;
                float3 _11768 = (((((float3(_11730) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _11778 = dot(_11768 * rsqrt(fast::max(dot(_11768, _11768), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                float _11781 = _11750.x;
                float _11783 = _11750.y;
                float _11784 = _11781 * _11783;
                float _11786 = _11750.z;
                int _11810 = _11747 + 3;
                float _11796 = ((_11784 * _11786) * ((0.25 * (_11778 * _11778)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_11810])[1u])).y > 0.5);
                int _11840 = _11747 + 1;
                int _11844 = _11747 + 2;
                float2 _11856 = float2(as_type<half2>(_1971._m0[_11747].y));
                float2 _11865 = float2(as_type<half2>(_1971._m0[_11840].x));
                float2 _11874 = float2(as_type<half2>(_1971._m0[_11840].w));
                float2 _11883 = float2(as_type<half2>(_1971._m0[_11844].z));
                float3 _11971 = (((((((float3(float2(as_type<half2>(_1971._m0[_11747].x)), _11856.x) * 0.2820949852466583251953125) + (float3(_11856.y, float2(as_type<half2>(_1971._m0[_11747].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_11747].w)), _11865.x) * _11665)) + (float3(_11865.y, float2(as_type<half2>(_1971._m0[_11840].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_11840].z)), _11874.x) * _11676)) + (float3(_11874.y, float2(as_type<half2>(_1971._m0[_11844].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_11844].y)), _11883.x) * _11690)) + (float3(_11883.y, float2(as_type<half2>(_1971._m0[_11844].w))) * _11696);
                int3 _11999 = min((_11303 + int3(1, 0, 0)), _11729);
                int _12016 = _11559 + ((_11999.x + (_11735 * (_11999.y + (_11739 * _11999.z)))) * 4);
                float3 _12037 = (((((float3(_11999) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _12047 = dot(_12037 * rsqrt(fast::max(dot(_12037, _12037), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                float _12053 = _11307.x * _11783;
                int _12079 = _12016 + 3;
                float _12065 = ((_12053 * _11786) * ((0.25 * (_12047 * _12047)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12079])[1u])).y > 0.5);
                int _12109 = _12016 + 1;
                int _12113 = _12016 + 2;
                float2 _12125 = float2(as_type<half2>(_1971._m0[_12016].y));
                float2 _12134 = float2(as_type<half2>(_1971._m0[_12109].x));
                float2 _12143 = float2(as_type<half2>(_1971._m0[_12109].w));
                float2 _12152 = float2(as_type<half2>(_1971._m0[_12113].z));
                float3 _12240 = (((((((float3(float2(as_type<half2>(_1971._m0[_12016].x)), _12125.x) * 0.2820949852466583251953125) + (float3(_12125.y, float2(as_type<half2>(_1971._m0[_12016].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_12016].w)), _12134.x) * _11665)) + (float3(_12134.y, float2(as_type<half2>(_1971._m0[_12109].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_12109].z)), _12143.x) * _11676)) + (float3(_12143.y, float2(as_type<half2>(_1971._m0[_12113].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_12113].y)), _12152.x) * _11690)) + (float3(_12152.y, float2(as_type<half2>(_1971._m0[_12113].w))) * _11696);
                int3 _12268 = min((_11303 + int3(0, 1, 0)), _11729);
                int _12285 = _11559 + ((_12268.x + (_11735 * (_12268.y + (_11739 * _12268.z)))) * 4);
                float3 _12306 = (((((float3(_12268) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _12316 = dot(_12306 * rsqrt(fast::max(dot(_12306, _12306), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                float _12322 = _11781 * _11307.y;
                int _12348 = _12285 + 3;
                float _12334 = ((_12322 * _11786) * ((0.25 * (_12316 * _12316)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12348])[1u])).y > 0.5);
                int _12378 = _12285 + 1;
                int _12382 = _12285 + 2;
                float2 _12394 = float2(as_type<half2>(_1971._m0[_12285].y));
                float2 _12403 = float2(as_type<half2>(_1971._m0[_12378].x));
                float2 _12412 = float2(as_type<half2>(_1971._m0[_12378].w));
                float2 _12421 = float2(as_type<half2>(_1971._m0[_12382].z));
                float3 _12509 = (((((((float3(float2(as_type<half2>(_1971._m0[_12285].x)), _12394.x) * 0.2820949852466583251953125) + (float3(_12394.y, float2(as_type<half2>(_1971._m0[_12285].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_12285].w)), _12403.x) * _11665)) + (float3(_12403.y, float2(as_type<half2>(_1971._m0[_12378].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_12378].z)), _12412.x) * _11676)) + (float3(_12412.y, float2(as_type<half2>(_1971._m0[_12382].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_12382].y)), _12421.x) * _11690)) + (float3(_12421.y, float2(as_type<half2>(_1971._m0[_12382].w))) * _11696);
                int3 _12537 = min((_11303 + int3(1, 1, 0)), _11729);
                int _12554 = _11559 + ((_12537.x + (_11735 * (_12537.y + (_11739 * _12537.z)))) * 4);
                float3 _12575 = (((((float3(_12537) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _12585 = dot(_12575 * rsqrt(fast::max(dot(_12575, _12575), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                float _12591 = _11307.x * _11307.y;
                int _12617 = _12554 + 3;
                float _12603 = ((_12591 * _11786) * ((0.25 * (_12585 * _12585)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12617])[1u])).y > 0.5);
                int _12647 = _12554 + 1;
                int _12651 = _12554 + 2;
                float2 _12663 = float2(as_type<half2>(_1971._m0[_12554].y));
                float2 _12672 = float2(as_type<half2>(_1971._m0[_12647].x));
                float2 _12681 = float2(as_type<half2>(_1971._m0[_12647].w));
                float2 _12690 = float2(as_type<half2>(_1971._m0[_12651].z));
                float3 _12778 = (((((((float3(float2(as_type<half2>(_1971._m0[_12554].x)), _12663.x) * 0.2820949852466583251953125) + (float3(_12663.y, float2(as_type<half2>(_1971._m0[_12554].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_12554].w)), _12672.x) * _11665)) + (float3(_12672.y, float2(as_type<half2>(_1971._m0[_12647].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_12647].z)), _12681.x) * _11676)) + (float3(_12681.y, float2(as_type<half2>(_1971._m0[_12651].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_12651].y)), _12690.x) * _11690)) + (float3(_12690.y, float2(as_type<half2>(_1971._m0[_12651].w))) * _11696);
                int3 _12806 = min((_11303 + int3(0, 0, 1)), _11729);
                int _12823 = _11559 + ((_12806.x + (_11735 * (_12806.y + (_11739 * _12806.z)))) * 4);
                float3 _12844 = (((((float3(_12806) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _12854 = dot(_12844 * rsqrt(fast::max(dot(_12844, _12844), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                int _12886 = _12823 + 3;
                float _12872 = ((_11784 * _11307.z) * ((0.25 * (_12854 * _12854)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_12886])[1u])).y > 0.5);
                int _12916 = _12823 + 1;
                int _12920 = _12823 + 2;
                float2 _12932 = float2(as_type<half2>(_1971._m0[_12823].y));
                float2 _12941 = float2(as_type<half2>(_1971._m0[_12916].x));
                float2 _12950 = float2(as_type<half2>(_1971._m0[_12916].w));
                float2 _12959 = float2(as_type<half2>(_1971._m0[_12920].z));
                float3 _13047 = (((((((float3(float2(as_type<half2>(_1971._m0[_12823].x)), _12932.x) * 0.2820949852466583251953125) + (float3(_12932.y, float2(as_type<half2>(_1971._m0[_12823].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_12823].w)), _12941.x) * _11665)) + (float3(_12941.y, float2(as_type<half2>(_1971._m0[_12916].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_12916].z)), _12950.x) * _11676)) + (float3(_12950.y, float2(as_type<half2>(_1971._m0[_12920].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_12920].y)), _12959.x) * _11690)) + (float3(_12959.y, float2(as_type<half2>(_1971._m0[_12920].w))) * _11696);
                float4 _11374 = (((float4((_11971 + (float3(float2(as_type<half2>(_1971._m0[_11810].x)), float2(as_type<half2>(_1971._m0[_11810].y)).x) * _11710)) * _11796, _11796) + float4((_12240 + (float3(float2(as_type<half2>(_1971._m0[_12079].x)), float2(as_type<half2>(_1971._m0[_12079].y)).x) * _11710)) * _12065, _12065)) + float4((_12509 + (float3(float2(as_type<half2>(_1971._m0[_12348].x)), float2(as_type<half2>(_1971._m0[_12348].y)).x) * _11710)) * _12334, _12334)) + float4((_12778 + (float3(float2(as_type<half2>(_1971._m0[_12617].x)), float2(as_type<half2>(_1971._m0[_12617].y)).x) * _11710)) * _12603, _12603)) + float4((_13047 + (float3(float2(as_type<half2>(_1971._m0[_12886].x)), float2(as_type<half2>(_1971._m0[_12886].y)).x) * _11710)) * _12872, _12872);
                int3 _13075 = min((_11303 + int3(1, 0, 1)), _11729);
                int _13092 = _11559 + ((_13075.x + (_11735 * (_13075.y + (_11739 * _13075.z)))) * 4);
                float3 _13113 = (((((float3(_13075) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _13123 = dot(_13113 * rsqrt(fast::max(dot(_13113, _13113), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                int _13155 = _13092 + 3;
                float _13141 = ((_12053 * _11307.z) * ((0.25 * (_13123 * _13123)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13155])[1u])).y > 0.5);
                int _13185 = _13092 + 1;
                int _13189 = _13092 + 2;
                float2 _13201 = float2(as_type<half2>(_1971._m0[_13092].y));
                float2 _13210 = float2(as_type<half2>(_1971._m0[_13185].x));
                float2 _13219 = float2(as_type<half2>(_1971._m0[_13185].w));
                float2 _13228 = float2(as_type<half2>(_1971._m0[_13189].z));
                float3 _13316 = (((((((float3(float2(as_type<half2>(_1971._m0[_13092].x)), _13201.x) * 0.2820949852466583251953125) + (float3(_13201.y, float2(as_type<half2>(_1971._m0[_13092].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_13092].w)), _13210.x) * _11665)) + (float3(_13210.y, float2(as_type<half2>(_1971._m0[_13185].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_13185].z)), _13219.x) * _11676)) + (float3(_13219.y, float2(as_type<half2>(_1971._m0[_13189].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_13189].y)), _13228.x) * _11690)) + (float3(_13228.y, float2(as_type<half2>(_1971._m0[_13189].w))) * _11696);
                int3 _13344 = min((_11303 + int3(0, 1, 1)), _11729);
                int _13361 = _11559 + ((_13344.x + (_11735 * (_13344.y + (_11739 * _13344.z)))) * 4);
                float3 _13382 = (((((float3(_13344) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _13392 = dot(_13382 * rsqrt(fast::max(dot(_13382, _13382), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                int _13424 = _13361 + 3;
                float _13410 = ((_12322 * _11307.z) * ((0.25 * (_13392 * _13392)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13424])[1u])).y > 0.5);
                int _13454 = _13361 + 1;
                int _13458 = _13361 + 2;
                float2 _13470 = float2(as_type<half2>(_1971._m0[_13361].y));
                float2 _13479 = float2(as_type<half2>(_1971._m0[_13454].x));
                float2 _13488 = float2(as_type<half2>(_1971._m0[_13454].w));
                float2 _13497 = float2(as_type<half2>(_1971._m0[_13458].z));
                float3 _13585 = (((((((float3(float2(as_type<half2>(_1971._m0[_13361].x)), _13470.x) * 0.2820949852466583251953125) + (float3(_13470.y, float2(as_type<half2>(_1971._m0[_13361].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_13361].w)), _13479.x) * _11665)) + (float3(_13479.y, float2(as_type<half2>(_1971._m0[_13454].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_13454].z)), _13488.x) * _11676)) + (float3(_13488.y, float2(as_type<half2>(_1971._m0[_13458].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_13458].y)), _13497.x) * _11690)) + (float3(_13497.y, float2(as_type<half2>(_1971._m0[_13458].w))) * _11696);
                int3 _13613 = min((_11303 + int3(1)), _11729);
                int _13630 = _11559 + ((_13613.x + (_11735 * (_13613.y + (_11739 * _13613.z)))) * 4);
                float3 _13651 = (((((float3(_13613) + float3(0.5)) / _11255) * _11244) * 2.0) - _11244) - _11482;
                float _13661 = dot(_13651 * rsqrt(fast::max(dot(_13651, _13651), 1.0000000133514319600180897396058e-10)), _11582) + 1.0;
                int _13693 = _13630 + 3;
                float _13679 = ((_12591 * _11307.z) * ((0.25 * (_13661 * _13661)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_13693])[1u])).y > 0.5);
                int _13723 = _13630 + 1;
                int _13727 = _13630 + 2;
                float2 _13739 = float2(as_type<half2>(_1971._m0[_13630].y));
                float2 _13748 = float2(as_type<half2>(_1971._m0[_13723].x));
                float2 _13757 = float2(as_type<half2>(_1971._m0[_13723].w));
                float2 _13766 = float2(as_type<half2>(_1971._m0[_13727].z));
                float3 _13854 = (((((((float3(float2(as_type<half2>(_1971._m0[_13630].x)), _13739.x) * 0.2820949852466583251953125) + (float3(_13739.y, float2(as_type<half2>(_1971._m0[_13630].z))) * _11662)) + (float3(float2(as_type<half2>(_1971._m0[_13630].w)), _13748.x) * _11665)) + (float3(_13748.y, float2(as_type<half2>(_1971._m0[_13723].y))) * _11668)) + (float3(float2(as_type<half2>(_1971._m0[_13723].z)), _13757.x) * _11676)) + (float3(_13757.y, float2(as_type<half2>(_1971._m0[_13727].x))) * _11682)) + (float3(float2(as_type<half2>(_1971._m0[_13727].y)), _13766.x) * _11690)) + (float3(_13766.y, float2(as_type<half2>(_1971._m0[_13727].w))) * _11696);
                float4 _11413 = ((_11374 + float4((_13316 + (float3(float2(as_type<half2>(_1971._m0[_13155].x)), float2(as_type<half2>(_1971._m0[_13155].y)).x) * _11710)) * _13141, _13141)) + float4((_13585 + (float3(float2(as_type<half2>(_1971._m0[_13424].x)), float2(as_type<half2>(_1971._m0[_13424].y)).x) * _11710)) * _13410, _13410)) + float4((_13854 + (float3(float2(as_type<half2>(_1971._m0[_13693].x)), float2(as_type<half2>(_1971._m0[_13693].y)).x) * _11710)) * _13679, _13679);
                float _11417 = _11413.w;
                float3 _43629;
                if (_11417 > 9.9999997473787516355514526367188e-06)
                {
                    _43629 = mix(_42356, (fast::max(_11413.xyz, float3(0.0)) / float3(_11417)) * _11553.z, float3(_43461));
                }
                else
                {
                    _43629 = _42356;
                }
                _43628 = _43629;
            }
            _42366 = _7299 + ((_41179 * (_42356 - _42350)) * _41237);
        }
        else
        {
            _42366 = _7299;
        }
        float3 _42365;
        if (_458._m13.w > 0.5)
        {
            float2 _13892 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
            uint _13920 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _13892.y) * _458._m13.x) + _13892.x);
            uint _13922 = _13920 >> uint(2);
            uint _13924 = _13920 & 3u;
            uint _13928 = _4380._m0[_13922][_13924] & 65535u;
            uint _13930 = _4380._m0[_13922][_13924] >> uint(16);
            float3 _42367;
            _42367 = _42366;
            float3 _7416;
            spvUnsafeArray<float2, 3> _14494;
            spvUnsafeArray<float2, 3> _14495;
            spvUnsafeArray<float2, 3> _14857;
            spvUnsafeArray<float2, 3> _14858;
            for (uint _42363 = _13928; _42363 < (_13928 + _13930); _42367 = _7416, _42363++)
            {
                uint _13936 = _42363 / 3u;
                uint _13949 = (_4401._m0[_13936 >> uint(2)][_13936 & 3u] >> ((_42363 - (_13936 * 3u)) * 10u)) & 1023u;
                float3 _13966 = _4245._m0[_13949].xyz - in.m_4252;
                float _13969 = dot(_13966, _13966);
                float _13973 = _13969 * _4245._m0[_13949].w;
                float _13978 = fast::clamp(1.0 - (_13973 * _13973), 0.0, 1.0);
                float3 _13983 = _13966 * rsqrt(fast::max(_13969, 9.9999999392252902907785028219223e-09));
                float _14001 = fast::clamp((dot(-_13983, _4287._m0[_13949].xyz) * _4279._m0[_13949].w) + _4287._m0[_13949].w, 0.0, 1.0);
                float3 _14014 = _4279._m0[_13949].xyz * ((((_13978 * _13978) * _14001) * _14001) / fast::max(_13969, 9.9999997473787516355514526367188e-05));
                float3 _43418;
                if (_7137)
                {
                    float _43355;
                    do
                    {
                        uint _14052 = uint(_458._m21.z);
                        if (_13949 < _14052)
                        {
                            float _14074 = _458._m26[_13949].z * fast::max((_458._m15[_13949] * float4(in.m_4252, 1.0)).w, 0.0);
                            float4 _14098 = _458._m15[_13949] * float4((in.m_4252 + (_7132 * (_14074 * _458._m25.x))) + (_13983 * (_14074 * _458._m25.y)), 1.0);
                            float _14100 = _14098.w;
                            if (_14100 <= 0.0)
                            {
                                _43355 = 1.0;
                                break;
                            }
                            float3 _14109 = _14098.xyz / float3(_14100);
                            float _14111 = _14109.x;
                            bool _14112 = _14111 < 0.0;
                            bool _14119;
                            if (!_14112)
                            {
                                _14119 = _14111 > 1.0;
                            }
                            else
                            {
                                _14119 = _14112;
                            }
                            bool _14126;
                            if (!_14119)
                            {
                                _14126 = _14109.y < 0.0;
                            }
                            else
                            {
                                _14126 = _14119;
                            }
                            bool _14133;
                            if (!_14126)
                            {
                                _14133 = _14109.y > 1.0;
                            }
                            else
                            {
                                _14133 = _14126;
                            }
                            bool _14140;
                            if (!_14133)
                            {
                                _14140 = _14109.z > 1.0;
                            }
                            else
                            {
                                _14140 = _14133;
                            }
                            if (_14140)
                            {
                                _43355 = 1.0;
                                break;
                            }
                            float _14146 = _14109.z;
                            float2 _14319 = _458._m26[_13949].xy + (_14109.xy * _458._m23.zw);
                            float2 _14332 = _458._m22.xy * 0.5;
                            float4 _14345 = float4(_458._m26[_13949].xy + _14332, (_458._m26[_13949].xy + _458._m23.zw) - _14332);
                            float _43353;
                            do
                            {
                                int _14362 = int(_458._m25.z);
                                if (_14362 > 0)
                                {
                                    float2 _14396 = _458._m22.xy * _458._m25.w;
                                    float _14398 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _14406 = 1.0 / float(_14362);
                                    float _43351;
                                    float _43352;
                                    float2 _43354;
                                    _43354 = float2(cos(_14398), sin(_14398));
                                    _43352 = 0.0;
                                    _43351 = 0.0;
                                    for (int _43350 = 0; _43350 < _14362; )
                                    {
                                        float _14417 = (float(_43350) + 0.5) * _14406;
                                        float2 _14421 = _43354 * sqrt(_14417);
                                        float _14424 = 1.0 - (0.5 * _14417);
                                        _43354 = float2((_43354.x * (-0.7373688220977783203125)) - (_43354.y * 0.675490319728851318359375), (_43354.x * 0.675490319728851318359375) + (_43354.y * (-0.7373688220977783203125)));
                                        _43352 += _14424;
                                        _43351 += (_14424 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14319 + (_14421 * _14396), _14345.xy, _14345.zw), _14146).xy, _14146));
                                        _43350++;
                                        continue;
                                    }
                                    _43353 = _43351 / _43352;
                                    break;
                                }
                                float _43349;
                                do
                                {
                                    int _14510 = int(_458._m22.z);
                                    if (_14510 <= 0)
                                    {
                                        float2 _14520 = fast::clamp(_14319, _14345.xy, _14345.zw);
                                        _43349 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_14520, _14146).xy, _14146);
                                        break;
                                    }
                                    float2 _14533 = (_14319 / _458._m22.xy) + float2(0.5);
                                    float2 _14534 = floor(_14533);
                                    float2 _14539 = _14533 - _14534;
                                    float2 _14542 = _14534 - float2(0.5);
                                    bool _14546 = _14510 == 1;
                                    if (_14546)
                                    {
                                        float2 _14549 = _14539 * 2.0;
                                        _14494[0] = float2(3.0) - _14549;
                                        _14494[1] = float2(1.0) + _14549;
                                        _14495[0] = ((float2(2.0) - _14539) / _14494[0]) - float2(1.0);
                                        _14495[1] = (_14539 / _14494[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14576 = _14539 * 3.0;
                                        _14494[0] = float2(4.0) - _14576;
                                        _14494[1] = float2(7.0);
                                        _14494[2] = float2(1.0) + _14576;
                                        _14495[0] = ((float2(3.0) - (_14539 * 2.0)) / _14494[0]) - float2(2.0);
                                        _14495[1] = (float2(3.0) + _14539) / _14494[1];
                                        _14495[2] = (_14539 / _14494[2]) + float2(2.0);
                                    }
                                    int _43873 = _14546 ? 2 : 3;
                                    int _43339;
                                    float _43342;
                                    _43342 = 0.0;
                                    _43339 = 0;
                                    float _43348;
                                    for (; _43339 < _43873; _43342 = _43348, _43339++)
                                    {
                                        _43348 = _43342;
                                        for (int _43345 = 0; _43345 < _43873; )
                                        {
                                            _43348 += ((_14494[_43345].x * _14494[_43339].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14542 + float2(_14495[_43345].x, _14495[_43339].y)), _14345.xy, _14345.zw), _14146).xy, _14146));
                                            _43345++;
                                            continue;
                                        }
                                    }
                                    _43349 = _43342 * (_14546 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _43353 = _43349;
                                break;
                            } while(false);
                            _43355 = _43353;
                            break;
                        }
                        uint _14158 = _13949 - _14052;
                        if (_14158 >= uint(_458._m21.w))
                        {
                            _43355 = 1.0;
                            break;
                        }
                        float _14179 = _458._m27[_14158].w * length(in.m_4252 - _458._m27[_14158].xyz);
                        float3 _14197 = ((in.m_4252 + (_7132 * (_14179 * _458._m25.x))) + (_13983 * (_14179 * _458._m25.y))) - _458._m27[_14158].xyz;
                        float3 _14199 = abs(_14197);
                        float _14201 = _14199.x;
                        float _14203 = _14199.y;
                        bool _14204 = _14201 >= _14203;
                        bool _14212;
                        if (_14204)
                        {
                            _14212 = _14201 >= _14199.z;
                        }
                        else
                        {
                            _14212 = _14204;
                        }
                        float _43319;
                        int _43321;
                        if (_14212)
                        {
                            _43321 = (_14197.x > 0.0) ? 0 : 1;
                            _43319 = _14201;
                        }
                        else
                        {
                            float _14224 = _14199.z;
                            bool _14225 = _14203 >= _14224;
                            int _43322;
                            if (_14225)
                            {
                                _43322 = (_14197.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _43322 = (_14197.z > 0.0) ? 4 : 5;
                            }
                            _43321 = _43322;
                            _43319 = _14225 ? _14203 : _14224;
                        }
                        if (_43319 <= 0.0)
                        {
                            _43355 = 1.0;
                            break;
                        }
                        float2 _14262 = float2(dot(_14197, _1449[_43321]), dot(_14197, _1458[_43321])) / float2(_43319 * _458._m24.z);
                        float _14269 = _458._m28[_14158].z + (_458._m28[_14158].w / _43319);
                        if (_14269 > 1.0)
                        {
                            _43355 = 1.0;
                            break;
                        }
                        float2 _14287 = _458._m28[_14158].xy + (float2(float(spvSMod(_43321, 3)), float(_43321 / 3)) * _458._m24.xy);
                        float2 _14682 = _14287 + (float2(0.5 + (0.5 * _14262.x), 0.5 - (0.5 * _14262.y)) * _458._m24.xy);
                        float2 _14695 = _458._m22.xy * 0.5;
                        float4 _14708 = float4(_14287 + _14695, (_14287 + _458._m24.xy) - _14695);
                        float _43337;
                        do
                        {
                            int _14725 = int(_458._m25.z);
                            if (_14725 > 0)
                            {
                                float2 _14759 = _458._m22.xy * _458._m25.w;
                                float _14761 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14769 = 1.0 / float(_14725);
                                float _43335;
                                float _43336;
                                float2 _43338;
                                _43338 = float2(cos(_14761), sin(_14761));
                                _43336 = 0.0;
                                _43335 = 0.0;
                                for (int _43334 = 0; _43334 < _14725; )
                                {
                                    float _14780 = (float(_43334) + 0.5) * _14769;
                                    float2 _14784 = _43338 * sqrt(_14780);
                                    float _14787 = 1.0 - (0.5 * _14780);
                                    _43338 = float2((_43338.x * (-0.7373688220977783203125)) - (_43338.y * 0.675490319728851318359375), (_43338.x * 0.675490319728851318359375) + (_43338.y * (-0.7373688220977783203125)));
                                    _43336 += _14787;
                                    _43335 += (_14787 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14682 + (_14784 * _14759), _14708.xy, _14708.zw), _14269).xy, _14269));
                                    _43334++;
                                    continue;
                                }
                                _43337 = _43335 / _43336;
                                break;
                            }
                            float _43333;
                            do
                            {
                                int _14873 = int(_458._m22.z);
                                if (_14873 <= 0)
                                {
                                    _43333 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14682, _14708.xy, _14708.zw), _14269).xy, _14269);
                                    break;
                                }
                                float2 _14896 = (_14682 / _458._m22.xy) + float2(0.5);
                                float2 _14897 = floor(_14896);
                                float2 _14902 = _14896 - _14897;
                                float2 _14905 = _14897 - float2(0.5);
                                bool _14909 = _14873 == 1;
                                if (_14909)
                                {
                                    float2 _14912 = _14902 * 2.0;
                                    _14857[0] = float2(3.0) - _14912;
                                    _14857[1] = float2(1.0) + _14912;
                                    _14858[0] = ((float2(2.0) - _14902) / _14857[0]) - float2(1.0);
                                    _14858[1] = (_14902 / _14857[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14939 = _14902 * 3.0;
                                    _14857[0] = float2(4.0) - _14939;
                                    _14857[1] = float2(7.0);
                                    _14857[2] = float2(1.0) + _14939;
                                    _14858[0] = ((float2(3.0) - (_14902 * 2.0)) / _14857[0]) - float2(2.0);
                                    _14858[1] = (float2(3.0) + _14902) / _14857[1];
                                    _14858[2] = (_14902 / _14857[2]) + float2(2.0);
                                }
                                int _43876 = _14909 ? 2 : 3;
                                int _43323;
                                float _43326;
                                _43326 = 0.0;
                                _43323 = 0;
                                float _43332;
                                for (; _43323 < _43876; _43326 = _43332, _43323++)
                                {
                                    _43332 = _43326;
                                    for (int _43329 = 0; _43329 < _43876; )
                                    {
                                        _43332 += ((_14857[_43329].x * _14857[_43323].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14905 + float2(_14858[_43329].x, _14858[_43323].y)), _14708.xy, _14708.zw), _14269).xy, _14269));
                                        _43329++;
                                        continue;
                                    }
                                }
                                _43333 = _43326 * (_14909 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _43337 = _43333;
                            break;
                        } while(false);
                        _43355 = _43337;
                        break;
                    } while(false);
                    _43418 = _14014 * _43355;
                }
                else
                {
                    _43418 = _14014;
                }
                float _7387 = dot(_40380, _13983);
                _7416 = _42367 + (((_41179 * fast::max(_7387, 0.0)) * _43418) + (_43418 * ((powr(fast::max(dot(_40380, fast::normalize(_13983 + _7121)), 0.0), _3565._m1.w) * _3565._m1.z) * step(0.0, _7387))));
            }
            _42365 = _42367;
        }
        else
        {
            _42365 = _42366;
        }
        _42996 = float3(0.0);
        _42364 = _42365;
    }
    else
    {
        float4 _41022;
        if (_6800)
        {
            float4 _41006;
            if (_40113.x > 0.0)
            {
                _41006 = _7213.sample(_3222, _40132, gradient2d(_40151.xy, _40151.zw)) * _40113.x;
            }
            else
            {
                _41006 = float4(0.0);
            }
            float4 _41020;
            if (_40113.y > 0.0)
            {
                _41020 = _41006 + (_7213.sample(_3222, _40176, gradient2d(_40196.xy, _40196.zw)) * _40113.y);
            }
            else
            {
                _41020 = _41006;
            }
            float4 _41021;
            if (_40113.z > 0.0)
            {
                _41021 = _41020 + (_7213.sample(_3222, _40223, gradient2d(_40245.xy, _40245.zw)) * _40113.z);
            }
            else
            {
                _41021 = _41020;
            }
            _41022 = _41021;
        }
        else
        {
            _41022 = _7213.sample(_3222, _6796);
        }
        float _7439 = fast::clamp(_3565._m4.x * _41022.z, 0.0, 1.0);
        float _7446 = fast::clamp(_3565._m4.y * _41022.y, 0.04500000178813934326171875, 1.0);
        float _41238;
        float _41239;
        if (_41039 > 0.0)
        {
            _41239 = mix(_7439, _41113.y, _41039);
            _41238 = mix(_7446, fast::max(_41113.x, 0.04500000178813934326171875), _41039);
        }
        else
        {
            _41239 = _7439;
            _41238 = _7446;
        }
        float3 _42368;
        float3 _43005;
        if (_4495._m1.z > 0.5)
        {
            float2 _15203 = (in.m_6220 - float2(0.5)) * 2.0;
            float _15205 = length(_15203);
            bool _15211 = _15205 > 1.0;
            float2 _42004;
            if (_15211)
            {
                _42004 = _15203 / float2(_15205);
            }
            else
            {
                _42004 = _15203;
            }
            float3 _15710;
            float3 _42005;
            do
            {
                float _15670 = asin(fast::min(length(_42004), 1.0));
                float _15673 = asin(fast::clamp(_4495._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15677 = fast::min(_15670 / _15673, 1.0);
                float _15681 = 1.0 - (_15677 * _15677);
                float _15693 = precise::atan2(_42004.y, _42004.x + 9.999999717180685365747194737196e-10);
                float _15695 = sin(_15670);
                float _15697 = cos(_15693);
                float _15702 = sin(_15693);
                float _15705 = cos(_15670);
                float3 _15706 = float3(_15695 * _15697, _15695 * _15702, _15705);
                float _15709 = 1.0 + ((0.07999999821186065673828125 * _15681) * _15681);
                _15710 = _15706 * _15709;
                if (_15670 >= _15673)
                {
                    _42005 = _15706;
                    break;
                }
                _42005 = fast::normalize(_15706 + ((float3(_15705 * _15697, _15705 * _15702, -_15695) * (((0.319999992847442626953125 * _15677) * _15681) / _15673)) / float3(_15709)));
                break;
            } while(false);
            float3 _42006;
            if (_15211)
            {
                _42006 = float3(_42005.xy, -_42005.z);
            }
            else
            {
                _42006 = _42005;
            }
            float3 _42009;
            float3 _42010;
            float3 _42011;
            if (dot(in.m_3639.xyz, in.m_3639.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _15247 = fast::normalize(cross(_7132, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _42011 = _7132;
                _42010 = _15247;
                _42009 = cross(_15247, _7132);
            }
            else
            {
                float3 _15253 = fast::normalize(in.m_3639.xyz);
                float3 _15259 = _7132 - (_15253 * _42006.x);
                float _15261 = length(_15259);
                float2 _15269 = _42006.yz / float2(fast::max(length(_42006.yz), 9.9999999747524270787835121154785e-07));
                float3 _42007;
                if (_15261 > 9.9999999747524270787835121154785e-07)
                {
                    _42007 = _15259 / float3(_15261);
                }
                else
                {
                    _42007 = _7132;
                }
                float3 _15283 = cross(_15253, _42007);
                float _15285 = _15269.x;
                float _15289 = _15269.y;
                _42011 = (_42007 * _15289) + (_15283 * _15285);
                _42010 = (_42007 * _15285) - (_15283 * _15289);
                _42009 = _15253;
            }
            float _15315 = 1.08000004291534423828125 - _4495._m6.z;
            bool _15317 = _15205 < 1.0;
            bool _15324;
            if (_15317)
            {
                _15324 = _15710.z > _15315;
            }
            else
            {
                _15324 = _15317;
            }
            float3 _42016;
            float _42020;
            float _42022;
            if (_15324)
            {
                float3 _15329 = refract(-float3(dot(_7121, _42009), dot(_7121, _42010), dot(_7121, _42011)), _42006, 0.7485029697418212890625);
                float _15332 = _15329.z;
                float2 _42015;
                if (_15332 < (-0.001000000047497451305389404296875))
                {
                    _42015 = _15710.xy + (_15329.xy * ((_15315 - _15710.z) / _15332));
                }
                else
                {
                    _42015 = _15203;
                }
                float _15354 = length(_42015);
                float _15355 = smoothstep(_4495._m4.w - 0.0350000001490116119384765625, _4495._m4.w + 0.014999999664723873138427734375, _15354);
                float _15767 = _15354 / _4495._m4.w;
                float _15773 = precise::atan2(_42015.y, _42015.x + 9.999999717180685365747194737196e-10);
                float2 _15778 = float2(cos(_15773), sin(_15773));
                float3 _15785 = float3(_15778 * 26.0, _15767 * 2.2000000476837158203125);
                float3 _15870 = floor(_15785);
                float3 _15873 = _15785 - _15870;
                float3 _15881 = (_15873 * _15873) * (float3(3.0) - (_15873 * 2.0));
                uint3 _15948 = uint3(int3(_15870));
                uint _15961 = (((_15948.x * 1597334677u) ^ (_15948.y * 3812015801u)) ^ (_15948.z * 2798796415u)) * 1597334677u;
                uint3 _15976 = uint3(int3(_15870 + float3(1.0, 0.0, 0.0)));
                uint _15989 = (((_15976.x * 1597334677u) ^ (_15976.y * 3812015801u)) ^ (_15976.z * 2798796415u)) * 1597334677u;
                float _15890 = _15881.x;
                uint3 _16004 = uint3(int3(_15870 + float3(0.0, 1.0, 0.0)));
                uint _16017 = (((_16004.x * 1597334677u) ^ (_16004.y * 3812015801u)) ^ (_16004.z * 2798796415u)) * 1597334677u;
                uint3 _16032 = uint3(int3(_15870 + float3(1.0, 1.0, 0.0)));
                uint _16045 = (((_16032.x * 1597334677u) ^ (_16032.y * 3812015801u)) ^ (_16032.z * 2798796415u)) * 1597334677u;
                float _15906 = _15881.y;
                uint3 _16060 = uint3(int3(_15870 + float3(0.0, 0.0, 1.0)));
                uint _16073 = (((_16060.x * 1597334677u) ^ (_16060.y * 3812015801u)) ^ (_16060.z * 2798796415u)) * 1597334677u;
                uint3 _16088 = uint3(int3(_15870 + float3(1.0, 0.0, 1.0)));
                uint _16101 = (((_16088.x * 1597334677u) ^ (_16088.y * 3812015801u)) ^ (_16088.z * 2798796415u)) * 1597334677u;
                uint3 _16116 = uint3(int3(_15870 + float3(0.0, 1.0, 1.0)));
                uint _16129 = (((_16116.x * 1597334677u) ^ (_16116.y * 3812015801u)) ^ (_16116.z * 2798796415u)) * 1597334677u;
                uint3 _16144 = uint3(int3(_15870 + float3(1.0)));
                uint _16157 = (((_16144.x * 1597334677u) ^ (_16144.y * 3812015801u)) ^ (_16144.z * 2798796415u)) * 1597334677u;
                float3 _15795 = float3(_15778 * 61.0, (_15767 * 4.0) + 7.0);
                float3 _16183 = floor(_15795);
                float3 _16186 = _15795 - _16183;
                float3 _16194 = (_16186 * _16186) * (float3(3.0) - (_16186 * 2.0));
                uint3 _16261 = uint3(int3(_16183));
                uint _16274 = (((_16261.x * 1597334677u) ^ (_16261.y * 3812015801u)) ^ (_16261.z * 2798796415u)) * 1597334677u;
                uint3 _16289 = uint3(int3(_16183 + float3(1.0, 0.0, 0.0)));
                uint _16302 = (((_16289.x * 1597334677u) ^ (_16289.y * 3812015801u)) ^ (_16289.z * 2798796415u)) * 1597334677u;
                float _16203 = _16194.x;
                uint3 _16317 = uint3(int3(_16183 + float3(0.0, 1.0, 0.0)));
                uint _16330 = (((_16317.x * 1597334677u) ^ (_16317.y * 3812015801u)) ^ (_16317.z * 2798796415u)) * 1597334677u;
                uint3 _16345 = uint3(int3(_16183 + float3(1.0, 1.0, 0.0)));
                uint _16358 = (((_16345.x * 1597334677u) ^ (_16345.y * 3812015801u)) ^ (_16345.z * 2798796415u)) * 1597334677u;
                float _16219 = _16194.y;
                uint3 _16373 = uint3(int3(_16183 + float3(0.0, 0.0, 1.0)));
                uint _16386 = (((_16373.x * 1597334677u) ^ (_16373.y * 3812015801u)) ^ (_16373.z * 2798796415u)) * 1597334677u;
                uint3 _16401 = uint3(int3(_16183 + float3(1.0, 0.0, 1.0)));
                uint _16414 = (((_16401.x * 1597334677u) ^ (_16401.y * 3812015801u)) ^ (_16401.z * 2798796415u)) * 1597334677u;
                uint3 _16429 = uint3(int3(_16183 + float3(0.0, 1.0, 1.0)));
                uint _16442 = (((_16429.x * 1597334677u) ^ (_16429.y * 3812015801u)) ^ (_16429.z * 2798796415u)) * 1597334677u;
                uint3 _16457 = uint3(int3(_16183 + float3(1.0)));
                uint _16470 = (((_16457.x * 1597334677u) ^ (_16457.y * 3812015801u)) ^ (_16457.z * 2798796415u)) * 1597334677u;
                float3 _15806 = float3(_15778 * 9.0, (_15767 * 7.0) + 3.0);
                float3 _16496 = floor(_15806);
                float3 _16499 = _15806 - _16496;
                float3 _16507 = (_16499 * _16499) * (float3(3.0) - (_16499 * 2.0));
                uint3 _16574 = uint3(int3(_16496));
                uint _16587 = (((_16574.x * 1597334677u) ^ (_16574.y * 3812015801u)) ^ (_16574.z * 2798796415u)) * 1597334677u;
                uint3 _16602 = uint3(int3(_16496 + float3(1.0, 0.0, 0.0)));
                uint _16615 = (((_16602.x * 1597334677u) ^ (_16602.y * 3812015801u)) ^ (_16602.z * 2798796415u)) * 1597334677u;
                float _16516 = _16507.x;
                uint3 _16630 = uint3(int3(_16496 + float3(0.0, 1.0, 0.0)));
                uint _16643 = (((_16630.x * 1597334677u) ^ (_16630.y * 3812015801u)) ^ (_16630.z * 2798796415u)) * 1597334677u;
                uint3 _16658 = uint3(int3(_16496 + float3(1.0, 1.0, 0.0)));
                uint _16671 = (((_16658.x * 1597334677u) ^ (_16658.y * 3812015801u)) ^ (_16658.z * 2798796415u)) * 1597334677u;
                float _16532 = _16507.y;
                uint3 _16686 = uint3(int3(_16496 + float3(0.0, 0.0, 1.0)));
                uint _16699 = (((_16686.x * 1597334677u) ^ (_16686.y * 3812015801u)) ^ (_16686.z * 2798796415u)) * 1597334677u;
                uint3 _16714 = uint3(int3(_16496 + float3(1.0, 0.0, 1.0)));
                uint _16727 = (((_16714.x * 1597334677u) ^ (_16714.y * 3812015801u)) ^ (_16714.z * 2798796415u)) * 1597334677u;
                uint3 _16742 = uint3(int3(_16496 + float3(0.0, 1.0, 1.0)));
                uint _16755 = (((_16742.x * 1597334677u) ^ (_16742.y * 3812015801u)) ^ (_16742.z * 2798796415u)) * 1597334677u;
                uint3 _16770 = uint3(int3(_16496 + float3(1.0)));
                uint _16783 = (((_16770.x * 1597334677u) ^ (_16770.y * 3812015801u)) ^ (_16770.z * 2798796415u)) * 1597334677u;
                float _15810 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15961 ^ (_15961 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15989 ^ (_15989 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15890), mix(float((_16017 ^ (_16017 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16045 ^ (_16045 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15890), _15906), mix(mix(float((_16073 ^ (_16073 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16101 ^ (_16101 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15890), mix(float((_16129 ^ (_16129 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16157 ^ (_16157 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15890), _15906), _15881.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_16274 ^ (_16274 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16302 ^ (_16302 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16203), mix(float((_16330 ^ (_16330 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16358 ^ (_16358 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16203), _16219), mix(mix(float((_16386 ^ (_16386 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16414 ^ (_16414 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16203), mix(float((_16442 ^ (_16442 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16470 ^ (_16470 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16203), _16219), _16194.z) * 0.3499999940395355224609375));
                float3 _15833 = mix((_4495._m4.xyz * (0.449999988079071044921875 + _15810)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16587 ^ (_16587 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16615 ^ (_16615 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16516), mix(float((_16643 ^ (_16643 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16671 ^ (_16671 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16516), _16532), mix(mix(float((_16699 ^ (_16699 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16727 ^ (_16727 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16516), mix(float((_16755 ^ (_16755 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16783 ^ (_16783 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16516), _16532), _16507.z))), (_4495._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15767 - (_4495._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16813 = _15203 / float2(fast::max(_15205, 9.9999997473787516355514526367188e-05));
                float3 _16821 = float3(_16813 * 6.0, (_15205 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16882 = floor(_16821);
                float3 _16885 = _16821 - _16882;
                float3 _16893 = (_16885 * _16885) * (float3(3.0) - (_16885 * 2.0));
                uint3 _16960 = uint3(int3(_16882));
                uint _16973 = (((_16960.x * 1597334677u) ^ (_16960.y * 3812015801u)) ^ (_16960.z * 2798796415u)) * 1597334677u;
                uint3 _16988 = uint3(int3(_16882 + float3(1.0, 0.0, 0.0)));
                uint _17001 = (((_16988.x * 1597334677u) ^ (_16988.y * 3812015801u)) ^ (_16988.z * 2798796415u)) * 1597334677u;
                float _16902 = _16893.x;
                uint3 _17016 = uint3(int3(_16882 + float3(0.0, 1.0, 0.0)));
                uint _17029 = (((_17016.x * 1597334677u) ^ (_17016.y * 3812015801u)) ^ (_17016.z * 2798796415u)) * 1597334677u;
                uint3 _17044 = uint3(int3(_16882 + float3(1.0, 1.0, 0.0)));
                uint _17057 = (((_17044.x * 1597334677u) ^ (_17044.y * 3812015801u)) ^ (_17044.z * 2798796415u)) * 1597334677u;
                float _16918 = _16893.y;
                uint3 _17072 = uint3(int3(_16882 + float3(0.0, 0.0, 1.0)));
                uint _17085 = (((_17072.x * 1597334677u) ^ (_17072.y * 3812015801u)) ^ (_17072.z * 2798796415u)) * 1597334677u;
                uint3 _17100 = uint3(int3(_16882 + float3(1.0, 0.0, 1.0)));
                uint _17113 = (((_17100.x * 1597334677u) ^ (_17100.y * 3812015801u)) ^ (_17100.z * 2798796415u)) * 1597334677u;
                uint3 _17128 = uint3(int3(_16882 + float3(0.0, 1.0, 1.0)));
                uint _17141 = (((_17128.x * 1597334677u) ^ (_17128.y * 3812015801u)) ^ (_17128.z * 2798796415u)) * 1597334677u;
                uint3 _17156 = uint3(int3(_16882 + float3(1.0)));
                uint _17169 = (((_17156.x * 1597334677u) ^ (_17156.y * 3812015801u)) ^ (_17156.z * 2798796415u)) * 1597334677u;
                float3 _16830 = float3(_16813 * 15.0, (_15205 * 5.0) + 9.30000019073486328125);
                float3 _17195 = floor(_16830);
                float3 _17198 = _16830 - _17195;
                float3 _17206 = (_17198 * _17198) * (float3(3.0) - (_17198 * 2.0));
                uint3 _17273 = uint3(int3(_17195));
                uint _17286 = (((_17273.x * 1597334677u) ^ (_17273.y * 3812015801u)) ^ (_17273.z * 2798796415u)) * 1597334677u;
                uint3 _17301 = uint3(int3(_17195 + float3(1.0, 0.0, 0.0)));
                uint _17314 = (((_17301.x * 1597334677u) ^ (_17301.y * 3812015801u)) ^ (_17301.z * 2798796415u)) * 1597334677u;
                float _17215 = _17206.x;
                uint3 _17329 = uint3(int3(_17195 + float3(0.0, 1.0, 0.0)));
                uint _17342 = (((_17329.x * 1597334677u) ^ (_17329.y * 3812015801u)) ^ (_17329.z * 2798796415u)) * 1597334677u;
                uint3 _17357 = uint3(int3(_17195 + float3(1.0, 1.0, 0.0)));
                uint _17370 = (((_17357.x * 1597334677u) ^ (_17357.y * 3812015801u)) ^ (_17357.z * 2798796415u)) * 1597334677u;
                float _17231 = _17206.y;
                uint3 _17385 = uint3(int3(_17195 + float3(0.0, 0.0, 1.0)));
                uint _17398 = (((_17385.x * 1597334677u) ^ (_17385.y * 3812015801u)) ^ (_17385.z * 2798796415u)) * 1597334677u;
                uint3 _17413 = uint3(int3(_17195 + float3(1.0, 0.0, 1.0)));
                uint _17426 = (((_17413.x * 1597334677u) ^ (_17413.y * 3812015801u)) ^ (_17413.z * 2798796415u)) * 1597334677u;
                uint3 _17441 = uint3(int3(_17195 + float3(0.0, 1.0, 1.0)));
                uint _17454 = (((_17441.x * 1597334677u) ^ (_17441.y * 3812015801u)) ^ (_17441.z * 2798796415u)) * 1597334677u;
                uint3 _17469 = uint3(int3(_17195 + float3(1.0)));
                uint _17482 = (((_17469.x * 1597334677u) ^ (_17469.y * 3812015801u)) ^ (_17469.z * 2798796415u)) * 1597334677u;
                float _16847 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17286 ^ (_17286 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17314 ^ (_17314 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17215), mix(float((_17342 ^ (_17342 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17370 ^ (_17370 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17215), _17231), mix(mix(float((_17398 ^ (_17398 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17426 ^ (_17426 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17215), mix(float((_17454 ^ (_17454 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17482 ^ (_17482 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17215), _17231), _17206.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15205);
                float _16856 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16973 ^ (_16973 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17001 ^ (_17001 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16902), mix(float((_17029 ^ (_17029 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17057 ^ (_17057 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16902), _16918), mix(mix(float((_17085 ^ (_17085 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17113 ^ (_17113 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16902), mix(float((_17141 ^ (_17141 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17169 ^ (_17169 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16902), _16918), _16893.z)) - 1.0), 24.0) + _16847) * smoothstep(_4495._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15205);
                _42022 = _15355;
                _42020 = 1.0 - _15355;
                _42016 = mix(mix(float3(0.0040000001899898052215576171875), _15833 * (1.0 - ((_4495._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15767))), float3(smoothstep(_4495._m5.w - 0.02500000037252902984619140625, _4495._m5.w + 0.02500000037252902984619140625, _15767))), mix(_4495._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15205))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16856 * _4495._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4495._m6.x)), float3(_15355));
            }
            else
            {
                float2 _17512 = _15203 / float2(fast::max(_15205, 9.9999997473787516355514526367188e-05));
                float3 _17520 = float3(_17512 * 6.0, (_15205 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17581 = floor(_17520);
                float3 _17584 = _17520 - _17581;
                float3 _17592 = (_17584 * _17584) * (float3(3.0) - (_17584 * 2.0));
                uint3 _17659 = uint3(int3(_17581));
                uint _17672 = (((_17659.x * 1597334677u) ^ (_17659.y * 3812015801u)) ^ (_17659.z * 2798796415u)) * 1597334677u;
                uint3 _17687 = uint3(int3(_17581 + float3(1.0, 0.0, 0.0)));
                uint _17700 = (((_17687.x * 1597334677u) ^ (_17687.y * 3812015801u)) ^ (_17687.z * 2798796415u)) * 1597334677u;
                float _17601 = _17592.x;
                uint3 _17715 = uint3(int3(_17581 + float3(0.0, 1.0, 0.0)));
                uint _17728 = (((_17715.x * 1597334677u) ^ (_17715.y * 3812015801u)) ^ (_17715.z * 2798796415u)) * 1597334677u;
                uint3 _17743 = uint3(int3(_17581 + float3(1.0, 1.0, 0.0)));
                uint _17756 = (((_17743.x * 1597334677u) ^ (_17743.y * 3812015801u)) ^ (_17743.z * 2798796415u)) * 1597334677u;
                float _17617 = _17592.y;
                uint3 _17771 = uint3(int3(_17581 + float3(0.0, 0.0, 1.0)));
                uint _17784 = (((_17771.x * 1597334677u) ^ (_17771.y * 3812015801u)) ^ (_17771.z * 2798796415u)) * 1597334677u;
                uint3 _17799 = uint3(int3(_17581 + float3(1.0, 0.0, 1.0)));
                uint _17812 = (((_17799.x * 1597334677u) ^ (_17799.y * 3812015801u)) ^ (_17799.z * 2798796415u)) * 1597334677u;
                uint3 _17827 = uint3(int3(_17581 + float3(0.0, 1.0, 1.0)));
                uint _17840 = (((_17827.x * 1597334677u) ^ (_17827.y * 3812015801u)) ^ (_17827.z * 2798796415u)) * 1597334677u;
                uint3 _17855 = uint3(int3(_17581 + float3(1.0)));
                uint _17868 = (((_17855.x * 1597334677u) ^ (_17855.y * 3812015801u)) ^ (_17855.z * 2798796415u)) * 1597334677u;
                float3 _17529 = float3(_17512 * 15.0, (_15205 * 5.0) + 9.30000019073486328125);
                float3 _17894 = floor(_17529);
                float3 _17897 = _17529 - _17894;
                float3 _17905 = (_17897 * _17897) * (float3(3.0) - (_17897 * 2.0));
                uint3 _17972 = uint3(int3(_17894));
                uint _17985 = (((_17972.x * 1597334677u) ^ (_17972.y * 3812015801u)) ^ (_17972.z * 2798796415u)) * 1597334677u;
                uint3 _18000 = uint3(int3(_17894 + float3(1.0, 0.0, 0.0)));
                uint _18013 = (((_18000.x * 1597334677u) ^ (_18000.y * 3812015801u)) ^ (_18000.z * 2798796415u)) * 1597334677u;
                float _17914 = _17905.x;
                uint3 _18028 = uint3(int3(_17894 + float3(0.0, 1.0, 0.0)));
                uint _18041 = (((_18028.x * 1597334677u) ^ (_18028.y * 3812015801u)) ^ (_18028.z * 2798796415u)) * 1597334677u;
                uint3 _18056 = uint3(int3(_17894 + float3(1.0, 1.0, 0.0)));
                uint _18069 = (((_18056.x * 1597334677u) ^ (_18056.y * 3812015801u)) ^ (_18056.z * 2798796415u)) * 1597334677u;
                float _17930 = _17905.y;
                uint3 _18084 = uint3(int3(_17894 + float3(0.0, 0.0, 1.0)));
                uint _18097 = (((_18084.x * 1597334677u) ^ (_18084.y * 3812015801u)) ^ (_18084.z * 2798796415u)) * 1597334677u;
                uint3 _18112 = uint3(int3(_17894 + float3(1.0, 0.0, 1.0)));
                uint _18125 = (((_18112.x * 1597334677u) ^ (_18112.y * 3812015801u)) ^ (_18112.z * 2798796415u)) * 1597334677u;
                uint3 _18140 = uint3(int3(_17894 + float3(0.0, 1.0, 1.0)));
                uint _18153 = (((_18140.x * 1597334677u) ^ (_18140.y * 3812015801u)) ^ (_18140.z * 2798796415u)) * 1597334677u;
                uint3 _18168 = uint3(int3(_17894 + float3(1.0)));
                uint _18181 = (((_18168.x * 1597334677u) ^ (_18168.y * 3812015801u)) ^ (_18168.z * 2798796415u)) * 1597334677u;
                float _17546 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17985 ^ (_17985 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18013 ^ (_18013 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17914), mix(float((_18041 ^ (_18041 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18069 ^ (_18069 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17914), _17930), mix(mix(float((_18097 ^ (_18097 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18125 ^ (_18125 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17914), mix(float((_18153 ^ (_18153 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18181 ^ (_18181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17914), _17930), _17905.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15205);
                float _17555 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17672 ^ (_17672 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17700 ^ (_17700 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17601), mix(float((_17728 ^ (_17728 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17756 ^ (_17756 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17601), _17617), mix(mix(float((_17784 ^ (_17784 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17812 ^ (_17812 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17601), mix(float((_17840 ^ (_17840 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17868 ^ (_17868 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17601), _17617), _17592.z)) - 1.0), 24.0) + _17546) * smoothstep(_4495._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15205);
                _42022 = 1.0;
                _42020 = 0.0;
                _42016 = mix(_4495._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15205))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17555 * _4495._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4495._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4495._m4.w, _4495._m4.w + 0.070000000298023223876953125, _15205))));
            }
            float _15415 = _15203.y;
            float _15430 = _15211 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_15203.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _15415)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_15415))));
            float _15432 = mix(1.0, _15430, 0.60000002384185791015625);
            float _15435 = dot(_7132, _7114);
            float3 _15469 = mix(_7132, _42011, float3(_42020));
            float3 _15473 = reflect(-_7121, _7132);
            bool _18206 = _458._m29.x > 0.5;
            float3 _42040;
            float3 _42050;
            if (_18206)
            {
                float _18293 = _15469.x;
                float _18298 = _15469.z;
                float _18300 = (_458._m29.z * _18293) - (_458._m29.w * _18298);
                float _18302 = _15469.y;
                float _18313 = (_458._m29.w * _18293) + (_458._m29.z * _18298);
                float _18331 = 1.09254801273345947265625 * _18300;
                spvUnsafeArray<float, 9> _37485 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _18302, 0.48860299587249755859375 * _18313, 0.48860299587249755859375 * _18300, _18331 * _18302, (1.09254801273345947265625 * _18302) * _18313, 0.3153919875621795654296875 * (((3.0 * _18313) * _18313) - 1.0), _18331 * _18313, 0.546274006366729736328125 * ((_18300 * _18300) - (_18302 * _18302)) });
                spvUnsafeArray<float, 9> _18245 = _37485;
                float3 _42025;
                _42025 = float3(0.0);
                for (int _42024 = 0; _42024 < 9; )
                {
                    _42025 += (_3220.read(uint2((int2(496, 256) + int2(_42024, 0))), 0).xyz * _18245[_42024]);
                    _42024++;
                    continue;
                }
                float _18426 = _15473.x;
                float _18431 = _15473.z;
                float2 _18463 = float2((precise::atan2((_458._m29.z * _18426) - (_458._m29.w * _18431), -((_458._m29.w * _18426) + (_458._m29.z * _18431))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15473.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18484 = (_18463 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18486 = floor(_18484);
                float2 _18489 = _18484 - _18486;
                int _18492 = int(_18486.x);
                int _18495 = int(_18486.y);
                int _42026;
                if (_18492 < 0)
                {
                    _42026 = _18492 + 512;
                }
                else
                {
                    _42026 = _18492;
                }
                int _42027;
                if (_42026 >= 512)
                {
                    _42027 = _42026 - 512;
                }
                else
                {
                    _42027 = _42026;
                }
                int _18515 = _42027 + 1;
                int _43877 = (_18515 == 512) ? 0 : _18515;
                int _18530 = min((_18495 + 1), 255);
                int _18532 = max(_18495, 0);
                float3 _18585 = float3(_18489.x);
                float2 _18617 = (_18463 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18619 = floor(_18617);
                float2 _18622 = _18617 - _18619;
                int _18625 = int(_18619.x);
                int _18628 = int(_18619.y);
                int _42033;
                if (_18625 < 0)
                {
                    _42033 = _18625 + 256;
                }
                else
                {
                    _42033 = _18625;
                }
                int _42034;
                if (_42033 >= 256)
                {
                    _42034 = _42033 - 256;
                }
                else
                {
                    _42034 = _42033;
                }
                int _18648 = _42034 + 1;
                int _43878 = (_18648 == 256) ? 0 : _18648;
                int _18663 = min((_18628 + 1), 127);
                int _18665 = max(_18628, 0);
                float3 _18718 = float3(_18622.x);
                _42050 = mix(mix(mix(_3220.read(uint2(int2(_42027, _18532)), 0).xyz, _3220.read(uint2(int2(_43877, _18532)), 0).xyz, _18585), mix(_3220.read(uint2(int2(_42027, _18530)), 0).xyz, _3220.read(uint2(int2(_43877, _18530)), 0).xyz, _18585), float3(_18489.y)), mix(mix(_3220.read(uint2((int2(0, 256) + int2(_42034, _18665))), 0).xyz, _3220.read(uint2((int2(0, 256) + int2(_43878, _18665))), 0).xyz, _18718), mix(_3220.read(uint2((int2(0, 256) + int2(_42034, _18663))), 0).xyz, _3220.read(uint2((int2(0, 256) + int2(_43878, _18663))), 0).xyz, _18718), float3(_18622.y)), float3(0.3499999940395355224609375)) * _458._m29.y;
                _42040 = fast::max(_42025, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _18746 = mix(_458._m9.xyz, _458._m8.xyz, float3((_15469.y * 0.5) + 0.5)) * _458._m8.w;
                _42050 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_15473.y * 0.5) + 0.5)) * _458._m8.w, _18746, float3(0.070000000298023223876953125));
                _42040 = _18746;
            }
            float3 _42141;
            if (_458._m34.y > 0.5)
            {
                int _18883 = int(_458._m34.y);
                int _18886 = int(_458._m34.x);
                float3 _42048;
                _42048 = _42040;
                float3 _43606;
                for (int _42047 = 0; _42047 < _18883; _42048 = _43606, _42047++)
                {
                    int _18898 = 8 * (_18886 + _42047);
                    float4 _19107 = as_type<float4>(_1971._m0[_18898 + 3]);
                    float4 _19151 = as_type<float4>(_1971._m0[_18898]);
                    float4 _19157 = as_type<float4>(_1971._m0[_18898 + 1]);
                    float4 _19163 = as_type<float4>(_1971._m0[_18898 + 2]);
                    float3 _19125 = _19151.xyz;
                    float _19129 = _19151.w;
                    float3 _19132 = _19157.xyz;
                    float _19136 = _19157.w;
                    float3 _19139 = _19163.xyz;
                    float _19143 = _19163.w;
                    float3 _19145 = float3(dot(_19125, in.m_4252) + _19129, dot(_19132, in.m_4252) + _19136, dot(_19139, in.m_4252) + _19143);
                    float3 _18907 = _19107.xyz;
                    float _18909 = _19107.w;
                    float _42332;
                    do
                    {
                        float3 _19175 = _18907 - abs(_19145);
                        float _19183 = fast::min(_19175.x, fast::min(_19175.y, _19175.z));
                        if (_19183 <= 0.0)
                        {
                            _42332 = 0.0;
                            break;
                        }
                        if (_18909 <= 0.0)
                        {
                            _42332 = 1.0;
                            break;
                        }
                        float _19195 = fast::min(_19183 / _18909, 1.0);
                        _42332 = (_19195 * _19195) * (3.0 - (2.0 * _19195));
                        break;
                    } while(false);
                    if (_42332 <= 0.0)
                    {
                        _43606 = _42048;
                        continue;
                    }
                    float3 _18918 = as_type<float4>(_1971._m0[_18898 + 4]).xyz;
                    float4 _19216 = as_type<float4>(_1971._m0[_18898 + 5]);
                    int _19222 = int(((device uint*)&_1971._m0[_18898 + 6])[0u]);
                    float _19232 = dot(_19125, _15469);
                    float _19238 = dot(_19132, _15469);
                    float _19244 = dot(_19139, _15469);
                    float3 _19245 = float3(_19232, _19238, _19244);
                    float3 _18938 = (in.m_4252 + (_15469 * _19216.x)) + (_7121 * _19216.y);
                    float3 _18957 = fast::clamp((((float3(dot(_19125, _18938) + _19129, dot(_19132, _18938) + _19136, dot(_19139, _18938) + _19143) + _18907) / fast::max(_18907 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18918) - float3(0.5), float3(0.0), _18918 - float3(1.0));
                    int3 _18959 = int3(_18918);
                    int3 _18966 = min(int3(_18957), max((_18959 - int3(2)), int3(0)));
                    float3 _18970 = _18957 - float3(_18966);
                    float _19325 = 0.48860299587249755859375 * _19238;
                    float _19328 = 0.48860299587249755859375 * _19244;
                    float _19331 = 0.48860299587249755859375 * _19232;
                    float _19336 = 1.09254801273345947265625 * _19232;
                    float _19339 = _19336 * _19238;
                    float _19345 = (1.09254801273345947265625 * _19238) * _19244;
                    float _19353 = 0.3153919875621795654296875 * (((3.0 * _19244) * _19244) - 1.0);
                    float _19359 = _19336 * _19244;
                    float _19373 = 0.546274006366729736328125 * ((_19232 * _19232) - (_19238 * _19238));
                    int3 _19392 = _18959 - int3(1);
                    int3 _19393 = min(_18966, _19392);
                    int _19398 = _18959.x;
                    int _19402 = _18959.y;
                    int _19410 = _19222 + ((_19393.x + (_19398 * (_19393.y + (_19402 * _19393.z)))) * 4);
                    float3 _19413 = float3(1.0) - _18970;
                    float3 _19431 = (((((float3(_19393) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _19441 = dot(_19431 * rsqrt(fast::max(dot(_19431, _19431), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    float _19444 = _19413.x;
                    float _19446 = _19413.y;
                    float _19447 = _19444 * _19446;
                    float _19449 = _19413.z;
                    int _19473 = _19410 + 3;
                    float _19459 = ((_19447 * _19449) * ((0.25 * (_19441 * _19441)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_19473])[1u])).y > 0.5);
                    int _19503 = _19410 + 1;
                    int _19507 = _19410 + 2;
                    float2 _19519 = float2(as_type<half2>(_1971._m0[_19410].y));
                    float2 _19528 = float2(as_type<half2>(_1971._m0[_19503].x));
                    float2 _19537 = float2(as_type<half2>(_1971._m0[_19503].w));
                    float2 _19546 = float2(as_type<half2>(_1971._m0[_19507].z));
                    float3 _19634 = (((((((float3(float2(as_type<half2>(_1971._m0[_19410].x)), _19519.x) * 0.2820949852466583251953125) + (float3(_19519.y, float2(as_type<half2>(_1971._m0[_19410].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_19410].w)), _19528.x) * _19328)) + (float3(_19528.y, float2(as_type<half2>(_1971._m0[_19503].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_19503].z)), _19537.x) * _19339)) + (float3(_19537.y, float2(as_type<half2>(_1971._m0[_19507].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_19507].y)), _19546.x) * _19353)) + (float3(_19546.y, float2(as_type<half2>(_1971._m0[_19507].w))) * _19359);
                    int3 _19662 = min((_18966 + int3(1, 0, 0)), _19392);
                    int _19679 = _19222 + ((_19662.x + (_19398 * (_19662.y + (_19402 * _19662.z)))) * 4);
                    float3 _19700 = (((((float3(_19662) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _19710 = dot(_19700 * rsqrt(fast::max(dot(_19700, _19700), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    float _19713 = _18970.x;
                    float _19716 = _19713 * _19446;
                    int _19742 = _19679 + 3;
                    float _19728 = ((_19716 * _19449) * ((0.25 * (_19710 * _19710)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_19742])[1u])).y > 0.5);
                    int _19772 = _19679 + 1;
                    int _19776 = _19679 + 2;
                    float2 _19788 = float2(as_type<half2>(_1971._m0[_19679].y));
                    float2 _19797 = float2(as_type<half2>(_1971._m0[_19772].x));
                    float2 _19806 = float2(as_type<half2>(_1971._m0[_19772].w));
                    float2 _19815 = float2(as_type<half2>(_1971._m0[_19776].z));
                    float3 _19903 = (((((((float3(float2(as_type<half2>(_1971._m0[_19679].x)), _19788.x) * 0.2820949852466583251953125) + (float3(_19788.y, float2(as_type<half2>(_1971._m0[_19679].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_19679].w)), _19797.x) * _19328)) + (float3(_19797.y, float2(as_type<half2>(_1971._m0[_19772].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_19772].z)), _19806.x) * _19339)) + (float3(_19806.y, float2(as_type<half2>(_1971._m0[_19776].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_19776].y)), _19815.x) * _19353)) + (float3(_19815.y, float2(as_type<half2>(_1971._m0[_19776].w))) * _19359);
                    int3 _19931 = min((_18966 + int3(0, 1, 0)), _19392);
                    int _19948 = _19222 + ((_19931.x + (_19398 * (_19931.y + (_19402 * _19931.z)))) * 4);
                    float3 _19969 = (((((float3(_19931) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _19979 = dot(_19969 * rsqrt(fast::max(dot(_19969, _19969), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    float _19984 = _18970.y;
                    float _19985 = _19444 * _19984;
                    int _20011 = _19948 + 3;
                    float _19997 = ((_19985 * _19449) * ((0.25 * (_19979 * _19979)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20011])[1u])).y > 0.5);
                    int _20041 = _19948 + 1;
                    int _20045 = _19948 + 2;
                    float2 _20057 = float2(as_type<half2>(_1971._m0[_19948].y));
                    float2 _20066 = float2(as_type<half2>(_1971._m0[_20041].x));
                    float2 _20075 = float2(as_type<half2>(_1971._m0[_20041].w));
                    float2 _20084 = float2(as_type<half2>(_1971._m0[_20045].z));
                    float3 _20172 = (((((((float3(float2(as_type<half2>(_1971._m0[_19948].x)), _20057.x) * 0.2820949852466583251953125) + (float3(_20057.y, float2(as_type<half2>(_1971._m0[_19948].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_19948].w)), _20066.x) * _19328)) + (float3(_20066.y, float2(as_type<half2>(_1971._m0[_20041].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_20041].z)), _20075.x) * _19339)) + (float3(_20075.y, float2(as_type<half2>(_1971._m0[_20045].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_20045].y)), _20084.x) * _19353)) + (float3(_20084.y, float2(as_type<half2>(_1971._m0[_20045].w))) * _19359);
                    int3 _20200 = min((_18966 + int3(1, 1, 0)), _19392);
                    int _20217 = _19222 + ((_20200.x + (_19398 * (_20200.y + (_19402 * _20200.z)))) * 4);
                    float3 _20238 = (((((float3(_20200) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _20248 = dot(_20238 * rsqrt(fast::max(dot(_20238, _20238), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    float _20254 = _19713 * _19984;
                    int _20280 = _20217 + 3;
                    float _20266 = ((_20254 * _19449) * ((0.25 * (_20248 * _20248)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20280])[1u])).y > 0.5);
                    int _20310 = _20217 + 1;
                    int _20314 = _20217 + 2;
                    float2 _20326 = float2(as_type<half2>(_1971._m0[_20217].y));
                    float2 _20335 = float2(as_type<half2>(_1971._m0[_20310].x));
                    float2 _20344 = float2(as_type<half2>(_1971._m0[_20310].w));
                    float2 _20353 = float2(as_type<half2>(_1971._m0[_20314].z));
                    float3 _20441 = (((((((float3(float2(as_type<half2>(_1971._m0[_20217].x)), _20326.x) * 0.2820949852466583251953125) + (float3(_20326.y, float2(as_type<half2>(_1971._m0[_20217].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_20217].w)), _20335.x) * _19328)) + (float3(_20335.y, float2(as_type<half2>(_1971._m0[_20310].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_20310].z)), _20344.x) * _19339)) + (float3(_20344.y, float2(as_type<half2>(_1971._m0[_20314].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_20314].y)), _20353.x) * _19353)) + (float3(_20353.y, float2(as_type<half2>(_1971._m0[_20314].w))) * _19359);
                    int3 _20469 = min((_18966 + int3(0, 0, 1)), _19392);
                    int _20486 = _19222 + ((_20469.x + (_19398 * (_20469.y + (_19402 * _20469.z)))) * 4);
                    float3 _20507 = (((((float3(_20469) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _20517 = dot(_20507 * rsqrt(fast::max(dot(_20507, _20507), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    float _20525 = _18970.z;
                    int _20549 = _20486 + 3;
                    float _20535 = ((_19447 * _20525) * ((0.25 * (_20517 * _20517)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20549])[1u])).y > 0.5);
                    int _20579 = _20486 + 1;
                    int _20583 = _20486 + 2;
                    float2 _20595 = float2(as_type<half2>(_1971._m0[_20486].y));
                    float2 _20604 = float2(as_type<half2>(_1971._m0[_20579].x));
                    float2 _20613 = float2(as_type<half2>(_1971._m0[_20579].w));
                    float2 _20622 = float2(as_type<half2>(_1971._m0[_20583].z));
                    float3 _20710 = (((((((float3(float2(as_type<half2>(_1971._m0[_20486].x)), _20595.x) * 0.2820949852466583251953125) + (float3(_20595.y, float2(as_type<half2>(_1971._m0[_20486].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_20486].w)), _20604.x) * _19328)) + (float3(_20604.y, float2(as_type<half2>(_1971._m0[_20579].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_20579].z)), _20613.x) * _19339)) + (float3(_20613.y, float2(as_type<half2>(_1971._m0[_20583].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_20583].y)), _20622.x) * _19353)) + (float3(_20622.y, float2(as_type<half2>(_1971._m0[_20583].w))) * _19359);
                    float4 _19037 = (((float4((_19634 + (float3(float2(as_type<half2>(_1971._m0[_19473].x)), float2(as_type<half2>(_1971._m0[_19473].y)).x) * _19373)) * _19459, _19459) + float4((_19903 + (float3(float2(as_type<half2>(_1971._m0[_19742].x)), float2(as_type<half2>(_1971._m0[_19742].y)).x) * _19373)) * _19728, _19728)) + float4((_20172 + (float3(float2(as_type<half2>(_1971._m0[_20011].x)), float2(as_type<half2>(_1971._m0[_20011].y)).x) * _19373)) * _19997, _19997)) + float4((_20441 + (float3(float2(as_type<half2>(_1971._m0[_20280].x)), float2(as_type<half2>(_1971._m0[_20280].y)).x) * _19373)) * _20266, _20266)) + float4((_20710 + (float3(float2(as_type<half2>(_1971._m0[_20549].x)), float2(as_type<half2>(_1971._m0[_20549].y)).x) * _19373)) * _20535, _20535);
                    int3 _20738 = min((_18966 + int3(1, 0, 1)), _19392);
                    int _20755 = _19222 + ((_20738.x + (_19398 * (_20738.y + (_19402 * _20738.z)))) * 4);
                    float3 _20776 = (((((float3(_20738) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _20786 = dot(_20776 * rsqrt(fast::max(dot(_20776, _20776), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    int _20818 = _20755 + 3;
                    float _20804 = ((_19716 * _20525) * ((0.25 * (_20786 * _20786)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_20818])[1u])).y > 0.5);
                    int _20848 = _20755 + 1;
                    int _20852 = _20755 + 2;
                    float2 _20864 = float2(as_type<half2>(_1971._m0[_20755].y));
                    float2 _20873 = float2(as_type<half2>(_1971._m0[_20848].x));
                    float2 _20882 = float2(as_type<half2>(_1971._m0[_20848].w));
                    float2 _20891 = float2(as_type<half2>(_1971._m0[_20852].z));
                    float3 _20979 = (((((((float3(float2(as_type<half2>(_1971._m0[_20755].x)), _20864.x) * 0.2820949852466583251953125) + (float3(_20864.y, float2(as_type<half2>(_1971._m0[_20755].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_20755].w)), _20873.x) * _19328)) + (float3(_20873.y, float2(as_type<half2>(_1971._m0[_20848].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_20848].z)), _20882.x) * _19339)) + (float3(_20882.y, float2(as_type<half2>(_1971._m0[_20852].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_20852].y)), _20891.x) * _19353)) + (float3(_20891.y, float2(as_type<half2>(_1971._m0[_20852].w))) * _19359);
                    int3 _21007 = min((_18966 + int3(0, 1, 1)), _19392);
                    int _21024 = _19222 + ((_21007.x + (_19398 * (_21007.y + (_19402 * _21007.z)))) * 4);
                    float3 _21045 = (((((float3(_21007) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _21055 = dot(_21045 * rsqrt(fast::max(dot(_21045, _21045), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    int _21087 = _21024 + 3;
                    float _21073 = ((_19985 * _20525) * ((0.25 * (_21055 * _21055)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_21087])[1u])).y > 0.5);
                    int _21117 = _21024 + 1;
                    int _21121 = _21024 + 2;
                    float2 _21133 = float2(as_type<half2>(_1971._m0[_21024].y));
                    float2 _21142 = float2(as_type<half2>(_1971._m0[_21117].x));
                    float2 _21151 = float2(as_type<half2>(_1971._m0[_21117].w));
                    float2 _21160 = float2(as_type<half2>(_1971._m0[_21121].z));
                    float3 _21248 = (((((((float3(float2(as_type<half2>(_1971._m0[_21024].x)), _21133.x) * 0.2820949852466583251953125) + (float3(_21133.y, float2(as_type<half2>(_1971._m0[_21024].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_21024].w)), _21142.x) * _19328)) + (float3(_21142.y, float2(as_type<half2>(_1971._m0[_21117].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_21117].z)), _21151.x) * _19339)) + (float3(_21151.y, float2(as_type<half2>(_1971._m0[_21121].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_21121].y)), _21160.x) * _19353)) + (float3(_21160.y, float2(as_type<half2>(_1971._m0[_21121].w))) * _19359);
                    int3 _21276 = min((_18966 + int3(1)), _19392);
                    int _21293 = _19222 + ((_21276.x + (_19398 * (_21276.y + (_19402 * _21276.z)))) * 4);
                    float3 _21314 = (((((float3(_21276) + float3(0.5)) / _18918) * _18907) * 2.0) - _18907) - _19145;
                    float _21324 = dot(_21314 * rsqrt(fast::max(dot(_21314, _21314), 1.0000000133514319600180897396058e-10)), _19245) + 1.0;
                    int _21356 = _21293 + 3;
                    float _21342 = ((_20254 * _20525) * ((0.25 * (_21324 * _21324)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_21356])[1u])).y > 0.5);
                    int _21386 = _21293 + 1;
                    int _21390 = _21293 + 2;
                    float2 _21402 = float2(as_type<half2>(_1971._m0[_21293].y));
                    float2 _21411 = float2(as_type<half2>(_1971._m0[_21386].x));
                    float2 _21420 = float2(as_type<half2>(_1971._m0[_21386].w));
                    float2 _21429 = float2(as_type<half2>(_1971._m0[_21390].z));
                    float3 _21517 = (((((((float3(float2(as_type<half2>(_1971._m0[_21293].x)), _21402.x) * 0.2820949852466583251953125) + (float3(_21402.y, float2(as_type<half2>(_1971._m0[_21293].z))) * _19325)) + (float3(float2(as_type<half2>(_1971._m0[_21293].w)), _21411.x) * _19328)) + (float3(_21411.y, float2(as_type<half2>(_1971._m0[_21386].y))) * _19331)) + (float3(float2(as_type<half2>(_1971._m0[_21386].z)), _21420.x) * _19339)) + (float3(_21420.y, float2(as_type<half2>(_1971._m0[_21390].x))) * _19345)) + (float3(float2(as_type<half2>(_1971._m0[_21390].y)), _21429.x) * _19353)) + (float3(_21429.y, float2(as_type<half2>(_1971._m0[_21390].w))) * _19359);
                    float4 _19076 = ((_19037 + float4((_20979 + (float3(float2(as_type<half2>(_1971._m0[_20818].x)), float2(as_type<half2>(_1971._m0[_20818].y)).x) * _19373)) * _20804, _20804)) + float4((_21248 + (float3(float2(as_type<half2>(_1971._m0[_21087].x)), float2(as_type<half2>(_1971._m0[_21087].y)).x) * _19373)) * _21073, _21073)) + float4((_21517 + (float3(float2(as_type<half2>(_1971._m0[_21356].x)), float2(as_type<half2>(_1971._m0[_21356].y)).x) * _19373)) * _21342, _21342);
                    float _19080 = _19076.w;
                    float3 _43607;
                    if (_19080 > 9.9999997473787516355514526367188e-06)
                    {
                        _43607 = mix(_42048, (fast::max(_19076.xyz, float3(0.0)) / float3(_19080)) * _19216.z, float3(_42332));
                    }
                    else
                    {
                        _43607 = _42048;
                    }
                    _43606 = _43607;
                }
                _42141 = _42048;
            }
            else
            {
                _42141 = _42040;
            }
            float3 _42162;
            if (_458._m34.x > 0.5)
            {
                int _21565 = int(_458._m34.x);
                float _42053;
                float3 _42119;
                _42119 = float3(0.0);
                _42053 = 0.0;
                float _43611;
                float3 _43612;
                for (int _42052 = 0; _42052 < _21565; _42119 = _43612, _42053 = _43611, _42052++)
                {
                    if (_42053 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21577 = _42052 * 8;
                    float4 _21692 = as_type<float4>(_1971._m0[_21577]);
                    float4 _21698 = as_type<float4>(_1971._m0[_21577 + 1]);
                    float4 _21704 = as_type<float4>(_1971._m0[_21577 + 2]);
                    float3 _21666 = _21692.xyz;
                    float3 _21673 = _21698.xyz;
                    float3 _21680 = _21704.xyz;
                    float3 _21686 = float3(dot(_21666, in.m_4252) + _21692.w, dot(_21673, in.m_4252) + _21698.w, dot(_21680, in.m_4252) + _21704.w);
                    float4 _21710 = as_type<float4>(_1971._m0[_21577 + 3]);
                    float _21588 = _21710.w;
                    float _42054;
                    do
                    {
                        float3 _21722 = _21710.xyz - abs(_21686);
                        float _21730 = fast::min(_21722.x, fast::min(_21722.y, _21722.z));
                        if (_21730 <= 0.0)
                        {
                            _42054 = 0.0;
                            break;
                        }
                        if (_21588 <= 0.0)
                        {
                            _42054 = 1.0;
                            break;
                        }
                        float _21742 = fast::min(_21730 / _21588, 1.0);
                        _42054 = (_21742 * _21742) * (3.0 - (2.0 * _21742));
                        break;
                    } while(false);
                    if (_42054 <= 0.0)
                    {
                        _43612 = _42119;
                        _43611 = _42053;
                        continue;
                    }
                    float4 _21757 = as_type<float4>(_1971._m0[_21577 + 4]);
                    float4 _21763 = as_type<float4>(_1971._m0[_21577 + 5]);
                    float3 _21786 = float3(dot(_21666, _15473), dot(_21673, _15473), dot(_21680, _15473));
                    float3 _42056;
                    if (_21757.w > 0.5)
                    {
                        float3 _21610 = _21757.xyz;
                        float3 _21816 = -_21610;
                        float3 _21818 = fast::clamp(_21686, _21816, _21610);
                        float3 _21828 = step(float3(9.9999999747524270787835121154785e-07), abs(_21786));
                        float3 _21838 = mix(float3(1000000015047466219876688855040.0), (mix(_21816, _21610, step(float3(0.0), _21786)) - _21818) / mix(float3(9.9999999747524270787835121154785e-07), _21786, _21828), _21828);
                        float3 _21854 = (_21818 + (_21786 * fast::max(fast::min(_21838.x, fast::min(_21838.y, _21838.z)), 0.0))) - _21763.xyz;
                        float3 _42055;
                        if (dot(_21854, _21854) > 9.9999999600419720025001879548654e-13)
                        {
                            _42055 = fast::normalize(_21854);
                        }
                        else
                        {
                            _42055 = _21786;
                        }
                        _42056 = _42055;
                    }
                    else
                    {
                        _42056 = _21786;
                    }
                    int _21871 = int(((device uint*)&_1971._m0[_21577 + 6])[0u]);
                    float2 _21921 = float2((precise::atan2(_42056.x, -_42056.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42056.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21968 = (_21921 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21970 = floor(_21968);
                    float2 _21973 = _21968 - _21970;
                    int _21976 = int(_21970.x);
                    int _21979 = int(_21970.y);
                    int _42057;
                    if (_21976 < 0)
                    {
                        _42057 = _21976 + 256;
                    }
                    else
                    {
                        _42057 = _21976;
                    }
                    int _42058;
                    if (_42057 >= 256)
                    {
                        _42058 = _42057 - 256;
                    }
                    else
                    {
                        _42058 = _42057;
                    }
                    int _21999 = _42058 + 1;
                    int _43879 = (_21999 == 256) ? 0 : _21999;
                    int _22067 = _21871 + (max(_21979, 0) * 256);
                    int _22069 = _22067 + _42058;
                    int _22071 = _22069 >> 1;
                    uint2 _42064;
                    if ((_22069 & 1) == 0)
                    {
                        _42064 = _1971._m0[_22071].xy;
                    }
                    else
                    {
                        _42064 = _1971._m0[_22071].zw;
                    }
                    int _22107 = _22067 + _43879;
                    int _22109 = _22107 >> 1;
                    uint2 _42066;
                    if ((_22107 & 1) == 0)
                    {
                        _42066 = _1971._m0[_22109].xy;
                    }
                    else
                    {
                        _42066 = _1971._m0[_22109].zw;
                    }
                    int _22143 = _21871 + (min((_21979 + 1), 127) * 256);
                    int _22145 = _22143 + _42058;
                    int _22147 = _22145 >> 1;
                    uint2 _42069;
                    if ((_22145 & 1) == 0)
                    {
                        _42069 = _1971._m0[_22147].xy;
                    }
                    else
                    {
                        _42069 = _1971._m0[_22147].zw;
                    }
                    int _22183 = _22143 + _43879;
                    int _22185 = _22183 >> 1;
                    uint2 _42070;
                    if ((_22183 & 1) == 0)
                    {
                        _42070 = _1971._m0[_22185].xy;
                    }
                    else
                    {
                        _42070 = _1971._m0[_22185].zw;
                    }
                    float3 _22045 = float3(_21973.x);
                    int _22248 = _21871 + 32768;
                    float2 _22255 = (_21921 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _22257 = floor(_22255);
                    float2 _22260 = _22255 - _22257;
                    int _22263 = int(_22257.x);
                    int _22266 = int(_22257.y);
                    int _42071;
                    if (_22263 < 0)
                    {
                        _42071 = _22263 + 128;
                    }
                    else
                    {
                        _42071 = _22263;
                    }
                    int _42072;
                    if (_42071 >= 128)
                    {
                        _42072 = _42071 - 128;
                    }
                    else
                    {
                        _42072 = _42071;
                    }
                    int _22286 = _42072 + 1;
                    int _43880 = (_22286 == 128) ? 0 : _22286;
                    int _22354 = _22248 + (max(_22266, 0) * 128);
                    int _22356 = _22354 + _42072;
                    int _22358 = _22356 >> 1;
                    uint2 _42078;
                    if ((_22356 & 1) == 0)
                    {
                        _42078 = _1971._m0[_22358].xy;
                    }
                    else
                    {
                        _42078 = _1971._m0[_22358].zw;
                    }
                    int _22394 = _22354 + _43880;
                    int _22396 = _22394 >> 1;
                    uint2 _42080;
                    if ((_22394 & 1) == 0)
                    {
                        _42080 = _1971._m0[_22396].xy;
                    }
                    else
                    {
                        _42080 = _1971._m0[_22396].zw;
                    }
                    int _22430 = _22248 + (min((_22266 + 1), 63) * 128);
                    int _22432 = _22430 + _42072;
                    int _22434 = _22432 >> 1;
                    uint2 _42083;
                    if ((_22432 & 1) == 0)
                    {
                        _42083 = _1971._m0[_22434].xy;
                    }
                    else
                    {
                        _42083 = _1971._m0[_22434].zw;
                    }
                    int _22470 = _22430 + _43880;
                    int _22472 = _22470 >> 1;
                    uint2 _42084;
                    if ((_22470 & 1) == 0)
                    {
                        _42084 = _1971._m0[_22472].xy;
                    }
                    else
                    {
                        _42084 = _1971._m0[_22472].zw;
                    }
                    float3 _22332 = float3(_22260.x);
                    float3 _21626 = mix(mix(mix(float3(float2(as_type<half2>(_42064.x)), float2(as_type<half2>(_42064.y)).x), float3(float2(as_type<half2>(_42066.x)), float2(as_type<half2>(_42066.y)).x), _22045), mix(float3(float2(as_type<half2>(_42069.x)), float2(as_type<half2>(_42069.y)).x), float3(float2(as_type<half2>(_42070.x)), float2(as_type<half2>(_42070.y)).x), _22045), float3(_21973.y)), mix(mix(float3(float2(as_type<half2>(_42078.x)), float2(as_type<half2>(_42078.y)).x), float3(float2(as_type<half2>(_42080.x)), float2(as_type<half2>(_42080.y)).x), _22332), mix(float3(float2(as_type<half2>(_42083.x)), float2(as_type<half2>(_42083.y)).x), float3(float2(as_type<half2>(_42084.x)), float2(as_type<half2>(_42084.y)).x), _22332), float3(_22260.y)), float3(0.3499999940395355224609375)) * _21763.w;
                    float _21630 = _42054 * (1.0 - _42053);
                    _43612 = _42119 + (_21626 * _21630);
                    _43611 = _42053 + _21630;
                }
                _42162 = _42119 + (_42050 * (1.0 - _42053));
            }
            else
            {
                _42162 = _42050;
            }
            float3 _15485 = (((float3((fast::max((dot(_42011, _7114) * 0.64999997615814208984375) + (_15435 * 0.3499999940395355224609375), 0.0) * _42020) + (fast::max((_15435 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42022)) * _7176) * _41222) * _15432) + ((_42141 * _41237) * _15430);
            float _15489 = fast::max(dot(_7132, _7121), 9.9999997473787516355514526367188e-05);
            float _15495 = fast::clamp(_15435, 0.0, 1.0);
            float _15508 = fast::clamp(dot(_7132, _7126), 0.0, 1.0);
            float _22521 = ((_15508 * _15508) * (-0.999975979328155517578125)) + 1.0;
            float _22545 = sqrt(((_15489 * _15489) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15526 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7121, _7126), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22521) * _22521) * fast::max((_15495 * _22545) + (_15489 * sqrt(((_15495 * _15495) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15495) * _7176) * _41222) * _15432;
            float3 _42197;
            float3 _42234;
            if (_458._m13.w > 0.5)
            {
                float2 _22590 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _22618 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _22590.y) * _458._m13.x) + _22590.x);
                uint _22620 = _22618 >> uint(2);
                uint _22622 = _22618 & 3u;
                uint _22626 = _4380._m0[_22620][_22622] & 65535u;
                uint _22628 = _4380._m0[_22620][_22622] >> uint(16);
                float3 _42198;
                float3 _42235;
                _42235 = _15485;
                _42198 = _15526;
                for (uint _42194 = _22626; _42194 < (_22626 + _22628); )
                {
                    uint _22634 = _42194 / 3u;
                    uint _22647 = (_4401._m0[_22634 >> uint(2)][_22634 & 3u] >> ((_42194 - (_22634 * 3u)) * 10u)) & 1023u;
                    float3 _22664 = _4245._m0[_22647].xyz - in.m_4252;
                    float _22667 = dot(_22664, _22664);
                    float _22671 = _22667 * _4245._m0[_22647].w;
                    float _22676 = fast::clamp(1.0 - (_22671 * _22671), 0.0, 1.0);
                    float3 _22681 = _22664 * rsqrt(fast::max(_22667, 9.9999999392252902907785028219223e-09));
                    float _22699 = fast::clamp((dot(-_22681, _4287._m0[_22647].xyz) * _4279._m0[_22647].w) + _4287._m0[_22647].w, 0.0, 1.0);
                    float3 _15552 = (_4279._m0[_22647].xyz * ((((_22676 * _22676) * _22699) * _22699) / fast::max(_22667, 9.9999997473787516355514526367188e-05))) * _15432;
                    float _15556 = dot(_7132, _22681);
                    float3 _15587 = fast::normalize(_22681 + _7121);
                    float _15589 = fast::clamp(_15556, 0.0, 1.0);
                    float _15602 = fast::clamp(dot(_7132, _15587), 0.0, 1.0);
                    float _22738 = ((_15602 * _15602) * (-0.999975979328155517578125)) + 1.0;
                    _42235 += (float3((fast::max((dot(_42011, _22681) * 0.64999997615814208984375) + (_15556 * 0.3499999940395355224609375), 0.0) * _42020) + (fast::max((_15556 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42022)) * _15552);
                    _42198 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7121, _15587), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22738) * _22738) * fast::max((_15589 * _22545) + (_15489 * sqrt(((_15589 * _15589) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15589) * _15552);
                    _42194++;
                    continue;
                }
                _42234 = _42235;
                _42197 = _42198;
            }
            else
            {
                _42234 = _15485;
                _42197 = _15526;
            }
            float2 _42195;
            if (_18206)
            {
                _42195 = _3321.sample(_3323, (((float2(_15489, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _42195 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15489)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15634 = (float3(0.02500000037252902984619140625) * _42195.x) + float3(_42195.y);
            float3 _15642 = _42197 + ((_15634 * _42162) * mix(1.0, _15430, 0.699999988079071044921875));
            _43005 = _15642;
            _42368 = (((_42016 * _41179) * _42234) * (float3(1.0) - _15634)) + _15642;
        }
        else
        {
            float3 _41240;
            do
            {
                if ((_4495._m3.x <= 0.0) || (_4495._m3.y <= 0.0))
                {
                    _41240 = _40380;
                    break;
                }
                float3 _23348 = dfdx(in.m_3667);
                float3 _23350 = dfdy(in.m_3667);
                float _23357 = fast::max(length(_23348), length(_23350)) * _4495._m3.y;
                float _23360 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _23357);
                if (_23360 <= 0.0)
                {
                    _41240 = _40380;
                    break;
                }
                float3 _23368 = in.m_3667 * _4495._m3.y;
                float3 _23479 = floor(_23368);
                float3 _23482 = _23368 - _23479;
                float3 _23490 = (_23482 * _23482) * (float3(3.0) - (_23482 * 2.0));
                uint3 _23689 = uint3(int3(_23479));
                uint _23702 = (((_23689.x * 1597334677u) ^ (_23689.y * 3812015801u)) ^ (_23689.z * 2798796415u)) * 1597334677u;
                float _23709 = float((_23702 ^ (_23702 >> uint(16))) & 65535u);
                float _23710 = _23709 * 1.525902189314365386962890625e-05;
                uint3 _23717 = uint3(int3(_23479 + float3(1.0, 0.0, 0.0)));
                uint _23730 = (((_23717.x * 1597334677u) ^ (_23717.y * 3812015801u)) ^ (_23717.z * 2798796415u)) * 1597334677u;
                float _23738 = float((_23730 ^ (_23730 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23745 = uint3(int3(_23479 + float3(0.0, 1.0, 0.0)));
                uint _23758 = (((_23745.x * 1597334677u) ^ (_23745.y * 3812015801u)) ^ (_23745.z * 2798796415u)) * 1597334677u;
                float _23766 = float((_23758 ^ (_23758 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23773 = uint3(int3(_23479 + float3(1.0, 1.0, 0.0)));
                uint _23786 = (((_23773.x * 1597334677u) ^ (_23773.y * 3812015801u)) ^ (_23773.z * 2798796415u)) * 1597334677u;
                float _23794 = float((_23786 ^ (_23786 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23801 = uint3(int3(_23479 + float3(0.0, 0.0, 1.0)));
                uint _23814 = (((_23801.x * 1597334677u) ^ (_23801.y * 3812015801u)) ^ (_23801.z * 2798796415u)) * 1597334677u;
                float _23822 = float((_23814 ^ (_23814 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23829 = uint3(int3(_23479 + float3(1.0, 0.0, 1.0)));
                uint _23842 = (((_23829.x * 1597334677u) ^ (_23829.y * 3812015801u)) ^ (_23829.z * 2798796415u)) * 1597334677u;
                float _23850 = float((_23842 ^ (_23842 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23857 = uint3(int3(_23479 + float3(0.0, 1.0, 1.0)));
                uint _23870 = (((_23857.x * 1597334677u) ^ (_23857.y * 3812015801u)) ^ (_23857.z * 2798796415u)) * 1597334677u;
                float _23878 = float((_23870 ^ (_23870 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23885 = uint3(int3(_23479 + float3(1.0)));
                uint _23898 = (((_23885.x * 1597334677u) ^ (_23885.y * 3812015801u)) ^ (_23885.z * 2798796415u)) * 1597334677u;
                float _23522 = _23738 - _23710;
                float _23525 = _23766 - _23710;
                float _23528 = _23822 - _23710;
                float _23531 = _23710 - _23738;
                float _23535 = (_23531 - _23766) + _23794;
                float _23542 = ((_23710 - _23766) - _23822) + _23878;
                float _23549 = (_23531 - _23822) + _23850;
                float _23565 = (((((((_23709 * (-1.525902189314365386962890625e-05)) + _23738) + _23766) - _23794) + _23822) - _23850) - _23878) + (float((_23898 ^ (_23898 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23569 = _23490.x;
                float _23574 = _23490.y;
                float _23579 = _23490.z;
                float _23585 = _23535 * _23569;
                float _23593 = _23542 * _23574;
                float _23601 = _23549 * _23579;
                float _23612 = (_23565 * _23569) * _23574;
                float _23616 = ((((((_23710 + (_23522 * _23569)) + (_23525 * _23574)) + (_23528 * _23579)) + (_23585 * _23574)) + (_23593 * _23579)) + (_23601 * _23569)) + (_23612 * _23579);
                float _23373 = 1.0 - _23616;
                float3 _23385 = (_23368 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23939 = floor(_23385);
                float3 _23942 = _23385 - _23939;
                float3 _23950 = (_23942 * _23942) * (float3(3.0) - (_23942 * 2.0));
                uint3 _24149 = uint3(int3(_23939));
                uint _24162 = (((_24149.x * 1597334677u) ^ (_24149.y * 3812015801u)) ^ (_24149.z * 2798796415u)) * 1597334677u;
                float _24169 = float((_24162 ^ (_24162 >> uint(16))) & 65535u);
                float _24170 = _24169 * 1.525902189314365386962890625e-05;
                uint3 _24177 = uint3(int3(_23939 + float3(1.0, 0.0, 0.0)));
                uint _24190 = (((_24177.x * 1597334677u) ^ (_24177.y * 3812015801u)) ^ (_24177.z * 2798796415u)) * 1597334677u;
                float _24198 = float((_24190 ^ (_24190 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24205 = uint3(int3(_23939 + float3(0.0, 1.0, 0.0)));
                uint _24218 = (((_24205.x * 1597334677u) ^ (_24205.y * 3812015801u)) ^ (_24205.z * 2798796415u)) * 1597334677u;
                float _24226 = float((_24218 ^ (_24218 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24233 = uint3(int3(_23939 + float3(1.0, 1.0, 0.0)));
                uint _24246 = (((_24233.x * 1597334677u) ^ (_24233.y * 3812015801u)) ^ (_24233.z * 2798796415u)) * 1597334677u;
                float _24254 = float((_24246 ^ (_24246 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24261 = uint3(int3(_23939 + float3(0.0, 0.0, 1.0)));
                uint _24274 = (((_24261.x * 1597334677u) ^ (_24261.y * 3812015801u)) ^ (_24261.z * 2798796415u)) * 1597334677u;
                float _24282 = float((_24274 ^ (_24274 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24289 = uint3(int3(_23939 + float3(1.0, 0.0, 1.0)));
                uint _24302 = (((_24289.x * 1597334677u) ^ (_24289.y * 3812015801u)) ^ (_24289.z * 2798796415u)) * 1597334677u;
                float _24310 = float((_24302 ^ (_24302 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24317 = uint3(int3(_23939 + float3(0.0, 1.0, 1.0)));
                uint _24330 = (((_24317.x * 1597334677u) ^ (_24317.y * 3812015801u)) ^ (_24317.z * 2798796415u)) * 1597334677u;
                float _24338 = float((_24330 ^ (_24330 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24345 = uint3(int3(_23939 + float3(1.0)));
                uint _24358 = (((_24345.x * 1597334677u) ^ (_24345.y * 3812015801u)) ^ (_24345.z * 2798796415u)) * 1597334677u;
                float _23991 = _24170 - _24198;
                float _23995 = (_23991 - _24226) + _24254;
                float _24002 = ((_24170 - _24226) - _24282) + _24338;
                float _24009 = (_23991 - _24282) + _24310;
                float _24025 = (((((((_24169 * (-1.525902189314365386962890625e-05)) + _24198) + _24226) - _24254) + _24282) - _24310) - _24338) + (float((_24358 ^ (_24358 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24029 = _23950.x;
                float _24034 = _23950.y;
                float _24039 = _23950.z;
                float3 _23402 = ((float4(_23616, ((_23482 * 6.0) * (float3(1.0) - _23482)) * float3(((_23522 + (_23535 * _23574)) + _23601) + ((_23565 * _23574) * _23579), ((_23525 + (_23542 * _23579)) + _23585) + ((_23565 * _23579) * _23569), ((_23528 + (_23549 * _23569)) + _23593) + _23612)).yzw * (((4.0 * _23373) * _23373) * _23373)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43851, ((_23942 * 6.0) * (float3(1.0) - _23942)) * float3((((_24198 - _24170) + (_23995 * _24034)) + (_24009 * _24039)) + ((_24025 * _24034) * _24039), (((_24226 - _24170) + (_24002 * _24039)) + (_23995 * _24029)) + ((_24025 * _24039) * _24029), (((_24282 - _24170) + (_24009 * _24029)) + (_24002 * _24034)) + ((_24025 * _24029) * _24034))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _23357 * 2.900000095367431640625)))) * ((0.25 * _4495._m3.x) * _23360);
                float3 _23410 = dfdx(in.m_4252);
                float3 _23412 = dfdy(in.m_4252);
                float3 _23415 = cross(_23412, _40380);
                float _23421 = dot(_23410, _23415);
                float _23423 = abs(_23421);
                if (_23423 < 9.9999996826552253889678874634872e-21)
                {
                    _41240 = _40380;
                    break;
                }
                _41240 = fast::normalize((_40380 * _23423) - (((_23415 * dot(_23402, _23348)) + (cross(_40380, _23410) * dot(_23402, _23350))) * sign(_23421)));
                break;
            } while(false);
            float _22948 = fast::max(dot(_41240, _7121), 9.9999997473787516355514526367188e-05);
            float3 _22956 = mix(float3(0.0280000008642673492431640625), _41179, float3(_41239));
            float3 _22962 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4495._m0.w, float3(0.0), float3(1.0));
            bool _22965 = _4495._m0.w > 0.0;
            bool _22971;
            if (_22965)
            {
                _22971 = _4495._m1.x > 0.0;
            }
            else
            {
                _22971 = _22965;
            }
            bool _22978 = _22971 && (isunordered(_4495._m1.w, 0.5) || _4495._m1.w <= 0.5);
            float _41241;
            if (_22971)
            {
                _41241 = _4495._m1.y;
            }
            else
            {
                _41241 = 0.0;
            }
            bool _22988 = _41241 > 0.0;
            float _41242;
            if (_22978 || _22988)
            {
                _41242 = fast::clamp(length(fwidth(_7132)) / fast::max(length(fwidth(in.m_4252)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _41242 = 0.0;
            }
            float _23002 = fast::max(_41242, 2.0);
            spvUnsafeArray<float3, 2> _4748;
            spvUnsafeArray<float3, 2> _4755;
            spvUnsafeArray<float3, 2> _4761;
            spvUnsafeArray<float3, 2> _4768;
            if (_22978)
            {
                float3 _24379 = (_4495._m0.xyz * (_4495._m1.x * 0.5)) * _41242;
                for (int _41243 = 0; _41243 < 2; )
                {
                    float3 _24389 = _24379 * ((_41243 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _24392 = _24389 * 1.35562622547149658203125;
                    _4748[_41243] = cos(_24392);
                    _4755[_41243] = sin(_24392);
                    float3 _24402 = _24389 * 2.8569700717926025390625;
                    _4761[_41243] = cos(_24402);
                    _4768[_41243] = sin(_24402);
                    _41243++;
                    continue;
                }
            }
            float3 _41249;
            if (_22978)
            {
                _41249 = fast::normalize(mix(_41240, _7132, float3(_22962.x)));
            }
            else
            {
                _41249 = _41240;
            }
            float3 _41251;
            if (_22978)
            {
                _41251 = fast::normalize(mix(_41240, _7132, float3(_22962.y * 0.60000002384185791015625)));
            }
            else
            {
                _41251 = _41240;
            }
            float3 _41253;
            if (_22978)
            {
                _41253 = fast::normalize(mix(_41240, _7132, float3(_22962.z * 0.4000000059604644775390625)));
            }
            else
            {
                _41253 = _41240;
            }
            float _23055 = dot(_41251, _7114);
            float3 _23059 = float3(dot(_41249, _7114), _23055, dot(_41253, _7114));
            float3 _41256;
            if (_22978)
            {
                float3 _24424 = fast::clamp(_23059, float3(-1.0), float3(1.0));
                float3 _24431 = sqrt(fast::max(float3(1.0) - (_24424 * _24424), float3(0.0)));
                float3 _41255;
                _41255 = float3(0.0);
                for (int _41254 = 0; _41254 < 2; )
                {
                    _41255 += ((((fast::max(_24424, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24424 * _4748[_41254]) - (_24431 * _4755[_41254]), float3(0.0)) + fast::max((_24424 * _4748[_41254]) + (_24431 * _4755[_41254]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24424 * _4761[_41254]) - (_24431 * _4768[_41254]), float3(0.0)) + fast::max((_24424 * _4761[_41254]) + (_24431 * _4768[_41254]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41254 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _41254++;
                    continue;
                }
                _41256 = mix(fast::max(_23059, float3(0.0)), _41255, _22962);
            }
            else
            {
                _41256 = float3(fast::max(_23055, 0.0));
            }
            float3 _23076 = (_41256 * _7176) * _41222;
            float3 _41263;
            do
            {
                float _24545 = fast::clamp(dot(_41240, _7114), 0.0, 1.0);
                if (_24545 <= 0.0)
                {
                    _41263 = float3(0.0);
                    break;
                }
                float _24553 = fast::clamp(dot(_41240, _7126), 0.0, 1.0);
                float _24564 = fast::clamp(_41238 * _4495._m2.x, 0.04500000178813934326171875, 1.0);
                float _24567 = _24564 * _24564;
                float _24627 = _24567 * _24567;
                float _24630 = _24553 * _24553;
                float _24634 = (_24630 * (_24627 - 1.0)) + 1.0;
                float _24652 = _22948 * _22948;
                float _24654 = 1.0 - _24627;
                float _24663 = _24545 * _24545;
                float _24575 = (_24627 / ((3.1415927410125732421875 * _24634) * _24634)) * (0.5 / fast::max((_24545 * sqrt((_24652 * _24654) + _24627)) + (_22948 * sqrt((_24663 * _24654) + _24627)), 9.9999997473787516355514526367188e-06));
                float _41262;
                if (_4495._m2.w > 0.5)
                {
                    float _24584 = fast::clamp(_41238 * _4495._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24587 = _24584 * _24584;
                    float _24682 = _24587 * _24587;
                    float _24689 = (_24630 * (_24682 - 1.0)) + 1.0;
                    float _24709 = 1.0 - _24682;
                    _41262 = mix(_24575, (_24682 / ((3.1415927410125732421875 * _24689) * _24689)) * (0.5 / fast::max((_24545 * sqrt((_24652 * _24709) + _24682)) + (_22948 * sqrt((_24663 * _24709) + _24682)), 9.9999997473787516355514526367188e-06)), _4495._m2.z);
                }
                else
                {
                    _41262 = _24575;
                }
                _41263 = (_22956 + ((float3(1.0) - _22956) * powr(1.0 - fast::clamp(dot(_7121, _7126), 0.0, 1.0), 5.0))) * ((_41262 * 3.1415927410125732421875) * _24545);
                break;
            } while(false);
            float3 _23089 = (_41263 * _7176) * _41222;
            bool _23100;
            if (_22988)
            {
                _23100 = dot(_7132, _7114) < 0.100000001490116119384765625;
            }
            else
            {
                _23100 = _22988;
            }
            bool _23106;
            if (_23100)
            {
                _23106 = _458._m4.w > 0.0;
            }
            else
            {
                _23106 = _23100;
            }
            float3 _41563;
            if (_23106)
            {
                float3 _41344;
                if (_7137)
                {
                    float3 _41343;
                    do
                    {
                        int _24758 = int(_458._m21.x);
                        if ((_458._m5.w < 0.5) || (_24758 == 0))
                        {
                            float _24866 = (1200.0 / _23002) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _24873 = (-_24866) * _24866;
                            _41343 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24873 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24873 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24873 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24873 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24873 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24873 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24777 = dot(_458._m20.xyz, in.m_4252) + _458._m20.w;
                        int _41268;
                        _41268 = 0;
                        for (;;)
                        {
                            bool _24783 = _41268 < (_24758 - 1);
                            bool _24791;
                            if (_24783)
                            {
                                _24791 = _24777 > _458._m16[_41268];
                            }
                            else
                            {
                                _24791 = _24783;
                            }
                            if (_24791)
                            {
                                _41268++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24777 > _458._m16[_41268])
                        {
                            float _24911 = (1200.0 / _23002) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _24918 = (-_24911) * _24911;
                            _41343 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24918 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24918 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24918 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24918 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24918 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24918 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24963;
                        float3 _24815 = in.m_4252 - (_7132 * fast::max(_458._m18[_41268] * 2.0, 0.0040000001899898052215576171875));
                        float _41287;
                        do
                        {
                            _24963 = _458._m14[_41268];
                            float4 _24969 = _24963 * float4(_24815 + (_7114 * 0.0199999995529651641845703125), 1.0);
                            float _24972 = _24969.x;
                            bool _24973 = _24972 < 0.0;
                            bool _24980;
                            if (!_24973)
                            {
                                _24980 = _24972 > 1.0;
                            }
                            else
                            {
                                _24980 = _24973;
                            }
                            bool _24987;
                            if (!_24980)
                            {
                                _24987 = _24969.y < 0.0;
                            }
                            else
                            {
                                _24987 = _24980;
                            }
                            bool _24994;
                            if (!_24987)
                            {
                                _24994 = _24969.y > 1.0;
                            }
                            else
                            {
                                _24994 = _24987;
                            }
                            if (_24994)
                            {
                                _41287 = 1.0;
                                break;
                            }
                            float _25031;
                            float2 _25007 = float2(float(_41268 & 1), float(_41268 >> 1)) * _458._m23.xy;
                            float _25010 = fast::min(_24969.z, 1.0);
                            float _41270;
                            do
                            {
                                _25031 = _458._m25.z;
                                if (_25031 <= 0.0)
                                {
                                    _41270 = _458._m22.z;
                                    break;
                                }
                                _41270 = fast::max(_458._m25.w * (length(float3(_24963[0].x, _24963[1].x, _24963[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25081 = _25007 + (_24969.xy * _458._m23.xy);
                            float2 _25094 = _458._m22.xy * 0.5;
                            float4 _25107 = float4(_25007 + _25094, (_25007 + _458._m23.xy) - _25094);
                            float _41285;
                            do
                            {
                                int _25124 = int(_25031);
                                if (_25124 > 0)
                                {
                                    float2 _25158 = _458._m22.xy * _41270;
                                    float _25160 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _25168 = 1.0 / float(_25124);
                                    float _41283;
                                    float _41284;
                                    float2 _41286;
                                    _41286 = float2(cos(_25160), sin(_25160));
                                    _41284 = 0.0;
                                    _41283 = 0.0;
                                    for (int _41282 = 0; _41282 < _25124; )
                                    {
                                        float _25179 = (float(_41282) + 0.5) * _25168;
                                        float2 _25183 = _41286 * sqrt(_25179);
                                        float _25186 = 1.0 - (0.5 * _25179);
                                        _41286 = float2((_41286.x * (-0.7373688220977783203125)) - (_41286.y * 0.675490319728851318359375), (_41286.x * 0.675490319728851318359375) + (_41286.y * (-0.7373688220977783203125)));
                                        _41284 += _25186;
                                        _41283 += (_25186 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25081 + (_25183 * _25158), _25107.xy, _25107.zw), _25010).xy, _25010));
                                        _41282++;
                                        continue;
                                    }
                                    _41285 = _41283 / _41284;
                                    break;
                                }
                                float _41281;
                                do
                                {
                                    int _25272 = int(_458._m22.z);
                                    if (_25272 <= 0)
                                    {
                                        _41281 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25081, _25107.xy, _25107.zw), _25010).xy, _25010);
                                        break;
                                    }
                                    float2 _25295 = (_25081 / _458._m22.xy) + float2(0.5);
                                    float2 _25296 = floor(_25295);
                                    float2 _25301 = _25295 - _25296;
                                    float2 _25304 = _25296 - float2(0.5);
                                    bool _25308 = _25272 == 1;
                                    spvUnsafeArray<float2, 3> _25256;
                                    spvUnsafeArray<float2, 3> _25257;
                                    if (_25308)
                                    {
                                        float2 _25311 = _25301 * 2.0;
                                        _25256[0] = float2(3.0) - _25311;
                                        _25256[1] = float2(1.0) + _25311;
                                        _25257[0] = ((float2(2.0) - _25301) / _25256[0]) - float2(1.0);
                                        _25257[1] = (_25301 / _25256[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _25338 = _25301 * 3.0;
                                        _25256[0] = float2(4.0) - _25338;
                                        _25256[1] = float2(7.0);
                                        _25256[2] = float2(1.0) + _25338;
                                        _25257[0] = ((float2(3.0) - (_25301 * 2.0)) / _25256[0]) - float2(2.0);
                                        _25257[1] = (float2(3.0) + _25301) / _25256[1];
                                        _25257[2] = (_25301 / _25256[2]) + float2(2.0);
                                    }
                                    int _43882 = _25308 ? 2 : 3;
                                    int _41271;
                                    float _41274;
                                    _41274 = 0.0;
                                    _41271 = 0;
                                    float _41280;
                                    for (; _41271 < _43882; _41274 = _41280, _41271++)
                                    {
                                        _41280 = _41274;
                                        for (int _41277 = 0; _41277 < _43882; )
                                        {
                                            _41280 += ((_25256[_41277].x * _25256[_41271].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25304 + float2(_25257[_41277].x, _25257[_41271].y)), _25107.xy, _25107.zw), _25010).xy, _25010));
                                            _41277++;
                                            continue;
                                        }
                                    }
                                    _41281 = _41274 * (_25308 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41285 = _41281;
                                break;
                            } while(false);
                            _41287 = _41285;
                            break;
                        } while(false);
                        if (_41287 <= 0.0)
                        {
                            _41343 = float3(0.0);
                            break;
                        }
                        float3 _41289;
                        float3 _41290;
                        _41290 = float3(1.0);
                        _41289 = float3(0.0);
                        float3 _24849;
                        float3 _25476;
                        spvUnsafeArray<float2, 3> _25785;
                        spvUnsafeArray<float2, 3> _25786;
                        for (int _41288 = 0; _41288 < 4; _41290 = _25476, _41289 = _24849, _41288++)
                        {
                            float _25440 = (_4601[_41288] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _25447 = (-_25440) * _25440;
                            _25476 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25447 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25447 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25447 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25447 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25447 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25447 * 0.13495276868343353271484375));
                            float _41320;
                            do
                            {
                                float4 _25498 = _24963 * float4(_24815 + (_7114 * _4601[_41288]), 1.0);
                                float _25501 = _25498.x;
                                bool _25502 = _25501 < 0.0;
                                bool _25509;
                                if (!_25502)
                                {
                                    _25509 = _25501 > 1.0;
                                }
                                else
                                {
                                    _25509 = _25502;
                                }
                                bool _25516;
                                if (!_25509)
                                {
                                    _25516 = _25498.y < 0.0;
                                }
                                else
                                {
                                    _25516 = _25509;
                                }
                                bool _25523;
                                if (!_25516)
                                {
                                    _25523 = _25498.y > 1.0;
                                }
                                else
                                {
                                    _25523 = _25516;
                                }
                                if (_25523)
                                {
                                    _41320 = 1.0;
                                    break;
                                }
                                float _25560;
                                float2 _25536 = float2(float(_41268 & 1), float(_41268 >> 1)) * _458._m23.xy;
                                float _25539 = fast::min(_25498.z, 1.0);
                                float _41303;
                                do
                                {
                                    _25560 = _458._m25.z;
                                    if (_25560 <= 0.0)
                                    {
                                        _41303 = _458._m22.z;
                                        break;
                                    }
                                    _41303 = fast::max(_458._m25.w * (length(float3(_24963[0].x, _24963[1].x, _24963[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25610 = _25536 + (_25498.xy * _458._m23.xy);
                                float2 _25623 = _458._m22.xy * 0.5;
                                float4 _25636 = float4(_25536 + _25623, (_25536 + _458._m23.xy) - _25623);
                                float _41318;
                                do
                                {
                                    int _25653 = int(_25560);
                                    if (_25653 > 0)
                                    {
                                        float2 _25687 = _458._m22.xy * _41303;
                                        float _25689 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25697 = 1.0 / float(_25653);
                                        float _41316;
                                        float _41317;
                                        float2 _41319;
                                        _41319 = float2(cos(_25689), sin(_25689));
                                        _41317 = 0.0;
                                        _41316 = 0.0;
                                        for (int _41315 = 0; _41315 < _25653; )
                                        {
                                            float _25708 = (float(_41315) + 0.5) * _25697;
                                            float _25715 = 1.0 - (0.5 * _25708);
                                            float2 _25725 = fast::clamp(_25610 + ((_41319 * sqrt(_25708)) * _25687), _25636.xy, _25636.zw);
                                            _41319 = float2((_41319.x * (-0.7373688220977783203125)) - (_41319.y * 0.675490319728851318359375), (_41319.x * 0.675490319728851318359375) + (_41319.y * (-0.7373688220977783203125)));
                                            _41317 += _25715;
                                            _41316 += (_25715 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_25725, _25539).xy, _25539));
                                            _41315++;
                                            continue;
                                        }
                                        _41318 = _41316 / _41317;
                                        break;
                                    }
                                    float _41314;
                                    do
                                    {
                                        int _25801 = int(_458._m22.z);
                                        if (_25801 <= 0)
                                        {
                                            _41314 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25610, _25636.xy, _25636.zw), _25539).xy, _25539);
                                            break;
                                        }
                                        float2 _25824 = (_25610 / _458._m22.xy) + float2(0.5);
                                        float2 _25825 = floor(_25824);
                                        float2 _25830 = _25824 - _25825;
                                        float2 _25833 = _25825 - float2(0.5);
                                        bool _25837 = _25801 == 1;
                                        if (_25837)
                                        {
                                            float2 _25840 = _25830 * 2.0;
                                            _25785[0] = float2(3.0) - _25840;
                                            _25785[1] = float2(1.0) + _25840;
                                            _25786[0] = ((float2(2.0) - _25830) / _25785[0]) - float2(1.0);
                                            _25786[1] = (_25830 / _25785[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25867 = _25830 * 3.0;
                                            _25785[0] = float2(4.0) - _25867;
                                            _25785[1] = float2(7.0);
                                            _25785[2] = float2(1.0) + _25867;
                                            _25786[0] = ((float2(3.0) - (_25830 * 2.0)) / _25785[0]) - float2(2.0);
                                            _25786[1] = (float2(3.0) + _25830) / _25785[1];
                                            _25786[2] = (_25830 / _25785[2]) + float2(2.0);
                                        }
                                        int _43884 = _25837 ? 2 : 3;
                                        int _41304;
                                        float _41307;
                                        _41307 = 0.0;
                                        _41304 = 0;
                                        float _41313;
                                        for (; _41304 < _43884; _41307 = _41313, _41304++)
                                        {
                                            _41313 = _41307;
                                            for (int _41310 = 0; _41310 < _43884; )
                                            {
                                                _41313 += ((_25785[_41310].x * _25785[_41304].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25833 + float2(_25786[_41310].x, _25786[_41304].y)), _25636.xy, _25636.zw), _25539).xy, _25539));
                                                _41310++;
                                                continue;
                                            }
                                        }
                                        _41314 = _41307 * (_25837 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41318 = _41314;
                                    break;
                                } while(false);
                                _41320 = _41318;
                                break;
                            } while(false);
                            _24849 = _41289 + ((_41290 - _25476) * _41320);
                        }
                        _41343 = _41289;
                        break;
                    } while(false);
                    _41344 = _41343;
                }
                else
                {
                    float _25969 = (1200.0 / _23002) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                    float _25976 = (-_25969) * _25969;
                    _41344 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25976 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25976 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25976 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25976 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25976 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25976 * 0.13495276868343353271484375));
                }
                float _23123 = dot(_7132, _7114);
                _41563 = _23076 + ((_41344 * _7176) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23123) * fast::clamp(0.300000011920928955078125 - _23123, 0.0, 1.0)) * _41241) * 2.0));
            }
            else
            {
                _41563 = _23076;
            }
            float3 _41562;
            float3 _41597;
            if (_458._m13.w > 0.5)
            {
                float2 _26041 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _26069 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4252) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _26041.y) * _458._m13.x) + _26041.x);
                uint _26071 = _26069 >> uint(2);
                uint _26073 = _26069 & 3u;
                uint _26077 = _4380._m0[_26071][_26073] & 65535u;
                uint _26079 = _4380._m0[_26071][_26073] >> uint(16);
                float3 _41564;
                float3 _41628;
                _41628 = _23089;
                _41564 = _41563;
                float3 _23209;
                spvUnsafeArray<float2, 3> _26643;
                spvUnsafeArray<float2, 3> _26644;
                spvUnsafeArray<float2, 3> _27006;
                spvUnsafeArray<float2, 3> _27007;
                spvUnsafeArray<float2, 3> _28110;
                spvUnsafeArray<float2, 3> _28111;
                spvUnsafeArray<float2, 3> _28473;
                spvUnsafeArray<float2, 3> _28474;
                spvUnsafeArray<float2, 3> _29173;
                spvUnsafeArray<float2, 3> _29174;
                spvUnsafeArray<float2, 3> _29536;
                spvUnsafeArray<float2, 3> _29537;
                float3 _43548;
                for (uint _41376 = _26077; _41376 < (_26077 + _26079); _41628 = _23209, _41564 = _43548, _41376++)
                {
                    uint _26085 = _41376 / 3u;
                    uint _26098 = (_4401._m0[_26085 >> uint(2)][_26085 & 3u] >> ((_41376 - (_26085 * 3u)) * 10u)) & 1023u;
                    float3 _26115 = _4245._m0[_26098].xyz - in.m_4252;
                    float _26118 = dot(_26115, _26115);
                    float _26122 = _26118 * _4245._m0[_26098].w;
                    float _26127 = fast::clamp(1.0 - (_26122 * _26122), 0.0, 1.0);
                    float3 _26132 = _26115 * rsqrt(fast::max(_26118, 9.9999999392252902907785028219223e-09));
                    float _26150 = fast::clamp((dot(-_26132, _4287._m0[_26098].xyz) * _4279._m0[_26098].w) + _4287._m0[_26098].w, 0.0, 1.0);
                    float3 _26163 = _4279._m0[_26098].xyz * ((((_26127 * _26127) * _26150) * _26150) / fast::max(_26118, 9.9999997473787516355514526367188e-05));
                    float _41692;
                    if (_7137)
                    {
                        float _41691;
                        do
                        {
                            uint _26201 = uint(_458._m21.z);
                            if (_26098 < _26201)
                            {
                                float _26223 = _458._m26[_26098].z * fast::max((_458._m15[_26098] * float4(in.m_4252, 1.0)).w, 0.0);
                                float4 _26247 = _458._m15[_26098] * float4((in.m_4252 + (_7132 * (_26223 * _458._m25.x))) + (_26132 * (_26223 * _458._m25.y)), 1.0);
                                float _26249 = _26247.w;
                                if (_26249 <= 0.0)
                                {
                                    _41691 = 1.0;
                                    break;
                                }
                                float3 _26258 = _26247.xyz / float3(_26249);
                                float _26260 = _26258.x;
                                bool _26261 = _26260 < 0.0;
                                bool _26268;
                                if (!_26261)
                                {
                                    _26268 = _26260 > 1.0;
                                }
                                else
                                {
                                    _26268 = _26261;
                                }
                                bool _26275;
                                if (!_26268)
                                {
                                    _26275 = _26258.y < 0.0;
                                }
                                else
                                {
                                    _26275 = _26268;
                                }
                                bool _26282;
                                if (!_26275)
                                {
                                    _26282 = _26258.y > 1.0;
                                }
                                else
                                {
                                    _26282 = _26275;
                                }
                                bool _26289;
                                if (!_26282)
                                {
                                    _26289 = _26258.z > 1.0;
                                }
                                else
                                {
                                    _26289 = _26282;
                                }
                                if (_26289)
                                {
                                    _41691 = 1.0;
                                    break;
                                }
                                float _26295 = _26258.z;
                                float2 _26468 = _458._m26[_26098].xy + (_26258.xy * _458._m23.zw);
                                float2 _26481 = _458._m22.xy * 0.5;
                                float4 _26494 = float4(_458._m26[_26098].xy + _26481, (_458._m26[_26098].xy + _458._m23.zw) - _26481);
                                float _41689;
                                do
                                {
                                    int _26511 = int(_458._m25.z);
                                    if (_26511 > 0)
                                    {
                                        float2 _26545 = _458._m22.xy * _458._m25.w;
                                        float _26547 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26555 = 1.0 / float(_26511);
                                        float _41687;
                                        float _41688;
                                        float2 _41690;
                                        _41690 = float2(cos(_26547), sin(_26547));
                                        _41688 = 0.0;
                                        _41687 = 0.0;
                                        for (int _41686 = 0; _41686 < _26511; )
                                        {
                                            float _26566 = (float(_41686) + 0.5) * _26555;
                                            float2 _26570 = _41690 * sqrt(_26566);
                                            float _26573 = 1.0 - (0.5 * _26566);
                                            _41690 = float2((_41690.x * (-0.7373688220977783203125)) - (_41690.y * 0.675490319728851318359375), (_41690.x * 0.675490319728851318359375) + (_41690.y * (-0.7373688220977783203125)));
                                            _41688 += _26573;
                                            _41687 += (_26573 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26468 + (_26570 * _26545), _26494.xy, _26494.zw), _26295).xy, _26295));
                                            _41686++;
                                            continue;
                                        }
                                        _41689 = _41687 / _41688;
                                        break;
                                    }
                                    float _41685;
                                    do
                                    {
                                        int _26659 = int(_458._m22.z);
                                        if (_26659 <= 0)
                                        {
                                            float2 _26669 = fast::clamp(_26468, _26494.xy, _26494.zw);
                                            _41685 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_26669, _26295).xy, _26295);
                                            break;
                                        }
                                        float2 _26682 = (_26468 / _458._m22.xy) + float2(0.5);
                                        float2 _26683 = floor(_26682);
                                        float2 _26688 = _26682 - _26683;
                                        float2 _26691 = _26683 - float2(0.5);
                                        bool _26695 = _26659 == 1;
                                        if (_26695)
                                        {
                                            float2 _26698 = _26688 * 2.0;
                                            _26643[0] = float2(3.0) - _26698;
                                            _26643[1] = float2(1.0) + _26698;
                                            _26644[0] = ((float2(2.0) - _26688) / _26643[0]) - float2(1.0);
                                            _26644[1] = (_26688 / _26643[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26725 = _26688 * 3.0;
                                            _26643[0] = float2(4.0) - _26725;
                                            _26643[1] = float2(7.0);
                                            _26643[2] = float2(1.0) + _26725;
                                            _26644[0] = ((float2(3.0) - (_26688 * 2.0)) / _26643[0]) - float2(2.0);
                                            _26644[1] = (float2(3.0) + _26688) / _26643[1];
                                            _26644[2] = (_26688 / _26643[2]) + float2(2.0);
                                        }
                                        int _43886 = _26695 ? 2 : 3;
                                        int _41675;
                                        float _41678;
                                        _41678 = 0.0;
                                        _41675 = 0;
                                        float _41684;
                                        for (; _41675 < _43886; _41678 = _41684, _41675++)
                                        {
                                            _41684 = _41678;
                                            for (int _41681 = 0; _41681 < _43886; )
                                            {
                                                _41684 += ((_26643[_41681].x * _26643[_41675].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_26691 + float2(_26644[_41681].x, _26644[_41675].y)), _26494.xy, _26494.zw), _26295).xy, _26295));
                                                _41681++;
                                                continue;
                                            }
                                        }
                                        _41685 = _41678 * (_26695 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41689 = _41685;
                                    break;
                                } while(false);
                                _41691 = _41689;
                                break;
                            }
                            uint _26307 = _26098 - _26201;
                            if (_26307 >= uint(_458._m21.w))
                            {
                                _41691 = 1.0;
                                break;
                            }
                            float _26328 = _458._m27[_26307].w * length(in.m_4252 - _458._m27[_26307].xyz);
                            float3 _26346 = ((in.m_4252 + (_7132 * (_26328 * _458._m25.x))) + (_26132 * (_26328 * _458._m25.y))) - _458._m27[_26307].xyz;
                            float3 _26348 = abs(_26346);
                            float _26350 = _26348.x;
                            float _26352 = _26348.y;
                            bool _26353 = _26350 >= _26352;
                            bool _26361;
                            if (_26353)
                            {
                                _26361 = _26350 >= _26348.z;
                            }
                            else
                            {
                                _26361 = _26353;
                            }
                            float _41655;
                            int _41657;
                            if (_26361)
                            {
                                _41657 = (_26346.x > 0.0) ? 0 : 1;
                                _41655 = _26350;
                            }
                            else
                            {
                                float _26373 = _26348.z;
                                bool _26374 = _26352 >= _26373;
                                int _41658;
                                if (_26374)
                                {
                                    _41658 = (_26346.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41658 = (_26346.z > 0.0) ? 4 : 5;
                                }
                                _41657 = _41658;
                                _41655 = _26374 ? _26352 : _26373;
                            }
                            if (_41655 <= 0.0)
                            {
                                _41691 = 1.0;
                                break;
                            }
                            float2 _26411 = float2(dot(_26346, _1449[_41657]), dot(_26346, _1458[_41657])) / float2(_41655 * _458._m24.z);
                            float _26418 = _458._m28[_26307].z + (_458._m28[_26307].w / _41655);
                            if (_26418 > 1.0)
                            {
                                _41691 = 1.0;
                                break;
                            }
                            float2 _26436 = _458._m28[_26307].xy + (float2(float(spvSMod(_41657, 3)), float(_41657 / 3)) * _458._m24.xy);
                            float2 _26831 = _26436 + (float2(0.5 + (0.5 * _26411.x), 0.5 - (0.5 * _26411.y)) * _458._m24.xy);
                            float2 _26844 = _458._m22.xy * 0.5;
                            float4 _26857 = float4(_26436 + _26844, (_26436 + _458._m24.xy) - _26844);
                            float _41673;
                            do
                            {
                                int _26874 = int(_458._m25.z);
                                if (_26874 > 0)
                                {
                                    float2 _26908 = _458._m22.xy * _458._m25.w;
                                    float _26910 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26918 = 1.0 / float(_26874);
                                    float _41671;
                                    float _41672;
                                    float2 _41674;
                                    _41674 = float2(cos(_26910), sin(_26910));
                                    _41672 = 0.0;
                                    _41671 = 0.0;
                                    for (int _41670 = 0; _41670 < _26874; )
                                    {
                                        float _26929 = (float(_41670) + 0.5) * _26918;
                                        float2 _26933 = _41674 * sqrt(_26929);
                                        float _26936 = 1.0 - (0.5 * _26929);
                                        _41674 = float2((_41674.x * (-0.7373688220977783203125)) - (_41674.y * 0.675490319728851318359375), (_41674.x * 0.675490319728851318359375) + (_41674.y * (-0.7373688220977783203125)));
                                        _41672 += _26936;
                                        _41671 += (_26936 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26831 + (_26933 * _26908), _26857.xy, _26857.zw), _26418).xy, _26418));
                                        _41670++;
                                        continue;
                                    }
                                    _41673 = _41671 / _41672;
                                    break;
                                }
                                float _41669;
                                do
                                {
                                    int _27022 = int(_458._m22.z);
                                    if (_27022 <= 0)
                                    {
                                        _41669 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26831, _26857.xy, _26857.zw), _26418).xy, _26418);
                                        break;
                                    }
                                    float2 _27045 = (_26831 / _458._m22.xy) + float2(0.5);
                                    float2 _27046 = floor(_27045);
                                    float2 _27051 = _27045 - _27046;
                                    float2 _27054 = _27046 - float2(0.5);
                                    bool _27058 = _27022 == 1;
                                    if (_27058)
                                    {
                                        float2 _27061 = _27051 * 2.0;
                                        _27006[0] = float2(3.0) - _27061;
                                        _27006[1] = float2(1.0) + _27061;
                                        _27007[0] = ((float2(2.0) - _27051) / _27006[0]) - float2(1.0);
                                        _27007[1] = (_27051 / _27006[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27088 = _27051 * 3.0;
                                        _27006[0] = float2(4.0) - _27088;
                                        _27006[1] = float2(7.0);
                                        _27006[2] = float2(1.0) + _27088;
                                        _27007[0] = ((float2(3.0) - (_27051 * 2.0)) / _27006[0]) - float2(2.0);
                                        _27007[1] = (float2(3.0) + _27051) / _27006[1];
                                        _27007[2] = (_27051 / _27006[2]) + float2(2.0);
                                    }
                                    int _43889 = _27058 ? 2 : 3;
                                    int _41659;
                                    float _41662;
                                    _41662 = 0.0;
                                    _41659 = 0;
                                    float _41668;
                                    for (; _41659 < _43889; _41662 = _41668, _41659++)
                                    {
                                        _41668 = _41662;
                                        for (int _41665 = 0; _41665 < _43889; )
                                        {
                                            _41668 += ((_27006[_41665].x * _27006[_41659].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_27054 + float2(_27007[_41665].x, _27007[_41659].y)), _26857.xy, _26857.zw), _26418).xy, _26418));
                                            _41665++;
                                            continue;
                                        }
                                    }
                                    _41669 = _41662 * (_27058 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41673 = _41669;
                                break;
                            } while(false);
                            _41691 = _41673;
                            break;
                        } while(false);
                        _41692 = _41691;
                    }
                    else
                    {
                        _41692 = 1.0;
                    }
                    float _23173 = dot(_41251, _26132);
                    float3 _23177 = float3(dot(_41249, _26132), _23173, dot(_41253, _26132));
                    float3 _41695;
                    if (_22978)
                    {
                        float3 _27192 = fast::clamp(_23177, float3(-1.0), float3(1.0));
                        float3 _27199 = sqrt(fast::max(float3(1.0) - (_27192 * _27192), float3(0.0)));
                        float3 _41694;
                        _41694 = float3(0.0);
                        for (int _41693 = 0; _41693 < 2; )
                        {
                            _41694 += ((((fast::max(_27192, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_27192 * _4748[_41693]) - (_27199 * _4755[_41693]), float3(0.0)) + fast::max((_27192 * _4748[_41693]) + (_27199 * _4755[_41693]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_27192 * _4761[_41693]) - (_27199 * _4768[_41693]), float3(0.0)) + fast::max((_27192 * _4761[_41693]) + (_27199 * _4768[_41693]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41693 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41693++;
                            continue;
                        }
                        _41695 = mix(fast::max(_23177, float3(0.0)), _41694, _22962);
                    }
                    else
                    {
                        _41695 = float3(fast::max(_23173, 0.0));
                    }
                    float3 _23196 = _41564 + ((_41695 * _26163) * _41692);
                    float3 _41743;
                    do
                    {
                        float3 _27309 = fast::normalize(_26132 + _7121);
                        float _27313 = fast::clamp(dot(_41240, _26132), 0.0, 1.0);
                        if (_27313 <= 0.0)
                        {
                            _41743 = float3(0.0);
                            break;
                        }
                        float _27321 = fast::clamp(dot(_41240, _27309), 0.0, 1.0);
                        float _27332 = fast::clamp(_41238 * _4495._m2.x, 0.04500000178813934326171875, 1.0);
                        float _27335 = _27332 * _27332;
                        float _27395 = _27335 * _27335;
                        float _27398 = _27321 * _27321;
                        float _27402 = (_27398 * (_27395 - 1.0)) + 1.0;
                        float _27420 = _22948 * _22948;
                        float _27422 = 1.0 - _27395;
                        float _27431 = _27313 * _27313;
                        float _27343 = (_27395 / ((3.1415927410125732421875 * _27402) * _27402)) * (0.5 / fast::max((_27313 * sqrt((_27420 * _27422) + _27395)) + (_22948 * sqrt((_27431 * _27422) + _27395)), 9.9999997473787516355514526367188e-06));
                        float _41742;
                        if (_4495._m2.w > 0.5)
                        {
                            float _27352 = fast::clamp(_41238 * _4495._m2.y, 0.04500000178813934326171875, 1.0);
                            float _27355 = _27352 * _27352;
                            float _27450 = _27355 * _27355;
                            float _27457 = (_27398 * (_27450 - 1.0)) + 1.0;
                            float _27477 = 1.0 - _27450;
                            _41742 = mix(_27343, (_27450 / ((3.1415927410125732421875 * _27457) * _27457)) * (0.5 / fast::max((_27313 * sqrt((_27420 * _27477) + _27450)) + (_22948 * sqrt((_27431 * _27477) + _27450)), 9.9999997473787516355514526367188e-06)), _4495._m2.z);
                        }
                        else
                        {
                            _41742 = _27343;
                        }
                        _41743 = (_22956 + ((float3(1.0) - _22956) * powr(1.0 - fast::clamp(dot(_7121, _27309), 0.0, 1.0), 5.0))) * ((_41742 * 3.1415927410125732421875) * _27313);
                        break;
                    } while(false);
                    _23209 = _41628 + ((_41743 * _26163) * _41692);
                    bool _23218;
                    if (_22988)
                    {
                        _23218 = dot(_7132, _26132) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _23218 = _22988;
                    }
                    if (_23218)
                    {
                        float3 _41887;
                        if (_7137)
                        {
                            float3 _41886;
                            do
                            {
                                if (_26098 >= uint(_458._m21.z + _458._m21.w))
                                {
                                    float _27594 = (1200.0 / _23002) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                                    float _27601 = (-_27594) * _27594;
                                    _41886 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27601 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27601 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27601 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27601 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27601 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27601 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27668;
                                bool _27671;
                                float3 _27539 = in.m_4252 - (_7132 * 0.0040000001899898052215576171875);
                                float3 _27543 = _27539 + (_26132 * 0.0199999995529651641845703125);
                                float _41805;
                                do
                                {
                                    _27668 = uint(_458._m21.z);
                                    _27671 = _26098 < _27668;
                                    if (_27671)
                                    {
                                        float _27690 = _458._m26[_26098].z * fast::max((_458._m15[_26098] * float4(_27543, 1.0)).w, 0.0);
                                        float4 _27714 = _458._m15[_26098] * float4((_27543 + (_7132 * (_27690 * _458._m25.x))) + (_26132 * (_27690 * _458._m25.y)), 1.0);
                                        float _27716 = _27714.w;
                                        if (_27716 <= 0.0)
                                        {
                                            _41805 = 1.0;
                                            break;
                                        }
                                        float3 _27725 = _27714.xyz / float3(_27716);
                                        float _27727 = _27725.x;
                                        bool _27728 = _27727 < 0.0;
                                        bool _27735;
                                        if (!_27728)
                                        {
                                            _27735 = _27727 > 1.0;
                                        }
                                        else
                                        {
                                            _27735 = _27728;
                                        }
                                        bool _27742;
                                        if (!_27735)
                                        {
                                            _27742 = _27725.y < 0.0;
                                        }
                                        else
                                        {
                                            _27742 = _27735;
                                        }
                                        bool _27749;
                                        if (!_27742)
                                        {
                                            _27749 = _27725.y > 1.0;
                                        }
                                        else
                                        {
                                            _27749 = _27742;
                                        }
                                        bool _27756;
                                        if (!_27749)
                                        {
                                            _27756 = _27725.z > 1.0;
                                        }
                                        else
                                        {
                                            _27756 = _27749;
                                        }
                                        if (_27756)
                                        {
                                            _41805 = 1.0;
                                            break;
                                        }
                                        float _27762 = _27725.z;
                                        float2 _27935 = _458._m26[_26098].xy + (_27725.xy * _458._m23.zw);
                                        float2 _27948 = _458._m22.xy * 0.5;
                                        float4 _27961 = float4(_458._m26[_26098].xy + _27948, (_458._m26[_26098].xy + _458._m23.zw) - _27948);
                                        float _41803;
                                        do
                                        {
                                            int _27978 = int(_458._m25.z);
                                            if (_27978 > 0)
                                            {
                                                float2 _28012 = _458._m22.xy * _458._m25.w;
                                                float _28014 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28022 = 1.0 / float(_27978);
                                                float _41801;
                                                float _41802;
                                                float2 _41804;
                                                _41804 = float2(cos(_28014), sin(_28014));
                                                _41802 = 0.0;
                                                _41801 = 0.0;
                                                for (int _41800 = 0; _41800 < _27978; )
                                                {
                                                    float _28033 = (float(_41800) + 0.5) * _28022;
                                                    float2 _28037 = _41804 * sqrt(_28033);
                                                    float _28040 = 1.0 - (0.5 * _28033);
                                                    _41804 = float2((_41804.x * (-0.7373688220977783203125)) - (_41804.y * 0.675490319728851318359375), (_41804.x * 0.675490319728851318359375) + (_41804.y * (-0.7373688220977783203125)));
                                                    _41802 += _28040;
                                                    _41801 += (_28040 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27935 + (_28037 * _28012), _27961.xy, _27961.zw), _27762).xy, _27762));
                                                    _41800++;
                                                    continue;
                                                }
                                                _41803 = _41801 / _41802;
                                                break;
                                            }
                                            float _41799;
                                            do
                                            {
                                                int _28126 = int(_458._m22.z);
                                                if (_28126 <= 0)
                                                {
                                                    _41799 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27935, _27961.xy, _27961.zw), _27762).xy, _27762);
                                                    break;
                                                }
                                                float2 _28149 = (_27935 / _458._m22.xy) + float2(0.5);
                                                float2 _28150 = floor(_28149);
                                                float2 _28155 = _28149 - _28150;
                                                float2 _28158 = _28150 - float2(0.5);
                                                bool _28162 = _28126 == 1;
                                                if (_28162)
                                                {
                                                    float2 _28165 = _28155 * 2.0;
                                                    _28110[0] = float2(3.0) - _28165;
                                                    _28110[1] = float2(1.0) + _28165;
                                                    _28111[0] = ((float2(2.0) - _28155) / _28110[0]) - float2(1.0);
                                                    _28111[1] = (_28155 / _28110[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _28192 = _28155 * 3.0;
                                                    _28110[0] = float2(4.0) - _28192;
                                                    _28110[1] = float2(7.0);
                                                    _28110[2] = float2(1.0) + _28192;
                                                    _28111[0] = ((float2(3.0) - (_28155 * 2.0)) / _28110[0]) - float2(2.0);
                                                    _28111[1] = (float2(3.0) + _28155) / _28110[1];
                                                    _28111[2] = (_28155 / _28110[2]) + float2(2.0);
                                                }
                                                int _43891 = _28162 ? 2 : 3;
                                                int _41789;
                                                float _41792;
                                                _41792 = 0.0;
                                                _41789 = 0;
                                                float _41798;
                                                for (; _41789 < _43891; _41792 = _41798, _41789++)
                                                {
                                                    _41798 = _41792;
                                                    for (int _41795 = 0; _41795 < _43891; )
                                                    {
                                                        _41798 += ((_28110[_41795].x * _28110[_41789].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28158 + float2(_28111[_41795].x, _28111[_41789].y)), _27961.xy, _27961.zw), _27762).xy, _27762));
                                                        _41795++;
                                                        continue;
                                                    }
                                                }
                                                _41799 = _41792 * (_28162 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41803 = _41799;
                                            break;
                                        } while(false);
                                        _41805 = _41803;
                                        break;
                                    }
                                    uint _27774 = _26098 - _27668;
                                    if (_27774 >= uint(_458._m21.w))
                                    {
                                        _41805 = 1.0;
                                        break;
                                    }
                                    float _27795 = _458._m27[_27774].w * length(_27543 - _458._m27[_27774].xyz);
                                    float3 _27813 = ((_27543 + (_7132 * (_27795 * _458._m25.x))) + (_26132 * (_27795 * _458._m25.y))) - _458._m27[_27774].xyz;
                                    float3 _27815 = abs(_27813);
                                    float _27817 = _27815.x;
                                    float _27819 = _27815.y;
                                    bool _27820 = _27817 >= _27819;
                                    bool _27828;
                                    if (_27820)
                                    {
                                        _27828 = _27817 >= _27815.z;
                                    }
                                    else
                                    {
                                        _27828 = _27820;
                                    }
                                    float _41769;
                                    int _41771;
                                    if (_27828)
                                    {
                                        _41771 = (_27813.x > 0.0) ? 0 : 1;
                                        _41769 = _27817;
                                    }
                                    else
                                    {
                                        float _27840 = _27815.z;
                                        bool _27841 = _27819 >= _27840;
                                        int _41772;
                                        if (_27841)
                                        {
                                            _41772 = (_27813.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41772 = (_27813.z > 0.0) ? 4 : 5;
                                        }
                                        _41771 = _41772;
                                        _41769 = _27841 ? _27819 : _27840;
                                    }
                                    if (_41769 <= 0.0)
                                    {
                                        _41805 = 1.0;
                                        break;
                                    }
                                    float2 _27878 = float2(dot(_27813, _1449[_41771]), dot(_27813, _1458[_41771])) / float2(_41769 * _458._m24.z);
                                    float _27885 = _458._m28[_27774].z + (_458._m28[_27774].w / _41769);
                                    if (_27885 > 1.0)
                                    {
                                        _41805 = 1.0;
                                        break;
                                    }
                                    float2 _27903 = _458._m28[_27774].xy + (float2(float(spvSMod(_41771, 3)), float(_41771 / 3)) * _458._m24.xy);
                                    float2 _28298 = _27903 + (float2(0.5 + (0.5 * _27878.x), 0.5 - (0.5 * _27878.y)) * _458._m24.xy);
                                    float2 _28311 = _458._m22.xy * 0.5;
                                    float4 _28324 = float4(_27903 + _28311, (_27903 + _458._m24.xy) - _28311);
                                    float _41787;
                                    do
                                    {
                                        int _28341 = int(_458._m25.z);
                                        if (_28341 > 0)
                                        {
                                            float2 _28375 = _458._m22.xy * _458._m25.w;
                                            float _28377 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _28385 = 1.0 / float(_28341);
                                            float _41785;
                                            float _41786;
                                            float2 _41788;
                                            _41788 = float2(cos(_28377), sin(_28377));
                                            _41786 = 0.0;
                                            _41785 = 0.0;
                                            for (int _41784 = 0; _41784 < _28341; )
                                            {
                                                float _28396 = (float(_41784) + 0.5) * _28385;
                                                float2 _28400 = _41788 * sqrt(_28396);
                                                float _28403 = 1.0 - (0.5 * _28396);
                                                _41788 = float2((_41788.x * (-0.7373688220977783203125)) - (_41788.y * 0.675490319728851318359375), (_41788.x * 0.675490319728851318359375) + (_41788.y * (-0.7373688220977783203125)));
                                                _41786 += _28403;
                                                _41785 += (_28403 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28298 + (_28400 * _28375), _28324.xy, _28324.zw), _27885).xy, _27885));
                                                _41784++;
                                                continue;
                                            }
                                            _41787 = _41785 / _41786;
                                            break;
                                        }
                                        float _41783;
                                        do
                                        {
                                            int _28489 = int(_458._m22.z);
                                            if (_28489 <= 0)
                                            {
                                                _41783 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28298, _28324.xy, _28324.zw), _27885).xy, _27885);
                                                break;
                                            }
                                            float2 _28512 = (_28298 / _458._m22.xy) + float2(0.5);
                                            float2 _28513 = floor(_28512);
                                            float2 _28518 = _28512 - _28513;
                                            float2 _28521 = _28513 - float2(0.5);
                                            bool _28525 = _28489 == 1;
                                            if (_28525)
                                            {
                                                float2 _28528 = _28518 * 2.0;
                                                _28473[0] = float2(3.0) - _28528;
                                                _28473[1] = float2(1.0) + _28528;
                                                _28474[0] = ((float2(2.0) - _28518) / _28473[0]) - float2(1.0);
                                                _28474[1] = (_28518 / _28473[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28555 = _28518 * 3.0;
                                                _28473[0] = float2(4.0) - _28555;
                                                _28473[1] = float2(7.0);
                                                _28473[2] = float2(1.0) + _28555;
                                                _28474[0] = ((float2(3.0) - (_28518 * 2.0)) / _28473[0]) - float2(2.0);
                                                _28474[1] = (float2(3.0) + _28518) / _28473[1];
                                                _28474[2] = (_28518 / _28473[2]) + float2(2.0);
                                            }
                                            int _43894 = _28525 ? 2 : 3;
                                            int _41773;
                                            float _41776;
                                            _41776 = 0.0;
                                            _41773 = 0;
                                            float _41782;
                                            for (; _41773 < _43894; _41776 = _41782, _41773++)
                                            {
                                                _41782 = _41776;
                                                for (int _41779 = 0; _41779 < _43894; )
                                                {
                                                    _41782 += ((_28473[_41779].x * _28473[_41773].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28521 + float2(_28474[_41779].x, _28474[_41773].y)), _28324.xy, _28324.zw), _27885).xy, _27885));
                                                    _41779++;
                                                    continue;
                                                }
                                            }
                                            _41783 = _41776 * (_28525 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41787 = _41783;
                                        break;
                                    } while(false);
                                    _41805 = _41787;
                                    break;
                                } while(false);
                                if (_41805 <= 0.0)
                                {
                                    _41886 = float3(0.0);
                                    break;
                                }
                                float3 _41807;
                                float3 _41808;
                                _41808 = float3(1.0);
                                _41807 = float3(0.0);
                                float3 _27577;
                                float3 _28693;
                                for (int _41806 = 0; _41806 < 4; _41808 = _28693, _41807 = _27577, _41806++)
                                {
                                    float _28657 = (_4601[_41806] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                                    float _28664 = (-_28657) * _28657;
                                    _28693 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28664 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28664 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28664 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28664 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28664 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28664 * 0.13495276868343353271484375));
                                    float3 _27570 = _27539 + (_26132 * _4601[_41806]);
                                    float _41845;
                                    do
                                    {
                                        if (_27671)
                                        {
                                            float _28753 = _458._m26[_26098].z * fast::max((_458._m15[_26098] * float4(_27570, 1.0)).w, 0.0);
                                            float4 _28777 = _458._m15[_26098] * float4((_27570 + (_7132 * (_28753 * _458._m25.x))) + (_26132 * (_28753 * _458._m25.y)), 1.0);
                                            float _28779 = _28777.w;
                                            if (_28779 <= 0.0)
                                            {
                                                _41845 = 1.0;
                                                break;
                                            }
                                            float3 _28788 = _28777.xyz / float3(_28779);
                                            float _28790 = _28788.x;
                                            bool _28791 = _28790 < 0.0;
                                            bool _28798;
                                            if (!_28791)
                                            {
                                                _28798 = _28790 > 1.0;
                                            }
                                            else
                                            {
                                                _28798 = _28791;
                                            }
                                            bool _28805;
                                            if (!_28798)
                                            {
                                                _28805 = _28788.y < 0.0;
                                            }
                                            else
                                            {
                                                _28805 = _28798;
                                            }
                                            bool _28812;
                                            if (!_28805)
                                            {
                                                _28812 = _28788.y > 1.0;
                                            }
                                            else
                                            {
                                                _28812 = _28805;
                                            }
                                            bool _28819;
                                            if (!_28812)
                                            {
                                                _28819 = _28788.z > 1.0;
                                            }
                                            else
                                            {
                                                _28819 = _28812;
                                            }
                                            if (_28819)
                                            {
                                                _41845 = 1.0;
                                                break;
                                            }
                                            float _28825 = _28788.z;
                                            float2 _28998 = _458._m26[_26098].xy + (_28788.xy * _458._m23.zw);
                                            float2 _29011 = _458._m22.xy * 0.5;
                                            float4 _29024 = float4(_458._m26[_26098].xy + _29011, (_458._m26[_26098].xy + _458._m23.zw) - _29011);
                                            float _41843;
                                            do
                                            {
                                                int _29041 = int(_458._m25.z);
                                                if (_29041 > 0)
                                                {
                                                    float2 _29075 = _458._m22.xy * _458._m25.w;
                                                    float _29077 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29085 = 1.0 / float(_29041);
                                                    float _41841;
                                                    float _41842;
                                                    float2 _41844;
                                                    _41844 = float2(cos(_29077), sin(_29077));
                                                    _41842 = 0.0;
                                                    _41841 = 0.0;
                                                    for (int _41840 = 0; _41840 < _29041; )
                                                    {
                                                        float _29096 = (float(_41840) + 0.5) * _29085;
                                                        float2 _29100 = _41844 * sqrt(_29096);
                                                        float _29103 = 1.0 - (0.5 * _29096);
                                                        _41844 = float2((_41844.x * (-0.7373688220977783203125)) - (_41844.y * 0.675490319728851318359375), (_41844.x * 0.675490319728851318359375) + (_41844.y * (-0.7373688220977783203125)));
                                                        _41842 += _29103;
                                                        _41841 += (_29103 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28998 + (_29100 * _29075), _29024.xy, _29024.zw), _28825).xy, _28825));
                                                        _41840++;
                                                        continue;
                                                    }
                                                    _41843 = _41841 / _41842;
                                                    break;
                                                }
                                                float _41839;
                                                do
                                                {
                                                    int _29189 = int(_458._m22.z);
                                                    if (_29189 <= 0)
                                                    {
                                                        _41839 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28998, _29024.xy, _29024.zw), _28825).xy, _28825);
                                                        break;
                                                    }
                                                    float2 _29212 = (_28998 / _458._m22.xy) + float2(0.5);
                                                    float2 _29213 = floor(_29212);
                                                    float2 _29218 = _29212 - _29213;
                                                    float2 _29221 = _29213 - float2(0.5);
                                                    bool _29225 = _29189 == 1;
                                                    if (_29225)
                                                    {
                                                        float2 _29228 = _29218 * 2.0;
                                                        _29173[0] = float2(3.0) - _29228;
                                                        _29173[1] = float2(1.0) + _29228;
                                                        _29174[0] = ((float2(2.0) - _29218) / _29173[0]) - float2(1.0);
                                                        _29174[1] = (_29218 / _29173[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _29255 = _29218 * 3.0;
                                                        _29173[0] = float2(4.0) - _29255;
                                                        _29173[1] = float2(7.0);
                                                        _29173[2] = float2(1.0) + _29255;
                                                        _29174[0] = ((float2(3.0) - (_29218 * 2.0)) / _29173[0]) - float2(2.0);
                                                        _29174[1] = (float2(3.0) + _29218) / _29173[1];
                                                        _29174[2] = (_29218 / _29173[2]) + float2(2.0);
                                                    }
                                                    int _43896 = _29225 ? 2 : 3;
                                                    int _41829;
                                                    float _41832;
                                                    _41832 = 0.0;
                                                    _41829 = 0;
                                                    float _41838;
                                                    for (; _41829 < _43896; _41832 = _41838, _41829++)
                                                    {
                                                        _41838 = _41832;
                                                        for (int _41835 = 0; _41835 < _43896; )
                                                        {
                                                            _41838 += ((_29173[_41835].x * _29173[_41829].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29221 + float2(_29174[_41835].x, _29174[_41829].y)), _29024.xy, _29024.zw), _28825).xy, _28825));
                                                            _41835++;
                                                            continue;
                                                        }
                                                    }
                                                    _41839 = _41832 * (_29225 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41843 = _41839;
                                                break;
                                            } while(false);
                                            _41845 = _41843;
                                            break;
                                        }
                                        uint _28837 = _26098 - _27668;
                                        if (_28837 >= uint(_458._m21.w))
                                        {
                                            _41845 = 1.0;
                                            break;
                                        }
                                        float _28858 = _458._m27[_28837].w * length(_27570 - _458._m27[_28837].xyz);
                                        float3 _28876 = ((_27570 + (_7132 * (_28858 * _458._m25.x))) + (_26132 * (_28858 * _458._m25.y))) - _458._m27[_28837].xyz;
                                        float3 _28878 = abs(_28876);
                                        float _28880 = _28878.x;
                                        float _28882 = _28878.y;
                                        bool _28883 = _28880 >= _28882;
                                        bool _28891;
                                        if (_28883)
                                        {
                                            _28891 = _28880 >= _28878.z;
                                        }
                                        else
                                        {
                                            _28891 = _28883;
                                        }
                                        float _41809;
                                        int _41811;
                                        if (_28891)
                                        {
                                            _41811 = (_28876.x > 0.0) ? 0 : 1;
                                            _41809 = _28880;
                                        }
                                        else
                                        {
                                            float _28903 = _28878.z;
                                            bool _28904 = _28882 >= _28903;
                                            int _41812;
                                            if (_28904)
                                            {
                                                _41812 = (_28876.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41812 = (_28876.z > 0.0) ? 4 : 5;
                                            }
                                            _41811 = _41812;
                                            _41809 = _28904 ? _28882 : _28903;
                                        }
                                        if (_41809 <= 0.0)
                                        {
                                            _41845 = 1.0;
                                            break;
                                        }
                                        float2 _28941 = float2(dot(_28876, _1449[_41811]), dot(_28876, _1458[_41811])) / float2(_41809 * _458._m24.z);
                                        float _28948 = _458._m28[_28837].z + (_458._m28[_28837].w / _41809);
                                        if (_28948 > 1.0)
                                        {
                                            _41845 = 1.0;
                                            break;
                                        }
                                        float2 _28966 = _458._m28[_28837].xy + (float2(float(spvSMod(_41811, 3)), float(_41811 / 3)) * _458._m24.xy);
                                        float2 _29361 = _28966 + (float2(0.5 + (0.5 * _28941.x), 0.5 - (0.5 * _28941.y)) * _458._m24.xy);
                                        float2 _29374 = _458._m22.xy * 0.5;
                                        float4 _29387 = float4(_28966 + _29374, (_28966 + _458._m24.xy) - _29374);
                                        float _41827;
                                        do
                                        {
                                            int _29404 = int(_458._m25.z);
                                            if (_29404 > 0)
                                            {
                                                float2 _29438 = _458._m22.xy * _458._m25.w;
                                                float _29440 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _29448 = 1.0 / float(_29404);
                                                float _41825;
                                                float _41826;
                                                float2 _41828;
                                                _41828 = float2(cos(_29440), sin(_29440));
                                                _41826 = 0.0;
                                                _41825 = 0.0;
                                                for (int _41824 = 0; _41824 < _29404; )
                                                {
                                                    float _29459 = (float(_41824) + 0.5) * _29448;
                                                    float2 _29463 = _41828 * sqrt(_29459);
                                                    float _29466 = 1.0 - (0.5 * _29459);
                                                    _41828 = float2((_41828.x * (-0.7373688220977783203125)) - (_41828.y * 0.675490319728851318359375), (_41828.x * 0.675490319728851318359375) + (_41828.y * (-0.7373688220977783203125)));
                                                    _41826 += _29466;
                                                    _41825 += (_29466 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29361 + (_29463 * _29438), _29387.xy, _29387.zw), _28948).xy, _28948));
                                                    _41824++;
                                                    continue;
                                                }
                                                _41827 = _41825 / _41826;
                                                break;
                                            }
                                            float _41823;
                                            do
                                            {
                                                int _29552 = int(_458._m22.z);
                                                if (_29552 <= 0)
                                                {
                                                    _41823 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29361, _29387.xy, _29387.zw), _28948).xy, _28948);
                                                    break;
                                                }
                                                float2 _29575 = (_29361 / _458._m22.xy) + float2(0.5);
                                                float2 _29576 = floor(_29575);
                                                float2 _29581 = _29575 - _29576;
                                                float2 _29584 = _29576 - float2(0.5);
                                                bool _29588 = _29552 == 1;
                                                if (_29588)
                                                {
                                                    float2 _29591 = _29581 * 2.0;
                                                    _29536[0] = float2(3.0) - _29591;
                                                    _29536[1] = float2(1.0) + _29591;
                                                    _29537[0] = ((float2(2.0) - _29581) / _29536[0]) - float2(1.0);
                                                    _29537[1] = (_29581 / _29536[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29618 = _29581 * 3.0;
                                                    _29536[0] = float2(4.0) - _29618;
                                                    _29536[1] = float2(7.0);
                                                    _29536[2] = float2(1.0) + _29618;
                                                    _29537[0] = ((float2(3.0) - (_29581 * 2.0)) / _29536[0]) - float2(2.0);
                                                    _29537[1] = (float2(3.0) + _29581) / _29536[1];
                                                    _29537[2] = (_29581 / _29536[2]) + float2(2.0);
                                                }
                                                int _43899 = _29588 ? 2 : 3;
                                                int _41813;
                                                float _41816;
                                                _41816 = 0.0;
                                                _41813 = 0;
                                                float _41822;
                                                for (; _41813 < _43899; _41816 = _41822, _41813++)
                                                {
                                                    _41822 = _41816;
                                                    for (int _41819 = 0; _41819 < _43899; )
                                                    {
                                                        _41822 += ((_29536[_41819].x * _29536[_41813].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29584 + float2(_29537[_41819].x, _29537[_41813].y)), _29387.xy, _29387.zw), _28948).xy, _28948));
                                                        _41819++;
                                                        continue;
                                                    }
                                                }
                                                _41823 = _41816 * (_29588 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41827 = _41823;
                                            break;
                                        } while(false);
                                        _41845 = _41827;
                                        break;
                                    } while(false);
                                    _27577 = _41807 + ((_41808 - _28693) * _41845);
                                }
                                _41886 = _41807;
                                break;
                            } while(false);
                            _41887 = _41886;
                        }
                        else
                        {
                            float _29720 = (1200.0 / _23002) / (0.60000002384185791015625 + (6.0 * _4495._m1.y));
                            float _29727 = (-_29720) * _29720;
                            _41887 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29727 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29727 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29727 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29727 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29727 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29727 * 0.13495276868343353271484375));
                        }
                        float _23236 = dot(_7132, _26132);
                        _43548 = _23196 + ((_41887 * _26163) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23236) * fast::clamp(0.300000011920928955078125 - _23236, 0.0, 1.0)) * _41241) * 2.0));
                    }
                    else
                    {
                        _43548 = _23196;
                    }
                }
                _41597 = _41628;
                _41562 = _41564;
            }
            else
            {
                _41597 = _23089;
                _41562 = _41563;
            }
            float _23263 = fast::clamp(_41238 * mix(_4495._m2.x, _4495._m2.y, _4495._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _23267 = reflect(-_7121, _41240);
            bool _29781 = _458._m29.x > 0.5;
            float3 _41427;
            float3 _41437;
            if (_29781)
            {
                float _29875 = (_458._m29.z * _41240.x) - (_458._m29.w * _41240.z);
                float _29888 = (_458._m29.w * _41240.x) + (_458._m29.z * _41240.z);
                float _29906 = 1.09254801273345947265625 * _29875;
                spvUnsafeArray<float, 9> _37347 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41240.y, 0.48860299587249755859375 * _29888, 0.48860299587249755859375 * _29875, _29906 * _41240.y, (1.09254801273345947265625 * _41240.y) * _29888, 0.3153919875621795654296875 * (((3.0 * _29888) * _29888) - 1.0), _29906 * _29888, 0.546274006366729736328125 * ((_29875 * _29875) - (_41240.y * _41240.y)) });
                spvUnsafeArray<float, 9> _29820 = _37347;
                float3 _41412;
                _41412 = float3(0.0);
                for (int _41411 = 0; _41411 < 9; )
                {
                    _41412 += (_3220.read(uint2((int2(496, 256) + int2(_41411, 0))), 0).xyz * _29820[_41411]);
                    _41411++;
                    continue;
                }
                float _30001 = _23267.x;
                float _30006 = _23267.z;
                float2 _30038 = float2((precise::atan2((_458._m29.z * _30001) - (_458._m29.w * _30006), -((_458._m29.w * _30001) + (_458._m29.z * _30006))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23267.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29970 = _23263 * 5.0;
                int _29973 = min(int(_29970), 4);
                float2 _30059 = (_30038 * float2(_3277[_29973].zw)) - float2(0.5);
                float2 _30061 = floor(_30059);
                float2 _30064 = _30059 - _30061;
                int _30067 = int(_30061.x);
                int _30070 = int(_30061.y);
                int _41413;
                if (_30067 < 0)
                {
                    _41413 = _30067 + _3277[_29973].z;
                }
                else
                {
                    _41413 = _30067;
                }
                int _41414;
                if (_41413 >= _3277[_29973].z)
                {
                    _41414 = _41413 - _3277[_29973].z;
                }
                else
                {
                    _41414 = _41413;
                }
                int _30090 = _41414 + 1;
                int _43900 = (_30090 == _3277[_29973].z) ? 0 : _30090;
                int _30105 = min((_30070 + 1), (_3277[_29973].w - 1));
                int _30107 = max(_30070, 0);
                float3 _30160 = float3(_30064.x);
                int _29980 = _29973 + 1;
                float2 _30192 = (_30038 * float2(_3277[_29980].zw)) - float2(0.5);
                float2 _30194 = floor(_30192);
                float2 _30197 = _30192 - _30194;
                int _30200 = int(_30194.x);
                int _30203 = int(_30194.y);
                int _41420;
                if (_30200 < 0)
                {
                    _41420 = _30200 + _3277[_29980].z;
                }
                else
                {
                    _41420 = _30200;
                }
                int _41421;
                if (_41420 >= _3277[_29980].z)
                {
                    _41421 = _41420 - _3277[_29980].z;
                }
                else
                {
                    _41421 = _41420;
                }
                int _30223 = _41421 + 1;
                int _43901 = (_30223 == _3277[_29980].z) ? 0 : _30223;
                int _30238 = min((_30203 + 1), (_3277[_29980].w - 1));
                int _30240 = max(_30203, 0);
                float3 _30293 = float3(_30197.x);
                float3 _29995 = mix(mix(mix(_3220.read(uint2((_3277[_29973].xy + int2(_41414, _30107))), 0).xyz, _3220.read(uint2((_3277[_29973].xy + int2(_43900, _30107))), 0).xyz, _30160), mix(_3220.read(uint2((_3277[_29973].xy + int2(_41414, _30105))), 0).xyz, _3220.read(uint2((_3277[_29973].xy + int2(_43900, _30105))), 0).xyz, _30160), float3(_30064.y)), mix(mix(_3220.read(uint2((_3277[_29980].xy + int2(_41421, _30240))), 0).xyz, _3220.read(uint2((_3277[_29980].xy + int2(_43901, _30240))), 0).xyz, _30293), mix(_3220.read(uint2((_3277[_29980].xy + int2(_41421, _30238))), 0).xyz, _3220.read(uint2((_3277[_29980].xy + int2(_43901, _30238))), 0).xyz, _30293), float3(_30197.y)), float3(_29970 - float(_29973))) * _458._m29.y;
                _41437 = _29995;
                _41427 = fast::max(_41412, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _30321 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41240.y * 0.5) + 0.5)) * _458._m8.w;
                _41437 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_23267.y * 0.5) + 0.5)) * _458._m8.w, _30321, float3(_23263));
                _41427 = _30321;
            }
            float3 _41528;
            if (_458._m34.y > 0.5)
            {
                int _30458 = int(_458._m34.y);
                int _30461 = int(_458._m34.x);
                float3 _41435;
                _41435 = _41427;
                float3 _43541;
                for (int _41434 = 0; _41434 < _30458; _41435 = _43541, _41434++)
                {
                    int _30473 = 8 * (_30461 + _41434);
                    float4 _30682 = as_type<float4>(_1971._m0[_30473 + 3]);
                    float4 _30726 = as_type<float4>(_1971._m0[_30473]);
                    float4 _30732 = as_type<float4>(_1971._m0[_30473 + 1]);
                    float4 _30738 = as_type<float4>(_1971._m0[_30473 + 2]);
                    float3 _30700 = _30726.xyz;
                    float _30704 = _30726.w;
                    float3 _30707 = _30732.xyz;
                    float _30711 = _30732.w;
                    float3 _30714 = _30738.xyz;
                    float _30718 = _30738.w;
                    float3 _30720 = float3(dot(_30700, in.m_4252) + _30704, dot(_30707, in.m_4252) + _30711, dot(_30714, in.m_4252) + _30718);
                    float3 _30482 = _30682.xyz;
                    float _30484 = _30682.w;
                    float _41650;
                    do
                    {
                        float3 _30750 = _30482 - abs(_30720);
                        float _30758 = fast::min(_30750.x, fast::min(_30750.y, _30750.z));
                        if (_30758 <= 0.0)
                        {
                            _41650 = 0.0;
                            break;
                        }
                        if (_30484 <= 0.0)
                        {
                            _41650 = 1.0;
                            break;
                        }
                        float _30770 = fast::min(_30758 / _30484, 1.0);
                        _41650 = (_30770 * _30770) * (3.0 - (2.0 * _30770));
                        break;
                    } while(false);
                    if (_41650 <= 0.0)
                    {
                        _43541 = _41435;
                        continue;
                    }
                    float3 _30493 = as_type<float4>(_1971._m0[_30473 + 4]).xyz;
                    float4 _30791 = as_type<float4>(_1971._m0[_30473 + 5]);
                    int _30797 = int(((device uint*)&_1971._m0[_30473 + 6])[0u]);
                    float _30807 = dot(_30700, _41240);
                    float _30813 = dot(_30707, _41240);
                    float _30819 = dot(_30714, _41240);
                    float3 _30820 = float3(_30807, _30813, _30819);
                    float3 _30513 = (in.m_4252 + (_41240 * _30791.x)) + (_7121 * _30791.y);
                    float3 _30532 = fast::clamp((((float3(dot(_30700, _30513) + _30704, dot(_30707, _30513) + _30711, dot(_30714, _30513) + _30718) + _30482) / fast::max(_30482 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _30493) - float3(0.5), float3(0.0), _30493 - float3(1.0));
                    int3 _30534 = int3(_30493);
                    int3 _30541 = min(int3(_30532), max((_30534 - int3(2)), int3(0)));
                    float3 _30545 = _30532 - float3(_30541);
                    float _30900 = 0.48860299587249755859375 * _30813;
                    float _30903 = 0.48860299587249755859375 * _30819;
                    float _30906 = 0.48860299587249755859375 * _30807;
                    float _30911 = 1.09254801273345947265625 * _30807;
                    float _30914 = _30911 * _30813;
                    float _30920 = (1.09254801273345947265625 * _30813) * _30819;
                    float _30928 = 0.3153919875621795654296875 * (((3.0 * _30819) * _30819) - 1.0);
                    float _30934 = _30911 * _30819;
                    float _30948 = 0.546274006366729736328125 * ((_30807 * _30807) - (_30813 * _30813));
                    int3 _30967 = _30534 - int3(1);
                    int3 _30968 = min(_30541, _30967);
                    int _30973 = _30534.x;
                    int _30977 = _30534.y;
                    int _30985 = _30797 + ((_30968.x + (_30973 * (_30968.y + (_30977 * _30968.z)))) * 4);
                    float3 _30988 = float3(1.0) - _30545;
                    float3 _31006 = (((((float3(_30968) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _31016 = dot(_31006 * rsqrt(fast::max(dot(_31006, _31006), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    float _31019 = _30988.x;
                    float _31021 = _30988.y;
                    float _31022 = _31019 * _31021;
                    float _31024 = _30988.z;
                    int _31048 = _30985 + 3;
                    float _31034 = ((_31022 * _31024) * ((0.25 * (_31016 * _31016)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31048])[1u])).y > 0.5);
                    int _31078 = _30985 + 1;
                    int _31082 = _30985 + 2;
                    float2 _31094 = float2(as_type<half2>(_1971._m0[_30985].y));
                    float2 _31103 = float2(as_type<half2>(_1971._m0[_31078].x));
                    float2 _31112 = float2(as_type<half2>(_1971._m0[_31078].w));
                    float2 _31121 = float2(as_type<half2>(_1971._m0[_31082].z));
                    float3 _31209 = (((((((float3(float2(as_type<half2>(_1971._m0[_30985].x)), _31094.x) * 0.2820949852466583251953125) + (float3(_31094.y, float2(as_type<half2>(_1971._m0[_30985].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_30985].w)), _31103.x) * _30903)) + (float3(_31103.y, float2(as_type<half2>(_1971._m0[_31078].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_31078].z)), _31112.x) * _30914)) + (float3(_31112.y, float2(as_type<half2>(_1971._m0[_31082].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_31082].y)), _31121.x) * _30928)) + (float3(_31121.y, float2(as_type<half2>(_1971._m0[_31082].w))) * _30934);
                    int3 _31237 = min((_30541 + int3(1, 0, 0)), _30967);
                    int _31254 = _30797 + ((_31237.x + (_30973 * (_31237.y + (_30977 * _31237.z)))) * 4);
                    float3 _31275 = (((((float3(_31237) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _31285 = dot(_31275 * rsqrt(fast::max(dot(_31275, _31275), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    float _31291 = _30545.x * _31021;
                    int _31317 = _31254 + 3;
                    float _31303 = ((_31291 * _31024) * ((0.25 * (_31285 * _31285)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31317])[1u])).y > 0.5);
                    int _31347 = _31254 + 1;
                    int _31351 = _31254 + 2;
                    float2 _31363 = float2(as_type<half2>(_1971._m0[_31254].y));
                    float2 _31372 = float2(as_type<half2>(_1971._m0[_31347].x));
                    float2 _31381 = float2(as_type<half2>(_1971._m0[_31347].w));
                    float2 _31390 = float2(as_type<half2>(_1971._m0[_31351].z));
                    float3 _31478 = (((((((float3(float2(as_type<half2>(_1971._m0[_31254].x)), _31363.x) * 0.2820949852466583251953125) + (float3(_31363.y, float2(as_type<half2>(_1971._m0[_31254].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_31254].w)), _31372.x) * _30903)) + (float3(_31372.y, float2(as_type<half2>(_1971._m0[_31347].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_31347].z)), _31381.x) * _30914)) + (float3(_31381.y, float2(as_type<half2>(_1971._m0[_31351].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_31351].y)), _31390.x) * _30928)) + (float3(_31390.y, float2(as_type<half2>(_1971._m0[_31351].w))) * _30934);
                    int3 _31506 = min((_30541 + int3(0, 1, 0)), _30967);
                    int _31523 = _30797 + ((_31506.x + (_30973 * (_31506.y + (_30977 * _31506.z)))) * 4);
                    float3 _31544 = (((((float3(_31506) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _31554 = dot(_31544 * rsqrt(fast::max(dot(_31544, _31544), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    float _31560 = _31019 * _30545.y;
                    int _31586 = _31523 + 3;
                    float _31572 = ((_31560 * _31024) * ((0.25 * (_31554 * _31554)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31586])[1u])).y > 0.5);
                    int _31616 = _31523 + 1;
                    int _31620 = _31523 + 2;
                    float2 _31632 = float2(as_type<half2>(_1971._m0[_31523].y));
                    float2 _31641 = float2(as_type<half2>(_1971._m0[_31616].x));
                    float2 _31650 = float2(as_type<half2>(_1971._m0[_31616].w));
                    float2 _31659 = float2(as_type<half2>(_1971._m0[_31620].z));
                    float3 _31747 = (((((((float3(float2(as_type<half2>(_1971._m0[_31523].x)), _31632.x) * 0.2820949852466583251953125) + (float3(_31632.y, float2(as_type<half2>(_1971._m0[_31523].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_31523].w)), _31641.x) * _30903)) + (float3(_31641.y, float2(as_type<half2>(_1971._m0[_31616].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_31616].z)), _31650.x) * _30914)) + (float3(_31650.y, float2(as_type<half2>(_1971._m0[_31620].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_31620].y)), _31659.x) * _30928)) + (float3(_31659.y, float2(as_type<half2>(_1971._m0[_31620].w))) * _30934);
                    int3 _31775 = min((_30541 + int3(1, 1, 0)), _30967);
                    int _31792 = _30797 + ((_31775.x + (_30973 * (_31775.y + (_30977 * _31775.z)))) * 4);
                    float3 _31813 = (((((float3(_31775) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _31823 = dot(_31813 * rsqrt(fast::max(dot(_31813, _31813), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    float _31829 = _30545.x * _30545.y;
                    int _31855 = _31792 + 3;
                    float _31841 = ((_31829 * _31024) * ((0.25 * (_31823 * _31823)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_31855])[1u])).y > 0.5);
                    int _31885 = _31792 + 1;
                    int _31889 = _31792 + 2;
                    float2 _31901 = float2(as_type<half2>(_1971._m0[_31792].y));
                    float2 _31910 = float2(as_type<half2>(_1971._m0[_31885].x));
                    float2 _31919 = float2(as_type<half2>(_1971._m0[_31885].w));
                    float2 _31928 = float2(as_type<half2>(_1971._m0[_31889].z));
                    float3 _32016 = (((((((float3(float2(as_type<half2>(_1971._m0[_31792].x)), _31901.x) * 0.2820949852466583251953125) + (float3(_31901.y, float2(as_type<half2>(_1971._m0[_31792].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_31792].w)), _31910.x) * _30903)) + (float3(_31910.y, float2(as_type<half2>(_1971._m0[_31885].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_31885].z)), _31919.x) * _30914)) + (float3(_31919.y, float2(as_type<half2>(_1971._m0[_31889].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_31889].y)), _31928.x) * _30928)) + (float3(_31928.y, float2(as_type<half2>(_1971._m0[_31889].w))) * _30934);
                    int3 _32044 = min((_30541 + int3(0, 0, 1)), _30967);
                    int _32061 = _30797 + ((_32044.x + (_30973 * (_32044.y + (_30977 * _32044.z)))) * 4);
                    float3 _32082 = (((((float3(_32044) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _32092 = dot(_32082 * rsqrt(fast::max(dot(_32082, _32082), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    int _32124 = _32061 + 3;
                    float _32110 = ((_31022 * _30545.z) * ((0.25 * (_32092 * _32092)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32124])[1u])).y > 0.5);
                    int _32154 = _32061 + 1;
                    int _32158 = _32061 + 2;
                    float2 _32170 = float2(as_type<half2>(_1971._m0[_32061].y));
                    float2 _32179 = float2(as_type<half2>(_1971._m0[_32154].x));
                    float2 _32188 = float2(as_type<half2>(_1971._m0[_32154].w));
                    float2 _32197 = float2(as_type<half2>(_1971._m0[_32158].z));
                    float3 _32285 = (((((((float3(float2(as_type<half2>(_1971._m0[_32061].x)), _32170.x) * 0.2820949852466583251953125) + (float3(_32170.y, float2(as_type<half2>(_1971._m0[_32061].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_32061].w)), _32179.x) * _30903)) + (float3(_32179.y, float2(as_type<half2>(_1971._m0[_32154].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_32154].z)), _32188.x) * _30914)) + (float3(_32188.y, float2(as_type<half2>(_1971._m0[_32158].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_32158].y)), _32197.x) * _30928)) + (float3(_32197.y, float2(as_type<half2>(_1971._m0[_32158].w))) * _30934);
                    float4 _30612 = (((float4((_31209 + (float3(float2(as_type<half2>(_1971._m0[_31048].x)), float2(as_type<half2>(_1971._m0[_31048].y)).x) * _30948)) * _31034, _31034) + float4((_31478 + (float3(float2(as_type<half2>(_1971._m0[_31317].x)), float2(as_type<half2>(_1971._m0[_31317].y)).x) * _30948)) * _31303, _31303)) + float4((_31747 + (float3(float2(as_type<half2>(_1971._m0[_31586].x)), float2(as_type<half2>(_1971._m0[_31586].y)).x) * _30948)) * _31572, _31572)) + float4((_32016 + (float3(float2(as_type<half2>(_1971._m0[_31855].x)), float2(as_type<half2>(_1971._m0[_31855].y)).x) * _30948)) * _31841, _31841)) + float4((_32285 + (float3(float2(as_type<half2>(_1971._m0[_32124].x)), float2(as_type<half2>(_1971._m0[_32124].y)).x) * _30948)) * _32110, _32110);
                    int3 _32313 = min((_30541 + int3(1, 0, 1)), _30967);
                    int _32330 = _30797 + ((_32313.x + (_30973 * (_32313.y + (_30977 * _32313.z)))) * 4);
                    float3 _32351 = (((((float3(_32313) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _32361 = dot(_32351 * rsqrt(fast::max(dot(_32351, _32351), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    int _32393 = _32330 + 3;
                    float _32379 = ((_31291 * _30545.z) * ((0.25 * (_32361 * _32361)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32393])[1u])).y > 0.5);
                    int _32423 = _32330 + 1;
                    int _32427 = _32330 + 2;
                    float2 _32439 = float2(as_type<half2>(_1971._m0[_32330].y));
                    float2 _32448 = float2(as_type<half2>(_1971._m0[_32423].x));
                    float2 _32457 = float2(as_type<half2>(_1971._m0[_32423].w));
                    float2 _32466 = float2(as_type<half2>(_1971._m0[_32427].z));
                    float3 _32554 = (((((((float3(float2(as_type<half2>(_1971._m0[_32330].x)), _32439.x) * 0.2820949852466583251953125) + (float3(_32439.y, float2(as_type<half2>(_1971._m0[_32330].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_32330].w)), _32448.x) * _30903)) + (float3(_32448.y, float2(as_type<half2>(_1971._m0[_32423].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_32423].z)), _32457.x) * _30914)) + (float3(_32457.y, float2(as_type<half2>(_1971._m0[_32427].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_32427].y)), _32466.x) * _30928)) + (float3(_32466.y, float2(as_type<half2>(_1971._m0[_32427].w))) * _30934);
                    int3 _32582 = min((_30541 + int3(0, 1, 1)), _30967);
                    int _32599 = _30797 + ((_32582.x + (_30973 * (_32582.y + (_30977 * _32582.z)))) * 4);
                    float3 _32620 = (((((float3(_32582) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _32630 = dot(_32620 * rsqrt(fast::max(dot(_32620, _32620), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    int _32662 = _32599 + 3;
                    float _32648 = ((_31560 * _30545.z) * ((0.25 * (_32630 * _32630)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32662])[1u])).y > 0.5);
                    int _32692 = _32599 + 1;
                    int _32696 = _32599 + 2;
                    float2 _32708 = float2(as_type<half2>(_1971._m0[_32599].y));
                    float2 _32717 = float2(as_type<half2>(_1971._m0[_32692].x));
                    float2 _32726 = float2(as_type<half2>(_1971._m0[_32692].w));
                    float2 _32735 = float2(as_type<half2>(_1971._m0[_32696].z));
                    float3 _32823 = (((((((float3(float2(as_type<half2>(_1971._m0[_32599].x)), _32708.x) * 0.2820949852466583251953125) + (float3(_32708.y, float2(as_type<half2>(_1971._m0[_32599].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_32599].w)), _32717.x) * _30903)) + (float3(_32717.y, float2(as_type<half2>(_1971._m0[_32692].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_32692].z)), _32726.x) * _30914)) + (float3(_32726.y, float2(as_type<half2>(_1971._m0[_32696].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_32696].y)), _32735.x) * _30928)) + (float3(_32735.y, float2(as_type<half2>(_1971._m0[_32696].w))) * _30934);
                    int3 _32851 = min((_30541 + int3(1)), _30967);
                    int _32868 = _30797 + ((_32851.x + (_30973 * (_32851.y + (_30977 * _32851.z)))) * 4);
                    float3 _32889 = (((((float3(_32851) + float3(0.5)) / _30493) * _30482) * 2.0) - _30482) - _30720;
                    float _32899 = dot(_32889 * rsqrt(fast::max(dot(_32889, _32889), 1.0000000133514319600180897396058e-10)), _30820) + 1.0;
                    int _32931 = _32868 + 3;
                    float _32917 = ((_31829 * _30545.z) * ((0.25 * (_32899 * _32899)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_32931])[1u])).y > 0.5);
                    int _32961 = _32868 + 1;
                    int _32965 = _32868 + 2;
                    float2 _32977 = float2(as_type<half2>(_1971._m0[_32868].y));
                    float2 _32986 = float2(as_type<half2>(_1971._m0[_32961].x));
                    float2 _32995 = float2(as_type<half2>(_1971._m0[_32961].w));
                    float2 _33004 = float2(as_type<half2>(_1971._m0[_32965].z));
                    float3 _33092 = (((((((float3(float2(as_type<half2>(_1971._m0[_32868].x)), _32977.x) * 0.2820949852466583251953125) + (float3(_32977.y, float2(as_type<half2>(_1971._m0[_32868].z))) * _30900)) + (float3(float2(as_type<half2>(_1971._m0[_32868].w)), _32986.x) * _30903)) + (float3(_32986.y, float2(as_type<half2>(_1971._m0[_32961].y))) * _30906)) + (float3(float2(as_type<half2>(_1971._m0[_32961].z)), _32995.x) * _30914)) + (float3(_32995.y, float2(as_type<half2>(_1971._m0[_32965].x))) * _30920)) + (float3(float2(as_type<half2>(_1971._m0[_32965].y)), _33004.x) * _30928)) + (float3(_33004.y, float2(as_type<half2>(_1971._m0[_32965].w))) * _30934);
                    float4 _30651 = ((_30612 + float4((_32554 + (float3(float2(as_type<half2>(_1971._m0[_32393].x)), float2(as_type<half2>(_1971._m0[_32393].y)).x) * _30948)) * _32379, _32379)) + float4((_32823 + (float3(float2(as_type<half2>(_1971._m0[_32662].x)), float2(as_type<half2>(_1971._m0[_32662].y)).x) * _30948)) * _32648, _32648)) + float4((_33092 + (float3(float2(as_type<half2>(_1971._m0[_32931].x)), float2(as_type<half2>(_1971._m0[_32931].y)).x) * _30948)) * _32917, _32917);
                    float _30655 = _30651.w;
                    float3 _43542;
                    if (_30655 > 9.9999997473787516355514526367188e-06)
                    {
                        _43542 = mix(_41435, (fast::max(_30651.xyz, float3(0.0)) / float3(_30655)) * _30791.z, float3(_41650));
                    }
                    else
                    {
                        _43542 = _41435;
                    }
                    _43541 = _43542;
                }
                _41528 = _41435;
            }
            else
            {
                _41528 = _41427;
            }
            float3 _41549;
            if (_458._m34.x > 0.5)
            {
                int _33140 = int(_458._m34.x);
                float _41440;
                float3 _41506;
                _41506 = float3(0.0);
                _41440 = 0.0;
                float _43546;
                float3 _43547;
                for (int _41439 = 0; _41439 < _33140; _41506 = _43547, _41440 = _43546, _41439++)
                {
                    if (_41440 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _33152 = _41439 * 8;
                    float4 _33267 = as_type<float4>(_1971._m0[_33152]);
                    float4 _33273 = as_type<float4>(_1971._m0[_33152 + 1]);
                    float4 _33279 = as_type<float4>(_1971._m0[_33152 + 2]);
                    float3 _33241 = _33267.xyz;
                    float3 _33248 = _33273.xyz;
                    float3 _33255 = _33279.xyz;
                    float3 _33261 = float3(dot(_33241, in.m_4252) + _33267.w, dot(_33248, in.m_4252) + _33273.w, dot(_33255, in.m_4252) + _33279.w);
                    float4 _33285 = as_type<float4>(_1971._m0[_33152 + 3]);
                    float _33163 = _33285.w;
                    float _41441;
                    do
                    {
                        float3 _33297 = _33285.xyz - abs(_33261);
                        float _33305 = fast::min(_33297.x, fast::min(_33297.y, _33297.z));
                        if (_33305 <= 0.0)
                        {
                            _41441 = 0.0;
                            break;
                        }
                        if (_33163 <= 0.0)
                        {
                            _41441 = 1.0;
                            break;
                        }
                        float _33317 = fast::min(_33305 / _33163, 1.0);
                        _41441 = (_33317 * _33317) * (3.0 - (2.0 * _33317));
                        break;
                    } while(false);
                    if (_41441 <= 0.0)
                    {
                        _43547 = _41506;
                        _43546 = _41440;
                        continue;
                    }
                    float4 _33332 = as_type<float4>(_1971._m0[_33152 + 4]);
                    float4 _33338 = as_type<float4>(_1971._m0[_33152 + 5]);
                    float3 _33361 = float3(dot(_33241, _23267), dot(_33248, _23267), dot(_33255, _23267));
                    float3 _41443;
                    if (_33332.w > 0.5)
                    {
                        float3 _33185 = _33332.xyz;
                        float3 _33391 = -_33185;
                        float3 _33393 = fast::clamp(_33261, _33391, _33185);
                        float3 _33403 = step(float3(9.9999999747524270787835121154785e-07), abs(_33361));
                        float3 _33413 = mix(float3(1000000015047466219876688855040.0), (mix(_33391, _33185, step(float3(0.0), _33361)) - _33393) / mix(float3(9.9999999747524270787835121154785e-07), _33361, _33403), _33403);
                        float3 _33429 = (_33393 + (_33361 * fast::max(fast::min(_33413.x, fast::min(_33413.y, _33413.z)), 0.0))) - _33338.xyz;
                        float3 _41442;
                        if (dot(_33429, _33429) > 9.9999999600419720025001879548654e-13)
                        {
                            _41442 = fast::normalize(_33429);
                        }
                        else
                        {
                            _41442 = _33361;
                        }
                        _41443 = _41442;
                    }
                    else
                    {
                        _41443 = _33361;
                    }
                    int _33446 = int(((device uint*)&_1971._m0[_33152 + 6])[0u]);
                    float2 _33496 = float2((precise::atan2(_41443.x, -_41443.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41443.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _33462 = _23263 * 5.0;
                    int _33465 = min(int(_33462), 4);
                    int _33536 = _33446 + _2042[_33465].x;
                    float2 _33543 = (_33496 * float2(_2042[_33465].yz)) - float2(0.5);
                    float2 _33545 = floor(_33543);
                    float2 _33548 = _33543 - _33545;
                    int _33551 = int(_33545.x);
                    int _33554 = int(_33545.y);
                    int _41444;
                    if (_33551 < 0)
                    {
                        _41444 = _33551 + _2042[_33465].y;
                    }
                    else
                    {
                        _41444 = _33551;
                    }
                    int _41445;
                    if (_41444 >= _2042[_33465].y)
                    {
                        _41445 = _41444 - _2042[_33465].y;
                    }
                    else
                    {
                        _41445 = _41444;
                    }
                    int _33574 = _41445 + 1;
                    int _43902 = (_33574 == _2042[_33465].y) ? 0 : _33574;
                    int _33642 = _33536 + (max(_33554, 0) * _2042[_33465].y);
                    int _33644 = _33642 + _41445;
                    int _33646 = _33644 >> 1;
                    uint2 _41451;
                    if ((_33644 & 1) == 0)
                    {
                        _41451 = _1971._m0[_33646].xy;
                    }
                    else
                    {
                        _41451 = _1971._m0[_33646].zw;
                    }
                    int _33682 = _33642 + _43902;
                    int _33684 = _33682 >> 1;
                    uint2 _41453;
                    if ((_33682 & 1) == 0)
                    {
                        _41453 = _1971._m0[_33684].xy;
                    }
                    else
                    {
                        _41453 = _1971._m0[_33684].zw;
                    }
                    int _33718 = _33536 + (min((_33554 + 1), (_2042[_33465].z - 1)) * _2042[_33465].y);
                    int _33720 = _33718 + _41445;
                    int _33722 = _33720 >> 1;
                    uint2 _41456;
                    if ((_33720 & 1) == 0)
                    {
                        _41456 = _1971._m0[_33722].xy;
                    }
                    else
                    {
                        _41456 = _1971._m0[_33722].zw;
                    }
                    int _33758 = _33718 + _43902;
                    int _33760 = _33758 >> 1;
                    uint2 _41457;
                    if ((_33758 & 1) == 0)
                    {
                        _41457 = _1971._m0[_33760].xy;
                    }
                    else
                    {
                        _41457 = _1971._m0[_33760].zw;
                    }
                    float3 _33620 = float3(_33548.x);
                    int _33471 = _33465 + 1;
                    int _33823 = _33446 + _2042[_33471].x;
                    float2 _33830 = (_33496 * float2(_2042[_33471].yz)) - float2(0.5);
                    float2 _33832 = floor(_33830);
                    float2 _33835 = _33830 - _33832;
                    int _33838 = int(_33832.x);
                    int _33841 = int(_33832.y);
                    int _41458;
                    if (_33838 < 0)
                    {
                        _41458 = _33838 + _2042[_33471].y;
                    }
                    else
                    {
                        _41458 = _33838;
                    }
                    int _41459;
                    if (_41458 >= _2042[_33471].y)
                    {
                        _41459 = _41458 - _2042[_33471].y;
                    }
                    else
                    {
                        _41459 = _41458;
                    }
                    int _33861 = _41459 + 1;
                    int _43903 = (_33861 == _2042[_33471].y) ? 0 : _33861;
                    int _33929 = _33823 + (max(_33841, 0) * _2042[_33471].y);
                    int _33931 = _33929 + _41459;
                    int _33933 = _33931 >> 1;
                    uint2 _41465;
                    if ((_33931 & 1) == 0)
                    {
                        _41465 = _1971._m0[_33933].xy;
                    }
                    else
                    {
                        _41465 = _1971._m0[_33933].zw;
                    }
                    int _33969 = _33929 + _43903;
                    int _33971 = _33969 >> 1;
                    uint2 _41467;
                    if ((_33969 & 1) == 0)
                    {
                        _41467 = _1971._m0[_33971].xy;
                    }
                    else
                    {
                        _41467 = _1971._m0[_33971].zw;
                    }
                    int _34005 = _33823 + (min((_33841 + 1), (_2042[_33471].z - 1)) * _2042[_33471].y);
                    int _34007 = _34005 + _41459;
                    int _34009 = _34007 >> 1;
                    uint2 _41470;
                    if ((_34007 & 1) == 0)
                    {
                        _41470 = _1971._m0[_34009].xy;
                    }
                    else
                    {
                        _41470 = _1971._m0[_34009].zw;
                    }
                    int _34045 = _34005 + _43903;
                    int _34047 = _34045 >> 1;
                    uint2 _41471;
                    if ((_34045 & 1) == 0)
                    {
                        _41471 = _1971._m0[_34047].xy;
                    }
                    else
                    {
                        _41471 = _1971._m0[_34047].zw;
                    }
                    float3 _33907 = float3(_33835.x);
                    float3 _33201 = mix(mix(mix(float3(float2(as_type<half2>(_41451.x)), float2(as_type<half2>(_41451.y)).x), float3(float2(as_type<half2>(_41453.x)), float2(as_type<half2>(_41453.y)).x), _33620), mix(float3(float2(as_type<half2>(_41456.x)), float2(as_type<half2>(_41456.y)).x), float3(float2(as_type<half2>(_41457.x)), float2(as_type<half2>(_41457.y)).x), _33620), float3(_33548.y)), mix(mix(float3(float2(as_type<half2>(_41465.x)), float2(as_type<half2>(_41465.y)).x), float3(float2(as_type<half2>(_41467.x)), float2(as_type<half2>(_41467.y)).x), _33907), mix(float3(float2(as_type<half2>(_41470.x)), float2(as_type<half2>(_41470.y)).x), float3(float2(as_type<half2>(_41471.x)), float2(as_type<half2>(_41471.y)).x), _33907), float3(_33835.y)), float3(_33462 - float(_33465))) * _33338.w;
                    float _33205 = _41441 * (1.0 - _41440);
                    _43547 = _41506 + (_33201 * _33205);
                    _43546 = _41440 + _33205;
                }
                _41549 = _41506 + (_41437 * (1.0 - _41440));
            }
            else
            {
                _41549 = _41437;
            }
            float2 _41550;
            if (_29781)
            {
                _41550 = _3321.sample(_3323, (((float2(_22948, _23263) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _34114 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23263) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _34116 = _34114.x;
                _41550 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_34116 * _34116, exp2((-9.27999973297119140625) * _22948)) * _34116) + _34114.y)) + _34114.zw;
            }
            float3 _23284 = (_22956 * _41550.x) + float3(_41550.y);
            float3 _23302 = _41597 + ((_23284 * _41549) * _41237);
            _43005 = _23302;
            _42368 = ((_41179 * (1.0 - _41239)) * ((_41562 * (float3(1.0) - _22956)) + (((float3(1.0) - _23284) * _41528) * _41237))) + _23302;
        }
        _42996 = _43005;
        _42364 = _42368;
    }
    float4 _7522 = _7517.sample(_3222, _6796);
    float _7540 = -length(_7120);
    float _42573;
    if (_458._m9.w != 0.0)
    {
        float _7564 = _458._m9.w * (in.m_4252 - _458._m6.xyz).y;
        float _42570;
        if (abs(_7564) < 9.9999997473787516355514526367188e-05)
        {
            _42570 = 1.0 - (0.5 * _7564);
        }
        else
        {
            _42570 = (1.0 - exp(fast::min(-_7564, 60.0))) / _7564;
        }
        _42573 = 1.0 - exp((_7540 * (_458._m7.w * exp(fast::min((-_458._m9.w) * (_458._m6.y - _458._m6.w), 30.0)))) * _42570);
    }
    else
    {
        _42573 = 1.0 - exp(_7540 * _458._m7.w);
    }
    float3 _42991;
    if (_458._m34.z > 0.5)
    {
        float3 _42779;
        if (_458._m29.x > 0.5)
        {
            float _34192 = (_458._m29.z * _40380.x) - (_458._m29.w * _40380.z);
            float _34205 = (_458._m29.w * _40380.x) + (_458._m29.z * _40380.z);
            float _34223 = 1.09254801273345947265625 * _34192;
            spvUnsafeArray<float, 9> _37209 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40380.y, 0.48860299587249755859375 * _34205, 0.48860299587249755859375 * _34192, _34223 * _40380.y, (1.09254801273345947265625 * _40380.y) * _34205, 0.3153919875621795654296875 * (((3.0 * _34205) * _34205) - 1.0), _34223 * _34205, 0.546274006366729736328125 * ((_34192 * _34192) - (_40380.y * _40380.y)) });
            spvUnsafeArray<float, 9> _34137 = _37209;
            float3 _42778;
            _42778 = float3(0.0);
            for (int _42777 = 0; _42777 < 9; )
            {
                _42778 += (_3220.read(uint2((int2(496, 256) + int2(_42777, 0))), 0).xyz * _34137[_42777]);
                _42777++;
                continue;
            }
            _42779 = fast::max(_42778, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42779 = mix(_458._m9.xyz, _458._m8.xyz, float3((_40380.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _42784;
        if (_458._m34.y > 0.5)
        {
            int _34400 = int(_458._m34.y);
            int _34403 = int(_458._m34.x);
            float3 _42783;
            _42783 = _42779;
            float3 _43642;
            for (int _42782 = 0; _42782 < _34400; _42783 = _43642, _42782++)
            {
                int _34415 = 8 * (_34403 + _42782);
                float4 _34624 = as_type<float4>(_1971._m0[_34415 + 3]);
                float4 _34668 = as_type<float4>(_1971._m0[_34415]);
                float4 _34674 = as_type<float4>(_1971._m0[_34415 + 1]);
                float4 _34680 = as_type<float4>(_1971._m0[_34415 + 2]);
                float3 _34642 = _34668.xyz;
                float _34646 = _34668.w;
                float3 _34649 = _34674.xyz;
                float _34653 = _34674.w;
                float3 _34656 = _34680.xyz;
                float _34660 = _34680.w;
                float3 _34662 = float3(dot(_34642, in.m_4252) + _34646, dot(_34649, in.m_4252) + _34653, dot(_34656, in.m_4252) + _34660);
                float3 _34424 = _34624.xyz;
                float _34426 = _34624.w;
                float _43314;
                do
                {
                    float3 _34692 = _34424 - abs(_34662);
                    float _34700 = fast::min(_34692.x, fast::min(_34692.y, _34692.z));
                    if (_34700 <= 0.0)
                    {
                        _43314 = 0.0;
                        break;
                    }
                    if (_34426 <= 0.0)
                    {
                        _43314 = 1.0;
                        break;
                    }
                    float _34712 = fast::min(_34700 / _34426, 1.0);
                    _43314 = (_34712 * _34712) * (3.0 - (2.0 * _34712));
                    break;
                } while(false);
                if (_43314 <= 0.0)
                {
                    _43642 = _42783;
                    continue;
                }
                float3 _34435 = as_type<float4>(_1971._m0[_34415 + 4]).xyz;
                float4 _34733 = as_type<float4>(_1971._m0[_34415 + 5]);
                int _34739 = int(((device uint*)&_1971._m0[_34415 + 6])[0u]);
                float _34749 = dot(_34642, _40380);
                float _34755 = dot(_34649, _40380);
                float _34761 = dot(_34656, _40380);
                float3 _34762 = float3(_34749, _34755, _34761);
                float3 _34455 = (in.m_4252 + (_40380 * _34733.x)) + (_7121 * _34733.y);
                float3 _34474 = fast::clamp((((float3(dot(_34642, _34455) + _34646, dot(_34649, _34455) + _34653, dot(_34656, _34455) + _34660) + _34424) / fast::max(_34424 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _34435) - float3(0.5), float3(0.0), _34435 - float3(1.0));
                int3 _34476 = int3(_34435);
                int3 _34483 = min(int3(_34474), max((_34476 - int3(2)), int3(0)));
                float3 _34487 = _34474 - float3(_34483);
                float _34842 = 0.48860299587249755859375 * _34755;
                float _34845 = 0.48860299587249755859375 * _34761;
                float _34848 = 0.48860299587249755859375 * _34749;
                float _34853 = 1.09254801273345947265625 * _34749;
                float _34856 = _34853 * _34755;
                float _34862 = (1.09254801273345947265625 * _34755) * _34761;
                float _34870 = 0.3153919875621795654296875 * (((3.0 * _34761) * _34761) - 1.0);
                float _34876 = _34853 * _34761;
                float _34890 = 0.546274006366729736328125 * ((_34749 * _34749) - (_34755 * _34755));
                int3 _34909 = _34476 - int3(1);
                int3 _34910 = min(_34483, _34909);
                int _34915 = _34476.x;
                int _34919 = _34476.y;
                int _34927 = _34739 + ((_34910.x + (_34915 * (_34910.y + (_34919 * _34910.z)))) * 4);
                float3 _34930 = float3(1.0) - _34487;
                float3 _34948 = (((((float3(_34910) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _34958 = dot(_34948 * rsqrt(fast::max(dot(_34948, _34948), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                float _34961 = _34930.x;
                float _34963 = _34930.y;
                float _34964 = _34961 * _34963;
                float _34966 = _34930.z;
                int _34990 = _34927 + 3;
                float _34976 = ((_34964 * _34966) * ((0.25 * (_34958 * _34958)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_34990])[1u])).y > 0.5);
                int _35020 = _34927 + 1;
                int _35024 = _34927 + 2;
                float2 _35036 = float2(as_type<half2>(_1971._m0[_34927].y));
                float2 _35045 = float2(as_type<half2>(_1971._m0[_35020].x));
                float2 _35054 = float2(as_type<half2>(_1971._m0[_35020].w));
                float2 _35063 = float2(as_type<half2>(_1971._m0[_35024].z));
                float3 _35151 = (((((((float3(float2(as_type<half2>(_1971._m0[_34927].x)), _35036.x) * 0.2820949852466583251953125) + (float3(_35036.y, float2(as_type<half2>(_1971._m0[_34927].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_34927].w)), _35045.x) * _34845)) + (float3(_35045.y, float2(as_type<half2>(_1971._m0[_35020].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_35020].z)), _35054.x) * _34856)) + (float3(_35054.y, float2(as_type<half2>(_1971._m0[_35024].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_35024].y)), _35063.x) * _34870)) + (float3(_35063.y, float2(as_type<half2>(_1971._m0[_35024].w))) * _34876);
                int3 _35179 = min((_34483 + int3(1, 0, 0)), _34909);
                int _35196 = _34739 + ((_35179.x + (_34915 * (_35179.y + (_34919 * _35179.z)))) * 4);
                float3 _35217 = (((((float3(_35179) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _35227 = dot(_35217 * rsqrt(fast::max(dot(_35217, _35217), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                float _35233 = _34487.x * _34963;
                int _35259 = _35196 + 3;
                float _35245 = ((_35233 * _34966) * ((0.25 * (_35227 * _35227)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35259])[1u])).y > 0.5);
                int _35289 = _35196 + 1;
                int _35293 = _35196 + 2;
                float2 _35305 = float2(as_type<half2>(_1971._m0[_35196].y));
                float2 _35314 = float2(as_type<half2>(_1971._m0[_35289].x));
                float2 _35323 = float2(as_type<half2>(_1971._m0[_35289].w));
                float2 _35332 = float2(as_type<half2>(_1971._m0[_35293].z));
                float3 _35420 = (((((((float3(float2(as_type<half2>(_1971._m0[_35196].x)), _35305.x) * 0.2820949852466583251953125) + (float3(_35305.y, float2(as_type<half2>(_1971._m0[_35196].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_35196].w)), _35314.x) * _34845)) + (float3(_35314.y, float2(as_type<half2>(_1971._m0[_35289].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_35289].z)), _35323.x) * _34856)) + (float3(_35323.y, float2(as_type<half2>(_1971._m0[_35293].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_35293].y)), _35332.x) * _34870)) + (float3(_35332.y, float2(as_type<half2>(_1971._m0[_35293].w))) * _34876);
                int3 _35448 = min((_34483 + int3(0, 1, 0)), _34909);
                int _35465 = _34739 + ((_35448.x + (_34915 * (_35448.y + (_34919 * _35448.z)))) * 4);
                float3 _35486 = (((((float3(_35448) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _35496 = dot(_35486 * rsqrt(fast::max(dot(_35486, _35486), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                float _35502 = _34961 * _34487.y;
                int _35528 = _35465 + 3;
                float _35514 = ((_35502 * _34966) * ((0.25 * (_35496 * _35496)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35528])[1u])).y > 0.5);
                int _35558 = _35465 + 1;
                int _35562 = _35465 + 2;
                float2 _35574 = float2(as_type<half2>(_1971._m0[_35465].y));
                float2 _35583 = float2(as_type<half2>(_1971._m0[_35558].x));
                float2 _35592 = float2(as_type<half2>(_1971._m0[_35558].w));
                float2 _35601 = float2(as_type<half2>(_1971._m0[_35562].z));
                float3 _35689 = (((((((float3(float2(as_type<half2>(_1971._m0[_35465].x)), _35574.x) * 0.2820949852466583251953125) + (float3(_35574.y, float2(as_type<half2>(_1971._m0[_35465].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_35465].w)), _35583.x) * _34845)) + (float3(_35583.y, float2(as_type<half2>(_1971._m0[_35558].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_35558].z)), _35592.x) * _34856)) + (float3(_35592.y, float2(as_type<half2>(_1971._m0[_35562].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_35562].y)), _35601.x) * _34870)) + (float3(_35601.y, float2(as_type<half2>(_1971._m0[_35562].w))) * _34876);
                int3 _35717 = min((_34483 + int3(1, 1, 0)), _34909);
                int _35734 = _34739 + ((_35717.x + (_34915 * (_35717.y + (_34919 * _35717.z)))) * 4);
                float3 _35755 = (((((float3(_35717) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _35765 = dot(_35755 * rsqrt(fast::max(dot(_35755, _35755), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                float _35771 = _34487.x * _34487.y;
                int _35797 = _35734 + 3;
                float _35783 = ((_35771 * _34966) * ((0.25 * (_35765 * _35765)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_35797])[1u])).y > 0.5);
                int _35827 = _35734 + 1;
                int _35831 = _35734 + 2;
                float2 _35843 = float2(as_type<half2>(_1971._m0[_35734].y));
                float2 _35852 = float2(as_type<half2>(_1971._m0[_35827].x));
                float2 _35861 = float2(as_type<half2>(_1971._m0[_35827].w));
                float2 _35870 = float2(as_type<half2>(_1971._m0[_35831].z));
                float3 _35958 = (((((((float3(float2(as_type<half2>(_1971._m0[_35734].x)), _35843.x) * 0.2820949852466583251953125) + (float3(_35843.y, float2(as_type<half2>(_1971._m0[_35734].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_35734].w)), _35852.x) * _34845)) + (float3(_35852.y, float2(as_type<half2>(_1971._m0[_35827].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_35827].z)), _35861.x) * _34856)) + (float3(_35861.y, float2(as_type<half2>(_1971._m0[_35831].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_35831].y)), _35870.x) * _34870)) + (float3(_35870.y, float2(as_type<half2>(_1971._m0[_35831].w))) * _34876);
                int3 _35986 = min((_34483 + int3(0, 0, 1)), _34909);
                int _36003 = _34739 + ((_35986.x + (_34915 * (_35986.y + (_34919 * _35986.z)))) * 4);
                float3 _36024 = (((((float3(_35986) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _36034 = dot(_36024 * rsqrt(fast::max(dot(_36024, _36024), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                int _36066 = _36003 + 3;
                float _36052 = ((_34964 * _34487.z) * ((0.25 * (_36034 * _36034)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36066])[1u])).y > 0.5);
                int _36096 = _36003 + 1;
                int _36100 = _36003 + 2;
                float2 _36112 = float2(as_type<half2>(_1971._m0[_36003].y));
                float2 _36121 = float2(as_type<half2>(_1971._m0[_36096].x));
                float2 _36130 = float2(as_type<half2>(_1971._m0[_36096].w));
                float2 _36139 = float2(as_type<half2>(_1971._m0[_36100].z));
                float3 _36227 = (((((((float3(float2(as_type<half2>(_1971._m0[_36003].x)), _36112.x) * 0.2820949852466583251953125) + (float3(_36112.y, float2(as_type<half2>(_1971._m0[_36003].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_36003].w)), _36121.x) * _34845)) + (float3(_36121.y, float2(as_type<half2>(_1971._m0[_36096].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_36096].z)), _36130.x) * _34856)) + (float3(_36130.y, float2(as_type<half2>(_1971._m0[_36100].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_36100].y)), _36139.x) * _34870)) + (float3(_36139.y, float2(as_type<half2>(_1971._m0[_36100].w))) * _34876);
                float4 _34554 = (((float4((_35151 + (float3(float2(as_type<half2>(_1971._m0[_34990].x)), float2(as_type<half2>(_1971._m0[_34990].y)).x) * _34890)) * _34976, _34976) + float4((_35420 + (float3(float2(as_type<half2>(_1971._m0[_35259].x)), float2(as_type<half2>(_1971._m0[_35259].y)).x) * _34890)) * _35245, _35245)) + float4((_35689 + (float3(float2(as_type<half2>(_1971._m0[_35528].x)), float2(as_type<half2>(_1971._m0[_35528].y)).x) * _34890)) * _35514, _35514)) + float4((_35958 + (float3(float2(as_type<half2>(_1971._m0[_35797].x)), float2(as_type<half2>(_1971._m0[_35797].y)).x) * _34890)) * _35783, _35783)) + float4((_36227 + (float3(float2(as_type<half2>(_1971._m0[_36066].x)), float2(as_type<half2>(_1971._m0[_36066].y)).x) * _34890)) * _36052, _36052);
                int3 _36255 = min((_34483 + int3(1, 0, 1)), _34909);
                int _36272 = _34739 + ((_36255.x + (_34915 * (_36255.y + (_34919 * _36255.z)))) * 4);
                float3 _36293 = (((((float3(_36255) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _36303 = dot(_36293 * rsqrt(fast::max(dot(_36293, _36293), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                int _36335 = _36272 + 3;
                float _36321 = ((_35233 * _34487.z) * ((0.25 * (_36303 * _36303)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36335])[1u])).y > 0.5);
                int _36365 = _36272 + 1;
                int _36369 = _36272 + 2;
                float2 _36381 = float2(as_type<half2>(_1971._m0[_36272].y));
                float2 _36390 = float2(as_type<half2>(_1971._m0[_36365].x));
                float2 _36399 = float2(as_type<half2>(_1971._m0[_36365].w));
                float2 _36408 = float2(as_type<half2>(_1971._m0[_36369].z));
                float3 _36496 = (((((((float3(float2(as_type<half2>(_1971._m0[_36272].x)), _36381.x) * 0.2820949852466583251953125) + (float3(_36381.y, float2(as_type<half2>(_1971._m0[_36272].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_36272].w)), _36390.x) * _34845)) + (float3(_36390.y, float2(as_type<half2>(_1971._m0[_36365].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_36365].z)), _36399.x) * _34856)) + (float3(_36399.y, float2(as_type<half2>(_1971._m0[_36369].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_36369].y)), _36408.x) * _34870)) + (float3(_36408.y, float2(as_type<half2>(_1971._m0[_36369].w))) * _34876);
                int3 _36524 = min((_34483 + int3(0, 1, 1)), _34909);
                int _36541 = _34739 + ((_36524.x + (_34915 * (_36524.y + (_34919 * _36524.z)))) * 4);
                float3 _36562 = (((((float3(_36524) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _36572 = dot(_36562 * rsqrt(fast::max(dot(_36562, _36562), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                int _36604 = _36541 + 3;
                float _36590 = ((_35502 * _34487.z) * ((0.25 * (_36572 * _36572)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36604])[1u])).y > 0.5);
                int _36634 = _36541 + 1;
                int _36638 = _36541 + 2;
                float2 _36650 = float2(as_type<half2>(_1971._m0[_36541].y));
                float2 _36659 = float2(as_type<half2>(_1971._m0[_36634].x));
                float2 _36668 = float2(as_type<half2>(_1971._m0[_36634].w));
                float2 _36677 = float2(as_type<half2>(_1971._m0[_36638].z));
                float3 _36765 = (((((((float3(float2(as_type<half2>(_1971._m0[_36541].x)), _36650.x) * 0.2820949852466583251953125) + (float3(_36650.y, float2(as_type<half2>(_1971._m0[_36541].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_36541].w)), _36659.x) * _34845)) + (float3(_36659.y, float2(as_type<half2>(_1971._m0[_36634].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_36634].z)), _36668.x) * _34856)) + (float3(_36668.y, float2(as_type<half2>(_1971._m0[_36638].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_36638].y)), _36677.x) * _34870)) + (float3(_36677.y, float2(as_type<half2>(_1971._m0[_36638].w))) * _34876);
                int3 _36793 = min((_34483 + int3(1)), _34909);
                int _36810 = _34739 + ((_36793.x + (_34915 * (_36793.y + (_34919 * _36793.z)))) * 4);
                float3 _36831 = (((((float3(_36793) + float3(0.5)) / _34435) * _34424) * 2.0) - _34424) - _34662;
                float _36841 = dot(_36831 * rsqrt(fast::max(dot(_36831, _36831), 1.0000000133514319600180897396058e-10)), _34762) + 1.0;
                int _36873 = _36810 + 3;
                float _36859 = ((_35771 * _34487.z) * ((0.25 * (_36841 * _36841)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1971._m0[_36873])[1u])).y > 0.5);
                int _36903 = _36810 + 1;
                int _36907 = _36810 + 2;
                float2 _36919 = float2(as_type<half2>(_1971._m0[_36810].y));
                float2 _36928 = float2(as_type<half2>(_1971._m0[_36903].x));
                float2 _36937 = float2(as_type<half2>(_1971._m0[_36903].w));
                float2 _36946 = float2(as_type<half2>(_1971._m0[_36907].z));
                float3 _37034 = (((((((float3(float2(as_type<half2>(_1971._m0[_36810].x)), _36919.x) * 0.2820949852466583251953125) + (float3(_36919.y, float2(as_type<half2>(_1971._m0[_36810].z))) * _34842)) + (float3(float2(as_type<half2>(_1971._m0[_36810].w)), _36928.x) * _34845)) + (float3(_36928.y, float2(as_type<half2>(_1971._m0[_36903].y))) * _34848)) + (float3(float2(as_type<half2>(_1971._m0[_36903].z)), _36937.x) * _34856)) + (float3(_36937.y, float2(as_type<half2>(_1971._m0[_36907].x))) * _34862)) + (float3(float2(as_type<half2>(_1971._m0[_36907].y)), _36946.x) * _34870)) + (float3(_36946.y, float2(as_type<half2>(_1971._m0[_36907].w))) * _34876);
                float4 _34593 = ((_34554 + float4((_36496 + (float3(float2(as_type<half2>(_1971._m0[_36335].x)), float2(as_type<half2>(_1971._m0[_36335].y)).x) * _34890)) * _36321, _36321)) + float4((_36765 + (float3(float2(as_type<half2>(_1971._m0[_36604].x)), float2(as_type<half2>(_1971._m0[_36604].y)).x) * _34890)) * _36590, _36590)) + float4((_37034 + (float3(float2(as_type<half2>(_1971._m0[_36873].x)), float2(as_type<half2>(_1971._m0[_36873].y)).x) * _34890)) * _36859, _36859);
                float _34597 = _34593.w;
                float3 _43643;
                if (_34597 > 9.9999997473787516355514526367188e-06)
                {
                    _43643 = mix(_42783, (fast::max(_34593.xyz, float3(0.0)) / float3(_34597)) * _34733.z, float3(_43314));
                }
                else
                {
                    _43643 = _42783;
                }
                _43642 = _43643;
            }
            _42784 = _42783;
        }
        else
        {
            _42784 = _42779;
        }
        _42991 = _42784 * _41237;
    }
    else
    {
        _42991 = mix(mix(_42364, _41179, float3(_3565._m1.y)) + ((_3565._m5.xyz * _7522.xyz) * (float3(1.0) + in.m_7134.yzw)), _458._m7.xyz, float3(_42573));
    }
    float3 _43020;
    if (_458._m33.w > 0.5)
    {
        _43020 = _42991 / (float3(1.0) + _42991);
    }
    else
    {
        _43020 = _42991;
    }
    bool _7665 = _4495._m1.w > 0.5;
    bool _7671;
    if (_7665)
    {
        _7671 = _458._m33.w < 0.5;
    }
    else
    {
        _7671 = _7665;
    }
    float _43021;
    if (_7671)
    {
        _43021 = (-1.0) - fast::max(dot(_42996 * (1.0 - _42573), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _43021 = (in.m_6815.w * _3565._m0.w) * _40075.w;
    }
    out.m_7688 = float4(_43020, _43021);
    float2 _43313;
    do
    {
        if (in.m_7698.w <= 0.0)
        {
            _43313 = float2(0.0);
            break;
        }
        _43313 = ((in.m_7698.xy / float2(in.m_7698.w)) - (in.m_7697.xy / float2(in.m_7697.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7696 = _43313;
    return out;
}

