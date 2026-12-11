// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d3cf1f04075b6d4e
// glsl-fnv1a64: 2d33f3637186cf8f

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

struct _349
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

struct _1474
{
    uint _m0[1];
};

struct _1792
{
    uint4 _m0[1];
};

struct _3386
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

struct _4067
{
    float4 _m0[1024];
};

struct _4101
{
    float4 _m0[1024];
};

struct _4109
{
    float4 _m0[1024];
};

struct _4202
{
    uint4 _m0[1024];
};

struct _4223
{
    uint4 _m0[1024];
};

constant float3 _24448 = {};
constant float2 _24486 = {};
constant float4 _24501 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1865 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3100 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5750 [[color(0)]];
    float2 m_5758 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4076 [[user(locn0)]];
    float3 m_3457 [[user(locn1)]];
    float2 m_4442 [[user(locn2)]];
    float4 m_4475 [[user(locn3)]];
    float3 m_3490 [[user(locn4)]];
    float4 m_4804 [[user(locn5)]];
    float4 m_5759 [[user(locn6)]];
    float4 m_5760 [[user(locn7)]];
    float4 m_3462 [[user(locn8)]];
    float4 m_4495 [[user(locn9)]];
    float4 m_5108 [[user(locn10)]];
    float3 m_3596 [[user(locn11)]];
    float3 m_3598 [[user(locn12)]];
    float3 m_3600 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3386& _3388 [[buffer(2)]], constant _4067& _4069 [[buffer(3)]], constant _4101& _4103 [[buffer(4)]], constant _4109& _4111 [[buffer(5)]], constant _4202& _4204 [[buffer(6)]], constant _4223& _4225 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1792& _1794 [[buffer(21)]], const device _1474& _1476 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4466 [[texture(1)]], texture2d<float> _4883 [[texture(2)]], texture2d<float> _3852 [[texture(3)]], texture2d<float> _4389 [[texture(4)]], texture2d<float> _5600 [[texture(5)]], texture2d<float> _3043 [[texture(6)]], texture2d<float> _3144 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3045 [[sampler(1)]], sampler _3146 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4456 = float2(dot(_3388._m2.xy, in.m_4442) + _3388._m2.z, dot(_3388._m3.xy, in.m_4442) + _3388._m3.z);
    bool _4460 = _3388._m7.x > 0.0;
    float4 _24417;
    float3 _24435;
    float3 _24455;
    float2 _24474;
    float4 _24493;
    float2 _24518;
    float4 _24538;
    float2 _24565;
    float4 _24587;
    if (_4460)
    {
        float3 _5875 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * fast::normalize(in.m_3457));
        float3 _5881 = fast::max(abs(_5875) - float3(0.5), float3(0.0));
        float3 _5884 = _5881 * _5881;
        float3 _5896 = _5884 / float3(fast::max((_5884.x + _5884.y) + _5884.z, 9.9999999392252902907785028219223e-09));
        float3 _5899 = in.m_3490 * _3388._m7.x;
        float3 _5901 = dfdx(in.m_3490);
        float3 _5903 = _5901 * _3388._m7.x;
        float3 _5905 = dfdy(in.m_3490);
        float3 _5907 = _5905 * _3388._m7.x;
        bool _5966 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float2 _24405;
        if (_5966)
        {
            _24405 = _5899.yz;
        }
        else
        {
            _24405 = float2(_5899.z, -_5899.y);
        }
        float2 _5915 = _24405 + _3388._m7.zw;
        bool _5983 = _3388._m7.y > 1.5;
        float2 _24406;
        if (_5983)
        {
            _24406 = _5899.zx;
        }
        else
        {
            _24406 = _5899.xz;
        }
        float2 _5920 = _24406 + _3388._m7.zw;
        float2 _24407;
        if (_5966)
        {
            _24407 = _5899.yx;
        }
        else
        {
            _24407 = float2(_5899.x, -_5899.y);
        }
        float2 _5925 = _24407 + _3388._m7.zw;
        float2 _24408;
        if (_5966)
        {
            _24408 = _5903.yz;
        }
        else
        {
            _24408 = float2(_5903.z, -_5903.y);
        }
        float2 _24409;
        if (_5966)
        {
            _24409 = _5907.yz;
        }
        else
        {
            _24409 = float2(_5907.z, -_5907.y);
        }
        float4 _5936 = float4(_24408, _24409);
        float2 _24410;
        if (_5983)
        {
            _24410 = _5903.zx;
        }
        else
        {
            _24410 = _5903.xz;
        }
        float2 _24411;
        if (_5983)
        {
            _24411 = _5907.zx;
        }
        else
        {
            _24411 = _5907.xz;
        }
        float4 _5947 = float4(_24410, _24411);
        float2 _24412;
        if (_5966)
        {
            _24412 = _5903.yx;
        }
        else
        {
            _24412 = float2(_5903.x, -_5903.y);
        }
        float2 _24413;
        if (_5966)
        {
            _24413 = _5907.yx;
        }
        else
        {
            _24413 = float2(_5907.x, -_5907.y);
        }
        float4 _5958 = float4(_24412, _24413);
        float _6122 = _5896.x;
        float4 _24414;
        if (_6122 > 0.0)
        {
            _24414 = _4466.sample(_3045, _5915, gradient2d(_5936.xy, _5936.zw)) * _6122;
        }
        else
        {
            _24414 = float4(0.0);
        }
        float _6141 = _5896.y;
        float4 _24415;
        if (_6141 > 0.0)
        {
            _24415 = _24414 + (_4466.sample(_3045, _5920, gradient2d(_5947.xy, _5947.zw)) * _6141);
        }
        else
        {
            _24415 = _24414;
        }
        float _6160 = _5896.z;
        float4 _24416;
        if (_6160 > 0.0)
        {
            _24416 = _24415 + (_4466.sample(_3045, _5925, gradient2d(_5958.xy, _5958.zw)) * _6160);
        }
        else
        {
            _24416 = _24415;
        }
        _24587 = _5958;
        _24565 = _5925;
        _24538 = _5947;
        _24518 = _5920;
        _24493 = _5936;
        _24474 = _5915;
        _24455 = _5896;
        _24435 = _5875;
        _24417 = _24416;
    }
    else
    {
        _24587 = _24501;
        _24565 = _24486;
        _24538 = _24501;
        _24518 = _24486;
        _24493 = _24501;
        _24474 = _24486;
        _24455 = _24448;
        _24435 = _24448;
        _24417 = _4466.sample(_3045, _4456);
    }
    float3 _4499 = ((in.m_4475.xyz * _3388._m0.xyz) * _24417.xyz) * in.m_4495.xyz;
    float3 _24420;
    if (_3388._m1.x > 0.5)
    {
        float2 _4514 = floor(in.m_4076.xz * float2(0.5));
        _24420 = _4499 * ((mod(abs(_4514.x + _4514.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24420 = _4499;
    }
    float3 _24792;
    float _25381;
    float2 _25455;
    if (_3388._m3.w > 0.5)
    {
        float3 _6237;
        float2 _6244;
        float _24418;
        do
        {
            float3 _6208 = float4(_3388._m2.w, _3388._m3.w, 0.0, 0.0).xyy;
            float3 _6211 = floor(_6208 * float3(1.52587890625e-05));
            float3 _6216 = _6208 - (_6211 * 65536.0);
            float3 _6219 = floor(_6216 * float3(0.00390625));
            float3 _6227 = _6216 - (_6219 * 256.0);
            _6237 = (float3(_6227.x, _6219.x, _6211.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6244 = float2(_6227.y, _6219.y) * float2(0.0039215688593685626983642578125);
            float _6247 = _6211.y - 128.0;
            float _6253 = floor(_6247 * 0.03125) * 0.3333333432674407958984375;
            float3 _6259 = fast::normalize(in.m_3457);
            float _6263 = dot(_6259, in.m_3462.xyz);
            float _6275 = (_6263 / fast::max(length(in.m_3462.xyz - (_6259 * _6263)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6275) < (-2.0))
            {
                _24418 = 0.0;
                break;
            }
            float3 _6283 = in.m_3490 * (4.0 * exp2(mod(_6247, 32.0) * 0.3333333432674407958984375));
            float3 _6327 = floor(_6283);
            float3 _6330 = _6283 - _6327;
            float3 _6338 = (_6330 * _6330) * (float3(3.0) - (_6330 * 2.0));
            uint3 _6405 = uint3(int3(_6327));
            uint _6418 = (((_6405.x * 1597334677u) ^ (_6405.y * 3812015801u)) ^ (_6405.z * 2798796415u)) * 1597334677u;
            uint3 _6433 = uint3(int3(_6327 + float3(1.0, 0.0, 0.0)));
            uint _6446 = (((_6433.x * 1597334677u) ^ (_6433.y * 3812015801u)) ^ (_6433.z * 2798796415u)) * 1597334677u;
            float _6347 = _6338.x;
            uint3 _6461 = uint3(int3(_6327 + float3(0.0, 1.0, 0.0)));
            uint _6474 = (((_6461.x * 1597334677u) ^ (_6461.y * 3812015801u)) ^ (_6461.z * 2798796415u)) * 1597334677u;
            uint3 _6489 = uint3(int3(_6327 + float3(1.0, 1.0, 0.0)));
            uint _6502 = (((_6489.x * 1597334677u) ^ (_6489.y * 3812015801u)) ^ (_6489.z * 2798796415u)) * 1597334677u;
            float _6363 = _6338.y;
            uint3 _6517 = uint3(int3(_6327 + float3(0.0, 0.0, 1.0)));
            uint _6530 = (((_6517.x * 1597334677u) ^ (_6517.y * 3812015801u)) ^ (_6517.z * 2798796415u)) * 1597334677u;
            uint3 _6545 = uint3(int3(_6327 + float3(1.0, 0.0, 1.0)));
            uint _6558 = (((_6545.x * 1597334677u) ^ (_6545.y * 3812015801u)) ^ (_6545.z * 2798796415u)) * 1597334677u;
            uint3 _6573 = uint3(int3(_6327 + float3(0.0, 1.0, 1.0)));
            uint _6586 = (((_6573.x * 1597334677u) ^ (_6573.y * 3812015801u)) ^ (_6573.z * 2798796415u)) * 1597334677u;
            uint3 _6601 = uint3(int3(_6327 + float3(1.0)));
            uint _6614 = (((_6601.x * 1597334677u) ^ (_6601.y * 3812015801u)) ^ (_6601.z * 2798796415u)) * 1597334677u;
            float3 _6289 = (_6283 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6640 = floor(_6289);
            float3 _6643 = _6289 - _6640;
            float3 _6651 = (_6643 * _6643) * (float3(3.0) - (_6643 * 2.0));
            uint3 _6718 = uint3(int3(_6640));
            uint _6731 = (((_6718.x * 1597334677u) ^ (_6718.y * 3812015801u)) ^ (_6718.z * 2798796415u)) * 1597334677u;
            uint3 _6746 = uint3(int3(_6640 + float3(1.0, 0.0, 0.0)));
            uint _6759 = (((_6746.x * 1597334677u) ^ (_6746.y * 3812015801u)) ^ (_6746.z * 2798796415u)) * 1597334677u;
            float _6660 = _6651.x;
            uint3 _6774 = uint3(int3(_6640 + float3(0.0, 1.0, 0.0)));
            uint _6787 = (((_6774.x * 1597334677u) ^ (_6774.y * 3812015801u)) ^ (_6774.z * 2798796415u)) * 1597334677u;
            uint3 _6802 = uint3(int3(_6640 + float3(1.0, 1.0, 0.0)));
            uint _6815 = (((_6802.x * 1597334677u) ^ (_6802.y * 3812015801u)) ^ (_6802.z * 2798796415u)) * 1597334677u;
            float _6676 = _6651.y;
            uint3 _6830 = uint3(int3(_6640 + float3(0.0, 0.0, 1.0)));
            uint _6843 = (((_6830.x * 1597334677u) ^ (_6830.y * 3812015801u)) ^ (_6830.z * 2798796415u)) * 1597334677u;
            uint3 _6858 = uint3(int3(_6640 + float3(1.0, 0.0, 1.0)));
            uint _6871 = (((_6858.x * 1597334677u) ^ (_6858.y * 3812015801u)) ^ (_6858.z * 2798796415u)) * 1597334677u;
            uint3 _6886 = uint3(int3(_6640 + float3(0.0, 1.0, 1.0)));
            uint _6899 = (((_6886.x * 1597334677u) ^ (_6886.y * 3812015801u)) ^ (_6886.z * 2798796415u)) * 1597334677u;
            uint3 _6914 = uint3(int3(_6640 + float3(1.0)));
            uint _6927 = (((_6914.x * 1597334677u) ^ (_6914.y * 3812015801u)) ^ (_6914.z * 2798796415u)) * 1597334677u;
            float _6294 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6253);
            float _6298 = ((mix(mix(mix(float((_6418 ^ (_6418 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6446 ^ (_6446 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6347), mix(float((_6474 ^ (_6474 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6502 ^ (_6502 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6347), _6363), mix(mix(float((_6530 ^ (_6530 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6558 ^ (_6558 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6347), mix(float((_6586 ^ (_6586 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6614 ^ (_6614 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6347), _6363), _6338.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6731 ^ (_6731 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6759 ^ (_6759 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6660), mix(float((_6787 ^ (_6787 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6815 ^ (_6815 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6660), _6676), mix(mix(float((_6843 ^ (_6843 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6871 ^ (_6871 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6660), mix(float((_6899 ^ (_6899 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6927 ^ (_6927 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6660), _6676), _6651.z) * 0.3499999940395355224609375)) - 0.5;
            _24418 = smoothstep(-_6294, _6294, (_6275 + (-24.450000762939453125)) + (_6298 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6253)));
            break;
        } while(false);
        _25455 = _6244;
        _25381 = _24418;
        _24792 = mix(_24420, (in.m_4475.xyz * _6237) * mix(float3(1.0), _24417.xyz * 2.0, float3(0.5)), float3(_24418));
    }
    else
    {
        _25455 = float2(0.0);
        _25381 = 0.0;
        _24792 = _24420;
    }
    float3 _4556 = fast::normalize(in.m_3457);
    bool _4560 = _3388._m6.w < (-0.5);
    float3 _24424;
    float3 _24432;
    float4 _25264;
    if (_4560)
    {
        float4 _4570 = _4389.sample(_3045, in.m_4442);
        float3 _4580 = in.m_3462.xyz - (_4556 * dot(_4556, in.m_3462.xyz));
        float3 _24423;
        if (dot(_4580, _4580) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4588 = fast::normalize(_4580);
            _24423 = fast::normalize(((_4588 * ((_4570.x * 2.0) - 1.0)) + ((cross(_4556, _4588) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * ((_4570.y * 2.0) - 1.0))) + (_4556 * ((_4570.z * 2.0) - 1.0)));
        }
        else
        {
            _24423 = _4556;
        }
        float3 _24450;
        if (_4460)
        {
            _24450 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * _24423);
        }
        else
        {
            _24450 = _24435;
        }
        _25264 = _4570;
        _24432 = _24450;
        _24424 = _24423;
    }
    else
    {
        _25264 = float4(0.5, 0.5, 1.0, 1.0);
        _24432 = _24435;
        _24424 = _4556;
    }
    bool _4644 = _3388._m6.y > 0.5;
    float3 _24610;
    if (_4644 && _4460)
    {
        bool _6974 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float3 _6977 = sign(_24432 + float3(9.9999999747524270787835121154785e-07));
        float3 _24556;
        if (_24455.x > 0.0)
        {
            bool3 _6983 = bool3(_6974);
            float3 _6984 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6983);
            float3 _6987 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6983);
            float3 _6992 = float3(_6977.x, 0.0, 0.0);
            float4 _7105 = _3852.sample(_3045, _24474, gradient2d(_24493.xy, _24493.zw));
            float3 _24506;
            if (_3388._m6.z > 0.5)
            {
                float2 _24505;
                if (_3388._m6.z > 1.5)
                {
                    _24505 = _7105.xw;
                }
                else
                {
                    _24505 = _7105.xy;
                }
                float2 _7167 = (_24505 * 2.0) - float2(1.0);
                _24506 = float3(_7167, sqrt(fast::clamp(1.0 - dot(_7167, _7167), 0.0, 1.0)));
            }
            else
            {
                _24506 = (_7105.xyz * 2.0) - float3(1.0);
            }
            float2 _7189 = _24506.xy * _3388._m4.z;
            float3 _22949 = _24506;
            _22949.x = _7189.x;
            _22949.y = _7189.y;
            float3 _7117 = float3(dot(_24432, _6984), dot(_24432, _6987), dot(_24432, _6992)) + float3(0.0, 0.0, 1.0);
            float3 _7119 = _22949 * float3(-1.0, -1.0, 1.0);
            float3 _7130 = ((_7117 * dot(_7117, _7119)) / float3(_7117.z)) - _7119;
            _24556 = (((_6984 * _7130.x) + (_6987 * _7130.y)) + (_6992 * _7130.z)) * _24455.x;
        }
        else
        {
            _24556 = float3(0.0);
        }
        float3 _24605;
        if (_24455.y > 0.0)
        {
            bool3 _7008 = bool3(_3388._m7.y > 1.5);
            float3 _7009 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7008);
            float3 _7013 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7008);
            float3 _7018 = float3(0.0, _6977.y, 0.0);
            float4 _7210 = _3852.sample(_3045, _24518, gradient2d(_24538.xy, _24538.zw));
            float3 _24550;
            if (_3388._m6.z > 0.5)
            {
                float2 _24549;
                if (_3388._m6.z > 1.5)
                {
                    _24549 = _7210.xw;
                }
                else
                {
                    _24549 = _7210.xy;
                }
                float2 _7272 = (_24549 * 2.0) - float2(1.0);
                _24550 = float3(_7272, sqrt(fast::clamp(1.0 - dot(_7272, _7272), 0.0, 1.0)));
            }
            else
            {
                _24550 = (_7210.xyz * 2.0) - float3(1.0);
            }
            float2 _7294 = _24550.xy * _3388._m4.z;
            float3 _22960 = _24550;
            _22960.x = _7294.x;
            _22960.y = _7294.y;
            float3 _7222 = float3(dot(_24432, _7009), dot(_24432, _7013), dot(_24432, _7018)) + float3(0.0, 0.0, 1.0);
            float3 _7224 = _22960 * float3(-1.0, -1.0, 1.0);
            float3 _7235 = ((_7222 * dot(_7222, _7224)) / float3(_7222.z)) - _7224;
            _24605 = _24556 + ((((_7009 * _7235.x) + (_7013 * _7235.y)) + (_7018 * _7235.z)) * _24455.y);
        }
        else
        {
            _24605 = _24556;
        }
        float3 _24606;
        if (_24455.z > 0.0)
        {
            bool3 _7033 = bool3(_6974);
            float3 _7034 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7033);
            float3 _7037 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7033);
            float3 _7042 = float3(0.0, 0.0, _6977.z);
            float4 _7315 = _3852.sample(_3045, _24565, gradient2d(_24587.xy, _24587.zw));
            float3 _24599;
            if (_3388._m6.z > 0.5)
            {
                float2 _24598;
                if (_3388._m6.z > 1.5)
                {
                    _24598 = _7315.xw;
                }
                else
                {
                    _24598 = _7315.xy;
                }
                float2 _7377 = (_24598 * 2.0) - float2(1.0);
                _24599 = float3(_7377, sqrt(fast::clamp(1.0 - dot(_7377, _7377), 0.0, 1.0)));
            }
            else
            {
                _24599 = (_7315.xyz * 2.0) - float3(1.0);
            }
            float2 _7399 = _24599.xy * _3388._m4.z;
            float3 _22971 = _24599;
            _22971.x = _7399.x;
            _22971.y = _7399.y;
            float3 _7327 = float3(dot(_24432, _7034), dot(_24432, _7037), dot(_24432, _7042)) + float3(0.0, 0.0, 1.0);
            float3 _7329 = _22971 * float3(-1.0, -1.0, 1.0);
            float3 _7340 = ((_7327 * dot(_7327, _7329)) / float3(_7327.z)) - _7329;
            _24606 = _24605 + ((((_7034 * _7340.x) + (_7037 * _7340.y)) + (_7042 * _7340.z)) * _24455.z);
        }
        else
        {
            _24606 = _24605;
        }
        float3 _7063 = cross(in.m_3596, in.m_3598);
        _24610 = fast::normalize((float3x3(cross(in.m_3598, in.m_3600), cross(in.m_3600, in.m_3596), _7063) * _24606) * ((dot(_7063, in.m_3600) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24611;
        if (_4644)
        {
            float3 _4665 = in.m_3462.xyz - (_24424 * dot(_24424, in.m_3462.xyz));
            float3 _24612;
            if (dot(_4665, _4665) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4673 = fast::normalize(_4665);
                float4 _4688 = _3852.sample(_3045, _4456);
                float3 _24427;
                if (_3388._m6.z > 0.5)
                {
                    float2 _24426;
                    if (_3388._m6.z > 1.5)
                    {
                        _24426 = _4688.xw;
                    }
                    else
                    {
                        _24426 = _4688.xy;
                    }
                    float2 _4709 = (_24426 * 2.0) - float2(1.0);
                    _24427 = float3(_4709, sqrt(fast::clamp(1.0 - dot(_4709, _4709), 0.0, 1.0)));
                }
                else
                {
                    _24427 = (_4688.xyz * 2.0) - float3(1.0);
                }
                float2 _4731 = _24427.xy * _3388._m4.z;
                _24612 = fast::normalize(((_4673 * _4731.x) + ((cross(_24424, _4673) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * _4731.y)) + (_24424 * _24427.z));
            }
            else
            {
                _24612 = _24424;
            }
            _24611 = _24612;
        }
        else
        {
            _24611 = _24424;
        }
        _24610 = _24611;
    }
    bool _4754 = _3388._m5.w > 0.5;
    float _24607;
    if (_4754)
    {
        _24607 = fast::clamp(_3388._m1.z, 0.0, 1.0);
    }
    else
    {
        _24607 = 0.0;
    }
    bool _4772;
    if (_4754)
    {
        _4772 = !gl_FrontFacing;
    }
    else
    {
        _4772 = _4754;
    }
    float3 _24722;
    if (_4772 && (_24607 <= 0.0))
    {
        _24722 = -_24610;
    }
    else
    {
        _24722 = _24610;
    }
    float3 _4784 = fast::normalize(_351._m4.xyz);
    float3 _4790 = _351._m6.xyz - in.m_4076;
    float3 _4791 = fast::normalize(_4790);
    float3 _4796 = fast::normalize(_4784 + _4791);
    float3 _4802 = _4556 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4807 = in.m_4804.x > 0.5;
    float3 _25522;
    float _25574;
    if ((_351._m5.w > 0.5) && _4807)
    {
        float _7441;
        float _24690;
        float3 _24691;
        do
        {
            int _7433 = int(_351._m21.x);
            _7441 = dot(_351._m20.xyz, in.m_4076) + _351._m20.w;
            int _24613;
            _24613 = 0;
            for (;;)
            {
                bool _7447 = _24613 < (_7433 - 1);
                bool _7455;
                if (_7447)
                {
                    _7455 = _7441 > _351._m16[_24613];
                }
                else
                {
                    _7455 = _7447;
                }
                if (_7455)
                {
                    _24613++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7441 > _351._m16[_24613])
            {
                _24691 = float3(1.0);
                _24690 = 1.0;
                break;
            }
            float _7576;
            bool _7577;
            float _7473 = dot(_4802, _4784);
            float _7479 = sqrt(fast::max(1.0 - (_7473 * _7473), 0.0));
            float _24615;
            do
            {
                _7576 = _351._m25.z;
                _7577 = _7576 <= 0.0;
                if (_7577)
                {
                    _24615 = _351._m22.z;
                    break;
                }
                _24615 = fast::max(_351._m25.w * (length(float3(_351._m14[_24613][0].x, _351._m14[_24613][1].x, _351._m14[_24613][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24633;
            do
            {
                float4 _7634 = _351._m14[_24613] * float4(in.m_4076 + (_4802 * (_351._m18[_24613] * (1.0 + (_24615 * _7479)))), 1.0);
                float _7637 = _7634.x;
                bool _7638 = _7637 < 0.0;
                bool _7645;
                if (!_7638)
                {
                    _7645 = _7637 > 1.0;
                }
                else
                {
                    _7645 = _7638;
                }
                bool _7652;
                if (!_7645)
                {
                    _7652 = _7634.y < 0.0;
                }
                else
                {
                    _7652 = _7645;
                }
                bool _7659;
                if (!_7652)
                {
                    _7659 = _7634.y > 1.0;
                }
                else
                {
                    _7659 = _7652;
                }
                if (_7659)
                {
                    _24633 = 1.0;
                    break;
                }
                float2 _7672 = float2(float(_24613 & 1), float(_24613 >> 1)) * _351._m23.xy;
                float _7679 = fast::min(_7634.z, 1.0) - _351._m19[_24613];
                float2 _7702 = _7672 + (_7634.xy * _351._m23.xy);
                float2 _7715 = _351._m22.xy * 0.5;
                float4 _7728 = float4(_7672 + _7715, (_7672 + _351._m23.xy) - _7715);
                float _24631;
                do
                {
                    int _7745 = int(_7576);
                    if (_7745 > 0)
                    {
                        float2 _7779 = _351._m22.xy * _24615;
                        float _7781 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7789 = 1.0 / float(_7745);
                        float _24629;
                        float _24630;
                        float2 _24632;
                        _24632 = float2(cos(_7781), sin(_7781));
                        _24630 = 0.0;
                        _24629 = 0.0;
                        for (int _24628 = 0; _24628 < _7745; )
                        {
                            float _7800 = (float(_24628) + 0.5) * _7789;
                            float _7807 = 1.0 - (0.5 * _7800);
                            float2 _7817 = fast::clamp(_7702 + ((_24632 * sqrt(_7800)) * _7779), _7728.xy, _7728.zw);
                            _24632 = float2((_24632.x * (-0.7373688220977783203125)) - (_24632.y * 0.675490319728851318359375), (_24632.x * 0.675490319728851318359375) + (_24632.y * (-0.7373688220977783203125)));
                            _24630 += _7807;
                            _24629 += (_7807 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7817, _7679).xy, _7679));
                            _24628++;
                            continue;
                        }
                        _24631 = _24629 / _24630;
                        break;
                    }
                    float _24627;
                    do
                    {
                        int _7893 = int(_351._m22.z);
                        if (_7893 <= 0)
                        {
                            _24627 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7702, _7728.xy, _7728.zw), _7679).xy, _7679);
                            break;
                        }
                        float2 _7916 = (_7702 / _351._m22.xy) + float2(0.5);
                        float2 _7917 = floor(_7916);
                        float2 _7922 = _7916 - _7917;
                        float2 _7925 = _7917 - float2(0.5);
                        bool _7929 = _7893 == 1;
                        spvUnsafeArray<float2, 3> _7877;
                        spvUnsafeArray<float2, 3> _7878;
                        if (_7929)
                        {
                            float2 _7932 = _7922 * 2.0;
                            _7877[0] = float2(3.0) - _7932;
                            _7877[1] = float2(1.0) + _7932;
                            _7878[0] = ((float2(2.0) - _7922) / _7877[0]) - float2(1.0);
                            _7878[1] = (_7922 / _7877[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7959 = _7922 * 3.0;
                            _7877[0] = float2(4.0) - _7959;
                            _7877[1] = float2(7.0);
                            _7877[2] = float2(1.0) + _7959;
                            _7878[0] = ((float2(3.0) - (_7922 * 2.0)) / _7877[0]) - float2(2.0);
                            _7878[1] = (float2(3.0) + _7922) / _7877[1];
                            _7878[2] = (_7922 / _7877[2]) + float2(2.0);
                        }
                        int _26717 = _7929 ? 2 : 3;
                        int _24617;
                        float _24620;
                        _24620 = 0.0;
                        _24617 = 0;
                        float _24626;
                        for (; _24617 < _26717; _24620 = _24626, _24617++)
                        {
                            _24626 = _24620;
                            for (int _24623 = 0; _24623 < _26717; )
                            {
                                float2 _8021 = fast::clamp(_351._m22.xy * (_7925 + float2(_7878[_24623].x, _7878[_24617].y)), _7728.xy, _7728.zw);
                                _24626 += ((_7877[_24623].x * _7877[_24617].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8021, _7679).xy, _7679));
                                _24623++;
                                continue;
                            }
                        }
                        _24627 = _24620 * (_7929 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24631 = _24627;
                    break;
                } while(false);
                _24633 = _24631;
                break;
            } while(false);
            float3 _24685;
            float _24688;
            if (_7441 > _351._m17[_24613])
            {
                float _7515 = (_7441 - _351._m17[_24613]) / (_351._m16[_24613] - _351._m17[_24613]);
                int _7517 = _24613 + 1;
                float3 _24686;
                float _24689;
                if (_7517 < _7433)
                {
                    float _24644;
                    do
                    {
                        if (_7577)
                        {
                            _24644 = _351._m22.z;
                            break;
                        }
                        _24644 = fast::max(_351._m25.w * (length(float3(_351._m14[_7517][0].x, _351._m14[_7517][1].x, _351._m14[_7517][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24663;
                    do
                    {
                        float4 _8120 = _351._m14[_7517] * float4(in.m_4076 + (_4802 * (_351._m18[_7517] * (1.0 + (_24644 * _7479)))), 1.0);
                        float _8123 = _8120.x;
                        bool _8124 = _8123 < 0.0;
                        bool _8131;
                        if (!_8124)
                        {
                            _8131 = _8123 > 1.0;
                        }
                        else
                        {
                            _8131 = _8124;
                        }
                        bool _8138;
                        if (!_8131)
                        {
                            _8138 = _8120.y < 0.0;
                        }
                        else
                        {
                            _8138 = _8131;
                        }
                        bool _8145;
                        if (!_8138)
                        {
                            _8145 = _8120.y > 1.0;
                        }
                        else
                        {
                            _8145 = _8138;
                        }
                        if (_8145)
                        {
                            _24663 = 1.0;
                            break;
                        }
                        float2 _8158 = float2(float(_7517 & 1), float(_7517 >> 1)) * _351._m23.xy;
                        float _8165 = fast::min(_8120.z, 1.0) - _351._m19[_7517];
                        float2 _8188 = _8158 + (_8120.xy * _351._m23.xy);
                        float2 _8201 = _351._m22.xy * 0.5;
                        float4 _8214 = float4(_8158 + _8201, (_8158 + _351._m23.xy) - _8201);
                        float _24661;
                        do
                        {
                            int _8231 = int(_7576);
                            if (_8231 > 0)
                            {
                                float2 _8265 = _351._m22.xy * _24644;
                                float _8267 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8275 = 1.0 / float(_8231);
                                float _24659;
                                float _24660;
                                float2 _24662;
                                _24662 = float2(cos(_8267), sin(_8267));
                                _24660 = 0.0;
                                _24659 = 0.0;
                                for (int _24658 = 0; _24658 < _8231; )
                                {
                                    float _8286 = (float(_24658) + 0.5) * _8275;
                                    float _8293 = 1.0 - (0.5 * _8286);
                                    float2 _8303 = fast::clamp(_8188 + ((_24662 * sqrt(_8286)) * _8265), _8214.xy, _8214.zw);
                                    _24662 = float2((_24662.x * (-0.7373688220977783203125)) - (_24662.y * 0.675490319728851318359375), (_24662.x * 0.675490319728851318359375) + (_24662.y * (-0.7373688220977783203125)));
                                    _24660 += _8293;
                                    _24659 += (_8293 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8303, _8165).xy, _8165));
                                    _24658++;
                                    continue;
                                }
                                _24661 = _24659 / _24660;
                                break;
                            }
                            float _24657;
                            do
                            {
                                int _8379 = int(_351._m22.z);
                                if (_8379 <= 0)
                                {
                                    _24657 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8188, _8214.xy, _8214.zw), _8165).xy, _8165);
                                    break;
                                }
                                float2 _8402 = (_8188 / _351._m22.xy) + float2(0.5);
                                float2 _8403 = floor(_8402);
                                float2 _8408 = _8402 - _8403;
                                float2 _8411 = _8403 - float2(0.5);
                                bool _8415 = _8379 == 1;
                                spvUnsafeArray<float2, 3> _8363;
                                spvUnsafeArray<float2, 3> _8364;
                                if (_8415)
                                {
                                    float2 _8418 = _8408 * 2.0;
                                    _8363[0] = float2(3.0) - _8418;
                                    _8363[1] = float2(1.0) + _8418;
                                    _8364[0] = ((float2(2.0) - _8408) / _8363[0]) - float2(1.0);
                                    _8364[1] = (_8408 / _8363[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8445 = _8408 * 3.0;
                                    _8363[0] = float2(4.0) - _8445;
                                    _8363[1] = float2(7.0);
                                    _8363[2] = float2(1.0) + _8445;
                                    _8364[0] = ((float2(3.0) - (_8408 * 2.0)) / _8363[0]) - float2(2.0);
                                    _8364[1] = (float2(3.0) + _8408) / _8363[1];
                                    _8364[2] = (_8408 / _8363[2]) + float2(2.0);
                                }
                                int _26719 = _8415 ? 2 : 3;
                                int _24647;
                                float _24650;
                                _24650 = 0.0;
                                _24647 = 0;
                                float _24656;
                                for (; _24647 < _26719; _24650 = _24656, _24647++)
                                {
                                    _24656 = _24650;
                                    for (int _24653 = 0; _24653 < _26719; )
                                    {
                                        float2 _8507 = fast::clamp(_351._m22.xy * (_8411 + float2(_8364[_24653].x, _8364[_24647].y)), _8214.xy, _8214.zw);
                                        _24656 += ((_8363[_24653].x * _8363[_24647].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8507, _8165).xy, _8165));
                                        _24653++;
                                        continue;
                                    }
                                }
                                _24657 = _24650 * (_8415 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24661 = _24657;
                            break;
                        } while(false);
                        _24663 = _24661;
                        break;
                    } while(false);
                    _24689 = mix(_24633, _24663, _7515);
                    _24686 = mix(_955[_24613], _955[_7517], float3(_7515));
                }
                else
                {
                    _24689 = mix(_24633, 1.0, _7515);
                    _24686 = _955[_24613];
                }
                _24688 = _24689;
                _24685 = _24686;
            }
            else
            {
                _24688 = _24633;
                _24685 = _955[_24613];
            }
            _24691 = select(float3(1.0), _24685, bool3(_351._m22.w > 0.5));
            _24690 = _24688;
            break;
        } while(false);
        float _25575;
        if (_24690 > 0.0)
        {
            float _24771;
            do
            {
                float _8568 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24722, _4784));
                if ((_351._m21.y < 0.5) || (_8568 <= 0.0))
                {
                    _24771 = 1.0;
                    break;
                }
                int _8579 = int(_351._m24.w);
                int2 _8582 = int2(gl_FragCoord.xy);
                float2 _8589 = float2(_8582) / float2(float(1 << _8579));
                int2 _8593 = _8582 >> int2(_8579);
                int _8596 = int(_351._m21.y);
                float _8607 = (0.004999999888241291046142578125 * _7441) + 0.001000000047497451305389404296875;
                float _8609 = 0.100000001490116119384765625 * _7441;
                float _24749;
                float _24750;
                float _24751;
                _24751 = 0.0;
                _24750 = 255.0;
                _24749 = 0.0;
                float _24757;
                float _24762;
                float _24766;
                float _26558;
                int _24748 = -1;
                float _24758 = _8609;
                for (; _24748 <= 1; _24751 = _24762, _24750 = _26558, _24749 = _24766, _24748++, _24758 = _24757)
                {
                    _24766 = _24749;
                    _24762 = _24751;
                    _24757 = _24758;
                    _26558 = _24750;
                    float _26559;
                    float _26567;
                    float _26569;
                    float _26570;
                    for (int _24753 = -1; _24753 <= 1; _24766 = _26570, _24762 = _26569, _24757 = _26567, _24753++, _26558 = _26559)
                    {
                        int2 _8624 = _8593 + int2(_24753, _24748);
                        int _8626 = _8624.x;
                        bool _8627 = _8626 < 0;
                        bool _8634;
                        if (!_8627)
                        {
                            _8634 = _8624.y < 0;
                        }
                        else
                        {
                            _8634 = _8627;
                        }
                        bool _8642;
                        if (!_8634)
                        {
                            _8642 = _8626 >= _8596;
                        }
                        else
                        {
                            _8642 = _8634;
                        }
                        if (_8642)
                        {
                            _26570 = _24766;
                            _26569 = _24762;
                            _26567 = _24757;
                            _26559 = _26558;
                            continue;
                        }
                        float2 _8651 = fast::max(float2(1.5) - abs(_8589 - float2(_8624)), float2(0.0));
                        float _8656 = _8651.x * _8651.y;
                        int _8663 = (_8624.y * _8596) + _8626;
                        float _8671 = abs(as_type<float>(_1476._m0[_8663] & 4294967040u) - _7441);
                        bool _8674 = _8671 < _24757;
                        float _26562;
                        if (_8674)
                        {
                            _26562 = float(_1476._m0[_8663] & 255u);
                        }
                        else
                        {
                            _26562 = _26558;
                        }
                        float _26722 = _8674 ? _8671 : _24757;
                        if ((_8656 <= 0.0) || (_8671 > _8607))
                        {
                            _26570 = _24766;
                            _26569 = _24762;
                            _26567 = _26722;
                            _26559 = _26562;
                            continue;
                        }
                        _26570 = _24766 + _8656;
                        _26569 = _24762 + (_8656 * float(_1476._m0[_8663] & 255u));
                        _26567 = _26722;
                        _26559 = _26562;
                    }
                }
                float _24752;
                if (_24749 > 0.0)
                {
                    _24752 = _24751 / (255.0 * _24749);
                }
                else
                {
                    _24752 = _24750 * 0.0039215688593685626983642578125;
                }
                _24771 = mix(1.0, _24752, _8568);
                break;
            } while(false);
            _25575 = _24690 * _24771;
        }
        else
        {
            _25575 = _24690;
        }
        _25574 = _25575;
        _25522 = _24792 * _24691;
    }
    else
    {
        _25574 = 1.0;
        _25522 = _24792;
    }
    float3 _4846 = _351._m5.xyz * _351._m4.w;
    bool _4850 = _3388._m6.w > 0.5;
    float _25211;
    if (_4850)
    {
        _25211 = 1.0;
    }
    else
    {
        float4 _25210;
        if (_4460)
        {
            float4 _25104;
            if (_24455.x > 0.0)
            {
                _25104 = _4389.sample(_3045, _24474, gradient2d(_24493.xy, _24493.zw)) * _24455.x;
            }
            else
            {
                _25104 = float4(0.0);
            }
            float4 _25208;
            if (_24455.y > 0.0)
            {
                _25208 = _25104 + (_4389.sample(_3045, _24518, gradient2d(_24538.xy, _24538.zw)) * _24455.y);
            }
            else
            {
                _25208 = _25104;
            }
            float4 _25209;
            if (_24455.z > 0.0)
            {
                _25209 = _25208 + (_4389.sample(_3045, _24565, gradient2d(_24587.xy, _24587.zw)) * _24455.z);
            }
            else
            {
                _25209 = _25208;
            }
            _25210 = _25209;
        }
        else
        {
            _25210 = _4389.sample(_3045, _4456);
        }
        _25211 = 1.0 + (_3388._m4.w * (_25210.x - 1.0));
    }
    float _25318;
    if (_4560)
    {
        float4 _25250;
        if (_4460)
        {
            float4 _25236;
            if (_24455.x > 0.0)
            {
                _25236 = _4883.sample(_3045, _24474, gradient2d(_24493.xy, _24493.zw)) * _24455.x;
            }
            else
            {
                _25236 = float4(0.0);
            }
            float4 _25248;
            if (_24455.y > 0.0)
            {
                _25248 = _25236 + (_4883.sample(_3045, _24518, gradient2d(_24538.xy, _24538.zw)) * _24455.y);
            }
            else
            {
                _25248 = _25236;
            }
            float4 _25249;
            if (_24455.z > 0.0)
            {
                _25249 = _25248 + (_4883.sample(_3045, _24565, gradient2d(_24587.xy, _24587.zw)) * _24455.z);
            }
            else
            {
                _25249 = _25248;
            }
            _25250 = _25249;
        }
        else
        {
            _25250 = _4883.sample(_3045, _4456);
        }
        _25318 = (1.0 + (_3388._m4.w * (_25250.x - 1.0))) * _25264.w;
    }
    else
    {
        _25318 = _25211;
    }
    float _4902 = abs(in.m_3462.w);
    float _25677;
    if (_4902 > 0.0)
    {
        _25677 = _25318 * fast::min(_4902, 1.0);
    }
    else
    {
        _25677 = _25318;
    }
    float3 _26260;
    if (!_4754)
    {
        float _4918 = dot(_24722, _4784);
        bool _4943 = _351._m29.x > 0.5;
        float3 _26235;
        if (_4943)
        {
            float _8903 = (_351._m29.z * _24722.x) - (_351._m29.w * _24722.z);
            float _8916 = (_351._m29.w * _24722.x) + (_351._m29.z * _24722.z);
            float _8934 = 1.09254801273345947265625 * _8903;
            spvUnsafeArray<float, 9> _22849 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24722.y, 0.48860299587249755859375 * _8916, 0.48860299587249755859375 * _8903, _8934 * _24722.y, (1.09254801273345947265625 * _24722.y) * _8916, 0.3153919875621795654296875 * (((3.0 * _8916) * _8916) - 1.0), _8934 * _8916, 0.546274006366729736328125 * ((_8903 * _8903) - (_24722.y * _24722.y)) });
            spvUnsafeArray<float, 9> _8848 = _22849;
            float3 _26234;
            _26234 = float3(0.0);
            for (int _26233 = 0; _26233 < 9; )
            {
                _26234 += (_3043.read(uint2((int2(496, 256) + int2(_26233, 0))), 0).xyz * _8848[_26233]);
                _26233++;
                continue;
            }
            _26235 = fast::max(_26234, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26235 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24722.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4968 = (_25522 * ((_26235 * _25677) + ((_4846 * fast::max(_4918, 0.0)) * _25574))) + ((_4846 * ((powr(fast::max(dot(_24722, _4796), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _4918))) * _25574);
        float3 _26262;
        if (_351._m34.y > 0.5)
        {
            float3 _26246;
            if (_4943)
            {
                float _9049 = (_351._m29.z * _24722.x) - (_351._m29.w * _24722.z);
                float _9062 = (_351._m29.w * _24722.x) + (_351._m29.z * _24722.z);
                float _9080 = 1.09254801273345947265625 * _9049;
                spvUnsafeArray<float, 9> _22830 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24722.y, 0.48860299587249755859375 * _9062, 0.48860299587249755859375 * _9049, _9080 * _24722.y, (1.09254801273345947265625 * _24722.y) * _9062, 0.3153919875621795654296875 * (((3.0 * _9062) * _9062) - 1.0), _9080 * _9062, 0.546274006366729736328125 * ((_9049 * _9049) - (_24722.y * _24722.y)) });
                spvUnsafeArray<float, 9> _8994 = _22830;
                float3 _26245;
                _26245 = float3(0.0);
                for (int _26244 = 0; _26244 < 9; )
                {
                    _26245 += (_3043.read(uint2((int2(496, 256) + int2(_26244, 0))), 0).xyz * _8994[_26244]);
                    _26244++;
                    continue;
                }
                _26246 = fast::max(_26245, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26246 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24722.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9257 = int(_351._m34.y);
            int _9260 = int(_351._m34.x);
            float3 _26252;
            _26252 = _26246;
            float3 _26601;
            for (int _26251 = 0; _26251 < _9257; _26252 = _26601, _26251++)
            {
                int _9272 = 8 * (_9260 + _26251);
                float4 _9481 = as_type<float4>(_1794._m0[_9272 + 3]);
                float4 _9525 = as_type<float4>(_1794._m0[_9272]);
                float4 _9531 = as_type<float4>(_1794._m0[_9272 + 1]);
                float4 _9537 = as_type<float4>(_1794._m0[_9272 + 2]);
                float3 _9499 = _9525.xyz;
                float _9503 = _9525.w;
                float3 _9506 = _9531.xyz;
                float _9510 = _9531.w;
                float3 _9513 = _9537.xyz;
                float _9517 = _9537.w;
                float3 _9519 = float3(dot(_9499, in.m_4076) + _9503, dot(_9506, in.m_4076) + _9510, dot(_9513, in.m_4076) + _9517);
                float3 _9281 = _9481.xyz;
                float _9283 = _9481.w;
                float _26551;
                do
                {
                    float3 _9549 = _9281 - abs(_9519);
                    float _9557 = fast::min(_9549.x, fast::min(_9549.y, _9549.z));
                    if (_9557 <= 0.0)
                    {
                        _26551 = 0.0;
                        break;
                    }
                    if (_9283 <= 0.0)
                    {
                        _26551 = 1.0;
                        break;
                    }
                    float _9569 = fast::min(_9557 / _9283, 1.0);
                    _26551 = (_9569 * _9569) * (3.0 - (2.0 * _9569));
                    break;
                } while(false);
                if (_26551 <= 0.0)
                {
                    _26601 = _26252;
                    continue;
                }
                float3 _9292 = as_type<float4>(_1794._m0[_9272 + 4]).xyz;
                float4 _9590 = as_type<float4>(_1794._m0[_9272 + 5]);
                int _9596 = int(((device uint*)&_1794._m0[_9272 + 6])[0u]);
                float _9606 = dot(_9499, _24722);
                float _9612 = dot(_9506, _24722);
                float _9618 = dot(_9513, _24722);
                float3 _9619 = float3(_9606, _9612, _9618);
                float3 _9312 = (in.m_4076 + (_24722 * _9590.x)) + (_4791 * _9590.y);
                float3 _9331 = fast::clamp((((float3(dot(_9499, _9312) + _9503, dot(_9506, _9312) + _9510, dot(_9513, _9312) + _9517) + _9281) / fast::max(_9281 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9292) - float3(0.5), float3(0.0), _9292 - float3(1.0));
                int3 _9333 = int3(_9292);
                int3 _9340 = min(int3(_9331), max((_9333 - int3(2)), int3(0)));
                float3 _9344 = _9331 - float3(_9340);
                float _9699 = 0.48860299587249755859375 * _9612;
                float _9702 = 0.48860299587249755859375 * _9618;
                float _9705 = 0.48860299587249755859375 * _9606;
                float _9710 = 1.09254801273345947265625 * _9606;
                float _9713 = _9710 * _9612;
                float _9719 = (1.09254801273345947265625 * _9612) * _9618;
                float _9727 = 0.3153919875621795654296875 * (((3.0 * _9618) * _9618) - 1.0);
                float _9733 = _9710 * _9618;
                float _9747 = 0.546274006366729736328125 * ((_9606 * _9606) - (_9612 * _9612));
                int3 _9766 = _9333 - int3(1);
                int3 _9767 = min(_9340, _9766);
                int _9772 = _9333.x;
                int _9776 = _9333.y;
                int _9784 = _9596 + ((_9767.x + (_9772 * (_9767.y + (_9776 * _9767.z)))) * 4);
                float3 _9787 = float3(1.0) - _9344;
                float3 _9805 = (((((float3(_9767) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _9815 = dot(_9805 * rsqrt(fast::max(dot(_9805, _9805), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                float _9818 = _9787.x;
                float _9820 = _9787.y;
                float _9821 = _9818 * _9820;
                float _9823 = _9787.z;
                int _9847 = _9784 + 3;
                float _9833 = ((_9821 * _9823) * ((0.25 * (_9815 * _9815)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_9847])[1u])).y > 0.5);
                int _9877 = _9784 + 1;
                int _9881 = _9784 + 2;
                float2 _9893 = float2(as_type<half2>(_1794._m0[_9784].y));
                float2 _9902 = float2(as_type<half2>(_1794._m0[_9877].x));
                float2 _9911 = float2(as_type<half2>(_1794._m0[_9877].w));
                float2 _9920 = float2(as_type<half2>(_1794._m0[_9881].z));
                float3 _10008 = (((((((float3(float2(as_type<half2>(_1794._m0[_9784].x)), _9893.x) * 0.2820949852466583251953125) + (float3(_9893.y, float2(as_type<half2>(_1794._m0[_9784].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_9784].w)), _9902.x) * _9702)) + (float3(_9902.y, float2(as_type<half2>(_1794._m0[_9877].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_9877].z)), _9911.x) * _9713)) + (float3(_9911.y, float2(as_type<half2>(_1794._m0[_9881].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_9881].y)), _9920.x) * _9727)) + (float3(_9920.y, float2(as_type<half2>(_1794._m0[_9881].w))) * _9733);
                int3 _10036 = min((_9340 + int3(1, 0, 0)), _9766);
                int _10053 = _9596 + ((_10036.x + (_9772 * (_10036.y + (_9776 * _10036.z)))) * 4);
                float3 _10074 = (((((float3(_10036) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _10084 = dot(_10074 * rsqrt(fast::max(dot(_10074, _10074), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                float _10090 = _9344.x * _9820;
                int _10116 = _10053 + 3;
                float _10102 = ((_10090 * _9823) * ((0.25 * (_10084 * _10084)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10116])[1u])).y > 0.5);
                int _10146 = _10053 + 1;
                int _10150 = _10053 + 2;
                float2 _10162 = float2(as_type<half2>(_1794._m0[_10053].y));
                float2 _10171 = float2(as_type<half2>(_1794._m0[_10146].x));
                float2 _10180 = float2(as_type<half2>(_1794._m0[_10146].w));
                float2 _10189 = float2(as_type<half2>(_1794._m0[_10150].z));
                float3 _10277 = (((((((float3(float2(as_type<half2>(_1794._m0[_10053].x)), _10162.x) * 0.2820949852466583251953125) + (float3(_10162.y, float2(as_type<half2>(_1794._m0[_10053].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10053].w)), _10171.x) * _9702)) + (float3(_10171.y, float2(as_type<half2>(_1794._m0[_10146].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_10146].z)), _10180.x) * _9713)) + (float3(_10180.y, float2(as_type<half2>(_1794._m0[_10150].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_10150].y)), _10189.x) * _9727)) + (float3(_10189.y, float2(as_type<half2>(_1794._m0[_10150].w))) * _9733);
                int3 _10305 = min((_9340 + int3(0, 1, 0)), _9766);
                int _10322 = _9596 + ((_10305.x + (_9772 * (_10305.y + (_9776 * _10305.z)))) * 4);
                float3 _10343 = (((((float3(_10305) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _10353 = dot(_10343 * rsqrt(fast::max(dot(_10343, _10343), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                float _10359 = _9818 * _9344.y;
                int _10385 = _10322 + 3;
                float _10371 = ((_10359 * _9823) * ((0.25 * (_10353 * _10353)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10385])[1u])).y > 0.5);
                int _10415 = _10322 + 1;
                int _10419 = _10322 + 2;
                float2 _10431 = float2(as_type<half2>(_1794._m0[_10322].y));
                float2 _10440 = float2(as_type<half2>(_1794._m0[_10415].x));
                float2 _10449 = float2(as_type<half2>(_1794._m0[_10415].w));
                float2 _10458 = float2(as_type<half2>(_1794._m0[_10419].z));
                float3 _10546 = (((((((float3(float2(as_type<half2>(_1794._m0[_10322].x)), _10431.x) * 0.2820949852466583251953125) + (float3(_10431.y, float2(as_type<half2>(_1794._m0[_10322].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10322].w)), _10440.x) * _9702)) + (float3(_10440.y, float2(as_type<half2>(_1794._m0[_10415].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_10415].z)), _10449.x) * _9713)) + (float3(_10449.y, float2(as_type<half2>(_1794._m0[_10419].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_10419].y)), _10458.x) * _9727)) + (float3(_10458.y, float2(as_type<half2>(_1794._m0[_10419].w))) * _9733);
                int3 _10574 = min((_9340 + int3(1, 1, 0)), _9766);
                int _10591 = _9596 + ((_10574.x + (_9772 * (_10574.y + (_9776 * _10574.z)))) * 4);
                float3 _10612 = (((((float3(_10574) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _10622 = dot(_10612 * rsqrt(fast::max(dot(_10612, _10612), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                float _10628 = _9344.x * _9344.y;
                int _10654 = _10591 + 3;
                float _10640 = ((_10628 * _9823) * ((0.25 * (_10622 * _10622)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10654])[1u])).y > 0.5);
                int _10684 = _10591 + 1;
                int _10688 = _10591 + 2;
                float2 _10700 = float2(as_type<half2>(_1794._m0[_10591].y));
                float2 _10709 = float2(as_type<half2>(_1794._m0[_10684].x));
                float2 _10718 = float2(as_type<half2>(_1794._m0[_10684].w));
                float2 _10727 = float2(as_type<half2>(_1794._m0[_10688].z));
                float3 _10815 = (((((((float3(float2(as_type<half2>(_1794._m0[_10591].x)), _10700.x) * 0.2820949852466583251953125) + (float3(_10700.y, float2(as_type<half2>(_1794._m0[_10591].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10591].w)), _10709.x) * _9702)) + (float3(_10709.y, float2(as_type<half2>(_1794._m0[_10684].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_10684].z)), _10718.x) * _9713)) + (float3(_10718.y, float2(as_type<half2>(_1794._m0[_10688].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_10688].y)), _10727.x) * _9727)) + (float3(_10727.y, float2(as_type<half2>(_1794._m0[_10688].w))) * _9733);
                int3 _10843 = min((_9340 + int3(0, 0, 1)), _9766);
                int _10860 = _9596 + ((_10843.x + (_9772 * (_10843.y + (_9776 * _10843.z)))) * 4);
                float3 _10881 = (((((float3(_10843) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _10891 = dot(_10881 * rsqrt(fast::max(dot(_10881, _10881), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                int _10923 = _10860 + 3;
                float _10909 = ((_9821 * _9344.z) * ((0.25 * (_10891 * _10891)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10923])[1u])).y > 0.5);
                int _10953 = _10860 + 1;
                int _10957 = _10860 + 2;
                float2 _10969 = float2(as_type<half2>(_1794._m0[_10860].y));
                float2 _10978 = float2(as_type<half2>(_1794._m0[_10953].x));
                float2 _10987 = float2(as_type<half2>(_1794._m0[_10953].w));
                float2 _10996 = float2(as_type<half2>(_1794._m0[_10957].z));
                float3 _11084 = (((((((float3(float2(as_type<half2>(_1794._m0[_10860].x)), _10969.x) * 0.2820949852466583251953125) + (float3(_10969.y, float2(as_type<half2>(_1794._m0[_10860].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10860].w)), _10978.x) * _9702)) + (float3(_10978.y, float2(as_type<half2>(_1794._m0[_10953].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_10953].z)), _10987.x) * _9713)) + (float3(_10987.y, float2(as_type<half2>(_1794._m0[_10957].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_10957].y)), _10996.x) * _9727)) + (float3(_10996.y, float2(as_type<half2>(_1794._m0[_10957].w))) * _9733);
                float4 _9411 = (((float4((_10008 + (float3(float2(as_type<half2>(_1794._m0[_9847].x)), float2(as_type<half2>(_1794._m0[_9847].y)).x) * _9747)) * _9833, _9833) + float4((_10277 + (float3(float2(as_type<half2>(_1794._m0[_10116].x)), float2(as_type<half2>(_1794._m0[_10116].y)).x) * _9747)) * _10102, _10102)) + float4((_10546 + (float3(float2(as_type<half2>(_1794._m0[_10385].x)), float2(as_type<half2>(_1794._m0[_10385].y)).x) * _9747)) * _10371, _10371)) + float4((_10815 + (float3(float2(as_type<half2>(_1794._m0[_10654].x)), float2(as_type<half2>(_1794._m0[_10654].y)).x) * _9747)) * _10640, _10640)) + float4((_11084 + (float3(float2(as_type<half2>(_1794._m0[_10923].x)), float2(as_type<half2>(_1794._m0[_10923].y)).x) * _9747)) * _10909, _10909);
                int3 _11112 = min((_9340 + int3(1, 0, 1)), _9766);
                int _11129 = _9596 + ((_11112.x + (_9772 * (_11112.y + (_9776 * _11112.z)))) * 4);
                float3 _11150 = (((((float3(_11112) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _11160 = dot(_11150 * rsqrt(fast::max(dot(_11150, _11150), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                int _11192 = _11129 + 3;
                float _11178 = ((_10090 * _9344.z) * ((0.25 * (_11160 * _11160)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11192])[1u])).y > 0.5);
                int _11222 = _11129 + 1;
                int _11226 = _11129 + 2;
                float2 _11238 = float2(as_type<half2>(_1794._m0[_11129].y));
                float2 _11247 = float2(as_type<half2>(_1794._m0[_11222].x));
                float2 _11256 = float2(as_type<half2>(_1794._m0[_11222].w));
                float2 _11265 = float2(as_type<half2>(_1794._m0[_11226].z));
                float3 _11353 = (((((((float3(float2(as_type<half2>(_1794._m0[_11129].x)), _11238.x) * 0.2820949852466583251953125) + (float3(_11238.y, float2(as_type<half2>(_1794._m0[_11129].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11129].w)), _11247.x) * _9702)) + (float3(_11247.y, float2(as_type<half2>(_1794._m0[_11222].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_11222].z)), _11256.x) * _9713)) + (float3(_11256.y, float2(as_type<half2>(_1794._m0[_11226].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_11226].y)), _11265.x) * _9727)) + (float3(_11265.y, float2(as_type<half2>(_1794._m0[_11226].w))) * _9733);
                int3 _11381 = min((_9340 + int3(0, 1, 1)), _9766);
                int _11398 = _9596 + ((_11381.x + (_9772 * (_11381.y + (_9776 * _11381.z)))) * 4);
                float3 _11419 = (((((float3(_11381) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _11429 = dot(_11419 * rsqrt(fast::max(dot(_11419, _11419), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                int _11461 = _11398 + 3;
                float _11447 = ((_10359 * _9344.z) * ((0.25 * (_11429 * _11429)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11461])[1u])).y > 0.5);
                int _11491 = _11398 + 1;
                int _11495 = _11398 + 2;
                float2 _11507 = float2(as_type<half2>(_1794._m0[_11398].y));
                float2 _11516 = float2(as_type<half2>(_1794._m0[_11491].x));
                float2 _11525 = float2(as_type<half2>(_1794._m0[_11491].w));
                float2 _11534 = float2(as_type<half2>(_1794._m0[_11495].z));
                float3 _11622 = (((((((float3(float2(as_type<half2>(_1794._m0[_11398].x)), _11507.x) * 0.2820949852466583251953125) + (float3(_11507.y, float2(as_type<half2>(_1794._m0[_11398].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11398].w)), _11516.x) * _9702)) + (float3(_11516.y, float2(as_type<half2>(_1794._m0[_11491].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_11491].z)), _11525.x) * _9713)) + (float3(_11525.y, float2(as_type<half2>(_1794._m0[_11495].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_11495].y)), _11534.x) * _9727)) + (float3(_11534.y, float2(as_type<half2>(_1794._m0[_11495].w))) * _9733);
                int3 _11650 = min((_9340 + int3(1)), _9766);
                int _11667 = _9596 + ((_11650.x + (_9772 * (_11650.y + (_9776 * _11650.z)))) * 4);
                float3 _11688 = (((((float3(_11650) + float3(0.5)) / _9292) * _9281) * 2.0) - _9281) - _9519;
                float _11698 = dot(_11688 * rsqrt(fast::max(dot(_11688, _11688), 1.0000000133514319600180897396058e-10)), _9619) + 1.0;
                int _11730 = _11667 + 3;
                float _11716 = ((_10628 * _9344.z) * ((0.25 * (_11698 * _11698)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11730])[1u])).y > 0.5);
                int _11760 = _11667 + 1;
                int _11764 = _11667 + 2;
                float2 _11776 = float2(as_type<half2>(_1794._m0[_11667].y));
                float2 _11785 = float2(as_type<half2>(_1794._m0[_11760].x));
                float2 _11794 = float2(as_type<half2>(_1794._m0[_11760].w));
                float2 _11803 = float2(as_type<half2>(_1794._m0[_11764].z));
                float3 _11891 = (((((((float3(float2(as_type<half2>(_1794._m0[_11667].x)), _11776.x) * 0.2820949852466583251953125) + (float3(_11776.y, float2(as_type<half2>(_1794._m0[_11667].z))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11667].w)), _11785.x) * _9702)) + (float3(_11785.y, float2(as_type<half2>(_1794._m0[_11760].y))) * _9705)) + (float3(float2(as_type<half2>(_1794._m0[_11760].z)), _11794.x) * _9713)) + (float3(_11794.y, float2(as_type<half2>(_1794._m0[_11764].x))) * _9719)) + (float3(float2(as_type<half2>(_1794._m0[_11764].y)), _11803.x) * _9727)) + (float3(_11803.y, float2(as_type<half2>(_1794._m0[_11764].w))) * _9733);
                float4 _9450 = ((_9411 + float4((_11353 + (float3(float2(as_type<half2>(_1794._m0[_11192].x)), float2(as_type<half2>(_1794._m0[_11192].y)).x) * _9747)) * _11178, _11178)) + float4((_11622 + (float3(float2(as_type<half2>(_1794._m0[_11461].x)), float2(as_type<half2>(_1794._m0[_11461].y)).x) * _9747)) * _11447, _11447)) + float4((_11891 + (float3(float2(as_type<half2>(_1794._m0[_11730].x)), float2(as_type<half2>(_1794._m0[_11730].y)).x) * _9747)) * _11716, _11716);
                float _9454 = _9450.w;
                float3 _26602;
                if (_9454 > 9.9999997473787516355514526367188e-06)
                {
                    _26602 = mix(_26252, (fast::max(_9450.xyz, float3(0.0)) / float3(_9454)) * _9590.z, float3(_26551));
                }
                else
                {
                    _26602 = _26252;
                }
                _26601 = _26602;
            }
            _26262 = _4968 + ((_25522 * (_26252 - _26246)) * _25677);
        }
        else
        {
            _26262 = _4968;
        }
        float3 _26261;
        if (_351._m13.w > 0.5)
        {
            float2 _11929 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11957 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11929.y) * _351._m13.x) + _11929.x);
            uint _11959 = _11957 >> uint(2);
            uint _11961 = _11957 & 3u;
            uint _11965 = _4204._m0[_11959][_11961] & 65535u;
            uint _11967 = _4204._m0[_11959][_11961] >> uint(16);
            float3 _26263;
            _26263 = _26262;
            float3 _5085;
            spvUnsafeArray<float2, 3> _12531;
            spvUnsafeArray<float2, 3> _12532;
            spvUnsafeArray<float2, 3> _12894;
            spvUnsafeArray<float2, 3> _12895;
            for (uint _26259 = _11965; _26259 < (_11965 + _11967); _26263 = _5085, _26259++)
            {
                uint _11973 = _26259 / 3u;
                uint _11986 = (_4225._m0[_11973 >> uint(2)][_11973 & 3u] >> ((_26259 - (_11973 * 3u)) * 10u)) & 1023u;
                float3 _12003 = _4069._m0[_11986].xyz - in.m_4076;
                float _12006 = dot(_12003, _12003);
                float _12010 = _12006 * _4069._m0[_11986].w;
                float _12015 = fast::clamp(1.0 - (_12010 * _12010), 0.0, 1.0);
                float3 _12020 = _12003 * rsqrt(fast::max(_12006, 9.9999999392252902907785028219223e-09));
                float _12038 = fast::clamp((dot(-_12020, _4111._m0[_11986].xyz) * _4103._m0[_11986].w) + _4111._m0[_11986].w, 0.0, 1.0);
                float3 _12051 = _4103._m0[_11986].xyz * ((((_12015 * _12015) * _12038) * _12038) / fast::max(_12006, 9.9999997473787516355514526367188e-05));
                float3 _26508;
                if (_4807)
                {
                    float _26445;
                    do
                    {
                        uint _12089 = uint(_351._m21.z);
                        if (_11986 < _12089)
                        {
                            float _12111 = _351._m26[_11986].z * fast::max((_351._m15[_11986] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _12135 = _351._m15[_11986] * float4((in.m_4076 + (_4802 * (_12111 * _351._m25.x))) + (_12020 * (_12111 * _351._m25.y)), 1.0);
                            float _12137 = _12135.w;
                            if (_12137 <= 0.0)
                            {
                                _26445 = 1.0;
                                break;
                            }
                            float3 _12146 = _12135.xyz / float3(_12137);
                            float _12148 = _12146.x;
                            bool _12149 = _12148 < 0.0;
                            bool _12156;
                            if (!_12149)
                            {
                                _12156 = _12148 > 1.0;
                            }
                            else
                            {
                                _12156 = _12149;
                            }
                            bool _12163;
                            if (!_12156)
                            {
                                _12163 = _12146.y < 0.0;
                            }
                            else
                            {
                                _12163 = _12156;
                            }
                            bool _12170;
                            if (!_12163)
                            {
                                _12170 = _12146.y > 1.0;
                            }
                            else
                            {
                                _12170 = _12163;
                            }
                            bool _12177;
                            if (!_12170)
                            {
                                _12177 = _12146.z > 1.0;
                            }
                            else
                            {
                                _12177 = _12170;
                            }
                            if (_12177)
                            {
                                _26445 = 1.0;
                                break;
                            }
                            float _12183 = _12146.z;
                            float2 _12356 = _351._m26[_11986].xy + (_12146.xy * _351._m23.zw);
                            float2 _12369 = _351._m22.xy * 0.5;
                            float4 _12382 = float4(_351._m26[_11986].xy + _12369, (_351._m26[_11986].xy + _351._m23.zw) - _12369);
                            float _26443;
                            do
                            {
                                int _12399 = int(_351._m25.z);
                                if (_12399 > 0)
                                {
                                    float2 _12433 = _351._m22.xy * _351._m25.w;
                                    float _12435 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12443 = 1.0 / float(_12399);
                                    float _26441;
                                    float _26442;
                                    float2 _26444;
                                    _26444 = float2(cos(_12435), sin(_12435));
                                    _26442 = 0.0;
                                    _26441 = 0.0;
                                    for (int _26440 = 0; _26440 < _12399; )
                                    {
                                        float _12454 = (float(_26440) + 0.5) * _12443;
                                        float2 _12458 = _26444 * sqrt(_12454);
                                        float _12461 = 1.0 - (0.5 * _12454);
                                        _26444 = float2((_26444.x * (-0.7373688220977783203125)) - (_26444.y * 0.675490319728851318359375), (_26444.x * 0.675490319728851318359375) + (_26444.y * (-0.7373688220977783203125)));
                                        _26442 += _12461;
                                        _26441 += (_12461 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12356 + (_12458 * _12433), _12382.xy, _12382.zw), _12183).xy, _12183));
                                        _26440++;
                                        continue;
                                    }
                                    _26443 = _26441 / _26442;
                                    break;
                                }
                                float _26439;
                                do
                                {
                                    int _12547 = int(_351._m22.z);
                                    if (_12547 <= 0)
                                    {
                                        float2 _12557 = fast::clamp(_12356, _12382.xy, _12382.zw);
                                        _26439 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12557, _12183).xy, _12183);
                                        break;
                                    }
                                    float2 _12570 = (_12356 / _351._m22.xy) + float2(0.5);
                                    float2 _12571 = floor(_12570);
                                    float2 _12576 = _12570 - _12571;
                                    float2 _12579 = _12571 - float2(0.5);
                                    bool _12583 = _12547 == 1;
                                    if (_12583)
                                    {
                                        float2 _12586 = _12576 * 2.0;
                                        _12531[0] = float2(3.0) - _12586;
                                        _12531[1] = float2(1.0) + _12586;
                                        _12532[0] = ((float2(2.0) - _12576) / _12531[0]) - float2(1.0);
                                        _12532[1] = (_12576 / _12531[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12613 = _12576 * 3.0;
                                        _12531[0] = float2(4.0) - _12613;
                                        _12531[1] = float2(7.0);
                                        _12531[2] = float2(1.0) + _12613;
                                        _12532[0] = ((float2(3.0) - (_12576 * 2.0)) / _12531[0]) - float2(2.0);
                                        _12532[1] = (float2(3.0) + _12576) / _12531[1];
                                        _12532[2] = (_12576 / _12531[2]) + float2(2.0);
                                    }
                                    int _26724 = _12583 ? 2 : 3;
                                    int _26429;
                                    float _26432;
                                    _26432 = 0.0;
                                    _26429 = 0;
                                    float _26438;
                                    for (; _26429 < _26724; _26432 = _26438, _26429++)
                                    {
                                        _26438 = _26432;
                                        for (int _26435 = 0; _26435 < _26724; )
                                        {
                                            _26438 += ((_12531[_26435].x * _12531[_26429].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12579 + float2(_12532[_26435].x, _12532[_26429].y)), _12382.xy, _12382.zw), _12183).xy, _12183));
                                            _26435++;
                                            continue;
                                        }
                                    }
                                    _26439 = _26432 * (_12583 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26443 = _26439;
                                break;
                            } while(false);
                            _26445 = _26443;
                            break;
                        }
                        uint _12195 = _11986 - _12089;
                        if (_12195 >= uint(_351._m21.w))
                        {
                            _26445 = 1.0;
                            break;
                        }
                        float _12216 = _351._m27[_12195].w * length(in.m_4076 - _351._m27[_12195].xyz);
                        float3 _12234 = ((in.m_4076 + (_4802 * (_12216 * _351._m25.x))) + (_12020 * (_12216 * _351._m25.y))) - _351._m27[_12195].xyz;
                        float3 _12236 = abs(_12234);
                        float _12238 = _12236.x;
                        float _12240 = _12236.y;
                        bool _12241 = _12238 >= _12240;
                        bool _12249;
                        if (_12241)
                        {
                            _12249 = _12238 >= _12236.z;
                        }
                        else
                        {
                            _12249 = _12241;
                        }
                        float _26409;
                        int _26411;
                        if (_12249)
                        {
                            _26411 = (_12234.x > 0.0) ? 0 : 1;
                            _26409 = _12238;
                        }
                        else
                        {
                            float _12261 = _12236.z;
                            bool _12262 = _12240 >= _12261;
                            int _26412;
                            if (_12262)
                            {
                                _26412 = (_12234.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26412 = (_12234.z > 0.0) ? 4 : 5;
                            }
                            _26411 = _26412;
                            _26409 = _12262 ? _12240 : _12261;
                        }
                        if (_26409 <= 0.0)
                        {
                            _26445 = 1.0;
                            break;
                        }
                        float2 _12299 = float2(dot(_12234, _1272[_26411]), dot(_12234, _1281[_26411])) / float2(_26409 * _351._m24.z);
                        float _12306 = _351._m28[_12195].z + (_351._m28[_12195].w / _26409);
                        if (_12306 > 1.0)
                        {
                            _26445 = 1.0;
                            break;
                        }
                        float2 _12324 = _351._m28[_12195].xy + (float2(float(spvSMod(_26411, 3)), float(_26411 / 3)) * _351._m24.xy);
                        float2 _12719 = _12324 + (float2(0.5 + (0.5 * _12299.x), 0.5 - (0.5 * _12299.y)) * _351._m24.xy);
                        float2 _12732 = _351._m22.xy * 0.5;
                        float4 _12745 = float4(_12324 + _12732, (_12324 + _351._m24.xy) - _12732);
                        float _26427;
                        do
                        {
                            int _12762 = int(_351._m25.z);
                            if (_12762 > 0)
                            {
                                float2 _12796 = _351._m22.xy * _351._m25.w;
                                float _12798 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12806 = 1.0 / float(_12762);
                                float _26425;
                                float _26426;
                                float2 _26428;
                                _26428 = float2(cos(_12798), sin(_12798));
                                _26426 = 0.0;
                                _26425 = 0.0;
                                for (int _26424 = 0; _26424 < _12762; )
                                {
                                    float _12817 = (float(_26424) + 0.5) * _12806;
                                    float2 _12821 = _26428 * sqrt(_12817);
                                    float _12824 = 1.0 - (0.5 * _12817);
                                    _26428 = float2((_26428.x * (-0.7373688220977783203125)) - (_26428.y * 0.675490319728851318359375), (_26428.x * 0.675490319728851318359375) + (_26428.y * (-0.7373688220977783203125)));
                                    _26426 += _12824;
                                    _26425 += (_12824 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12719 + (_12821 * _12796), _12745.xy, _12745.zw), _12306).xy, _12306));
                                    _26424++;
                                    continue;
                                }
                                _26427 = _26425 / _26426;
                                break;
                            }
                            float _26423;
                            do
                            {
                                int _12910 = int(_351._m22.z);
                                if (_12910 <= 0)
                                {
                                    _26423 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12719, _12745.xy, _12745.zw), _12306).xy, _12306);
                                    break;
                                }
                                float2 _12933 = (_12719 / _351._m22.xy) + float2(0.5);
                                float2 _12934 = floor(_12933);
                                float2 _12939 = _12933 - _12934;
                                float2 _12942 = _12934 - float2(0.5);
                                bool _12946 = _12910 == 1;
                                if (_12946)
                                {
                                    float2 _12949 = _12939 * 2.0;
                                    _12894[0] = float2(3.0) - _12949;
                                    _12894[1] = float2(1.0) + _12949;
                                    _12895[0] = ((float2(2.0) - _12939) / _12894[0]) - float2(1.0);
                                    _12895[1] = (_12939 / _12894[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12976 = _12939 * 3.0;
                                    _12894[0] = float2(4.0) - _12976;
                                    _12894[1] = float2(7.0);
                                    _12894[2] = float2(1.0) + _12976;
                                    _12895[0] = ((float2(3.0) - (_12939 * 2.0)) / _12894[0]) - float2(2.0);
                                    _12895[1] = (float2(3.0) + _12939) / _12894[1];
                                    _12895[2] = (_12939 / _12894[2]) + float2(2.0);
                                }
                                int _26727 = _12946 ? 2 : 3;
                                int _26413;
                                float _26416;
                                _26416 = 0.0;
                                _26413 = 0;
                                float _26422;
                                for (; _26413 < _26727; _26416 = _26422, _26413++)
                                {
                                    _26422 = _26416;
                                    for (int _26419 = 0; _26419 < _26727; )
                                    {
                                        _26422 += ((_12894[_26419].x * _12894[_26413].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12942 + float2(_12895[_26419].x, _12895[_26413].y)), _12745.xy, _12745.zw), _12306).xy, _12306));
                                        _26419++;
                                        continue;
                                    }
                                }
                                _26423 = _26416 * (_12946 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26427 = _26423;
                            break;
                        } while(false);
                        _26445 = _26427;
                        break;
                    } while(false);
                    _26508 = _12051 * _26445;
                }
                else
                {
                    _26508 = _12051;
                }
                float _5056 = dot(_24722, _12020);
                _5085 = _26263 + (((_25522 * fast::max(_5056, 0.0)) * _26508) + (_26508 * ((powr(fast::max(dot(_24722, fast::normalize(_12020 + _4791)), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _5056))));
            }
            _26261 = _26263;
        }
        else
        {
            _26261 = _26262;
        }
        _26260 = _26261;
    }
    else
    {
        float4 _25364;
        if (_4460)
        {
            float4 _25348;
            if (_24455.x > 0.0)
            {
                _25348 = _4883.sample(_3045, _24474, gradient2d(_24493.xy, _24493.zw)) * _24455.x;
            }
            else
            {
                _25348 = float4(0.0);
            }
            float4 _25362;
            if (_24455.y > 0.0)
            {
                _25362 = _25348 + (_4883.sample(_3045, _24518, gradient2d(_24538.xy, _24538.zw)) * _24455.y);
            }
            else
            {
                _25362 = _25348;
            }
            float4 _25363;
            if (_24455.z > 0.0)
            {
                _25363 = _25362 + (_4883.sample(_3045, _24565, gradient2d(_24587.xy, _24587.zw)) * _24455.z);
            }
            else
            {
                _25363 = _25362;
            }
            _25364 = _25363;
        }
        else
        {
            _25364 = _4883.sample(_3045, _4456);
        }
        float _5112 = fast::clamp((_3388._m4.x * _25364.z) * in.m_5108.y, 0.0, 1.0);
        float _5123 = fast::clamp((_3388._m4.y * _25364.y) * in.m_5108.x, 0.04500000178813934326171875, 1.0);
        float _25513;
        float _25531;
        if (_25381 > 0.0)
        {
            _25531 = mix(_5112, _25455.y, _25381);
            _25513 = mix(_5123, fast::max(_25455.x, 0.04500000178813934326171875), _25381);
        }
        else
        {
            _25531 = _5112;
            _25513 = _5123;
        }
        float _5142 = _25513 * _25513;
        float3 _5147 = _25522 * (1.0 - _25531);
        float3 _5153 = mix(float3(0.039999999105930328369140625), _25522, float3(_25531));
        bool _5157 = _24607 > 0.0;
        float3 _25558;
        if (_5157)
        {
            float3 _5162 = dfdx(in.m_4076);
            float3 _5164 = dfdy(in.m_4076);
            float3 _5165 = cross(_5162, _5164);
            float3 _25559;
            if (dot(_5165, _5165) > 9.9999996826552253889678874634872e-21)
            {
                _25559 = fast::normalize((fast::normalize(_5165) * ((dot(_5165, _4791) < 0.0) ? (-1.0) : 1.0)) + (_24722 - _4556));
            }
            else
            {
                _25559 = _24722;
            }
            _25558 = _25559;
        }
        else
        {
            _25558 = _24722;
        }
        float _5191 = fast::max(dot(_25558, _4791), 9.9999997473787516355514526367188e-05);
        float _5200 = dot(_25558, _4784);
        float _5201 = fast::clamp(_5200, 0.0, 1.0);
        float _5206 = fast::clamp(dot(_25558, _4796), 0.0, 1.0);
        float _5211 = fast::clamp(dot(_4791, _4796), 0.0, 1.0);
        float _25562;
        float _25563;
        if (_5157)
        {
            _25563 = fast::max(_5191, 0.5);
            _25562 = fast::max(_5211, 0.5);
        }
        else
        {
            _25563 = _5191;
            _25562 = _5211;
        }
        float3 _13139 = float3(1.0) - _5153;
        float3 _13142 = _5153 + (_13139 * powr(1.0 - _25562, 5.0));
        float _13149 = _5142 * _5142;
        float _13154 = _13149 - 1.0;
        float _13156 = ((_5206 * _5206) * _13154) + 1.0;
        float _13176 = 1.0 - _13149;
        float _13180 = sqrt(((_25563 * _25563) * _13176) + _13149);
        float3 _5257 = (((((float3(1.0) - _13142) * _5147) * fast::clamp(dot(_24722, _4784), 0.0, 1.0)) + (((_13142 * ((_13149 / ((3.1415927410125732421875 * _13156) * _13156)) * (0.5 / fast::max((_5201 * _13180) + (_25563 * sqrt(((_5201 * _5201) * _13176) + _13149)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5201)) * _4846) * _25574;
        float3 _25691;
        if (_5157)
        {
            _25691 = _5257 + (((((_5147 * _4846) * _25574) * _24607) * fast::clamp(-_5200, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4791, _4784), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25691 = _5257;
        }
        bool _5292 = _351._m29.x > 0.5;
        float3 _25613;
        float2 _25637;
        float3 _25649;
        if (_5292)
        {
            float4 _13213 = _3144.sample(_3146, (((float2(_25563, _25513) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13272 = (_351._m29.z * _24722.x) - (_351._m29.w * _24722.z);
            float _13285 = (_351._m29.w * _24722.x) + (_351._m29.z * _24722.z);
            float _13303 = 1.09254801273345947265625 * _13272;
            spvUnsafeArray<float, 9> _22692 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24722.y, 0.48860299587249755859375 * _13285, 0.48860299587249755859375 * _13272, _13303 * _24722.y, (1.09254801273345947265625 * _24722.y) * _13285, 0.3153919875621795654296875 * (((3.0 * _13285) * _13285) - 1.0), _13303 * _13285, 0.546274006366729736328125 * ((_13272 * _13272) - (_24722.y * _24722.y)) });
            spvUnsafeArray<float, 9> _13217 = _22692;
            float3 _25595;
            _25595 = float3(0.0);
            for (int _25594 = 0; _25594 < 9; )
            {
                _25595 += (_3043.read(uint2((int2(496, 256) + int2(_25594, 0))), 0).xyz * _13217[_25594]);
                _25594++;
                continue;
            }
            float3 _5309 = reflect(-_4791, _25558);
            float _13398 = _5309.x;
            float _13403 = _5309.z;
            float2 _13435 = float2((precise::atan2((_351._m29.z * _13398) - (_351._m29.w * _13403), -((_351._m29.w * _13398) + (_351._m29.z * _13403))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5309.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13367 = _25513 * 5.0;
            int _13370 = min(int(_13367), 4);
            float2 _13456 = (_13435 * float2(_3100[_13370].zw)) - float2(0.5);
            float2 _13458 = floor(_13456);
            float2 _13461 = _13456 - _13458;
            int _13464 = int(_13458.x);
            int _13467 = int(_13458.y);
            int _25598;
            if (_13464 < 0)
            {
                _25598 = _13464 + _3100[_13370].z;
            }
            else
            {
                _25598 = _13464;
            }
            int _25599;
            if (_25598 >= _3100[_13370].z)
            {
                _25599 = _25598 - _3100[_13370].z;
            }
            else
            {
                _25599 = _25598;
            }
            int _13487 = _25599 + 1;
            int _26728 = (_13487 == _3100[_13370].z) ? 0 : _13487;
            int _13502 = min((_13467 + 1), (_3100[_13370].w - 1));
            int _13504 = max(_13467, 0);
            float3 _13557 = float3(_13461.x);
            int _13377 = _13370 + 1;
            float2 _13589 = (_13435 * float2(_3100[_13377].zw)) - float2(0.5);
            float2 _13591 = floor(_13589);
            float2 _13594 = _13589 - _13591;
            int _13597 = int(_13591.x);
            int _13600 = int(_13591.y);
            int _25605;
            if (_13597 < 0)
            {
                _25605 = _13597 + _3100[_13377].z;
            }
            else
            {
                _25605 = _13597;
            }
            int _25606;
            if (_25605 >= _3100[_13377].z)
            {
                _25606 = _25605 - _3100[_13377].z;
            }
            else
            {
                _25606 = _25605;
            }
            int _13620 = _25606 + 1;
            int _26729 = (_13620 == _3100[_13377].z) ? 0 : _13620;
            int _13635 = min((_13600 + 1), (_3100[_13377].w - 1));
            int _13637 = max(_13600, 0);
            float3 _13690 = float3(_13594.x);
            float3 _13392 = mix(mix(mix(_3043.read(uint2((_3100[_13370].xy + int2(_25599, _13504))), 0).xyz, _3043.read(uint2((_3100[_13370].xy + int2(_26728, _13504))), 0).xyz, _13557), mix(_3043.read(uint2((_3100[_13370].xy + int2(_25599, _13502))), 0).xyz, _3043.read(uint2((_3100[_13370].xy + int2(_26728, _13502))), 0).xyz, _13557), float3(_13461.y)), mix(mix(_3043.read(uint2((_3100[_13377].xy + int2(_25606, _13637))), 0).xyz, _3043.read(uint2((_3100[_13377].xy + int2(_26729, _13637))), 0).xyz, _13690), mix(_3043.read(uint2((_3100[_13377].xy + int2(_25606, _13635))), 0).xyz, _3043.read(uint2((_3100[_13377].xy + int2(_26729, _13635))), 0).xyz, _13690), float3(_13594.y)), float3(_13367 - float(_13370))) * _351._m29.y;
            _25649 = fast::max(_25595, float3(0.0)) * _351._m29.y;
            _25637 = _13213.xy;
            _25613 = _13392;
        }
        else
        {
            float4 _13708 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25513) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13710 = _13708.x;
            float3 _13745 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24722.y * 0.5) + 0.5)) * _351._m8.w;
            _25649 = _13745;
            _25637 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13710 * _13710, exp2((-9.27999973297119140625) * _25563)) * _13710) + _13708.y)) + _13708.zw;
            _25613 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4791, _25558).y * 0.5) + 0.5)) * _351._m8.w, _13745, float3(_25513));
        }
        bool _5341;
        if (_4850)
        {
            _5341 = _351._m33.z > 0.5;
        }
        else
        {
            _5341 = _4850;
        }
        float3 _25658;
        if (_5341)
        {
            float3 _25634;
            do
            {
                float _13824 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4802, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25513));
                if (_13824 <= 0.0)
                {
                    _25634 = _25613;
                    break;
                }
                float4 _13849 = _351._m30 * float4(in.m_4076 + ((_24722 - (_351._m31.xyz * dot(_24722, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13862 = ((float2(_13849.x, -_13849.y) / float2(_13849.w)) * 0.5) + float2(0.5);
                float _13866 = _351._m32.z * _25513;
                float3 _25632;
                float _25633;
                _25633 = 0.0;
                _25632 = float3(0.0);
                for (int _25631 = 0; _25631 < 12; )
                {
                    float _13873 = float(_25631);
                    float _13881 = _13873 * 2.3999631404876708984375;
                    float2 _13893 = _13862 + (float2(cos(_13881) * _351._m33.y, sin(_13881)) * (sqrt((_13873 + 0.5) * 0.083333335816860198974609375) * _13866));
                    float2 _13898 = fast::min(_13893, float2(1.0) - _13893);
                    float _13904 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13898.x, _13898.y));
                    float4 _13912 = _4389.sample(_3045, fast::clamp(_13893, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13914 = _13912.xyz;
                    _25633 += (_13912.w * _13904);
                    _25632 += ((_13914 / (float3(1.0) - fast::min(_13914, float3(0.99500000476837158203125)))) * _13904);
                    _25631++;
                    continue;
                }
                _25634 = mix(_25613, (_25632 * float3(0.083333335816860198974609375)) + (_25613 * (1.0 - (_25633 * 0.083333335816860198974609375))), float3(_13824));
                break;
            } while(false);
            _25658 = _25634;
        }
        else
        {
            _25658 = _25613;
        }
        float3 _5361 = (_5153 * _25637.x) + float3(_25637.y);
        float3 _5366 = (float3(1.0) - _5361) * _5147;
        float3 _5377 = _25691 + (((_5366 * _25649) + (_5361 * _25658)) * _25677);
        float3 _26186;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25699;
            if (_351._m34.y > 0.5)
            {
                int _14070 = int(_351._m34.y);
                int _14073 = int(_351._m34.x);
                float3 _25698;
                _25698 = _25649;
                float3 _26571;
                for (int _25697 = 0; _25697 < _14070; _25698 = _26571, _25697++)
                {
                    int _14085 = 8 * (_14073 + _25697);
                    float4 _14294 = as_type<float4>(_1794._m0[_14085 + 3]);
                    float4 _14338 = as_type<float4>(_1794._m0[_14085]);
                    float4 _14344 = as_type<float4>(_1794._m0[_14085 + 1]);
                    float4 _14350 = as_type<float4>(_1794._m0[_14085 + 2]);
                    float3 _14312 = _14338.xyz;
                    float _14316 = _14338.w;
                    float3 _14319 = _14344.xyz;
                    float _14323 = _14344.w;
                    float3 _14326 = _14350.xyz;
                    float _14330 = _14350.w;
                    float3 _14332 = float3(dot(_14312, in.m_4076) + _14316, dot(_14319, in.m_4076) + _14323, dot(_14326, in.m_4076) + _14330);
                    float3 _14094 = _14294.xyz;
                    float _14096 = _14294.w;
                    float _26228;
                    do
                    {
                        float3 _14362 = _14094 - abs(_14332);
                        float _14370 = fast::min(_14362.x, fast::min(_14362.y, _14362.z));
                        if (_14370 <= 0.0)
                        {
                            _26228 = 0.0;
                            break;
                        }
                        if (_14096 <= 0.0)
                        {
                            _26228 = 1.0;
                            break;
                        }
                        float _14382 = fast::min(_14370 / _14096, 1.0);
                        _26228 = (_14382 * _14382) * (3.0 - (2.0 * _14382));
                        break;
                    } while(false);
                    if (_26228 <= 0.0)
                    {
                        _26571 = _25698;
                        continue;
                    }
                    float3 _14105 = as_type<float4>(_1794._m0[_14085 + 4]).xyz;
                    float4 _14403 = as_type<float4>(_1794._m0[_14085 + 5]);
                    int _14409 = int(((device uint*)&_1794._m0[_14085 + 6])[0u]);
                    float _14419 = dot(_14312, _24722);
                    float _14425 = dot(_14319, _24722);
                    float _14431 = dot(_14326, _24722);
                    float3 _14432 = float3(_14419, _14425, _14431);
                    float3 _14125 = (in.m_4076 + (_24722 * _14403.x)) + (_4791 * _14403.y);
                    float3 _14144 = fast::clamp((((float3(dot(_14312, _14125) + _14316, dot(_14319, _14125) + _14323, dot(_14326, _14125) + _14330) + _14094) / fast::max(_14094 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14105) - float3(0.5), float3(0.0), _14105 - float3(1.0));
                    int3 _14146 = int3(_14105);
                    int3 _14153 = min(int3(_14144), max((_14146 - int3(2)), int3(0)));
                    float3 _14157 = _14144 - float3(_14153);
                    float _14512 = 0.48860299587249755859375 * _14425;
                    float _14515 = 0.48860299587249755859375 * _14431;
                    float _14518 = 0.48860299587249755859375 * _14419;
                    float _14523 = 1.09254801273345947265625 * _14419;
                    float _14526 = _14523 * _14425;
                    float _14532 = (1.09254801273345947265625 * _14425) * _14431;
                    float _14540 = 0.3153919875621795654296875 * (((3.0 * _14431) * _14431) - 1.0);
                    float _14546 = _14523 * _14431;
                    float _14560 = 0.546274006366729736328125 * ((_14419 * _14419) - (_14425 * _14425));
                    int3 _14579 = _14146 - int3(1);
                    int3 _14580 = min(_14153, _14579);
                    int _14585 = _14146.x;
                    int _14589 = _14146.y;
                    int _14597 = _14409 + ((_14580.x + (_14585 * (_14580.y + (_14589 * _14580.z)))) * 4);
                    float3 _14600 = float3(1.0) - _14157;
                    float3 _14618 = (((((float3(_14580) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _14628 = dot(_14618 * rsqrt(fast::max(dot(_14618, _14618), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    float _14631 = _14600.x;
                    float _14633 = _14600.y;
                    float _14634 = _14631 * _14633;
                    float _14636 = _14600.z;
                    int _14660 = _14597 + 3;
                    float _14646 = ((_14634 * _14636) * ((0.25 * (_14628 * _14628)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14660])[1u])).y > 0.5);
                    int _14690 = _14597 + 1;
                    int _14694 = _14597 + 2;
                    float2 _14706 = float2(as_type<half2>(_1794._m0[_14597].y));
                    float2 _14715 = float2(as_type<half2>(_1794._m0[_14690].x));
                    float2 _14724 = float2(as_type<half2>(_1794._m0[_14690].w));
                    float2 _14733 = float2(as_type<half2>(_1794._m0[_14694].z));
                    float3 _14821 = (((((((float3(float2(as_type<half2>(_1794._m0[_14597].x)), _14706.x) * 0.2820949852466583251953125) + (float3(_14706.y, float2(as_type<half2>(_1794._m0[_14597].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_14597].w)), _14715.x) * _14515)) + (float3(_14715.y, float2(as_type<half2>(_1794._m0[_14690].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_14690].z)), _14724.x) * _14526)) + (float3(_14724.y, float2(as_type<half2>(_1794._m0[_14694].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_14694].y)), _14733.x) * _14540)) + (float3(_14733.y, float2(as_type<half2>(_1794._m0[_14694].w))) * _14546);
                    int3 _14849 = min((_14153 + int3(1, 0, 0)), _14579);
                    int _14866 = _14409 + ((_14849.x + (_14585 * (_14849.y + (_14589 * _14849.z)))) * 4);
                    float3 _14887 = (((((float3(_14849) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _14897 = dot(_14887 * rsqrt(fast::max(dot(_14887, _14887), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    float _14903 = _14157.x * _14633;
                    int _14929 = _14866 + 3;
                    float _14915 = ((_14903 * _14636) * ((0.25 * (_14897 * _14897)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14929])[1u])).y > 0.5);
                    int _14959 = _14866 + 1;
                    int _14963 = _14866 + 2;
                    float2 _14975 = float2(as_type<half2>(_1794._m0[_14866].y));
                    float2 _14984 = float2(as_type<half2>(_1794._m0[_14959].x));
                    float2 _14993 = float2(as_type<half2>(_1794._m0[_14959].w));
                    float2 _15002 = float2(as_type<half2>(_1794._m0[_14963].z));
                    float3 _15090 = (((((((float3(float2(as_type<half2>(_1794._m0[_14866].x)), _14975.x) * 0.2820949852466583251953125) + (float3(_14975.y, float2(as_type<half2>(_1794._m0[_14866].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_14866].w)), _14984.x) * _14515)) + (float3(_14984.y, float2(as_type<half2>(_1794._m0[_14959].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_14959].z)), _14993.x) * _14526)) + (float3(_14993.y, float2(as_type<half2>(_1794._m0[_14963].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_14963].y)), _15002.x) * _14540)) + (float3(_15002.y, float2(as_type<half2>(_1794._m0[_14963].w))) * _14546);
                    int3 _15118 = min((_14153 + int3(0, 1, 0)), _14579);
                    int _15135 = _14409 + ((_15118.x + (_14585 * (_15118.y + (_14589 * _15118.z)))) * 4);
                    float3 _15156 = (((((float3(_15118) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _15166 = dot(_15156 * rsqrt(fast::max(dot(_15156, _15156), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    float _15172 = _14631 * _14157.y;
                    int _15198 = _15135 + 3;
                    float _15184 = ((_15172 * _14636) * ((0.25 * (_15166 * _15166)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15198])[1u])).y > 0.5);
                    int _15228 = _15135 + 1;
                    int _15232 = _15135 + 2;
                    float2 _15244 = float2(as_type<half2>(_1794._m0[_15135].y));
                    float2 _15253 = float2(as_type<half2>(_1794._m0[_15228].x));
                    float2 _15262 = float2(as_type<half2>(_1794._m0[_15228].w));
                    float2 _15271 = float2(as_type<half2>(_1794._m0[_15232].z));
                    float3 _15359 = (((((((float3(float2(as_type<half2>(_1794._m0[_15135].x)), _15244.x) * 0.2820949852466583251953125) + (float3(_15244.y, float2(as_type<half2>(_1794._m0[_15135].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15135].w)), _15253.x) * _14515)) + (float3(_15253.y, float2(as_type<half2>(_1794._m0[_15228].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_15228].z)), _15262.x) * _14526)) + (float3(_15262.y, float2(as_type<half2>(_1794._m0[_15232].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_15232].y)), _15271.x) * _14540)) + (float3(_15271.y, float2(as_type<half2>(_1794._m0[_15232].w))) * _14546);
                    int3 _15387 = min((_14153 + int3(1, 1, 0)), _14579);
                    int _15404 = _14409 + ((_15387.x + (_14585 * (_15387.y + (_14589 * _15387.z)))) * 4);
                    float3 _15425 = (((((float3(_15387) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _15435 = dot(_15425 * rsqrt(fast::max(dot(_15425, _15425), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    float _15441 = _14157.x * _14157.y;
                    int _15467 = _15404 + 3;
                    float _15453 = ((_15441 * _14636) * ((0.25 * (_15435 * _15435)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15467])[1u])).y > 0.5);
                    int _15497 = _15404 + 1;
                    int _15501 = _15404 + 2;
                    float2 _15513 = float2(as_type<half2>(_1794._m0[_15404].y));
                    float2 _15522 = float2(as_type<half2>(_1794._m0[_15497].x));
                    float2 _15531 = float2(as_type<half2>(_1794._m0[_15497].w));
                    float2 _15540 = float2(as_type<half2>(_1794._m0[_15501].z));
                    float3 _15628 = (((((((float3(float2(as_type<half2>(_1794._m0[_15404].x)), _15513.x) * 0.2820949852466583251953125) + (float3(_15513.y, float2(as_type<half2>(_1794._m0[_15404].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15404].w)), _15522.x) * _14515)) + (float3(_15522.y, float2(as_type<half2>(_1794._m0[_15497].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_15497].z)), _15531.x) * _14526)) + (float3(_15531.y, float2(as_type<half2>(_1794._m0[_15501].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_15501].y)), _15540.x) * _14540)) + (float3(_15540.y, float2(as_type<half2>(_1794._m0[_15501].w))) * _14546);
                    int3 _15656 = min((_14153 + int3(0, 0, 1)), _14579);
                    int _15673 = _14409 + ((_15656.x + (_14585 * (_15656.y + (_14589 * _15656.z)))) * 4);
                    float3 _15694 = (((((float3(_15656) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _15704 = dot(_15694 * rsqrt(fast::max(dot(_15694, _15694), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    int _15736 = _15673 + 3;
                    float _15722 = ((_14634 * _14157.z) * ((0.25 * (_15704 * _15704)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15736])[1u])).y > 0.5);
                    int _15766 = _15673 + 1;
                    int _15770 = _15673 + 2;
                    float2 _15782 = float2(as_type<half2>(_1794._m0[_15673].y));
                    float2 _15791 = float2(as_type<half2>(_1794._m0[_15766].x));
                    float2 _15800 = float2(as_type<half2>(_1794._m0[_15766].w));
                    float2 _15809 = float2(as_type<half2>(_1794._m0[_15770].z));
                    float3 _15897 = (((((((float3(float2(as_type<half2>(_1794._m0[_15673].x)), _15782.x) * 0.2820949852466583251953125) + (float3(_15782.y, float2(as_type<half2>(_1794._m0[_15673].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15673].w)), _15791.x) * _14515)) + (float3(_15791.y, float2(as_type<half2>(_1794._m0[_15766].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_15766].z)), _15800.x) * _14526)) + (float3(_15800.y, float2(as_type<half2>(_1794._m0[_15770].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_15770].y)), _15809.x) * _14540)) + (float3(_15809.y, float2(as_type<half2>(_1794._m0[_15770].w))) * _14546);
                    float4 _14224 = (((float4((_14821 + (float3(float2(as_type<half2>(_1794._m0[_14660].x)), float2(as_type<half2>(_1794._m0[_14660].y)).x) * _14560)) * _14646, _14646) + float4((_15090 + (float3(float2(as_type<half2>(_1794._m0[_14929].x)), float2(as_type<half2>(_1794._m0[_14929].y)).x) * _14560)) * _14915, _14915)) + float4((_15359 + (float3(float2(as_type<half2>(_1794._m0[_15198].x)), float2(as_type<half2>(_1794._m0[_15198].y)).x) * _14560)) * _15184, _15184)) + float4((_15628 + (float3(float2(as_type<half2>(_1794._m0[_15467].x)), float2(as_type<half2>(_1794._m0[_15467].y)).x) * _14560)) * _15453, _15453)) + float4((_15897 + (float3(float2(as_type<half2>(_1794._m0[_15736].x)), float2(as_type<half2>(_1794._m0[_15736].y)).x) * _14560)) * _15722, _15722);
                    int3 _15925 = min((_14153 + int3(1, 0, 1)), _14579);
                    int _15942 = _14409 + ((_15925.x + (_14585 * (_15925.y + (_14589 * _15925.z)))) * 4);
                    float3 _15963 = (((((float3(_15925) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _15973 = dot(_15963 * rsqrt(fast::max(dot(_15963, _15963), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    int _16005 = _15942 + 3;
                    float _15991 = ((_14903 * _14157.z) * ((0.25 * (_15973 * _15973)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16005])[1u])).y > 0.5);
                    int _16035 = _15942 + 1;
                    int _16039 = _15942 + 2;
                    float2 _16051 = float2(as_type<half2>(_1794._m0[_15942].y));
                    float2 _16060 = float2(as_type<half2>(_1794._m0[_16035].x));
                    float2 _16069 = float2(as_type<half2>(_1794._m0[_16035].w));
                    float2 _16078 = float2(as_type<half2>(_1794._m0[_16039].z));
                    float3 _16166 = (((((((float3(float2(as_type<half2>(_1794._m0[_15942].x)), _16051.x) * 0.2820949852466583251953125) + (float3(_16051.y, float2(as_type<half2>(_1794._m0[_15942].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15942].w)), _16060.x) * _14515)) + (float3(_16060.y, float2(as_type<half2>(_1794._m0[_16035].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_16035].z)), _16069.x) * _14526)) + (float3(_16069.y, float2(as_type<half2>(_1794._m0[_16039].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_16039].y)), _16078.x) * _14540)) + (float3(_16078.y, float2(as_type<half2>(_1794._m0[_16039].w))) * _14546);
                    int3 _16194 = min((_14153 + int3(0, 1, 1)), _14579);
                    int _16211 = _14409 + ((_16194.x + (_14585 * (_16194.y + (_14589 * _16194.z)))) * 4);
                    float3 _16232 = (((((float3(_16194) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _16242 = dot(_16232 * rsqrt(fast::max(dot(_16232, _16232), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    int _16274 = _16211 + 3;
                    float _16260 = ((_15172 * _14157.z) * ((0.25 * (_16242 * _16242)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16274])[1u])).y > 0.5);
                    int _16304 = _16211 + 1;
                    int _16308 = _16211 + 2;
                    float2 _16320 = float2(as_type<half2>(_1794._m0[_16211].y));
                    float2 _16329 = float2(as_type<half2>(_1794._m0[_16304].x));
                    float2 _16338 = float2(as_type<half2>(_1794._m0[_16304].w));
                    float2 _16347 = float2(as_type<half2>(_1794._m0[_16308].z));
                    float3 _16435 = (((((((float3(float2(as_type<half2>(_1794._m0[_16211].x)), _16320.x) * 0.2820949852466583251953125) + (float3(_16320.y, float2(as_type<half2>(_1794._m0[_16211].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_16211].w)), _16329.x) * _14515)) + (float3(_16329.y, float2(as_type<half2>(_1794._m0[_16304].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_16304].z)), _16338.x) * _14526)) + (float3(_16338.y, float2(as_type<half2>(_1794._m0[_16308].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_16308].y)), _16347.x) * _14540)) + (float3(_16347.y, float2(as_type<half2>(_1794._m0[_16308].w))) * _14546);
                    int3 _16463 = min((_14153 + int3(1)), _14579);
                    int _16480 = _14409 + ((_16463.x + (_14585 * (_16463.y + (_14589 * _16463.z)))) * 4);
                    float3 _16501 = (((((float3(_16463) + float3(0.5)) / _14105) * _14094) * 2.0) - _14094) - _14332;
                    float _16511 = dot(_16501 * rsqrt(fast::max(dot(_16501, _16501), 1.0000000133514319600180897396058e-10)), _14432) + 1.0;
                    int _16543 = _16480 + 3;
                    float _16529 = ((_15441 * _14157.z) * ((0.25 * (_16511 * _16511)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16543])[1u])).y > 0.5);
                    int _16573 = _16480 + 1;
                    int _16577 = _16480 + 2;
                    float2 _16589 = float2(as_type<half2>(_1794._m0[_16480].y));
                    float2 _16598 = float2(as_type<half2>(_1794._m0[_16573].x));
                    float2 _16607 = float2(as_type<half2>(_1794._m0[_16573].w));
                    float2 _16616 = float2(as_type<half2>(_1794._m0[_16577].z));
                    float3 _16704 = (((((((float3(float2(as_type<half2>(_1794._m0[_16480].x)), _16589.x) * 0.2820949852466583251953125) + (float3(_16589.y, float2(as_type<half2>(_1794._m0[_16480].z))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_16480].w)), _16598.x) * _14515)) + (float3(_16598.y, float2(as_type<half2>(_1794._m0[_16573].y))) * _14518)) + (float3(float2(as_type<half2>(_1794._m0[_16573].z)), _16607.x) * _14526)) + (float3(_16607.y, float2(as_type<half2>(_1794._m0[_16577].x))) * _14532)) + (float3(float2(as_type<half2>(_1794._m0[_16577].y)), _16616.x) * _14540)) + (float3(_16616.y, float2(as_type<half2>(_1794._m0[_16577].w))) * _14546);
                    float4 _14263 = ((_14224 + float4((_16166 + (float3(float2(as_type<half2>(_1794._m0[_16005].x)), float2(as_type<half2>(_1794._m0[_16005].y)).x) * _14560)) * _15991, _15991)) + float4((_16435 + (float3(float2(as_type<half2>(_1794._m0[_16274].x)), float2(as_type<half2>(_1794._m0[_16274].y)).x) * _14560)) * _16260, _16260)) + float4((_16704 + (float3(float2(as_type<half2>(_1794._m0[_16543].x)), float2(as_type<half2>(_1794._m0[_16543].y)).x) * _14560)) * _16529, _16529);
                    float _14267 = _14263.w;
                    float3 _26572;
                    if (_14267 > 9.9999997473787516355514526367188e-06)
                    {
                        _26572 = mix(_25698, (fast::max(_14263.xyz, float3(0.0)) / float3(_14267)) * _14403.z, float3(_26228));
                    }
                    else
                    {
                        _26572 = _25698;
                    }
                    _26571 = _26572;
                }
                _25699 = _25698;
            }
            else
            {
                _25699 = _25649;
            }
            float3 _25927;
            if (_351._m34.x > 0.5)
            {
                float3 _25736;
                if (_5292)
                {
                    float3 _5422 = reflect(-_4791, _25558);
                    float _16769 = _5422.x;
                    float _16774 = _5422.z;
                    float2 _16806 = float2((precise::atan2((_351._m29.z * _16769) - (_351._m29.w * _16774), -((_351._m29.w * _16769) + (_351._m29.z * _16774))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5422.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16738 = _25513 * 5.0;
                    int _16741 = min(int(_16738), 4);
                    float2 _16827 = (_16806 * float2(_3100[_16741].zw)) - float2(0.5);
                    float2 _16829 = floor(_16827);
                    float2 _16832 = _16827 - _16829;
                    int _16835 = int(_16829.x);
                    int _16838 = int(_16829.y);
                    int _25722;
                    if (_16835 < 0)
                    {
                        _25722 = _16835 + _3100[_16741].z;
                    }
                    else
                    {
                        _25722 = _16835;
                    }
                    int _25723;
                    if (_25722 >= _3100[_16741].z)
                    {
                        _25723 = _25722 - _3100[_16741].z;
                    }
                    else
                    {
                        _25723 = _25722;
                    }
                    int _16858 = _25723 + 1;
                    int _26730 = (_16858 == _3100[_16741].z) ? 0 : _16858;
                    int _16873 = min((_16838 + 1), (_3100[_16741].w - 1));
                    int _16875 = max(_16838, 0);
                    float3 _16928 = float3(_16832.x);
                    int _16748 = _16741 + 1;
                    float2 _16960 = (_16806 * float2(_3100[_16748].zw)) - float2(0.5);
                    float2 _16962 = floor(_16960);
                    float2 _16965 = _16960 - _16962;
                    int _16968 = int(_16962.x);
                    int _16971 = int(_16962.y);
                    int _25729;
                    if (_16968 < 0)
                    {
                        _25729 = _16968 + _3100[_16748].z;
                    }
                    else
                    {
                        _25729 = _16968;
                    }
                    int _25730;
                    if (_25729 >= _3100[_16748].z)
                    {
                        _25730 = _25729 - _3100[_16748].z;
                    }
                    else
                    {
                        _25730 = _25729;
                    }
                    int _16991 = _25730 + 1;
                    int _26731 = (_16991 == _3100[_16748].z) ? 0 : _16991;
                    int _17006 = min((_16971 + 1), (_3100[_16748].w - 1));
                    int _17008 = max(_16971, 0);
                    float3 _17061 = float3(_16965.x);
                    float3 _16763 = mix(mix(mix(_3043.read(uint2((_3100[_16741].xy + int2(_25723, _16875))), 0).xyz, _3043.read(uint2((_3100[_16741].xy + int2(_26730, _16875))), 0).xyz, _16928), mix(_3043.read(uint2((_3100[_16741].xy + int2(_25723, _16873))), 0).xyz, _3043.read(uint2((_3100[_16741].xy + int2(_26730, _16873))), 0).xyz, _16928), float3(_16832.y)), mix(mix(_3043.read(uint2((_3100[_16748].xy + int2(_25730, _17008))), 0).xyz, _3043.read(uint2((_3100[_16748].xy + int2(_26731, _17008))), 0).xyz, _17061), mix(_3043.read(uint2((_3100[_16748].xy + int2(_25730, _17006))), 0).xyz, _3043.read(uint2((_3100[_16748].xy + int2(_26731, _17006))), 0).xyz, _17061), float3(_16965.y)), float3(_16738 - float(_16741))) * _351._m29.y;
                    _25736 = _16763;
                }
                else
                {
                    _25736 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4791, _25558).y * 0.5) + 0.5)) * _351._m8.w, _25649, float3(_25513));
                }
                float3 _5442 = reflect(-_4791, _25558);
                int _17127 = int(_351._m34.x);
                float _25752;
                float3 _25818;
                _25818 = float3(0.0);
                _25752 = 0.0;
                float _26585;
                float3 _26586;
                for (int _25751 = 0; _25751 < _17127; _25818 = _26586, _25752 = _26585, _25751++)
                {
                    if (_25752 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17139 = _25751 * 8;
                    float4 _17254 = as_type<float4>(_1794._m0[_17139]);
                    float4 _17260 = as_type<float4>(_1794._m0[_17139 + 1]);
                    float4 _17266 = as_type<float4>(_1794._m0[_17139 + 2]);
                    float3 _17228 = _17254.xyz;
                    float3 _17235 = _17260.xyz;
                    float3 _17242 = _17266.xyz;
                    float3 _17248 = float3(dot(_17228, in.m_4076) + _17254.w, dot(_17235, in.m_4076) + _17260.w, dot(_17242, in.m_4076) + _17266.w);
                    float4 _17272 = as_type<float4>(_1794._m0[_17139 + 3]);
                    float _17150 = _17272.w;
                    float _25753;
                    do
                    {
                        float3 _17284 = _17272.xyz - abs(_17248);
                        float _17292 = fast::min(_17284.x, fast::min(_17284.y, _17284.z));
                        if (_17292 <= 0.0)
                        {
                            _25753 = 0.0;
                            break;
                        }
                        if (_17150 <= 0.0)
                        {
                            _25753 = 1.0;
                            break;
                        }
                        float _17304 = fast::min(_17292 / _17150, 1.0);
                        _25753 = (_17304 * _17304) * (3.0 - (2.0 * _17304));
                        break;
                    } while(false);
                    if (_25753 <= 0.0)
                    {
                        _26586 = _25818;
                        _26585 = _25752;
                        continue;
                    }
                    float4 _17319 = as_type<float4>(_1794._m0[_17139 + 4]);
                    float4 _17325 = as_type<float4>(_1794._m0[_17139 + 5]);
                    float3 _17348 = float3(dot(_17228, _5442), dot(_17235, _5442), dot(_17242, _5442));
                    float3 _25755;
                    if (_17319.w > 0.5)
                    {
                        float3 _17172 = _17319.xyz;
                        float3 _17378 = -_17172;
                        float3 _17380 = fast::clamp(_17248, _17378, _17172);
                        float3 _17390 = step(float3(9.9999999747524270787835121154785e-07), abs(_17348));
                        float3 _17400 = mix(float3(1000000015047466219876688855040.0), (mix(_17378, _17172, step(float3(0.0), _17348)) - _17380) / mix(float3(9.9999999747524270787835121154785e-07), _17348, _17390), _17390);
                        float3 _17416 = (_17380 + (_17348 * fast::max(fast::min(_17400.x, fast::min(_17400.y, _17400.z)), 0.0))) - _17325.xyz;
                        float3 _25754;
                        if (dot(_17416, _17416) > 9.9999999600419720025001879548654e-13)
                        {
                            _25754 = fast::normalize(_17416);
                        }
                        else
                        {
                            _25754 = _17348;
                        }
                        _25755 = _25754;
                    }
                    else
                    {
                        _25755 = _17348;
                    }
                    int _17433 = int(((device uint*)&_1794._m0[_17139 + 6])[0u]);
                    float2 _17483 = float2((precise::atan2(_25755.x, -_25755.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25755.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17449 = _25513 * 5.0;
                    int _17452 = min(int(_17449), 4);
                    int _17523 = _17433 + _1865[_17452].x;
                    float2 _17530 = (_17483 * float2(_1865[_17452].yz)) - float2(0.5);
                    float2 _17532 = floor(_17530);
                    float2 _17535 = _17530 - _17532;
                    int _17538 = int(_17532.x);
                    int _17541 = int(_17532.y);
                    int _25756;
                    if (_17538 < 0)
                    {
                        _25756 = _17538 + _1865[_17452].y;
                    }
                    else
                    {
                        _25756 = _17538;
                    }
                    int _25757;
                    if (_25756 >= _1865[_17452].y)
                    {
                        _25757 = _25756 - _1865[_17452].y;
                    }
                    else
                    {
                        _25757 = _25756;
                    }
                    int _17561 = _25757 + 1;
                    int _26732 = (_17561 == _1865[_17452].y) ? 0 : _17561;
                    int _17629 = _17523 + (max(_17541, 0) * _1865[_17452].y);
                    int _17631 = _17629 + _25757;
                    int _17633 = _17631 >> 1;
                    uint2 _25763;
                    if ((_17631 & 1) == 0)
                    {
                        _25763 = _1794._m0[_17633].xy;
                    }
                    else
                    {
                        _25763 = _1794._m0[_17633].zw;
                    }
                    int _17669 = _17629 + _26732;
                    int _17671 = _17669 >> 1;
                    uint2 _25765;
                    if ((_17669 & 1) == 0)
                    {
                        _25765 = _1794._m0[_17671].xy;
                    }
                    else
                    {
                        _25765 = _1794._m0[_17671].zw;
                    }
                    int _17705 = _17523 + (min((_17541 + 1), (_1865[_17452].z - 1)) * _1865[_17452].y);
                    int _17707 = _17705 + _25757;
                    int _17709 = _17707 >> 1;
                    uint2 _25768;
                    if ((_17707 & 1) == 0)
                    {
                        _25768 = _1794._m0[_17709].xy;
                    }
                    else
                    {
                        _25768 = _1794._m0[_17709].zw;
                    }
                    int _17745 = _17705 + _26732;
                    int _17747 = _17745 >> 1;
                    uint2 _25769;
                    if ((_17745 & 1) == 0)
                    {
                        _25769 = _1794._m0[_17747].xy;
                    }
                    else
                    {
                        _25769 = _1794._m0[_17747].zw;
                    }
                    float3 _17607 = float3(_17535.x);
                    int _17458 = _17452 + 1;
                    int _17810 = _17433 + _1865[_17458].x;
                    float2 _17817 = (_17483 * float2(_1865[_17458].yz)) - float2(0.5);
                    float2 _17819 = floor(_17817);
                    float2 _17822 = _17817 - _17819;
                    int _17825 = int(_17819.x);
                    int _17828 = int(_17819.y);
                    int _25770;
                    if (_17825 < 0)
                    {
                        _25770 = _17825 + _1865[_17458].y;
                    }
                    else
                    {
                        _25770 = _17825;
                    }
                    int _25771;
                    if (_25770 >= _1865[_17458].y)
                    {
                        _25771 = _25770 - _1865[_17458].y;
                    }
                    else
                    {
                        _25771 = _25770;
                    }
                    int _17848 = _25771 + 1;
                    int _26733 = (_17848 == _1865[_17458].y) ? 0 : _17848;
                    int _17916 = _17810 + (max(_17828, 0) * _1865[_17458].y);
                    int _17918 = _17916 + _25771;
                    int _17920 = _17918 >> 1;
                    uint2 _25777;
                    if ((_17918 & 1) == 0)
                    {
                        _25777 = _1794._m0[_17920].xy;
                    }
                    else
                    {
                        _25777 = _1794._m0[_17920].zw;
                    }
                    int _17956 = _17916 + _26733;
                    int _17958 = _17956 >> 1;
                    uint2 _25779;
                    if ((_17956 & 1) == 0)
                    {
                        _25779 = _1794._m0[_17958].xy;
                    }
                    else
                    {
                        _25779 = _1794._m0[_17958].zw;
                    }
                    int _17992 = _17810 + (min((_17828 + 1), (_1865[_17458].z - 1)) * _1865[_17458].y);
                    int _17994 = _17992 + _25771;
                    int _17996 = _17994 >> 1;
                    uint2 _25782;
                    if ((_17994 & 1) == 0)
                    {
                        _25782 = _1794._m0[_17996].xy;
                    }
                    else
                    {
                        _25782 = _1794._m0[_17996].zw;
                    }
                    int _18032 = _17992 + _26733;
                    int _18034 = _18032 >> 1;
                    uint2 _25783;
                    if ((_18032 & 1) == 0)
                    {
                        _25783 = _1794._m0[_18034].xy;
                    }
                    else
                    {
                        _25783 = _1794._m0[_18034].zw;
                    }
                    float3 _17894 = float3(_17822.x);
                    float3 _17188 = mix(mix(mix(float3(float2(as_type<half2>(_25763.x)), float2(as_type<half2>(_25763.y)).x), float3(float2(as_type<half2>(_25765.x)), float2(as_type<half2>(_25765.y)).x), _17607), mix(float3(float2(as_type<half2>(_25768.x)), float2(as_type<half2>(_25768.y)).x), float3(float2(as_type<half2>(_25769.x)), float2(as_type<half2>(_25769.y)).x), _17607), float3(_17535.y)), mix(mix(float3(float2(as_type<half2>(_25777.x)), float2(as_type<half2>(_25777.y)).x), float3(float2(as_type<half2>(_25779.x)), float2(as_type<half2>(_25779.y)).x), _17894), mix(float3(float2(as_type<half2>(_25782.x)), float2(as_type<half2>(_25782.y)).x), float3(float2(as_type<half2>(_25783.x)), float2(as_type<half2>(_25783.y)).x), _17894), float3(_17822.y)), float3(_17449 - float(_17452))) * _17325.w;
                    float _17192 = _25753 * (1.0 - _25752);
                    _26586 = _25818 + (_17188 * _17192);
                    _26585 = _25752 + _17192;
                }
                float3 _17210 = _25818 + (_25736 * (1.0 - _25752));
                bool _5459;
                if (_4850)
                {
                    _5459 = _351._m33.z > 0.5;
                }
                else
                {
                    _5459 = _4850;
                }
                float3 _25928;
                if (_5459)
                {
                    float3 _25894;
                    do
                    {
                        float _18119 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4802, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25513));
                        if (_18119 <= 0.0)
                        {
                            _25894 = _17210;
                            break;
                        }
                        float4 _18144 = _351._m30 * float4(in.m_4076 + ((_24722 - (_351._m31.xyz * dot(_24722, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18157 = ((float2(_18144.x, -_18144.y) / float2(_18144.w)) * 0.5) + float2(0.5);
                        float _18161 = _351._m32.z * _25513;
                        float3 _25892;
                        float _25893;
                        _25893 = 0.0;
                        _25892 = float3(0.0);
                        for (int _25891 = 0; _25891 < 12; )
                        {
                            float _18168 = float(_25891);
                            float _18176 = _18168 * 2.3999631404876708984375;
                            float2 _18188 = _18157 + (float2(cos(_18176) * _351._m33.y, sin(_18176)) * (sqrt((_18168 + 0.5) * 0.083333335816860198974609375) * _18161));
                            float2 _18193 = fast::min(_18188, float2(1.0) - _18188);
                            float _18199 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18193.x, _18193.y));
                            float4 _18207 = _4389.sample(_3045, fast::clamp(_18188, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18209 = _18207.xyz;
                            _25893 += (_18207.w * _18199);
                            _25892 += ((_18209 / (float3(1.0) - fast::min(_18209, float3(0.99500000476837158203125)))) * _18199);
                            _25891++;
                            continue;
                        }
                        _25894 = mix(_17210, (_25892 * float3(0.083333335816860198974609375)) + (_17210 * (1.0 - (_25893 * 0.083333335816860198974609375))), float3(_18119));
                        break;
                    } while(false);
                    _25928 = _25894;
                }
                else
                {
                    _25928 = _17210;
                }
                _25927 = _25928;
            }
            else
            {
                _25927 = _25658;
            }
            _26186 = _5377 + (((_5366 * (_25699 - _25649)) + (_5361 * (_25927 - _25658))) * _25677);
        }
        else
        {
            _26186 = _5377;
        }
        float3 _26264;
        if (_351._m13.w > 0.5)
        {
            float2 _18273 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18301 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18273.y) * _351._m13.x) + _18273.x);
            uint _18303 = _18301 >> uint(2);
            uint _18305 = _18301 & 3u;
            uint _18309 = _4204._m0[_18303][_18305] & 65535u;
            uint _18311 = _4204._m0[_18303][_18305] >> uint(16);
            float3 _26185;
            _26185 = _26186;
            float3 _5588;
            spvUnsafeArray<float2, 3> _18875;
            spvUnsafeArray<float2, 3> _18876;
            spvUnsafeArray<float2, 3> _19238;
            spvUnsafeArray<float2, 3> _19239;
            for (uint _26029 = _18309; _26029 < (_18309 + _18311); _26185 = _5588, _26029++)
            {
                uint _18317 = _26029 / 3u;
                uint _18330 = (_4225._m0[_18317 >> uint(2)][_18317 & 3u] >> ((_26029 - (_18317 * 3u)) * 10u)) & 1023u;
                float3 _18347 = _4069._m0[_18330].xyz - in.m_4076;
                float _18350 = dot(_18347, _18347);
                float _18354 = _18350 * _4069._m0[_18330].w;
                float _18359 = fast::clamp(1.0 - (_18354 * _18354), 0.0, 1.0);
                float3 _18364 = _18347 * rsqrt(fast::max(_18350, 9.9999999392252902907785028219223e-09));
                float _18382 = fast::clamp((dot(-_18364, _4111._m0[_18330].xyz) * _4103._m0[_18330].w) + _4111._m0[_18330].w, 0.0, 1.0);
                float3 _18395 = _4103._m0[_18330].xyz * ((((_18359 * _18359) * _18382) * _18382) / fast::max(_18350, 9.9999997473787516355514526367188e-05));
                float3 _26183;
                if (_4807)
                {
                    float _26066;
                    do
                    {
                        uint _18433 = uint(_351._m21.z);
                        if (_18330 < _18433)
                        {
                            float _18455 = _351._m26[_18330].z * fast::max((_351._m15[_18330] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _18479 = _351._m15[_18330] * float4((in.m_4076 + (_4802 * (_18455 * _351._m25.x))) + (_18364 * (_18455 * _351._m25.y)), 1.0);
                            float _18481 = _18479.w;
                            if (_18481 <= 0.0)
                            {
                                _26066 = 1.0;
                                break;
                            }
                            float3 _18490 = _18479.xyz / float3(_18481);
                            float _18492 = _18490.x;
                            bool _18493 = _18492 < 0.0;
                            bool _18500;
                            if (!_18493)
                            {
                                _18500 = _18492 > 1.0;
                            }
                            else
                            {
                                _18500 = _18493;
                            }
                            bool _18507;
                            if (!_18500)
                            {
                                _18507 = _18490.y < 0.0;
                            }
                            else
                            {
                                _18507 = _18500;
                            }
                            bool _18514;
                            if (!_18507)
                            {
                                _18514 = _18490.y > 1.0;
                            }
                            else
                            {
                                _18514 = _18507;
                            }
                            bool _18521;
                            if (!_18514)
                            {
                                _18521 = _18490.z > 1.0;
                            }
                            else
                            {
                                _18521 = _18514;
                            }
                            if (_18521)
                            {
                                _26066 = 1.0;
                                break;
                            }
                            float _18527 = _18490.z;
                            float2 _18700 = _351._m26[_18330].xy + (_18490.xy * _351._m23.zw);
                            float2 _18713 = _351._m22.xy * 0.5;
                            float4 _18726 = float4(_351._m26[_18330].xy + _18713, (_351._m26[_18330].xy + _351._m23.zw) - _18713);
                            float _26064;
                            do
                            {
                                int _18743 = int(_351._m25.z);
                                if (_18743 > 0)
                                {
                                    float2 _18777 = _351._m22.xy * _351._m25.w;
                                    float _18779 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18787 = 1.0 / float(_18743);
                                    float _26062;
                                    float _26063;
                                    float2 _26065;
                                    _26065 = float2(cos(_18779), sin(_18779));
                                    _26063 = 0.0;
                                    _26062 = 0.0;
                                    for (int _26061 = 0; _26061 < _18743; )
                                    {
                                        float _18798 = (float(_26061) + 0.5) * _18787;
                                        float2 _18802 = _26065 * sqrt(_18798);
                                        float _18805 = 1.0 - (0.5 * _18798);
                                        _26065 = float2((_26065.x * (-0.7373688220977783203125)) - (_26065.y * 0.675490319728851318359375), (_26065.x * 0.675490319728851318359375) + (_26065.y * (-0.7373688220977783203125)));
                                        _26063 += _18805;
                                        _26062 += (_18805 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18700 + (_18802 * _18777), _18726.xy, _18726.zw), _18527).xy, _18527));
                                        _26061++;
                                        continue;
                                    }
                                    _26064 = _26062 / _26063;
                                    break;
                                }
                                float _26060;
                                do
                                {
                                    int _18891 = int(_351._m22.z);
                                    if (_18891 <= 0)
                                    {
                                        float2 _18901 = fast::clamp(_18700, _18726.xy, _18726.zw);
                                        _26060 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18901, _18527).xy, _18527);
                                        break;
                                    }
                                    float2 _18914 = (_18700 / _351._m22.xy) + float2(0.5);
                                    float2 _18915 = floor(_18914);
                                    float2 _18920 = _18914 - _18915;
                                    float2 _18923 = _18915 - float2(0.5);
                                    bool _18927 = _18891 == 1;
                                    if (_18927)
                                    {
                                        float2 _18930 = _18920 * 2.0;
                                        _18875[0] = float2(3.0) - _18930;
                                        _18875[1] = float2(1.0) + _18930;
                                        _18876[0] = ((float2(2.0) - _18920) / _18875[0]) - float2(1.0);
                                        _18876[1] = (_18920 / _18875[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18957 = _18920 * 3.0;
                                        _18875[0] = float2(4.0) - _18957;
                                        _18875[1] = float2(7.0);
                                        _18875[2] = float2(1.0) + _18957;
                                        _18876[0] = ((float2(3.0) - (_18920 * 2.0)) / _18875[0]) - float2(2.0);
                                        _18876[1] = (float2(3.0) + _18920) / _18875[1];
                                        _18876[2] = (_18920 / _18875[2]) + float2(2.0);
                                    }
                                    int _26735 = _18927 ? 2 : 3;
                                    int _26050;
                                    float _26053;
                                    _26053 = 0.0;
                                    _26050 = 0;
                                    float _26059;
                                    for (; _26050 < _26735; _26053 = _26059, _26050++)
                                    {
                                        _26059 = _26053;
                                        for (int _26056 = 0; _26056 < _26735; )
                                        {
                                            _26059 += ((_18875[_26056].x * _18875[_26050].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18923 + float2(_18876[_26056].x, _18876[_26050].y)), _18726.xy, _18726.zw), _18527).xy, _18527));
                                            _26056++;
                                            continue;
                                        }
                                    }
                                    _26060 = _26053 * (_18927 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26064 = _26060;
                                break;
                            } while(false);
                            _26066 = _26064;
                            break;
                        }
                        uint _18539 = _18330 - _18433;
                        if (_18539 >= uint(_351._m21.w))
                        {
                            _26066 = 1.0;
                            break;
                        }
                        float _18560 = _351._m27[_18539].w * length(in.m_4076 - _351._m27[_18539].xyz);
                        float3 _18578 = ((in.m_4076 + (_4802 * (_18560 * _351._m25.x))) + (_18364 * (_18560 * _351._m25.y))) - _351._m27[_18539].xyz;
                        float3 _18580 = abs(_18578);
                        float _18582 = _18580.x;
                        float _18584 = _18580.y;
                        bool _18585 = _18582 >= _18584;
                        bool _18593;
                        if (_18585)
                        {
                            _18593 = _18582 >= _18580.z;
                        }
                        else
                        {
                            _18593 = _18585;
                        }
                        float _26030;
                        int _26032;
                        if (_18593)
                        {
                            _26032 = (_18578.x > 0.0) ? 0 : 1;
                            _26030 = _18582;
                        }
                        else
                        {
                            float _18605 = _18580.z;
                            bool _18606 = _18584 >= _18605;
                            int _26033;
                            if (_18606)
                            {
                                _26033 = (_18578.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26033 = (_18578.z > 0.0) ? 4 : 5;
                            }
                            _26032 = _26033;
                            _26030 = _18606 ? _18584 : _18605;
                        }
                        if (_26030 <= 0.0)
                        {
                            _26066 = 1.0;
                            break;
                        }
                        float2 _18643 = float2(dot(_18578, _1272[_26032]), dot(_18578, _1281[_26032])) / float2(_26030 * _351._m24.z);
                        float _18650 = _351._m28[_18539].z + (_351._m28[_18539].w / _26030);
                        if (_18650 > 1.0)
                        {
                            _26066 = 1.0;
                            break;
                        }
                        float2 _18668 = _351._m28[_18539].xy + (float2(float(spvSMod(_26032, 3)), float(_26032 / 3)) * _351._m24.xy);
                        float2 _19063 = _18668 + (float2(0.5 + (0.5 * _18643.x), 0.5 - (0.5 * _18643.y)) * _351._m24.xy);
                        float2 _19076 = _351._m22.xy * 0.5;
                        float4 _19089 = float4(_18668 + _19076, (_18668 + _351._m24.xy) - _19076);
                        float _26048;
                        do
                        {
                            int _19106 = int(_351._m25.z);
                            if (_19106 > 0)
                            {
                                float2 _19140 = _351._m22.xy * _351._m25.w;
                                float _19142 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19150 = 1.0 / float(_19106);
                                float _26046;
                                float _26047;
                                float2 _26049;
                                _26049 = float2(cos(_19142), sin(_19142));
                                _26047 = 0.0;
                                _26046 = 0.0;
                                for (int _26045 = 0; _26045 < _19106; )
                                {
                                    float _19161 = (float(_26045) + 0.5) * _19150;
                                    float2 _19165 = _26049 * sqrt(_19161);
                                    float _19168 = 1.0 - (0.5 * _19161);
                                    _26049 = float2((_26049.x * (-0.7373688220977783203125)) - (_26049.y * 0.675490319728851318359375), (_26049.x * 0.675490319728851318359375) + (_26049.y * (-0.7373688220977783203125)));
                                    _26047 += _19168;
                                    _26046 += (_19168 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19063 + (_19165 * _19140), _19089.xy, _19089.zw), _18650).xy, _18650));
                                    _26045++;
                                    continue;
                                }
                                _26048 = _26046 / _26047;
                                break;
                            }
                            float _26044;
                            do
                            {
                                int _19254 = int(_351._m22.z);
                                if (_19254 <= 0)
                                {
                                    _26044 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19063, _19089.xy, _19089.zw), _18650).xy, _18650);
                                    break;
                                }
                                float2 _19277 = (_19063 / _351._m22.xy) + float2(0.5);
                                float2 _19278 = floor(_19277);
                                float2 _19283 = _19277 - _19278;
                                float2 _19286 = _19278 - float2(0.5);
                                bool _19290 = _19254 == 1;
                                if (_19290)
                                {
                                    float2 _19293 = _19283 * 2.0;
                                    _19238[0] = float2(3.0) - _19293;
                                    _19238[1] = float2(1.0) + _19293;
                                    _19239[0] = ((float2(2.0) - _19283) / _19238[0]) - float2(1.0);
                                    _19239[1] = (_19283 / _19238[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19320 = _19283 * 3.0;
                                    _19238[0] = float2(4.0) - _19320;
                                    _19238[1] = float2(7.0);
                                    _19238[2] = float2(1.0) + _19320;
                                    _19239[0] = ((float2(3.0) - (_19283 * 2.0)) / _19238[0]) - float2(2.0);
                                    _19239[1] = (float2(3.0) + _19283) / _19238[1];
                                    _19239[2] = (_19283 / _19238[2]) + float2(2.0);
                                }
                                int _26738 = _19290 ? 2 : 3;
                                int _26034;
                                float _26037;
                                _26037 = 0.0;
                                _26034 = 0;
                                float _26043;
                                for (; _26034 < _26738; _26037 = _26043, _26034++)
                                {
                                    _26043 = _26037;
                                    for (int _26040 = 0; _26040 < _26738; )
                                    {
                                        _26043 += ((_19238[_26040].x * _19238[_26034].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19286 + float2(_19239[_26040].x, _19239[_26034].y)), _19089.xy, _19089.zw), _18650).xy, _18650));
                                        _26040++;
                                        continue;
                                    }
                                }
                                _26044 = _26037 * (_19290 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26048 = _26044;
                            break;
                        } while(false);
                        _26066 = _26048;
                        break;
                    } while(false);
                    _26183 = _18395 * _26066;
                }
                else
                {
                    _26183 = _18395;
                }
                float3 _5540 = fast::normalize(_18364 + _4791);
                float _5545 = fast::clamp(dot(_24722, _18364), 0.0, 1.0);
                float _5550 = fast::clamp(dot(_24722, _5540), 0.0, 1.0);
                float3 _19425 = _5153 + (_13139 * powr(1.0 - fast::clamp(dot(_4791, _5540), 0.0, 1.0), 5.0));
                float _19439 = ((_5550 * _5550) * _13154) + 1.0;
                _5588 = _26185 + (((((float3(1.0) - _19425) * _5147) + ((_19425 * ((_13149 / ((3.1415927410125732421875 * _19439) * _19439)) * (0.5 / fast::max((_5545 * _13180) + (_25563 * sqrt(((_5545 * _5545) * _13176) + _13149)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5545) * _26183);
            }
            _26264 = _26185;
        }
        else
        {
            _26264 = _26186;
        }
        _26260 = _26264;
    }
    float4 _5605 = _5600.sample(_3045, _4456);
    float _5626 = -length(_4790);
    float _26350;
    if (_351._m9.w != 0.0)
    {
        float _5650 = _351._m9.w * (in.m_4076 - _351._m6.xyz).y;
        float _26347;
        if (abs(_5650) < 9.9999997473787516355514526367188e-05)
        {
            _26347 = 1.0 - (0.5 * _5650);
        }
        else
        {
            _26347 = (1.0 - exp(fast::min(-_5650, 60.0))) / _5650;
        }
        _26350 = 1.0 - exp((_5626 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26347);
    }
    else
    {
        _26350 = 1.0 - exp(_5626 * _351._m7.w);
    }
    float3 _26401;
    if (_351._m34.z > 0.5)
    {
        float3 _26361;
        if (_351._m29.x > 0.5)
        {
            float _19538 = (_351._m29.z * _24722.x) - (_351._m29.w * _24722.z);
            float _19551 = (_351._m29.w * _24722.x) + (_351._m29.z * _24722.z);
            float _19569 = 1.09254801273345947265625 * _19538;
            spvUnsafeArray<float, 9> _22554 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24722.y, 0.48860299587249755859375 * _19551, 0.48860299587249755859375 * _19538, _19569 * _24722.y, (1.09254801273345947265625 * _24722.y) * _19551, 0.3153919875621795654296875 * (((3.0 * _19551) * _19551) - 1.0), _19569 * _19551, 0.546274006366729736328125 * ((_19538 * _19538) - (_24722.y * _24722.y)) });
            spvUnsafeArray<float, 9> _19483 = _22554;
            float3 _26360;
            _26360 = float3(0.0);
            for (int _26359 = 0; _26359 < 9; )
            {
                _26360 += (_3043.read(uint2((int2(496, 256) + int2(_26359, 0))), 0).xyz * _19483[_26359]);
                _26359++;
                continue;
            }
            _26361 = fast::max(_26360, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26361 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24722.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26366;
        if (_351._m34.y > 0.5)
        {
            int _19746 = int(_351._m34.y);
            int _19749 = int(_351._m34.x);
            float3 _26365;
            _26365 = _26361;
            float3 _26615;
            for (int _26364 = 0; _26364 < _19746; _26365 = _26615, _26364++)
            {
                int _19761 = 8 * (_19749 + _26364);
                float4 _19970 = as_type<float4>(_1794._m0[_19761 + 3]);
                float4 _20014 = as_type<float4>(_1794._m0[_19761]);
                float4 _20020 = as_type<float4>(_1794._m0[_19761 + 1]);
                float4 _20026 = as_type<float4>(_1794._m0[_19761 + 2]);
                float3 _19988 = _20014.xyz;
                float _19992 = _20014.w;
                float3 _19995 = _20020.xyz;
                float _19999 = _20020.w;
                float3 _20002 = _20026.xyz;
                float _20006 = _20026.w;
                float3 _20008 = float3(dot(_19988, in.m_4076) + _19992, dot(_19995, in.m_4076) + _19999, dot(_20002, in.m_4076) + _20006);
                float3 _19770 = _19970.xyz;
                float _19772 = _19970.w;
                float _26404;
                do
                {
                    float3 _20038 = _19770 - abs(_20008);
                    float _20046 = fast::min(_20038.x, fast::min(_20038.y, _20038.z));
                    if (_20046 <= 0.0)
                    {
                        _26404 = 0.0;
                        break;
                    }
                    if (_19772 <= 0.0)
                    {
                        _26404 = 1.0;
                        break;
                    }
                    float _20058 = fast::min(_20046 / _19772, 1.0);
                    _26404 = (_20058 * _20058) * (3.0 - (2.0 * _20058));
                    break;
                } while(false);
                if (_26404 <= 0.0)
                {
                    _26615 = _26365;
                    continue;
                }
                float3 _19781 = as_type<float4>(_1794._m0[_19761 + 4]).xyz;
                float4 _20079 = as_type<float4>(_1794._m0[_19761 + 5]);
                int _20085 = int(((device uint*)&_1794._m0[_19761 + 6])[0u]);
                float _20095 = dot(_19988, _24722);
                float _20101 = dot(_19995, _24722);
                float _20107 = dot(_20002, _24722);
                float3 _20108 = float3(_20095, _20101, _20107);
                float3 _19801 = (in.m_4076 + (_24722 * _20079.x)) + (_4791 * _20079.y);
                float3 _19820 = fast::clamp((((float3(dot(_19988, _19801) + _19992, dot(_19995, _19801) + _19999, dot(_20002, _19801) + _20006) + _19770) / fast::max(_19770 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19781) - float3(0.5), float3(0.0), _19781 - float3(1.0));
                int3 _19822 = int3(_19781);
                int3 _19829 = min(int3(_19820), max((_19822 - int3(2)), int3(0)));
                float3 _19833 = _19820 - float3(_19829);
                float _20188 = 0.48860299587249755859375 * _20101;
                float _20191 = 0.48860299587249755859375 * _20107;
                float _20194 = 0.48860299587249755859375 * _20095;
                float _20199 = 1.09254801273345947265625 * _20095;
                float _20202 = _20199 * _20101;
                float _20208 = (1.09254801273345947265625 * _20101) * _20107;
                float _20216 = 0.3153919875621795654296875 * (((3.0 * _20107) * _20107) - 1.0);
                float _20222 = _20199 * _20107;
                float _20236 = 0.546274006366729736328125 * ((_20095 * _20095) - (_20101 * _20101));
                int3 _20255 = _19822 - int3(1);
                int3 _20256 = min(_19829, _20255);
                int _20261 = _19822.x;
                int _20265 = _19822.y;
                int _20273 = _20085 + ((_20256.x + (_20261 * (_20256.y + (_20265 * _20256.z)))) * 4);
                float3 _20276 = float3(1.0) - _19833;
                float3 _20294 = (((((float3(_20256) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _20304 = dot(_20294 * rsqrt(fast::max(dot(_20294, _20294), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                float _20307 = _20276.x;
                float _20309 = _20276.y;
                float _20310 = _20307 * _20309;
                float _20312 = _20276.z;
                int _20336 = _20273 + 3;
                float _20322 = ((_20310 * _20312) * ((0.25 * (_20304 * _20304)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20336])[1u])).y > 0.5);
                int _20366 = _20273 + 1;
                int _20370 = _20273 + 2;
                float2 _20382 = float2(as_type<half2>(_1794._m0[_20273].y));
                float2 _20391 = float2(as_type<half2>(_1794._m0[_20366].x));
                float2 _20400 = float2(as_type<half2>(_1794._m0[_20366].w));
                float2 _20409 = float2(as_type<half2>(_1794._m0[_20370].z));
                float3 _20497 = (((((((float3(float2(as_type<half2>(_1794._m0[_20273].x)), _20382.x) * 0.2820949852466583251953125) + (float3(_20382.y, float2(as_type<half2>(_1794._m0[_20273].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20273].w)), _20391.x) * _20191)) + (float3(_20391.y, float2(as_type<half2>(_1794._m0[_20366].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_20366].z)), _20400.x) * _20202)) + (float3(_20400.y, float2(as_type<half2>(_1794._m0[_20370].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_20370].y)), _20409.x) * _20216)) + (float3(_20409.y, float2(as_type<half2>(_1794._m0[_20370].w))) * _20222);
                int3 _20525 = min((_19829 + int3(1, 0, 0)), _20255);
                int _20542 = _20085 + ((_20525.x + (_20261 * (_20525.y + (_20265 * _20525.z)))) * 4);
                float3 _20563 = (((((float3(_20525) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _20573 = dot(_20563 * rsqrt(fast::max(dot(_20563, _20563), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                float _20579 = _19833.x * _20309;
                int _20605 = _20542 + 3;
                float _20591 = ((_20579 * _20312) * ((0.25 * (_20573 * _20573)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20605])[1u])).y > 0.5);
                int _20635 = _20542 + 1;
                int _20639 = _20542 + 2;
                float2 _20651 = float2(as_type<half2>(_1794._m0[_20542].y));
                float2 _20660 = float2(as_type<half2>(_1794._m0[_20635].x));
                float2 _20669 = float2(as_type<half2>(_1794._m0[_20635].w));
                float2 _20678 = float2(as_type<half2>(_1794._m0[_20639].z));
                float3 _20766 = (((((((float3(float2(as_type<half2>(_1794._m0[_20542].x)), _20651.x) * 0.2820949852466583251953125) + (float3(_20651.y, float2(as_type<half2>(_1794._m0[_20542].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20542].w)), _20660.x) * _20191)) + (float3(_20660.y, float2(as_type<half2>(_1794._m0[_20635].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_20635].z)), _20669.x) * _20202)) + (float3(_20669.y, float2(as_type<half2>(_1794._m0[_20639].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_20639].y)), _20678.x) * _20216)) + (float3(_20678.y, float2(as_type<half2>(_1794._m0[_20639].w))) * _20222);
                int3 _20794 = min((_19829 + int3(0, 1, 0)), _20255);
                int _20811 = _20085 + ((_20794.x + (_20261 * (_20794.y + (_20265 * _20794.z)))) * 4);
                float3 _20832 = (((((float3(_20794) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _20842 = dot(_20832 * rsqrt(fast::max(dot(_20832, _20832), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                float _20848 = _20307 * _19833.y;
                int _20874 = _20811 + 3;
                float _20860 = ((_20848 * _20312) * ((0.25 * (_20842 * _20842)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20874])[1u])).y > 0.5);
                int _20904 = _20811 + 1;
                int _20908 = _20811 + 2;
                float2 _20920 = float2(as_type<half2>(_1794._m0[_20811].y));
                float2 _20929 = float2(as_type<half2>(_1794._m0[_20904].x));
                float2 _20938 = float2(as_type<half2>(_1794._m0[_20904].w));
                float2 _20947 = float2(as_type<half2>(_1794._m0[_20908].z));
                float3 _21035 = (((((((float3(float2(as_type<half2>(_1794._m0[_20811].x)), _20920.x) * 0.2820949852466583251953125) + (float3(_20920.y, float2(as_type<half2>(_1794._m0[_20811].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20811].w)), _20929.x) * _20191)) + (float3(_20929.y, float2(as_type<half2>(_1794._m0[_20904].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_20904].z)), _20938.x) * _20202)) + (float3(_20938.y, float2(as_type<half2>(_1794._m0[_20908].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_20908].y)), _20947.x) * _20216)) + (float3(_20947.y, float2(as_type<half2>(_1794._m0[_20908].w))) * _20222);
                int3 _21063 = min((_19829 + int3(1, 1, 0)), _20255);
                int _21080 = _20085 + ((_21063.x + (_20261 * (_21063.y + (_20265 * _21063.z)))) * 4);
                float3 _21101 = (((((float3(_21063) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _21111 = dot(_21101 * rsqrt(fast::max(dot(_21101, _21101), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                float _21117 = _19833.x * _19833.y;
                int _21143 = _21080 + 3;
                float _21129 = ((_21117 * _20312) * ((0.25 * (_21111 * _21111)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21143])[1u])).y > 0.5);
                int _21173 = _21080 + 1;
                int _21177 = _21080 + 2;
                float2 _21189 = float2(as_type<half2>(_1794._m0[_21080].y));
                float2 _21198 = float2(as_type<half2>(_1794._m0[_21173].x));
                float2 _21207 = float2(as_type<half2>(_1794._m0[_21173].w));
                float2 _21216 = float2(as_type<half2>(_1794._m0[_21177].z));
                float3 _21304 = (((((((float3(float2(as_type<half2>(_1794._m0[_21080].x)), _21189.x) * 0.2820949852466583251953125) + (float3(_21189.y, float2(as_type<half2>(_1794._m0[_21080].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21080].w)), _21198.x) * _20191)) + (float3(_21198.y, float2(as_type<half2>(_1794._m0[_21173].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_21173].z)), _21207.x) * _20202)) + (float3(_21207.y, float2(as_type<half2>(_1794._m0[_21177].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_21177].y)), _21216.x) * _20216)) + (float3(_21216.y, float2(as_type<half2>(_1794._m0[_21177].w))) * _20222);
                int3 _21332 = min((_19829 + int3(0, 0, 1)), _20255);
                int _21349 = _20085 + ((_21332.x + (_20261 * (_21332.y + (_20265 * _21332.z)))) * 4);
                float3 _21370 = (((((float3(_21332) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _21380 = dot(_21370 * rsqrt(fast::max(dot(_21370, _21370), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                int _21412 = _21349 + 3;
                float _21398 = ((_20310 * _19833.z) * ((0.25 * (_21380 * _21380)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21412])[1u])).y > 0.5);
                int _21442 = _21349 + 1;
                int _21446 = _21349 + 2;
                float2 _21458 = float2(as_type<half2>(_1794._m0[_21349].y));
                float2 _21467 = float2(as_type<half2>(_1794._m0[_21442].x));
                float2 _21476 = float2(as_type<half2>(_1794._m0[_21442].w));
                float2 _21485 = float2(as_type<half2>(_1794._m0[_21446].z));
                float3 _21573 = (((((((float3(float2(as_type<half2>(_1794._m0[_21349].x)), _21458.x) * 0.2820949852466583251953125) + (float3(_21458.y, float2(as_type<half2>(_1794._m0[_21349].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21349].w)), _21467.x) * _20191)) + (float3(_21467.y, float2(as_type<half2>(_1794._m0[_21442].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_21442].z)), _21476.x) * _20202)) + (float3(_21476.y, float2(as_type<half2>(_1794._m0[_21446].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_21446].y)), _21485.x) * _20216)) + (float3(_21485.y, float2(as_type<half2>(_1794._m0[_21446].w))) * _20222);
                float4 _19900 = (((float4((_20497 + (float3(float2(as_type<half2>(_1794._m0[_20336].x)), float2(as_type<half2>(_1794._m0[_20336].y)).x) * _20236)) * _20322, _20322) + float4((_20766 + (float3(float2(as_type<half2>(_1794._m0[_20605].x)), float2(as_type<half2>(_1794._m0[_20605].y)).x) * _20236)) * _20591, _20591)) + float4((_21035 + (float3(float2(as_type<half2>(_1794._m0[_20874].x)), float2(as_type<half2>(_1794._m0[_20874].y)).x) * _20236)) * _20860, _20860)) + float4((_21304 + (float3(float2(as_type<half2>(_1794._m0[_21143].x)), float2(as_type<half2>(_1794._m0[_21143].y)).x) * _20236)) * _21129, _21129)) + float4((_21573 + (float3(float2(as_type<half2>(_1794._m0[_21412].x)), float2(as_type<half2>(_1794._m0[_21412].y)).x) * _20236)) * _21398, _21398);
                int3 _21601 = min((_19829 + int3(1, 0, 1)), _20255);
                int _21618 = _20085 + ((_21601.x + (_20261 * (_21601.y + (_20265 * _21601.z)))) * 4);
                float3 _21639 = (((((float3(_21601) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _21649 = dot(_21639 * rsqrt(fast::max(dot(_21639, _21639), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                int _21681 = _21618 + 3;
                float _21667 = ((_20579 * _19833.z) * ((0.25 * (_21649 * _21649)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21681])[1u])).y > 0.5);
                int _21711 = _21618 + 1;
                int _21715 = _21618 + 2;
                float2 _21727 = float2(as_type<half2>(_1794._m0[_21618].y));
                float2 _21736 = float2(as_type<half2>(_1794._m0[_21711].x));
                float2 _21745 = float2(as_type<half2>(_1794._m0[_21711].w));
                float2 _21754 = float2(as_type<half2>(_1794._m0[_21715].z));
                float3 _21842 = (((((((float3(float2(as_type<half2>(_1794._m0[_21618].x)), _21727.x) * 0.2820949852466583251953125) + (float3(_21727.y, float2(as_type<half2>(_1794._m0[_21618].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21618].w)), _21736.x) * _20191)) + (float3(_21736.y, float2(as_type<half2>(_1794._m0[_21711].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_21711].z)), _21745.x) * _20202)) + (float3(_21745.y, float2(as_type<half2>(_1794._m0[_21715].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_21715].y)), _21754.x) * _20216)) + (float3(_21754.y, float2(as_type<half2>(_1794._m0[_21715].w))) * _20222);
                int3 _21870 = min((_19829 + int3(0, 1, 1)), _20255);
                int _21887 = _20085 + ((_21870.x + (_20261 * (_21870.y + (_20265 * _21870.z)))) * 4);
                float3 _21908 = (((((float3(_21870) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _21918 = dot(_21908 * rsqrt(fast::max(dot(_21908, _21908), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                int _21950 = _21887 + 3;
                float _21936 = ((_20848 * _19833.z) * ((0.25 * (_21918 * _21918)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21950])[1u])).y > 0.5);
                int _21980 = _21887 + 1;
                int _21984 = _21887 + 2;
                float2 _21996 = float2(as_type<half2>(_1794._m0[_21887].y));
                float2 _22005 = float2(as_type<half2>(_1794._m0[_21980].x));
                float2 _22014 = float2(as_type<half2>(_1794._m0[_21980].w));
                float2 _22023 = float2(as_type<half2>(_1794._m0[_21984].z));
                float3 _22111 = (((((((float3(float2(as_type<half2>(_1794._m0[_21887].x)), _21996.x) * 0.2820949852466583251953125) + (float3(_21996.y, float2(as_type<half2>(_1794._m0[_21887].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21887].w)), _22005.x) * _20191)) + (float3(_22005.y, float2(as_type<half2>(_1794._m0[_21980].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_21980].z)), _22014.x) * _20202)) + (float3(_22014.y, float2(as_type<half2>(_1794._m0[_21984].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_21984].y)), _22023.x) * _20216)) + (float3(_22023.y, float2(as_type<half2>(_1794._m0[_21984].w))) * _20222);
                int3 _22139 = min((_19829 + int3(1)), _20255);
                int _22156 = _20085 + ((_22139.x + (_20261 * (_22139.y + (_20265 * _22139.z)))) * 4);
                float3 _22177 = (((((float3(_22139) + float3(0.5)) / _19781) * _19770) * 2.0) - _19770) - _20008;
                float _22187 = dot(_22177 * rsqrt(fast::max(dot(_22177, _22177), 1.0000000133514319600180897396058e-10)), _20108) + 1.0;
                int _22219 = _22156 + 3;
                float _22205 = ((_21117 * _19833.z) * ((0.25 * (_22187 * _22187)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_22219])[1u])).y > 0.5);
                int _22249 = _22156 + 1;
                int _22253 = _22156 + 2;
                float2 _22265 = float2(as_type<half2>(_1794._m0[_22156].y));
                float2 _22274 = float2(as_type<half2>(_1794._m0[_22249].x));
                float2 _22283 = float2(as_type<half2>(_1794._m0[_22249].w));
                float2 _22292 = float2(as_type<half2>(_1794._m0[_22253].z));
                float3 _22380 = (((((((float3(float2(as_type<half2>(_1794._m0[_22156].x)), _22265.x) * 0.2820949852466583251953125) + (float3(_22265.y, float2(as_type<half2>(_1794._m0[_22156].z))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_22156].w)), _22274.x) * _20191)) + (float3(_22274.y, float2(as_type<half2>(_1794._m0[_22249].y))) * _20194)) + (float3(float2(as_type<half2>(_1794._m0[_22249].z)), _22283.x) * _20202)) + (float3(_22283.y, float2(as_type<half2>(_1794._m0[_22253].x))) * _20208)) + (float3(float2(as_type<half2>(_1794._m0[_22253].y)), _22292.x) * _20216)) + (float3(_22292.y, float2(as_type<half2>(_1794._m0[_22253].w))) * _20222);
                float4 _19939 = ((_19900 + float4((_21842 + (float3(float2(as_type<half2>(_1794._m0[_21681].x)), float2(as_type<half2>(_1794._m0[_21681].y)).x) * _20236)) * _21667, _21667)) + float4((_22111 + (float3(float2(as_type<half2>(_1794._m0[_21950].x)), float2(as_type<half2>(_1794._m0[_21950].y)).x) * _20236)) * _21936, _21936)) + float4((_22380 + (float3(float2(as_type<half2>(_1794._m0[_22219].x)), float2(as_type<half2>(_1794._m0[_22219].y)).x) * _20236)) * _22205, _22205);
                float _19943 = _19939.w;
                float3 _26616;
                if (_19943 > 9.9999997473787516355514526367188e-06)
                {
                    _26616 = mix(_26365, (fast::max(_19939.xyz, float3(0.0)) / float3(_19943)) * _20079.z, float3(_26404));
                }
                else
                {
                    _26616 = _26365;
                }
                _26615 = _26616;
            }
            _26366 = _26365;
        }
        else
        {
            _26366 = _26361;
        }
        _26401 = _26366 * _25677;
    }
    else
    {
        _26401 = mix(mix(_26260, _25522, float3(_3388._m1.y)) + (((_3388._m5.xyz * _5605.xyz) * (float3(1.0) + in.m_4804.yzw)) * in.m_5108.z), _351._m7.xyz, float3(_26350));
    }
    float3 _26402;
    if (_351._m33.w > 0.5)
    {
        _26402 = _26401 / (float3(1.0) + _26401);
    }
    else
    {
        _26402 = _26401;
    }
    out.m_5750 = float4(_26402, ((in.m_4475.w * _3388._m0.w) * _24417.w) * in.m_4495.w);
    float2 _26403;
    do
    {
        if (in.m_5760.w <= 0.0)
        {
            _26403 = float2(0.0);
            break;
        }
        _26403 = ((in.m_5760.xy / float2(in.m_5760.w)) - (in.m_5759.xy / float2(in.m_5759.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5758 = _26403;
    return out;
}

