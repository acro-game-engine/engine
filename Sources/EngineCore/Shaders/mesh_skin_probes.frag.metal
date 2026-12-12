// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 89168fe6e2b29d0c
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

struct _485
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

struct _1680
{
    uint _m0[1];
};

struct _1942
{
    uint _m0[1];
};

struct _2470
{
    uint4 _m0[1];
};

struct _4061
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

struct _4740
{
    float4 _m0[1024];
};

struct _4774
{
    float4 _m0[1024];
};

struct _4782
{
    float4 _m0[1024];
};

struct _4874
{
    uint4 _m0[1024];
};

struct _4895
{
    uint4 _m0[1024];
};

struct _4989
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _40982 = {};
constant float2 _41020 = {};
constant float4 _41035 = {};
constant float _44935 = {};

constant spvUnsafeArray<float3, 4> _1161 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1478 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1487 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2543 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3775 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _5096 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_8194 [[color(0)]];
    float2 m_8202 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4749 [[user(locn0)]];
    float3 m_4132 [[user(locn1)]];
    float2 m_6715 [[user(locn2)]];
    float4 m_7310 [[user(locn3)]];
    float3 m_4165 [[user(locn4)]];
    float4 m_7629 [[user(locn5)]];
    float4 m_8203 [[user(locn6)]];
    float4 m_8204 [[user(locn7)]];
    float4 m_4137 [[user(locn8)]];
    float3 m_4271 [[user(locn11)]];
    float3 m_4273 [[user(locn12)]];
    float3 m_4275 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _4061& _4063 [[buffer(2)]], constant _4740& _4742 [[buffer(3)]], constant _4774& _4776 [[buffer(4)]], constant _4782& _4784 [[buffer(5)]], constant _4874& _4876 [[buffer(6)]], constant _4895& _4897 [[buffer(7)]], constant _485& _487 [[buffer(15)]], constant _4989& _4991 [[buffer(16)]], const device _2470& _2472 [[buffer(21)]], const device _1680& _1682 [[buffer(22)]], const device _1942& _1944 [[buffer(24)]], texture2d<float> _507 [[texture(0)]], texture2d<float> _7301 [[texture(1)]], texture2d<float> _7708 [[texture(2)]], texture2d<float> _4526 [[texture(3)]], texture2d<float> _7392 [[texture(4)]], texture2d<float> _8023 [[texture(5)]], texture2d<float> _3718 [[texture(6)]], texture2d<float> _3819 [[texture(7)]], sampler _507Smplr [[sampler(0)]], sampler _3720 [[sampler(1)]], sampler _3821 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _7291 = float2(dot(_4063._m2.xy, in.m_6715) + _4063._m2.z, dot(_4063._m3.xy, in.m_6715) + _4063._m3.z);
    bool _7295 = _4063._m7.x > 0.0;
    float4 _40951;
    float3 _40969;
    float3 _40989;
    float2 _41008;
    float4 _41027;
    float2 _41052;
    float4 _41072;
    float2 _41099;
    float4 _41121;
    if (_7295)
    {
        float3 _8352 = fast::normalize(transpose(float3x3(in.m_4271, in.m_4273, in.m_4275)) * fast::normalize(in.m_4132));
        float3 _8358 = fast::max(abs(_8352) - float3(0.5), float3(0.0));
        float3 _8361 = _8358 * _8358;
        float3 _8373 = _8361 / float3(fast::max((_8361.x + _8361.y) + _8361.z, 9.9999999392252902907785028219223e-09));
        float3 _8376 = in.m_4165 * _4063._m7.x;
        float3 _8378 = dfdx(in.m_4165);
        float3 _8380 = _8378 * _4063._m7.x;
        float3 _8382 = dfdy(in.m_4165);
        float3 _8384 = _8382 * _4063._m7.x;
        bool _8443 = (_4063._m7.y > 0.5) && (_4063._m7.y < 1.5);
        float2 _40939;
        if (_8443)
        {
            _40939 = _8376.yz;
        }
        else
        {
            _40939 = float2(_8376.z, -_8376.y);
        }
        float2 _8392 = _40939 + _4063._m7.zw;
        bool _8460 = _4063._m7.y > 1.5;
        float2 _40940;
        if (_8460)
        {
            _40940 = _8376.zx;
        }
        else
        {
            _40940 = _8376.xz;
        }
        float2 _8397 = _40940 + _4063._m7.zw;
        float2 _40941;
        if (_8443)
        {
            _40941 = _8376.yx;
        }
        else
        {
            _40941 = float2(_8376.x, -_8376.y);
        }
        float2 _8402 = _40941 + _4063._m7.zw;
        float2 _40942;
        if (_8443)
        {
            _40942 = _8380.yz;
        }
        else
        {
            _40942 = float2(_8380.z, -_8380.y);
        }
        float2 _40943;
        if (_8443)
        {
            _40943 = _8384.yz;
        }
        else
        {
            _40943 = float2(_8384.z, -_8384.y);
        }
        float4 _8413 = float4(_40942, _40943);
        float2 _40944;
        if (_8460)
        {
            _40944 = _8380.zx;
        }
        else
        {
            _40944 = _8380.xz;
        }
        float2 _40945;
        if (_8460)
        {
            _40945 = _8384.zx;
        }
        else
        {
            _40945 = _8384.xz;
        }
        float4 _8424 = float4(_40944, _40945);
        float2 _40946;
        if (_8443)
        {
            _40946 = _8380.yx;
        }
        else
        {
            _40946 = float2(_8380.x, -_8380.y);
        }
        float2 _40947;
        if (_8443)
        {
            _40947 = _8384.yx;
        }
        else
        {
            _40947 = float2(_8384.x, -_8384.y);
        }
        float4 _8435 = float4(_40946, _40947);
        float _8599 = _8373.x;
        float4 _40948;
        if (_8599 > 0.0)
        {
            _40948 = _7301.sample(_3720, _8392, gradient2d(_8413.xy, _8413.zw)) * _8599;
        }
        else
        {
            _40948 = float4(0.0);
        }
        float _8618 = _8373.y;
        float4 _40949;
        if (_8618 > 0.0)
        {
            _40949 = _40948 + (_7301.sample(_3720, _8397, gradient2d(_8424.xy, _8424.zw)) * _8618);
        }
        else
        {
            _40949 = _40948;
        }
        float _8637 = _8373.z;
        float4 _40950;
        if (_8637 > 0.0)
        {
            _40950 = _40949 + (_7301.sample(_3720, _8402, gradient2d(_8435.xy, _8435.zw)) * _8637);
        }
        else
        {
            _40950 = _40949;
        }
        _41121 = _8435;
        _41099 = _8402;
        _41072 = _8424;
        _41052 = _8397;
        _41027 = _8413;
        _41008 = _8392;
        _40989 = _8373;
        _40969 = _8352;
        _40951 = _40950;
    }
    else
    {
        _41121 = _41035;
        _41099 = _41020;
        _41072 = _41035;
        _41052 = _41020;
        _41027 = _41035;
        _41008 = _41020;
        _40989 = _40982;
        _40969 = _40982;
        _40951 = _7301.sample(_3720, _7291);
    }
    float3 _7319 = (in.m_7310.xyz * _4063._m0.xyz) * _40951.xyz;
    float3 _40954;
    if (_4063._m1.x > 0.5)
    {
        float2 _7340 = floor(in.m_4749.xz * float2(0.5));
        _40954 = _7319 * ((mod(abs(_7340.x + _7340.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40954 = _7319;
    }
    float3 _41326;
    float _41915;
    float2 _41989;
    if (_4063._m3.w > 0.5)
    {
        float3 _8714;
        float2 _8721;
        float _40952;
        do
        {
            float3 _8685 = float4(_4063._m2.w, _4063._m3.w, 0.0, 0.0).xyy;
            float3 _8688 = floor(_8685 * float3(1.52587890625e-05));
            float3 _8693 = _8685 - (_8688 * 65536.0);
            float3 _8696 = floor(_8693 * float3(0.00390625));
            float3 _8704 = _8693 - (_8696 * 256.0);
            _8714 = (float3(_8704.x, _8696.x, _8688.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8721 = float2(_8704.y, _8696.y) * float2(0.0039215688593685626983642578125);
            float _8724 = _8688.y - 128.0;
            float _8730 = floor(_8724 * 0.03125) * 0.3333333432674407958984375;
            float3 _8736 = fast::normalize(in.m_4132);
            float _8740 = dot(_8736, in.m_4137.xyz);
            float _8752 = (_8740 / fast::max(length(in.m_4137.xyz - (_8736 * _8740)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8752) < (-2.0))
            {
                _40952 = 0.0;
                break;
            }
            float3 _8760 = in.m_4165 * (4.0 * exp2(mod(_8724, 32.0) * 0.3333333432674407958984375));
            float3 _8804 = floor(_8760);
            float3 _8807 = _8760 - _8804;
            float3 _8815 = (_8807 * _8807) * (float3(3.0) - (_8807 * 2.0));
            uint3 _8882 = uint3(int3(_8804));
            uint _8895 = (((_8882.x * 1597334677u) ^ (_8882.y * 3812015801u)) ^ (_8882.z * 2798796415u)) * 1597334677u;
            uint3 _8910 = uint3(int3(_8804 + float3(1.0, 0.0, 0.0)));
            uint _8923 = (((_8910.x * 1597334677u) ^ (_8910.y * 3812015801u)) ^ (_8910.z * 2798796415u)) * 1597334677u;
            float _8824 = _8815.x;
            uint3 _8938 = uint3(int3(_8804 + float3(0.0, 1.0, 0.0)));
            uint _8951 = (((_8938.x * 1597334677u) ^ (_8938.y * 3812015801u)) ^ (_8938.z * 2798796415u)) * 1597334677u;
            uint3 _8966 = uint3(int3(_8804 + float3(1.0, 1.0, 0.0)));
            uint _8979 = (((_8966.x * 1597334677u) ^ (_8966.y * 3812015801u)) ^ (_8966.z * 2798796415u)) * 1597334677u;
            float _8840 = _8815.y;
            uint3 _8994 = uint3(int3(_8804 + float3(0.0, 0.0, 1.0)));
            uint _9007 = (((_8994.x * 1597334677u) ^ (_8994.y * 3812015801u)) ^ (_8994.z * 2798796415u)) * 1597334677u;
            uint3 _9022 = uint3(int3(_8804 + float3(1.0, 0.0, 1.0)));
            uint _9035 = (((_9022.x * 1597334677u) ^ (_9022.y * 3812015801u)) ^ (_9022.z * 2798796415u)) * 1597334677u;
            uint3 _9050 = uint3(int3(_8804 + float3(0.0, 1.0, 1.0)));
            uint _9063 = (((_9050.x * 1597334677u) ^ (_9050.y * 3812015801u)) ^ (_9050.z * 2798796415u)) * 1597334677u;
            uint3 _9078 = uint3(int3(_8804 + float3(1.0)));
            uint _9091 = (((_9078.x * 1597334677u) ^ (_9078.y * 3812015801u)) ^ (_9078.z * 2798796415u)) * 1597334677u;
            float3 _8766 = (_8760 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _9117 = floor(_8766);
            float3 _9120 = _8766 - _9117;
            float3 _9128 = (_9120 * _9120) * (float3(3.0) - (_9120 * 2.0));
            uint3 _9195 = uint3(int3(_9117));
            uint _9208 = (((_9195.x * 1597334677u) ^ (_9195.y * 3812015801u)) ^ (_9195.z * 2798796415u)) * 1597334677u;
            uint3 _9223 = uint3(int3(_9117 + float3(1.0, 0.0, 0.0)));
            uint _9236 = (((_9223.x * 1597334677u) ^ (_9223.y * 3812015801u)) ^ (_9223.z * 2798796415u)) * 1597334677u;
            float _9137 = _9128.x;
            uint3 _9251 = uint3(int3(_9117 + float3(0.0, 1.0, 0.0)));
            uint _9264 = (((_9251.x * 1597334677u) ^ (_9251.y * 3812015801u)) ^ (_9251.z * 2798796415u)) * 1597334677u;
            uint3 _9279 = uint3(int3(_9117 + float3(1.0, 1.0, 0.0)));
            uint _9292 = (((_9279.x * 1597334677u) ^ (_9279.y * 3812015801u)) ^ (_9279.z * 2798796415u)) * 1597334677u;
            float _9153 = _9128.y;
            uint3 _9307 = uint3(int3(_9117 + float3(0.0, 0.0, 1.0)));
            uint _9320 = (((_9307.x * 1597334677u) ^ (_9307.y * 3812015801u)) ^ (_9307.z * 2798796415u)) * 1597334677u;
            uint3 _9335 = uint3(int3(_9117 + float3(1.0, 0.0, 1.0)));
            uint _9348 = (((_9335.x * 1597334677u) ^ (_9335.y * 3812015801u)) ^ (_9335.z * 2798796415u)) * 1597334677u;
            uint3 _9363 = uint3(int3(_9117 + float3(0.0, 1.0, 1.0)));
            uint _9376 = (((_9363.x * 1597334677u) ^ (_9363.y * 3812015801u)) ^ (_9363.z * 2798796415u)) * 1597334677u;
            uint3 _9391 = uint3(int3(_9117 + float3(1.0)));
            uint _9404 = (((_9391.x * 1597334677u) ^ (_9391.y * 3812015801u)) ^ (_9391.z * 2798796415u)) * 1597334677u;
            float _8771 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8730);
            float _8775 = ((mix(mix(mix(float((_8895 ^ (_8895 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8923 ^ (_8923 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8824), mix(float((_8951 ^ (_8951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8979 ^ (_8979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8824), _8840), mix(mix(float((_9007 ^ (_9007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9035 ^ (_9035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8824), mix(float((_9063 ^ (_9063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9091 ^ (_9091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8824), _8840), _8815.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_9208 ^ (_9208 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9236 ^ (_9236 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9137), mix(float((_9264 ^ (_9264 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9292 ^ (_9292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9137), _9153), mix(mix(float((_9320 ^ (_9320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9348 ^ (_9348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9137), mix(float((_9376 ^ (_9376 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9404 ^ (_9404 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9137), _9153), _9128.z) * 0.3499999940395355224609375)) - 0.5;
            _40952 = smoothstep(-_8771, _8771, (_8752 + (-24.450000762939453125)) + (_8775 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8730)));
            break;
        } while(false);
        _41989 = _8721;
        _41915 = _40952;
        _41326 = mix(_40954, (in.m_7310.xyz * _8714) * mix(float3(1.0), _40951.xyz * 2.0, float3(0.5)), float3(_40952));
    }
    else
    {
        _41989 = float2(0.0);
        _41915 = 0.0;
        _41326 = _40954;
    }
    float3 _7382 = fast::normalize(in.m_4132);
    bool _7386 = _4063._m6.w < (-0.5);
    float3 _40958;
    float3 _40966;
    float4 _41798;
    if (_7386)
    {
        float4 _7397 = _7392.sample(_3720, in.m_6715);
        float3 _7407 = in.m_4137.xyz - (_7382 * dot(_7382, in.m_4137.xyz));
        float3 _40957;
        if (dot(_7407, _7407) > 9.9999999600419720025001879548654e-13)
        {
            float3 _7415 = fast::normalize(_7407);
            _40957 = fast::normalize(((_7415 * ((_7397.x * 2.0) - 1.0)) + ((cross(_7382, _7415) * ((in.m_4137.w < 0.0) ? (-1.0) : 1.0)) * ((_7397.y * 2.0) - 1.0))) + (_7382 * ((_7397.z * 2.0) - 1.0)));
        }
        else
        {
            _40957 = _7382;
        }
        float3 _40984;
        if (_7295)
        {
            _40984 = fast::normalize(transpose(float3x3(in.m_4271, in.m_4273, in.m_4275)) * _40957);
        }
        else
        {
            _40984 = _40969;
        }
        _41798 = _7397;
        _40966 = _40984;
        _40958 = _40957;
    }
    else
    {
        _41798 = float4(0.5, 0.5, 1.0, 1.0);
        _40966 = _40969;
        _40958 = _7382;
    }
    bool _7471 = _4063._m6.y > 0.5;
    float3 _41144;
    if (_7471 && _7295)
    {
        bool _9451 = (_4063._m7.y > 0.5) && (_4063._m7.y < 1.5);
        float3 _9454 = sign(_40966 + float3(9.9999999747524270787835121154785e-07));
        float3 _41090;
        if (_40989.x > 0.0)
        {
            bool3 _9460 = bool3(_9451);
            float3 _9461 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _9460);
            float3 _9464 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _9460);
            float3 _9469 = float3(_9454.x, 0.0, 0.0);
            float4 _9582 = _4526.sample(_3720, _41008, gradient2d(_41027.xy, _41027.zw));
            float3 _41040;
            if (_4063._m6.z > 0.5)
            {
                float2 _41039;
                if (_4063._m6.z > 1.5)
                {
                    _41039 = _9582.xw;
                }
                else
                {
                    _41039 = _9582.xy;
                }
                float2 _9644 = (_41039 * 2.0) - float2(1.0);
                _41040 = float3(_9644, sqrt(fast::clamp(1.0 - dot(_9644, _9644), 0.0, 1.0)));
            }
            else
            {
                _41040 = (_9582.xyz * 2.0) - float3(1.0);
            }
            float2 _9666 = _41040.xy * _4063._m4.z;
            float3 _38624 = _41040;
            _38624.x = _9666.x;
            _38624.y = _9666.y;
            float3 _9594 = float3(dot(_40966, _9461), dot(_40966, _9464), dot(_40966, _9469)) + float3(0.0, 0.0, 1.0);
            float3 _9596 = _38624 * float3(-1.0, -1.0, 1.0);
            float3 _9607 = ((_9594 * dot(_9594, _9596)) / float3(_9594.z)) - _9596;
            _41090 = (((_9461 * _9607.x) + (_9464 * _9607.y)) + (_9469 * _9607.z)) * _40989.x;
        }
        else
        {
            _41090 = float3(0.0);
        }
        float3 _41139;
        if (_40989.y > 0.0)
        {
            bool3 _9485 = bool3(_4063._m7.y > 1.5);
            float3 _9486 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _9485);
            float3 _9490 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _9485);
            float3 _9495 = float3(0.0, _9454.y, 0.0);
            float4 _9687 = _4526.sample(_3720, _41052, gradient2d(_41072.xy, _41072.zw));
            float3 _41084;
            if (_4063._m6.z > 0.5)
            {
                float2 _41083;
                if (_4063._m6.z > 1.5)
                {
                    _41083 = _9687.xw;
                }
                else
                {
                    _41083 = _9687.xy;
                }
                float2 _9749 = (_41083 * 2.0) - float2(1.0);
                _41084 = float3(_9749, sqrt(fast::clamp(1.0 - dot(_9749, _9749), 0.0, 1.0)));
            }
            else
            {
                _41084 = (_9687.xyz * 2.0) - float3(1.0);
            }
            float2 _9771 = _41084.xy * _4063._m4.z;
            float3 _38635 = _41084;
            _38635.x = _9771.x;
            _38635.y = _9771.y;
            float3 _9699 = float3(dot(_40966, _9486), dot(_40966, _9490), dot(_40966, _9495)) + float3(0.0, 0.0, 1.0);
            float3 _9701 = _38635 * float3(-1.0, -1.0, 1.0);
            float3 _9712 = ((_9699 * dot(_9699, _9701)) / float3(_9699.z)) - _9701;
            _41139 = _41090 + ((((_9486 * _9712.x) + (_9490 * _9712.y)) + (_9495 * _9712.z)) * _40989.y);
        }
        else
        {
            _41139 = _41090;
        }
        float3 _41140;
        if (_40989.z > 0.0)
        {
            bool3 _9510 = bool3(_9451);
            float3 _9511 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _9510);
            float3 _9514 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _9510);
            float3 _9519 = float3(0.0, 0.0, _9454.z);
            float4 _9792 = _4526.sample(_3720, _41099, gradient2d(_41121.xy, _41121.zw));
            float3 _41133;
            if (_4063._m6.z > 0.5)
            {
                float2 _41132;
                if (_4063._m6.z > 1.5)
                {
                    _41132 = _9792.xw;
                }
                else
                {
                    _41132 = _9792.xy;
                }
                float2 _9854 = (_41132 * 2.0) - float2(1.0);
                _41133 = float3(_9854, sqrt(fast::clamp(1.0 - dot(_9854, _9854), 0.0, 1.0)));
            }
            else
            {
                _41133 = (_9792.xyz * 2.0) - float3(1.0);
            }
            float2 _9876 = _41133.xy * _4063._m4.z;
            float3 _38646 = _41133;
            _38646.x = _9876.x;
            _38646.y = _9876.y;
            float3 _9804 = float3(dot(_40966, _9511), dot(_40966, _9514), dot(_40966, _9519)) + float3(0.0, 0.0, 1.0);
            float3 _9806 = _38646 * float3(-1.0, -1.0, 1.0);
            float3 _9817 = ((_9804 * dot(_9804, _9806)) / float3(_9804.z)) - _9806;
            _41140 = _41139 + ((((_9511 * _9817.x) + (_9514 * _9817.y)) + (_9519 * _9817.z)) * _40989.z);
        }
        else
        {
            _41140 = _41139;
        }
        float3 _9540 = cross(in.m_4271, in.m_4273);
        _41144 = fast::normalize((float3x3(cross(in.m_4273, in.m_4275), cross(in.m_4275, in.m_4271), _9540) * _41140) * ((dot(_9540, in.m_4275) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _41145;
        if (_7471)
        {
            float3 _7492 = in.m_4137.xyz - (_40958 * dot(_40958, in.m_4137.xyz));
            float3 _41146;
            if (dot(_7492, _7492) > 9.9999999600419720025001879548654e-13)
            {
                float3 _7500 = fast::normalize(_7492);
                float4 _7515 = _4526.sample(_3720, _7291);
                float3 _40961;
                if (_4063._m6.z > 0.5)
                {
                    float2 _40960;
                    if (_4063._m6.z > 1.5)
                    {
                        _40960 = _7515.xw;
                    }
                    else
                    {
                        _40960 = _7515.xy;
                    }
                    float2 _7536 = (_40960 * 2.0) - float2(1.0);
                    _40961 = float3(_7536, sqrt(fast::clamp(1.0 - dot(_7536, _7536), 0.0, 1.0)));
                }
                else
                {
                    _40961 = (_7515.xyz * 2.0) - float3(1.0);
                }
                float2 _7558 = _40961.xy * _4063._m4.z;
                _41146 = fast::normalize(((_7500 * _7558.x) + ((cross(_40958, _7500) * ((in.m_4137.w < 0.0) ? (-1.0) : 1.0)) * _7558.y)) + (_40958 * _40961.z));
            }
            else
            {
                _41146 = _40958;
            }
            _41145 = _41146;
        }
        else
        {
            _41145 = _40958;
        }
        _41144 = _41145;
    }
    bool _7581 = _4063._m5.w > 0.5;
    float _41141;
    if (_7581)
    {
        _41141 = fast::clamp(_4063._m1.z, 0.0, 1.0);
    }
    else
    {
        _41141 = 0.0;
    }
    bool _7597;
    if (_7581)
    {
        _7597 = !gl_FrontFacing;
    }
    else
    {
        _7597 = _7581;
    }
    float3 _41256;
    if (_7597 && (_41141 <= 0.0))
    {
        _41256 = -_41144;
    }
    else
    {
        _41256 = _41144;
    }
    float3 _7609 = fast::normalize(_487._m4.xyz);
    float3 _7615 = _487._m6.xyz - in.m_4749;
    float3 _7616 = fast::normalize(_7615);
    float3 _7621 = fast::normalize(_7609 + _7616);
    float3 _7627 = _7382 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7632 = in.m_7629.x > 0.5;
    float3 _42055;
    float _42098;
    if ((_487._m5.w > 0.5) && _7632)
    {
        float _9918;
        float _41224;
        float3 _41225;
        do
        {
            int _9910 = int(_487._m21.x);
            _9918 = dot(_487._m20.xyz, in.m_4749) + _487._m20.w;
            int _41147;
            _41147 = 0;
            for (;;)
            {
                bool _9924 = _41147 < (_9910 - 1);
                bool _9932;
                if (_9924)
                {
                    _9932 = _9918 > _487._m16[_41147];
                }
                else
                {
                    _9932 = _9924;
                }
                if (_9932)
                {
                    _41147++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9918 > _487._m16[_41147])
            {
                _41225 = float3(1.0);
                _41224 = 1.0;
                break;
            }
            float _10053;
            bool _10054;
            float _9950 = dot(_7627, _7609);
            float _9956 = sqrt(fast::max(1.0 - (_9950 * _9950), 0.0));
            float _41149;
            do
            {
                _10053 = _487._m25.z;
                _10054 = _10053 <= 0.0;
                if (_10054)
                {
                    _41149 = _487._m22.z;
                    break;
                }
                _41149 = fast::max(_487._m25.w * (length(float3(_487._m14[_41147][0].x, _487._m14[_41147][1].x, _487._m14[_41147][2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                break;
            } while(false);
            float _41167;
            do
            {
                float4 _10111 = _487._m14[_41147] * float4(in.m_4749 + (_7627 * (_487._m18[_41147] * (1.0 + (_41149 * _9956)))), 1.0);
                float _10114 = _10111.x;
                bool _10115 = _10114 < 0.0;
                bool _10122;
                if (!_10115)
                {
                    _10122 = _10114 > 1.0;
                }
                else
                {
                    _10122 = _10115;
                }
                bool _10129;
                if (!_10122)
                {
                    _10129 = _10111.y < 0.0;
                }
                else
                {
                    _10129 = _10122;
                }
                bool _10136;
                if (!_10129)
                {
                    _10136 = _10111.y > 1.0;
                }
                else
                {
                    _10136 = _10129;
                }
                if (_10136)
                {
                    _41167 = 1.0;
                    break;
                }
                float2 _10149 = float2(float(_41147 & 1), float(_41147 >> 1)) * _487._m23.xy;
                float _10156 = fast::min(_10111.z, 1.0) - _487._m19[_41147];
                float2 _10179 = _10149 + (_10111.xy * _487._m23.xy);
                float2 _10192 = _487._m22.xy * 0.5;
                float4 _10205 = float4(_10149 + _10192, (_10149 + _487._m23.xy) - _10192);
                float _41165;
                do
                {
                    int _10222 = int(_10053);
                    if (_10222 > 0)
                    {
                        float2 _10256 = _487._m22.xy * _41149;
                        float _10258 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _10266 = 1.0 / float(_10222);
                        float _41163;
                        float _41164;
                        float2 _41166;
                        _41166 = float2(cos(_10258), sin(_10258));
                        _41164 = 0.0;
                        _41163 = 0.0;
                        for (int _41162 = 0; _41162 < _10222; )
                        {
                            float _10277 = (float(_41162) + 0.5) * _10266;
                            float _10284 = 1.0 - (0.5 * _10277);
                            float2 _10294 = fast::clamp(_10179 + ((_41166 * sqrt(_10277)) * _10256), _10205.xy, _10205.zw);
                            _41166 = float2((_41166.x * (-0.7373688220977783203125)) - (_41166.y * 0.675490319728851318359375), (_41166.x * 0.675490319728851318359375) + (_41166.y * (-0.7373688220977783203125)));
                            _41164 += _10284;
                            _41163 += (_10284 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10294, _10156).xy, _10156));
                            _41162++;
                            continue;
                        }
                        _41165 = _41163 / _41164;
                        break;
                    }
                    float _41161;
                    do
                    {
                        int _10370 = int(_487._m22.z);
                        if (_10370 <= 0)
                        {
                            _41161 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_10179, _10205.xy, _10205.zw), _10156).xy, _10156);
                            break;
                        }
                        float2 _10393 = (_10179 / _487._m22.xy) + float2(0.5);
                        float2 _10394 = floor(_10393);
                        float2 _10399 = _10393 - _10394;
                        float2 _10402 = _10394 - float2(0.5);
                        bool _10406 = _10370 == 1;
                        spvUnsafeArray<float2, 3> _10354;
                        spvUnsafeArray<float2, 3> _10355;
                        if (_10406)
                        {
                            float2 _10409 = _10399 * 2.0;
                            _10354[0] = float2(3.0) - _10409;
                            _10354[1] = float2(1.0) + _10409;
                            _10355[0] = ((float2(2.0) - _10399) / _10354[0]) - float2(1.0);
                            _10355[1] = (_10399 / _10354[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _10436 = _10399 * 3.0;
                            _10354[0] = float2(4.0) - _10436;
                            _10354[1] = float2(7.0);
                            _10354[2] = float2(1.0) + _10436;
                            _10355[0] = ((float2(3.0) - (_10399 * 2.0)) / _10354[0]) - float2(2.0);
                            _10355[1] = (float2(3.0) + _10399) / _10354[1];
                            _10355[2] = (_10399 / _10354[2]) + float2(2.0);
                        }
                        int _44950 = _10406 ? 2 : 3;
                        int _41151;
                        float _41154;
                        _41154 = 0.0;
                        _41151 = 0;
                        float _41160;
                        for (; _41151 < _44950; _41154 = _41160, _41151++)
                        {
                            _41160 = _41154;
                            for (int _41157 = 0; _41157 < _44950; )
                            {
                                float2 _10498 = fast::clamp(_487._m22.xy * (_10402 + float2(_10355[_41157].x, _10355[_41151].y)), _10205.xy, _10205.zw);
                                _41160 += ((_10354[_41157].x * _10354[_41151].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10498, _10156).xy, _10156));
                                _41157++;
                                continue;
                            }
                        }
                        _41161 = _41154 * (_10406 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _41165 = _41161;
                    break;
                } while(false);
                _41167 = _41165;
                break;
            } while(false);
            float3 _41219;
            float _41222;
            if (_9918 > _487._m17[_41147])
            {
                float _9992 = (_9918 - _487._m17[_41147]) / (_487._m16[_41147] - _487._m17[_41147]);
                int _9994 = _41147 + 1;
                float3 _41220;
                float _41223;
                if (_9994 < _9910)
                {
                    float _41178;
                    do
                    {
                        if (_10054)
                        {
                            _41178 = _487._m22.z;
                            break;
                        }
                        _41178 = fast::max(_487._m25.w * (length(float3(_487._m14[_9994][0].x, _487._m14[_9994][1].x, _487._m14[_9994][2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                        break;
                    } while(false);
                    float _41197;
                    do
                    {
                        float4 _10597 = _487._m14[_9994] * float4(in.m_4749 + (_7627 * (_487._m18[_9994] * (1.0 + (_41178 * _9956)))), 1.0);
                        float _10600 = _10597.x;
                        bool _10601 = _10600 < 0.0;
                        bool _10608;
                        if (!_10601)
                        {
                            _10608 = _10600 > 1.0;
                        }
                        else
                        {
                            _10608 = _10601;
                        }
                        bool _10615;
                        if (!_10608)
                        {
                            _10615 = _10597.y < 0.0;
                        }
                        else
                        {
                            _10615 = _10608;
                        }
                        bool _10622;
                        if (!_10615)
                        {
                            _10622 = _10597.y > 1.0;
                        }
                        else
                        {
                            _10622 = _10615;
                        }
                        if (_10622)
                        {
                            _41197 = 1.0;
                            break;
                        }
                        float2 _10635 = float2(float(_9994 & 1), float(_9994 >> 1)) * _487._m23.xy;
                        float _10642 = fast::min(_10597.z, 1.0) - _487._m19[_9994];
                        float2 _10665 = _10635 + (_10597.xy * _487._m23.xy);
                        float2 _10678 = _487._m22.xy * 0.5;
                        float4 _10691 = float4(_10635 + _10678, (_10635 + _487._m23.xy) - _10678);
                        float _41195;
                        do
                        {
                            int _10708 = int(_10053);
                            if (_10708 > 0)
                            {
                                float2 _10742 = _487._m22.xy * _41178;
                                float _10744 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10752 = 1.0 / float(_10708);
                                float _41193;
                                float _41194;
                                float2 _41196;
                                _41196 = float2(cos(_10744), sin(_10744));
                                _41194 = 0.0;
                                _41193 = 0.0;
                                for (int _41192 = 0; _41192 < _10708; )
                                {
                                    float _10763 = (float(_41192) + 0.5) * _10752;
                                    float _10770 = 1.0 - (0.5 * _10763);
                                    float2 _10780 = fast::clamp(_10665 + ((_41196 * sqrt(_10763)) * _10742), _10691.xy, _10691.zw);
                                    _41196 = float2((_41196.x * (-0.7373688220977783203125)) - (_41196.y * 0.675490319728851318359375), (_41196.x * 0.675490319728851318359375) + (_41196.y * (-0.7373688220977783203125)));
                                    _41194 += _10770;
                                    _41193 += (_10770 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10780, _10642).xy, _10642));
                                    _41192++;
                                    continue;
                                }
                                _41195 = _41193 / _41194;
                                break;
                            }
                            float _41191;
                            do
                            {
                                int _10856 = int(_487._m22.z);
                                if (_10856 <= 0)
                                {
                                    _41191 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_10665, _10691.xy, _10691.zw), _10642).xy, _10642);
                                    break;
                                }
                                float2 _10879 = (_10665 / _487._m22.xy) + float2(0.5);
                                float2 _10880 = floor(_10879);
                                float2 _10885 = _10879 - _10880;
                                float2 _10888 = _10880 - float2(0.5);
                                bool _10892 = _10856 == 1;
                                spvUnsafeArray<float2, 3> _10840;
                                spvUnsafeArray<float2, 3> _10841;
                                if (_10892)
                                {
                                    float2 _10895 = _10885 * 2.0;
                                    _10840[0] = float2(3.0) - _10895;
                                    _10840[1] = float2(1.0) + _10895;
                                    _10841[0] = ((float2(2.0) - _10885) / _10840[0]) - float2(1.0);
                                    _10841[1] = (_10885 / _10840[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10922 = _10885 * 3.0;
                                    _10840[0] = float2(4.0) - _10922;
                                    _10840[1] = float2(7.0);
                                    _10840[2] = float2(1.0) + _10922;
                                    _10841[0] = ((float2(3.0) - (_10885 * 2.0)) / _10840[0]) - float2(2.0);
                                    _10841[1] = (float2(3.0) + _10885) / _10840[1];
                                    _10841[2] = (_10885 / _10840[2]) + float2(2.0);
                                }
                                int _44952 = _10892 ? 2 : 3;
                                int _41181;
                                float _41184;
                                _41184 = 0.0;
                                _41181 = 0;
                                float _41190;
                                for (; _41181 < _44952; _41184 = _41190, _41181++)
                                {
                                    _41190 = _41184;
                                    for (int _41187 = 0; _41187 < _44952; )
                                    {
                                        float2 _10984 = fast::clamp(_487._m22.xy * (_10888 + float2(_10841[_41187].x, _10841[_41181].y)), _10691.xy, _10691.zw);
                                        _41190 += ((_10840[_41187].x * _10840[_41181].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10984, _10642).xy, _10642));
                                        _41187++;
                                        continue;
                                    }
                                }
                                _41191 = _41184 * (_10892 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _41195 = _41191;
                            break;
                        } while(false);
                        _41197 = _41195;
                        break;
                    } while(false);
                    _41223 = mix(_41167, _41197, _9992);
                    _41220 = mix(_1161[_41147], _1161[_9994], float3(_9992));
                }
                else
                {
                    _41223 = mix(_41167, 1.0, _9992);
                    _41220 = _1161[_41147];
                }
                _41222 = _41223;
                _41219 = _41220;
            }
            else
            {
                _41222 = _41167;
                _41219 = _1161[_41147];
            }
            _41225 = select(float3(1.0), _41219, bool3(_487._m22.w > 0.5));
            _41224 = _41222;
            break;
        } while(false);
        float _42099;
        if (_41224 > 0.0)
        {
            float _41305;
            do
            {
                float _11045 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_41256, _7609));
                if ((_487._m21.y < 0.5) || (_11045 <= 0.0))
                {
                    _41305 = 1.0;
                    break;
                }
                int _11056 = int(_487._m24.w);
                int2 _11059 = int2(gl_FragCoord.xy);
                float2 _11066 = float2(_11059) / float2(float(1 << _11056));
                int2 _11070 = _11059 >> int2(_11056);
                int _11073 = int(_487._m21.y);
                float _11084 = (0.004999999888241291046142578125 * _9918) + 0.001000000047497451305389404296875;
                float _11086 = 0.100000001490116119384765625 * _9918;
                float _41283;
                float _41284;
                float _41285;
                _41285 = 0.0;
                _41284 = 255.0;
                _41283 = 0.0;
                float _41291;
                float _41296;
                float _41300;
                float _44525;
                int _41282 = -1;
                float _41292 = _11086;
                for (; _41282 <= 1; _41285 = _41296, _41284 = _44525, _41283 = _41300, _41282++, _41292 = _41291)
                {
                    _41300 = _41283;
                    _41296 = _41285;
                    _41291 = _41292;
                    _44525 = _41284;
                    float _44526;
                    float _44534;
                    float _44536;
                    float _44537;
                    for (int _41287 = -1; _41287 <= 1; _41300 = _44537, _41296 = _44536, _41291 = _44534, _41287++, _44525 = _44526)
                    {
                        int2 _11101 = _11070 + int2(_41287, _41282);
                        int _11103 = _11101.x;
                        bool _11104 = _11103 < 0;
                        bool _11111;
                        if (!_11104)
                        {
                            _11111 = _11101.y < 0;
                        }
                        else
                        {
                            _11111 = _11104;
                        }
                        bool _11119;
                        if (!_11111)
                        {
                            _11119 = _11103 >= _11073;
                        }
                        else
                        {
                            _11119 = _11111;
                        }
                        if (_11119)
                        {
                            _44537 = _41300;
                            _44536 = _41296;
                            _44534 = _41291;
                            _44526 = _44525;
                            continue;
                        }
                        float2 _11128 = fast::max(float2(1.5) - abs(_11066 - float2(_11101)), float2(0.0));
                        float _11133 = _11128.x * _11128.y;
                        int _11140 = (_11101.y * _11073) + _11103;
                        float _11148 = abs(as_type<float>(_1682._m0[_11140] & 4294967040u) - _9918);
                        bool _11151 = _11148 < _41291;
                        float _44529;
                        if (_11151)
                        {
                            _44529 = float(_1682._m0[_11140] & 255u);
                        }
                        else
                        {
                            _44529 = _44525;
                        }
                        float _44955 = _11151 ? _11148 : _41291;
                        if ((_11133 <= 0.0) || (_11148 > _11084))
                        {
                            _44537 = _41300;
                            _44536 = _41296;
                            _44534 = _44955;
                            _44526 = _44529;
                            continue;
                        }
                        _44537 = _41300 + _11133;
                        _44536 = _41296 + (_11133 * float(_1682._m0[_11140] & 255u));
                        _44534 = _44955;
                        _44526 = _44529;
                    }
                }
                float _41286;
                if (_41283 > 0.0)
                {
                    _41286 = _41285 / (255.0 * _41283);
                }
                else
                {
                    _41286 = _41284 * 0.0039215688593685626983642578125;
                }
                _41305 = mix(1.0, _41286, _11045);
                break;
            } while(false);
            _42099 = _41224 * _41305;
        }
        else
        {
            _42099 = _41224;
        }
        _42098 = _42099;
        _42055 = _41326 * _41225;
    }
    else
    {
        _42098 = 1.0;
        _42055 = _41326;
    }
    float3 _7671 = _487._m5.xyz * _487._m4.w;
    float _41745;
    if (_4063._m6.w > 0.5)
    {
        _41745 = 1.0;
    }
    else
    {
        float4 _41744;
        if (_7295)
        {
            float4 _41638;
            if (_40989.x > 0.0)
            {
                _41638 = _7392.sample(_3720, _41008, gradient2d(_41027.xy, _41027.zw)) * _40989.x;
            }
            else
            {
                _41638 = float4(0.0);
            }
            float4 _41742;
            if (_40989.y > 0.0)
            {
                _41742 = _41638 + (_7392.sample(_3720, _41052, gradient2d(_41072.xy, _41072.zw)) * _40989.y);
            }
            else
            {
                _41742 = _41638;
            }
            float4 _41743;
            if (_40989.z > 0.0)
            {
                _41743 = _41742 + (_7392.sample(_3720, _41099, gradient2d(_41121.xy, _41121.zw)) * _40989.z);
            }
            else
            {
                _41743 = _41742;
            }
            _41744 = _41743;
        }
        else
        {
            _41744 = _7392.sample(_3720, _7291);
        }
        _41745 = 1.0 + (_4063._m4.w * (_41744.x - 1.0));
    }
    float _41852;
    if (_7386)
    {
        float4 _41784;
        if (_7295)
        {
            float4 _41770;
            if (_40989.x > 0.0)
            {
                _41770 = _7708.sample(_3720, _41008, gradient2d(_41027.xy, _41027.zw)) * _40989.x;
            }
            else
            {
                _41770 = float4(0.0);
            }
            float4 _41782;
            if (_40989.y > 0.0)
            {
                _41782 = _41770 + (_7708.sample(_3720, _41052, gradient2d(_41072.xy, _41072.zw)) * _40989.y);
            }
            else
            {
                _41782 = _41770;
            }
            float4 _41783;
            if (_40989.z > 0.0)
            {
                _41783 = _41782 + (_7708.sample(_3720, _41099, gradient2d(_41121.xy, _41121.zw)) * _40989.z);
            }
            else
            {
                _41783 = _41782;
            }
            _41784 = _41783;
        }
        else
        {
            _41784 = _7708.sample(_3720, _7291);
        }
        _41852 = (1.0 + (_4063._m4.w * (_41784.x - 1.0))) * _41798.w;
    }
    else
    {
        _41852 = _41745;
    }
    float _7727 = abs(in.m_4137.w);
    float _42113;
    if (_7727 > 0.0)
    {
        _42113 = _41852 * fast::min(_7727, 1.0);
    }
    else
    {
        _42113 = _41852;
    }
    float3 _43385;
    float3 _44031;
    if (!_7581)
    {
        float _7744 = dot(_41256, _7609);
        float3 _43215;
        if (_487._m29.x > 0.5)
        {
            float _11380 = (_487._m29.z * _41256.x) - (_487._m29.w * _41256.z);
            float _11393 = (_487._m29.w * _41256.x) + (_487._m29.z * _41256.z);
            float _11411 = 1.09254801273345947265625 * _11380;
            spvUnsafeArray<float, 9> _38501 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41256.y, 0.48860299587249755859375 * _11393, 0.48860299587249755859375 * _11380, _11411 * _41256.y, (1.09254801273345947265625 * _41256.y) * _11393, 0.3153919875621795654296875 * (((3.0 * _11393) * _11393) - 1.0), _11411 * _11393, 0.546274006366729736328125 * ((_11380 * _11380) - (_41256.y * _41256.y)) });
            spvUnsafeArray<float, 9> _11325 = _38501;
            float3 _43214;
            _43214 = float3(0.0);
            for (int _43213 = 0; _43213 < 9; )
            {
                _43214 += (_3718.read(uint2((int2(496, 256) + int2(_43213, 0))), 0).xyz * _11325[_43213]);
                _43213++;
                continue;
            }
            _43215 = fast::max(_43214, float3(0.0)) * _487._m29.y;
        }
        else
        {
            _43215 = mix(_487._m9.xyz, _487._m8.xyz, float3((_41256.y * 0.5) + 0.5)) * _487._m8.w;
        }
        float3 _7794 = (_42055 * ((_43215 * _42113) + ((_7671 * fast::max(_7744, 0.0)) * _42098))) + ((_7671 * ((powr(fast::max(dot(_41256, _7621), 0.0), _4063._m1.w) * _4063._m1.z) * step(0.0, _7744))) * _42098);
        float3 _43344;
        float3 _43374;
        if (_487._m34.y > 0.5)
        {
            int _11588 = int(_487._m34.y);
            int _11591 = int(_487._m34.x);
            float3 _43225;
            _43225 = _43215;
            float3 _44685;
            for (int _43224 = 0; _43224 < _11588; _43225 = _44685, _43224++)
            {
                int _11603 = 8 * (_11591 + _43224);
                float4 _11812 = as_type<float4>(_2472._m0[_11603 + 3]);
                float4 _11856 = as_type<float4>(_2472._m0[_11603]);
                float4 _11862 = as_type<float4>(_2472._m0[_11603 + 1]);
                float4 _11868 = as_type<float4>(_2472._m0[_11603 + 2]);
                float3 _11830 = _11856.xyz;
                float _11834 = _11856.w;
                float3 _11837 = _11862.xyz;
                float _11841 = _11862.w;
                float3 _11844 = _11868.xyz;
                float _11848 = _11868.w;
                float3 _11850 = float3(dot(_11830, in.m_4749) + _11834, dot(_11837, in.m_4749) + _11841, dot(_11844, in.m_4749) + _11848);
                float3 _11612 = _11812.xyz;
                float _11614 = _11812.w;
                float _44518;
                do
                {
                    float3 _11880 = _11612 - abs(_11850);
                    float _11888 = fast::min(_11880.x, fast::min(_11880.y, _11880.z));
                    if (_11888 <= 0.0)
                    {
                        _44518 = 0.0;
                        break;
                    }
                    if (_11614 <= 0.0)
                    {
                        _44518 = 1.0;
                        break;
                    }
                    float _11900 = fast::min(_11888 / _11614, 1.0);
                    _44518 = (_11900 * _11900) * (3.0 - (2.0 * _11900));
                    break;
                } while(false);
                if (_44518 <= 0.0)
                {
                    _44685 = _43225;
                    continue;
                }
                float3 _11623 = as_type<float4>(_2472._m0[_11603 + 4]).xyz;
                float4 _11921 = as_type<float4>(_2472._m0[_11603 + 5]);
                int _11927 = int(((device uint*)&_2472._m0[_11603 + 6])[0u]);
                float _11937 = dot(_11830, _41256);
                float _11943 = dot(_11837, _41256);
                float _11949 = dot(_11844, _41256);
                float3 _11950 = float3(_11937, _11943, _11949);
                float3 _11643 = (in.m_4749 + (_41256 * _11921.x)) + (_7616 * _11921.y);
                float3 _11662 = fast::clamp((((float3(dot(_11830, _11643) + _11834, dot(_11837, _11643) + _11841, dot(_11844, _11643) + _11848) + _11612) / fast::max(_11612 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11623) - float3(0.5), float3(0.0), _11623 - float3(1.0));
                int3 _11664 = int3(_11623);
                int3 _11671 = min(int3(_11662), max((_11664 - int3(2)), int3(0)));
                float3 _11675 = _11662 - float3(_11671);
                float _12030 = 0.48860299587249755859375 * _11943;
                float _12033 = 0.48860299587249755859375 * _11949;
                float _12036 = 0.48860299587249755859375 * _11937;
                float _12041 = 1.09254801273345947265625 * _11937;
                float _12044 = _12041 * _11943;
                float _12050 = (1.09254801273345947265625 * _11943) * _11949;
                float _12058 = 0.3153919875621795654296875 * (((3.0 * _11949) * _11949) - 1.0);
                float _12064 = _12041 * _11949;
                float _12078 = 0.546274006366729736328125 * ((_11937 * _11937) - (_11943 * _11943));
                int3 _12097 = _11664 - int3(1);
                int3 _12098 = min(_11671, _12097);
                int _12103 = _11664.x;
                int _12107 = _11664.y;
                int _12115 = _11927 + ((_12098.x + (_12103 * (_12098.y + (_12107 * _12098.z)))) * 4);
                float3 _12118 = float3(1.0) - _11675;
                float3 _12136 = (((((float3(_12098) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _12146 = dot(_12136 * rsqrt(fast::max(dot(_12136, _12136), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                float _12149 = _12118.x;
                float _12151 = _12118.y;
                float _12152 = _12149 * _12151;
                float _12154 = _12118.z;
                int _12178 = _12115 + 3;
                float _12164 = ((_12152 * _12154) * ((0.25 * (_12146 * _12146)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12178])[1u])).y > 0.5);
                int _12208 = _12115 + 1;
                int _12212 = _12115 + 2;
                float2 _12224 = float2(as_type<half2>(_2472._m0[_12115].y));
                float2 _12233 = float2(as_type<half2>(_2472._m0[_12208].x));
                float2 _12242 = float2(as_type<half2>(_2472._m0[_12208].w));
                float2 _12251 = float2(as_type<half2>(_2472._m0[_12212].z));
                float3 _12339 = (((((((float3(float2(as_type<half2>(_2472._m0[_12115].x)), _12224.x) * 0.2820949852466583251953125) + (float3(_12224.y, float2(as_type<half2>(_2472._m0[_12115].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_12115].w)), _12233.x) * _12033)) + (float3(_12233.y, float2(as_type<half2>(_2472._m0[_12208].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_12208].z)), _12242.x) * _12044)) + (float3(_12242.y, float2(as_type<half2>(_2472._m0[_12212].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_12212].y)), _12251.x) * _12058)) + (float3(_12251.y, float2(as_type<half2>(_2472._m0[_12212].w))) * _12064);
                int3 _12367 = min((_11671 + int3(1, 0, 0)), _12097);
                int _12384 = _11927 + ((_12367.x + (_12103 * (_12367.y + (_12107 * _12367.z)))) * 4);
                float3 _12405 = (((((float3(_12367) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _12415 = dot(_12405 * rsqrt(fast::max(dot(_12405, _12405), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                float _12421 = _11675.x * _12151;
                int _12447 = _12384 + 3;
                float _12433 = ((_12421 * _12154) * ((0.25 * (_12415 * _12415)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12447])[1u])).y > 0.5);
                int _12477 = _12384 + 1;
                int _12481 = _12384 + 2;
                float2 _12493 = float2(as_type<half2>(_2472._m0[_12384].y));
                float2 _12502 = float2(as_type<half2>(_2472._m0[_12477].x));
                float2 _12511 = float2(as_type<half2>(_2472._m0[_12477].w));
                float2 _12520 = float2(as_type<half2>(_2472._m0[_12481].z));
                float3 _12608 = (((((((float3(float2(as_type<half2>(_2472._m0[_12384].x)), _12493.x) * 0.2820949852466583251953125) + (float3(_12493.y, float2(as_type<half2>(_2472._m0[_12384].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_12384].w)), _12502.x) * _12033)) + (float3(_12502.y, float2(as_type<half2>(_2472._m0[_12477].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_12477].z)), _12511.x) * _12044)) + (float3(_12511.y, float2(as_type<half2>(_2472._m0[_12481].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_12481].y)), _12520.x) * _12058)) + (float3(_12520.y, float2(as_type<half2>(_2472._m0[_12481].w))) * _12064);
                int3 _12636 = min((_11671 + int3(0, 1, 0)), _12097);
                int _12653 = _11927 + ((_12636.x + (_12103 * (_12636.y + (_12107 * _12636.z)))) * 4);
                float3 _12674 = (((((float3(_12636) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _12684 = dot(_12674 * rsqrt(fast::max(dot(_12674, _12674), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                float _12690 = _12149 * _11675.y;
                int _12716 = _12653 + 3;
                float _12702 = ((_12690 * _12154) * ((0.25 * (_12684 * _12684)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12716])[1u])).y > 0.5);
                int _12746 = _12653 + 1;
                int _12750 = _12653 + 2;
                float2 _12762 = float2(as_type<half2>(_2472._m0[_12653].y));
                float2 _12771 = float2(as_type<half2>(_2472._m0[_12746].x));
                float2 _12780 = float2(as_type<half2>(_2472._m0[_12746].w));
                float2 _12789 = float2(as_type<half2>(_2472._m0[_12750].z));
                float3 _12877 = (((((((float3(float2(as_type<half2>(_2472._m0[_12653].x)), _12762.x) * 0.2820949852466583251953125) + (float3(_12762.y, float2(as_type<half2>(_2472._m0[_12653].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_12653].w)), _12771.x) * _12033)) + (float3(_12771.y, float2(as_type<half2>(_2472._m0[_12746].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_12746].z)), _12780.x) * _12044)) + (float3(_12780.y, float2(as_type<half2>(_2472._m0[_12750].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_12750].y)), _12789.x) * _12058)) + (float3(_12789.y, float2(as_type<half2>(_2472._m0[_12750].w))) * _12064);
                int3 _12905 = min((_11671 + int3(1, 1, 0)), _12097);
                int _12922 = _11927 + ((_12905.x + (_12103 * (_12905.y + (_12107 * _12905.z)))) * 4);
                float3 _12943 = (((((float3(_12905) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _12953 = dot(_12943 * rsqrt(fast::max(dot(_12943, _12943), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                float _12959 = _11675.x * _11675.y;
                int _12985 = _12922 + 3;
                float _12971 = ((_12959 * _12154) * ((0.25 * (_12953 * _12953)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12985])[1u])).y > 0.5);
                int _13015 = _12922 + 1;
                int _13019 = _12922 + 2;
                float2 _13031 = float2(as_type<half2>(_2472._m0[_12922].y));
                float2 _13040 = float2(as_type<half2>(_2472._m0[_13015].x));
                float2 _13049 = float2(as_type<half2>(_2472._m0[_13015].w));
                float2 _13058 = float2(as_type<half2>(_2472._m0[_13019].z));
                float3 _13146 = (((((((float3(float2(as_type<half2>(_2472._m0[_12922].x)), _13031.x) * 0.2820949852466583251953125) + (float3(_13031.y, float2(as_type<half2>(_2472._m0[_12922].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_12922].w)), _13040.x) * _12033)) + (float3(_13040.y, float2(as_type<half2>(_2472._m0[_13015].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_13015].z)), _13049.x) * _12044)) + (float3(_13049.y, float2(as_type<half2>(_2472._m0[_13019].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_13019].y)), _13058.x) * _12058)) + (float3(_13058.y, float2(as_type<half2>(_2472._m0[_13019].w))) * _12064);
                int3 _13174 = min((_11671 + int3(0, 0, 1)), _12097);
                int _13191 = _11927 + ((_13174.x + (_12103 * (_13174.y + (_12107 * _13174.z)))) * 4);
                float3 _13212 = (((((float3(_13174) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _13222 = dot(_13212 * rsqrt(fast::max(dot(_13212, _13212), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                int _13254 = _13191 + 3;
                float _13240 = ((_12152 * _11675.z) * ((0.25 * (_13222 * _13222)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13254])[1u])).y > 0.5);
                int _13284 = _13191 + 1;
                int _13288 = _13191 + 2;
                float2 _13300 = float2(as_type<half2>(_2472._m0[_13191].y));
                float2 _13309 = float2(as_type<half2>(_2472._m0[_13284].x));
                float2 _13318 = float2(as_type<half2>(_2472._m0[_13284].w));
                float2 _13327 = float2(as_type<half2>(_2472._m0[_13288].z));
                float3 _13415 = (((((((float3(float2(as_type<half2>(_2472._m0[_13191].x)), _13300.x) * 0.2820949852466583251953125) + (float3(_13300.y, float2(as_type<half2>(_2472._m0[_13191].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_13191].w)), _13309.x) * _12033)) + (float3(_13309.y, float2(as_type<half2>(_2472._m0[_13284].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_13284].z)), _13318.x) * _12044)) + (float3(_13318.y, float2(as_type<half2>(_2472._m0[_13288].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_13288].y)), _13327.x) * _12058)) + (float3(_13327.y, float2(as_type<half2>(_2472._m0[_13288].w))) * _12064);
                float4 _11742 = (((float4((_12339 + (float3(float2(as_type<half2>(_2472._m0[_12178].x)), float2(as_type<half2>(_2472._m0[_12178].y)).x) * _12078)) * _12164, _12164) + float4((_12608 + (float3(float2(as_type<half2>(_2472._m0[_12447].x)), float2(as_type<half2>(_2472._m0[_12447].y)).x) * _12078)) * _12433, _12433)) + float4((_12877 + (float3(float2(as_type<half2>(_2472._m0[_12716].x)), float2(as_type<half2>(_2472._m0[_12716].y)).x) * _12078)) * _12702, _12702)) + float4((_13146 + (float3(float2(as_type<half2>(_2472._m0[_12985].x)), float2(as_type<half2>(_2472._m0[_12985].y)).x) * _12078)) * _12971, _12971)) + float4((_13415 + (float3(float2(as_type<half2>(_2472._m0[_13254].x)), float2(as_type<half2>(_2472._m0[_13254].y)).x) * _12078)) * _13240, _13240);
                int3 _13443 = min((_11671 + int3(1, 0, 1)), _12097);
                int _13460 = _11927 + ((_13443.x + (_12103 * (_13443.y + (_12107 * _13443.z)))) * 4);
                float3 _13481 = (((((float3(_13443) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _13491 = dot(_13481 * rsqrt(fast::max(dot(_13481, _13481), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                int _13523 = _13460 + 3;
                float _13509 = ((_12421 * _11675.z) * ((0.25 * (_13491 * _13491)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13523])[1u])).y > 0.5);
                int _13553 = _13460 + 1;
                int _13557 = _13460 + 2;
                float2 _13569 = float2(as_type<half2>(_2472._m0[_13460].y));
                float2 _13578 = float2(as_type<half2>(_2472._m0[_13553].x));
                float2 _13587 = float2(as_type<half2>(_2472._m0[_13553].w));
                float2 _13596 = float2(as_type<half2>(_2472._m0[_13557].z));
                float3 _13684 = (((((((float3(float2(as_type<half2>(_2472._m0[_13460].x)), _13569.x) * 0.2820949852466583251953125) + (float3(_13569.y, float2(as_type<half2>(_2472._m0[_13460].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_13460].w)), _13578.x) * _12033)) + (float3(_13578.y, float2(as_type<half2>(_2472._m0[_13553].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_13553].z)), _13587.x) * _12044)) + (float3(_13587.y, float2(as_type<half2>(_2472._m0[_13557].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_13557].y)), _13596.x) * _12058)) + (float3(_13596.y, float2(as_type<half2>(_2472._m0[_13557].w))) * _12064);
                int3 _13712 = min((_11671 + int3(0, 1, 1)), _12097);
                int _13729 = _11927 + ((_13712.x + (_12103 * (_13712.y + (_12107 * _13712.z)))) * 4);
                float3 _13750 = (((((float3(_13712) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _13760 = dot(_13750 * rsqrt(fast::max(dot(_13750, _13750), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                int _13792 = _13729 + 3;
                float _13778 = ((_12690 * _11675.z) * ((0.25 * (_13760 * _13760)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13792])[1u])).y > 0.5);
                int _13822 = _13729 + 1;
                int _13826 = _13729 + 2;
                float2 _13838 = float2(as_type<half2>(_2472._m0[_13729].y));
                float2 _13847 = float2(as_type<half2>(_2472._m0[_13822].x));
                float2 _13856 = float2(as_type<half2>(_2472._m0[_13822].w));
                float2 _13865 = float2(as_type<half2>(_2472._m0[_13826].z));
                float3 _13953 = (((((((float3(float2(as_type<half2>(_2472._m0[_13729].x)), _13838.x) * 0.2820949852466583251953125) + (float3(_13838.y, float2(as_type<half2>(_2472._m0[_13729].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_13729].w)), _13847.x) * _12033)) + (float3(_13847.y, float2(as_type<half2>(_2472._m0[_13822].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_13822].z)), _13856.x) * _12044)) + (float3(_13856.y, float2(as_type<half2>(_2472._m0[_13826].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_13826].y)), _13865.x) * _12058)) + (float3(_13865.y, float2(as_type<half2>(_2472._m0[_13826].w))) * _12064);
                int3 _13981 = min((_11671 + int3(1)), _12097);
                int _13998 = _11927 + ((_13981.x + (_12103 * (_13981.y + (_12107 * _13981.z)))) * 4);
                float3 _14019 = (((((float3(_13981) + float3(0.5)) / _11623) * _11612) * 2.0) - _11612) - _11850;
                float _14029 = dot(_14019 * rsqrt(fast::max(dot(_14019, _14019), 1.0000000133514319600180897396058e-10)), _11950) + 1.0;
                int _14061 = _13998 + 3;
                float _14047 = ((_12959 * _11675.z) * ((0.25 * (_14029 * _14029)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_14061])[1u])).y > 0.5);
                int _14091 = _13998 + 1;
                int _14095 = _13998 + 2;
                float2 _14107 = float2(as_type<half2>(_2472._m0[_13998].y));
                float2 _14116 = float2(as_type<half2>(_2472._m0[_14091].x));
                float2 _14125 = float2(as_type<half2>(_2472._m0[_14091].w));
                float2 _14134 = float2(as_type<half2>(_2472._m0[_14095].z));
                float3 _14222 = (((((((float3(float2(as_type<half2>(_2472._m0[_13998].x)), _14107.x) * 0.2820949852466583251953125) + (float3(_14107.y, float2(as_type<half2>(_2472._m0[_13998].z))) * _12030)) + (float3(float2(as_type<half2>(_2472._m0[_13998].w)), _14116.x) * _12033)) + (float3(_14116.y, float2(as_type<half2>(_2472._m0[_14091].y))) * _12036)) + (float3(float2(as_type<half2>(_2472._m0[_14091].z)), _14125.x) * _12044)) + (float3(_14125.y, float2(as_type<half2>(_2472._m0[_14095].x))) * _12050)) + (float3(float2(as_type<half2>(_2472._m0[_14095].y)), _14134.x) * _12058)) + (float3(_14134.y, float2(as_type<half2>(_2472._m0[_14095].w))) * _12064);
                float4 _11781 = ((_11742 + float4((_13684 + (float3(float2(as_type<half2>(_2472._m0[_13523].x)), float2(as_type<half2>(_2472._m0[_13523].y)).x) * _12078)) * _13509, _13509)) + float4((_13953 + (float3(float2(as_type<half2>(_2472._m0[_13792].x)), float2(as_type<half2>(_2472._m0[_13792].y)).x) * _12078)) * _13778, _13778)) + float4((_14222 + (float3(float2(as_type<half2>(_2472._m0[_14061].x)), float2(as_type<half2>(_2472._m0[_14061].y)).x) * _12078)) * _14047, _14047);
                float _11785 = _11781.w;
                float3 _44686;
                if (_11785 > 9.9999997473787516355514526367188e-06)
                {
                    _44686 = mix(_43225, (fast::max(_11781.xyz, float3(0.0)) / float3(_11785)) * _11921.z, float3(_44518));
                }
                else
                {
                    _44686 = _43225;
                }
                _44685 = _44686;
            }
            _43374 = _7794 + ((_42055 * (_43225 - _43215)) * _42113);
            _43344 = _43225;
        }
        else
        {
            _43374 = _7794;
            _43344 = _43215;
        }
        bool _43271;
        float _43294;
        float3 _43303;
        float _43322;
        do
        {
            if (_487._m35.x < 0.5)
            {
                _43322 = 1.0;
                _43303 = float3(0.0);
                _43294 = 1.0;
                _43271 = false;
                break;
            }
            int _14283 = int(_487._m35.x);
            int _14286 = int(_487._m35.y);
            int _14289 = _14283 * _14286;
            int _14546 = int(_487._m35.w + 0.5);
            float _14299 = float(1 << int(_487._m35.z));
            float2 _14301 = float2(int2(gl_FragCoord.xy)) / float2(_14299);
            int2 _14304 = int2(floor(_14301));
            float2 _14308 = _14301 - float2(_14304);
            float _14314 = length(_7615);
            float _14319 = fwidth(_14314);
            float _14327 = ((0.00999999977648258209228515625 * _14314) + 0.00999999977648258209228515625) + ((1.5 * _14319) * _14299);
            float _43230;
            float _43231;
            float3 _43234;
            float _43237;
            _43237 = 0.0;
            _43234 = float3(0.0);
            _43231 = 0.0;
            _43230 = 0.0;
            float _44696;
            float _44701;
            float3 _44710;
            float _44713;
            for (int _43229 = 0; _43229 < 4; _43237 = _44713, _43234 = _44710, _43231 = _44701, _43230 = _44696, _43229++)
            {
                int2 _14337 = int2(_43229 & 1, _43229 >> 1);
                int2 _14346 = min((_14304 + _14337), int2(_14283 - 1, _14286 - 1));
                int _14353 = (_14346.y * _14283) + _14346.x;
                if (abs(as_type<float>(_1944._m0[_14353] & 4294967040u) - _14314) > _14327)
                {
                    _44713 = _43237;
                    _44710 = _43234;
                    _44701 = _43231;
                    _44696 = _43230;
                    continue;
                }
                float2 _14372 = mix(float2(1.0) - _14308, _14308, float2(_14337));
                float _14378 = fast::max(_14372.x * _14372.y, 0.00999999977648258209228515625);
                float3 _44712;
                float _44715;
                if ((_14546 & 2) != 0)
                {
                    int _14413 = (2 * _14289) + _14353;
                    _44715 = _43237 + (_14378 * as_type<float>(_1944._m0[(3 * _14289) + _14353]));
                    _44712 = _43234 + ((float3(float(_1944._m0[_14413] & 511u), float((_1944._m0[_14413] >> uint(9)) & 511u), float((_1944._m0[_14413] >> uint(18)) & 511u)) * exp2(float(int(_1944._m0[_14413] >> uint(27)) - 24))) * _14378);
                }
                else
                {
                    _44715 = _43237;
                    _44712 = _43234;
                }
                _44713 = _44715;
                _44710 = _44712;
                _44701 = _43231 + (_14378 * float(_1944._m0[_14353] & 255u));
                _44696 = _43230 + _14378;
            }
            if (_43230 < 9.9999997473787516355514526367188e-05)
            {
                _43322 = 1.0;
                _43303 = float3(0.0);
                _43294 = 1.0;
                _43271 = false;
                break;
            }
            _43322 = _43231 / (255.0 * _43230);
            _43303 = _43234 / float3(_43230);
            _43294 = _43237 / _43230;
            _43271 = true;
            break;
        } while(false);
        float3 _43387;
        if (_43271)
        {
            float3 _43355;
            do
            {
                int _14711 = int(_487._m35.w + 0.5);
                float3 _43354;
                if ((_14711 & 1) != 0)
                {
                    _43354 = fast::max(float3(_43322), ((((((_42055 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _43322) + ((_42055 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _43322) + ((_42055 * 2.755199909210205078125) + float3(0.69029998779296875))) * _43322);
                }
                else
                {
                    _43354 = float3(1.0);
                }
                float3 _14685 = _43344 * _43354;
                if ((_14711 & 2) == 0)
                {
                    _43355 = _14685;
                    break;
                }
                _43355 = mix(_14685, _43303 + (_14685 * _43294), float3(_487._m36.y));
                break;
            } while(false);
            _43387 = _43374 + ((_42055 * (_43355 - _43344)) * _42113);
        }
        else
        {
            _43387 = _43374;
        }
        float3 _43386;
        if (_487._m13.w > 0.5)
        {
            float2 _14770 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
            uint _14798 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _14770.y) * _487._m13.x) + _14770.x);
            uint _14800 = _14798 >> uint(2);
            uint _14802 = _14798 & 3u;
            uint _14806 = _4876._m0[_14800][_14802] & 65535u;
            uint _14808 = _4876._m0[_14800][_14802] >> uint(16);
            float3 _43388;
            _43388 = _43387;
            float3 _7922;
            spvUnsafeArray<float2, 3> _15372;
            spvUnsafeArray<float2, 3> _15373;
            spvUnsafeArray<float2, 3> _15735;
            spvUnsafeArray<float2, 3> _15736;
            for (uint _43384 = _14806; _43384 < (_14806 + _14808); _43388 = _7922, _43384++)
            {
                uint _14814 = _43384 / 3u;
                uint _14827 = (_4897._m0[_14814 >> uint(2)][_14814 & 3u] >> ((_43384 - (_14814 * 3u)) * 10u)) & 1023u;
                float3 _14844 = _4742._m0[_14827].xyz - in.m_4749;
                float _14847 = dot(_14844, _14844);
                float _14851 = _14847 * _4742._m0[_14827].w;
                float _14856 = fast::clamp(1.0 - (_14851 * _14851), 0.0, 1.0);
                float3 _14861 = _14844 * rsqrt(fast::max(_14847, 9.9999999392252902907785028219223e-09));
                float _14879 = fast::clamp((dot(-_14861, _4784._m0[_14827].xyz) * _4776._m0[_14827].w) + _4784._m0[_14827].w, 0.0, 1.0);
                float3 _14892 = _4776._m0[_14827].xyz * ((((_14856 * _14856) * _14879) * _14879) / fast::max(_14847, 9.9999997473787516355514526367188e-05));
                float3 _44475;
                if (_7632)
                {
                    float _44412;
                    do
                    {
                        uint _14930 = uint(_487._m21.z);
                        if (_14827 < _14930)
                        {
                            float _14952 = _487._m26[_14827].z * fast::max((_487._m15[_14827] * float4(in.m_4749, 1.0)).w, 0.0);
                            float4 _14976 = _487._m15[_14827] * float4((in.m_4749 + (_7627 * (_14952 * _487._m25.x))) + (_14861 * (_14952 * _487._m25.y)), 1.0);
                            float _14978 = _14976.w;
                            if (_14978 <= 0.0)
                            {
                                _44412 = 1.0;
                                break;
                            }
                            float3 _14987 = _14976.xyz / float3(_14978);
                            float _14989 = _14987.x;
                            bool _14990 = _14989 < 0.0;
                            bool _14997;
                            if (!_14990)
                            {
                                _14997 = _14989 > 1.0;
                            }
                            else
                            {
                                _14997 = _14990;
                            }
                            bool _15004;
                            if (!_14997)
                            {
                                _15004 = _14987.y < 0.0;
                            }
                            else
                            {
                                _15004 = _14997;
                            }
                            bool _15011;
                            if (!_15004)
                            {
                                _15011 = _14987.y > 1.0;
                            }
                            else
                            {
                                _15011 = _15004;
                            }
                            bool _15018;
                            if (!_15011)
                            {
                                _15018 = _14987.z > 1.0;
                            }
                            else
                            {
                                _15018 = _15011;
                            }
                            if (_15018)
                            {
                                _44412 = 1.0;
                                break;
                            }
                            float _15024 = _14987.z;
                            float2 _15197 = _487._m26[_14827].xy + (_14987.xy * _487._m23.zw);
                            float2 _15210 = _487._m22.xy * 0.5;
                            float4 _15223 = float4(_487._m26[_14827].xy + _15210, (_487._m26[_14827].xy + _487._m23.zw) - _15210);
                            float _44410;
                            do
                            {
                                int _15240 = int(_487._m25.z);
                                if (_15240 > 0)
                                {
                                    float2 _15274 = _487._m22.xy * _487._m25.w;
                                    float _15276 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _15284 = 1.0 / float(_15240);
                                    float _44408;
                                    float _44409;
                                    float2 _44411;
                                    _44411 = float2(cos(_15276), sin(_15276));
                                    _44409 = 0.0;
                                    _44408 = 0.0;
                                    for (int _44407 = 0; _44407 < _15240; )
                                    {
                                        float _15295 = (float(_44407) + 0.5) * _15284;
                                        float2 _15299 = _44411 * sqrt(_15295);
                                        float _15302 = 1.0 - (0.5 * _15295);
                                        _44411 = float2((_44411.x * (-0.7373688220977783203125)) - (_44411.y * 0.675490319728851318359375), (_44411.x * 0.675490319728851318359375) + (_44411.y * (-0.7373688220977783203125)));
                                        _44409 += _15302;
                                        _44408 += (_15302 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15197 + (_15299 * _15274), _15223.xy, _15223.zw), _15024).xy, _15024));
                                        _44407++;
                                        continue;
                                    }
                                    _44410 = _44408 / _44409;
                                    break;
                                }
                                float _44406;
                                do
                                {
                                    int _15388 = int(_487._m22.z);
                                    if (_15388 <= 0)
                                    {
                                        float2 _15398 = fast::clamp(_15197, _15223.xy, _15223.zw);
                                        _44406 = spvDepthCast(_507).sample_compare(_507Smplr, float3(_15398, _15024).xy, _15024);
                                        break;
                                    }
                                    float2 _15411 = (_15197 / _487._m22.xy) + float2(0.5);
                                    float2 _15412 = floor(_15411);
                                    float2 _15417 = _15411 - _15412;
                                    float2 _15420 = _15412 - float2(0.5);
                                    bool _15424 = _15388 == 1;
                                    if (_15424)
                                    {
                                        float2 _15427 = _15417 * 2.0;
                                        _15372[0] = float2(3.0) - _15427;
                                        _15372[1] = float2(1.0) + _15427;
                                        _15373[0] = ((float2(2.0) - _15417) / _15372[0]) - float2(1.0);
                                        _15373[1] = (_15417 / _15372[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _15454 = _15417 * 3.0;
                                        _15372[0] = float2(4.0) - _15454;
                                        _15372[1] = float2(7.0);
                                        _15372[2] = float2(1.0) + _15454;
                                        _15373[0] = ((float2(3.0) - (_15417 * 2.0)) / _15372[0]) - float2(2.0);
                                        _15373[1] = (float2(3.0) + _15417) / _15372[1];
                                        _15373[2] = (_15417 / _15372[2]) + float2(2.0);
                                    }
                                    int _44957 = _15424 ? 2 : 3;
                                    int _44396;
                                    float _44399;
                                    _44399 = 0.0;
                                    _44396 = 0;
                                    float _44405;
                                    for (; _44396 < _44957; _44399 = _44405, _44396++)
                                    {
                                        _44405 = _44399;
                                        for (int _44402 = 0; _44402 < _44957; )
                                        {
                                            _44405 += ((_15372[_44402].x * _15372[_44396].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_15420 + float2(_15373[_44402].x, _15373[_44396].y)), _15223.xy, _15223.zw), _15024).xy, _15024));
                                            _44402++;
                                            continue;
                                        }
                                    }
                                    _44406 = _44399 * (_15424 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _44410 = _44406;
                                break;
                            } while(false);
                            _44412 = _44410;
                            break;
                        }
                        uint _15036 = _14827 - _14930;
                        if (_15036 >= uint(_487._m21.w))
                        {
                            _44412 = 1.0;
                            break;
                        }
                        float _15057 = _487._m27[_15036].w * length(in.m_4749 - _487._m27[_15036].xyz);
                        float3 _15075 = ((in.m_4749 + (_7627 * (_15057 * _487._m25.x))) + (_14861 * (_15057 * _487._m25.y))) - _487._m27[_15036].xyz;
                        float3 _15077 = abs(_15075);
                        float _15079 = _15077.x;
                        float _15081 = _15077.y;
                        bool _15082 = _15079 >= _15081;
                        bool _15090;
                        if (_15082)
                        {
                            _15090 = _15079 >= _15077.z;
                        }
                        else
                        {
                            _15090 = _15082;
                        }
                        float _44376;
                        int _44378;
                        if (_15090)
                        {
                            _44378 = (_15075.x > 0.0) ? 0 : 1;
                            _44376 = _15079;
                        }
                        else
                        {
                            float _15102 = _15077.z;
                            bool _15103 = _15081 >= _15102;
                            int _44379;
                            if (_15103)
                            {
                                _44379 = (_15075.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _44379 = (_15075.z > 0.0) ? 4 : 5;
                            }
                            _44378 = _44379;
                            _44376 = _15103 ? _15081 : _15102;
                        }
                        if (_44376 <= 0.0)
                        {
                            _44412 = 1.0;
                            break;
                        }
                        float2 _15140 = float2(dot(_15075, _1478[_44378]), dot(_15075, _1487[_44378])) / float2(_44376 * _487._m24.z);
                        float _15147 = _487._m28[_15036].z + (_487._m28[_15036].w / _44376);
                        if (_15147 > 1.0)
                        {
                            _44412 = 1.0;
                            break;
                        }
                        float2 _15165 = _487._m28[_15036].xy + (float2(float(spvSMod(_44378, 3)), float(_44378 / 3)) * _487._m24.xy);
                        float2 _15560 = _15165 + (float2(0.5 + (0.5 * _15140.x), 0.5 - (0.5 * _15140.y)) * _487._m24.xy);
                        float2 _15573 = _487._m22.xy * 0.5;
                        float4 _15586 = float4(_15165 + _15573, (_15165 + _487._m24.xy) - _15573);
                        float _44394;
                        do
                        {
                            int _15603 = int(_487._m25.z);
                            if (_15603 > 0)
                            {
                                float2 _15637 = _487._m22.xy * _487._m25.w;
                                float _15639 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _15647 = 1.0 / float(_15603);
                                float _44392;
                                float _44393;
                                float2 _44395;
                                _44395 = float2(cos(_15639), sin(_15639));
                                _44393 = 0.0;
                                _44392 = 0.0;
                                for (int _44391 = 0; _44391 < _15603; )
                                {
                                    float _15658 = (float(_44391) + 0.5) * _15647;
                                    float2 _15662 = _44395 * sqrt(_15658);
                                    float _15665 = 1.0 - (0.5 * _15658);
                                    _44395 = float2((_44395.x * (-0.7373688220977783203125)) - (_44395.y * 0.675490319728851318359375), (_44395.x * 0.675490319728851318359375) + (_44395.y * (-0.7373688220977783203125)));
                                    _44393 += _15665;
                                    _44392 += (_15665 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15560 + (_15662 * _15637), _15586.xy, _15586.zw), _15147).xy, _15147));
                                    _44391++;
                                    continue;
                                }
                                _44394 = _44392 / _44393;
                                break;
                            }
                            float _44390;
                            do
                            {
                                int _15751 = int(_487._m22.z);
                                if (_15751 <= 0)
                                {
                                    _44390 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15560, _15586.xy, _15586.zw), _15147).xy, _15147);
                                    break;
                                }
                                float2 _15774 = (_15560 / _487._m22.xy) + float2(0.5);
                                float2 _15775 = floor(_15774);
                                float2 _15780 = _15774 - _15775;
                                float2 _15783 = _15775 - float2(0.5);
                                bool _15787 = _15751 == 1;
                                if (_15787)
                                {
                                    float2 _15790 = _15780 * 2.0;
                                    _15735[0] = float2(3.0) - _15790;
                                    _15735[1] = float2(1.0) + _15790;
                                    _15736[0] = ((float2(2.0) - _15780) / _15735[0]) - float2(1.0);
                                    _15736[1] = (_15780 / _15735[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _15817 = _15780 * 3.0;
                                    _15735[0] = float2(4.0) - _15817;
                                    _15735[1] = float2(7.0);
                                    _15735[2] = float2(1.0) + _15817;
                                    _15736[0] = ((float2(3.0) - (_15780 * 2.0)) / _15735[0]) - float2(2.0);
                                    _15736[1] = (float2(3.0) + _15780) / _15735[1];
                                    _15736[2] = (_15780 / _15735[2]) + float2(2.0);
                                }
                                int _44960 = _15787 ? 2 : 3;
                                int _44380;
                                float _44383;
                                _44383 = 0.0;
                                _44380 = 0;
                                float _44389;
                                for (; _44380 < _44960; _44383 = _44389, _44380++)
                                {
                                    _44389 = _44383;
                                    for (int _44386 = 0; _44386 < _44960; )
                                    {
                                        _44389 += ((_15735[_44386].x * _15735[_44380].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_15783 + float2(_15736[_44386].x, _15736[_44380].y)), _15586.xy, _15586.zw), _15147).xy, _15147));
                                        _44386++;
                                        continue;
                                    }
                                }
                                _44390 = _44383 * (_15787 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _44394 = _44390;
                            break;
                        } while(false);
                        _44412 = _44394;
                        break;
                    } while(false);
                    _44475 = _14892 * _44412;
                }
                else
                {
                    _44475 = _14892;
                }
                float _7893 = dot(_41256, _14861);
                _7922 = _43388 + (((_42055 * fast::max(_7893, 0.0)) * _44475) + (_44475 * ((powr(fast::max(dot(_41256, fast::normalize(_14861 + _7616)), 0.0), _4063._m1.w) * _4063._m1.z) * step(0.0, _7893))));
            }
            _43386 = _43388;
        }
        else
        {
            _43386 = _43387;
        }
        _44031 = float3(0.0);
        _43385 = _43386;
    }
    else
    {
        float4 _41898;
        if (_7295)
        {
            float4 _41882;
            if (_40989.x > 0.0)
            {
                _41882 = _7708.sample(_3720, _41008, gradient2d(_41027.xy, _41027.zw)) * _40989.x;
            }
            else
            {
                _41882 = float4(0.0);
            }
            float4 _41896;
            if (_40989.y > 0.0)
            {
                _41896 = _41882 + (_7708.sample(_3720, _41052, gradient2d(_41072.xy, _41072.zw)) * _40989.y);
            }
            else
            {
                _41896 = _41882;
            }
            float4 _41897;
            if (_40989.z > 0.0)
            {
                _41897 = _41896 + (_7708.sample(_3720, _41099, gradient2d(_41121.xy, _41121.zw)) * _40989.z);
            }
            else
            {
                _41897 = _41896;
            }
            _41898 = _41897;
        }
        else
        {
            _41898 = _7708.sample(_3720, _7291);
        }
        float _7945 = fast::clamp(_4063._m4.x * _41898.z, 0.0, 1.0);
        float _7952 = fast::clamp(_4063._m4.y * _41898.y, 0.04500000178813934326171875, 1.0);
        float _42114;
        float _42115;
        if (_41915 > 0.0)
        {
            _42115 = mix(_7945, _41989.y, _41915);
            _42114 = mix(_7952, fast::max(_41989.x, 0.04500000178813934326171875), _41915);
        }
        else
        {
            _42115 = _7945;
            _42114 = _7952;
        }
        float3 _43389;
        float3 _44051;
        if (_4991._m1.z > 0.5)
        {
            float2 _16081 = (in.m_6715 - float2(0.5)) * 2.0;
            float _16083 = length(_16081);
            bool _16089 = _16083 > 1.0;
            float2 _42880;
            if (_16089)
            {
                _42880 = _16081 / float2(_16083);
            }
            else
            {
                _42880 = _16081;
            }
            float3 _16588;
            float3 _42881;
            do
            {
                float _16548 = asin(fast::min(length(_42880), 1.0));
                float _16551 = asin(fast::clamp(_4991._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _16555 = fast::min(_16548 / _16551, 1.0);
                float _16559 = 1.0 - (_16555 * _16555);
                float _16571 = precise::atan2(_42880.y, _42880.x + 9.999999717180685365747194737196e-10);
                float _16573 = sin(_16548);
                float _16575 = cos(_16571);
                float _16580 = sin(_16571);
                float _16583 = cos(_16548);
                float3 _16584 = float3(_16573 * _16575, _16573 * _16580, _16583);
                float _16587 = 1.0 + ((0.07999999821186065673828125 * _16559) * _16559);
                _16588 = _16584 * _16587;
                if (_16548 >= _16551)
                {
                    _42881 = _16584;
                    break;
                }
                _42881 = fast::normalize(_16584 + ((float3(_16583 * _16575, _16583 * _16580, -_16573) * (((0.319999992847442626953125 * _16555) * _16559) / _16551)) / float3(_16587)));
                break;
            } while(false);
            float3 _42882;
            if (_16089)
            {
                _42882 = float3(_42881.xy, -_42881.z);
            }
            else
            {
                _42882 = _42881;
            }
            float3 _42885;
            float3 _42886;
            float3 _42887;
            if (dot(in.m_4137.xyz, in.m_4137.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _16125 = fast::normalize(cross(_7627, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _42887 = _7627;
                _42886 = _16125;
                _42885 = cross(_16125, _7627);
            }
            else
            {
                float3 _16131 = fast::normalize(in.m_4137.xyz);
                float3 _16137 = _7627 - (_16131 * _42882.x);
                float _16139 = length(_16137);
                float2 _16147 = _42882.yz / float2(fast::max(length(_42882.yz), 9.9999999747524270787835121154785e-07));
                float3 _42883;
                if (_16139 > 9.9999999747524270787835121154785e-07)
                {
                    _42883 = _16137 / float3(_16139);
                }
                else
                {
                    _42883 = _7627;
                }
                float3 _16161 = cross(_16131, _42883);
                float _16163 = _16147.x;
                float _16167 = _16147.y;
                _42887 = (_42883 * _16167) + (_16161 * _16163);
                _42886 = (_42883 * _16163) - (_16161 * _16167);
                _42885 = _16131;
            }
            float _16193 = 1.08000004291534423828125 - _4991._m6.z;
            bool _16195 = _16083 < 1.0;
            bool _16202;
            if (_16195)
            {
                _16202 = _16588.z > _16193;
            }
            else
            {
                _16202 = _16195;
            }
            float3 _42892;
            float _42896;
            float _42898;
            if (_16202)
            {
                float3 _16207 = refract(-float3(dot(_7616, _42885), dot(_7616, _42886), dot(_7616, _42887)), _42882, 0.7485029697418212890625);
                float _16210 = _16207.z;
                float2 _42891;
                if (_16210 < (-0.001000000047497451305389404296875))
                {
                    _42891 = _16588.xy + (_16207.xy * ((_16193 - _16588.z) / _16210));
                }
                else
                {
                    _42891 = _16081;
                }
                float _16232 = length(_42891);
                float _16233 = smoothstep(_4991._m4.w - 0.0350000001490116119384765625, _4991._m4.w + 0.014999999664723873138427734375, _16232);
                float _16645 = _16232 / _4991._m4.w;
                float _16651 = precise::atan2(_42891.y, _42891.x + 9.999999717180685365747194737196e-10);
                float2 _16656 = float2(cos(_16651), sin(_16651));
                float3 _16663 = float3(_16656 * 26.0, _16645 * 2.2000000476837158203125);
                float3 _16748 = floor(_16663);
                float3 _16751 = _16663 - _16748;
                float3 _16759 = (_16751 * _16751) * (float3(3.0) - (_16751 * 2.0));
                uint3 _16826 = uint3(int3(_16748));
                uint _16839 = (((_16826.x * 1597334677u) ^ (_16826.y * 3812015801u)) ^ (_16826.z * 2798796415u)) * 1597334677u;
                uint3 _16854 = uint3(int3(_16748 + float3(1.0, 0.0, 0.0)));
                uint _16867 = (((_16854.x * 1597334677u) ^ (_16854.y * 3812015801u)) ^ (_16854.z * 2798796415u)) * 1597334677u;
                float _16768 = _16759.x;
                uint3 _16882 = uint3(int3(_16748 + float3(0.0, 1.0, 0.0)));
                uint _16895 = (((_16882.x * 1597334677u) ^ (_16882.y * 3812015801u)) ^ (_16882.z * 2798796415u)) * 1597334677u;
                uint3 _16910 = uint3(int3(_16748 + float3(1.0, 1.0, 0.0)));
                uint _16923 = (((_16910.x * 1597334677u) ^ (_16910.y * 3812015801u)) ^ (_16910.z * 2798796415u)) * 1597334677u;
                float _16784 = _16759.y;
                uint3 _16938 = uint3(int3(_16748 + float3(0.0, 0.0, 1.0)));
                uint _16951 = (((_16938.x * 1597334677u) ^ (_16938.y * 3812015801u)) ^ (_16938.z * 2798796415u)) * 1597334677u;
                uint3 _16966 = uint3(int3(_16748 + float3(1.0, 0.0, 1.0)));
                uint _16979 = (((_16966.x * 1597334677u) ^ (_16966.y * 3812015801u)) ^ (_16966.z * 2798796415u)) * 1597334677u;
                uint3 _16994 = uint3(int3(_16748 + float3(0.0, 1.0, 1.0)));
                uint _17007 = (((_16994.x * 1597334677u) ^ (_16994.y * 3812015801u)) ^ (_16994.z * 2798796415u)) * 1597334677u;
                uint3 _17022 = uint3(int3(_16748 + float3(1.0)));
                uint _17035 = (((_17022.x * 1597334677u) ^ (_17022.y * 3812015801u)) ^ (_17022.z * 2798796415u)) * 1597334677u;
                float3 _16673 = float3(_16656 * 61.0, (_16645 * 4.0) + 7.0);
                float3 _17061 = floor(_16673);
                float3 _17064 = _16673 - _17061;
                float3 _17072 = (_17064 * _17064) * (float3(3.0) - (_17064 * 2.0));
                uint3 _17139 = uint3(int3(_17061));
                uint _17152 = (((_17139.x * 1597334677u) ^ (_17139.y * 3812015801u)) ^ (_17139.z * 2798796415u)) * 1597334677u;
                uint3 _17167 = uint3(int3(_17061 + float3(1.0, 0.0, 0.0)));
                uint _17180 = (((_17167.x * 1597334677u) ^ (_17167.y * 3812015801u)) ^ (_17167.z * 2798796415u)) * 1597334677u;
                float _17081 = _17072.x;
                uint3 _17195 = uint3(int3(_17061 + float3(0.0, 1.0, 0.0)));
                uint _17208 = (((_17195.x * 1597334677u) ^ (_17195.y * 3812015801u)) ^ (_17195.z * 2798796415u)) * 1597334677u;
                uint3 _17223 = uint3(int3(_17061 + float3(1.0, 1.0, 0.0)));
                uint _17236 = (((_17223.x * 1597334677u) ^ (_17223.y * 3812015801u)) ^ (_17223.z * 2798796415u)) * 1597334677u;
                float _17097 = _17072.y;
                uint3 _17251 = uint3(int3(_17061 + float3(0.0, 0.0, 1.0)));
                uint _17264 = (((_17251.x * 1597334677u) ^ (_17251.y * 3812015801u)) ^ (_17251.z * 2798796415u)) * 1597334677u;
                uint3 _17279 = uint3(int3(_17061 + float3(1.0, 0.0, 1.0)));
                uint _17292 = (((_17279.x * 1597334677u) ^ (_17279.y * 3812015801u)) ^ (_17279.z * 2798796415u)) * 1597334677u;
                uint3 _17307 = uint3(int3(_17061 + float3(0.0, 1.0, 1.0)));
                uint _17320 = (((_17307.x * 1597334677u) ^ (_17307.y * 3812015801u)) ^ (_17307.z * 2798796415u)) * 1597334677u;
                uint3 _17335 = uint3(int3(_17061 + float3(1.0)));
                uint _17348 = (((_17335.x * 1597334677u) ^ (_17335.y * 3812015801u)) ^ (_17335.z * 2798796415u)) * 1597334677u;
                float3 _16684 = float3(_16656 * 9.0, (_16645 * 7.0) + 3.0);
                float3 _17374 = floor(_16684);
                float3 _17377 = _16684 - _17374;
                float3 _17385 = (_17377 * _17377) * (float3(3.0) - (_17377 * 2.0));
                uint3 _17452 = uint3(int3(_17374));
                uint _17465 = (((_17452.x * 1597334677u) ^ (_17452.y * 3812015801u)) ^ (_17452.z * 2798796415u)) * 1597334677u;
                uint3 _17480 = uint3(int3(_17374 + float3(1.0, 0.0, 0.0)));
                uint _17493 = (((_17480.x * 1597334677u) ^ (_17480.y * 3812015801u)) ^ (_17480.z * 2798796415u)) * 1597334677u;
                float _17394 = _17385.x;
                uint3 _17508 = uint3(int3(_17374 + float3(0.0, 1.0, 0.0)));
                uint _17521 = (((_17508.x * 1597334677u) ^ (_17508.y * 3812015801u)) ^ (_17508.z * 2798796415u)) * 1597334677u;
                uint3 _17536 = uint3(int3(_17374 + float3(1.0, 1.0, 0.0)));
                uint _17549 = (((_17536.x * 1597334677u) ^ (_17536.y * 3812015801u)) ^ (_17536.z * 2798796415u)) * 1597334677u;
                float _17410 = _17385.y;
                uint3 _17564 = uint3(int3(_17374 + float3(0.0, 0.0, 1.0)));
                uint _17577 = (((_17564.x * 1597334677u) ^ (_17564.y * 3812015801u)) ^ (_17564.z * 2798796415u)) * 1597334677u;
                uint3 _17592 = uint3(int3(_17374 + float3(1.0, 0.0, 1.0)));
                uint _17605 = (((_17592.x * 1597334677u) ^ (_17592.y * 3812015801u)) ^ (_17592.z * 2798796415u)) * 1597334677u;
                uint3 _17620 = uint3(int3(_17374 + float3(0.0, 1.0, 1.0)));
                uint _17633 = (((_17620.x * 1597334677u) ^ (_17620.y * 3812015801u)) ^ (_17620.z * 2798796415u)) * 1597334677u;
                uint3 _17648 = uint3(int3(_17374 + float3(1.0)));
                uint _17661 = (((_17648.x * 1597334677u) ^ (_17648.y * 3812015801u)) ^ (_17648.z * 2798796415u)) * 1597334677u;
                float _16688 = 1.10000002384185791015625 * ((mix(mix(mix(float((_16839 ^ (_16839 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16867 ^ (_16867 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16768), mix(float((_16895 ^ (_16895 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16923 ^ (_16923 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16768), _16784), mix(mix(float((_16951 ^ (_16951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16979 ^ (_16979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16768), mix(float((_17007 ^ (_17007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17035 ^ (_17035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16768), _16784), _16759.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_17152 ^ (_17152 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17180 ^ (_17180 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17081), mix(float((_17208 ^ (_17208 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17236 ^ (_17236 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17081), _17097), mix(mix(float((_17264 ^ (_17264 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17292 ^ (_17292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17081), mix(float((_17320 ^ (_17320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17348 ^ (_17348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17081), _17097), _17072.z) * 0.3499999940395355224609375));
                float3 _16711 = mix((_4991._m4.xyz * (0.449999988079071044921875 + _16688)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_17465 ^ (_17465 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17493 ^ (_17493 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17394), mix(float((_17521 ^ (_17521 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17549 ^ (_17549 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17394), _17410), mix(mix(float((_17577 ^ (_17577 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17605 ^ (_17605 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17394), mix(float((_17633 ^ (_17633 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17661 ^ (_17661 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17394), _17410), _17385.z))), (_4991._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_16645 - (_4991._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _17691 = _16081 / float2(fast::max(_16083, 9.9999997473787516355514526367188e-05));
                float3 _17699 = float3(_17691 * 6.0, (_16083 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17760 = floor(_17699);
                float3 _17763 = _17699 - _17760;
                float3 _17771 = (_17763 * _17763) * (float3(3.0) - (_17763 * 2.0));
                uint3 _17838 = uint3(int3(_17760));
                uint _17851 = (((_17838.x * 1597334677u) ^ (_17838.y * 3812015801u)) ^ (_17838.z * 2798796415u)) * 1597334677u;
                uint3 _17866 = uint3(int3(_17760 + float3(1.0, 0.0, 0.0)));
                uint _17879 = (((_17866.x * 1597334677u) ^ (_17866.y * 3812015801u)) ^ (_17866.z * 2798796415u)) * 1597334677u;
                float _17780 = _17771.x;
                uint3 _17894 = uint3(int3(_17760 + float3(0.0, 1.0, 0.0)));
                uint _17907 = (((_17894.x * 1597334677u) ^ (_17894.y * 3812015801u)) ^ (_17894.z * 2798796415u)) * 1597334677u;
                uint3 _17922 = uint3(int3(_17760 + float3(1.0, 1.0, 0.0)));
                uint _17935 = (((_17922.x * 1597334677u) ^ (_17922.y * 3812015801u)) ^ (_17922.z * 2798796415u)) * 1597334677u;
                float _17796 = _17771.y;
                uint3 _17950 = uint3(int3(_17760 + float3(0.0, 0.0, 1.0)));
                uint _17963 = (((_17950.x * 1597334677u) ^ (_17950.y * 3812015801u)) ^ (_17950.z * 2798796415u)) * 1597334677u;
                uint3 _17978 = uint3(int3(_17760 + float3(1.0, 0.0, 1.0)));
                uint _17991 = (((_17978.x * 1597334677u) ^ (_17978.y * 3812015801u)) ^ (_17978.z * 2798796415u)) * 1597334677u;
                uint3 _18006 = uint3(int3(_17760 + float3(0.0, 1.0, 1.0)));
                uint _18019 = (((_18006.x * 1597334677u) ^ (_18006.y * 3812015801u)) ^ (_18006.z * 2798796415u)) * 1597334677u;
                uint3 _18034 = uint3(int3(_17760 + float3(1.0)));
                uint _18047 = (((_18034.x * 1597334677u) ^ (_18034.y * 3812015801u)) ^ (_18034.z * 2798796415u)) * 1597334677u;
                float3 _17708 = float3(_17691 * 15.0, (_16083 * 5.0) + 9.30000019073486328125);
                float3 _18073 = floor(_17708);
                float3 _18076 = _17708 - _18073;
                float3 _18084 = (_18076 * _18076) * (float3(3.0) - (_18076 * 2.0));
                uint3 _18151 = uint3(int3(_18073));
                uint _18164 = (((_18151.x * 1597334677u) ^ (_18151.y * 3812015801u)) ^ (_18151.z * 2798796415u)) * 1597334677u;
                uint3 _18179 = uint3(int3(_18073 + float3(1.0, 0.0, 0.0)));
                uint _18192 = (((_18179.x * 1597334677u) ^ (_18179.y * 3812015801u)) ^ (_18179.z * 2798796415u)) * 1597334677u;
                float _18093 = _18084.x;
                uint3 _18207 = uint3(int3(_18073 + float3(0.0, 1.0, 0.0)));
                uint _18220 = (((_18207.x * 1597334677u) ^ (_18207.y * 3812015801u)) ^ (_18207.z * 2798796415u)) * 1597334677u;
                uint3 _18235 = uint3(int3(_18073 + float3(1.0, 1.0, 0.0)));
                uint _18248 = (((_18235.x * 1597334677u) ^ (_18235.y * 3812015801u)) ^ (_18235.z * 2798796415u)) * 1597334677u;
                float _18109 = _18084.y;
                uint3 _18263 = uint3(int3(_18073 + float3(0.0, 0.0, 1.0)));
                uint _18276 = (((_18263.x * 1597334677u) ^ (_18263.y * 3812015801u)) ^ (_18263.z * 2798796415u)) * 1597334677u;
                uint3 _18291 = uint3(int3(_18073 + float3(1.0, 0.0, 1.0)));
                uint _18304 = (((_18291.x * 1597334677u) ^ (_18291.y * 3812015801u)) ^ (_18291.z * 2798796415u)) * 1597334677u;
                uint3 _18319 = uint3(int3(_18073 + float3(0.0, 1.0, 1.0)));
                uint _18332 = (((_18319.x * 1597334677u) ^ (_18319.y * 3812015801u)) ^ (_18319.z * 2798796415u)) * 1597334677u;
                uint3 _18347 = uint3(int3(_18073 + float3(1.0)));
                uint _18360 = (((_18347.x * 1597334677u) ^ (_18347.y * 3812015801u)) ^ (_18347.z * 2798796415u)) * 1597334677u;
                float _17725 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_18164 ^ (_18164 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18192 ^ (_18192 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18093), mix(float((_18220 ^ (_18220 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18248 ^ (_18248 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18093), _18109), mix(mix(float((_18276 ^ (_18276 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18304 ^ (_18304 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18093), mix(float((_18332 ^ (_18332 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18360 ^ (_18360 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18093), _18109), _18084.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _16083);
                float _17734 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17851 ^ (_17851 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17879 ^ (_17879 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17780), mix(float((_17907 ^ (_17907 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17935 ^ (_17935 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17780), _17796), mix(mix(float((_17963 ^ (_17963 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17991 ^ (_17991 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17780), mix(float((_18019 ^ (_18019 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18047 ^ (_18047 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17780), _17796), _17771.z)) - 1.0), 24.0) + _17725) * smoothstep(_4991._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _16083);
                _42898 = _16233;
                _42896 = 1.0 - _16233;
                _42892 = mix(mix(float3(0.0040000001899898052215576171875), _16711 * (1.0 - ((_4991._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _16645))), float3(smoothstep(_4991._m5.w - 0.02500000037252902984619140625, _4991._m5.w + 0.02500000037252902984619140625, _16645))), mix(_4991._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _16083))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17734 * _4991._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4991._m6.x)), float3(_16233));
            }
            else
            {
                float2 _18390 = _16081 / float2(fast::max(_16083, 9.9999997473787516355514526367188e-05));
                float3 _18398 = float3(_18390 * 6.0, (_16083 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _18459 = floor(_18398);
                float3 _18462 = _18398 - _18459;
                float3 _18470 = (_18462 * _18462) * (float3(3.0) - (_18462 * 2.0));
                uint3 _18537 = uint3(int3(_18459));
                uint _18550 = (((_18537.x * 1597334677u) ^ (_18537.y * 3812015801u)) ^ (_18537.z * 2798796415u)) * 1597334677u;
                uint3 _18565 = uint3(int3(_18459 + float3(1.0, 0.0, 0.0)));
                uint _18578 = (((_18565.x * 1597334677u) ^ (_18565.y * 3812015801u)) ^ (_18565.z * 2798796415u)) * 1597334677u;
                float _18479 = _18470.x;
                uint3 _18593 = uint3(int3(_18459 + float3(0.0, 1.0, 0.0)));
                uint _18606 = (((_18593.x * 1597334677u) ^ (_18593.y * 3812015801u)) ^ (_18593.z * 2798796415u)) * 1597334677u;
                uint3 _18621 = uint3(int3(_18459 + float3(1.0, 1.0, 0.0)));
                uint _18634 = (((_18621.x * 1597334677u) ^ (_18621.y * 3812015801u)) ^ (_18621.z * 2798796415u)) * 1597334677u;
                float _18495 = _18470.y;
                uint3 _18649 = uint3(int3(_18459 + float3(0.0, 0.0, 1.0)));
                uint _18662 = (((_18649.x * 1597334677u) ^ (_18649.y * 3812015801u)) ^ (_18649.z * 2798796415u)) * 1597334677u;
                uint3 _18677 = uint3(int3(_18459 + float3(1.0, 0.0, 1.0)));
                uint _18690 = (((_18677.x * 1597334677u) ^ (_18677.y * 3812015801u)) ^ (_18677.z * 2798796415u)) * 1597334677u;
                uint3 _18705 = uint3(int3(_18459 + float3(0.0, 1.0, 1.0)));
                uint _18718 = (((_18705.x * 1597334677u) ^ (_18705.y * 3812015801u)) ^ (_18705.z * 2798796415u)) * 1597334677u;
                uint3 _18733 = uint3(int3(_18459 + float3(1.0)));
                uint _18746 = (((_18733.x * 1597334677u) ^ (_18733.y * 3812015801u)) ^ (_18733.z * 2798796415u)) * 1597334677u;
                float3 _18407 = float3(_18390 * 15.0, (_16083 * 5.0) + 9.30000019073486328125);
                float3 _18772 = floor(_18407);
                float3 _18775 = _18407 - _18772;
                float3 _18783 = (_18775 * _18775) * (float3(3.0) - (_18775 * 2.0));
                uint3 _18850 = uint3(int3(_18772));
                uint _18863 = (((_18850.x * 1597334677u) ^ (_18850.y * 3812015801u)) ^ (_18850.z * 2798796415u)) * 1597334677u;
                uint3 _18878 = uint3(int3(_18772 + float3(1.0, 0.0, 0.0)));
                uint _18891 = (((_18878.x * 1597334677u) ^ (_18878.y * 3812015801u)) ^ (_18878.z * 2798796415u)) * 1597334677u;
                float _18792 = _18783.x;
                uint3 _18906 = uint3(int3(_18772 + float3(0.0, 1.0, 0.0)));
                uint _18919 = (((_18906.x * 1597334677u) ^ (_18906.y * 3812015801u)) ^ (_18906.z * 2798796415u)) * 1597334677u;
                uint3 _18934 = uint3(int3(_18772 + float3(1.0, 1.0, 0.0)));
                uint _18947 = (((_18934.x * 1597334677u) ^ (_18934.y * 3812015801u)) ^ (_18934.z * 2798796415u)) * 1597334677u;
                float _18808 = _18783.y;
                uint3 _18962 = uint3(int3(_18772 + float3(0.0, 0.0, 1.0)));
                uint _18975 = (((_18962.x * 1597334677u) ^ (_18962.y * 3812015801u)) ^ (_18962.z * 2798796415u)) * 1597334677u;
                uint3 _18990 = uint3(int3(_18772 + float3(1.0, 0.0, 1.0)));
                uint _19003 = (((_18990.x * 1597334677u) ^ (_18990.y * 3812015801u)) ^ (_18990.z * 2798796415u)) * 1597334677u;
                uint3 _19018 = uint3(int3(_18772 + float3(0.0, 1.0, 1.0)));
                uint _19031 = (((_19018.x * 1597334677u) ^ (_19018.y * 3812015801u)) ^ (_19018.z * 2798796415u)) * 1597334677u;
                uint3 _19046 = uint3(int3(_18772 + float3(1.0)));
                uint _19059 = (((_19046.x * 1597334677u) ^ (_19046.y * 3812015801u)) ^ (_19046.z * 2798796415u)) * 1597334677u;
                float _18424 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_18863 ^ (_18863 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18891 ^ (_18891 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18792), mix(float((_18919 ^ (_18919 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18947 ^ (_18947 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18792), _18808), mix(mix(float((_18975 ^ (_18975 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19003 ^ (_19003 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18792), mix(float((_19031 ^ (_19031 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19059 ^ (_19059 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18792), _18808), _18783.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _16083);
                float _18433 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_18550 ^ (_18550 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18578 ^ (_18578 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18479), mix(float((_18606 ^ (_18606 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18634 ^ (_18634 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18479), _18495), mix(mix(float((_18662 ^ (_18662 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18690 ^ (_18690 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18479), mix(float((_18718 ^ (_18718 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18746 ^ (_18746 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18479), _18495), _18470.z)) - 1.0), 24.0) + _18424) * smoothstep(_4991._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _16083);
                _42898 = 1.0;
                _42896 = 0.0;
                _42892 = mix(_4991._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _16083))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_18433 * _4991._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4991._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4991._m4.w, _4991._m4.w + 0.070000000298023223876953125, _16083))));
            }
            float _16293 = _16081.y;
            float _16308 = _16089 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_16081.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _16293)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_16293))));
            float _16310 = mix(1.0, _16308, 0.60000002384185791015625);
            float _16313 = dot(_7627, _7609);
            float3 _16347 = mix(_7627, _42887, float3(_42896));
            float3 _16351 = reflect(-_7616, _7627);
            bool _19084 = _487._m29.x > 0.5;
            float3 _42916;
            float3 _42926;
            if (_19084)
            {
                float _19171 = _16347.x;
                float _19176 = _16347.z;
                float _19178 = (_487._m29.z * _19171) - (_487._m29.w * _19176);
                float _19180 = _16347.y;
                float _19191 = (_487._m29.w * _19171) + (_487._m29.z * _19176);
                float _19209 = 1.09254801273345947265625 * _19178;
                spvUnsafeArray<float, 9> _38363 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _19180, 0.48860299587249755859375 * _19191, 0.48860299587249755859375 * _19178, _19209 * _19180, (1.09254801273345947265625 * _19180) * _19191, 0.3153919875621795654296875 * (((3.0 * _19191) * _19191) - 1.0), _19209 * _19191, 0.546274006366729736328125 * ((_19178 * _19178) - (_19180 * _19180)) });
                spvUnsafeArray<float, 9> _19123 = _38363;
                float3 _42901;
                _42901 = float3(0.0);
                for (int _42900 = 0; _42900 < 9; )
                {
                    _42901 += (_3718.read(uint2((int2(496, 256) + int2(_42900, 0))), 0).xyz * _19123[_42900]);
                    _42900++;
                    continue;
                }
                float _19304 = _16351.x;
                float _19309 = _16351.z;
                float2 _19341 = float2((precise::atan2((_487._m29.z * _19304) - (_487._m29.w * _19309), -((_487._m29.w * _19304) + (_487._m29.z * _19309))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_16351.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _19362 = (_19341 * float2(512.0, 256.0)) - float2(0.5);
                float2 _19364 = floor(_19362);
                float2 _19367 = _19362 - _19364;
                int _19370 = int(_19364.x);
                int _19373 = int(_19364.y);
                int _42902;
                if (_19370 < 0)
                {
                    _42902 = _19370 + 512;
                }
                else
                {
                    _42902 = _19370;
                }
                int _42903;
                if (_42902 >= 512)
                {
                    _42903 = _42902 - 512;
                }
                else
                {
                    _42903 = _42902;
                }
                int _19393 = _42903 + 1;
                int _44961 = (_19393 == 512) ? 0 : _19393;
                int _19408 = min((_19373 + 1), 255);
                int _19410 = max(_19373, 0);
                float3 _19463 = float3(_19367.x);
                float2 _19495 = (_19341 * float2(256.0, 128.0)) - float2(0.5);
                float2 _19497 = floor(_19495);
                float2 _19500 = _19495 - _19497;
                int _19503 = int(_19497.x);
                int _19506 = int(_19497.y);
                int _42909;
                if (_19503 < 0)
                {
                    _42909 = _19503 + 256;
                }
                else
                {
                    _42909 = _19503;
                }
                int _42910;
                if (_42909 >= 256)
                {
                    _42910 = _42909 - 256;
                }
                else
                {
                    _42910 = _42909;
                }
                int _19526 = _42910 + 1;
                int _44962 = (_19526 == 256) ? 0 : _19526;
                int _19541 = min((_19506 + 1), 127);
                int _19543 = max(_19506, 0);
                float3 _19596 = float3(_19500.x);
                _42926 = mix(mix(mix(_3718.read(uint2(int2(_42903, _19410)), 0).xyz, _3718.read(uint2(int2(_44961, _19410)), 0).xyz, _19463), mix(_3718.read(uint2(int2(_42903, _19408)), 0).xyz, _3718.read(uint2(int2(_44961, _19408)), 0).xyz, _19463), float3(_19367.y)), mix(mix(_3718.read(uint2((int2(0, 256) + int2(_42910, _19543))), 0).xyz, _3718.read(uint2((int2(0, 256) + int2(_44962, _19543))), 0).xyz, _19596), mix(_3718.read(uint2((int2(0, 256) + int2(_42910, _19541))), 0).xyz, _3718.read(uint2((int2(0, 256) + int2(_44962, _19541))), 0).xyz, _19596), float3(_19500.y)), float3(0.3499999940395355224609375)) * _487._m29.y;
                _42916 = fast::max(_42901, float3(0.0)) * _487._m29.y;
            }
            else
            {
                float3 _19624 = mix(_487._m9.xyz, _487._m8.xyz, float3((_16347.y * 0.5) + 0.5)) * _487._m8.w;
                _42926 = mix(mix(_487._m9.xyz, _487._m8.xyz, float3((_16351.y * 0.5) + 0.5)) * _487._m8.w, _19624, float3(0.070000000298023223876953125));
                _42916 = _19624;
            }
            float3 _43017;
            if (_487._m34.y > 0.5)
            {
                int _19761 = int(_487._m34.y);
                int _19764 = int(_487._m34.x);
                float3 _42924;
                _42924 = _42916;
                float3 _44663;
                for (int _42923 = 0; _42923 < _19761; _42924 = _44663, _42923++)
                {
                    int _19776 = 8 * (_19764 + _42923);
                    float4 _19985 = as_type<float4>(_2472._m0[_19776 + 3]);
                    float4 _20029 = as_type<float4>(_2472._m0[_19776]);
                    float4 _20035 = as_type<float4>(_2472._m0[_19776 + 1]);
                    float4 _20041 = as_type<float4>(_2472._m0[_19776 + 2]);
                    float3 _20003 = _20029.xyz;
                    float _20007 = _20029.w;
                    float3 _20010 = _20035.xyz;
                    float _20014 = _20035.w;
                    float3 _20017 = _20041.xyz;
                    float _20021 = _20041.w;
                    float3 _20023 = float3(dot(_20003, in.m_4749) + _20007, dot(_20010, in.m_4749) + _20014, dot(_20017, in.m_4749) + _20021);
                    float3 _19785 = _19985.xyz;
                    float _19787 = _19985.w;
                    float _43208;
                    do
                    {
                        float3 _20053 = _19785 - abs(_20023);
                        float _20061 = fast::min(_20053.x, fast::min(_20053.y, _20053.z));
                        if (_20061 <= 0.0)
                        {
                            _43208 = 0.0;
                            break;
                        }
                        if (_19787 <= 0.0)
                        {
                            _43208 = 1.0;
                            break;
                        }
                        float _20073 = fast::min(_20061 / _19787, 1.0);
                        _43208 = (_20073 * _20073) * (3.0 - (2.0 * _20073));
                        break;
                    } while(false);
                    if (_43208 <= 0.0)
                    {
                        _44663 = _42924;
                        continue;
                    }
                    float3 _19796 = as_type<float4>(_2472._m0[_19776 + 4]).xyz;
                    float4 _20094 = as_type<float4>(_2472._m0[_19776 + 5]);
                    int _20100 = int(((device uint*)&_2472._m0[_19776 + 6])[0u]);
                    float _20110 = dot(_20003, _16347);
                    float _20116 = dot(_20010, _16347);
                    float _20122 = dot(_20017, _16347);
                    float3 _20123 = float3(_20110, _20116, _20122);
                    float3 _19816 = (in.m_4749 + (_16347 * _20094.x)) + (_7616 * _20094.y);
                    float3 _19835 = fast::clamp((((float3(dot(_20003, _19816) + _20007, dot(_20010, _19816) + _20014, dot(_20017, _19816) + _20021) + _19785) / fast::max(_19785 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19796) - float3(0.5), float3(0.0), _19796 - float3(1.0));
                    int3 _19837 = int3(_19796);
                    int3 _19844 = min(int3(_19835), max((_19837 - int3(2)), int3(0)));
                    float3 _19848 = _19835 - float3(_19844);
                    float _20203 = 0.48860299587249755859375 * _20116;
                    float _20206 = 0.48860299587249755859375 * _20122;
                    float _20209 = 0.48860299587249755859375 * _20110;
                    float _20214 = 1.09254801273345947265625 * _20110;
                    float _20217 = _20214 * _20116;
                    float _20223 = (1.09254801273345947265625 * _20116) * _20122;
                    float _20231 = 0.3153919875621795654296875 * (((3.0 * _20122) * _20122) - 1.0);
                    float _20237 = _20214 * _20122;
                    float _20251 = 0.546274006366729736328125 * ((_20110 * _20110) - (_20116 * _20116));
                    int3 _20270 = _19837 - int3(1);
                    int3 _20271 = min(_19844, _20270);
                    int _20276 = _19837.x;
                    int _20280 = _19837.y;
                    int _20288 = _20100 + ((_20271.x + (_20276 * (_20271.y + (_20280 * _20271.z)))) * 4);
                    float3 _20291 = float3(1.0) - _19848;
                    float3 _20309 = (((((float3(_20271) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _20319 = dot(_20309 * rsqrt(fast::max(dot(_20309, _20309), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    float _20322 = _20291.x;
                    float _20324 = _20291.y;
                    float _20325 = _20322 * _20324;
                    float _20327 = _20291.z;
                    int _20351 = _20288 + 3;
                    float _20337 = ((_20325 * _20327) * ((0.25 * (_20319 * _20319)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20351])[1u])).y > 0.5);
                    int _20381 = _20288 + 1;
                    int _20385 = _20288 + 2;
                    float2 _20397 = float2(as_type<half2>(_2472._m0[_20288].y));
                    float2 _20406 = float2(as_type<half2>(_2472._m0[_20381].x));
                    float2 _20415 = float2(as_type<half2>(_2472._m0[_20381].w));
                    float2 _20424 = float2(as_type<half2>(_2472._m0[_20385].z));
                    float3 _20512 = (((((((float3(float2(as_type<half2>(_2472._m0[_20288].x)), _20397.x) * 0.2820949852466583251953125) + (float3(_20397.y, float2(as_type<half2>(_2472._m0[_20288].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_20288].w)), _20406.x) * _20206)) + (float3(_20406.y, float2(as_type<half2>(_2472._m0[_20381].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_20381].z)), _20415.x) * _20217)) + (float3(_20415.y, float2(as_type<half2>(_2472._m0[_20385].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_20385].y)), _20424.x) * _20231)) + (float3(_20424.y, float2(as_type<half2>(_2472._m0[_20385].w))) * _20237);
                    int3 _20540 = min((_19844 + int3(1, 0, 0)), _20270);
                    int _20557 = _20100 + ((_20540.x + (_20276 * (_20540.y + (_20280 * _20540.z)))) * 4);
                    float3 _20578 = (((((float3(_20540) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _20588 = dot(_20578 * rsqrt(fast::max(dot(_20578, _20578), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    float _20591 = _19848.x;
                    float _20594 = _20591 * _20324;
                    int _20620 = _20557 + 3;
                    float _20606 = ((_20594 * _20327) * ((0.25 * (_20588 * _20588)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20620])[1u])).y > 0.5);
                    int _20650 = _20557 + 1;
                    int _20654 = _20557 + 2;
                    float2 _20666 = float2(as_type<half2>(_2472._m0[_20557].y));
                    float2 _20675 = float2(as_type<half2>(_2472._m0[_20650].x));
                    float2 _20684 = float2(as_type<half2>(_2472._m0[_20650].w));
                    float2 _20693 = float2(as_type<half2>(_2472._m0[_20654].z));
                    float3 _20781 = (((((((float3(float2(as_type<half2>(_2472._m0[_20557].x)), _20666.x) * 0.2820949852466583251953125) + (float3(_20666.y, float2(as_type<half2>(_2472._m0[_20557].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_20557].w)), _20675.x) * _20206)) + (float3(_20675.y, float2(as_type<half2>(_2472._m0[_20650].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_20650].z)), _20684.x) * _20217)) + (float3(_20684.y, float2(as_type<half2>(_2472._m0[_20654].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_20654].y)), _20693.x) * _20231)) + (float3(_20693.y, float2(as_type<half2>(_2472._m0[_20654].w))) * _20237);
                    int3 _20809 = min((_19844 + int3(0, 1, 0)), _20270);
                    int _20826 = _20100 + ((_20809.x + (_20276 * (_20809.y + (_20280 * _20809.z)))) * 4);
                    float3 _20847 = (((((float3(_20809) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _20857 = dot(_20847 * rsqrt(fast::max(dot(_20847, _20847), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    float _20862 = _19848.y;
                    float _20863 = _20322 * _20862;
                    int _20889 = _20826 + 3;
                    float _20875 = ((_20863 * _20327) * ((0.25 * (_20857 * _20857)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20889])[1u])).y > 0.5);
                    int _20919 = _20826 + 1;
                    int _20923 = _20826 + 2;
                    float2 _20935 = float2(as_type<half2>(_2472._m0[_20826].y));
                    float2 _20944 = float2(as_type<half2>(_2472._m0[_20919].x));
                    float2 _20953 = float2(as_type<half2>(_2472._m0[_20919].w));
                    float2 _20962 = float2(as_type<half2>(_2472._m0[_20923].z));
                    float3 _21050 = (((((((float3(float2(as_type<half2>(_2472._m0[_20826].x)), _20935.x) * 0.2820949852466583251953125) + (float3(_20935.y, float2(as_type<half2>(_2472._m0[_20826].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_20826].w)), _20944.x) * _20206)) + (float3(_20944.y, float2(as_type<half2>(_2472._m0[_20919].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_20919].z)), _20953.x) * _20217)) + (float3(_20953.y, float2(as_type<half2>(_2472._m0[_20923].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_20923].y)), _20962.x) * _20231)) + (float3(_20962.y, float2(as_type<half2>(_2472._m0[_20923].w))) * _20237);
                    int3 _21078 = min((_19844 + int3(1, 1, 0)), _20270);
                    int _21095 = _20100 + ((_21078.x + (_20276 * (_21078.y + (_20280 * _21078.z)))) * 4);
                    float3 _21116 = (((((float3(_21078) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _21126 = dot(_21116 * rsqrt(fast::max(dot(_21116, _21116), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    float _21132 = _20591 * _20862;
                    int _21158 = _21095 + 3;
                    float _21144 = ((_21132 * _20327) * ((0.25 * (_21126 * _21126)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21158])[1u])).y > 0.5);
                    int _21188 = _21095 + 1;
                    int _21192 = _21095 + 2;
                    float2 _21204 = float2(as_type<half2>(_2472._m0[_21095].y));
                    float2 _21213 = float2(as_type<half2>(_2472._m0[_21188].x));
                    float2 _21222 = float2(as_type<half2>(_2472._m0[_21188].w));
                    float2 _21231 = float2(as_type<half2>(_2472._m0[_21192].z));
                    float3 _21319 = (((((((float3(float2(as_type<half2>(_2472._m0[_21095].x)), _21204.x) * 0.2820949852466583251953125) + (float3(_21204.y, float2(as_type<half2>(_2472._m0[_21095].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_21095].w)), _21213.x) * _20206)) + (float3(_21213.y, float2(as_type<half2>(_2472._m0[_21188].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_21188].z)), _21222.x) * _20217)) + (float3(_21222.y, float2(as_type<half2>(_2472._m0[_21192].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_21192].y)), _21231.x) * _20231)) + (float3(_21231.y, float2(as_type<half2>(_2472._m0[_21192].w))) * _20237);
                    int3 _21347 = min((_19844 + int3(0, 0, 1)), _20270);
                    int _21364 = _20100 + ((_21347.x + (_20276 * (_21347.y + (_20280 * _21347.z)))) * 4);
                    float3 _21385 = (((((float3(_21347) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _21395 = dot(_21385 * rsqrt(fast::max(dot(_21385, _21385), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    float _21403 = _19848.z;
                    int _21427 = _21364 + 3;
                    float _21413 = ((_20325 * _21403) * ((0.25 * (_21395 * _21395)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21427])[1u])).y > 0.5);
                    int _21457 = _21364 + 1;
                    int _21461 = _21364 + 2;
                    float2 _21473 = float2(as_type<half2>(_2472._m0[_21364].y));
                    float2 _21482 = float2(as_type<half2>(_2472._m0[_21457].x));
                    float2 _21491 = float2(as_type<half2>(_2472._m0[_21457].w));
                    float2 _21500 = float2(as_type<half2>(_2472._m0[_21461].z));
                    float3 _21588 = (((((((float3(float2(as_type<half2>(_2472._m0[_21364].x)), _21473.x) * 0.2820949852466583251953125) + (float3(_21473.y, float2(as_type<half2>(_2472._m0[_21364].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_21364].w)), _21482.x) * _20206)) + (float3(_21482.y, float2(as_type<half2>(_2472._m0[_21457].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_21457].z)), _21491.x) * _20217)) + (float3(_21491.y, float2(as_type<half2>(_2472._m0[_21461].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_21461].y)), _21500.x) * _20231)) + (float3(_21500.y, float2(as_type<half2>(_2472._m0[_21461].w))) * _20237);
                    float4 _19915 = (((float4((_20512 + (float3(float2(as_type<half2>(_2472._m0[_20351].x)), float2(as_type<half2>(_2472._m0[_20351].y)).x) * _20251)) * _20337, _20337) + float4((_20781 + (float3(float2(as_type<half2>(_2472._m0[_20620].x)), float2(as_type<half2>(_2472._m0[_20620].y)).x) * _20251)) * _20606, _20606)) + float4((_21050 + (float3(float2(as_type<half2>(_2472._m0[_20889].x)), float2(as_type<half2>(_2472._m0[_20889].y)).x) * _20251)) * _20875, _20875)) + float4((_21319 + (float3(float2(as_type<half2>(_2472._m0[_21158].x)), float2(as_type<half2>(_2472._m0[_21158].y)).x) * _20251)) * _21144, _21144)) + float4((_21588 + (float3(float2(as_type<half2>(_2472._m0[_21427].x)), float2(as_type<half2>(_2472._m0[_21427].y)).x) * _20251)) * _21413, _21413);
                    int3 _21616 = min((_19844 + int3(1, 0, 1)), _20270);
                    int _21633 = _20100 + ((_21616.x + (_20276 * (_21616.y + (_20280 * _21616.z)))) * 4);
                    float3 _21654 = (((((float3(_21616) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _21664 = dot(_21654 * rsqrt(fast::max(dot(_21654, _21654), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    int _21696 = _21633 + 3;
                    float _21682 = ((_20594 * _21403) * ((0.25 * (_21664 * _21664)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21696])[1u])).y > 0.5);
                    int _21726 = _21633 + 1;
                    int _21730 = _21633 + 2;
                    float2 _21742 = float2(as_type<half2>(_2472._m0[_21633].y));
                    float2 _21751 = float2(as_type<half2>(_2472._m0[_21726].x));
                    float2 _21760 = float2(as_type<half2>(_2472._m0[_21726].w));
                    float2 _21769 = float2(as_type<half2>(_2472._m0[_21730].z));
                    float3 _21857 = (((((((float3(float2(as_type<half2>(_2472._m0[_21633].x)), _21742.x) * 0.2820949852466583251953125) + (float3(_21742.y, float2(as_type<half2>(_2472._m0[_21633].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_21633].w)), _21751.x) * _20206)) + (float3(_21751.y, float2(as_type<half2>(_2472._m0[_21726].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_21726].z)), _21760.x) * _20217)) + (float3(_21760.y, float2(as_type<half2>(_2472._m0[_21730].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_21730].y)), _21769.x) * _20231)) + (float3(_21769.y, float2(as_type<half2>(_2472._m0[_21730].w))) * _20237);
                    int3 _21885 = min((_19844 + int3(0, 1, 1)), _20270);
                    int _21902 = _20100 + ((_21885.x + (_20276 * (_21885.y + (_20280 * _21885.z)))) * 4);
                    float3 _21923 = (((((float3(_21885) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _21933 = dot(_21923 * rsqrt(fast::max(dot(_21923, _21923), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    int _21965 = _21902 + 3;
                    float _21951 = ((_20863 * _21403) * ((0.25 * (_21933 * _21933)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21965])[1u])).y > 0.5);
                    int _21995 = _21902 + 1;
                    int _21999 = _21902 + 2;
                    float2 _22011 = float2(as_type<half2>(_2472._m0[_21902].y));
                    float2 _22020 = float2(as_type<half2>(_2472._m0[_21995].x));
                    float2 _22029 = float2(as_type<half2>(_2472._m0[_21995].w));
                    float2 _22038 = float2(as_type<half2>(_2472._m0[_21999].z));
                    float3 _22126 = (((((((float3(float2(as_type<half2>(_2472._m0[_21902].x)), _22011.x) * 0.2820949852466583251953125) + (float3(_22011.y, float2(as_type<half2>(_2472._m0[_21902].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_21902].w)), _22020.x) * _20206)) + (float3(_22020.y, float2(as_type<half2>(_2472._m0[_21995].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_21995].z)), _22029.x) * _20217)) + (float3(_22029.y, float2(as_type<half2>(_2472._m0[_21999].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_21999].y)), _22038.x) * _20231)) + (float3(_22038.y, float2(as_type<half2>(_2472._m0[_21999].w))) * _20237);
                    int3 _22154 = min((_19844 + int3(1)), _20270);
                    int _22171 = _20100 + ((_22154.x + (_20276 * (_22154.y + (_20280 * _22154.z)))) * 4);
                    float3 _22192 = (((((float3(_22154) + float3(0.5)) / _19796) * _19785) * 2.0) - _19785) - _20023;
                    float _22202 = dot(_22192 * rsqrt(fast::max(dot(_22192, _22192), 1.0000000133514319600180897396058e-10)), _20123) + 1.0;
                    int _22234 = _22171 + 3;
                    float _22220 = ((_21132 * _21403) * ((0.25 * (_22202 * _22202)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_22234])[1u])).y > 0.5);
                    int _22264 = _22171 + 1;
                    int _22268 = _22171 + 2;
                    float2 _22280 = float2(as_type<half2>(_2472._m0[_22171].y));
                    float2 _22289 = float2(as_type<half2>(_2472._m0[_22264].x));
                    float2 _22298 = float2(as_type<half2>(_2472._m0[_22264].w));
                    float2 _22307 = float2(as_type<half2>(_2472._m0[_22268].z));
                    float3 _22395 = (((((((float3(float2(as_type<half2>(_2472._m0[_22171].x)), _22280.x) * 0.2820949852466583251953125) + (float3(_22280.y, float2(as_type<half2>(_2472._m0[_22171].z))) * _20203)) + (float3(float2(as_type<half2>(_2472._m0[_22171].w)), _22289.x) * _20206)) + (float3(_22289.y, float2(as_type<half2>(_2472._m0[_22264].y))) * _20209)) + (float3(float2(as_type<half2>(_2472._m0[_22264].z)), _22298.x) * _20217)) + (float3(_22298.y, float2(as_type<half2>(_2472._m0[_22268].x))) * _20223)) + (float3(float2(as_type<half2>(_2472._m0[_22268].y)), _22307.x) * _20231)) + (float3(_22307.y, float2(as_type<half2>(_2472._m0[_22268].w))) * _20237);
                    float4 _19954 = ((_19915 + float4((_21857 + (float3(float2(as_type<half2>(_2472._m0[_21696].x)), float2(as_type<half2>(_2472._m0[_21696].y)).x) * _20251)) * _21682, _21682)) + float4((_22126 + (float3(float2(as_type<half2>(_2472._m0[_21965].x)), float2(as_type<half2>(_2472._m0[_21965].y)).x) * _20251)) * _21951, _21951)) + float4((_22395 + (float3(float2(as_type<half2>(_2472._m0[_22234].x)), float2(as_type<half2>(_2472._m0[_22234].y)).x) * _20251)) * _22220, _22220);
                    float _19958 = _19954.w;
                    float3 _44664;
                    if (_19958 > 9.9999997473787516355514526367188e-06)
                    {
                        _44664 = mix(_42924, (fast::max(_19954.xyz, float3(0.0)) / float3(_19958)) * _20094.z, float3(_43208));
                    }
                    else
                    {
                        _44664 = _42924;
                    }
                    _44663 = _44664;
                }
                _43017 = _42924;
            }
            else
            {
                _43017 = _42916;
            }
            float3 _43038;
            if (_487._m34.x > 0.5)
            {
                int _22443 = int(_487._m34.x);
                float _42929;
                float3 _42995;
                _42995 = float3(0.0);
                _42929 = 0.0;
                float _44668;
                float3 _44669;
                for (int _42928 = 0; _42928 < _22443; _42995 = _44669, _42929 = _44668, _42928++)
                {
                    if (_42929 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _22455 = _42928 * 8;
                    float4 _22570 = as_type<float4>(_2472._m0[_22455]);
                    float4 _22576 = as_type<float4>(_2472._m0[_22455 + 1]);
                    float4 _22582 = as_type<float4>(_2472._m0[_22455 + 2]);
                    float3 _22544 = _22570.xyz;
                    float3 _22551 = _22576.xyz;
                    float3 _22558 = _22582.xyz;
                    float3 _22564 = float3(dot(_22544, in.m_4749) + _22570.w, dot(_22551, in.m_4749) + _22576.w, dot(_22558, in.m_4749) + _22582.w);
                    float4 _22588 = as_type<float4>(_2472._m0[_22455 + 3]);
                    float _22466 = _22588.w;
                    float _42930;
                    do
                    {
                        float3 _22600 = _22588.xyz - abs(_22564);
                        float _22608 = fast::min(_22600.x, fast::min(_22600.y, _22600.z));
                        if (_22608 <= 0.0)
                        {
                            _42930 = 0.0;
                            break;
                        }
                        if (_22466 <= 0.0)
                        {
                            _42930 = 1.0;
                            break;
                        }
                        float _22620 = fast::min(_22608 / _22466, 1.0);
                        _42930 = (_22620 * _22620) * (3.0 - (2.0 * _22620));
                        break;
                    } while(false);
                    if (_42930 <= 0.0)
                    {
                        _44669 = _42995;
                        _44668 = _42929;
                        continue;
                    }
                    float4 _22635 = as_type<float4>(_2472._m0[_22455 + 4]);
                    float4 _22641 = as_type<float4>(_2472._m0[_22455 + 5]);
                    float3 _22664 = float3(dot(_22544, _16351), dot(_22551, _16351), dot(_22558, _16351));
                    float3 _42932;
                    if (_22635.w > 0.5)
                    {
                        float3 _22488 = _22635.xyz;
                        float3 _22694 = -_22488;
                        float3 _22696 = fast::clamp(_22564, _22694, _22488);
                        float3 _22706 = step(float3(9.9999999747524270787835121154785e-07), abs(_22664));
                        float3 _22716 = mix(float3(1000000015047466219876688855040.0), (mix(_22694, _22488, step(float3(0.0), _22664)) - _22696) / mix(float3(9.9999999747524270787835121154785e-07), _22664, _22706), _22706);
                        float3 _22732 = (_22696 + (_22664 * fast::max(fast::min(_22716.x, fast::min(_22716.y, _22716.z)), 0.0))) - _22641.xyz;
                        float3 _42931;
                        if (dot(_22732, _22732) > 9.9999999600419720025001879548654e-13)
                        {
                            _42931 = fast::normalize(_22732);
                        }
                        else
                        {
                            _42931 = _22664;
                        }
                        _42932 = _42931;
                    }
                    else
                    {
                        _42932 = _22664;
                    }
                    int _22749 = int(((device uint*)&_2472._m0[_22455 + 6])[0u]);
                    float2 _22799 = float2((precise::atan2(_42932.x, -_42932.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42932.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _22846 = (_22799 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _22848 = floor(_22846);
                    float2 _22851 = _22846 - _22848;
                    int _22854 = int(_22848.x);
                    int _22857 = int(_22848.y);
                    int _42933;
                    if (_22854 < 0)
                    {
                        _42933 = _22854 + 256;
                    }
                    else
                    {
                        _42933 = _22854;
                    }
                    int _42934;
                    if (_42933 >= 256)
                    {
                        _42934 = _42933 - 256;
                    }
                    else
                    {
                        _42934 = _42933;
                    }
                    int _22877 = _42934 + 1;
                    int _44963 = (_22877 == 256) ? 0 : _22877;
                    int _22945 = _22749 + (max(_22857, 0) * 256);
                    int _22947 = _22945 + _42934;
                    int _22949 = _22947 >> 1;
                    uint2 _42940;
                    if ((_22947 & 1) == 0)
                    {
                        _42940 = _2472._m0[_22949].xy;
                    }
                    else
                    {
                        _42940 = _2472._m0[_22949].zw;
                    }
                    int _22985 = _22945 + _44963;
                    int _22987 = _22985 >> 1;
                    uint2 _42942;
                    if ((_22985 & 1) == 0)
                    {
                        _42942 = _2472._m0[_22987].xy;
                    }
                    else
                    {
                        _42942 = _2472._m0[_22987].zw;
                    }
                    int _23021 = _22749 + (min((_22857 + 1), 127) * 256);
                    int _23023 = _23021 + _42934;
                    int _23025 = _23023 >> 1;
                    uint2 _42945;
                    if ((_23023 & 1) == 0)
                    {
                        _42945 = _2472._m0[_23025].xy;
                    }
                    else
                    {
                        _42945 = _2472._m0[_23025].zw;
                    }
                    int _23061 = _23021 + _44963;
                    int _23063 = _23061 >> 1;
                    uint2 _42946;
                    if ((_23061 & 1) == 0)
                    {
                        _42946 = _2472._m0[_23063].xy;
                    }
                    else
                    {
                        _42946 = _2472._m0[_23063].zw;
                    }
                    float3 _22923 = float3(_22851.x);
                    int _23126 = _22749 + 32768;
                    float2 _23133 = (_22799 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _23135 = floor(_23133);
                    float2 _23138 = _23133 - _23135;
                    int _23141 = int(_23135.x);
                    int _23144 = int(_23135.y);
                    int _42947;
                    if (_23141 < 0)
                    {
                        _42947 = _23141 + 128;
                    }
                    else
                    {
                        _42947 = _23141;
                    }
                    int _42948;
                    if (_42947 >= 128)
                    {
                        _42948 = _42947 - 128;
                    }
                    else
                    {
                        _42948 = _42947;
                    }
                    int _23164 = _42948 + 1;
                    int _44964 = (_23164 == 128) ? 0 : _23164;
                    int _23232 = _23126 + (max(_23144, 0) * 128);
                    int _23234 = _23232 + _42948;
                    int _23236 = _23234 >> 1;
                    uint2 _42954;
                    if ((_23234 & 1) == 0)
                    {
                        _42954 = _2472._m0[_23236].xy;
                    }
                    else
                    {
                        _42954 = _2472._m0[_23236].zw;
                    }
                    int _23272 = _23232 + _44964;
                    int _23274 = _23272 >> 1;
                    uint2 _42956;
                    if ((_23272 & 1) == 0)
                    {
                        _42956 = _2472._m0[_23274].xy;
                    }
                    else
                    {
                        _42956 = _2472._m0[_23274].zw;
                    }
                    int _23308 = _23126 + (min((_23144 + 1), 63) * 128);
                    int _23310 = _23308 + _42948;
                    int _23312 = _23310 >> 1;
                    uint2 _42959;
                    if ((_23310 & 1) == 0)
                    {
                        _42959 = _2472._m0[_23312].xy;
                    }
                    else
                    {
                        _42959 = _2472._m0[_23312].zw;
                    }
                    int _23348 = _23308 + _44964;
                    int _23350 = _23348 >> 1;
                    uint2 _42960;
                    if ((_23348 & 1) == 0)
                    {
                        _42960 = _2472._m0[_23350].xy;
                    }
                    else
                    {
                        _42960 = _2472._m0[_23350].zw;
                    }
                    float3 _23210 = float3(_23138.x);
                    float3 _22504 = mix(mix(mix(float3(float2(as_type<half2>(_42940.x)), float2(as_type<half2>(_42940.y)).x), float3(float2(as_type<half2>(_42942.x)), float2(as_type<half2>(_42942.y)).x), _22923), mix(float3(float2(as_type<half2>(_42945.x)), float2(as_type<half2>(_42945.y)).x), float3(float2(as_type<half2>(_42946.x)), float2(as_type<half2>(_42946.y)).x), _22923), float3(_22851.y)), mix(mix(float3(float2(as_type<half2>(_42954.x)), float2(as_type<half2>(_42954.y)).x), float3(float2(as_type<half2>(_42956.x)), float2(as_type<half2>(_42956.y)).x), _23210), mix(float3(float2(as_type<half2>(_42959.x)), float2(as_type<half2>(_42959.y)).x), float3(float2(as_type<half2>(_42960.x)), float2(as_type<half2>(_42960.y)).x), _23210), float3(_23138.y)), float3(0.3499999940395355224609375)) * _22641.w;
                    float _22508 = _42930 * (1.0 - _42929);
                    _44669 = _42995 + (_22504 * _22508);
                    _44668 = _42929 + _22508;
                }
                _43038 = _42995 + (_42926 * (1.0 - _42929));
            }
            else
            {
                _43038 = _42926;
            }
            float3 _16363 = (((float3((fast::max((dot(_42887, _7609) * 0.64999997615814208984375) + (_16313 * 0.3499999940395355224609375), 0.0) * _42896) + (fast::max((_16313 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42898)) * _7671) * _42098) * _16310) + ((_43017 * _42113) * _16308);
            float _16367 = fast::max(dot(_7627, _7616), 9.9999997473787516355514526367188e-05);
            float _16373 = fast::clamp(_16313, 0.0, 1.0);
            float _16386 = fast::clamp(dot(_7627, _7621), 0.0, 1.0);
            float _23399 = ((_16386 * _16386) * (-0.999975979328155517578125)) + 1.0;
            float _23423 = sqrt(((_16367 * _16367) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _16404 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7616, _7621), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _23399) * _23399) * fast::max((_16373 * _23423) + (_16367 * sqrt(((_16373 * _16373) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _16373) * _7671) * _42098) * _16310;
            float3 _43073;
            float3 _43110;
            if (_487._m13.w > 0.5)
            {
                float2 _23468 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
                uint _23496 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _23468.y) * _487._m13.x) + _23468.x);
                uint _23498 = _23496 >> uint(2);
                uint _23500 = _23496 & 3u;
                uint _23504 = _4876._m0[_23498][_23500] & 65535u;
                uint _23506 = _4876._m0[_23498][_23500] >> uint(16);
                float3 _43074;
                float3 _43111;
                _43111 = _16363;
                _43074 = _16404;
                for (uint _43070 = _23504; _43070 < (_23504 + _23506); )
                {
                    uint _23512 = _43070 / 3u;
                    uint _23525 = (_4897._m0[_23512 >> uint(2)][_23512 & 3u] >> ((_43070 - (_23512 * 3u)) * 10u)) & 1023u;
                    float3 _23542 = _4742._m0[_23525].xyz - in.m_4749;
                    float _23545 = dot(_23542, _23542);
                    float _23549 = _23545 * _4742._m0[_23525].w;
                    float _23554 = fast::clamp(1.0 - (_23549 * _23549), 0.0, 1.0);
                    float3 _23559 = _23542 * rsqrt(fast::max(_23545, 9.9999999392252902907785028219223e-09));
                    float _23577 = fast::clamp((dot(-_23559, _4784._m0[_23525].xyz) * _4776._m0[_23525].w) + _4784._m0[_23525].w, 0.0, 1.0);
                    float3 _16430 = (_4776._m0[_23525].xyz * ((((_23554 * _23554) * _23577) * _23577) / fast::max(_23545, 9.9999997473787516355514526367188e-05))) * _16310;
                    float _16434 = dot(_7627, _23559);
                    float3 _16465 = fast::normalize(_23559 + _7616);
                    float _16467 = fast::clamp(_16434, 0.0, 1.0);
                    float _16480 = fast::clamp(dot(_7627, _16465), 0.0, 1.0);
                    float _23616 = ((_16480 * _16480) * (-0.999975979328155517578125)) + 1.0;
                    _43111 += (float3((fast::max((dot(_42887, _23559) * 0.64999997615814208984375) + (_16434 * 0.3499999940395355224609375), 0.0) * _42896) + (fast::max((_16434 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42898)) * _16430);
                    _43074 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7616, _16465), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _23616) * _23616) * fast::max((_16467 * _23423) + (_16367 * sqrt(((_16467 * _16467) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _16467) * _16430);
                    _43070++;
                    continue;
                }
                _43110 = _43111;
                _43073 = _43074;
            }
            else
            {
                _43110 = _16363;
                _43073 = _16404;
            }
            float2 _43071;
            if (_19084)
            {
                _43071 = _3819.sample(_3821, (((float2(_16367, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _43071 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _16367)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _16512 = (float3(0.02500000037252902984619140625) * _43071.x) + float3(_43071.y);
            float3 _16520 = _43073 + ((_16512 * _43038) * mix(1.0, _16308, 0.699999988079071044921875));
            _44051 = _16520;
            _43389 = (((_42892 * _42055) * _43110) * (float3(1.0) - _16512)) + _16520;
        }
        else
        {
            float3 _42116;
            do
            {
                if ((_4991._m3.x <= 0.0) || (_4991._m3.y <= 0.0))
                {
                    _42116 = _41256;
                    break;
                }
                float3 _24226 = dfdx(in.m_4165);
                float3 _24228 = dfdy(in.m_4165);
                float _24235 = fast::max(length(_24226), length(_24228)) * _4991._m3.y;
                float _24238 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _24235);
                if (_24238 <= 0.0)
                {
                    _42116 = _41256;
                    break;
                }
                float3 _24246 = in.m_4165 * _4991._m3.y;
                float3 _24357 = floor(_24246);
                float3 _24360 = _24246 - _24357;
                float3 _24368 = (_24360 * _24360) * (float3(3.0) - (_24360 * 2.0));
                uint3 _24567 = uint3(int3(_24357));
                uint _24580 = (((_24567.x * 1597334677u) ^ (_24567.y * 3812015801u)) ^ (_24567.z * 2798796415u)) * 1597334677u;
                float _24587 = float((_24580 ^ (_24580 >> uint(16))) & 65535u);
                float _24588 = _24587 * 1.525902189314365386962890625e-05;
                uint3 _24595 = uint3(int3(_24357 + float3(1.0, 0.0, 0.0)));
                uint _24608 = (((_24595.x * 1597334677u) ^ (_24595.y * 3812015801u)) ^ (_24595.z * 2798796415u)) * 1597334677u;
                float _24616 = float((_24608 ^ (_24608 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24623 = uint3(int3(_24357 + float3(0.0, 1.0, 0.0)));
                uint _24636 = (((_24623.x * 1597334677u) ^ (_24623.y * 3812015801u)) ^ (_24623.z * 2798796415u)) * 1597334677u;
                float _24644 = float((_24636 ^ (_24636 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24651 = uint3(int3(_24357 + float3(1.0, 1.0, 0.0)));
                uint _24664 = (((_24651.x * 1597334677u) ^ (_24651.y * 3812015801u)) ^ (_24651.z * 2798796415u)) * 1597334677u;
                float _24672 = float((_24664 ^ (_24664 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24679 = uint3(int3(_24357 + float3(0.0, 0.0, 1.0)));
                uint _24692 = (((_24679.x * 1597334677u) ^ (_24679.y * 3812015801u)) ^ (_24679.z * 2798796415u)) * 1597334677u;
                float _24700 = float((_24692 ^ (_24692 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24707 = uint3(int3(_24357 + float3(1.0, 0.0, 1.0)));
                uint _24720 = (((_24707.x * 1597334677u) ^ (_24707.y * 3812015801u)) ^ (_24707.z * 2798796415u)) * 1597334677u;
                float _24728 = float((_24720 ^ (_24720 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24735 = uint3(int3(_24357 + float3(0.0, 1.0, 1.0)));
                uint _24748 = (((_24735.x * 1597334677u) ^ (_24735.y * 3812015801u)) ^ (_24735.z * 2798796415u)) * 1597334677u;
                float _24756 = float((_24748 ^ (_24748 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24763 = uint3(int3(_24357 + float3(1.0)));
                uint _24776 = (((_24763.x * 1597334677u) ^ (_24763.y * 3812015801u)) ^ (_24763.z * 2798796415u)) * 1597334677u;
                float _24400 = _24616 - _24588;
                float _24403 = _24644 - _24588;
                float _24406 = _24700 - _24588;
                float _24409 = _24588 - _24616;
                float _24413 = (_24409 - _24644) + _24672;
                float _24420 = ((_24588 - _24644) - _24700) + _24756;
                float _24427 = (_24409 - _24700) + _24728;
                float _24443 = (((((((_24587 * (-1.525902189314365386962890625e-05)) + _24616) + _24644) - _24672) + _24700) - _24728) - _24756) + (float((_24776 ^ (_24776 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24447 = _24368.x;
                float _24452 = _24368.y;
                float _24457 = _24368.z;
                float _24463 = _24413 * _24447;
                float _24471 = _24420 * _24452;
                float _24479 = _24427 * _24457;
                float _24490 = (_24443 * _24447) * _24452;
                float _24494 = ((((((_24588 + (_24400 * _24447)) + (_24403 * _24452)) + (_24406 * _24457)) + (_24463 * _24452)) + (_24471 * _24457)) + (_24479 * _24447)) + (_24490 * _24457);
                float _24251 = 1.0 - _24494;
                float3 _24263 = (_24246 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _24817 = floor(_24263);
                float3 _24820 = _24263 - _24817;
                float3 _24828 = (_24820 * _24820) * (float3(3.0) - (_24820 * 2.0));
                uint3 _25027 = uint3(int3(_24817));
                uint _25040 = (((_25027.x * 1597334677u) ^ (_25027.y * 3812015801u)) ^ (_25027.z * 2798796415u)) * 1597334677u;
                float _25047 = float((_25040 ^ (_25040 >> uint(16))) & 65535u);
                float _25048 = _25047 * 1.525902189314365386962890625e-05;
                uint3 _25055 = uint3(int3(_24817 + float3(1.0, 0.0, 0.0)));
                uint _25068 = (((_25055.x * 1597334677u) ^ (_25055.y * 3812015801u)) ^ (_25055.z * 2798796415u)) * 1597334677u;
                float _25076 = float((_25068 ^ (_25068 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25083 = uint3(int3(_24817 + float3(0.0, 1.0, 0.0)));
                uint _25096 = (((_25083.x * 1597334677u) ^ (_25083.y * 3812015801u)) ^ (_25083.z * 2798796415u)) * 1597334677u;
                float _25104 = float((_25096 ^ (_25096 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25111 = uint3(int3(_24817 + float3(1.0, 1.0, 0.0)));
                uint _25124 = (((_25111.x * 1597334677u) ^ (_25111.y * 3812015801u)) ^ (_25111.z * 2798796415u)) * 1597334677u;
                float _25132 = float((_25124 ^ (_25124 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25139 = uint3(int3(_24817 + float3(0.0, 0.0, 1.0)));
                uint _25152 = (((_25139.x * 1597334677u) ^ (_25139.y * 3812015801u)) ^ (_25139.z * 2798796415u)) * 1597334677u;
                float _25160 = float((_25152 ^ (_25152 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25167 = uint3(int3(_24817 + float3(1.0, 0.0, 1.0)));
                uint _25180 = (((_25167.x * 1597334677u) ^ (_25167.y * 3812015801u)) ^ (_25167.z * 2798796415u)) * 1597334677u;
                float _25188 = float((_25180 ^ (_25180 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25195 = uint3(int3(_24817 + float3(0.0, 1.0, 1.0)));
                uint _25208 = (((_25195.x * 1597334677u) ^ (_25195.y * 3812015801u)) ^ (_25195.z * 2798796415u)) * 1597334677u;
                float _25216 = float((_25208 ^ (_25208 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25223 = uint3(int3(_24817 + float3(1.0)));
                uint _25236 = (((_25223.x * 1597334677u) ^ (_25223.y * 3812015801u)) ^ (_25223.z * 2798796415u)) * 1597334677u;
                float _24869 = _25048 - _25076;
                float _24873 = (_24869 - _25104) + _25132;
                float _24880 = ((_25048 - _25104) - _25160) + _25216;
                float _24887 = (_24869 - _25160) + _25188;
                float _24903 = (((((((_25047 * (-1.525902189314365386962890625e-05)) + _25076) + _25104) - _25132) + _25160) - _25188) - _25216) + (float((_25236 ^ (_25236 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24907 = _24828.x;
                float _24912 = _24828.y;
                float _24917 = _24828.z;
                float3 _24280 = ((float4(_24494, ((_24360 * 6.0) * (float3(1.0) - _24360)) * float3(((_24400 + (_24413 * _24452)) + _24479) + ((_24443 * _24452) * _24457), ((_24403 + (_24420 * _24457)) + _24463) + ((_24443 * _24457) * _24447), ((_24406 + (_24427 * _24447)) + _24471) + _24490)).yzw * (((4.0 * _24251) * _24251) * _24251)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_44935, ((_24820 * 6.0) * (float3(1.0) - _24820)) * float3((((_25076 - _25048) + (_24873 * _24912)) + (_24887 * _24917)) + ((_24903 * _24912) * _24917), (((_25104 - _25048) + (_24880 * _24917)) + (_24873 * _24907)) + ((_24903 * _24917) * _24907), (((_25160 - _25048) + (_24887 * _24907)) + (_24880 * _24912)) + ((_24903 * _24907) * _24912))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _24235 * 2.900000095367431640625)))) * ((0.25 * _4991._m3.x) * _24238);
                float3 _24288 = dfdx(in.m_4749);
                float3 _24290 = dfdy(in.m_4749);
                float3 _24293 = cross(_24290, _41256);
                float _24299 = dot(_24288, _24293);
                float _24301 = abs(_24299);
                if (_24301 < 9.9999996826552253889678874634872e-21)
                {
                    _42116 = _41256;
                    break;
                }
                _42116 = fast::normalize((_41256 * _24301) - (((_24293 * dot(_24280, _24226)) + (cross(_41256, _24288) * dot(_24280, _24228))) * sign(_24299)));
                break;
            } while(false);
            float _23826 = fast::max(dot(_42116, _7616), 9.9999997473787516355514526367188e-05);
            float3 _23834 = mix(float3(0.0280000008642673492431640625), _42055, float3(_42115));
            float3 _23840 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4991._m0.w, float3(0.0), float3(1.0));
            bool _23843 = _4991._m0.w > 0.0;
            bool _23849;
            if (_23843)
            {
                _23849 = _4991._m1.x > 0.0;
            }
            else
            {
                _23849 = _23843;
            }
            bool _23856 = _23849 && (isunordered(_4991._m1.w, 0.5) || _4991._m1.w <= 0.5);
            float _42117;
            if (_23849)
            {
                _42117 = _4991._m1.y;
            }
            else
            {
                _42117 = 0.0;
            }
            bool _23866 = _42117 > 0.0;
            float _42118;
            if (_23856 || _23866)
            {
                _42118 = fast::clamp(length(fwidth(_7627)) / fast::max(length(fwidth(in.m_4749)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _42118 = 0.0;
            }
            float _23880 = fast::max(_42118, 2.0);
            spvUnsafeArray<float3, 2> _5243;
            spvUnsafeArray<float3, 2> _5250;
            spvUnsafeArray<float3, 2> _5256;
            spvUnsafeArray<float3, 2> _5263;
            if (_23856)
            {
                float3 _25257 = (_4991._m0.xyz * (_4991._m1.x * 0.5)) * _42118;
                for (int _42119 = 0; _42119 < 2; )
                {
                    float3 _25267 = _25257 * ((_42119 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _25270 = _25267 * 1.35562622547149658203125;
                    _5243[_42119] = cos(_25270);
                    _5250[_42119] = sin(_25270);
                    float3 _25280 = _25267 * 2.8569700717926025390625;
                    _5256[_42119] = cos(_25280);
                    _5263[_42119] = sin(_25280);
                    _42119++;
                    continue;
                }
            }
            float3 _42125;
            if (_23856)
            {
                _42125 = fast::normalize(mix(_42116, _7627, float3(_23840.x)));
            }
            else
            {
                _42125 = _42116;
            }
            float3 _42127;
            if (_23856)
            {
                _42127 = fast::normalize(mix(_42116, _7627, float3(_23840.y * 0.60000002384185791015625)));
            }
            else
            {
                _42127 = _42116;
            }
            float3 _42129;
            if (_23856)
            {
                _42129 = fast::normalize(mix(_42116, _7627, float3(_23840.z * 0.4000000059604644775390625)));
            }
            else
            {
                _42129 = _42116;
            }
            float _23933 = dot(_42127, _7609);
            float3 _23937 = float3(dot(_42125, _7609), _23933, dot(_42129, _7609));
            float3 _42132;
            if (_23856)
            {
                float3 _25302 = fast::clamp(_23937, float3(-1.0), float3(1.0));
                float3 _25309 = sqrt(fast::max(float3(1.0) - (_25302 * _25302), float3(0.0)));
                float3 _42131;
                _42131 = float3(0.0);
                for (int _42130 = 0; _42130 < 2; )
                {
                    _42131 += ((((fast::max(_25302, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_25302 * _5243[_42130]) - (_25309 * _5250[_42130]), float3(0.0)) + fast::max((_25302 * _5243[_42130]) + (_25309 * _5250[_42130]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_25302 * _5256[_42130]) - (_25309 * _5263[_42130]), float3(0.0)) + fast::max((_25302 * _5256[_42130]) + (_25309 * _5263[_42130]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_42130 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _42130++;
                    continue;
                }
                _42132 = mix(fast::max(_23937, float3(0.0)), _42131, _23840);
            }
            else
            {
                _42132 = float3(fast::max(_23933, 0.0));
            }
            float3 _23954 = (_42132 * _7671) * _42098;
            float3 _42139;
            do
            {
                float _25423 = fast::clamp(dot(_42116, _7609), 0.0, 1.0);
                if (_25423 <= 0.0)
                {
                    _42139 = float3(0.0);
                    break;
                }
                float _25431 = fast::clamp(dot(_42116, _7621), 0.0, 1.0);
                float _25442 = fast::clamp(_42114 * _4991._m2.x, 0.04500000178813934326171875, 1.0);
                float _25445 = _25442 * _25442;
                float _25505 = _25445 * _25445;
                float _25508 = _25431 * _25431;
                float _25512 = (_25508 * (_25505 - 1.0)) + 1.0;
                float _25530 = _23826 * _23826;
                float _25532 = 1.0 - _25505;
                float _25541 = _25423 * _25423;
                float _25453 = (_25505 / ((3.1415927410125732421875 * _25512) * _25512)) * (0.5 / fast::max((_25423 * sqrt((_25530 * _25532) + _25505)) + (_23826 * sqrt((_25541 * _25532) + _25505)), 9.9999997473787516355514526367188e-06));
                float _42138;
                if (_4991._m2.w > 0.5)
                {
                    float _25462 = fast::clamp(_42114 * _4991._m2.y, 0.04500000178813934326171875, 1.0);
                    float _25465 = _25462 * _25462;
                    float _25560 = _25465 * _25465;
                    float _25567 = (_25508 * (_25560 - 1.0)) + 1.0;
                    float _25587 = 1.0 - _25560;
                    _42138 = mix(_25453, (_25560 / ((3.1415927410125732421875 * _25567) * _25567)) * (0.5 / fast::max((_25423 * sqrt((_25530 * _25587) + _25560)) + (_23826 * sqrt((_25541 * _25587) + _25560)), 9.9999997473787516355514526367188e-06)), _4991._m2.z);
                }
                else
                {
                    _42138 = _25453;
                }
                _42139 = (_23834 + ((float3(1.0) - _23834) * powr(1.0 - fast::clamp(dot(_7616, _7621), 0.0, 1.0), 5.0))) * ((_42138 * 3.1415927410125732421875) * _25423);
                break;
            } while(false);
            float3 _23967 = (_42139 * _7671) * _42098;
            bool _23978;
            if (_23866)
            {
                _23978 = dot(_7627, _7609) < 0.100000001490116119384765625;
            }
            else
            {
                _23978 = _23866;
            }
            bool _23984;
            if (_23978)
            {
                _23984 = _487._m4.w > 0.0;
            }
            else
            {
                _23984 = _23978;
            }
            float3 _42439;
            if (_23984)
            {
                float3 _42220;
                if (_7632)
                {
                    float3 _42219;
                    do
                    {
                        int _25636 = int(_487._m21.x);
                        if ((_487._m5.w < 0.5) || (_25636 == 0))
                        {
                            float _25744 = (1200.0 / _23880) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _25751 = (-_25744) * _25744;
                            _42219 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25751 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25751 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25751 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25751 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25751 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25751 * 0.13495276868343353271484375));
                            break;
                        }
                        float _25655 = dot(_487._m20.xyz, in.m_4749) + _487._m20.w;
                        int _42144;
                        _42144 = 0;
                        for (;;)
                        {
                            bool _25661 = _42144 < (_25636 - 1);
                            bool _25669;
                            if (_25661)
                            {
                                _25669 = _25655 > _487._m16[_42144];
                            }
                            else
                            {
                                _25669 = _25661;
                            }
                            if (_25669)
                            {
                                _42144++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_25655 > _487._m16[_42144])
                        {
                            float _25789 = (1200.0 / _23880) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _25796 = (-_25789) * _25789;
                            _42219 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25796 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25796 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25796 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25796 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25796 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25796 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _25841;
                        float3 _25693 = in.m_4749 - (_7627 * fast::max(_487._m18[_42144] * 2.0, 0.0040000001899898052215576171875));
                        float _42163;
                        do
                        {
                            _25841 = _487._m14[_42144];
                            float4 _25847 = _25841 * float4(_25693 + (_7609 * 0.0199999995529651641845703125), 1.0);
                            float _25850 = _25847.x;
                            bool _25851 = _25850 < 0.0;
                            bool _25858;
                            if (!_25851)
                            {
                                _25858 = _25850 > 1.0;
                            }
                            else
                            {
                                _25858 = _25851;
                            }
                            bool _25865;
                            if (!_25858)
                            {
                                _25865 = _25847.y < 0.0;
                            }
                            else
                            {
                                _25865 = _25858;
                            }
                            bool _25872;
                            if (!_25865)
                            {
                                _25872 = _25847.y > 1.0;
                            }
                            else
                            {
                                _25872 = _25865;
                            }
                            if (_25872)
                            {
                                _42163 = 1.0;
                                break;
                            }
                            float _25909;
                            float2 _25885 = float2(float(_42144 & 1), float(_42144 >> 1)) * _487._m23.xy;
                            float _25888 = fast::min(_25847.z, 1.0);
                            float _42146;
                            do
                            {
                                _25909 = _487._m25.z;
                                if (_25909 <= 0.0)
                                {
                                    _42146 = _487._m22.z;
                                    break;
                                }
                                _42146 = fast::max(_487._m25.w * (length(float3(_25841[0].x, _25841[1].x, _25841[2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25959 = _25885 + (_25847.xy * _487._m23.xy);
                            float2 _25972 = _487._m22.xy * 0.5;
                            float4 _25985 = float4(_25885 + _25972, (_25885 + _487._m23.xy) - _25972);
                            float _42161;
                            do
                            {
                                int _26002 = int(_25909);
                                if (_26002 > 0)
                                {
                                    float2 _26036 = _487._m22.xy * _42146;
                                    float _26038 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26046 = 1.0 / float(_26002);
                                    float _42159;
                                    float _42160;
                                    float2 _42162;
                                    _42162 = float2(cos(_26038), sin(_26038));
                                    _42160 = 0.0;
                                    _42159 = 0.0;
                                    for (int _42158 = 0; _42158 < _26002; )
                                    {
                                        float _26057 = (float(_42158) + 0.5) * _26046;
                                        float2 _26061 = _42162 * sqrt(_26057);
                                        float _26064 = 1.0 - (0.5 * _26057);
                                        _42162 = float2((_42162.x * (-0.7373688220977783203125)) - (_42162.y * 0.675490319728851318359375), (_42162.x * 0.675490319728851318359375) + (_42162.y * (-0.7373688220977783203125)));
                                        _42160 += _26064;
                                        _42159 += (_26064 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_25959 + (_26061 * _26036), _25985.xy, _25985.zw), _25888).xy, _25888));
                                        _42158++;
                                        continue;
                                    }
                                    _42161 = _42159 / _42160;
                                    break;
                                }
                                float _42157;
                                do
                                {
                                    int _26150 = int(_487._m22.z);
                                    if (_26150 <= 0)
                                    {
                                        _42157 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_25959, _25985.xy, _25985.zw), _25888).xy, _25888);
                                        break;
                                    }
                                    float2 _26173 = (_25959 / _487._m22.xy) + float2(0.5);
                                    float2 _26174 = floor(_26173);
                                    float2 _26179 = _26173 - _26174;
                                    float2 _26182 = _26174 - float2(0.5);
                                    bool _26186 = _26150 == 1;
                                    spvUnsafeArray<float2, 3> _26134;
                                    spvUnsafeArray<float2, 3> _26135;
                                    if (_26186)
                                    {
                                        float2 _26189 = _26179 * 2.0;
                                        _26134[0] = float2(3.0) - _26189;
                                        _26134[1] = float2(1.0) + _26189;
                                        _26135[0] = ((float2(2.0) - _26179) / _26134[0]) - float2(1.0);
                                        _26135[1] = (_26179 / _26134[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _26216 = _26179 * 3.0;
                                        _26134[0] = float2(4.0) - _26216;
                                        _26134[1] = float2(7.0);
                                        _26134[2] = float2(1.0) + _26216;
                                        _26135[0] = ((float2(3.0) - (_26179 * 2.0)) / _26134[0]) - float2(2.0);
                                        _26135[1] = (float2(3.0) + _26179) / _26134[1];
                                        _26135[2] = (_26179 / _26134[2]) + float2(2.0);
                                    }
                                    int _44966 = _26186 ? 2 : 3;
                                    int _42147;
                                    float _42150;
                                    _42150 = 0.0;
                                    _42147 = 0;
                                    float _42156;
                                    for (; _42147 < _44966; _42150 = _42156, _42147++)
                                    {
                                        _42156 = _42150;
                                        for (int _42153 = 0; _42153 < _44966; )
                                        {
                                            _42156 += ((_26134[_42153].x * _26134[_42147].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_26182 + float2(_26135[_42153].x, _26135[_42147].y)), _25985.xy, _25985.zw), _25888).xy, _25888));
                                            _42153++;
                                            continue;
                                        }
                                    }
                                    _42157 = _42150 * (_26186 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42161 = _42157;
                                break;
                            } while(false);
                            _42163 = _42161;
                            break;
                        } while(false);
                        if (_42163 <= 0.0)
                        {
                            _42219 = float3(0.0);
                            break;
                        }
                        float3 _42165;
                        float3 _42166;
                        _42166 = float3(1.0);
                        _42165 = float3(0.0);
                        float3 _25727;
                        float3 _26354;
                        spvUnsafeArray<float2, 3> _26663;
                        spvUnsafeArray<float2, 3> _26664;
                        for (int _42164 = 0; _42164 < 4; _42166 = _26354, _42165 = _25727, _42164++)
                        {
                            float _26318 = (_5096[_42164] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _26325 = (-_26318) * _26318;
                            _26354 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26325 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26325 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26325 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26325 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26325 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26325 * 0.13495276868343353271484375));
                            float _42196;
                            do
                            {
                                float4 _26376 = _25841 * float4(_25693 + (_7609 * _5096[_42164]), 1.0);
                                float _26379 = _26376.x;
                                bool _26380 = _26379 < 0.0;
                                bool _26387;
                                if (!_26380)
                                {
                                    _26387 = _26379 > 1.0;
                                }
                                else
                                {
                                    _26387 = _26380;
                                }
                                bool _26394;
                                if (!_26387)
                                {
                                    _26394 = _26376.y < 0.0;
                                }
                                else
                                {
                                    _26394 = _26387;
                                }
                                bool _26401;
                                if (!_26394)
                                {
                                    _26401 = _26376.y > 1.0;
                                }
                                else
                                {
                                    _26401 = _26394;
                                }
                                if (_26401)
                                {
                                    _42196 = 1.0;
                                    break;
                                }
                                float _26438;
                                float2 _26414 = float2(float(_42144 & 1), float(_42144 >> 1)) * _487._m23.xy;
                                float _26417 = fast::min(_26376.z, 1.0);
                                float _42179;
                                do
                                {
                                    _26438 = _487._m25.z;
                                    if (_26438 <= 0.0)
                                    {
                                        _42179 = _487._m22.z;
                                        break;
                                    }
                                    _42179 = fast::max(_487._m25.w * (length(float3(_25841[0].x, _25841[1].x, _25841[2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _26488 = _26414 + (_26376.xy * _487._m23.xy);
                                float2 _26501 = _487._m22.xy * 0.5;
                                float4 _26514 = float4(_26414 + _26501, (_26414 + _487._m23.xy) - _26501);
                                float _42194;
                                do
                                {
                                    int _26531 = int(_26438);
                                    if (_26531 > 0)
                                    {
                                        float2 _26565 = _487._m22.xy * _42179;
                                        float _26567 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26575 = 1.0 / float(_26531);
                                        float _42192;
                                        float _42193;
                                        float2 _42195;
                                        _42195 = float2(cos(_26567), sin(_26567));
                                        _42193 = 0.0;
                                        _42192 = 0.0;
                                        for (int _42191 = 0; _42191 < _26531; )
                                        {
                                            float _26586 = (float(_42191) + 0.5) * _26575;
                                            float _26593 = 1.0 - (0.5 * _26586);
                                            float2 _26603 = fast::clamp(_26488 + ((_42195 * sqrt(_26586)) * _26565), _26514.xy, _26514.zw);
                                            _42195 = float2((_42195.x * (-0.7373688220977783203125)) - (_42195.y * 0.675490319728851318359375), (_42195.x * 0.675490319728851318359375) + (_42195.y * (-0.7373688220977783203125)));
                                            _42193 += _26593;
                                            _42192 += (_26593 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_26603, _26417).xy, _26417));
                                            _42191++;
                                            continue;
                                        }
                                        _42194 = _42192 / _42193;
                                        break;
                                    }
                                    float _42190;
                                    do
                                    {
                                        int _26679 = int(_487._m22.z);
                                        if (_26679 <= 0)
                                        {
                                            _42190 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_26488, _26514.xy, _26514.zw), _26417).xy, _26417);
                                            break;
                                        }
                                        float2 _26702 = (_26488 / _487._m22.xy) + float2(0.5);
                                        float2 _26703 = floor(_26702);
                                        float2 _26708 = _26702 - _26703;
                                        float2 _26711 = _26703 - float2(0.5);
                                        bool _26715 = _26679 == 1;
                                        if (_26715)
                                        {
                                            float2 _26718 = _26708 * 2.0;
                                            _26663[0] = float2(3.0) - _26718;
                                            _26663[1] = float2(1.0) + _26718;
                                            _26664[0] = ((float2(2.0) - _26708) / _26663[0]) - float2(1.0);
                                            _26664[1] = (_26708 / _26663[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26745 = _26708 * 3.0;
                                            _26663[0] = float2(4.0) - _26745;
                                            _26663[1] = float2(7.0);
                                            _26663[2] = float2(1.0) + _26745;
                                            _26664[0] = ((float2(3.0) - (_26708 * 2.0)) / _26663[0]) - float2(2.0);
                                            _26664[1] = (float2(3.0) + _26708) / _26663[1];
                                            _26664[2] = (_26708 / _26663[2]) + float2(2.0);
                                        }
                                        int _44968 = _26715 ? 2 : 3;
                                        int _42180;
                                        float _42183;
                                        _42183 = 0.0;
                                        _42180 = 0;
                                        float _42189;
                                        for (; _42180 < _44968; _42183 = _42189, _42180++)
                                        {
                                            _42189 = _42183;
                                            for (int _42186 = 0; _42186 < _44968; )
                                            {
                                                _42189 += ((_26663[_42186].x * _26663[_42180].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_26711 + float2(_26664[_42186].x, _26664[_42180].y)), _26514.xy, _26514.zw), _26417).xy, _26417));
                                                _42186++;
                                                continue;
                                            }
                                        }
                                        _42190 = _42183 * (_26715 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _42194 = _42190;
                                    break;
                                } while(false);
                                _42196 = _42194;
                                break;
                            } while(false);
                            _25727 = _42165 + ((_42166 - _26354) * _42196);
                        }
                        _42219 = _42165;
                        break;
                    } while(false);
                    _42220 = _42219;
                }
                else
                {
                    float _26847 = (1200.0 / _23880) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                    float _26854 = (-_26847) * _26847;
                    _42220 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26854 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26854 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26854 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26854 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26854 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26854 * 0.13495276868343353271484375));
                }
                float _24001 = dot(_7627, _7609);
                _42439 = _23954 + ((_42220 * _7671) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _24001) * fast::clamp(0.300000011920928955078125 - _24001, 0.0, 1.0)) * _42117) * 2.0));
            }
            else
            {
                _42439 = _23954;
            }
            float3 _42438;
            float3 _42473;
            if (_487._m13.w > 0.5)
            {
                float2 _26919 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
                uint _26947 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _26919.y) * _487._m13.x) + _26919.x);
                uint _26949 = _26947 >> uint(2);
                uint _26951 = _26947 & 3u;
                uint _26955 = _4876._m0[_26949][_26951] & 65535u;
                uint _26957 = _4876._m0[_26949][_26951] >> uint(16);
                float3 _42440;
                float3 _42504;
                _42504 = _23967;
                _42440 = _42439;
                float3 _24087;
                spvUnsafeArray<float2, 3> _27521;
                spvUnsafeArray<float2, 3> _27522;
                spvUnsafeArray<float2, 3> _27884;
                spvUnsafeArray<float2, 3> _27885;
                spvUnsafeArray<float2, 3> _28988;
                spvUnsafeArray<float2, 3> _28989;
                spvUnsafeArray<float2, 3> _29351;
                spvUnsafeArray<float2, 3> _29352;
                spvUnsafeArray<float2, 3> _30051;
                spvUnsafeArray<float2, 3> _30052;
                spvUnsafeArray<float2, 3> _30414;
                spvUnsafeArray<float2, 3> _30415;
                float3 _44605;
                for (uint _42252 = _26955; _42252 < (_26955 + _26957); _42504 = _24087, _42440 = _44605, _42252++)
                {
                    uint _26963 = _42252 / 3u;
                    uint _26976 = (_4897._m0[_26963 >> uint(2)][_26963 & 3u] >> ((_42252 - (_26963 * 3u)) * 10u)) & 1023u;
                    float3 _26993 = _4742._m0[_26976].xyz - in.m_4749;
                    float _26996 = dot(_26993, _26993);
                    float _27000 = _26996 * _4742._m0[_26976].w;
                    float _27005 = fast::clamp(1.0 - (_27000 * _27000), 0.0, 1.0);
                    float3 _27010 = _26993 * rsqrt(fast::max(_26996, 9.9999999392252902907785028219223e-09));
                    float _27028 = fast::clamp((dot(-_27010, _4784._m0[_26976].xyz) * _4776._m0[_26976].w) + _4784._m0[_26976].w, 0.0, 1.0);
                    float3 _27041 = _4776._m0[_26976].xyz * ((((_27005 * _27005) * _27028) * _27028) / fast::max(_26996, 9.9999997473787516355514526367188e-05));
                    float _42568;
                    if (_7632)
                    {
                        float _42567;
                        do
                        {
                            uint _27079 = uint(_487._m21.z);
                            if (_26976 < _27079)
                            {
                                float _27101 = _487._m26[_26976].z * fast::max((_487._m15[_26976] * float4(in.m_4749, 1.0)).w, 0.0);
                                float4 _27125 = _487._m15[_26976] * float4((in.m_4749 + (_7627 * (_27101 * _487._m25.x))) + (_27010 * (_27101 * _487._m25.y)), 1.0);
                                float _27127 = _27125.w;
                                if (_27127 <= 0.0)
                                {
                                    _42567 = 1.0;
                                    break;
                                }
                                float3 _27136 = _27125.xyz / float3(_27127);
                                float _27138 = _27136.x;
                                bool _27139 = _27138 < 0.0;
                                bool _27146;
                                if (!_27139)
                                {
                                    _27146 = _27138 > 1.0;
                                }
                                else
                                {
                                    _27146 = _27139;
                                }
                                bool _27153;
                                if (!_27146)
                                {
                                    _27153 = _27136.y < 0.0;
                                }
                                else
                                {
                                    _27153 = _27146;
                                }
                                bool _27160;
                                if (!_27153)
                                {
                                    _27160 = _27136.y > 1.0;
                                }
                                else
                                {
                                    _27160 = _27153;
                                }
                                bool _27167;
                                if (!_27160)
                                {
                                    _27167 = _27136.z > 1.0;
                                }
                                else
                                {
                                    _27167 = _27160;
                                }
                                if (_27167)
                                {
                                    _42567 = 1.0;
                                    break;
                                }
                                float _27173 = _27136.z;
                                float2 _27346 = _487._m26[_26976].xy + (_27136.xy * _487._m23.zw);
                                float2 _27359 = _487._m22.xy * 0.5;
                                float4 _27372 = float4(_487._m26[_26976].xy + _27359, (_487._m26[_26976].xy + _487._m23.zw) - _27359);
                                float _42565;
                                do
                                {
                                    int _27389 = int(_487._m25.z);
                                    if (_27389 > 0)
                                    {
                                        float2 _27423 = _487._m22.xy * _487._m25.w;
                                        float _27425 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _27433 = 1.0 / float(_27389);
                                        float _42563;
                                        float _42564;
                                        float2 _42566;
                                        _42566 = float2(cos(_27425), sin(_27425));
                                        _42564 = 0.0;
                                        _42563 = 0.0;
                                        for (int _42562 = 0; _42562 < _27389; )
                                        {
                                            float _27444 = (float(_42562) + 0.5) * _27433;
                                            float2 _27448 = _42566 * sqrt(_27444);
                                            float _27451 = 1.0 - (0.5 * _27444);
                                            _42566 = float2((_42566.x * (-0.7373688220977783203125)) - (_42566.y * 0.675490319728851318359375), (_42566.x * 0.675490319728851318359375) + (_42566.y * (-0.7373688220977783203125)));
                                            _42564 += _27451;
                                            _42563 += (_27451 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27346 + (_27448 * _27423), _27372.xy, _27372.zw), _27173).xy, _27173));
                                            _42562++;
                                            continue;
                                        }
                                        _42565 = _42563 / _42564;
                                        break;
                                    }
                                    float _42561;
                                    do
                                    {
                                        int _27537 = int(_487._m22.z);
                                        if (_27537 <= 0)
                                        {
                                            float2 _27547 = fast::clamp(_27346, _27372.xy, _27372.zw);
                                            _42561 = spvDepthCast(_507).sample_compare(_507Smplr, float3(_27547, _27173).xy, _27173);
                                            break;
                                        }
                                        float2 _27560 = (_27346 / _487._m22.xy) + float2(0.5);
                                        float2 _27561 = floor(_27560);
                                        float2 _27566 = _27560 - _27561;
                                        float2 _27569 = _27561 - float2(0.5);
                                        bool _27573 = _27537 == 1;
                                        if (_27573)
                                        {
                                            float2 _27576 = _27566 * 2.0;
                                            _27521[0] = float2(3.0) - _27576;
                                            _27521[1] = float2(1.0) + _27576;
                                            _27522[0] = ((float2(2.0) - _27566) / _27521[0]) - float2(1.0);
                                            _27522[1] = (_27566 / _27521[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _27603 = _27566 * 3.0;
                                            _27521[0] = float2(4.0) - _27603;
                                            _27521[1] = float2(7.0);
                                            _27521[2] = float2(1.0) + _27603;
                                            _27522[0] = ((float2(3.0) - (_27566 * 2.0)) / _27521[0]) - float2(2.0);
                                            _27522[1] = (float2(3.0) + _27566) / _27521[1];
                                            _27522[2] = (_27566 / _27521[2]) + float2(2.0);
                                        }
                                        int _44970 = _27573 ? 2 : 3;
                                        int _42551;
                                        float _42554;
                                        _42554 = 0.0;
                                        _42551 = 0;
                                        float _42560;
                                        for (; _42551 < _44970; _42554 = _42560, _42551++)
                                        {
                                            _42560 = _42554;
                                            for (int _42557 = 0; _42557 < _44970; )
                                            {
                                                _42560 += ((_27521[_42557].x * _27521[_42551].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_27569 + float2(_27522[_42557].x, _27522[_42551].y)), _27372.xy, _27372.zw), _27173).xy, _27173));
                                                _42557++;
                                                continue;
                                            }
                                        }
                                        _42561 = _42554 * (_27573 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _42565 = _42561;
                                    break;
                                } while(false);
                                _42567 = _42565;
                                break;
                            }
                            uint _27185 = _26976 - _27079;
                            if (_27185 >= uint(_487._m21.w))
                            {
                                _42567 = 1.0;
                                break;
                            }
                            float _27206 = _487._m27[_27185].w * length(in.m_4749 - _487._m27[_27185].xyz);
                            float3 _27224 = ((in.m_4749 + (_7627 * (_27206 * _487._m25.x))) + (_27010 * (_27206 * _487._m25.y))) - _487._m27[_27185].xyz;
                            float3 _27226 = abs(_27224);
                            float _27228 = _27226.x;
                            float _27230 = _27226.y;
                            bool _27231 = _27228 >= _27230;
                            bool _27239;
                            if (_27231)
                            {
                                _27239 = _27228 >= _27226.z;
                            }
                            else
                            {
                                _27239 = _27231;
                            }
                            float _42531;
                            int _42533;
                            if (_27239)
                            {
                                _42533 = (_27224.x > 0.0) ? 0 : 1;
                                _42531 = _27228;
                            }
                            else
                            {
                                float _27251 = _27226.z;
                                bool _27252 = _27230 >= _27251;
                                int _42534;
                                if (_27252)
                                {
                                    _42534 = (_27224.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _42534 = (_27224.z > 0.0) ? 4 : 5;
                                }
                                _42533 = _42534;
                                _42531 = _27252 ? _27230 : _27251;
                            }
                            if (_42531 <= 0.0)
                            {
                                _42567 = 1.0;
                                break;
                            }
                            float2 _27289 = float2(dot(_27224, _1478[_42533]), dot(_27224, _1487[_42533])) / float2(_42531 * _487._m24.z);
                            float _27296 = _487._m28[_27185].z + (_487._m28[_27185].w / _42531);
                            if (_27296 > 1.0)
                            {
                                _42567 = 1.0;
                                break;
                            }
                            float2 _27314 = _487._m28[_27185].xy + (float2(float(spvSMod(_42533, 3)), float(_42533 / 3)) * _487._m24.xy);
                            float2 _27709 = _27314 + (float2(0.5 + (0.5 * _27289.x), 0.5 - (0.5 * _27289.y)) * _487._m24.xy);
                            float2 _27722 = _487._m22.xy * 0.5;
                            float4 _27735 = float4(_27314 + _27722, (_27314 + _487._m24.xy) - _27722);
                            float _42549;
                            do
                            {
                                int _27752 = int(_487._m25.z);
                                if (_27752 > 0)
                                {
                                    float2 _27786 = _487._m22.xy * _487._m25.w;
                                    float _27788 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _27796 = 1.0 / float(_27752);
                                    float _42547;
                                    float _42548;
                                    float2 _42550;
                                    _42550 = float2(cos(_27788), sin(_27788));
                                    _42548 = 0.0;
                                    _42547 = 0.0;
                                    for (int _42546 = 0; _42546 < _27752; )
                                    {
                                        float _27807 = (float(_42546) + 0.5) * _27796;
                                        float2 _27811 = _42550 * sqrt(_27807);
                                        float _27814 = 1.0 - (0.5 * _27807);
                                        _42550 = float2((_42550.x * (-0.7373688220977783203125)) - (_42550.y * 0.675490319728851318359375), (_42550.x * 0.675490319728851318359375) + (_42550.y * (-0.7373688220977783203125)));
                                        _42548 += _27814;
                                        _42547 += (_27814 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27709 + (_27811 * _27786), _27735.xy, _27735.zw), _27296).xy, _27296));
                                        _42546++;
                                        continue;
                                    }
                                    _42549 = _42547 / _42548;
                                    break;
                                }
                                float _42545;
                                do
                                {
                                    int _27900 = int(_487._m22.z);
                                    if (_27900 <= 0)
                                    {
                                        _42545 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27709, _27735.xy, _27735.zw), _27296).xy, _27296);
                                        break;
                                    }
                                    float2 _27923 = (_27709 / _487._m22.xy) + float2(0.5);
                                    float2 _27924 = floor(_27923);
                                    float2 _27929 = _27923 - _27924;
                                    float2 _27932 = _27924 - float2(0.5);
                                    bool _27936 = _27900 == 1;
                                    if (_27936)
                                    {
                                        float2 _27939 = _27929 * 2.0;
                                        _27884[0] = float2(3.0) - _27939;
                                        _27884[1] = float2(1.0) + _27939;
                                        _27885[0] = ((float2(2.0) - _27929) / _27884[0]) - float2(1.0);
                                        _27885[1] = (_27929 / _27884[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27966 = _27929 * 3.0;
                                        _27884[0] = float2(4.0) - _27966;
                                        _27884[1] = float2(7.0);
                                        _27884[2] = float2(1.0) + _27966;
                                        _27885[0] = ((float2(3.0) - (_27929 * 2.0)) / _27884[0]) - float2(2.0);
                                        _27885[1] = (float2(3.0) + _27929) / _27884[1];
                                        _27885[2] = (_27929 / _27884[2]) + float2(2.0);
                                    }
                                    int _44973 = _27936 ? 2 : 3;
                                    int _42535;
                                    float _42538;
                                    _42538 = 0.0;
                                    _42535 = 0;
                                    float _42544;
                                    for (; _42535 < _44973; _42538 = _42544, _42535++)
                                    {
                                        _42544 = _42538;
                                        for (int _42541 = 0; _42541 < _44973; )
                                        {
                                            _42544 += ((_27884[_42541].x * _27884[_42535].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_27932 + float2(_27885[_42541].x, _27885[_42535].y)), _27735.xy, _27735.zw), _27296).xy, _27296));
                                            _42541++;
                                            continue;
                                        }
                                    }
                                    _42545 = _42538 * (_27936 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42549 = _42545;
                                break;
                            } while(false);
                            _42567 = _42549;
                            break;
                        } while(false);
                        _42568 = _42567;
                    }
                    else
                    {
                        _42568 = 1.0;
                    }
                    float _24051 = dot(_42127, _27010);
                    float3 _24055 = float3(dot(_42125, _27010), _24051, dot(_42129, _27010));
                    float3 _42571;
                    if (_23856)
                    {
                        float3 _28070 = fast::clamp(_24055, float3(-1.0), float3(1.0));
                        float3 _28077 = sqrt(fast::max(float3(1.0) - (_28070 * _28070), float3(0.0)));
                        float3 _42570;
                        _42570 = float3(0.0);
                        for (int _42569 = 0; _42569 < 2; )
                        {
                            _42570 += ((((fast::max(_28070, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_28070 * _5243[_42569]) - (_28077 * _5250[_42569]), float3(0.0)) + fast::max((_28070 * _5243[_42569]) + (_28077 * _5250[_42569]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_28070 * _5256[_42569]) - (_28077 * _5263[_42569]), float3(0.0)) + fast::max((_28070 * _5256[_42569]) + (_28077 * _5263[_42569]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_42569 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _42569++;
                            continue;
                        }
                        _42571 = mix(fast::max(_24055, float3(0.0)), _42570, _23840);
                    }
                    else
                    {
                        _42571 = float3(fast::max(_24051, 0.0));
                    }
                    float3 _24074 = _42440 + ((_42571 * _27041) * _42568);
                    float3 _42619;
                    do
                    {
                        float3 _28187 = fast::normalize(_27010 + _7616);
                        float _28191 = fast::clamp(dot(_42116, _27010), 0.0, 1.0);
                        if (_28191 <= 0.0)
                        {
                            _42619 = float3(0.0);
                            break;
                        }
                        float _28199 = fast::clamp(dot(_42116, _28187), 0.0, 1.0);
                        float _28210 = fast::clamp(_42114 * _4991._m2.x, 0.04500000178813934326171875, 1.0);
                        float _28213 = _28210 * _28210;
                        float _28273 = _28213 * _28213;
                        float _28276 = _28199 * _28199;
                        float _28280 = (_28276 * (_28273 - 1.0)) + 1.0;
                        float _28298 = _23826 * _23826;
                        float _28300 = 1.0 - _28273;
                        float _28309 = _28191 * _28191;
                        float _28221 = (_28273 / ((3.1415927410125732421875 * _28280) * _28280)) * (0.5 / fast::max((_28191 * sqrt((_28298 * _28300) + _28273)) + (_23826 * sqrt((_28309 * _28300) + _28273)), 9.9999997473787516355514526367188e-06));
                        float _42618;
                        if (_4991._m2.w > 0.5)
                        {
                            float _28230 = fast::clamp(_42114 * _4991._m2.y, 0.04500000178813934326171875, 1.0);
                            float _28233 = _28230 * _28230;
                            float _28328 = _28233 * _28233;
                            float _28335 = (_28276 * (_28328 - 1.0)) + 1.0;
                            float _28355 = 1.0 - _28328;
                            _42618 = mix(_28221, (_28328 / ((3.1415927410125732421875 * _28335) * _28335)) * (0.5 / fast::max((_28191 * sqrt((_28298 * _28355) + _28328)) + (_23826 * sqrt((_28309 * _28355) + _28328)), 9.9999997473787516355514526367188e-06)), _4991._m2.z);
                        }
                        else
                        {
                            _42618 = _28221;
                        }
                        _42619 = (_23834 + ((float3(1.0) - _23834) * powr(1.0 - fast::clamp(dot(_7616, _28187), 0.0, 1.0), 5.0))) * ((_42618 * 3.1415927410125732421875) * _28191);
                        break;
                    } while(false);
                    _24087 = _42504 + ((_42619 * _27041) * _42568);
                    bool _24096;
                    if (_23866)
                    {
                        _24096 = dot(_7627, _27010) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _24096 = _23866;
                    }
                    if (_24096)
                    {
                        float3 _42763;
                        if (_7632)
                        {
                            float3 _42762;
                            do
                            {
                                if (_26976 >= uint(_487._m21.z + _487._m21.w))
                                {
                                    float _28472 = (1200.0 / _23880) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                                    float _28479 = (-_28472) * _28472;
                                    _42762 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28479 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28479 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28479 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28479 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28479 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28479 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _28546;
                                bool _28549;
                                float3 _28417 = in.m_4749 - (_7627 * 0.0040000001899898052215576171875);
                                float3 _28421 = _28417 + (_27010 * 0.0199999995529651641845703125);
                                float _42681;
                                do
                                {
                                    _28546 = uint(_487._m21.z);
                                    _28549 = _26976 < _28546;
                                    if (_28549)
                                    {
                                        float _28568 = _487._m26[_26976].z * fast::max((_487._m15[_26976] * float4(_28421, 1.0)).w, 0.0);
                                        float4 _28592 = _487._m15[_26976] * float4((_28421 + (_7627 * (_28568 * _487._m25.x))) + (_27010 * (_28568 * _487._m25.y)), 1.0);
                                        float _28594 = _28592.w;
                                        if (_28594 <= 0.0)
                                        {
                                            _42681 = 1.0;
                                            break;
                                        }
                                        float3 _28603 = _28592.xyz / float3(_28594);
                                        float _28605 = _28603.x;
                                        bool _28606 = _28605 < 0.0;
                                        bool _28613;
                                        if (!_28606)
                                        {
                                            _28613 = _28605 > 1.0;
                                        }
                                        else
                                        {
                                            _28613 = _28606;
                                        }
                                        bool _28620;
                                        if (!_28613)
                                        {
                                            _28620 = _28603.y < 0.0;
                                        }
                                        else
                                        {
                                            _28620 = _28613;
                                        }
                                        bool _28627;
                                        if (!_28620)
                                        {
                                            _28627 = _28603.y > 1.0;
                                        }
                                        else
                                        {
                                            _28627 = _28620;
                                        }
                                        bool _28634;
                                        if (!_28627)
                                        {
                                            _28634 = _28603.z > 1.0;
                                        }
                                        else
                                        {
                                            _28634 = _28627;
                                        }
                                        if (_28634)
                                        {
                                            _42681 = 1.0;
                                            break;
                                        }
                                        float _28640 = _28603.z;
                                        float2 _28813 = _487._m26[_26976].xy + (_28603.xy * _487._m23.zw);
                                        float2 _28826 = _487._m22.xy * 0.5;
                                        float4 _28839 = float4(_487._m26[_26976].xy + _28826, (_487._m26[_26976].xy + _487._m23.zw) - _28826);
                                        float _42679;
                                        do
                                        {
                                            int _28856 = int(_487._m25.z);
                                            if (_28856 > 0)
                                            {
                                                float2 _28890 = _487._m22.xy * _487._m25.w;
                                                float _28892 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28900 = 1.0 / float(_28856);
                                                float _42677;
                                                float _42678;
                                                float2 _42680;
                                                _42680 = float2(cos(_28892), sin(_28892));
                                                _42678 = 0.0;
                                                _42677 = 0.0;
                                                for (int _42676 = 0; _42676 < _28856; )
                                                {
                                                    float _28911 = (float(_42676) + 0.5) * _28900;
                                                    float2 _28915 = _42680 * sqrt(_28911);
                                                    float _28918 = 1.0 - (0.5 * _28911);
                                                    _42680 = float2((_42680.x * (-0.7373688220977783203125)) - (_42680.y * 0.675490319728851318359375), (_42680.x * 0.675490319728851318359375) + (_42680.y * (-0.7373688220977783203125)));
                                                    _42678 += _28918;
                                                    _42677 += (_28918 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_28813 + (_28915 * _28890), _28839.xy, _28839.zw), _28640).xy, _28640));
                                                    _42676++;
                                                    continue;
                                                }
                                                _42679 = _42677 / _42678;
                                                break;
                                            }
                                            float _42675;
                                            do
                                            {
                                                int _29004 = int(_487._m22.z);
                                                if (_29004 <= 0)
                                                {
                                                    _42675 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_28813, _28839.xy, _28839.zw), _28640).xy, _28640);
                                                    break;
                                                }
                                                float2 _29027 = (_28813 / _487._m22.xy) + float2(0.5);
                                                float2 _29028 = floor(_29027);
                                                float2 _29033 = _29027 - _29028;
                                                float2 _29036 = _29028 - float2(0.5);
                                                bool _29040 = _29004 == 1;
                                                if (_29040)
                                                {
                                                    float2 _29043 = _29033 * 2.0;
                                                    _28988[0] = float2(3.0) - _29043;
                                                    _28988[1] = float2(1.0) + _29043;
                                                    _28989[0] = ((float2(2.0) - _29033) / _28988[0]) - float2(1.0);
                                                    _28989[1] = (_29033 / _28988[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29070 = _29033 * 3.0;
                                                    _28988[0] = float2(4.0) - _29070;
                                                    _28988[1] = float2(7.0);
                                                    _28988[2] = float2(1.0) + _29070;
                                                    _28989[0] = ((float2(3.0) - (_29033 * 2.0)) / _28988[0]) - float2(2.0);
                                                    _28989[1] = (float2(3.0) + _29033) / _28988[1];
                                                    _28989[2] = (_29033 / _28988[2]) + float2(2.0);
                                                }
                                                int _44975 = _29040 ? 2 : 3;
                                                int _42665;
                                                float _42668;
                                                _42668 = 0.0;
                                                _42665 = 0;
                                                float _42674;
                                                for (; _42665 < _44975; _42668 = _42674, _42665++)
                                                {
                                                    _42674 = _42668;
                                                    for (int _42671 = 0; _42671 < _44975; )
                                                    {
                                                        _42674 += ((_28988[_42671].x * _28988[_42665].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_29036 + float2(_28989[_42671].x, _28989[_42665].y)), _28839.xy, _28839.zw), _28640).xy, _28640));
                                                        _42671++;
                                                        continue;
                                                    }
                                                }
                                                _42675 = _42668 * (_29040 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _42679 = _42675;
                                            break;
                                        } while(false);
                                        _42681 = _42679;
                                        break;
                                    }
                                    uint _28652 = _26976 - _28546;
                                    if (_28652 >= uint(_487._m21.w))
                                    {
                                        _42681 = 1.0;
                                        break;
                                    }
                                    float _28673 = _487._m27[_28652].w * length(_28421 - _487._m27[_28652].xyz);
                                    float3 _28691 = ((_28421 + (_7627 * (_28673 * _487._m25.x))) + (_27010 * (_28673 * _487._m25.y))) - _487._m27[_28652].xyz;
                                    float3 _28693 = abs(_28691);
                                    float _28695 = _28693.x;
                                    float _28697 = _28693.y;
                                    bool _28698 = _28695 >= _28697;
                                    bool _28706;
                                    if (_28698)
                                    {
                                        _28706 = _28695 >= _28693.z;
                                    }
                                    else
                                    {
                                        _28706 = _28698;
                                    }
                                    float _42645;
                                    int _42647;
                                    if (_28706)
                                    {
                                        _42647 = (_28691.x > 0.0) ? 0 : 1;
                                        _42645 = _28695;
                                    }
                                    else
                                    {
                                        float _28718 = _28693.z;
                                        bool _28719 = _28697 >= _28718;
                                        int _42648;
                                        if (_28719)
                                        {
                                            _42648 = (_28691.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _42648 = (_28691.z > 0.0) ? 4 : 5;
                                        }
                                        _42647 = _42648;
                                        _42645 = _28719 ? _28697 : _28718;
                                    }
                                    if (_42645 <= 0.0)
                                    {
                                        _42681 = 1.0;
                                        break;
                                    }
                                    float2 _28756 = float2(dot(_28691, _1478[_42647]), dot(_28691, _1487[_42647])) / float2(_42645 * _487._m24.z);
                                    float _28763 = _487._m28[_28652].z + (_487._m28[_28652].w / _42645);
                                    if (_28763 > 1.0)
                                    {
                                        _42681 = 1.0;
                                        break;
                                    }
                                    float2 _28781 = _487._m28[_28652].xy + (float2(float(spvSMod(_42647, 3)), float(_42647 / 3)) * _487._m24.xy);
                                    float2 _29176 = _28781 + (float2(0.5 + (0.5 * _28756.x), 0.5 - (0.5 * _28756.y)) * _487._m24.xy);
                                    float2 _29189 = _487._m22.xy * 0.5;
                                    float4 _29202 = float4(_28781 + _29189, (_28781 + _487._m24.xy) - _29189);
                                    float _42663;
                                    do
                                    {
                                        int _29219 = int(_487._m25.z);
                                        if (_29219 > 0)
                                        {
                                            float2 _29253 = _487._m22.xy * _487._m25.w;
                                            float _29255 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _29263 = 1.0 / float(_29219);
                                            float _42661;
                                            float _42662;
                                            float2 _42664;
                                            _42664 = float2(cos(_29255), sin(_29255));
                                            _42662 = 0.0;
                                            _42661 = 0.0;
                                            for (int _42660 = 0; _42660 < _29219; )
                                            {
                                                float _29274 = (float(_42660) + 0.5) * _29263;
                                                float2 _29278 = _42664 * sqrt(_29274);
                                                float _29281 = 1.0 - (0.5 * _29274);
                                                _42664 = float2((_42664.x * (-0.7373688220977783203125)) - (_42664.y * 0.675490319728851318359375), (_42664.x * 0.675490319728851318359375) + (_42664.y * (-0.7373688220977783203125)));
                                                _42662 += _29281;
                                                _42661 += (_29281 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29176 + (_29278 * _29253), _29202.xy, _29202.zw), _28763).xy, _28763));
                                                _42660++;
                                                continue;
                                            }
                                            _42663 = _42661 / _42662;
                                            break;
                                        }
                                        float _42659;
                                        do
                                        {
                                            int _29367 = int(_487._m22.z);
                                            if (_29367 <= 0)
                                            {
                                                _42659 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29176, _29202.xy, _29202.zw), _28763).xy, _28763);
                                                break;
                                            }
                                            float2 _29390 = (_29176 / _487._m22.xy) + float2(0.5);
                                            float2 _29391 = floor(_29390);
                                            float2 _29396 = _29390 - _29391;
                                            float2 _29399 = _29391 - float2(0.5);
                                            bool _29403 = _29367 == 1;
                                            if (_29403)
                                            {
                                                float2 _29406 = _29396 * 2.0;
                                                _29351[0] = float2(3.0) - _29406;
                                                _29351[1] = float2(1.0) + _29406;
                                                _29352[0] = ((float2(2.0) - _29396) / _29351[0]) - float2(1.0);
                                                _29352[1] = (_29396 / _29351[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _29433 = _29396 * 3.0;
                                                _29351[0] = float2(4.0) - _29433;
                                                _29351[1] = float2(7.0);
                                                _29351[2] = float2(1.0) + _29433;
                                                _29352[0] = ((float2(3.0) - (_29396 * 2.0)) / _29351[0]) - float2(2.0);
                                                _29352[1] = (float2(3.0) + _29396) / _29351[1];
                                                _29352[2] = (_29396 / _29351[2]) + float2(2.0);
                                            }
                                            int _44978 = _29403 ? 2 : 3;
                                            int _42649;
                                            float _42652;
                                            _42652 = 0.0;
                                            _42649 = 0;
                                            float _42658;
                                            for (; _42649 < _44978; _42652 = _42658, _42649++)
                                            {
                                                _42658 = _42652;
                                                for (int _42655 = 0; _42655 < _44978; )
                                                {
                                                    _42658 += ((_29351[_42655].x * _29351[_42649].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_29399 + float2(_29352[_42655].x, _29352[_42649].y)), _29202.xy, _29202.zw), _28763).xy, _28763));
                                                    _42655++;
                                                    continue;
                                                }
                                            }
                                            _42659 = _42652 * (_29403 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _42663 = _42659;
                                        break;
                                    } while(false);
                                    _42681 = _42663;
                                    break;
                                } while(false);
                                if (_42681 <= 0.0)
                                {
                                    _42762 = float3(0.0);
                                    break;
                                }
                                float3 _42683;
                                float3 _42684;
                                _42684 = float3(1.0);
                                _42683 = float3(0.0);
                                float3 _28455;
                                float3 _29571;
                                for (int _42682 = 0; _42682 < 4; _42684 = _29571, _42683 = _28455, _42682++)
                                {
                                    float _29535 = (_5096[_42682] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                                    float _29542 = (-_29535) * _29535;
                                    _29571 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29542 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29542 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29542 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29542 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29542 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29542 * 0.13495276868343353271484375));
                                    float3 _28448 = _28417 + (_27010 * _5096[_42682]);
                                    float _42721;
                                    do
                                    {
                                        if (_28549)
                                        {
                                            float _29631 = _487._m26[_26976].z * fast::max((_487._m15[_26976] * float4(_28448, 1.0)).w, 0.0);
                                            float4 _29655 = _487._m15[_26976] * float4((_28448 + (_7627 * (_29631 * _487._m25.x))) + (_27010 * (_29631 * _487._m25.y)), 1.0);
                                            float _29657 = _29655.w;
                                            if (_29657 <= 0.0)
                                            {
                                                _42721 = 1.0;
                                                break;
                                            }
                                            float3 _29666 = _29655.xyz / float3(_29657);
                                            float _29668 = _29666.x;
                                            bool _29669 = _29668 < 0.0;
                                            bool _29676;
                                            if (!_29669)
                                            {
                                                _29676 = _29668 > 1.0;
                                            }
                                            else
                                            {
                                                _29676 = _29669;
                                            }
                                            bool _29683;
                                            if (!_29676)
                                            {
                                                _29683 = _29666.y < 0.0;
                                            }
                                            else
                                            {
                                                _29683 = _29676;
                                            }
                                            bool _29690;
                                            if (!_29683)
                                            {
                                                _29690 = _29666.y > 1.0;
                                            }
                                            else
                                            {
                                                _29690 = _29683;
                                            }
                                            bool _29697;
                                            if (!_29690)
                                            {
                                                _29697 = _29666.z > 1.0;
                                            }
                                            else
                                            {
                                                _29697 = _29690;
                                            }
                                            if (_29697)
                                            {
                                                _42721 = 1.0;
                                                break;
                                            }
                                            float _29703 = _29666.z;
                                            float2 _29876 = _487._m26[_26976].xy + (_29666.xy * _487._m23.zw);
                                            float2 _29889 = _487._m22.xy * 0.5;
                                            float4 _29902 = float4(_487._m26[_26976].xy + _29889, (_487._m26[_26976].xy + _487._m23.zw) - _29889);
                                            float _42719;
                                            do
                                            {
                                                int _29919 = int(_487._m25.z);
                                                if (_29919 > 0)
                                                {
                                                    float2 _29953 = _487._m22.xy * _487._m25.w;
                                                    float _29955 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29963 = 1.0 / float(_29919);
                                                    float _42717;
                                                    float _42718;
                                                    float2 _42720;
                                                    _42720 = float2(cos(_29955), sin(_29955));
                                                    _42718 = 0.0;
                                                    _42717 = 0.0;
                                                    for (int _42716 = 0; _42716 < _29919; )
                                                    {
                                                        float _29974 = (float(_42716) + 0.5) * _29963;
                                                        float2 _29978 = _42720 * sqrt(_29974);
                                                        float _29981 = 1.0 - (0.5 * _29974);
                                                        _42720 = float2((_42720.x * (-0.7373688220977783203125)) - (_42720.y * 0.675490319728851318359375), (_42720.x * 0.675490319728851318359375) + (_42720.y * (-0.7373688220977783203125)));
                                                        _42718 += _29981;
                                                        _42717 += (_29981 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29876 + (_29978 * _29953), _29902.xy, _29902.zw), _29703).xy, _29703));
                                                        _42716++;
                                                        continue;
                                                    }
                                                    _42719 = _42717 / _42718;
                                                    break;
                                                }
                                                float _42715;
                                                do
                                                {
                                                    int _30067 = int(_487._m22.z);
                                                    if (_30067 <= 0)
                                                    {
                                                        _42715 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29876, _29902.xy, _29902.zw), _29703).xy, _29703);
                                                        break;
                                                    }
                                                    float2 _30090 = (_29876 / _487._m22.xy) + float2(0.5);
                                                    float2 _30091 = floor(_30090);
                                                    float2 _30096 = _30090 - _30091;
                                                    float2 _30099 = _30091 - float2(0.5);
                                                    bool _30103 = _30067 == 1;
                                                    if (_30103)
                                                    {
                                                        float2 _30106 = _30096 * 2.0;
                                                        _30051[0] = float2(3.0) - _30106;
                                                        _30051[1] = float2(1.0) + _30106;
                                                        _30052[0] = ((float2(2.0) - _30096) / _30051[0]) - float2(1.0);
                                                        _30052[1] = (_30096 / _30051[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _30133 = _30096 * 3.0;
                                                        _30051[0] = float2(4.0) - _30133;
                                                        _30051[1] = float2(7.0);
                                                        _30051[2] = float2(1.0) + _30133;
                                                        _30052[0] = ((float2(3.0) - (_30096 * 2.0)) / _30051[0]) - float2(2.0);
                                                        _30052[1] = (float2(3.0) + _30096) / _30051[1];
                                                        _30052[2] = (_30096 / _30051[2]) + float2(2.0);
                                                    }
                                                    int _44980 = _30103 ? 2 : 3;
                                                    int _42705;
                                                    float _42708;
                                                    _42708 = 0.0;
                                                    _42705 = 0;
                                                    float _42714;
                                                    for (; _42705 < _44980; _42708 = _42714, _42705++)
                                                    {
                                                        _42714 = _42708;
                                                        for (int _42711 = 0; _42711 < _44980; )
                                                        {
                                                            _42714 += ((_30051[_42711].x * _30051[_42705].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_30099 + float2(_30052[_42711].x, _30052[_42705].y)), _29902.xy, _29902.zw), _29703).xy, _29703));
                                                            _42711++;
                                                            continue;
                                                        }
                                                    }
                                                    _42715 = _42708 * (_30103 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _42719 = _42715;
                                                break;
                                            } while(false);
                                            _42721 = _42719;
                                            break;
                                        }
                                        uint _29715 = _26976 - _28546;
                                        if (_29715 >= uint(_487._m21.w))
                                        {
                                            _42721 = 1.0;
                                            break;
                                        }
                                        float _29736 = _487._m27[_29715].w * length(_28448 - _487._m27[_29715].xyz);
                                        float3 _29754 = ((_28448 + (_7627 * (_29736 * _487._m25.x))) + (_27010 * (_29736 * _487._m25.y))) - _487._m27[_29715].xyz;
                                        float3 _29756 = abs(_29754);
                                        float _29758 = _29756.x;
                                        float _29760 = _29756.y;
                                        bool _29761 = _29758 >= _29760;
                                        bool _29769;
                                        if (_29761)
                                        {
                                            _29769 = _29758 >= _29756.z;
                                        }
                                        else
                                        {
                                            _29769 = _29761;
                                        }
                                        float _42685;
                                        int _42687;
                                        if (_29769)
                                        {
                                            _42687 = (_29754.x > 0.0) ? 0 : 1;
                                            _42685 = _29758;
                                        }
                                        else
                                        {
                                            float _29781 = _29756.z;
                                            bool _29782 = _29760 >= _29781;
                                            int _42688;
                                            if (_29782)
                                            {
                                                _42688 = (_29754.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _42688 = (_29754.z > 0.0) ? 4 : 5;
                                            }
                                            _42687 = _42688;
                                            _42685 = _29782 ? _29760 : _29781;
                                        }
                                        if (_42685 <= 0.0)
                                        {
                                            _42721 = 1.0;
                                            break;
                                        }
                                        float2 _29819 = float2(dot(_29754, _1478[_42687]), dot(_29754, _1487[_42687])) / float2(_42685 * _487._m24.z);
                                        float _29826 = _487._m28[_29715].z + (_487._m28[_29715].w / _42685);
                                        if (_29826 > 1.0)
                                        {
                                            _42721 = 1.0;
                                            break;
                                        }
                                        float2 _29844 = _487._m28[_29715].xy + (float2(float(spvSMod(_42687, 3)), float(_42687 / 3)) * _487._m24.xy);
                                        float2 _30239 = _29844 + (float2(0.5 + (0.5 * _29819.x), 0.5 - (0.5 * _29819.y)) * _487._m24.xy);
                                        float2 _30252 = _487._m22.xy * 0.5;
                                        float4 _30265 = float4(_29844 + _30252, (_29844 + _487._m24.xy) - _30252);
                                        float _42703;
                                        do
                                        {
                                            int _30282 = int(_487._m25.z);
                                            if (_30282 > 0)
                                            {
                                                float2 _30316 = _487._m22.xy * _487._m25.w;
                                                float _30318 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _30326 = 1.0 / float(_30282);
                                                float _42701;
                                                float _42702;
                                                float2 _42704;
                                                _42704 = float2(cos(_30318), sin(_30318));
                                                _42702 = 0.0;
                                                _42701 = 0.0;
                                                for (int _42700 = 0; _42700 < _30282; )
                                                {
                                                    float _30337 = (float(_42700) + 0.5) * _30326;
                                                    float2 _30341 = _42704 * sqrt(_30337);
                                                    float _30344 = 1.0 - (0.5 * _30337);
                                                    _42704 = float2((_42704.x * (-0.7373688220977783203125)) - (_42704.y * 0.675490319728851318359375), (_42704.x * 0.675490319728851318359375) + (_42704.y * (-0.7373688220977783203125)));
                                                    _42702 += _30344;
                                                    _42701 += (_30344 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_30239 + (_30341 * _30316), _30265.xy, _30265.zw), _29826).xy, _29826));
                                                    _42700++;
                                                    continue;
                                                }
                                                _42703 = _42701 / _42702;
                                                break;
                                            }
                                            float _42699;
                                            do
                                            {
                                                int _30430 = int(_487._m22.z);
                                                if (_30430 <= 0)
                                                {
                                                    _42699 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_30239, _30265.xy, _30265.zw), _29826).xy, _29826);
                                                    break;
                                                }
                                                float2 _30453 = (_30239 / _487._m22.xy) + float2(0.5);
                                                float2 _30454 = floor(_30453);
                                                float2 _30459 = _30453 - _30454;
                                                float2 _30462 = _30454 - float2(0.5);
                                                bool _30466 = _30430 == 1;
                                                if (_30466)
                                                {
                                                    float2 _30469 = _30459 * 2.0;
                                                    _30414[0] = float2(3.0) - _30469;
                                                    _30414[1] = float2(1.0) + _30469;
                                                    _30415[0] = ((float2(2.0) - _30459) / _30414[0]) - float2(1.0);
                                                    _30415[1] = (_30459 / _30414[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _30496 = _30459 * 3.0;
                                                    _30414[0] = float2(4.0) - _30496;
                                                    _30414[1] = float2(7.0);
                                                    _30414[2] = float2(1.0) + _30496;
                                                    _30415[0] = ((float2(3.0) - (_30459 * 2.0)) / _30414[0]) - float2(2.0);
                                                    _30415[1] = (float2(3.0) + _30459) / _30414[1];
                                                    _30415[2] = (_30459 / _30414[2]) + float2(2.0);
                                                }
                                                int _44983 = _30466 ? 2 : 3;
                                                int _42689;
                                                float _42692;
                                                _42692 = 0.0;
                                                _42689 = 0;
                                                float _42698;
                                                for (; _42689 < _44983; _42692 = _42698, _42689++)
                                                {
                                                    _42698 = _42692;
                                                    for (int _42695 = 0; _42695 < _44983; )
                                                    {
                                                        _42698 += ((_30414[_42695].x * _30414[_42689].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_30462 + float2(_30415[_42695].x, _30415[_42689].y)), _30265.xy, _30265.zw), _29826).xy, _29826));
                                                        _42695++;
                                                        continue;
                                                    }
                                                }
                                                _42699 = _42692 * (_30466 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _42703 = _42699;
                                            break;
                                        } while(false);
                                        _42721 = _42703;
                                        break;
                                    } while(false);
                                    _28455 = _42683 + ((_42684 - _29571) * _42721);
                                }
                                _42762 = _42683;
                                break;
                            } while(false);
                            _42763 = _42762;
                        }
                        else
                        {
                            float _30598 = (1200.0 / _23880) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _30605 = (-_30598) * _30598;
                            _42763 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_30605 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_30605 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_30605 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_30605 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_30605 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_30605 * 0.13495276868343353271484375));
                        }
                        float _24114 = dot(_7627, _27010);
                        _44605 = _24074 + ((_42763 * _27041) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _24114) * fast::clamp(0.300000011920928955078125 - _24114, 0.0, 1.0)) * _42117) * 2.0));
                    }
                    else
                    {
                        _44605 = _24074;
                    }
                }
                _42473 = _42504;
                _42438 = _42440;
            }
            else
            {
                _42473 = _23967;
                _42438 = _42439;
            }
            float _24141 = fast::clamp(_42114 * mix(_4991._m2.x, _4991._m2.y, _4991._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _24145 = reflect(-_7616, _42116);
            bool _30659 = _487._m29.x > 0.5;
            float3 _42303;
            float3 _42313;
            if (_30659)
            {
                float _30753 = (_487._m29.z * _42116.x) - (_487._m29.w * _42116.z);
                float _30766 = (_487._m29.w * _42116.x) + (_487._m29.z * _42116.z);
                float _30784 = 1.09254801273345947265625 * _30753;
                spvUnsafeArray<float, 9> _38225 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _42116.y, 0.48860299587249755859375 * _30766, 0.48860299587249755859375 * _30753, _30784 * _42116.y, (1.09254801273345947265625 * _42116.y) * _30766, 0.3153919875621795654296875 * (((3.0 * _30766) * _30766) - 1.0), _30784 * _30766, 0.546274006366729736328125 * ((_30753 * _30753) - (_42116.y * _42116.y)) });
                spvUnsafeArray<float, 9> _30698 = _38225;
                float3 _42288;
                _42288 = float3(0.0);
                for (int _42287 = 0; _42287 < 9; )
                {
                    _42288 += (_3718.read(uint2((int2(496, 256) + int2(_42287, 0))), 0).xyz * _30698[_42287]);
                    _42287++;
                    continue;
                }
                float _30879 = _24145.x;
                float _30884 = _24145.z;
                float2 _30916 = float2((precise::atan2((_487._m29.z * _30879) - (_487._m29.w * _30884), -((_487._m29.w * _30879) + (_487._m29.z * _30884))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_24145.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _30848 = _24141 * 5.0;
                int _30851 = min(int(_30848), 4);
                float2 _30937 = (_30916 * float2(_3775[_30851].zw)) - float2(0.5);
                float2 _30939 = floor(_30937);
                float2 _30942 = _30937 - _30939;
                int _30945 = int(_30939.x);
                int _30948 = int(_30939.y);
                int _42289;
                if (_30945 < 0)
                {
                    _42289 = _30945 + _3775[_30851].z;
                }
                else
                {
                    _42289 = _30945;
                }
                int _42290;
                if (_42289 >= _3775[_30851].z)
                {
                    _42290 = _42289 - _3775[_30851].z;
                }
                else
                {
                    _42290 = _42289;
                }
                int _30968 = _42290 + 1;
                int _44984 = (_30968 == _3775[_30851].z) ? 0 : _30968;
                int _30983 = min((_30948 + 1), (_3775[_30851].w - 1));
                int _30985 = max(_30948, 0);
                float3 _31038 = float3(_30942.x);
                int _30858 = _30851 + 1;
                float2 _31070 = (_30916 * float2(_3775[_30858].zw)) - float2(0.5);
                float2 _31072 = floor(_31070);
                float2 _31075 = _31070 - _31072;
                int _31078 = int(_31072.x);
                int _31081 = int(_31072.y);
                int _42296;
                if (_31078 < 0)
                {
                    _42296 = _31078 + _3775[_30858].z;
                }
                else
                {
                    _42296 = _31078;
                }
                int _42297;
                if (_42296 >= _3775[_30858].z)
                {
                    _42297 = _42296 - _3775[_30858].z;
                }
                else
                {
                    _42297 = _42296;
                }
                int _31101 = _42297 + 1;
                int _44985 = (_31101 == _3775[_30858].z) ? 0 : _31101;
                int _31116 = min((_31081 + 1), (_3775[_30858].w - 1));
                int _31118 = max(_31081, 0);
                float3 _31171 = float3(_31075.x);
                float3 _30873 = mix(mix(mix(_3718.read(uint2((_3775[_30851].xy + int2(_42290, _30985))), 0).xyz, _3718.read(uint2((_3775[_30851].xy + int2(_44984, _30985))), 0).xyz, _31038), mix(_3718.read(uint2((_3775[_30851].xy + int2(_42290, _30983))), 0).xyz, _3718.read(uint2((_3775[_30851].xy + int2(_44984, _30983))), 0).xyz, _31038), float3(_30942.y)), mix(mix(_3718.read(uint2((_3775[_30858].xy + int2(_42297, _31118))), 0).xyz, _3718.read(uint2((_3775[_30858].xy + int2(_44985, _31118))), 0).xyz, _31171), mix(_3718.read(uint2((_3775[_30858].xy + int2(_42297, _31116))), 0).xyz, _3718.read(uint2((_3775[_30858].xy + int2(_44985, _31116))), 0).xyz, _31171), float3(_31075.y)), float3(_30848 - float(_30851))) * _487._m29.y;
                _42313 = _30873;
                _42303 = fast::max(_42288, float3(0.0)) * _487._m29.y;
            }
            else
            {
                float3 _31199 = mix(_487._m9.xyz, _487._m8.xyz, float3((_42116.y * 0.5) + 0.5)) * _487._m8.w;
                _42313 = mix(mix(_487._m9.xyz, _487._m8.xyz, float3((_24145.y * 0.5) + 0.5)) * _487._m8.w, _31199, float3(_24141));
                _42303 = _31199;
            }
            float3 _42404;
            if (_487._m34.y > 0.5)
            {
                int _31336 = int(_487._m34.y);
                int _31339 = int(_487._m34.x);
                float3 _42311;
                _42311 = _42303;
                float3 _44598;
                for (int _42310 = 0; _42310 < _31336; _42311 = _44598, _42310++)
                {
                    int _31351 = 8 * (_31339 + _42310);
                    float4 _31560 = as_type<float4>(_2472._m0[_31351 + 3]);
                    float4 _31604 = as_type<float4>(_2472._m0[_31351]);
                    float4 _31610 = as_type<float4>(_2472._m0[_31351 + 1]);
                    float4 _31616 = as_type<float4>(_2472._m0[_31351 + 2]);
                    float3 _31578 = _31604.xyz;
                    float _31582 = _31604.w;
                    float3 _31585 = _31610.xyz;
                    float _31589 = _31610.w;
                    float3 _31592 = _31616.xyz;
                    float _31596 = _31616.w;
                    float3 _31598 = float3(dot(_31578, in.m_4749) + _31582, dot(_31585, in.m_4749) + _31589, dot(_31592, in.m_4749) + _31596);
                    float3 _31360 = _31560.xyz;
                    float _31362 = _31560.w;
                    float _42526;
                    do
                    {
                        float3 _31628 = _31360 - abs(_31598);
                        float _31636 = fast::min(_31628.x, fast::min(_31628.y, _31628.z));
                        if (_31636 <= 0.0)
                        {
                            _42526 = 0.0;
                            break;
                        }
                        if (_31362 <= 0.0)
                        {
                            _42526 = 1.0;
                            break;
                        }
                        float _31648 = fast::min(_31636 / _31362, 1.0);
                        _42526 = (_31648 * _31648) * (3.0 - (2.0 * _31648));
                        break;
                    } while(false);
                    if (_42526 <= 0.0)
                    {
                        _44598 = _42311;
                        continue;
                    }
                    float3 _31371 = as_type<float4>(_2472._m0[_31351 + 4]).xyz;
                    float4 _31669 = as_type<float4>(_2472._m0[_31351 + 5]);
                    int _31675 = int(((device uint*)&_2472._m0[_31351 + 6])[0u]);
                    float _31685 = dot(_31578, _42116);
                    float _31691 = dot(_31585, _42116);
                    float _31697 = dot(_31592, _42116);
                    float3 _31698 = float3(_31685, _31691, _31697);
                    float3 _31391 = (in.m_4749 + (_42116 * _31669.x)) + (_7616 * _31669.y);
                    float3 _31410 = fast::clamp((((float3(dot(_31578, _31391) + _31582, dot(_31585, _31391) + _31589, dot(_31592, _31391) + _31596) + _31360) / fast::max(_31360 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _31371) - float3(0.5), float3(0.0), _31371 - float3(1.0));
                    int3 _31412 = int3(_31371);
                    int3 _31419 = min(int3(_31410), max((_31412 - int3(2)), int3(0)));
                    float3 _31423 = _31410 - float3(_31419);
                    float _31778 = 0.48860299587249755859375 * _31691;
                    float _31781 = 0.48860299587249755859375 * _31697;
                    float _31784 = 0.48860299587249755859375 * _31685;
                    float _31789 = 1.09254801273345947265625 * _31685;
                    float _31792 = _31789 * _31691;
                    float _31798 = (1.09254801273345947265625 * _31691) * _31697;
                    float _31806 = 0.3153919875621795654296875 * (((3.0 * _31697) * _31697) - 1.0);
                    float _31812 = _31789 * _31697;
                    float _31826 = 0.546274006366729736328125 * ((_31685 * _31685) - (_31691 * _31691));
                    int3 _31845 = _31412 - int3(1);
                    int3 _31846 = min(_31419, _31845);
                    int _31851 = _31412.x;
                    int _31855 = _31412.y;
                    int _31863 = _31675 + ((_31846.x + (_31851 * (_31846.y + (_31855 * _31846.z)))) * 4);
                    float3 _31866 = float3(1.0) - _31423;
                    float3 _31884 = (((((float3(_31846) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _31894 = dot(_31884 * rsqrt(fast::max(dot(_31884, _31884), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    float _31897 = _31866.x;
                    float _31899 = _31866.y;
                    float _31900 = _31897 * _31899;
                    float _31902 = _31866.z;
                    int _31926 = _31863 + 3;
                    float _31912 = ((_31900 * _31902) * ((0.25 * (_31894 * _31894)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_31926])[1u])).y > 0.5);
                    int _31956 = _31863 + 1;
                    int _31960 = _31863 + 2;
                    float2 _31972 = float2(as_type<half2>(_2472._m0[_31863].y));
                    float2 _31981 = float2(as_type<half2>(_2472._m0[_31956].x));
                    float2 _31990 = float2(as_type<half2>(_2472._m0[_31956].w));
                    float2 _31999 = float2(as_type<half2>(_2472._m0[_31960].z));
                    float3 _32087 = (((((((float3(float2(as_type<half2>(_2472._m0[_31863].x)), _31972.x) * 0.2820949852466583251953125) + (float3(_31972.y, float2(as_type<half2>(_2472._m0[_31863].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_31863].w)), _31981.x) * _31781)) + (float3(_31981.y, float2(as_type<half2>(_2472._m0[_31956].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_31956].z)), _31990.x) * _31792)) + (float3(_31990.y, float2(as_type<half2>(_2472._m0[_31960].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_31960].y)), _31999.x) * _31806)) + (float3(_31999.y, float2(as_type<half2>(_2472._m0[_31960].w))) * _31812);
                    int3 _32115 = min((_31419 + int3(1, 0, 0)), _31845);
                    int _32132 = _31675 + ((_32115.x + (_31851 * (_32115.y + (_31855 * _32115.z)))) * 4);
                    float3 _32153 = (((((float3(_32115) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _32163 = dot(_32153 * rsqrt(fast::max(dot(_32153, _32153), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    float _32169 = _31423.x * _31899;
                    int _32195 = _32132 + 3;
                    float _32181 = ((_32169 * _31902) * ((0.25 * (_32163 * _32163)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32195])[1u])).y > 0.5);
                    int _32225 = _32132 + 1;
                    int _32229 = _32132 + 2;
                    float2 _32241 = float2(as_type<half2>(_2472._m0[_32132].y));
                    float2 _32250 = float2(as_type<half2>(_2472._m0[_32225].x));
                    float2 _32259 = float2(as_type<half2>(_2472._m0[_32225].w));
                    float2 _32268 = float2(as_type<half2>(_2472._m0[_32229].z));
                    float3 _32356 = (((((((float3(float2(as_type<half2>(_2472._m0[_32132].x)), _32241.x) * 0.2820949852466583251953125) + (float3(_32241.y, float2(as_type<half2>(_2472._m0[_32132].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_32132].w)), _32250.x) * _31781)) + (float3(_32250.y, float2(as_type<half2>(_2472._m0[_32225].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_32225].z)), _32259.x) * _31792)) + (float3(_32259.y, float2(as_type<half2>(_2472._m0[_32229].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_32229].y)), _32268.x) * _31806)) + (float3(_32268.y, float2(as_type<half2>(_2472._m0[_32229].w))) * _31812);
                    int3 _32384 = min((_31419 + int3(0, 1, 0)), _31845);
                    int _32401 = _31675 + ((_32384.x + (_31851 * (_32384.y + (_31855 * _32384.z)))) * 4);
                    float3 _32422 = (((((float3(_32384) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _32432 = dot(_32422 * rsqrt(fast::max(dot(_32422, _32422), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    float _32438 = _31897 * _31423.y;
                    int _32464 = _32401 + 3;
                    float _32450 = ((_32438 * _31902) * ((0.25 * (_32432 * _32432)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32464])[1u])).y > 0.5);
                    int _32494 = _32401 + 1;
                    int _32498 = _32401 + 2;
                    float2 _32510 = float2(as_type<half2>(_2472._m0[_32401].y));
                    float2 _32519 = float2(as_type<half2>(_2472._m0[_32494].x));
                    float2 _32528 = float2(as_type<half2>(_2472._m0[_32494].w));
                    float2 _32537 = float2(as_type<half2>(_2472._m0[_32498].z));
                    float3 _32625 = (((((((float3(float2(as_type<half2>(_2472._m0[_32401].x)), _32510.x) * 0.2820949852466583251953125) + (float3(_32510.y, float2(as_type<half2>(_2472._m0[_32401].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_32401].w)), _32519.x) * _31781)) + (float3(_32519.y, float2(as_type<half2>(_2472._m0[_32494].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_32494].z)), _32528.x) * _31792)) + (float3(_32528.y, float2(as_type<half2>(_2472._m0[_32498].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_32498].y)), _32537.x) * _31806)) + (float3(_32537.y, float2(as_type<half2>(_2472._m0[_32498].w))) * _31812);
                    int3 _32653 = min((_31419 + int3(1, 1, 0)), _31845);
                    int _32670 = _31675 + ((_32653.x + (_31851 * (_32653.y + (_31855 * _32653.z)))) * 4);
                    float3 _32691 = (((((float3(_32653) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _32701 = dot(_32691 * rsqrt(fast::max(dot(_32691, _32691), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    float _32707 = _31423.x * _31423.y;
                    int _32733 = _32670 + 3;
                    float _32719 = ((_32707 * _31902) * ((0.25 * (_32701 * _32701)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32733])[1u])).y > 0.5);
                    int _32763 = _32670 + 1;
                    int _32767 = _32670 + 2;
                    float2 _32779 = float2(as_type<half2>(_2472._m0[_32670].y));
                    float2 _32788 = float2(as_type<half2>(_2472._m0[_32763].x));
                    float2 _32797 = float2(as_type<half2>(_2472._m0[_32763].w));
                    float2 _32806 = float2(as_type<half2>(_2472._m0[_32767].z));
                    float3 _32894 = (((((((float3(float2(as_type<half2>(_2472._m0[_32670].x)), _32779.x) * 0.2820949852466583251953125) + (float3(_32779.y, float2(as_type<half2>(_2472._m0[_32670].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_32670].w)), _32788.x) * _31781)) + (float3(_32788.y, float2(as_type<half2>(_2472._m0[_32763].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_32763].z)), _32797.x) * _31792)) + (float3(_32797.y, float2(as_type<half2>(_2472._m0[_32767].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_32767].y)), _32806.x) * _31806)) + (float3(_32806.y, float2(as_type<half2>(_2472._m0[_32767].w))) * _31812);
                    int3 _32922 = min((_31419 + int3(0, 0, 1)), _31845);
                    int _32939 = _31675 + ((_32922.x + (_31851 * (_32922.y + (_31855 * _32922.z)))) * 4);
                    float3 _32960 = (((((float3(_32922) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _32970 = dot(_32960 * rsqrt(fast::max(dot(_32960, _32960), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    int _33002 = _32939 + 3;
                    float _32988 = ((_31900 * _31423.z) * ((0.25 * (_32970 * _32970)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33002])[1u])).y > 0.5);
                    int _33032 = _32939 + 1;
                    int _33036 = _32939 + 2;
                    float2 _33048 = float2(as_type<half2>(_2472._m0[_32939].y));
                    float2 _33057 = float2(as_type<half2>(_2472._m0[_33032].x));
                    float2 _33066 = float2(as_type<half2>(_2472._m0[_33032].w));
                    float2 _33075 = float2(as_type<half2>(_2472._m0[_33036].z));
                    float3 _33163 = (((((((float3(float2(as_type<half2>(_2472._m0[_32939].x)), _33048.x) * 0.2820949852466583251953125) + (float3(_33048.y, float2(as_type<half2>(_2472._m0[_32939].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_32939].w)), _33057.x) * _31781)) + (float3(_33057.y, float2(as_type<half2>(_2472._m0[_33032].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_33032].z)), _33066.x) * _31792)) + (float3(_33066.y, float2(as_type<half2>(_2472._m0[_33036].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_33036].y)), _33075.x) * _31806)) + (float3(_33075.y, float2(as_type<half2>(_2472._m0[_33036].w))) * _31812);
                    float4 _31490 = (((float4((_32087 + (float3(float2(as_type<half2>(_2472._m0[_31926].x)), float2(as_type<half2>(_2472._m0[_31926].y)).x) * _31826)) * _31912, _31912) + float4((_32356 + (float3(float2(as_type<half2>(_2472._m0[_32195].x)), float2(as_type<half2>(_2472._m0[_32195].y)).x) * _31826)) * _32181, _32181)) + float4((_32625 + (float3(float2(as_type<half2>(_2472._m0[_32464].x)), float2(as_type<half2>(_2472._m0[_32464].y)).x) * _31826)) * _32450, _32450)) + float4((_32894 + (float3(float2(as_type<half2>(_2472._m0[_32733].x)), float2(as_type<half2>(_2472._m0[_32733].y)).x) * _31826)) * _32719, _32719)) + float4((_33163 + (float3(float2(as_type<half2>(_2472._m0[_33002].x)), float2(as_type<half2>(_2472._m0[_33002].y)).x) * _31826)) * _32988, _32988);
                    int3 _33191 = min((_31419 + int3(1, 0, 1)), _31845);
                    int _33208 = _31675 + ((_33191.x + (_31851 * (_33191.y + (_31855 * _33191.z)))) * 4);
                    float3 _33229 = (((((float3(_33191) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _33239 = dot(_33229 * rsqrt(fast::max(dot(_33229, _33229), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    int _33271 = _33208 + 3;
                    float _33257 = ((_32169 * _31423.z) * ((0.25 * (_33239 * _33239)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33271])[1u])).y > 0.5);
                    int _33301 = _33208 + 1;
                    int _33305 = _33208 + 2;
                    float2 _33317 = float2(as_type<half2>(_2472._m0[_33208].y));
                    float2 _33326 = float2(as_type<half2>(_2472._m0[_33301].x));
                    float2 _33335 = float2(as_type<half2>(_2472._m0[_33301].w));
                    float2 _33344 = float2(as_type<half2>(_2472._m0[_33305].z));
                    float3 _33432 = (((((((float3(float2(as_type<half2>(_2472._m0[_33208].x)), _33317.x) * 0.2820949852466583251953125) + (float3(_33317.y, float2(as_type<half2>(_2472._m0[_33208].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_33208].w)), _33326.x) * _31781)) + (float3(_33326.y, float2(as_type<half2>(_2472._m0[_33301].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_33301].z)), _33335.x) * _31792)) + (float3(_33335.y, float2(as_type<half2>(_2472._m0[_33305].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_33305].y)), _33344.x) * _31806)) + (float3(_33344.y, float2(as_type<half2>(_2472._m0[_33305].w))) * _31812);
                    int3 _33460 = min((_31419 + int3(0, 1, 1)), _31845);
                    int _33477 = _31675 + ((_33460.x + (_31851 * (_33460.y + (_31855 * _33460.z)))) * 4);
                    float3 _33498 = (((((float3(_33460) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _33508 = dot(_33498 * rsqrt(fast::max(dot(_33498, _33498), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    int _33540 = _33477 + 3;
                    float _33526 = ((_32438 * _31423.z) * ((0.25 * (_33508 * _33508)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33540])[1u])).y > 0.5);
                    int _33570 = _33477 + 1;
                    int _33574 = _33477 + 2;
                    float2 _33586 = float2(as_type<half2>(_2472._m0[_33477].y));
                    float2 _33595 = float2(as_type<half2>(_2472._m0[_33570].x));
                    float2 _33604 = float2(as_type<half2>(_2472._m0[_33570].w));
                    float2 _33613 = float2(as_type<half2>(_2472._m0[_33574].z));
                    float3 _33701 = (((((((float3(float2(as_type<half2>(_2472._m0[_33477].x)), _33586.x) * 0.2820949852466583251953125) + (float3(_33586.y, float2(as_type<half2>(_2472._m0[_33477].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_33477].w)), _33595.x) * _31781)) + (float3(_33595.y, float2(as_type<half2>(_2472._m0[_33570].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_33570].z)), _33604.x) * _31792)) + (float3(_33604.y, float2(as_type<half2>(_2472._m0[_33574].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_33574].y)), _33613.x) * _31806)) + (float3(_33613.y, float2(as_type<half2>(_2472._m0[_33574].w))) * _31812);
                    int3 _33729 = min((_31419 + int3(1)), _31845);
                    int _33746 = _31675 + ((_33729.x + (_31851 * (_33729.y + (_31855 * _33729.z)))) * 4);
                    float3 _33767 = (((((float3(_33729) + float3(0.5)) / _31371) * _31360) * 2.0) - _31360) - _31598;
                    float _33777 = dot(_33767 * rsqrt(fast::max(dot(_33767, _33767), 1.0000000133514319600180897396058e-10)), _31698) + 1.0;
                    int _33809 = _33746 + 3;
                    float _33795 = ((_32707 * _31423.z) * ((0.25 * (_33777 * _33777)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33809])[1u])).y > 0.5);
                    int _33839 = _33746 + 1;
                    int _33843 = _33746 + 2;
                    float2 _33855 = float2(as_type<half2>(_2472._m0[_33746].y));
                    float2 _33864 = float2(as_type<half2>(_2472._m0[_33839].x));
                    float2 _33873 = float2(as_type<half2>(_2472._m0[_33839].w));
                    float2 _33882 = float2(as_type<half2>(_2472._m0[_33843].z));
                    float3 _33970 = (((((((float3(float2(as_type<half2>(_2472._m0[_33746].x)), _33855.x) * 0.2820949852466583251953125) + (float3(_33855.y, float2(as_type<half2>(_2472._m0[_33746].z))) * _31778)) + (float3(float2(as_type<half2>(_2472._m0[_33746].w)), _33864.x) * _31781)) + (float3(_33864.y, float2(as_type<half2>(_2472._m0[_33839].y))) * _31784)) + (float3(float2(as_type<half2>(_2472._m0[_33839].z)), _33873.x) * _31792)) + (float3(_33873.y, float2(as_type<half2>(_2472._m0[_33843].x))) * _31798)) + (float3(float2(as_type<half2>(_2472._m0[_33843].y)), _33882.x) * _31806)) + (float3(_33882.y, float2(as_type<half2>(_2472._m0[_33843].w))) * _31812);
                    float4 _31529 = ((_31490 + float4((_33432 + (float3(float2(as_type<half2>(_2472._m0[_33271].x)), float2(as_type<half2>(_2472._m0[_33271].y)).x) * _31826)) * _33257, _33257)) + float4((_33701 + (float3(float2(as_type<half2>(_2472._m0[_33540].x)), float2(as_type<half2>(_2472._m0[_33540].y)).x) * _31826)) * _33526, _33526)) + float4((_33970 + (float3(float2(as_type<half2>(_2472._m0[_33809].x)), float2(as_type<half2>(_2472._m0[_33809].y)).x) * _31826)) * _33795, _33795);
                    float _31533 = _31529.w;
                    float3 _44599;
                    if (_31533 > 9.9999997473787516355514526367188e-06)
                    {
                        _44599 = mix(_42311, (fast::max(_31529.xyz, float3(0.0)) / float3(_31533)) * _31669.z, float3(_42526));
                    }
                    else
                    {
                        _44599 = _42311;
                    }
                    _44598 = _44599;
                }
                _42404 = _42311;
            }
            else
            {
                _42404 = _42303;
            }
            float3 _42425;
            if (_487._m34.x > 0.5)
            {
                int _34018 = int(_487._m34.x);
                float _42316;
                float3 _42382;
                _42382 = float3(0.0);
                _42316 = 0.0;
                float _44603;
                float3 _44604;
                for (int _42315 = 0; _42315 < _34018; _42382 = _44604, _42316 = _44603, _42315++)
                {
                    if (_42316 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _34030 = _42315 * 8;
                    float4 _34145 = as_type<float4>(_2472._m0[_34030]);
                    float4 _34151 = as_type<float4>(_2472._m0[_34030 + 1]);
                    float4 _34157 = as_type<float4>(_2472._m0[_34030 + 2]);
                    float3 _34119 = _34145.xyz;
                    float3 _34126 = _34151.xyz;
                    float3 _34133 = _34157.xyz;
                    float3 _34139 = float3(dot(_34119, in.m_4749) + _34145.w, dot(_34126, in.m_4749) + _34151.w, dot(_34133, in.m_4749) + _34157.w);
                    float4 _34163 = as_type<float4>(_2472._m0[_34030 + 3]);
                    float _34041 = _34163.w;
                    float _42317;
                    do
                    {
                        float3 _34175 = _34163.xyz - abs(_34139);
                        float _34183 = fast::min(_34175.x, fast::min(_34175.y, _34175.z));
                        if (_34183 <= 0.0)
                        {
                            _42317 = 0.0;
                            break;
                        }
                        if (_34041 <= 0.0)
                        {
                            _42317 = 1.0;
                            break;
                        }
                        float _34195 = fast::min(_34183 / _34041, 1.0);
                        _42317 = (_34195 * _34195) * (3.0 - (2.0 * _34195));
                        break;
                    } while(false);
                    if (_42317 <= 0.0)
                    {
                        _44604 = _42382;
                        _44603 = _42316;
                        continue;
                    }
                    float4 _34210 = as_type<float4>(_2472._m0[_34030 + 4]);
                    float4 _34216 = as_type<float4>(_2472._m0[_34030 + 5]);
                    float3 _34239 = float3(dot(_34119, _24145), dot(_34126, _24145), dot(_34133, _24145));
                    float3 _42319;
                    if (_34210.w > 0.5)
                    {
                        float3 _34063 = _34210.xyz;
                        float3 _34269 = -_34063;
                        float3 _34271 = fast::clamp(_34139, _34269, _34063);
                        float3 _34281 = step(float3(9.9999999747524270787835121154785e-07), abs(_34239));
                        float3 _34291 = mix(float3(1000000015047466219876688855040.0), (mix(_34269, _34063, step(float3(0.0), _34239)) - _34271) / mix(float3(9.9999999747524270787835121154785e-07), _34239, _34281), _34281);
                        float3 _34307 = (_34271 + (_34239 * fast::max(fast::min(_34291.x, fast::min(_34291.y, _34291.z)), 0.0))) - _34216.xyz;
                        float3 _42318;
                        if (dot(_34307, _34307) > 9.9999999600419720025001879548654e-13)
                        {
                            _42318 = fast::normalize(_34307);
                        }
                        else
                        {
                            _42318 = _34239;
                        }
                        _42319 = _42318;
                    }
                    else
                    {
                        _42319 = _34239;
                    }
                    int _34324 = int(((device uint*)&_2472._m0[_34030 + 6])[0u]);
                    float2 _34374 = float2((precise::atan2(_42319.x, -_42319.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42319.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _34340 = _24141 * 5.0;
                    int _34343 = min(int(_34340), 4);
                    int _34414 = _34324 + _2543[_34343].x;
                    float2 _34421 = (_34374 * float2(_2543[_34343].yz)) - float2(0.5);
                    float2 _34423 = floor(_34421);
                    float2 _34426 = _34421 - _34423;
                    int _34429 = int(_34423.x);
                    int _34432 = int(_34423.y);
                    int _42320;
                    if (_34429 < 0)
                    {
                        _42320 = _34429 + _2543[_34343].y;
                    }
                    else
                    {
                        _42320 = _34429;
                    }
                    int _42321;
                    if (_42320 >= _2543[_34343].y)
                    {
                        _42321 = _42320 - _2543[_34343].y;
                    }
                    else
                    {
                        _42321 = _42320;
                    }
                    int _34452 = _42321 + 1;
                    int _44986 = (_34452 == _2543[_34343].y) ? 0 : _34452;
                    int _34520 = _34414 + (max(_34432, 0) * _2543[_34343].y);
                    int _34522 = _34520 + _42321;
                    int _34524 = _34522 >> 1;
                    uint2 _42327;
                    if ((_34522 & 1) == 0)
                    {
                        _42327 = _2472._m0[_34524].xy;
                    }
                    else
                    {
                        _42327 = _2472._m0[_34524].zw;
                    }
                    int _34560 = _34520 + _44986;
                    int _34562 = _34560 >> 1;
                    uint2 _42329;
                    if ((_34560 & 1) == 0)
                    {
                        _42329 = _2472._m0[_34562].xy;
                    }
                    else
                    {
                        _42329 = _2472._m0[_34562].zw;
                    }
                    int _34596 = _34414 + (min((_34432 + 1), (_2543[_34343].z - 1)) * _2543[_34343].y);
                    int _34598 = _34596 + _42321;
                    int _34600 = _34598 >> 1;
                    uint2 _42332;
                    if ((_34598 & 1) == 0)
                    {
                        _42332 = _2472._m0[_34600].xy;
                    }
                    else
                    {
                        _42332 = _2472._m0[_34600].zw;
                    }
                    int _34636 = _34596 + _44986;
                    int _34638 = _34636 >> 1;
                    uint2 _42333;
                    if ((_34636 & 1) == 0)
                    {
                        _42333 = _2472._m0[_34638].xy;
                    }
                    else
                    {
                        _42333 = _2472._m0[_34638].zw;
                    }
                    float3 _34498 = float3(_34426.x);
                    int _34349 = _34343 + 1;
                    int _34701 = _34324 + _2543[_34349].x;
                    float2 _34708 = (_34374 * float2(_2543[_34349].yz)) - float2(0.5);
                    float2 _34710 = floor(_34708);
                    float2 _34713 = _34708 - _34710;
                    int _34716 = int(_34710.x);
                    int _34719 = int(_34710.y);
                    int _42334;
                    if (_34716 < 0)
                    {
                        _42334 = _34716 + _2543[_34349].y;
                    }
                    else
                    {
                        _42334 = _34716;
                    }
                    int _42335;
                    if (_42334 >= _2543[_34349].y)
                    {
                        _42335 = _42334 - _2543[_34349].y;
                    }
                    else
                    {
                        _42335 = _42334;
                    }
                    int _34739 = _42335 + 1;
                    int _44987 = (_34739 == _2543[_34349].y) ? 0 : _34739;
                    int _34807 = _34701 + (max(_34719, 0) * _2543[_34349].y);
                    int _34809 = _34807 + _42335;
                    int _34811 = _34809 >> 1;
                    uint2 _42341;
                    if ((_34809 & 1) == 0)
                    {
                        _42341 = _2472._m0[_34811].xy;
                    }
                    else
                    {
                        _42341 = _2472._m0[_34811].zw;
                    }
                    int _34847 = _34807 + _44987;
                    int _34849 = _34847 >> 1;
                    uint2 _42343;
                    if ((_34847 & 1) == 0)
                    {
                        _42343 = _2472._m0[_34849].xy;
                    }
                    else
                    {
                        _42343 = _2472._m0[_34849].zw;
                    }
                    int _34883 = _34701 + (min((_34719 + 1), (_2543[_34349].z - 1)) * _2543[_34349].y);
                    int _34885 = _34883 + _42335;
                    int _34887 = _34885 >> 1;
                    uint2 _42346;
                    if ((_34885 & 1) == 0)
                    {
                        _42346 = _2472._m0[_34887].xy;
                    }
                    else
                    {
                        _42346 = _2472._m0[_34887].zw;
                    }
                    int _34923 = _34883 + _44987;
                    int _34925 = _34923 >> 1;
                    uint2 _42347;
                    if ((_34923 & 1) == 0)
                    {
                        _42347 = _2472._m0[_34925].xy;
                    }
                    else
                    {
                        _42347 = _2472._m0[_34925].zw;
                    }
                    float3 _34785 = float3(_34713.x);
                    float3 _34079 = mix(mix(mix(float3(float2(as_type<half2>(_42327.x)), float2(as_type<half2>(_42327.y)).x), float3(float2(as_type<half2>(_42329.x)), float2(as_type<half2>(_42329.y)).x), _34498), mix(float3(float2(as_type<half2>(_42332.x)), float2(as_type<half2>(_42332.y)).x), float3(float2(as_type<half2>(_42333.x)), float2(as_type<half2>(_42333.y)).x), _34498), float3(_34426.y)), mix(mix(float3(float2(as_type<half2>(_42341.x)), float2(as_type<half2>(_42341.y)).x), float3(float2(as_type<half2>(_42343.x)), float2(as_type<half2>(_42343.y)).x), _34785), mix(float3(float2(as_type<half2>(_42346.x)), float2(as_type<half2>(_42346.y)).x), float3(float2(as_type<half2>(_42347.x)), float2(as_type<half2>(_42347.y)).x), _34785), float3(_34713.y)), float3(_34340 - float(_34343))) * _34216.w;
                    float _34083 = _42317 * (1.0 - _42316);
                    _44604 = _42382 + (_34079 * _34083);
                    _44603 = _42316 + _34083;
                }
                _42425 = _42382 + (_42313 * (1.0 - _42316));
            }
            else
            {
                _42425 = _42313;
            }
            float2 _42426;
            if (_30659)
            {
                _42426 = _3819.sample(_3821, (((float2(_23826, _24141) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _34992 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24141) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _34994 = _34992.x;
                _42426 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_34994 * _34994, exp2((-9.27999973297119140625) * _23826)) * _34994) + _34992.y)) + _34992.zw;
            }
            float3 _24162 = (_23834 * _42426.x) + float3(_42426.y);
            float3 _24180 = _42473 + ((_24162 * _42425) * _42113);
            _44051 = _24180;
            _43389 = ((_42055 * (1.0 - _42115)) * ((_42438 * (float3(1.0) - _23834)) + (((float3(1.0) - _24162) * _42404) * _42113))) + _24180;
        }
        _44031 = _44051;
        _43385 = _43389;
    }
    float4 _8028 = _8023.sample(_3720, _7291);
    float _8046 = -length(_7615);
    float _43595;
    if (_487._m9.w != 0.0)
    {
        float _8070 = _487._m9.w * (in.m_4749 - _487._m6.xyz).y;
        float _43592;
        if (abs(_8070) < 9.9999997473787516355514526367188e-05)
        {
            _43592 = 1.0 - (0.5 * _8070);
        }
        else
        {
            _43592 = (1.0 - exp(fast::min(-_8070, 60.0))) / _8070;
        }
        _43595 = 1.0 - exp((_8046 * (_487._m7.w * exp(fast::min((-_487._m9.w) * (_487._m6.y - _487._m6.w), 30.0)))) * _43592);
    }
    else
    {
        _43595 = 1.0 - exp(_8046 * _487._m7.w);
    }
    float3 _44026;
    if (_487._m34.z > 0.5)
    {
        float3 _43814;
        if (_487._m29.x > 0.5)
        {
            float _35070 = (_487._m29.z * _41256.x) - (_487._m29.w * _41256.z);
            float _35083 = (_487._m29.w * _41256.x) + (_487._m29.z * _41256.z);
            float _35101 = 1.09254801273345947265625 * _35070;
            spvUnsafeArray<float, 9> _38087 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41256.y, 0.48860299587249755859375 * _35083, 0.48860299587249755859375 * _35070, _35101 * _41256.y, (1.09254801273345947265625 * _41256.y) * _35083, 0.3153919875621795654296875 * (((3.0 * _35083) * _35083) - 1.0), _35101 * _35083, 0.546274006366729736328125 * ((_35070 * _35070) - (_41256.y * _41256.y)) });
            spvUnsafeArray<float, 9> _35015 = _38087;
            float3 _43813;
            _43813 = float3(0.0);
            for (int _43812 = 0; _43812 < 9; )
            {
                _43813 += (_3718.read(uint2((int2(496, 256) + int2(_43812, 0))), 0).xyz * _35015[_43812]);
                _43812++;
                continue;
            }
            _43814 = fast::max(_43813, float3(0.0)) * _487._m29.y;
        }
        else
        {
            _43814 = mix(_487._m9.xyz, _487._m8.xyz, float3((_41256.y * 0.5) + 0.5)) * _487._m8.w;
        }
        float3 _43819;
        if (_487._m34.y > 0.5)
        {
            int _35278 = int(_487._m34.y);
            int _35281 = int(_487._m34.x);
            float3 _43818;
            _43818 = _43814;
            float3 _44725;
            for (int _43817 = 0; _43817 < _35278; _43818 = _44725, _43817++)
            {
                int _35293 = 8 * (_35281 + _43817);
                float4 _35502 = as_type<float4>(_2472._m0[_35293 + 3]);
                float4 _35546 = as_type<float4>(_2472._m0[_35293]);
                float4 _35552 = as_type<float4>(_2472._m0[_35293 + 1]);
                float4 _35558 = as_type<float4>(_2472._m0[_35293 + 2]);
                float3 _35520 = _35546.xyz;
                float _35524 = _35546.w;
                float3 _35527 = _35552.xyz;
                float _35531 = _35552.w;
                float3 _35534 = _35558.xyz;
                float _35538 = _35558.w;
                float3 _35540 = float3(dot(_35520, in.m_4749) + _35524, dot(_35527, in.m_4749) + _35531, dot(_35534, in.m_4749) + _35538);
                float3 _35302 = _35502.xyz;
                float _35304 = _35502.w;
                float _44371;
                do
                {
                    float3 _35570 = _35302 - abs(_35540);
                    float _35578 = fast::min(_35570.x, fast::min(_35570.y, _35570.z));
                    if (_35578 <= 0.0)
                    {
                        _44371 = 0.0;
                        break;
                    }
                    if (_35304 <= 0.0)
                    {
                        _44371 = 1.0;
                        break;
                    }
                    float _35590 = fast::min(_35578 / _35304, 1.0);
                    _44371 = (_35590 * _35590) * (3.0 - (2.0 * _35590));
                    break;
                } while(false);
                if (_44371 <= 0.0)
                {
                    _44725 = _43818;
                    continue;
                }
                float3 _35313 = as_type<float4>(_2472._m0[_35293 + 4]).xyz;
                float4 _35611 = as_type<float4>(_2472._m0[_35293 + 5]);
                int _35617 = int(((device uint*)&_2472._m0[_35293 + 6])[0u]);
                float _35627 = dot(_35520, _41256);
                float _35633 = dot(_35527, _41256);
                float _35639 = dot(_35534, _41256);
                float3 _35640 = float3(_35627, _35633, _35639);
                float3 _35333 = (in.m_4749 + (_41256 * _35611.x)) + (_7616 * _35611.y);
                float3 _35352 = fast::clamp((((float3(dot(_35520, _35333) + _35524, dot(_35527, _35333) + _35531, dot(_35534, _35333) + _35538) + _35302) / fast::max(_35302 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _35313) - float3(0.5), float3(0.0), _35313 - float3(1.0));
                int3 _35354 = int3(_35313);
                int3 _35361 = min(int3(_35352), max((_35354 - int3(2)), int3(0)));
                float3 _35365 = _35352 - float3(_35361);
                float _35720 = 0.48860299587249755859375 * _35633;
                float _35723 = 0.48860299587249755859375 * _35639;
                float _35726 = 0.48860299587249755859375 * _35627;
                float _35731 = 1.09254801273345947265625 * _35627;
                float _35734 = _35731 * _35633;
                float _35740 = (1.09254801273345947265625 * _35633) * _35639;
                float _35748 = 0.3153919875621795654296875 * (((3.0 * _35639) * _35639) - 1.0);
                float _35754 = _35731 * _35639;
                float _35768 = 0.546274006366729736328125 * ((_35627 * _35627) - (_35633 * _35633));
                int3 _35787 = _35354 - int3(1);
                int3 _35788 = min(_35361, _35787);
                int _35793 = _35354.x;
                int _35797 = _35354.y;
                int _35805 = _35617 + ((_35788.x + (_35793 * (_35788.y + (_35797 * _35788.z)))) * 4);
                float3 _35808 = float3(1.0) - _35365;
                float3 _35826 = (((((float3(_35788) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _35836 = dot(_35826 * rsqrt(fast::max(dot(_35826, _35826), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                float _35839 = _35808.x;
                float _35841 = _35808.y;
                float _35842 = _35839 * _35841;
                float _35844 = _35808.z;
                int _35868 = _35805 + 3;
                float _35854 = ((_35842 * _35844) * ((0.25 * (_35836 * _35836)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_35868])[1u])).y > 0.5);
                int _35898 = _35805 + 1;
                int _35902 = _35805 + 2;
                float2 _35914 = float2(as_type<half2>(_2472._m0[_35805].y));
                float2 _35923 = float2(as_type<half2>(_2472._m0[_35898].x));
                float2 _35932 = float2(as_type<half2>(_2472._m0[_35898].w));
                float2 _35941 = float2(as_type<half2>(_2472._m0[_35902].z));
                float3 _36029 = (((((((float3(float2(as_type<half2>(_2472._m0[_35805].x)), _35914.x) * 0.2820949852466583251953125) + (float3(_35914.y, float2(as_type<half2>(_2472._m0[_35805].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_35805].w)), _35923.x) * _35723)) + (float3(_35923.y, float2(as_type<half2>(_2472._m0[_35898].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_35898].z)), _35932.x) * _35734)) + (float3(_35932.y, float2(as_type<half2>(_2472._m0[_35902].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_35902].y)), _35941.x) * _35748)) + (float3(_35941.y, float2(as_type<half2>(_2472._m0[_35902].w))) * _35754);
                int3 _36057 = min((_35361 + int3(1, 0, 0)), _35787);
                int _36074 = _35617 + ((_36057.x + (_35793 * (_36057.y + (_35797 * _36057.z)))) * 4);
                float3 _36095 = (((((float3(_36057) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _36105 = dot(_36095 * rsqrt(fast::max(dot(_36095, _36095), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                float _36111 = _35365.x * _35841;
                int _36137 = _36074 + 3;
                float _36123 = ((_36111 * _35844) * ((0.25 * (_36105 * _36105)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36137])[1u])).y > 0.5);
                int _36167 = _36074 + 1;
                int _36171 = _36074 + 2;
                float2 _36183 = float2(as_type<half2>(_2472._m0[_36074].y));
                float2 _36192 = float2(as_type<half2>(_2472._m0[_36167].x));
                float2 _36201 = float2(as_type<half2>(_2472._m0[_36167].w));
                float2 _36210 = float2(as_type<half2>(_2472._m0[_36171].z));
                float3 _36298 = (((((((float3(float2(as_type<half2>(_2472._m0[_36074].x)), _36183.x) * 0.2820949852466583251953125) + (float3(_36183.y, float2(as_type<half2>(_2472._m0[_36074].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_36074].w)), _36192.x) * _35723)) + (float3(_36192.y, float2(as_type<half2>(_2472._m0[_36167].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_36167].z)), _36201.x) * _35734)) + (float3(_36201.y, float2(as_type<half2>(_2472._m0[_36171].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_36171].y)), _36210.x) * _35748)) + (float3(_36210.y, float2(as_type<half2>(_2472._m0[_36171].w))) * _35754);
                int3 _36326 = min((_35361 + int3(0, 1, 0)), _35787);
                int _36343 = _35617 + ((_36326.x + (_35793 * (_36326.y + (_35797 * _36326.z)))) * 4);
                float3 _36364 = (((((float3(_36326) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _36374 = dot(_36364 * rsqrt(fast::max(dot(_36364, _36364), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                float _36380 = _35839 * _35365.y;
                int _36406 = _36343 + 3;
                float _36392 = ((_36380 * _35844) * ((0.25 * (_36374 * _36374)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36406])[1u])).y > 0.5);
                int _36436 = _36343 + 1;
                int _36440 = _36343 + 2;
                float2 _36452 = float2(as_type<half2>(_2472._m0[_36343].y));
                float2 _36461 = float2(as_type<half2>(_2472._m0[_36436].x));
                float2 _36470 = float2(as_type<half2>(_2472._m0[_36436].w));
                float2 _36479 = float2(as_type<half2>(_2472._m0[_36440].z));
                float3 _36567 = (((((((float3(float2(as_type<half2>(_2472._m0[_36343].x)), _36452.x) * 0.2820949852466583251953125) + (float3(_36452.y, float2(as_type<half2>(_2472._m0[_36343].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_36343].w)), _36461.x) * _35723)) + (float3(_36461.y, float2(as_type<half2>(_2472._m0[_36436].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_36436].z)), _36470.x) * _35734)) + (float3(_36470.y, float2(as_type<half2>(_2472._m0[_36440].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_36440].y)), _36479.x) * _35748)) + (float3(_36479.y, float2(as_type<half2>(_2472._m0[_36440].w))) * _35754);
                int3 _36595 = min((_35361 + int3(1, 1, 0)), _35787);
                int _36612 = _35617 + ((_36595.x + (_35793 * (_36595.y + (_35797 * _36595.z)))) * 4);
                float3 _36633 = (((((float3(_36595) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _36643 = dot(_36633 * rsqrt(fast::max(dot(_36633, _36633), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                float _36649 = _35365.x * _35365.y;
                int _36675 = _36612 + 3;
                float _36661 = ((_36649 * _35844) * ((0.25 * (_36643 * _36643)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36675])[1u])).y > 0.5);
                int _36705 = _36612 + 1;
                int _36709 = _36612 + 2;
                float2 _36721 = float2(as_type<half2>(_2472._m0[_36612].y));
                float2 _36730 = float2(as_type<half2>(_2472._m0[_36705].x));
                float2 _36739 = float2(as_type<half2>(_2472._m0[_36705].w));
                float2 _36748 = float2(as_type<half2>(_2472._m0[_36709].z));
                float3 _36836 = (((((((float3(float2(as_type<half2>(_2472._m0[_36612].x)), _36721.x) * 0.2820949852466583251953125) + (float3(_36721.y, float2(as_type<half2>(_2472._m0[_36612].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_36612].w)), _36730.x) * _35723)) + (float3(_36730.y, float2(as_type<half2>(_2472._m0[_36705].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_36705].z)), _36739.x) * _35734)) + (float3(_36739.y, float2(as_type<half2>(_2472._m0[_36709].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_36709].y)), _36748.x) * _35748)) + (float3(_36748.y, float2(as_type<half2>(_2472._m0[_36709].w))) * _35754);
                int3 _36864 = min((_35361 + int3(0, 0, 1)), _35787);
                int _36881 = _35617 + ((_36864.x + (_35793 * (_36864.y + (_35797 * _36864.z)))) * 4);
                float3 _36902 = (((((float3(_36864) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _36912 = dot(_36902 * rsqrt(fast::max(dot(_36902, _36902), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                int _36944 = _36881 + 3;
                float _36930 = ((_35842 * _35365.z) * ((0.25 * (_36912 * _36912)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36944])[1u])).y > 0.5);
                int _36974 = _36881 + 1;
                int _36978 = _36881 + 2;
                float2 _36990 = float2(as_type<half2>(_2472._m0[_36881].y));
                float2 _36999 = float2(as_type<half2>(_2472._m0[_36974].x));
                float2 _37008 = float2(as_type<half2>(_2472._m0[_36974].w));
                float2 _37017 = float2(as_type<half2>(_2472._m0[_36978].z));
                float3 _37105 = (((((((float3(float2(as_type<half2>(_2472._m0[_36881].x)), _36990.x) * 0.2820949852466583251953125) + (float3(_36990.y, float2(as_type<half2>(_2472._m0[_36881].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_36881].w)), _36999.x) * _35723)) + (float3(_36999.y, float2(as_type<half2>(_2472._m0[_36974].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_36974].z)), _37008.x) * _35734)) + (float3(_37008.y, float2(as_type<half2>(_2472._m0[_36978].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_36978].y)), _37017.x) * _35748)) + (float3(_37017.y, float2(as_type<half2>(_2472._m0[_36978].w))) * _35754);
                float4 _35432 = (((float4((_36029 + (float3(float2(as_type<half2>(_2472._m0[_35868].x)), float2(as_type<half2>(_2472._m0[_35868].y)).x) * _35768)) * _35854, _35854) + float4((_36298 + (float3(float2(as_type<half2>(_2472._m0[_36137].x)), float2(as_type<half2>(_2472._m0[_36137].y)).x) * _35768)) * _36123, _36123)) + float4((_36567 + (float3(float2(as_type<half2>(_2472._m0[_36406].x)), float2(as_type<half2>(_2472._m0[_36406].y)).x) * _35768)) * _36392, _36392)) + float4((_36836 + (float3(float2(as_type<half2>(_2472._m0[_36675].x)), float2(as_type<half2>(_2472._m0[_36675].y)).x) * _35768)) * _36661, _36661)) + float4((_37105 + (float3(float2(as_type<half2>(_2472._m0[_36944].x)), float2(as_type<half2>(_2472._m0[_36944].y)).x) * _35768)) * _36930, _36930);
                int3 _37133 = min((_35361 + int3(1, 0, 1)), _35787);
                int _37150 = _35617 + ((_37133.x + (_35793 * (_37133.y + (_35797 * _37133.z)))) * 4);
                float3 _37171 = (((((float3(_37133) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _37181 = dot(_37171 * rsqrt(fast::max(dot(_37171, _37171), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                int _37213 = _37150 + 3;
                float _37199 = ((_36111 * _35365.z) * ((0.25 * (_37181 * _37181)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37213])[1u])).y > 0.5);
                int _37243 = _37150 + 1;
                int _37247 = _37150 + 2;
                float2 _37259 = float2(as_type<half2>(_2472._m0[_37150].y));
                float2 _37268 = float2(as_type<half2>(_2472._m0[_37243].x));
                float2 _37277 = float2(as_type<half2>(_2472._m0[_37243].w));
                float2 _37286 = float2(as_type<half2>(_2472._m0[_37247].z));
                float3 _37374 = (((((((float3(float2(as_type<half2>(_2472._m0[_37150].x)), _37259.x) * 0.2820949852466583251953125) + (float3(_37259.y, float2(as_type<half2>(_2472._m0[_37150].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_37150].w)), _37268.x) * _35723)) + (float3(_37268.y, float2(as_type<half2>(_2472._m0[_37243].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_37243].z)), _37277.x) * _35734)) + (float3(_37277.y, float2(as_type<half2>(_2472._m0[_37247].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_37247].y)), _37286.x) * _35748)) + (float3(_37286.y, float2(as_type<half2>(_2472._m0[_37247].w))) * _35754);
                int3 _37402 = min((_35361 + int3(0, 1, 1)), _35787);
                int _37419 = _35617 + ((_37402.x + (_35793 * (_37402.y + (_35797 * _37402.z)))) * 4);
                float3 _37440 = (((((float3(_37402) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _37450 = dot(_37440 * rsqrt(fast::max(dot(_37440, _37440), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                int _37482 = _37419 + 3;
                float _37468 = ((_36380 * _35365.z) * ((0.25 * (_37450 * _37450)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37482])[1u])).y > 0.5);
                int _37512 = _37419 + 1;
                int _37516 = _37419 + 2;
                float2 _37528 = float2(as_type<half2>(_2472._m0[_37419].y));
                float2 _37537 = float2(as_type<half2>(_2472._m0[_37512].x));
                float2 _37546 = float2(as_type<half2>(_2472._m0[_37512].w));
                float2 _37555 = float2(as_type<half2>(_2472._m0[_37516].z));
                float3 _37643 = (((((((float3(float2(as_type<half2>(_2472._m0[_37419].x)), _37528.x) * 0.2820949852466583251953125) + (float3(_37528.y, float2(as_type<half2>(_2472._m0[_37419].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_37419].w)), _37537.x) * _35723)) + (float3(_37537.y, float2(as_type<half2>(_2472._m0[_37512].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_37512].z)), _37546.x) * _35734)) + (float3(_37546.y, float2(as_type<half2>(_2472._m0[_37516].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_37516].y)), _37555.x) * _35748)) + (float3(_37555.y, float2(as_type<half2>(_2472._m0[_37516].w))) * _35754);
                int3 _37671 = min((_35361 + int3(1)), _35787);
                int _37688 = _35617 + ((_37671.x + (_35793 * (_37671.y + (_35797 * _37671.z)))) * 4);
                float3 _37709 = (((((float3(_37671) + float3(0.5)) / _35313) * _35302) * 2.0) - _35302) - _35540;
                float _37719 = dot(_37709 * rsqrt(fast::max(dot(_37709, _37709), 1.0000000133514319600180897396058e-10)), _35640) + 1.0;
                int _37751 = _37688 + 3;
                float _37737 = ((_36649 * _35365.z) * ((0.25 * (_37719 * _37719)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37751])[1u])).y > 0.5);
                int _37781 = _37688 + 1;
                int _37785 = _37688 + 2;
                float2 _37797 = float2(as_type<half2>(_2472._m0[_37688].y));
                float2 _37806 = float2(as_type<half2>(_2472._m0[_37781].x));
                float2 _37815 = float2(as_type<half2>(_2472._m0[_37781].w));
                float2 _37824 = float2(as_type<half2>(_2472._m0[_37785].z));
                float3 _37912 = (((((((float3(float2(as_type<half2>(_2472._m0[_37688].x)), _37797.x) * 0.2820949852466583251953125) + (float3(_37797.y, float2(as_type<half2>(_2472._m0[_37688].z))) * _35720)) + (float3(float2(as_type<half2>(_2472._m0[_37688].w)), _37806.x) * _35723)) + (float3(_37806.y, float2(as_type<half2>(_2472._m0[_37781].y))) * _35726)) + (float3(float2(as_type<half2>(_2472._m0[_37781].z)), _37815.x) * _35734)) + (float3(_37815.y, float2(as_type<half2>(_2472._m0[_37785].x))) * _35740)) + (float3(float2(as_type<half2>(_2472._m0[_37785].y)), _37824.x) * _35748)) + (float3(_37824.y, float2(as_type<half2>(_2472._m0[_37785].w))) * _35754);
                float4 _35471 = ((_35432 + float4((_37374 + (float3(float2(as_type<half2>(_2472._m0[_37213].x)), float2(as_type<half2>(_2472._m0[_37213].y)).x) * _35768)) * _37199, _37199)) + float4((_37643 + (float3(float2(as_type<half2>(_2472._m0[_37482].x)), float2(as_type<half2>(_2472._m0[_37482].y)).x) * _35768)) * _37468, _37468)) + float4((_37912 + (float3(float2(as_type<half2>(_2472._m0[_37751].x)), float2(as_type<half2>(_2472._m0[_37751].y)).x) * _35768)) * _37737, _37737);
                float _35475 = _35471.w;
                float3 _44726;
                if (_35475 > 9.9999997473787516355514526367188e-06)
                {
                    _44726 = mix(_43818, (fast::max(_35471.xyz, float3(0.0)) / float3(_35475)) * _35611.z, float3(_44371));
                }
                else
                {
                    _44726 = _43818;
                }
                _44725 = _44726;
            }
            _43819 = _43818;
        }
        else
        {
            _43819 = _43814;
        }
        _44026 = _43819 * _42113;
    }
    else
    {
        _44026 = mix(mix(_43385, _42055, float3(_4063._m1.y)) + ((_4063._m5.xyz * _8028.xyz) * (float3(1.0) + in.m_7629.yzw)), _487._m7.xyz, float3(_43595));
    }
    float3 _44066;
    if (_487._m33.w > 0.5)
    {
        _44066 = _44026 / (float3(1.0) + _44026);
    }
    else
    {
        _44066 = _44026;
    }
    bool _8171 = _4991._m1.w > 0.5;
    bool _8177;
    if (_8171)
    {
        _8177 = _487._m33.w < 0.5;
    }
    else
    {
        _8177 = _8171;
    }
    float _44067;
    if (_8177)
    {
        _44067 = (-1.0) - fast::max(dot(_44031 * (1.0 - _43595), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _44067 = (in.m_7310.w * _4063._m0.w) * _40951.w;
    }
    out.m_8194 = float4(_44066, _44067);
    float2 _44370;
    do
    {
        if (in.m_8204.w <= 0.0)
        {
            _44370 = float2(0.0);
            break;
        }
        _44370 = ((in.m_8204.xy / float2(in.m_8204.w)) - (in.m_8203.xy / float2(in.m_8203.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_8202 = _44370;
    return out;
}

