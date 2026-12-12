// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 2a2b36336b3852a4
// glsl-fnv1a64: cb0126831d9ecb2b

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

struct _385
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

struct _1510
{
    uint _m0[1];
};

struct _1772
{
    uint _m0[1];
};

struct _2378
{
    uint4 _m0[1];
};

struct _3968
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

struct _4648
{
    float4 _m0[1024];
};

struct _4682
{
    float4 _m0[1024];
};

struct _4690
{
    float4 _m0[1024];
};

struct _4782
{
    uint4 _m0[1024];
};

struct _4803
{
    uint4 _m0[1024];
};

constant float3 _26100 = {};
constant float2 _26138 = {};
constant float4 _26153 = {};

constant spvUnsafeArray<float3, 4> _991 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1308 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1317 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2451 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3682 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_6375 [[color(0)]];
    float2 m_6383 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4657 [[user(locn0)]];
    float3 m_4039 [[user(locn1)]];
    float2 m_5022 [[user(locn2)]];
    float4 m_5055 [[user(locn3)]];
    float3 m_4072 [[user(locn4)]];
    float4 m_5375 [[user(locn5)]];
    float4 m_6384 [[user(locn6)]];
    float4 m_6385 [[user(locn7)]];
    float4 m_4044 [[user(locn8)]];
    float3 m_4178 [[user(locn11)]];
    float3 m_4180 [[user(locn12)]];
    float3 m_4182 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3968& _3970 [[buffer(2)]], constant _4648& _4650 [[buffer(3)]], constant _4682& _4684 [[buffer(4)]], constant _4690& _4692 [[buffer(5)]], constant _4782& _4784 [[buffer(6)]], constant _4803& _4805 [[buffer(7)]], constant _385& _387 [[buffer(15)]], const device _2378& _2380 [[buffer(21)]], const device _1510& _1512 [[buffer(22)]], const device _1772& _1774 [[buffer(24)]], texture2d<float> _407 [[texture(0)]], texture2d<float> _5046 [[texture(1)]], texture2d<float> _5454 [[texture(2)]], texture2d<float> _4433 [[texture(3)]], texture2d<float> _4969 [[texture(4)]], texture2d<float> _6228 [[texture(5)]], texture2d<float> _3625 [[texture(6)]], texture2d<float> _3726 [[texture(7)]], sampler _407Smplr [[sampler(0)]], sampler _3627 [[sampler(1)]], sampler _3728 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5036 = float2(dot(_3970._m2.xy, in.m_5022) + _3970._m2.z, dot(_3970._m3.xy, in.m_5022) + _3970._m3.z);
    bool _5040 = _3970._m7.x > 0.0;
    float4 _26069;
    float3 _26087;
    float3 _26107;
    float2 _26126;
    float4 _26145;
    float2 _26170;
    float4 _26190;
    float2 _26217;
    float4 _26239;
    if (_5040)
    {
        float3 _6513 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * fast::normalize(in.m_4039));
        float3 _6519 = fast::max(abs(_6513) - float3(0.5), float3(0.0));
        float3 _6522 = _6519 * _6519;
        float3 _6534 = _6522 / float3(fast::max((_6522.x + _6522.y) + _6522.z, 9.9999999392252902907785028219223e-09));
        float3 _6537 = in.m_4072 * _3970._m7.x;
        float3 _6539 = dfdx(in.m_4072);
        float3 _6541 = _6539 * _3970._m7.x;
        float3 _6543 = dfdy(in.m_4072);
        float3 _6545 = _6543 * _3970._m7.x;
        bool _6604 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float2 _26057;
        if (_6604)
        {
            _26057 = _6537.yz;
        }
        else
        {
            _26057 = float2(_6537.z, -_6537.y);
        }
        float2 _6553 = _26057 + _3970._m7.zw;
        bool _6621 = _3970._m7.y > 1.5;
        float2 _26058;
        if (_6621)
        {
            _26058 = _6537.zx;
        }
        else
        {
            _26058 = _6537.xz;
        }
        float2 _6558 = _26058 + _3970._m7.zw;
        float2 _26059;
        if (_6604)
        {
            _26059 = _6537.yx;
        }
        else
        {
            _26059 = float2(_6537.x, -_6537.y);
        }
        float2 _6563 = _26059 + _3970._m7.zw;
        float2 _26060;
        if (_6604)
        {
            _26060 = _6541.yz;
        }
        else
        {
            _26060 = float2(_6541.z, -_6541.y);
        }
        float2 _26061;
        if (_6604)
        {
            _26061 = _6545.yz;
        }
        else
        {
            _26061 = float2(_6545.z, -_6545.y);
        }
        float4 _6574 = float4(_26060, _26061);
        float2 _26062;
        if (_6621)
        {
            _26062 = _6541.zx;
        }
        else
        {
            _26062 = _6541.xz;
        }
        float2 _26063;
        if (_6621)
        {
            _26063 = _6545.zx;
        }
        else
        {
            _26063 = _6545.xz;
        }
        float4 _6585 = float4(_26062, _26063);
        float2 _26064;
        if (_6604)
        {
            _26064 = _6541.yx;
        }
        else
        {
            _26064 = float2(_6541.x, -_6541.y);
        }
        float2 _26065;
        if (_6604)
        {
            _26065 = _6545.yx;
        }
        else
        {
            _26065 = float2(_6545.x, -_6545.y);
        }
        float4 _6596 = float4(_26064, _26065);
        float _6760 = _6534.x;
        float4 _26066;
        if (_6760 > 0.0)
        {
            _26066 = _5046.sample(_3627, _6553, gradient2d(_6574.xy, _6574.zw)) * _6760;
        }
        else
        {
            _26066 = float4(0.0);
        }
        float _6779 = _6534.y;
        float4 _26067;
        if (_6779 > 0.0)
        {
            _26067 = _26066 + (_5046.sample(_3627, _6558, gradient2d(_6585.xy, _6585.zw)) * _6779);
        }
        else
        {
            _26067 = _26066;
        }
        float _6798 = _6534.z;
        float4 _26068;
        if (_6798 > 0.0)
        {
            _26068 = _26067 + (_5046.sample(_3627, _6563, gradient2d(_6596.xy, _6596.zw)) * _6798);
        }
        else
        {
            _26068 = _26067;
        }
        _26239 = _6596;
        _26217 = _6563;
        _26190 = _6585;
        _26170 = _6558;
        _26145 = _6574;
        _26126 = _6553;
        _26107 = _6534;
        _26087 = _6513;
        _26069 = _26068;
    }
    else
    {
        _26239 = _26153;
        _26217 = _26138;
        _26190 = _26153;
        _26170 = _26138;
        _26145 = _26153;
        _26126 = _26138;
        _26107 = _26100;
        _26087 = _26100;
        _26069 = _5046.sample(_3627, _5036);
    }
    float3 _5064 = (in.m_5055.xyz * _3970._m0.xyz) * _26069.xyz;
    float3 _26072;
    if (_3970._m1.x > 0.5)
    {
        float2 _5085 = floor(in.m_4657.xz * float2(0.5));
        _26072 = _5064 * ((mod(abs(_5085.x + _5085.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _26072 = _5064;
    }
    float3 _26444;
    float _27033;
    float2 _27107;
    if (_3970._m3.w > 0.5)
    {
        float3 _6875;
        float2 _6882;
        float _26070;
        do
        {
            float3 _6846 = float4(_3970._m2.w, _3970._m3.w, 0.0, 0.0).xyy;
            float3 _6849 = floor(_6846 * float3(1.52587890625e-05));
            float3 _6854 = _6846 - (_6849 * 65536.0);
            float3 _6857 = floor(_6854 * float3(0.00390625));
            float3 _6865 = _6854 - (_6857 * 256.0);
            _6875 = (float3(_6865.x, _6857.x, _6849.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6882 = float2(_6865.y, _6857.y) * float2(0.0039215688593685626983642578125);
            float _6885 = _6849.y - 128.0;
            float _6891 = floor(_6885 * 0.03125) * 0.3333333432674407958984375;
            float3 _6897 = fast::normalize(in.m_4039);
            float _6901 = dot(_6897, in.m_4044.xyz);
            float _6913 = (_6901 / fast::max(length(in.m_4044.xyz - (_6897 * _6901)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6913) < (-2.0))
            {
                _26070 = 0.0;
                break;
            }
            float3 _6921 = in.m_4072 * (4.0 * exp2(mod(_6885, 32.0) * 0.3333333432674407958984375));
            float3 _6965 = floor(_6921);
            float3 _6968 = _6921 - _6965;
            float3 _6976 = (_6968 * _6968) * (float3(3.0) - (_6968 * 2.0));
            uint3 _7043 = uint3(int3(_6965));
            uint _7056 = (((_7043.x * 1597334677u) ^ (_7043.y * 3812015801u)) ^ (_7043.z * 2798796415u)) * 1597334677u;
            uint3 _7071 = uint3(int3(_6965 + float3(1.0, 0.0, 0.0)));
            uint _7084 = (((_7071.x * 1597334677u) ^ (_7071.y * 3812015801u)) ^ (_7071.z * 2798796415u)) * 1597334677u;
            float _6985 = _6976.x;
            uint3 _7099 = uint3(int3(_6965 + float3(0.0, 1.0, 0.0)));
            uint _7112 = (((_7099.x * 1597334677u) ^ (_7099.y * 3812015801u)) ^ (_7099.z * 2798796415u)) * 1597334677u;
            uint3 _7127 = uint3(int3(_6965 + float3(1.0, 1.0, 0.0)));
            uint _7140 = (((_7127.x * 1597334677u) ^ (_7127.y * 3812015801u)) ^ (_7127.z * 2798796415u)) * 1597334677u;
            float _7001 = _6976.y;
            uint3 _7155 = uint3(int3(_6965 + float3(0.0, 0.0, 1.0)));
            uint _7168 = (((_7155.x * 1597334677u) ^ (_7155.y * 3812015801u)) ^ (_7155.z * 2798796415u)) * 1597334677u;
            uint3 _7183 = uint3(int3(_6965 + float3(1.0, 0.0, 1.0)));
            uint _7196 = (((_7183.x * 1597334677u) ^ (_7183.y * 3812015801u)) ^ (_7183.z * 2798796415u)) * 1597334677u;
            uint3 _7211 = uint3(int3(_6965 + float3(0.0, 1.0, 1.0)));
            uint _7224 = (((_7211.x * 1597334677u) ^ (_7211.y * 3812015801u)) ^ (_7211.z * 2798796415u)) * 1597334677u;
            uint3 _7239 = uint3(int3(_6965 + float3(1.0)));
            uint _7252 = (((_7239.x * 1597334677u) ^ (_7239.y * 3812015801u)) ^ (_7239.z * 2798796415u)) * 1597334677u;
            float3 _6927 = (_6921 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7278 = floor(_6927);
            float3 _7281 = _6927 - _7278;
            float3 _7289 = (_7281 * _7281) * (float3(3.0) - (_7281 * 2.0));
            uint3 _7356 = uint3(int3(_7278));
            uint _7369 = (((_7356.x * 1597334677u) ^ (_7356.y * 3812015801u)) ^ (_7356.z * 2798796415u)) * 1597334677u;
            uint3 _7384 = uint3(int3(_7278 + float3(1.0, 0.0, 0.0)));
            uint _7397 = (((_7384.x * 1597334677u) ^ (_7384.y * 3812015801u)) ^ (_7384.z * 2798796415u)) * 1597334677u;
            float _7298 = _7289.x;
            uint3 _7412 = uint3(int3(_7278 + float3(0.0, 1.0, 0.0)));
            uint _7425 = (((_7412.x * 1597334677u) ^ (_7412.y * 3812015801u)) ^ (_7412.z * 2798796415u)) * 1597334677u;
            uint3 _7440 = uint3(int3(_7278 + float3(1.0, 1.0, 0.0)));
            uint _7453 = (((_7440.x * 1597334677u) ^ (_7440.y * 3812015801u)) ^ (_7440.z * 2798796415u)) * 1597334677u;
            float _7314 = _7289.y;
            uint3 _7468 = uint3(int3(_7278 + float3(0.0, 0.0, 1.0)));
            uint _7481 = (((_7468.x * 1597334677u) ^ (_7468.y * 3812015801u)) ^ (_7468.z * 2798796415u)) * 1597334677u;
            uint3 _7496 = uint3(int3(_7278 + float3(1.0, 0.0, 1.0)));
            uint _7509 = (((_7496.x * 1597334677u) ^ (_7496.y * 3812015801u)) ^ (_7496.z * 2798796415u)) * 1597334677u;
            uint3 _7524 = uint3(int3(_7278 + float3(0.0, 1.0, 1.0)));
            uint _7537 = (((_7524.x * 1597334677u) ^ (_7524.y * 3812015801u)) ^ (_7524.z * 2798796415u)) * 1597334677u;
            uint3 _7552 = uint3(int3(_7278 + float3(1.0)));
            uint _7565 = (((_7552.x * 1597334677u) ^ (_7552.y * 3812015801u)) ^ (_7552.z * 2798796415u)) * 1597334677u;
            float _6932 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6891);
            float _6936 = ((mix(mix(mix(float((_7056 ^ (_7056 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7084 ^ (_7084 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6985), mix(float((_7112 ^ (_7112 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7140 ^ (_7140 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6985), _7001), mix(mix(float((_7168 ^ (_7168 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7196 ^ (_7196 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6985), mix(float((_7224 ^ (_7224 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7252 ^ (_7252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6985), _7001), _6976.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7369 ^ (_7369 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7397 ^ (_7397 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7298), mix(float((_7425 ^ (_7425 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7453 ^ (_7453 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7298), _7314), mix(mix(float((_7481 ^ (_7481 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7509 ^ (_7509 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7298), mix(float((_7537 ^ (_7537 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7565 ^ (_7565 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7298), _7314), _7289.z) * 0.3499999940395355224609375)) - 0.5;
            _26070 = smoothstep(-_6932, _6932, (_6913 + (-24.450000762939453125)) + (_6936 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6891)));
            break;
        } while(false);
        _27107 = _6882;
        _27033 = _26070;
        _26444 = mix(_26072, (in.m_5055.xyz * _6875) * mix(float3(1.0), _26069.xyz * 2.0, float3(0.5)), float3(_26070));
    }
    else
    {
        _27107 = float2(0.0);
        _27033 = 0.0;
        _26444 = _26072;
    }
    float3 _5127 = fast::normalize(in.m_4039);
    bool _5131 = _3970._m6.w < (-0.5);
    float3 _26076;
    float3 _26084;
    float4 _26916;
    if (_5131)
    {
        float4 _5141 = _4969.sample(_3627, in.m_5022);
        float3 _5151 = in.m_4044.xyz - (_5127 * dot(_5127, in.m_4044.xyz));
        float3 _26075;
        if (dot(_5151, _5151) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5159 = fast::normalize(_5151);
            _26075 = fast::normalize(((_5159 * ((_5141.x * 2.0) - 1.0)) + ((cross(_5127, _5159) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * ((_5141.y * 2.0) - 1.0))) + (_5127 * ((_5141.z * 2.0) - 1.0)));
        }
        else
        {
            _26075 = _5127;
        }
        float3 _26102;
        if (_5040)
        {
            _26102 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * _26075);
        }
        else
        {
            _26102 = _26087;
        }
        _26916 = _5141;
        _26084 = _26102;
        _26076 = _26075;
    }
    else
    {
        _26916 = float4(0.5, 0.5, 1.0, 1.0);
        _26084 = _26087;
        _26076 = _5127;
    }
    bool _5215 = _3970._m6.y > 0.5;
    float3 _26262;
    if (_5215 && _5040)
    {
        bool _7612 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float3 _7615 = sign(_26084 + float3(9.9999999747524270787835121154785e-07));
        float3 _26208;
        if (_26107.x > 0.0)
        {
            bool3 _7621 = bool3(_7612);
            float3 _7622 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7621);
            float3 _7625 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7621);
            float3 _7630 = float3(_7615.x, 0.0, 0.0);
            float4 _7743 = _4433.sample(_3627, _26126, gradient2d(_26145.xy, _26145.zw));
            float3 _26158;
            if (_3970._m6.z > 0.5)
            {
                float2 _26157;
                if (_3970._m6.z > 1.5)
                {
                    _26157 = _7743.xw;
                }
                else
                {
                    _26157 = _7743.xy;
                }
                float2 _7805 = (_26157 * 2.0) - float2(1.0);
                _26158 = float3(_7805, sqrt(fast::clamp(1.0 - dot(_7805, _7805), 0.0, 1.0)));
            }
            else
            {
                _26158 = (_7743.xyz * 2.0) - float3(1.0);
            }
            float2 _7827 = _26158.xy * _3970._m4.z;
            float3 _24586 = _26158;
            _24586.x = _7827.x;
            _24586.y = _7827.y;
            float3 _7755 = float3(dot(_26084, _7622), dot(_26084, _7625), dot(_26084, _7630)) + float3(0.0, 0.0, 1.0);
            float3 _7757 = _24586 * float3(-1.0, -1.0, 1.0);
            float3 _7768 = ((_7755 * dot(_7755, _7757)) / float3(_7755.z)) - _7757;
            _26208 = (((_7622 * _7768.x) + (_7625 * _7768.y)) + (_7630 * _7768.z)) * _26107.x;
        }
        else
        {
            _26208 = float3(0.0);
        }
        float3 _26257;
        if (_26107.y > 0.0)
        {
            bool3 _7646 = bool3(_3970._m7.y > 1.5);
            float3 _7647 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7646);
            float3 _7651 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7646);
            float3 _7656 = float3(0.0, _7615.y, 0.0);
            float4 _7848 = _4433.sample(_3627, _26170, gradient2d(_26190.xy, _26190.zw));
            float3 _26202;
            if (_3970._m6.z > 0.5)
            {
                float2 _26201;
                if (_3970._m6.z > 1.5)
                {
                    _26201 = _7848.xw;
                }
                else
                {
                    _26201 = _7848.xy;
                }
                float2 _7910 = (_26201 * 2.0) - float2(1.0);
                _26202 = float3(_7910, sqrt(fast::clamp(1.0 - dot(_7910, _7910), 0.0, 1.0)));
            }
            else
            {
                _26202 = (_7848.xyz * 2.0) - float3(1.0);
            }
            float2 _7932 = _26202.xy * _3970._m4.z;
            float3 _24597 = _26202;
            _24597.x = _7932.x;
            _24597.y = _7932.y;
            float3 _7860 = float3(dot(_26084, _7647), dot(_26084, _7651), dot(_26084, _7656)) + float3(0.0, 0.0, 1.0);
            float3 _7862 = _24597 * float3(-1.0, -1.0, 1.0);
            float3 _7873 = ((_7860 * dot(_7860, _7862)) / float3(_7860.z)) - _7862;
            _26257 = _26208 + ((((_7647 * _7873.x) + (_7651 * _7873.y)) + (_7656 * _7873.z)) * _26107.y);
        }
        else
        {
            _26257 = _26208;
        }
        float3 _26258;
        if (_26107.z > 0.0)
        {
            bool3 _7671 = bool3(_7612);
            float3 _7672 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7671);
            float3 _7675 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7671);
            float3 _7680 = float3(0.0, 0.0, _7615.z);
            float4 _7953 = _4433.sample(_3627, _26217, gradient2d(_26239.xy, _26239.zw));
            float3 _26251;
            if (_3970._m6.z > 0.5)
            {
                float2 _26250;
                if (_3970._m6.z > 1.5)
                {
                    _26250 = _7953.xw;
                }
                else
                {
                    _26250 = _7953.xy;
                }
                float2 _8015 = (_26250 * 2.0) - float2(1.0);
                _26251 = float3(_8015, sqrt(fast::clamp(1.0 - dot(_8015, _8015), 0.0, 1.0)));
            }
            else
            {
                _26251 = (_7953.xyz * 2.0) - float3(1.0);
            }
            float2 _8037 = _26251.xy * _3970._m4.z;
            float3 _24608 = _26251;
            _24608.x = _8037.x;
            _24608.y = _8037.y;
            float3 _7965 = float3(dot(_26084, _7672), dot(_26084, _7675), dot(_26084, _7680)) + float3(0.0, 0.0, 1.0);
            float3 _7967 = _24608 * float3(-1.0, -1.0, 1.0);
            float3 _7978 = ((_7965 * dot(_7965, _7967)) / float3(_7965.z)) - _7967;
            _26258 = _26257 + ((((_7672 * _7978.x) + (_7675 * _7978.y)) + (_7680 * _7978.z)) * _26107.z);
        }
        else
        {
            _26258 = _26257;
        }
        float3 _7701 = cross(in.m_4178, in.m_4180);
        _26262 = fast::normalize((float3x3(cross(in.m_4180, in.m_4182), cross(in.m_4182, in.m_4178), _7701) * _26258) * ((dot(_7701, in.m_4182) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _26263;
        if (_5215)
        {
            float3 _5236 = in.m_4044.xyz - (_26076 * dot(_26076, in.m_4044.xyz));
            float3 _26264;
            if (dot(_5236, _5236) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5244 = fast::normalize(_5236);
                float4 _5259 = _4433.sample(_3627, _5036);
                float3 _26079;
                if (_3970._m6.z > 0.5)
                {
                    float2 _26078;
                    if (_3970._m6.z > 1.5)
                    {
                        _26078 = _5259.xw;
                    }
                    else
                    {
                        _26078 = _5259.xy;
                    }
                    float2 _5280 = (_26078 * 2.0) - float2(1.0);
                    _26079 = float3(_5280, sqrt(fast::clamp(1.0 - dot(_5280, _5280), 0.0, 1.0)));
                }
                else
                {
                    _26079 = (_5259.xyz * 2.0) - float3(1.0);
                }
                float2 _5302 = _26079.xy * _3970._m4.z;
                _26264 = fast::normalize(((_5244 * _5302.x) + ((cross(_26076, _5244) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * _5302.y)) + (_26076 * _26079.z));
            }
            else
            {
                _26264 = _26076;
            }
            _26263 = _26264;
        }
        else
        {
            _26263 = _26076;
        }
        _26262 = _26263;
    }
    bool _5325 = _3970._m5.w > 0.5;
    float _26259;
    if (_5325)
    {
        _26259 = fast::clamp(_3970._m1.z, 0.0, 1.0);
    }
    else
    {
        _26259 = 0.0;
    }
    bool _5343;
    if (_5325)
    {
        _5343 = !gl_FrontFacing;
    }
    else
    {
        _5343 = _5325;
    }
    float3 _26374;
    if (_5343 && (_26259 <= 0.0))
    {
        _26374 = -_26262;
    }
    else
    {
        _26374 = _26262;
    }
    float3 _5355 = fast::normalize(_387._m4.xyz);
    float3 _5361 = _387._m6.xyz - in.m_4657;
    float3 _5362 = fast::normalize(_5361);
    float3 _5367 = fast::normalize(_5355 + _5362);
    float3 _5373 = _5127 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5378 = in.m_5375.x > 0.5;
    float3 _27174;
    float _27226;
    if ((_387._m5.w > 0.5) && _5378)
    {
        float _8079;
        float _26342;
        float3 _26343;
        do
        {
            int _8071 = int(_387._m21.x);
            _8079 = dot(_387._m20.xyz, in.m_4657) + _387._m20.w;
            int _26265;
            _26265 = 0;
            for (;;)
            {
                bool _8085 = _26265 < (_8071 - 1);
                bool _8093;
                if (_8085)
                {
                    _8093 = _8079 > _387._m16[_26265];
                }
                else
                {
                    _8093 = _8085;
                }
                if (_8093)
                {
                    _26265++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8079 > _387._m16[_26265])
            {
                _26343 = float3(1.0);
                _26342 = 1.0;
                break;
            }
            float _8214;
            bool _8215;
            float _8111 = dot(_5373, _5355);
            float _8117 = sqrt(fast::max(1.0 - (_8111 * _8111), 0.0));
            float _26267;
            do
            {
                _8214 = _387._m25.z;
                _8215 = _8214 <= 0.0;
                if (_8215)
                {
                    _26267 = _387._m22.z;
                    break;
                }
                _26267 = fast::max(_387._m25.w * (length(float3(_387._m14[_26265][0].x, _387._m14[_26265][1].x, _387._m14[_26265][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                break;
            } while(false);
            float _26285;
            do
            {
                float4 _8272 = _387._m14[_26265] * float4(in.m_4657 + (_5373 * (_387._m18[_26265] * (1.0 + (_26267 * _8117)))), 1.0);
                float _8275 = _8272.x;
                bool _8276 = _8275 < 0.0;
                bool _8283;
                if (!_8276)
                {
                    _8283 = _8275 > 1.0;
                }
                else
                {
                    _8283 = _8276;
                }
                bool _8290;
                if (!_8283)
                {
                    _8290 = _8272.y < 0.0;
                }
                else
                {
                    _8290 = _8283;
                }
                bool _8297;
                if (!_8290)
                {
                    _8297 = _8272.y > 1.0;
                }
                else
                {
                    _8297 = _8290;
                }
                if (_8297)
                {
                    _26285 = 1.0;
                    break;
                }
                float2 _8310 = float2(float(_26265 & 1), float(_26265 >> 1)) * _387._m23.xy;
                float _8317 = fast::min(_8272.z, 1.0) - _387._m19[_26265];
                float2 _8340 = _8310 + (_8272.xy * _387._m23.xy);
                float2 _8353 = _387._m22.xy * 0.5;
                float4 _8366 = float4(_8310 + _8353, (_8310 + _387._m23.xy) - _8353);
                float _26283;
                do
                {
                    int _8383 = int(_8214);
                    if (_8383 > 0)
                    {
                        float2 _8417 = _387._m22.xy * _26267;
                        float _8419 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8427 = 1.0 / float(_8383);
                        float _26281;
                        float _26282;
                        float2 _26284;
                        _26284 = float2(cos(_8419), sin(_8419));
                        _26282 = 0.0;
                        _26281 = 0.0;
                        for (int _26280 = 0; _26280 < _8383; )
                        {
                            float _8438 = (float(_26280) + 0.5) * _8427;
                            float _8445 = 1.0 - (0.5 * _8438);
                            float2 _8455 = fast::clamp(_8340 + ((_26284 * sqrt(_8438)) * _8417), _8366.xy, _8366.zw);
                            _26284 = float2((_26284.x * (-0.7373688220977783203125)) - (_26284.y * 0.675490319728851318359375), (_26284.x * 0.675490319728851318359375) + (_26284.y * (-0.7373688220977783203125)));
                            _26282 += _8445;
                            _26281 += (_8445 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8455, _8317).xy, _8317));
                            _26280++;
                            continue;
                        }
                        _26283 = _26281 / _26282;
                        break;
                    }
                    float _26279;
                    do
                    {
                        int _8531 = int(_387._m22.z);
                        if (_8531 <= 0)
                        {
                            _26279 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8340, _8366.xy, _8366.zw), _8317).xy, _8317);
                            break;
                        }
                        float2 _8554 = (_8340 / _387._m22.xy) + float2(0.5);
                        float2 _8555 = floor(_8554);
                        float2 _8560 = _8554 - _8555;
                        float2 _8563 = _8555 - float2(0.5);
                        bool _8567 = _8531 == 1;
                        spvUnsafeArray<float2, 3> _8515;
                        spvUnsafeArray<float2, 3> _8516;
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
                        int _28848 = _8567 ? 2 : 3;
                        int _26269;
                        float _26272;
                        _26272 = 0.0;
                        _26269 = 0;
                        float _26278;
                        for (; _26269 < _28848; _26272 = _26278, _26269++)
                        {
                            _26278 = _26272;
                            for (int _26275 = 0; _26275 < _28848; )
                            {
                                float2 _8659 = fast::clamp(_387._m22.xy * (_8563 + float2(_8516[_26275].x, _8516[_26269].y)), _8366.xy, _8366.zw);
                                _26278 += ((_8515[_26275].x * _8515[_26269].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8659, _8317).xy, _8317));
                                _26275++;
                                continue;
                            }
                        }
                        _26279 = _26272 * (_8567 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _26283 = _26279;
                    break;
                } while(false);
                _26285 = _26283;
                break;
            } while(false);
            float3 _26337;
            float _26340;
            if (_8079 > _387._m17[_26265])
            {
                float _8153 = (_8079 - _387._m17[_26265]) / (_387._m16[_26265] - _387._m17[_26265]);
                int _8155 = _26265 + 1;
                float3 _26338;
                float _26341;
                if (_8155 < _8071)
                {
                    float _26296;
                    do
                    {
                        if (_8215)
                        {
                            _26296 = _387._m22.z;
                            break;
                        }
                        _26296 = fast::max(_387._m25.w * (length(float3(_387._m14[_8155][0].x, _387._m14[_8155][1].x, _387._m14[_8155][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                        break;
                    } while(false);
                    float _26315;
                    do
                    {
                        float4 _8758 = _387._m14[_8155] * float4(in.m_4657 + (_5373 * (_387._m18[_8155] * (1.0 + (_26296 * _8117)))), 1.0);
                        float _8761 = _8758.x;
                        bool _8762 = _8761 < 0.0;
                        bool _8769;
                        if (!_8762)
                        {
                            _8769 = _8761 > 1.0;
                        }
                        else
                        {
                            _8769 = _8762;
                        }
                        bool _8776;
                        if (!_8769)
                        {
                            _8776 = _8758.y < 0.0;
                        }
                        else
                        {
                            _8776 = _8769;
                        }
                        bool _8783;
                        if (!_8776)
                        {
                            _8783 = _8758.y > 1.0;
                        }
                        else
                        {
                            _8783 = _8776;
                        }
                        if (_8783)
                        {
                            _26315 = 1.0;
                            break;
                        }
                        float2 _8796 = float2(float(_8155 & 1), float(_8155 >> 1)) * _387._m23.xy;
                        float _8803 = fast::min(_8758.z, 1.0) - _387._m19[_8155];
                        float2 _8826 = _8796 + (_8758.xy * _387._m23.xy);
                        float2 _8839 = _387._m22.xy * 0.5;
                        float4 _8852 = float4(_8796 + _8839, (_8796 + _387._m23.xy) - _8839);
                        float _26313;
                        do
                        {
                            int _8869 = int(_8214);
                            if (_8869 > 0)
                            {
                                float2 _8903 = _387._m22.xy * _26296;
                                float _8905 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8913 = 1.0 / float(_8869);
                                float _26311;
                                float _26312;
                                float2 _26314;
                                _26314 = float2(cos(_8905), sin(_8905));
                                _26312 = 0.0;
                                _26311 = 0.0;
                                for (int _26310 = 0; _26310 < _8869; )
                                {
                                    float _8924 = (float(_26310) + 0.5) * _8913;
                                    float _8931 = 1.0 - (0.5 * _8924);
                                    float2 _8941 = fast::clamp(_8826 + ((_26314 * sqrt(_8924)) * _8903), _8852.xy, _8852.zw);
                                    _26314 = float2((_26314.x * (-0.7373688220977783203125)) - (_26314.y * 0.675490319728851318359375), (_26314.x * 0.675490319728851318359375) + (_26314.y * (-0.7373688220977783203125)));
                                    _26312 += _8931;
                                    _26311 += (_8931 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8941, _8803).xy, _8803));
                                    _26310++;
                                    continue;
                                }
                                _26313 = _26311 / _26312;
                                break;
                            }
                            float _26309;
                            do
                            {
                                int _9017 = int(_387._m22.z);
                                if (_9017 <= 0)
                                {
                                    _26309 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8826, _8852.xy, _8852.zw), _8803).xy, _8803);
                                    break;
                                }
                                float2 _9040 = (_8826 / _387._m22.xy) + float2(0.5);
                                float2 _9041 = floor(_9040);
                                float2 _9046 = _9040 - _9041;
                                float2 _9049 = _9041 - float2(0.5);
                                bool _9053 = _9017 == 1;
                                spvUnsafeArray<float2, 3> _9001;
                                spvUnsafeArray<float2, 3> _9002;
                                if (_9053)
                                {
                                    float2 _9056 = _9046 * 2.0;
                                    _9001[0] = float2(3.0) - _9056;
                                    _9001[1] = float2(1.0) + _9056;
                                    _9002[0] = ((float2(2.0) - _9046) / _9001[0]) - float2(1.0);
                                    _9002[1] = (_9046 / _9001[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9083 = _9046 * 3.0;
                                    _9001[0] = float2(4.0) - _9083;
                                    _9001[1] = float2(7.0);
                                    _9001[2] = float2(1.0) + _9083;
                                    _9002[0] = ((float2(3.0) - (_9046 * 2.0)) / _9001[0]) - float2(2.0);
                                    _9002[1] = (float2(3.0) + _9046) / _9001[1];
                                    _9002[2] = (_9046 / _9001[2]) + float2(2.0);
                                }
                                int _28850 = _9053 ? 2 : 3;
                                int _26299;
                                float _26302;
                                _26302 = 0.0;
                                _26299 = 0;
                                float _26308;
                                for (; _26299 < _28850; _26302 = _26308, _26299++)
                                {
                                    _26308 = _26302;
                                    for (int _26305 = 0; _26305 < _28850; )
                                    {
                                        float2 _9145 = fast::clamp(_387._m22.xy * (_9049 + float2(_9002[_26305].x, _9002[_26299].y)), _8852.xy, _8852.zw);
                                        _26308 += ((_9001[_26305].x * _9001[_26299].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_9145, _8803).xy, _8803));
                                        _26305++;
                                        continue;
                                    }
                                }
                                _26309 = _26302 * (_9053 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26313 = _26309;
                            break;
                        } while(false);
                        _26315 = _26313;
                        break;
                    } while(false);
                    _26341 = mix(_26285, _26315, _8153);
                    _26338 = mix(_991[_26265], _991[_8155], float3(_8153));
                }
                else
                {
                    _26341 = mix(_26285, 1.0, _8153);
                    _26338 = _991[_26265];
                }
                _26340 = _26341;
                _26337 = _26338;
            }
            else
            {
                _26340 = _26285;
                _26337 = _991[_26265];
            }
            _26343 = select(float3(1.0), _26337, bool3(_387._m22.w > 0.5));
            _26342 = _26340;
            break;
        } while(false);
        float _27227;
        if (_26342 > 0.0)
        {
            float _26423;
            do
            {
                float _9206 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_26374, _5355));
                if ((_387._m21.y < 0.5) || (_9206 <= 0.0))
                {
                    _26423 = 1.0;
                    break;
                }
                int _9217 = int(_387._m24.w);
                int2 _9220 = int2(gl_FragCoord.xy);
                float2 _9227 = float2(_9220) / float2(float(1 << _9217));
                int2 _9231 = _9220 >> int2(_9217);
                int _9234 = int(_387._m21.y);
                float _9245 = (0.004999999888241291046142578125 * _8079) + 0.001000000047497451305389404296875;
                float _9247 = 0.100000001490116119384765625 * _8079;
                float _26401;
                float _26402;
                float _26403;
                _26403 = 0.0;
                _26402 = 255.0;
                _26401 = 0.0;
                float _26409;
                float _26414;
                float _26418;
                float _28636;
                int _26400 = -1;
                float _26410 = _9247;
                for (; _26400 <= 1; _26403 = _26414, _26402 = _28636, _26401 = _26418, _26400++, _26410 = _26409)
                {
                    _26418 = _26401;
                    _26414 = _26403;
                    _26409 = _26410;
                    _28636 = _26402;
                    float _28637;
                    float _28645;
                    float _28647;
                    float _28648;
                    for (int _26405 = -1; _26405 <= 1; _26418 = _28648, _26414 = _28647, _26409 = _28645, _26405++, _28636 = _28637)
                    {
                        int2 _9262 = _9231 + int2(_26405, _26400);
                        int _9264 = _9262.x;
                        bool _9265 = _9264 < 0;
                        bool _9272;
                        if (!_9265)
                        {
                            _9272 = _9262.y < 0;
                        }
                        else
                        {
                            _9272 = _9265;
                        }
                        bool _9280;
                        if (!_9272)
                        {
                            _9280 = _9264 >= _9234;
                        }
                        else
                        {
                            _9280 = _9272;
                        }
                        if (_9280)
                        {
                            _28648 = _26418;
                            _28647 = _26414;
                            _28645 = _26409;
                            _28637 = _28636;
                            continue;
                        }
                        float2 _9289 = fast::max(float2(1.5) - abs(_9227 - float2(_9262)), float2(0.0));
                        float _9294 = _9289.x * _9289.y;
                        int _9301 = (_9262.y * _9234) + _9264;
                        float _9309 = abs(as_type<float>(_1512._m0[_9301] & 4294967040u) - _8079);
                        bool _9312 = _9309 < _26409;
                        float _28640;
                        if (_9312)
                        {
                            _28640 = float(_1512._m0[_9301] & 255u);
                        }
                        else
                        {
                            _28640 = _28636;
                        }
                        float _28853 = _9312 ? _9309 : _26409;
                        if ((_9294 <= 0.0) || (_9309 > _9245))
                        {
                            _28648 = _26418;
                            _28647 = _26414;
                            _28645 = _28853;
                            _28637 = _28640;
                            continue;
                        }
                        _28648 = _26418 + _9294;
                        _28647 = _26414 + (_9294 * float(_1512._m0[_9301] & 255u));
                        _28645 = _28853;
                        _28637 = _28640;
                    }
                }
                float _26404;
                if (_26401 > 0.0)
                {
                    _26404 = _26403 / (255.0 * _26401);
                }
                else
                {
                    _26404 = _26402 * 0.0039215688593685626983642578125;
                }
                _26423 = mix(1.0, _26404, _9206);
                break;
            } while(false);
            _27227 = _26342 * _26423;
        }
        else
        {
            _27227 = _26342;
        }
        _27226 = _27227;
        _27174 = _26444 * _26343;
    }
    else
    {
        _27226 = 1.0;
        _27174 = _26444;
    }
    float3 _5417 = _387._m5.xyz * _387._m4.w;
    bool _5421 = _3970._m6.w > 0.5;
    float _26863;
    if (_5421)
    {
        _26863 = 1.0;
    }
    else
    {
        float4 _26862;
        if (_5040)
        {
            float4 _26756;
            if (_26107.x > 0.0)
            {
                _26756 = _4969.sample(_3627, _26126, gradient2d(_26145.xy, _26145.zw)) * _26107.x;
            }
            else
            {
                _26756 = float4(0.0);
            }
            float4 _26860;
            if (_26107.y > 0.0)
            {
                _26860 = _26756 + (_4969.sample(_3627, _26170, gradient2d(_26190.xy, _26190.zw)) * _26107.y);
            }
            else
            {
                _26860 = _26756;
            }
            float4 _26861;
            if (_26107.z > 0.0)
            {
                _26861 = _26860 + (_4969.sample(_3627, _26217, gradient2d(_26239.xy, _26239.zw)) * _26107.z);
            }
            else
            {
                _26861 = _26860;
            }
            _26862 = _26861;
        }
        else
        {
            _26862 = _4969.sample(_3627, _5036);
        }
        _26863 = 1.0 + (_3970._m4.w * (_26862.x - 1.0));
    }
    float _26970;
    if (_5131)
    {
        float4 _26902;
        if (_5040)
        {
            float4 _26888;
            if (_26107.x > 0.0)
            {
                _26888 = _5454.sample(_3627, _26126, gradient2d(_26145.xy, _26145.zw)) * _26107.x;
            }
            else
            {
                _26888 = float4(0.0);
            }
            float4 _26900;
            if (_26107.y > 0.0)
            {
                _26900 = _26888 + (_5454.sample(_3627, _26170, gradient2d(_26190.xy, _26190.zw)) * _26107.y);
            }
            else
            {
                _26900 = _26888;
            }
            float4 _26901;
            if (_26107.z > 0.0)
            {
                _26901 = _26900 + (_5454.sample(_3627, _26217, gradient2d(_26239.xy, _26239.zw)) * _26107.z);
            }
            else
            {
                _26901 = _26900;
            }
            _26902 = _26901;
        }
        else
        {
            _26902 = _5454.sample(_3627, _5036);
        }
        _26970 = (1.0 + (_3970._m4.w * (_26902.x - 1.0))) * _26916.w;
    }
    else
    {
        _26970 = _26863;
    }
    float _5473 = abs(in.m_4044.w);
    float _27329;
    if (_5473 > 0.0)
    {
        _27329 = _26970 * fast::min(_5473, 1.0);
    }
    else
    {
        _27329 = _26970;
    }
    float3 _28309;
    if (!_5325)
    {
        float _5489 = dot(_26374, _5355);
        float3 _28139;
        if (_387._m29.x > 0.5)
        {
            float _9541 = (_387._m29.z * _26374.x) - (_387._m29.w * _26374.z);
            float _9554 = (_387._m29.w * _26374.x) + (_387._m29.z * _26374.z);
            float _9572 = 1.09254801273345947265625 * _9541;
            spvUnsafeArray<float, 9> _24429 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26374.y, 0.48860299587249755859375 * _9554, 0.48860299587249755859375 * _9541, _9572 * _26374.y, (1.09254801273345947265625 * _26374.y) * _9554, 0.3153919875621795654296875 * (((3.0 * _9554) * _9554) - 1.0), _9572 * _9554, 0.546274006366729736328125 * ((_9541 * _9541) - (_26374.y * _26374.y)) });
            spvUnsafeArray<float, 9> _9486 = _24429;
            float3 _28138;
            _28138 = float3(0.0);
            for (int _28137 = 0; _28137 < 9; )
            {
                _28138 += (_3625.read(uint2((int2(496, 256) + int2(_28137, 0))), 0).xyz * _9486[_28137]);
                _28137++;
                continue;
            }
            _28139 = fast::max(_28138, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28139 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26374.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _5539 = (_27174 * ((_28139 * _27329) + ((_5417 * fast::max(_5489, 0.0)) * _27226))) + ((_5417 * ((powr(fast::max(dot(_26374, _5367), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5489))) * _27226);
        float3 _28268;
        float3 _28298;
        if (_387._m34.y > 0.5)
        {
            int _9749 = int(_387._m34.y);
            int _9752 = int(_387._m34.x);
            float3 _28149;
            _28149 = _28139;
            float3 _28705;
            for (int _28148 = 0; _28148 < _9749; _28149 = _28705, _28148++)
            {
                int _9764 = 8 * (_9752 + _28148);
                float4 _9973 = as_type<float4>(_2380._m0[_9764 + 3]);
                float4 _10017 = as_type<float4>(_2380._m0[_9764]);
                float4 _10023 = as_type<float4>(_2380._m0[_9764 + 1]);
                float4 _10029 = as_type<float4>(_2380._m0[_9764 + 2]);
                float3 _9991 = _10017.xyz;
                float _9995 = _10017.w;
                float3 _9998 = _10023.xyz;
                float _10002 = _10023.w;
                float3 _10005 = _10029.xyz;
                float _10009 = _10029.w;
                float3 _10011 = float3(dot(_9991, in.m_4657) + _9995, dot(_9998, in.m_4657) + _10002, dot(_10005, in.m_4657) + _10009);
                float3 _9773 = _9973.xyz;
                float _9775 = _9973.w;
                float _28629;
                do
                {
                    float3 _10041 = _9773 - abs(_10011);
                    float _10049 = fast::min(_10041.x, fast::min(_10041.y, _10041.z));
                    if (_10049 <= 0.0)
                    {
                        _28629 = 0.0;
                        break;
                    }
                    if (_9775 <= 0.0)
                    {
                        _28629 = 1.0;
                        break;
                    }
                    float _10061 = fast::min(_10049 / _9775, 1.0);
                    _28629 = (_10061 * _10061) * (3.0 - (2.0 * _10061));
                    break;
                } while(false);
                if (_28629 <= 0.0)
                {
                    _28705 = _28149;
                    continue;
                }
                float3 _9784 = as_type<float4>(_2380._m0[_9764 + 4]).xyz;
                float4 _10082 = as_type<float4>(_2380._m0[_9764 + 5]);
                int _10088 = int(((device uint*)&_2380._m0[_9764 + 6])[0u]);
                float _10098 = dot(_9991, _26374);
                float _10104 = dot(_9998, _26374);
                float _10110 = dot(_10005, _26374);
                float3 _10111 = float3(_10098, _10104, _10110);
                float3 _9804 = (in.m_4657 + (_26374 * _10082.x)) + (_5362 * _10082.y);
                float3 _9823 = fast::clamp((((float3(dot(_9991, _9804) + _9995, dot(_9998, _9804) + _10002, dot(_10005, _9804) + _10009) + _9773) / fast::max(_9773 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9784) - float3(0.5), float3(0.0), _9784 - float3(1.0));
                int3 _9825 = int3(_9784);
                int3 _9832 = min(int3(_9823), max((_9825 - int3(2)), int3(0)));
                float3 _9836 = _9823 - float3(_9832);
                float _10191 = 0.48860299587249755859375 * _10104;
                float _10194 = 0.48860299587249755859375 * _10110;
                float _10197 = 0.48860299587249755859375 * _10098;
                float _10202 = 1.09254801273345947265625 * _10098;
                float _10205 = _10202 * _10104;
                float _10211 = (1.09254801273345947265625 * _10104) * _10110;
                float _10219 = 0.3153919875621795654296875 * (((3.0 * _10110) * _10110) - 1.0);
                float _10225 = _10202 * _10110;
                float _10239 = 0.546274006366729736328125 * ((_10098 * _10098) - (_10104 * _10104));
                int3 _10258 = _9825 - int3(1);
                int3 _10259 = min(_9832, _10258);
                int _10264 = _9825.x;
                int _10268 = _9825.y;
                int _10276 = _10088 + ((_10259.x + (_10264 * (_10259.y + (_10268 * _10259.z)))) * 4);
                float3 _10279 = float3(1.0) - _9836;
                float3 _10297 = (((((float3(_10259) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _10307 = dot(_10297 * rsqrt(fast::max(dot(_10297, _10297), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                float _10310 = _10279.x;
                float _10312 = _10279.y;
                float _10313 = _10310 * _10312;
                float _10315 = _10279.z;
                int _10339 = _10276 + 3;
                float _10325 = ((_10313 * _10315) * ((0.25 * (_10307 * _10307)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10339])[1u])).y > 0.5);
                int _10369 = _10276 + 1;
                int _10373 = _10276 + 2;
                float2 _10385 = float2(as_type<half2>(_2380._m0[_10276].y));
                float2 _10394 = float2(as_type<half2>(_2380._m0[_10369].x));
                float2 _10403 = float2(as_type<half2>(_2380._m0[_10369].w));
                float2 _10412 = float2(as_type<half2>(_2380._m0[_10373].z));
                float3 _10500 = (((((((float3(float2(as_type<half2>(_2380._m0[_10276].x)), _10385.x) * 0.2820949852466583251953125) + (float3(_10385.y, float2(as_type<half2>(_2380._m0[_10276].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_10276].w)), _10394.x) * _10194)) + (float3(_10394.y, float2(as_type<half2>(_2380._m0[_10369].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_10369].z)), _10403.x) * _10205)) + (float3(_10403.y, float2(as_type<half2>(_2380._m0[_10373].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_10373].y)), _10412.x) * _10219)) + (float3(_10412.y, float2(as_type<half2>(_2380._m0[_10373].w))) * _10225);
                int3 _10528 = min((_9832 + int3(1, 0, 0)), _10258);
                int _10545 = _10088 + ((_10528.x + (_10264 * (_10528.y + (_10268 * _10528.z)))) * 4);
                float3 _10566 = (((((float3(_10528) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _10576 = dot(_10566 * rsqrt(fast::max(dot(_10566, _10566), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                float _10582 = _9836.x * _10312;
                int _10608 = _10545 + 3;
                float _10594 = ((_10582 * _10315) * ((0.25 * (_10576 * _10576)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10608])[1u])).y > 0.5);
                int _10638 = _10545 + 1;
                int _10642 = _10545 + 2;
                float2 _10654 = float2(as_type<half2>(_2380._m0[_10545].y));
                float2 _10663 = float2(as_type<half2>(_2380._m0[_10638].x));
                float2 _10672 = float2(as_type<half2>(_2380._m0[_10638].w));
                float2 _10681 = float2(as_type<half2>(_2380._m0[_10642].z));
                float3 _10769 = (((((((float3(float2(as_type<half2>(_2380._m0[_10545].x)), _10654.x) * 0.2820949852466583251953125) + (float3(_10654.y, float2(as_type<half2>(_2380._m0[_10545].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_10545].w)), _10663.x) * _10194)) + (float3(_10663.y, float2(as_type<half2>(_2380._m0[_10638].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_10638].z)), _10672.x) * _10205)) + (float3(_10672.y, float2(as_type<half2>(_2380._m0[_10642].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_10642].y)), _10681.x) * _10219)) + (float3(_10681.y, float2(as_type<half2>(_2380._m0[_10642].w))) * _10225);
                int3 _10797 = min((_9832 + int3(0, 1, 0)), _10258);
                int _10814 = _10088 + ((_10797.x + (_10264 * (_10797.y + (_10268 * _10797.z)))) * 4);
                float3 _10835 = (((((float3(_10797) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _10845 = dot(_10835 * rsqrt(fast::max(dot(_10835, _10835), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                float _10851 = _10310 * _9836.y;
                int _10877 = _10814 + 3;
                float _10863 = ((_10851 * _10315) * ((0.25 * (_10845 * _10845)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10877])[1u])).y > 0.5);
                int _10907 = _10814 + 1;
                int _10911 = _10814 + 2;
                float2 _10923 = float2(as_type<half2>(_2380._m0[_10814].y));
                float2 _10932 = float2(as_type<half2>(_2380._m0[_10907].x));
                float2 _10941 = float2(as_type<half2>(_2380._m0[_10907].w));
                float2 _10950 = float2(as_type<half2>(_2380._m0[_10911].z));
                float3 _11038 = (((((((float3(float2(as_type<half2>(_2380._m0[_10814].x)), _10923.x) * 0.2820949852466583251953125) + (float3(_10923.y, float2(as_type<half2>(_2380._m0[_10814].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_10814].w)), _10932.x) * _10194)) + (float3(_10932.y, float2(as_type<half2>(_2380._m0[_10907].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_10907].z)), _10941.x) * _10205)) + (float3(_10941.y, float2(as_type<half2>(_2380._m0[_10911].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_10911].y)), _10950.x) * _10219)) + (float3(_10950.y, float2(as_type<half2>(_2380._m0[_10911].w))) * _10225);
                int3 _11066 = min((_9832 + int3(1, 1, 0)), _10258);
                int _11083 = _10088 + ((_11066.x + (_10264 * (_11066.y + (_10268 * _11066.z)))) * 4);
                float3 _11104 = (((((float3(_11066) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _11114 = dot(_11104 * rsqrt(fast::max(dot(_11104, _11104), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                float _11120 = _9836.x * _9836.y;
                int _11146 = _11083 + 3;
                float _11132 = ((_11120 * _10315) * ((0.25 * (_11114 * _11114)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11146])[1u])).y > 0.5);
                int _11176 = _11083 + 1;
                int _11180 = _11083 + 2;
                float2 _11192 = float2(as_type<half2>(_2380._m0[_11083].y));
                float2 _11201 = float2(as_type<half2>(_2380._m0[_11176].x));
                float2 _11210 = float2(as_type<half2>(_2380._m0[_11176].w));
                float2 _11219 = float2(as_type<half2>(_2380._m0[_11180].z));
                float3 _11307 = (((((((float3(float2(as_type<half2>(_2380._m0[_11083].x)), _11192.x) * 0.2820949852466583251953125) + (float3(_11192.y, float2(as_type<half2>(_2380._m0[_11083].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_11083].w)), _11201.x) * _10194)) + (float3(_11201.y, float2(as_type<half2>(_2380._m0[_11176].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_11176].z)), _11210.x) * _10205)) + (float3(_11210.y, float2(as_type<half2>(_2380._m0[_11180].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_11180].y)), _11219.x) * _10219)) + (float3(_11219.y, float2(as_type<half2>(_2380._m0[_11180].w))) * _10225);
                int3 _11335 = min((_9832 + int3(0, 0, 1)), _10258);
                int _11352 = _10088 + ((_11335.x + (_10264 * (_11335.y + (_10268 * _11335.z)))) * 4);
                float3 _11373 = (((((float3(_11335) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _11383 = dot(_11373 * rsqrt(fast::max(dot(_11373, _11373), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                int _11415 = _11352 + 3;
                float _11401 = ((_10313 * _9836.z) * ((0.25 * (_11383 * _11383)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11415])[1u])).y > 0.5);
                int _11445 = _11352 + 1;
                int _11449 = _11352 + 2;
                float2 _11461 = float2(as_type<half2>(_2380._m0[_11352].y));
                float2 _11470 = float2(as_type<half2>(_2380._m0[_11445].x));
                float2 _11479 = float2(as_type<half2>(_2380._m0[_11445].w));
                float2 _11488 = float2(as_type<half2>(_2380._m0[_11449].z));
                float3 _11576 = (((((((float3(float2(as_type<half2>(_2380._m0[_11352].x)), _11461.x) * 0.2820949852466583251953125) + (float3(_11461.y, float2(as_type<half2>(_2380._m0[_11352].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_11352].w)), _11470.x) * _10194)) + (float3(_11470.y, float2(as_type<half2>(_2380._m0[_11445].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_11445].z)), _11479.x) * _10205)) + (float3(_11479.y, float2(as_type<half2>(_2380._m0[_11449].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_11449].y)), _11488.x) * _10219)) + (float3(_11488.y, float2(as_type<half2>(_2380._m0[_11449].w))) * _10225);
                float4 _9903 = (((float4((_10500 + (float3(float2(as_type<half2>(_2380._m0[_10339].x)), float2(as_type<half2>(_2380._m0[_10339].y)).x) * _10239)) * _10325, _10325) + float4((_10769 + (float3(float2(as_type<half2>(_2380._m0[_10608].x)), float2(as_type<half2>(_2380._m0[_10608].y)).x) * _10239)) * _10594, _10594)) + float4((_11038 + (float3(float2(as_type<half2>(_2380._m0[_10877].x)), float2(as_type<half2>(_2380._m0[_10877].y)).x) * _10239)) * _10863, _10863)) + float4((_11307 + (float3(float2(as_type<half2>(_2380._m0[_11146].x)), float2(as_type<half2>(_2380._m0[_11146].y)).x) * _10239)) * _11132, _11132)) + float4((_11576 + (float3(float2(as_type<half2>(_2380._m0[_11415].x)), float2(as_type<half2>(_2380._m0[_11415].y)).x) * _10239)) * _11401, _11401);
                int3 _11604 = min((_9832 + int3(1, 0, 1)), _10258);
                int _11621 = _10088 + ((_11604.x + (_10264 * (_11604.y + (_10268 * _11604.z)))) * 4);
                float3 _11642 = (((((float3(_11604) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _11652 = dot(_11642 * rsqrt(fast::max(dot(_11642, _11642), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                int _11684 = _11621 + 3;
                float _11670 = ((_10582 * _9836.z) * ((0.25 * (_11652 * _11652)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11684])[1u])).y > 0.5);
                int _11714 = _11621 + 1;
                int _11718 = _11621 + 2;
                float2 _11730 = float2(as_type<half2>(_2380._m0[_11621].y));
                float2 _11739 = float2(as_type<half2>(_2380._m0[_11714].x));
                float2 _11748 = float2(as_type<half2>(_2380._m0[_11714].w));
                float2 _11757 = float2(as_type<half2>(_2380._m0[_11718].z));
                float3 _11845 = (((((((float3(float2(as_type<half2>(_2380._m0[_11621].x)), _11730.x) * 0.2820949852466583251953125) + (float3(_11730.y, float2(as_type<half2>(_2380._m0[_11621].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_11621].w)), _11739.x) * _10194)) + (float3(_11739.y, float2(as_type<half2>(_2380._m0[_11714].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_11714].z)), _11748.x) * _10205)) + (float3(_11748.y, float2(as_type<half2>(_2380._m0[_11718].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_11718].y)), _11757.x) * _10219)) + (float3(_11757.y, float2(as_type<half2>(_2380._m0[_11718].w))) * _10225);
                int3 _11873 = min((_9832 + int3(0, 1, 1)), _10258);
                int _11890 = _10088 + ((_11873.x + (_10264 * (_11873.y + (_10268 * _11873.z)))) * 4);
                float3 _11911 = (((((float3(_11873) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _11921 = dot(_11911 * rsqrt(fast::max(dot(_11911, _11911), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                int _11953 = _11890 + 3;
                float _11939 = ((_10851 * _9836.z) * ((0.25 * (_11921 * _11921)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11953])[1u])).y > 0.5);
                int _11983 = _11890 + 1;
                int _11987 = _11890 + 2;
                float2 _11999 = float2(as_type<half2>(_2380._m0[_11890].y));
                float2 _12008 = float2(as_type<half2>(_2380._m0[_11983].x));
                float2 _12017 = float2(as_type<half2>(_2380._m0[_11983].w));
                float2 _12026 = float2(as_type<half2>(_2380._m0[_11987].z));
                float3 _12114 = (((((((float3(float2(as_type<half2>(_2380._m0[_11890].x)), _11999.x) * 0.2820949852466583251953125) + (float3(_11999.y, float2(as_type<half2>(_2380._m0[_11890].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_11890].w)), _12008.x) * _10194)) + (float3(_12008.y, float2(as_type<half2>(_2380._m0[_11983].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_11983].z)), _12017.x) * _10205)) + (float3(_12017.y, float2(as_type<half2>(_2380._m0[_11987].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_11987].y)), _12026.x) * _10219)) + (float3(_12026.y, float2(as_type<half2>(_2380._m0[_11987].w))) * _10225);
                int3 _12142 = min((_9832 + int3(1)), _10258);
                int _12159 = _10088 + ((_12142.x + (_10264 * (_12142.y + (_10268 * _12142.z)))) * 4);
                float3 _12180 = (((((float3(_12142) + float3(0.5)) / _9784) * _9773) * 2.0) - _9773) - _10011;
                float _12190 = dot(_12180 * rsqrt(fast::max(dot(_12180, _12180), 1.0000000133514319600180897396058e-10)), _10111) + 1.0;
                int _12222 = _12159 + 3;
                float _12208 = ((_11120 * _9836.z) * ((0.25 * (_12190 * _12190)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_12222])[1u])).y > 0.5);
                int _12252 = _12159 + 1;
                int _12256 = _12159 + 2;
                float2 _12268 = float2(as_type<half2>(_2380._m0[_12159].y));
                float2 _12277 = float2(as_type<half2>(_2380._m0[_12252].x));
                float2 _12286 = float2(as_type<half2>(_2380._m0[_12252].w));
                float2 _12295 = float2(as_type<half2>(_2380._m0[_12256].z));
                float3 _12383 = (((((((float3(float2(as_type<half2>(_2380._m0[_12159].x)), _12268.x) * 0.2820949852466583251953125) + (float3(_12268.y, float2(as_type<half2>(_2380._m0[_12159].z))) * _10191)) + (float3(float2(as_type<half2>(_2380._m0[_12159].w)), _12277.x) * _10194)) + (float3(_12277.y, float2(as_type<half2>(_2380._m0[_12252].y))) * _10197)) + (float3(float2(as_type<half2>(_2380._m0[_12252].z)), _12286.x) * _10205)) + (float3(_12286.y, float2(as_type<half2>(_2380._m0[_12256].x))) * _10211)) + (float3(float2(as_type<half2>(_2380._m0[_12256].y)), _12295.x) * _10219)) + (float3(_12295.y, float2(as_type<half2>(_2380._m0[_12256].w))) * _10225);
                float4 _9942 = ((_9903 + float4((_11845 + (float3(float2(as_type<half2>(_2380._m0[_11684].x)), float2(as_type<half2>(_2380._m0[_11684].y)).x) * _10239)) * _11670, _11670)) + float4((_12114 + (float3(float2(as_type<half2>(_2380._m0[_11953].x)), float2(as_type<half2>(_2380._m0[_11953].y)).x) * _10239)) * _11939, _11939)) + float4((_12383 + (float3(float2(as_type<half2>(_2380._m0[_12222].x)), float2(as_type<half2>(_2380._m0[_12222].y)).x) * _10239)) * _12208, _12208);
                float _9946 = _9942.w;
                float3 _28706;
                if (_9946 > 9.9999997473787516355514526367188e-06)
                {
                    _28706 = mix(_28149, (fast::max(_9942.xyz, float3(0.0)) / float3(_9946)) * _10082.z, float3(_28629));
                }
                else
                {
                    _28706 = _28149;
                }
                _28705 = _28706;
            }
            _28298 = _5539 + ((_27174 * (_28149 - _28139)) * _27329);
            _28268 = _28149;
        }
        else
        {
            _28298 = _5539;
            _28268 = _28139;
        }
        bool _28195;
        float _28218;
        float3 _28227;
        float _28246;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _28246 = 1.0;
                _28227 = float3(0.0);
                _28218 = 1.0;
                _28195 = false;
                break;
            }
            int _12444 = int(_387._m35.x);
            int _12447 = int(_387._m35.y);
            int _12450 = _12444 * _12447;
            int _12707 = int(_387._m35.w + 0.5);
            float _12460 = float(1 << int(_387._m35.z));
            float2 _12462 = float2(int2(gl_FragCoord.xy)) / float2(_12460);
            int2 _12465 = int2(floor(_12462));
            float2 _12469 = _12462 - float2(_12465);
            float _12475 = length(_5361);
            float _12480 = fwidth(_12475);
            float _12488 = ((0.00999999977648258209228515625 * _12475) + 0.00999999977648258209228515625) + ((1.5 * _12480) * _12460);
            float _28154;
            float _28155;
            float3 _28158;
            float _28161;
            _28161 = 0.0;
            _28158 = float3(0.0);
            _28155 = 0.0;
            _28154 = 0.0;
            float _28716;
            float _28721;
            float3 _28730;
            float _28733;
            for (int _28153 = 0; _28153 < 4; _28161 = _28733, _28158 = _28730, _28155 = _28721, _28154 = _28716, _28153++)
            {
                int2 _12498 = int2(_28153 & 1, _28153 >> 1);
                int2 _12507 = min((_12465 + _12498), int2(_12444 - 1, _12447 - 1));
                int _12514 = (_12507.y * _12444) + _12507.x;
                if (abs(as_type<float>(_1774._m0[_12514] & 4294967040u) - _12475) > _12488)
                {
                    _28733 = _28161;
                    _28730 = _28158;
                    _28721 = _28155;
                    _28716 = _28154;
                    continue;
                }
                float2 _12533 = mix(float2(1.0) - _12469, _12469, float2(_12498));
                float _12539 = fast::max(_12533.x * _12533.y, 0.00999999977648258209228515625);
                float3 _28732;
                float _28735;
                if ((_12707 & 2) != 0)
                {
                    int _12574 = (2 * _12450) + _12514;
                    _28735 = _28161 + (_12539 * as_type<float>(_1774._m0[(3 * _12450) + _12514]));
                    _28732 = _28158 + ((float3(float(_1774._m0[_12574] & 511u), float((_1774._m0[_12574] >> uint(9)) & 511u), float((_1774._m0[_12574] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_12574] >> uint(27)) - 24))) * _12539);
                }
                else
                {
                    _28735 = _28161;
                    _28732 = _28158;
                }
                _28733 = _28735;
                _28730 = _28732;
                _28721 = _28155 + (_12539 * float(_1774._m0[_12514] & 255u));
                _28716 = _28154 + _12539;
            }
            if (_28154 < 9.9999997473787516355514526367188e-05)
            {
                _28246 = 1.0;
                _28227 = float3(0.0);
                _28218 = 1.0;
                _28195 = false;
                break;
            }
            _28246 = _28155 / (255.0 * _28154);
            _28227 = _28158 / float3(_28154);
            _28218 = _28161 / _28154;
            _28195 = true;
            break;
        } while(false);
        float3 _28311;
        if (_28195)
        {
            float3 _28279;
            do
            {
                int _12872 = int(_387._m35.w + 0.5);
                float3 _28278;
                if ((_12872 & 1) != 0)
                {
                    _28278 = fast::max(float3(_28246), ((((((_27174 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _28246) + ((_27174 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _28246) + ((_27174 * 2.755199909210205078125) + float3(0.69029998779296875))) * _28246);
                }
                else
                {
                    _28278 = float3(1.0);
                }
                float3 _12846 = _28268 * _28278;
                if ((_12872 & 2) == 0)
                {
                    _28279 = _12846;
                    break;
                }
                _28279 = mix(_12846, _28227 + (_12846 * _28218), float3(_387._m36.y));
                break;
            } while(false);
            _28311 = _28298 + ((_27174 * (_28279 - _28268)) * _27329);
        }
        else
        {
            _28311 = _28298;
        }
        float3 _28310;
        if (_387._m13.w > 0.5)
        {
            float2 _12931 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _12959 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _12931.y) * _387._m13.x) + _12931.x);
            uint _12961 = _12959 >> uint(2);
            uint _12963 = _12959 & 3u;
            uint _12967 = _4784._m0[_12961][_12963] & 65535u;
            uint _12969 = _4784._m0[_12961][_12963] >> uint(16);
            float3 _28312;
            _28312 = _28311;
            float3 _5667;
            spvUnsafeArray<float2, 3> _13533;
            spvUnsafeArray<float2, 3> _13534;
            spvUnsafeArray<float2, 3> _13896;
            spvUnsafeArray<float2, 3> _13897;
            for (uint _28308 = _12967; _28308 < (_12967 + _12969); _28312 = _5667, _28308++)
            {
                uint _12975 = _28308 / 3u;
                uint _12988 = (_4805._m0[_12975 >> uint(2)][_12975 & 3u] >> ((_28308 - (_12975 * 3u)) * 10u)) & 1023u;
                float3 _13005 = _4650._m0[_12988].xyz - in.m_4657;
                float _13008 = dot(_13005, _13005);
                float _13012 = _13008 * _4650._m0[_12988].w;
                float _13017 = fast::clamp(1.0 - (_13012 * _13012), 0.0, 1.0);
                float3 _13022 = _13005 * rsqrt(fast::max(_13008, 9.9999999392252902907785028219223e-09));
                float _13040 = fast::clamp((dot(-_13022, _4692._m0[_12988].xyz) * _4684._m0[_12988].w) + _4692._m0[_12988].w, 0.0, 1.0);
                float3 _13053 = _4684._m0[_12988].xyz * ((((_13017 * _13017) * _13040) * _13040) / fast::max(_13008, 9.9999997473787516355514526367188e-05));
                float3 _28586;
                if (_5378)
                {
                    float _28523;
                    do
                    {
                        uint _13091 = uint(_387._m21.z);
                        if (_12988 < _13091)
                        {
                            float _13113 = _387._m26[_12988].z * fast::max((_387._m15[_12988] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _13137 = _387._m15[_12988] * float4((in.m_4657 + (_5373 * (_13113 * _387._m25.x))) + (_13022 * (_13113 * _387._m25.y)), 1.0);
                            float _13139 = _13137.w;
                            if (_13139 <= 0.0)
                            {
                                _28523 = 1.0;
                                break;
                            }
                            float3 _13148 = _13137.xyz / float3(_13139);
                            float _13150 = _13148.x;
                            bool _13151 = _13150 < 0.0;
                            bool _13158;
                            if (!_13151)
                            {
                                _13158 = _13150 > 1.0;
                            }
                            else
                            {
                                _13158 = _13151;
                            }
                            bool _13165;
                            if (!_13158)
                            {
                                _13165 = _13148.y < 0.0;
                            }
                            else
                            {
                                _13165 = _13158;
                            }
                            bool _13172;
                            if (!_13165)
                            {
                                _13172 = _13148.y > 1.0;
                            }
                            else
                            {
                                _13172 = _13165;
                            }
                            bool _13179;
                            if (!_13172)
                            {
                                _13179 = _13148.z > 1.0;
                            }
                            else
                            {
                                _13179 = _13172;
                            }
                            if (_13179)
                            {
                                _28523 = 1.0;
                                break;
                            }
                            float _13185 = _13148.z;
                            float2 _13358 = _387._m26[_12988].xy + (_13148.xy * _387._m23.zw);
                            float2 _13371 = _387._m22.xy * 0.5;
                            float4 _13384 = float4(_387._m26[_12988].xy + _13371, (_387._m26[_12988].xy + _387._m23.zw) - _13371);
                            float _28521;
                            do
                            {
                                int _13401 = int(_387._m25.z);
                                if (_13401 > 0)
                                {
                                    float2 _13435 = _387._m22.xy * _387._m25.w;
                                    float _13437 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _13445 = 1.0 / float(_13401);
                                    float _28519;
                                    float _28520;
                                    float2 _28522;
                                    _28522 = float2(cos(_13437), sin(_13437));
                                    _28520 = 0.0;
                                    _28519 = 0.0;
                                    for (int _28518 = 0; _28518 < _13401; )
                                    {
                                        float _13456 = (float(_28518) + 0.5) * _13445;
                                        float2 _13460 = _28522 * sqrt(_13456);
                                        float _13463 = 1.0 - (0.5 * _13456);
                                        _28522 = float2((_28522.x * (-0.7373688220977783203125)) - (_28522.y * 0.675490319728851318359375), (_28522.x * 0.675490319728851318359375) + (_28522.y * (-0.7373688220977783203125)));
                                        _28520 += _13463;
                                        _28519 += (_13463 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13358 + (_13460 * _13435), _13384.xy, _13384.zw), _13185).xy, _13185));
                                        _28518++;
                                        continue;
                                    }
                                    _28521 = _28519 / _28520;
                                    break;
                                }
                                float _28517;
                                do
                                {
                                    int _13549 = int(_387._m22.z);
                                    if (_13549 <= 0)
                                    {
                                        float2 _13559 = fast::clamp(_13358, _13384.xy, _13384.zw);
                                        _28517 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_13559, _13185).xy, _13185);
                                        break;
                                    }
                                    float2 _13572 = (_13358 / _387._m22.xy) + float2(0.5);
                                    float2 _13573 = floor(_13572);
                                    float2 _13578 = _13572 - _13573;
                                    float2 _13581 = _13573 - float2(0.5);
                                    bool _13585 = _13549 == 1;
                                    if (_13585)
                                    {
                                        float2 _13588 = _13578 * 2.0;
                                        _13533[0] = float2(3.0) - _13588;
                                        _13533[1] = float2(1.0) + _13588;
                                        _13534[0] = ((float2(2.0) - _13578) / _13533[0]) - float2(1.0);
                                        _13534[1] = (_13578 / _13533[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _13615 = _13578 * 3.0;
                                        _13533[0] = float2(4.0) - _13615;
                                        _13533[1] = float2(7.0);
                                        _13533[2] = float2(1.0) + _13615;
                                        _13534[0] = ((float2(3.0) - (_13578 * 2.0)) / _13533[0]) - float2(2.0);
                                        _13534[1] = (float2(3.0) + _13578) / _13533[1];
                                        _13534[2] = (_13578 / _13533[2]) + float2(2.0);
                                    }
                                    int _28855 = _13585 ? 2 : 3;
                                    int _28507;
                                    float _28510;
                                    _28510 = 0.0;
                                    _28507 = 0;
                                    float _28516;
                                    for (; _28507 < _28855; _28510 = _28516, _28507++)
                                    {
                                        _28516 = _28510;
                                        for (int _28513 = 0; _28513 < _28855; )
                                        {
                                            _28516 += ((_13533[_28513].x * _13533[_28507].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13581 + float2(_13534[_28513].x, _13534[_28507].y)), _13384.xy, _13384.zw), _13185).xy, _13185));
                                            _28513++;
                                            continue;
                                        }
                                    }
                                    _28517 = _28510 * (_13585 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _28521 = _28517;
                                break;
                            } while(false);
                            _28523 = _28521;
                            break;
                        }
                        uint _13197 = _12988 - _13091;
                        if (_13197 >= uint(_387._m21.w))
                        {
                            _28523 = 1.0;
                            break;
                        }
                        float _13218 = _387._m27[_13197].w * length(in.m_4657 - _387._m27[_13197].xyz);
                        float3 _13236 = ((in.m_4657 + (_5373 * (_13218 * _387._m25.x))) + (_13022 * (_13218 * _387._m25.y))) - _387._m27[_13197].xyz;
                        float3 _13238 = abs(_13236);
                        float _13240 = _13238.x;
                        float _13242 = _13238.y;
                        bool _13243 = _13240 >= _13242;
                        bool _13251;
                        if (_13243)
                        {
                            _13251 = _13240 >= _13238.z;
                        }
                        else
                        {
                            _13251 = _13243;
                        }
                        float _28487;
                        int _28489;
                        if (_13251)
                        {
                            _28489 = (_13236.x > 0.0) ? 0 : 1;
                            _28487 = _13240;
                        }
                        else
                        {
                            float _13263 = _13238.z;
                            bool _13264 = _13242 >= _13263;
                            int _28490;
                            if (_13264)
                            {
                                _28490 = (_13236.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _28490 = (_13236.z > 0.0) ? 4 : 5;
                            }
                            _28489 = _28490;
                            _28487 = _13264 ? _13242 : _13263;
                        }
                        if (_28487 <= 0.0)
                        {
                            _28523 = 1.0;
                            break;
                        }
                        float2 _13301 = float2(dot(_13236, _1308[_28489]), dot(_13236, _1317[_28489])) / float2(_28487 * _387._m24.z);
                        float _13308 = _387._m28[_13197].z + (_387._m28[_13197].w / _28487);
                        if (_13308 > 1.0)
                        {
                            _28523 = 1.0;
                            break;
                        }
                        float2 _13326 = _387._m28[_13197].xy + (float2(float(spvSMod(_28489, 3)), float(_28489 / 3)) * _387._m24.xy);
                        float2 _13721 = _13326 + (float2(0.5 + (0.5 * _13301.x), 0.5 - (0.5 * _13301.y)) * _387._m24.xy);
                        float2 _13734 = _387._m22.xy * 0.5;
                        float4 _13747 = float4(_13326 + _13734, (_13326 + _387._m24.xy) - _13734);
                        float _28505;
                        do
                        {
                            int _13764 = int(_387._m25.z);
                            if (_13764 > 0)
                            {
                                float2 _13798 = _387._m22.xy * _387._m25.w;
                                float _13800 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _13808 = 1.0 / float(_13764);
                                float _28503;
                                float _28504;
                                float2 _28506;
                                _28506 = float2(cos(_13800), sin(_13800));
                                _28504 = 0.0;
                                _28503 = 0.0;
                                for (int _28502 = 0; _28502 < _13764; )
                                {
                                    float _13819 = (float(_28502) + 0.5) * _13808;
                                    float2 _13823 = _28506 * sqrt(_13819);
                                    float _13826 = 1.0 - (0.5 * _13819);
                                    _28506 = float2((_28506.x * (-0.7373688220977783203125)) - (_28506.y * 0.675490319728851318359375), (_28506.x * 0.675490319728851318359375) + (_28506.y * (-0.7373688220977783203125)));
                                    _28504 += _13826;
                                    _28503 += (_13826 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13721 + (_13823 * _13798), _13747.xy, _13747.zw), _13308).xy, _13308));
                                    _28502++;
                                    continue;
                                }
                                _28505 = _28503 / _28504;
                                break;
                            }
                            float _28501;
                            do
                            {
                                int _13912 = int(_387._m22.z);
                                if (_13912 <= 0)
                                {
                                    _28501 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13721, _13747.xy, _13747.zw), _13308).xy, _13308);
                                    break;
                                }
                                float2 _13935 = (_13721 / _387._m22.xy) + float2(0.5);
                                float2 _13936 = floor(_13935);
                                float2 _13941 = _13935 - _13936;
                                float2 _13944 = _13936 - float2(0.5);
                                bool _13948 = _13912 == 1;
                                if (_13948)
                                {
                                    float2 _13951 = _13941 * 2.0;
                                    _13896[0] = float2(3.0) - _13951;
                                    _13896[1] = float2(1.0) + _13951;
                                    _13897[0] = ((float2(2.0) - _13941) / _13896[0]) - float2(1.0);
                                    _13897[1] = (_13941 / _13896[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _13978 = _13941 * 3.0;
                                    _13896[0] = float2(4.0) - _13978;
                                    _13896[1] = float2(7.0);
                                    _13896[2] = float2(1.0) + _13978;
                                    _13897[0] = ((float2(3.0) - (_13941 * 2.0)) / _13896[0]) - float2(2.0);
                                    _13897[1] = (float2(3.0) + _13941) / _13896[1];
                                    _13897[2] = (_13941 / _13896[2]) + float2(2.0);
                                }
                                int _28858 = _13948 ? 2 : 3;
                                int _28491;
                                float _28494;
                                _28494 = 0.0;
                                _28491 = 0;
                                float _28500;
                                for (; _28491 < _28858; _28494 = _28500, _28491++)
                                {
                                    _28500 = _28494;
                                    for (int _28497 = 0; _28497 < _28858; )
                                    {
                                        _28500 += ((_13896[_28497].x * _13896[_28491].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13944 + float2(_13897[_28497].x, _13897[_28491].y)), _13747.xy, _13747.zw), _13308).xy, _13308));
                                        _28497++;
                                        continue;
                                    }
                                }
                                _28501 = _28494 * (_13948 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _28505 = _28501;
                            break;
                        } while(false);
                        _28523 = _28505;
                        break;
                    } while(false);
                    _28586 = _13053 * _28523;
                }
                else
                {
                    _28586 = _13053;
                }
                float _5638 = dot(_26374, _13022);
                _5667 = _28312 + (((_27174 * fast::max(_5638, 0.0)) * _28586) + (_28586 * ((powr(fast::max(dot(_26374, fast::normalize(_13022 + _5362)), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5638))));
            }
            _28310 = _28312;
        }
        else
        {
            _28310 = _28311;
        }
        _28309 = _28310;
    }
    else
    {
        float4 _27016;
        if (_5040)
        {
            float4 _27000;
            if (_26107.x > 0.0)
            {
                _27000 = _5454.sample(_3627, _26126, gradient2d(_26145.xy, _26145.zw)) * _26107.x;
            }
            else
            {
                _27000 = float4(0.0);
            }
            float4 _27014;
            if (_26107.y > 0.0)
            {
                _27014 = _27000 + (_5454.sample(_3627, _26170, gradient2d(_26190.xy, _26190.zw)) * _26107.y);
            }
            else
            {
                _27014 = _27000;
            }
            float4 _27015;
            if (_26107.z > 0.0)
            {
                _27015 = _27014 + (_5454.sample(_3627, _26217, gradient2d(_26239.xy, _26239.zw)) * _26107.z);
            }
            else
            {
                _27015 = _27014;
            }
            _27016 = _27015;
        }
        else
        {
            _27016 = _5454.sample(_3627, _5036);
        }
        float _5690 = fast::clamp(_3970._m4.x * _27016.z, 0.0, 1.0);
        float _5698 = fast::clamp(_3970._m4.y * _27016.y, 0.04500000178813934326171875, 1.0);
        float _27165;
        float _27183;
        if (_27033 > 0.0)
        {
            _27183 = mix(_5690, _27107.y, _27033);
            _27165 = mix(_5698, fast::max(_27107.x, 0.04500000178813934326171875), _27033);
        }
        else
        {
            _27183 = _5690;
            _27165 = _5698;
        }
        float _5717 = _27165 * _27165;
        float3 _5722 = _27174 * (1.0 - _27183);
        float3 _5728 = mix(float3(0.039999999105930328369140625), _27174, float3(_27183));
        bool _5732 = _26259 > 0.0;
        float3 _27210;
        if (_5732)
        {
            float3 _5737 = dfdx(in.m_4657);
            float3 _5739 = dfdy(in.m_4657);
            float3 _5740 = cross(_5737, _5739);
            float3 _27211;
            if (dot(_5740, _5740) > 9.9999996826552253889678874634872e-21)
            {
                _27211 = fast::normalize((fast::normalize(_5740) * ((dot(_5740, _5362) < 0.0) ? (-1.0) : 1.0)) + (_26374 - _5127));
            }
            else
            {
                _27211 = _26374;
            }
            _27210 = _27211;
        }
        else
        {
            _27210 = _26374;
        }
        float _5766 = fast::max(dot(_27210, _5362), 9.9999997473787516355514526367188e-05);
        float _5775 = dot(_27210, _5355);
        float _5776 = fast::clamp(_5775, 0.0, 1.0);
        float _5781 = fast::clamp(dot(_27210, _5367), 0.0, 1.0);
        float _5786 = fast::clamp(dot(_5362, _5367), 0.0, 1.0);
        float _27214;
        float _27215;
        if (_5732)
        {
            _27215 = fast::max(_5766, 0.5);
            _27214 = fast::max(_5786, 0.5);
        }
        else
        {
            _27215 = _5766;
            _27214 = _5786;
        }
        float3 _14141 = float3(1.0) - _5728;
        float3 _14144 = _5728 + (_14141 * powr(1.0 - _27214, 5.0));
        float _14151 = _5717 * _5717;
        float _14156 = _14151 - 1.0;
        float _14158 = ((_5781 * _5781) * _14156) + 1.0;
        float _14178 = 1.0 - _14151;
        float _14182 = sqrt(((_27215 * _27215) * _14178) + _14151);
        float3 _5832 = (((((float3(1.0) - _14144) * _5722) * fast::clamp(dot(_26374, _5355), 0.0, 1.0)) + (((_14144 * ((_14151 / ((3.1415927410125732421875 * _14158) * _14158)) * (0.5 / fast::max((_5776 * _14182) + (_27215 * sqrt(((_5776 * _5776) * _14178) + _14151)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5776)) * _5417) * _27226;
        float3 _27343;
        if (_5732)
        {
            _27343 = _5832 + (((((_5722 * _5417) * _27226) * _26259) * fast::clamp(-_5775, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_5362, _5355), 0.0, 1.0), 3.0))));
        }
        else
        {
            _27343 = _5832;
        }
        bool _5867 = _387._m29.x > 0.5;
        float3 _27265;
        float2 _27289;
        float3 _27301;
        if (_5867)
        {
            float4 _14215 = _3726.sample(_3728, (((float2(_27215, _27165) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _14274 = (_387._m29.z * _26374.x) - (_387._m29.w * _26374.z);
            float _14287 = (_387._m29.w * _26374.x) + (_387._m29.z * _26374.z);
            float _14305 = 1.09254801273345947265625 * _14274;
            spvUnsafeArray<float, 9> _24291 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26374.y, 0.48860299587249755859375 * _14287, 0.48860299587249755859375 * _14274, _14305 * _26374.y, (1.09254801273345947265625 * _26374.y) * _14287, 0.3153919875621795654296875 * (((3.0 * _14287) * _14287) - 1.0), _14305 * _14287, 0.546274006366729736328125 * ((_14274 * _14274) - (_26374.y * _26374.y)) });
            spvUnsafeArray<float, 9> _14219 = _24291;
            float3 _27247;
            _27247 = float3(0.0);
            for (int _27246 = 0; _27246 < 9; )
            {
                _27247 += (_3625.read(uint2((int2(496, 256) + int2(_27246, 0))), 0).xyz * _14219[_27246]);
                _27246++;
                continue;
            }
            float3 _5884 = reflect(-_5362, _27210);
            float _14400 = _5884.x;
            float _14405 = _5884.z;
            float2 _14437 = float2((precise::atan2((_387._m29.z * _14400) - (_387._m29.w * _14405), -((_387._m29.w * _14400) + (_387._m29.z * _14405))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5884.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _14369 = _27165 * 5.0;
            int _14372 = min(int(_14369), 4);
            float2 _14458 = (_14437 * float2(_3682[_14372].zw)) - float2(0.5);
            float2 _14460 = floor(_14458);
            float2 _14463 = _14458 - _14460;
            int _14466 = int(_14460.x);
            int _14469 = int(_14460.y);
            int _27250;
            if (_14466 < 0)
            {
                _27250 = _14466 + _3682[_14372].z;
            }
            else
            {
                _27250 = _14466;
            }
            int _27251;
            if (_27250 >= _3682[_14372].z)
            {
                _27251 = _27250 - _3682[_14372].z;
            }
            else
            {
                _27251 = _27250;
            }
            int _14489 = _27251 + 1;
            int _28859 = (_14489 == _3682[_14372].z) ? 0 : _14489;
            int _14504 = min((_14469 + 1), (_3682[_14372].w - 1));
            int _14506 = max(_14469, 0);
            float3 _14559 = float3(_14463.x);
            int _14379 = _14372 + 1;
            float2 _14591 = (_14437 * float2(_3682[_14379].zw)) - float2(0.5);
            float2 _14593 = floor(_14591);
            float2 _14596 = _14591 - _14593;
            int _14599 = int(_14593.x);
            int _14602 = int(_14593.y);
            int _27257;
            if (_14599 < 0)
            {
                _27257 = _14599 + _3682[_14379].z;
            }
            else
            {
                _27257 = _14599;
            }
            int _27258;
            if (_27257 >= _3682[_14379].z)
            {
                _27258 = _27257 - _3682[_14379].z;
            }
            else
            {
                _27258 = _27257;
            }
            int _14622 = _27258 + 1;
            int _28860 = (_14622 == _3682[_14379].z) ? 0 : _14622;
            int _14637 = min((_14602 + 1), (_3682[_14379].w - 1));
            int _14639 = max(_14602, 0);
            float3 _14692 = float3(_14596.x);
            float3 _14394 = mix(mix(mix(_3625.read(uint2((_3682[_14372].xy + int2(_27251, _14506))), 0).xyz, _3625.read(uint2((_3682[_14372].xy + int2(_28859, _14506))), 0).xyz, _14559), mix(_3625.read(uint2((_3682[_14372].xy + int2(_27251, _14504))), 0).xyz, _3625.read(uint2((_3682[_14372].xy + int2(_28859, _14504))), 0).xyz, _14559), float3(_14463.y)), mix(mix(_3625.read(uint2((_3682[_14379].xy + int2(_27258, _14639))), 0).xyz, _3625.read(uint2((_3682[_14379].xy + int2(_28860, _14639))), 0).xyz, _14692), mix(_3625.read(uint2((_3682[_14379].xy + int2(_27258, _14637))), 0).xyz, _3625.read(uint2((_3682[_14379].xy + int2(_28860, _14637))), 0).xyz, _14692), float3(_14596.y)), float3(_14369 - float(_14372))) * _387._m29.y;
            _27301 = fast::max(_27247, float3(0.0)) * _387._m29.y;
            _27289 = _14215.xy;
            _27265 = _14394;
        }
        else
        {
            float4 _14710 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _27165) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _14712 = _14710.x;
            float3 _14747 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26374.y * 0.5) + 0.5)) * _387._m8.w;
            _27301 = _14747;
            _27289 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_14712 * _14712, exp2((-9.27999973297119140625) * _27215)) * _14712) + _14710.y)) + _14710.zw;
            _27265 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5362, _27210).y * 0.5) + 0.5)) * _387._m8.w, _14747, float3(_27165));
        }
        bool _5916;
        if (_5421)
        {
            _5916 = _387._m33.z > 0.5;
        }
        else
        {
            _5916 = _5421;
        }
        float3 _27310;
        if (_5916)
        {
            float3 _27286;
            do
            {
                float _14826 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5373, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27165));
                if (_14826 <= 0.0)
                {
                    _27286 = _27265;
                    break;
                }
                float4 _14851 = _387._m30 * float4(in.m_4657 + ((_26374 - (_387._m31.xyz * dot(_26374, _387._m31.xyz))) * _387._m32.w), 1.0);
                float2 _14864 = ((float2(_14851.x, -_14851.y) / float2(_14851.w)) * 0.5) + float2(0.5);
                float _14868 = _387._m32.z * _27165;
                float3 _27284;
                float _27285;
                _27285 = 0.0;
                _27284 = float3(0.0);
                for (int _27283 = 0; _27283 < 12; )
                {
                    float _14875 = float(_27283);
                    float _14883 = _14875 * 2.3999631404876708984375;
                    float2 _14895 = _14864 + (float2(cos(_14883) * _387._m33.y, sin(_14883)) * (sqrt((_14875 + 0.5) * 0.083333335816860198974609375) * _14868));
                    float2 _14900 = fast::min(_14895, float2(1.0) - _14895);
                    float _14906 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_14900.x, _14900.y));
                    float4 _14914 = _4969.sample(_3627, fast::clamp(_14895, float2(0.0), float2(1.0)), level(0.0));
                    float3 _14916 = _14914.xyz;
                    _27285 += (_14914.w * _14906);
                    _27284 += ((_14916 / (float3(1.0) - fast::min(_14916, float3(0.99500000476837158203125)))) * _14906);
                    _27283++;
                    continue;
                }
                _27286 = mix(_27265, (_27284 * float3(0.083333335816860198974609375)) + (_27265 * (1.0 - (_27285 * 0.083333335816860198974609375))), float3(_14826));
                break;
            } while(false);
            _27310 = _27286;
        }
        else
        {
            _27310 = _27265;
        }
        float3 _5936 = (_5728 * _27289.x) + float3(_27289.y);
        float3 _5941 = (float3(1.0) - _5936) * _5722;
        float3 _5952 = _27343 + (((_5941 * _27301) + (_5936 * _27310)) * _27329);
        float3 _27785;
        float3 _27838;
        float3 _27893;
        if ((_387._m34.x + _387._m34.y) > 0.5)
        {
            float3 _27351;
            if (_387._m34.y > 0.5)
            {
                int _15072 = int(_387._m34.y);
                int _15075 = int(_387._m34.x);
                float3 _27350;
                _27350 = _27301;
                float3 _28649;
                for (int _27349 = 0; _27349 < _15072; _27350 = _28649, _27349++)
                {
                    int _15087 = 8 * (_15075 + _27349);
                    float4 _15296 = as_type<float4>(_2380._m0[_15087 + 3]);
                    float4 _15340 = as_type<float4>(_2380._m0[_15087]);
                    float4 _15346 = as_type<float4>(_2380._m0[_15087 + 1]);
                    float4 _15352 = as_type<float4>(_2380._m0[_15087 + 2]);
                    float3 _15314 = _15340.xyz;
                    float _15318 = _15340.w;
                    float3 _15321 = _15346.xyz;
                    float _15325 = _15346.w;
                    float3 _15328 = _15352.xyz;
                    float _15332 = _15352.w;
                    float3 _15334 = float3(dot(_15314, in.m_4657) + _15318, dot(_15321, in.m_4657) + _15325, dot(_15328, in.m_4657) + _15332);
                    float3 _15096 = _15296.xyz;
                    float _15098 = _15296.w;
                    float _28132;
                    do
                    {
                        float3 _15364 = _15096 - abs(_15334);
                        float _15372 = fast::min(_15364.x, fast::min(_15364.y, _15364.z));
                        if (_15372 <= 0.0)
                        {
                            _28132 = 0.0;
                            break;
                        }
                        if (_15098 <= 0.0)
                        {
                            _28132 = 1.0;
                            break;
                        }
                        float _15384 = fast::min(_15372 / _15098, 1.0);
                        _28132 = (_15384 * _15384) * (3.0 - (2.0 * _15384));
                        break;
                    } while(false);
                    if (_28132 <= 0.0)
                    {
                        _28649 = _27350;
                        continue;
                    }
                    float3 _15107 = as_type<float4>(_2380._m0[_15087 + 4]).xyz;
                    float4 _15405 = as_type<float4>(_2380._m0[_15087 + 5]);
                    int _15411 = int(((device uint*)&_2380._m0[_15087 + 6])[0u]);
                    float _15421 = dot(_15314, _26374);
                    float _15427 = dot(_15321, _26374);
                    float _15433 = dot(_15328, _26374);
                    float3 _15434 = float3(_15421, _15427, _15433);
                    float3 _15127 = (in.m_4657 + (_26374 * _15405.x)) + (_5362 * _15405.y);
                    float3 _15146 = fast::clamp((((float3(dot(_15314, _15127) + _15318, dot(_15321, _15127) + _15325, dot(_15328, _15127) + _15332) + _15096) / fast::max(_15096 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _15107) - float3(0.5), float3(0.0), _15107 - float3(1.0));
                    int3 _15148 = int3(_15107);
                    int3 _15155 = min(int3(_15146), max((_15148 - int3(2)), int3(0)));
                    float3 _15159 = _15146 - float3(_15155);
                    float _15514 = 0.48860299587249755859375 * _15427;
                    float _15517 = 0.48860299587249755859375 * _15433;
                    float _15520 = 0.48860299587249755859375 * _15421;
                    float _15525 = 1.09254801273345947265625 * _15421;
                    float _15528 = _15525 * _15427;
                    float _15534 = (1.09254801273345947265625 * _15427) * _15433;
                    float _15542 = 0.3153919875621795654296875 * (((3.0 * _15433) * _15433) - 1.0);
                    float _15548 = _15525 * _15433;
                    float _15562 = 0.546274006366729736328125 * ((_15421 * _15421) - (_15427 * _15427));
                    int3 _15581 = _15148 - int3(1);
                    int3 _15582 = min(_15155, _15581);
                    int _15587 = _15148.x;
                    int _15591 = _15148.y;
                    int _15599 = _15411 + ((_15582.x + (_15587 * (_15582.y + (_15591 * _15582.z)))) * 4);
                    float3 _15602 = float3(1.0) - _15159;
                    float3 _15620 = (((((float3(_15582) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _15630 = dot(_15620 * rsqrt(fast::max(dot(_15620, _15620), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    float _15633 = _15602.x;
                    float _15635 = _15602.y;
                    float _15636 = _15633 * _15635;
                    float _15638 = _15602.z;
                    int _15662 = _15599 + 3;
                    float _15648 = ((_15636 * _15638) * ((0.25 * (_15630 * _15630)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15662])[1u])).y > 0.5);
                    int _15692 = _15599 + 1;
                    int _15696 = _15599 + 2;
                    float2 _15708 = float2(as_type<half2>(_2380._m0[_15599].y));
                    float2 _15717 = float2(as_type<half2>(_2380._m0[_15692].x));
                    float2 _15726 = float2(as_type<half2>(_2380._m0[_15692].w));
                    float2 _15735 = float2(as_type<half2>(_2380._m0[_15696].z));
                    float3 _15823 = (((((((float3(float2(as_type<half2>(_2380._m0[_15599].x)), _15708.x) * 0.2820949852466583251953125) + (float3(_15708.y, float2(as_type<half2>(_2380._m0[_15599].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_15599].w)), _15717.x) * _15517)) + (float3(_15717.y, float2(as_type<half2>(_2380._m0[_15692].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_15692].z)), _15726.x) * _15528)) + (float3(_15726.y, float2(as_type<half2>(_2380._m0[_15696].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_15696].y)), _15735.x) * _15542)) + (float3(_15735.y, float2(as_type<half2>(_2380._m0[_15696].w))) * _15548);
                    int3 _15851 = min((_15155 + int3(1, 0, 0)), _15581);
                    int _15868 = _15411 + ((_15851.x + (_15587 * (_15851.y + (_15591 * _15851.z)))) * 4);
                    float3 _15889 = (((((float3(_15851) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _15899 = dot(_15889 * rsqrt(fast::max(dot(_15889, _15889), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    float _15905 = _15159.x * _15635;
                    int _15931 = _15868 + 3;
                    float _15917 = ((_15905 * _15638) * ((0.25 * (_15899 * _15899)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15931])[1u])).y > 0.5);
                    int _15961 = _15868 + 1;
                    int _15965 = _15868 + 2;
                    float2 _15977 = float2(as_type<half2>(_2380._m0[_15868].y));
                    float2 _15986 = float2(as_type<half2>(_2380._m0[_15961].x));
                    float2 _15995 = float2(as_type<half2>(_2380._m0[_15961].w));
                    float2 _16004 = float2(as_type<half2>(_2380._m0[_15965].z));
                    float3 _16092 = (((((((float3(float2(as_type<half2>(_2380._m0[_15868].x)), _15977.x) * 0.2820949852466583251953125) + (float3(_15977.y, float2(as_type<half2>(_2380._m0[_15868].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_15868].w)), _15986.x) * _15517)) + (float3(_15986.y, float2(as_type<half2>(_2380._m0[_15961].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_15961].z)), _15995.x) * _15528)) + (float3(_15995.y, float2(as_type<half2>(_2380._m0[_15965].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_15965].y)), _16004.x) * _15542)) + (float3(_16004.y, float2(as_type<half2>(_2380._m0[_15965].w))) * _15548);
                    int3 _16120 = min((_15155 + int3(0, 1, 0)), _15581);
                    int _16137 = _15411 + ((_16120.x + (_15587 * (_16120.y + (_15591 * _16120.z)))) * 4);
                    float3 _16158 = (((((float3(_16120) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _16168 = dot(_16158 * rsqrt(fast::max(dot(_16158, _16158), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    float _16174 = _15633 * _15159.y;
                    int _16200 = _16137 + 3;
                    float _16186 = ((_16174 * _15638) * ((0.25 * (_16168 * _16168)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16200])[1u])).y > 0.5);
                    int _16230 = _16137 + 1;
                    int _16234 = _16137 + 2;
                    float2 _16246 = float2(as_type<half2>(_2380._m0[_16137].y));
                    float2 _16255 = float2(as_type<half2>(_2380._m0[_16230].x));
                    float2 _16264 = float2(as_type<half2>(_2380._m0[_16230].w));
                    float2 _16273 = float2(as_type<half2>(_2380._m0[_16234].z));
                    float3 _16361 = (((((((float3(float2(as_type<half2>(_2380._m0[_16137].x)), _16246.x) * 0.2820949852466583251953125) + (float3(_16246.y, float2(as_type<half2>(_2380._m0[_16137].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_16137].w)), _16255.x) * _15517)) + (float3(_16255.y, float2(as_type<half2>(_2380._m0[_16230].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_16230].z)), _16264.x) * _15528)) + (float3(_16264.y, float2(as_type<half2>(_2380._m0[_16234].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_16234].y)), _16273.x) * _15542)) + (float3(_16273.y, float2(as_type<half2>(_2380._m0[_16234].w))) * _15548);
                    int3 _16389 = min((_15155 + int3(1, 1, 0)), _15581);
                    int _16406 = _15411 + ((_16389.x + (_15587 * (_16389.y + (_15591 * _16389.z)))) * 4);
                    float3 _16427 = (((((float3(_16389) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _16437 = dot(_16427 * rsqrt(fast::max(dot(_16427, _16427), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    float _16443 = _15159.x * _15159.y;
                    int _16469 = _16406 + 3;
                    float _16455 = ((_16443 * _15638) * ((0.25 * (_16437 * _16437)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16469])[1u])).y > 0.5);
                    int _16499 = _16406 + 1;
                    int _16503 = _16406 + 2;
                    float2 _16515 = float2(as_type<half2>(_2380._m0[_16406].y));
                    float2 _16524 = float2(as_type<half2>(_2380._m0[_16499].x));
                    float2 _16533 = float2(as_type<half2>(_2380._m0[_16499].w));
                    float2 _16542 = float2(as_type<half2>(_2380._m0[_16503].z));
                    float3 _16630 = (((((((float3(float2(as_type<half2>(_2380._m0[_16406].x)), _16515.x) * 0.2820949852466583251953125) + (float3(_16515.y, float2(as_type<half2>(_2380._m0[_16406].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_16406].w)), _16524.x) * _15517)) + (float3(_16524.y, float2(as_type<half2>(_2380._m0[_16499].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_16499].z)), _16533.x) * _15528)) + (float3(_16533.y, float2(as_type<half2>(_2380._m0[_16503].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_16503].y)), _16542.x) * _15542)) + (float3(_16542.y, float2(as_type<half2>(_2380._m0[_16503].w))) * _15548);
                    int3 _16658 = min((_15155 + int3(0, 0, 1)), _15581);
                    int _16675 = _15411 + ((_16658.x + (_15587 * (_16658.y + (_15591 * _16658.z)))) * 4);
                    float3 _16696 = (((((float3(_16658) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _16706 = dot(_16696 * rsqrt(fast::max(dot(_16696, _16696), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    int _16738 = _16675 + 3;
                    float _16724 = ((_15636 * _15159.z) * ((0.25 * (_16706 * _16706)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16738])[1u])).y > 0.5);
                    int _16768 = _16675 + 1;
                    int _16772 = _16675 + 2;
                    float2 _16784 = float2(as_type<half2>(_2380._m0[_16675].y));
                    float2 _16793 = float2(as_type<half2>(_2380._m0[_16768].x));
                    float2 _16802 = float2(as_type<half2>(_2380._m0[_16768].w));
                    float2 _16811 = float2(as_type<half2>(_2380._m0[_16772].z));
                    float3 _16899 = (((((((float3(float2(as_type<half2>(_2380._m0[_16675].x)), _16784.x) * 0.2820949852466583251953125) + (float3(_16784.y, float2(as_type<half2>(_2380._m0[_16675].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_16675].w)), _16793.x) * _15517)) + (float3(_16793.y, float2(as_type<half2>(_2380._m0[_16768].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_16768].z)), _16802.x) * _15528)) + (float3(_16802.y, float2(as_type<half2>(_2380._m0[_16772].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_16772].y)), _16811.x) * _15542)) + (float3(_16811.y, float2(as_type<half2>(_2380._m0[_16772].w))) * _15548);
                    float4 _15226 = (((float4((_15823 + (float3(float2(as_type<half2>(_2380._m0[_15662].x)), float2(as_type<half2>(_2380._m0[_15662].y)).x) * _15562)) * _15648, _15648) + float4((_16092 + (float3(float2(as_type<half2>(_2380._m0[_15931].x)), float2(as_type<half2>(_2380._m0[_15931].y)).x) * _15562)) * _15917, _15917)) + float4((_16361 + (float3(float2(as_type<half2>(_2380._m0[_16200].x)), float2(as_type<half2>(_2380._m0[_16200].y)).x) * _15562)) * _16186, _16186)) + float4((_16630 + (float3(float2(as_type<half2>(_2380._m0[_16469].x)), float2(as_type<half2>(_2380._m0[_16469].y)).x) * _15562)) * _16455, _16455)) + float4((_16899 + (float3(float2(as_type<half2>(_2380._m0[_16738].x)), float2(as_type<half2>(_2380._m0[_16738].y)).x) * _15562)) * _16724, _16724);
                    int3 _16927 = min((_15155 + int3(1, 0, 1)), _15581);
                    int _16944 = _15411 + ((_16927.x + (_15587 * (_16927.y + (_15591 * _16927.z)))) * 4);
                    float3 _16965 = (((((float3(_16927) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _16975 = dot(_16965 * rsqrt(fast::max(dot(_16965, _16965), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    int _17007 = _16944 + 3;
                    float _16993 = ((_15905 * _15159.z) * ((0.25 * (_16975 * _16975)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17007])[1u])).y > 0.5);
                    int _17037 = _16944 + 1;
                    int _17041 = _16944 + 2;
                    float2 _17053 = float2(as_type<half2>(_2380._m0[_16944].y));
                    float2 _17062 = float2(as_type<half2>(_2380._m0[_17037].x));
                    float2 _17071 = float2(as_type<half2>(_2380._m0[_17037].w));
                    float2 _17080 = float2(as_type<half2>(_2380._m0[_17041].z));
                    float3 _17168 = (((((((float3(float2(as_type<half2>(_2380._m0[_16944].x)), _17053.x) * 0.2820949852466583251953125) + (float3(_17053.y, float2(as_type<half2>(_2380._m0[_16944].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_16944].w)), _17062.x) * _15517)) + (float3(_17062.y, float2(as_type<half2>(_2380._m0[_17037].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_17037].z)), _17071.x) * _15528)) + (float3(_17071.y, float2(as_type<half2>(_2380._m0[_17041].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_17041].y)), _17080.x) * _15542)) + (float3(_17080.y, float2(as_type<half2>(_2380._m0[_17041].w))) * _15548);
                    int3 _17196 = min((_15155 + int3(0, 1, 1)), _15581);
                    int _17213 = _15411 + ((_17196.x + (_15587 * (_17196.y + (_15591 * _17196.z)))) * 4);
                    float3 _17234 = (((((float3(_17196) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _17244 = dot(_17234 * rsqrt(fast::max(dot(_17234, _17234), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    int _17276 = _17213 + 3;
                    float _17262 = ((_16174 * _15159.z) * ((0.25 * (_17244 * _17244)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17276])[1u])).y > 0.5);
                    int _17306 = _17213 + 1;
                    int _17310 = _17213 + 2;
                    float2 _17322 = float2(as_type<half2>(_2380._m0[_17213].y));
                    float2 _17331 = float2(as_type<half2>(_2380._m0[_17306].x));
                    float2 _17340 = float2(as_type<half2>(_2380._m0[_17306].w));
                    float2 _17349 = float2(as_type<half2>(_2380._m0[_17310].z));
                    float3 _17437 = (((((((float3(float2(as_type<half2>(_2380._m0[_17213].x)), _17322.x) * 0.2820949852466583251953125) + (float3(_17322.y, float2(as_type<half2>(_2380._m0[_17213].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_17213].w)), _17331.x) * _15517)) + (float3(_17331.y, float2(as_type<half2>(_2380._m0[_17306].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_17306].z)), _17340.x) * _15528)) + (float3(_17340.y, float2(as_type<half2>(_2380._m0[_17310].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_17310].y)), _17349.x) * _15542)) + (float3(_17349.y, float2(as_type<half2>(_2380._m0[_17310].w))) * _15548);
                    int3 _17465 = min((_15155 + int3(1)), _15581);
                    int _17482 = _15411 + ((_17465.x + (_15587 * (_17465.y + (_15591 * _17465.z)))) * 4);
                    float3 _17503 = (((((float3(_17465) + float3(0.5)) / _15107) * _15096) * 2.0) - _15096) - _15334;
                    float _17513 = dot(_17503 * rsqrt(fast::max(dot(_17503, _17503), 1.0000000133514319600180897396058e-10)), _15434) + 1.0;
                    int _17545 = _17482 + 3;
                    float _17531 = ((_16443 * _15159.z) * ((0.25 * (_17513 * _17513)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17545])[1u])).y > 0.5);
                    int _17575 = _17482 + 1;
                    int _17579 = _17482 + 2;
                    float2 _17591 = float2(as_type<half2>(_2380._m0[_17482].y));
                    float2 _17600 = float2(as_type<half2>(_2380._m0[_17575].x));
                    float2 _17609 = float2(as_type<half2>(_2380._m0[_17575].w));
                    float2 _17618 = float2(as_type<half2>(_2380._m0[_17579].z));
                    float3 _17706 = (((((((float3(float2(as_type<half2>(_2380._m0[_17482].x)), _17591.x) * 0.2820949852466583251953125) + (float3(_17591.y, float2(as_type<half2>(_2380._m0[_17482].z))) * _15514)) + (float3(float2(as_type<half2>(_2380._m0[_17482].w)), _17600.x) * _15517)) + (float3(_17600.y, float2(as_type<half2>(_2380._m0[_17575].y))) * _15520)) + (float3(float2(as_type<half2>(_2380._m0[_17575].z)), _17609.x) * _15528)) + (float3(_17609.y, float2(as_type<half2>(_2380._m0[_17579].x))) * _15534)) + (float3(float2(as_type<half2>(_2380._m0[_17579].y)), _17618.x) * _15542)) + (float3(_17618.y, float2(as_type<half2>(_2380._m0[_17579].w))) * _15548);
                    float4 _15265 = ((_15226 + float4((_17168 + (float3(float2(as_type<half2>(_2380._m0[_17007].x)), float2(as_type<half2>(_2380._m0[_17007].y)).x) * _15562)) * _16993, _16993)) + float4((_17437 + (float3(float2(as_type<half2>(_2380._m0[_17276].x)), float2(as_type<half2>(_2380._m0[_17276].y)).x) * _15562)) * _17262, _17262)) + float4((_17706 + (float3(float2(as_type<half2>(_2380._m0[_17545].x)), float2(as_type<half2>(_2380._m0[_17545].y)).x) * _15562)) * _17531, _17531);
                    float _15269 = _15265.w;
                    float3 _28650;
                    if (_15269 > 9.9999997473787516355514526367188e-06)
                    {
                        _28650 = mix(_27350, (fast::max(_15265.xyz, float3(0.0)) / float3(_15269)) * _15405.z, float3(_28132));
                    }
                    else
                    {
                        _28650 = _27350;
                    }
                    _28649 = _28650;
                }
                _27351 = _27350;
            }
            else
            {
                _27351 = _27301;
            }
            float3 _27579;
            if (_387._m34.x > 0.5)
            {
                float3 _27388;
                if (_5867)
                {
                    float3 _6001 = reflect(-_5362, _27210);
                    float _17771 = _6001.x;
                    float _17776 = _6001.z;
                    float2 _17808 = float2((precise::atan2((_387._m29.z * _17771) - (_387._m29.w * _17776), -((_387._m29.w * _17771) + (_387._m29.z * _17776))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_6001.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17740 = _27165 * 5.0;
                    int _17743 = min(int(_17740), 4);
                    float2 _17829 = (_17808 * float2(_3682[_17743].zw)) - float2(0.5);
                    float2 _17831 = floor(_17829);
                    float2 _17834 = _17829 - _17831;
                    int _17837 = int(_17831.x);
                    int _17840 = int(_17831.y);
                    int _27374;
                    if (_17837 < 0)
                    {
                        _27374 = _17837 + _3682[_17743].z;
                    }
                    else
                    {
                        _27374 = _17837;
                    }
                    int _27375;
                    if (_27374 >= _3682[_17743].z)
                    {
                        _27375 = _27374 - _3682[_17743].z;
                    }
                    else
                    {
                        _27375 = _27374;
                    }
                    int _17860 = _27375 + 1;
                    int _28861 = (_17860 == _3682[_17743].z) ? 0 : _17860;
                    int _17875 = min((_17840 + 1), (_3682[_17743].w - 1));
                    int _17877 = max(_17840, 0);
                    float3 _17930 = float3(_17834.x);
                    int _17750 = _17743 + 1;
                    float2 _17962 = (_17808 * float2(_3682[_17750].zw)) - float2(0.5);
                    float2 _17964 = floor(_17962);
                    float2 _17967 = _17962 - _17964;
                    int _17970 = int(_17964.x);
                    int _17973 = int(_17964.y);
                    int _27381;
                    if (_17970 < 0)
                    {
                        _27381 = _17970 + _3682[_17750].z;
                    }
                    else
                    {
                        _27381 = _17970;
                    }
                    int _27382;
                    if (_27381 >= _3682[_17750].z)
                    {
                        _27382 = _27381 - _3682[_17750].z;
                    }
                    else
                    {
                        _27382 = _27381;
                    }
                    int _17993 = _27382 + 1;
                    int _28862 = (_17993 == _3682[_17750].z) ? 0 : _17993;
                    int _18008 = min((_17973 + 1), (_3682[_17750].w - 1));
                    int _18010 = max(_17973, 0);
                    float3 _18063 = float3(_17967.x);
                    float3 _17765 = mix(mix(mix(_3625.read(uint2((_3682[_17743].xy + int2(_27375, _17877))), 0).xyz, _3625.read(uint2((_3682[_17743].xy + int2(_28861, _17877))), 0).xyz, _17930), mix(_3625.read(uint2((_3682[_17743].xy + int2(_27375, _17875))), 0).xyz, _3625.read(uint2((_3682[_17743].xy + int2(_28861, _17875))), 0).xyz, _17930), float3(_17834.y)), mix(mix(_3625.read(uint2((_3682[_17750].xy + int2(_27382, _18010))), 0).xyz, _3625.read(uint2((_3682[_17750].xy + int2(_28862, _18010))), 0).xyz, _18063), mix(_3625.read(uint2((_3682[_17750].xy + int2(_27382, _18008))), 0).xyz, _3625.read(uint2((_3682[_17750].xy + int2(_28862, _18008))), 0).xyz, _18063), float3(_17967.y)), float3(_17740 - float(_17743))) * _387._m29.y;
                    _27388 = _17765;
                }
                else
                {
                    _27388 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5362, _27210).y * 0.5) + 0.5)) * _387._m8.w, _27301, float3(_27165));
                }
                float3 _6021 = reflect(-_5362, _27210);
                int _18129 = int(_387._m34.x);
                float _27404;
                float3 _27470;
                _27470 = float3(0.0);
                _27404 = 0.0;
                float _28663;
                float3 _28664;
                for (int _27403 = 0; _27403 < _18129; _27470 = _28664, _27404 = _28663, _27403++)
                {
                    if (_27404 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _18141 = _27403 * 8;
                    float4 _18256 = as_type<float4>(_2380._m0[_18141]);
                    float4 _18262 = as_type<float4>(_2380._m0[_18141 + 1]);
                    float4 _18268 = as_type<float4>(_2380._m0[_18141 + 2]);
                    float3 _18230 = _18256.xyz;
                    float3 _18237 = _18262.xyz;
                    float3 _18244 = _18268.xyz;
                    float3 _18250 = float3(dot(_18230, in.m_4657) + _18256.w, dot(_18237, in.m_4657) + _18262.w, dot(_18244, in.m_4657) + _18268.w);
                    float4 _18274 = as_type<float4>(_2380._m0[_18141 + 3]);
                    float _18152 = _18274.w;
                    float _27405;
                    do
                    {
                        float3 _18286 = _18274.xyz - abs(_18250);
                        float _18294 = fast::min(_18286.x, fast::min(_18286.y, _18286.z));
                        if (_18294 <= 0.0)
                        {
                            _27405 = 0.0;
                            break;
                        }
                        if (_18152 <= 0.0)
                        {
                            _27405 = 1.0;
                            break;
                        }
                        float _18306 = fast::min(_18294 / _18152, 1.0);
                        _27405 = (_18306 * _18306) * (3.0 - (2.0 * _18306));
                        break;
                    } while(false);
                    if (_27405 <= 0.0)
                    {
                        _28664 = _27470;
                        _28663 = _27404;
                        continue;
                    }
                    float4 _18321 = as_type<float4>(_2380._m0[_18141 + 4]);
                    float4 _18327 = as_type<float4>(_2380._m0[_18141 + 5]);
                    float3 _18350 = float3(dot(_18230, _6021), dot(_18237, _6021), dot(_18244, _6021));
                    float3 _27407;
                    if (_18321.w > 0.5)
                    {
                        float3 _18174 = _18321.xyz;
                        float3 _18380 = -_18174;
                        float3 _18382 = fast::clamp(_18250, _18380, _18174);
                        float3 _18392 = step(float3(9.9999999747524270787835121154785e-07), abs(_18350));
                        float3 _18402 = mix(float3(1000000015047466219876688855040.0), (mix(_18380, _18174, step(float3(0.0), _18350)) - _18382) / mix(float3(9.9999999747524270787835121154785e-07), _18350, _18392), _18392);
                        float3 _18418 = (_18382 + (_18350 * fast::max(fast::min(_18402.x, fast::min(_18402.y, _18402.z)), 0.0))) - _18327.xyz;
                        float3 _27406;
                        if (dot(_18418, _18418) > 9.9999999600419720025001879548654e-13)
                        {
                            _27406 = fast::normalize(_18418);
                        }
                        else
                        {
                            _27406 = _18350;
                        }
                        _27407 = _27406;
                    }
                    else
                    {
                        _27407 = _18350;
                    }
                    int _18435 = int(((device uint*)&_2380._m0[_18141 + 6])[0u]);
                    float2 _18485 = float2((precise::atan2(_27407.x, -_27407.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_27407.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _18451 = _27165 * 5.0;
                    int _18454 = min(int(_18451), 4);
                    int _18525 = _18435 + _2451[_18454].x;
                    float2 _18532 = (_18485 * float2(_2451[_18454].yz)) - float2(0.5);
                    float2 _18534 = floor(_18532);
                    float2 _18537 = _18532 - _18534;
                    int _18540 = int(_18534.x);
                    int _18543 = int(_18534.y);
                    int _27408;
                    if (_18540 < 0)
                    {
                        _27408 = _18540 + _2451[_18454].y;
                    }
                    else
                    {
                        _27408 = _18540;
                    }
                    int _27409;
                    if (_27408 >= _2451[_18454].y)
                    {
                        _27409 = _27408 - _2451[_18454].y;
                    }
                    else
                    {
                        _27409 = _27408;
                    }
                    int _18563 = _27409 + 1;
                    int _28863 = (_18563 == _2451[_18454].y) ? 0 : _18563;
                    int _18631 = _18525 + (max(_18543, 0) * _2451[_18454].y);
                    int _18633 = _18631 + _27409;
                    int _18635 = _18633 >> 1;
                    uint2 _27415;
                    if ((_18633 & 1) == 0)
                    {
                        _27415 = _2380._m0[_18635].xy;
                    }
                    else
                    {
                        _27415 = _2380._m0[_18635].zw;
                    }
                    int _18671 = _18631 + _28863;
                    int _18673 = _18671 >> 1;
                    uint2 _27417;
                    if ((_18671 & 1) == 0)
                    {
                        _27417 = _2380._m0[_18673].xy;
                    }
                    else
                    {
                        _27417 = _2380._m0[_18673].zw;
                    }
                    int _18707 = _18525 + (min((_18543 + 1), (_2451[_18454].z - 1)) * _2451[_18454].y);
                    int _18709 = _18707 + _27409;
                    int _18711 = _18709 >> 1;
                    uint2 _27420;
                    if ((_18709 & 1) == 0)
                    {
                        _27420 = _2380._m0[_18711].xy;
                    }
                    else
                    {
                        _27420 = _2380._m0[_18711].zw;
                    }
                    int _18747 = _18707 + _28863;
                    int _18749 = _18747 >> 1;
                    uint2 _27421;
                    if ((_18747 & 1) == 0)
                    {
                        _27421 = _2380._m0[_18749].xy;
                    }
                    else
                    {
                        _27421 = _2380._m0[_18749].zw;
                    }
                    float3 _18609 = float3(_18537.x);
                    int _18460 = _18454 + 1;
                    int _18812 = _18435 + _2451[_18460].x;
                    float2 _18819 = (_18485 * float2(_2451[_18460].yz)) - float2(0.5);
                    float2 _18821 = floor(_18819);
                    float2 _18824 = _18819 - _18821;
                    int _18827 = int(_18821.x);
                    int _18830 = int(_18821.y);
                    int _27422;
                    if (_18827 < 0)
                    {
                        _27422 = _18827 + _2451[_18460].y;
                    }
                    else
                    {
                        _27422 = _18827;
                    }
                    int _27423;
                    if (_27422 >= _2451[_18460].y)
                    {
                        _27423 = _27422 - _2451[_18460].y;
                    }
                    else
                    {
                        _27423 = _27422;
                    }
                    int _18850 = _27423 + 1;
                    int _28864 = (_18850 == _2451[_18460].y) ? 0 : _18850;
                    int _18918 = _18812 + (max(_18830, 0) * _2451[_18460].y);
                    int _18920 = _18918 + _27423;
                    int _18922 = _18920 >> 1;
                    uint2 _27429;
                    if ((_18920 & 1) == 0)
                    {
                        _27429 = _2380._m0[_18922].xy;
                    }
                    else
                    {
                        _27429 = _2380._m0[_18922].zw;
                    }
                    int _18958 = _18918 + _28864;
                    int _18960 = _18958 >> 1;
                    uint2 _27431;
                    if ((_18958 & 1) == 0)
                    {
                        _27431 = _2380._m0[_18960].xy;
                    }
                    else
                    {
                        _27431 = _2380._m0[_18960].zw;
                    }
                    int _18994 = _18812 + (min((_18830 + 1), (_2451[_18460].z - 1)) * _2451[_18460].y);
                    int _18996 = _18994 + _27423;
                    int _18998 = _18996 >> 1;
                    uint2 _27434;
                    if ((_18996 & 1) == 0)
                    {
                        _27434 = _2380._m0[_18998].xy;
                    }
                    else
                    {
                        _27434 = _2380._m0[_18998].zw;
                    }
                    int _19034 = _18994 + _28864;
                    int _19036 = _19034 >> 1;
                    uint2 _27435;
                    if ((_19034 & 1) == 0)
                    {
                        _27435 = _2380._m0[_19036].xy;
                    }
                    else
                    {
                        _27435 = _2380._m0[_19036].zw;
                    }
                    float3 _18896 = float3(_18824.x);
                    float3 _18190 = mix(mix(mix(float3(float2(as_type<half2>(_27415.x)), float2(as_type<half2>(_27415.y)).x), float3(float2(as_type<half2>(_27417.x)), float2(as_type<half2>(_27417.y)).x), _18609), mix(float3(float2(as_type<half2>(_27420.x)), float2(as_type<half2>(_27420.y)).x), float3(float2(as_type<half2>(_27421.x)), float2(as_type<half2>(_27421.y)).x), _18609), float3(_18537.y)), mix(mix(float3(float2(as_type<half2>(_27429.x)), float2(as_type<half2>(_27429.y)).x), float3(float2(as_type<half2>(_27431.x)), float2(as_type<half2>(_27431.y)).x), _18896), mix(float3(float2(as_type<half2>(_27434.x)), float2(as_type<half2>(_27434.y)).x), float3(float2(as_type<half2>(_27435.x)), float2(as_type<half2>(_27435.y)).x), _18896), float3(_18824.y)), float3(_18451 - float(_18454))) * _18327.w;
                    float _18194 = _27405 * (1.0 - _27404);
                    _28664 = _27470 + (_18190 * _18194);
                    _28663 = _27404 + _18194;
                }
                float3 _18212 = _27470 + (_27388 * (1.0 - _27404));
                bool _6038;
                if (_5421)
                {
                    _6038 = _387._m33.z > 0.5;
                }
                else
                {
                    _6038 = _5421;
                }
                float3 _27580;
                if (_6038)
                {
                    float3 _27546;
                    do
                    {
                        float _19121 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5373, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27165));
                        if (_19121 <= 0.0)
                        {
                            _27546 = _18212;
                            break;
                        }
                        float4 _19146 = _387._m30 * float4(in.m_4657 + ((_26374 - (_387._m31.xyz * dot(_26374, _387._m31.xyz))) * _387._m32.w), 1.0);
                        float2 _19159 = ((float2(_19146.x, -_19146.y) / float2(_19146.w)) * 0.5) + float2(0.5);
                        float _19163 = _387._m32.z * _27165;
                        float3 _27544;
                        float _27545;
                        _27545 = 0.0;
                        _27544 = float3(0.0);
                        for (int _27543 = 0; _27543 < 12; )
                        {
                            float _19170 = float(_27543);
                            float _19178 = _19170 * 2.3999631404876708984375;
                            float2 _19190 = _19159 + (float2(cos(_19178) * _387._m33.y, sin(_19178)) * (sqrt((_19170 + 0.5) * 0.083333335816860198974609375) * _19163));
                            float2 _19195 = fast::min(_19190, float2(1.0) - _19190);
                            float _19201 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_19195.x, _19195.y));
                            float4 _19209 = _4969.sample(_3627, fast::clamp(_19190, float2(0.0), float2(1.0)), level(0.0));
                            float3 _19211 = _19209.xyz;
                            _27545 += (_19209.w * _19201);
                            _27544 += ((_19211 / (float3(1.0) - fast::min(_19211, float3(0.99500000476837158203125)))) * _19201);
                            _27543++;
                            continue;
                        }
                        _27546 = mix(_18212, (_27544 * float3(0.083333335816860198974609375)) + (_18212 * (1.0 - (_27545 * 0.083333335816860198974609375))), float3(_19121));
                        break;
                    } while(false);
                    _27580 = _27546;
                }
                else
                {
                    _27580 = _18212;
                }
                _27579 = _27580;
            }
            else
            {
                _27579 = _27310;
            }
            _27893 = _5952 + (((_5941 * (_27351 - _27301)) + (_5936 * (_27579 - _27310))) * _27329);
            _27838 = _27579;
            _27785 = _27351;
        }
        else
        {
            _27893 = _5952;
            _27838 = _27310;
            _27785 = _27301;
        }
        bool _27723;
        float2 _27724;
        float3 _27731;
        float3 _27738;
        float _27746;
        float3 _27755;
        float3 _27764;
        float _27774;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _27774 = 1.0;
                _27764 = float3(0.0, 1.0, 0.0);
                _27755 = float3(0.0);
                _27746 = 1.0;
                _27738 = float3(0.0);
                _27731 = float3(0.0);
                _27724 = float2(0.0);
                _27723 = false;
                break;
            }
            int _19298 = int(_387._m35.x);
            int _19301 = int(_387._m35.y);
            int _19304 = _19298 * _19301;
            int _19561 = int(_387._m35.w + 0.5);
            float _19314 = float(1 << int(_387._m35.z));
            float2 _19316 = float2(int2(gl_FragCoord.xy)) / float2(_19314);
            int2 _19319 = int2(floor(_19316));
            float2 _19323 = _19316 - float2(_19319);
            float _19329 = length(_5361);
            float _19334 = fwidth(_19329);
            float _19342 = ((0.00999999977648258209228515625 * _19329) + 0.00999999977648258209228515625) + ((1.5 * _19334) * _19314);
            float _27682;
            float _27683;
            float3 _27684;
            float3 _27686;
            float _27689;
            float2 _27691;
            float3 _27693;
            float3 _27698;
            _27698 = float3(0.0);
            _27693 = float3(0.0);
            _27691 = float2(0.0);
            _27689 = 0.0;
            _27686 = float3(0.0);
            _27684 = float3(0.0);
            _27683 = 0.0;
            _27682 = 0.0;
            float _28674;
            float _28679;
            float3 _28684;
            float3 _28688;
            float _28691;
            float2 _28694;
            float3 _28696;
            float3 _28698;
            for (int _27681 = 0; _27681 < 4; _27698 = _28698, _27693 = _28696, _27691 = _28694, _27689 = _28691, _27686 = _28688, _27684 = _28684, _27683 = _28679, _27682 = _28674, _27681++)
            {
                int2 _19352 = int2(_27681 & 1, _27681 >> 1);
                int2 _19361 = min((_19319 + _19352), int2(_19298 - 1, _19301 - 1));
                int _19368 = (_19361.y * _19298) + _19361.x;
                if (abs(as_type<float>(_1774._m0[_19368] & 4294967040u) - _19329) > _19342)
                {
                    _28698 = _27698;
                    _28696 = _27693;
                    _28694 = _27691;
                    _28691 = _27689;
                    _28688 = _27686;
                    _28684 = _27684;
                    _28679 = _27683;
                    _28674 = _27682;
                    continue;
                }
                float2 _19387 = mix(float2(1.0) - _19323, _19323, float2(_19352));
                float _19393 = fast::max(_19387.x * _19387.y, 0.00999999977648258209228515625);
                float3 _28687;
                if ((_19561 & 1) != 0)
                {
                    float2 _19414 = unpack_snorm2x16_to_float(_1774._m0[_19304 + _19368]);
                    float _19567 = _19414.x;
                    float _19571 = _19414.y;
                    float _19573 = (1.0 - abs(_19567)) - abs(_19571);
                    float3 _19576 = float3(_19567, _19571, _19573);
                    float3 _27703;
                    if (_19573 < 0.0)
                    {
                        float2 _19595 = (float2(1.0) - abs(_19576.yx)) * float2((_19567 >= 0.0) ? 1.0 : (-1.0), (_19571 >= 0.0) ? 1.0 : (-1.0));
                        float3 _25633 = _19576;
                        _25633.x = _19595.x;
                        _25633.y = _19595.y;
                        _27703 = _25633;
                    }
                    else
                    {
                        _27703 = _19576;
                    }
                    _28687 = _27684 + (fast::normalize(_27703) * _19393);
                }
                else
                {
                    _28687 = _27684;
                }
                float3 _28690;
                float _28693;
                if ((_19561 & 2) != 0)
                {
                    int _19428 = (2 * _19304) + _19368;
                    _28693 = _27689 + (_19393 * as_type<float>(_1774._m0[(3 * _19304) + _19368]));
                    _28690 = _27686 + ((float3(float(_1774._m0[_19428] & 511u), float((_1774._m0[_19428] >> uint(9)) & 511u), float((_1774._m0[_19428] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19428] >> uint(27)) - 24))) * _19393);
                }
                else
                {
                    _28693 = _27689;
                    _28690 = _27686;
                }
                float2 _28695;
                float3 _28697;
                float3 _28699;
                if ((_19561 & 4) != 0)
                {
                    float2 _19457 = float2(as_type<half2>(_1774._m0[(5 * _19304) + _19368]));
                    int _19465 = (4 * _19304) + _19368;
                    int _19479 = (6 * _19304) + _19368;
                    _28699 = _27698 + ((float3(float(_1774._m0[_19479] & 511u), float((_1774._m0[_19479] >> uint(9)) & 511u), float((_1774._m0[_19479] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19479] >> uint(27)) - 24))) * (_19393 * _19457.y));
                    _28697 = _27693 + ((float3(float(_1774._m0[_19465] & 511u), float((_1774._m0[_19465] >> uint(9)) & 511u), float((_1774._m0[_19465] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19465] >> uint(27)) - 24))) * (_19393 * _19457.x));
                    _28695 = _27691 + (_19457 * _19393);
                }
                else
                {
                    _28699 = _27698;
                    _28697 = _27693;
                    _28695 = _27691;
                }
                _28698 = _28699;
                _28696 = _28697;
                _28694 = _28695;
                _28691 = _28693;
                _28688 = _28690;
                _28684 = _28687;
                _28679 = _27683 + (_19393 * float(_1774._m0[_19368] & 255u));
                _28674 = _27682 + _19393;
            }
            if (_27682 < 9.9999997473787516355514526367188e-05)
            {
                _27774 = 1.0;
                _27764 = float3(0.0, 1.0, 0.0);
                _27755 = float3(0.0);
                _27746 = 1.0;
                _27738 = float3(0.0);
                _27731 = float3(0.0);
                _27724 = float2(0.0);
                _27723 = false;
                break;
            }
            float3 _27773;
            if (dot(_27684, _27684) > 9.9999999392252902907785028219223e-09)
            {
                _27773 = fast::normalize(_27684);
            }
            else
            {
                _27773 = float3(0.0, 1.0, 0.0);
            }
            float3 _27694;
            if (_27691.x > 9.9999997473787516355514526367188e-06)
            {
                _27694 = _27693 / float3(_27691.x);
            }
            else
            {
                _27694 = float3(0.0);
            }
            float3 _27699;
            if (_27691.y > 9.9999997473787516355514526367188e-06)
            {
                _27699 = _27698 / float3(_27691.y);
            }
            else
            {
                _27699 = float3(0.0);
            }
            _27774 = _27683 / (255.0 * _27682);
            _27764 = _27773;
            _27755 = _27686 / float3(_27682);
            _27746 = _27689 / _27682;
            _27738 = _27694;
            _27731 = _27699;
            _27724 = _27691 / float2(_27682);
            _27723 = true;
            break;
        } while(false);
        float3 _28090;
        if (_27723)
        {
            bool _19689;
            int _19726;
            float3 _27796;
            do
            {
                _19726 = int(_387._m35.w + 0.5);
                _19689 = (_19726 & 1) != 0;
                float3 _27795;
                if (_19689)
                {
                    _27795 = fast::max(float3(_27774), ((((((_5722 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _27774) + ((_5722 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _27774) + ((_5722 * 2.755199909210205078125) + float3(0.69029998779296875))) * _27774);
                }
                else
                {
                    _27795 = float3(1.0);
                }
                float3 _19700 = _27785 * _27795;
                if ((_19726 & 2) == 0)
                {
                    _27796 = _19700;
                    break;
                }
                _27796 = mix(_19700, _27755 + (_19700 * _27746), float3(_387._m36.y));
                break;
            } while(false);
            float3 _27866;
            do
            {
                float3 _27865;
                if (_19689)
                {
                    float _19780 = sqrt(fast::clamp(1.0 - _27774, 0.0, 1.0));
                    _27865 = _27838 * smoothstep((_19780 - 0.20000000298023223876953125) - _27165, _19780, dot(_27764, reflect(-_5362, _27210)));
                }
                else
                {
                    _27865 = _27838;
                }
                if ((_19726 & 4) == 0)
                {
                    _27866 = _27865;
                    break;
                }
                float _19802 = fast::max(_387._m36.w, 0.00999999977648258209228515625);
                float _19807 = fast::clamp(_27165 / (0.5 * _19802), 0.0, 1.0);
                _27866 = mix(_27865, mix(_27738, _27731, float3(_19807)), float3(fast::clamp((mix(_27724.x, _27724.y, _19807) * (1.0 - smoothstep(0.60000002384185791015625 * _19802, _19802, _27165))) * _387._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _28090 = _27893 + (((_5941 * (_27796 - _27785)) + (_5936 * (_27866 - _27838))) * _27329);
        }
        else
        {
            _28090 = _27893;
        }
        float3 _28313;
        if (_387._m13.w > 0.5)
        {
            float2 _19872 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _19900 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _19872.y) * _387._m13.x) + _19872.x);
            uint _19902 = _19900 >> uint(2);
            uint _19904 = _19900 & 3u;
            uint _19908 = _4784._m0[_19902][_19904] & 65535u;
            uint _19910 = _4784._m0[_19902][_19904] >> uint(16);
            float3 _28089;
            _28089 = _28090;
            float3 _6216;
            spvUnsafeArray<float2, 3> _20474;
            spvUnsafeArray<float2, 3> _20475;
            spvUnsafeArray<float2, 3> _20837;
            spvUnsafeArray<float2, 3> _20838;
            for (uint _27903 = _19908; _27903 < (_19908 + _19910); _28089 = _6216, _27903++)
            {
                uint _19916 = _27903 / 3u;
                uint _19929 = (_4805._m0[_19916 >> uint(2)][_19916 & 3u] >> ((_27903 - (_19916 * 3u)) * 10u)) & 1023u;
                float3 _19946 = _4650._m0[_19929].xyz - in.m_4657;
                float _19949 = dot(_19946, _19946);
                float _19953 = _19949 * _4650._m0[_19929].w;
                float _19958 = fast::clamp(1.0 - (_19953 * _19953), 0.0, 1.0);
                float3 _19963 = _19946 * rsqrt(fast::max(_19949, 9.9999999392252902907785028219223e-09));
                float _19981 = fast::clamp((dot(-_19963, _4692._m0[_19929].xyz) * _4684._m0[_19929].w) + _4692._m0[_19929].w, 0.0, 1.0);
                float3 _19994 = _4684._m0[_19929].xyz * ((((_19958 * _19958) * _19981) * _19981) / fast::max(_19949, 9.9999997473787516355514526367188e-05));
                float3 _28087;
                if (_5378)
                {
                    float _27940;
                    do
                    {
                        uint _20032 = uint(_387._m21.z);
                        if (_19929 < _20032)
                        {
                            float _20054 = _387._m26[_19929].z * fast::max((_387._m15[_19929] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _20078 = _387._m15[_19929] * float4((in.m_4657 + (_5373 * (_20054 * _387._m25.x))) + (_19963 * (_20054 * _387._m25.y)), 1.0);
                            float _20080 = _20078.w;
                            if (_20080 <= 0.0)
                            {
                                _27940 = 1.0;
                                break;
                            }
                            float3 _20089 = _20078.xyz / float3(_20080);
                            float _20091 = _20089.x;
                            bool _20092 = _20091 < 0.0;
                            bool _20099;
                            if (!_20092)
                            {
                                _20099 = _20091 > 1.0;
                            }
                            else
                            {
                                _20099 = _20092;
                            }
                            bool _20106;
                            if (!_20099)
                            {
                                _20106 = _20089.y < 0.0;
                            }
                            else
                            {
                                _20106 = _20099;
                            }
                            bool _20113;
                            if (!_20106)
                            {
                                _20113 = _20089.y > 1.0;
                            }
                            else
                            {
                                _20113 = _20106;
                            }
                            bool _20120;
                            if (!_20113)
                            {
                                _20120 = _20089.z > 1.0;
                            }
                            else
                            {
                                _20120 = _20113;
                            }
                            if (_20120)
                            {
                                _27940 = 1.0;
                                break;
                            }
                            float _20126 = _20089.z;
                            float2 _20299 = _387._m26[_19929].xy + (_20089.xy * _387._m23.zw);
                            float2 _20312 = _387._m22.xy * 0.5;
                            float4 _20325 = float4(_387._m26[_19929].xy + _20312, (_387._m26[_19929].xy + _387._m23.zw) - _20312);
                            float _27938;
                            do
                            {
                                int _20342 = int(_387._m25.z);
                                if (_20342 > 0)
                                {
                                    float2 _20376 = _387._m22.xy * _387._m25.w;
                                    float _20378 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _20386 = 1.0 / float(_20342);
                                    float _27936;
                                    float _27937;
                                    float2 _27939;
                                    _27939 = float2(cos(_20378), sin(_20378));
                                    _27937 = 0.0;
                                    _27936 = 0.0;
                                    for (int _27935 = 0; _27935 < _20342; )
                                    {
                                        float _20397 = (float(_27935) + 0.5) * _20386;
                                        float2 _20401 = _27939 * sqrt(_20397);
                                        float _20404 = 1.0 - (0.5 * _20397);
                                        _27939 = float2((_27939.x * (-0.7373688220977783203125)) - (_27939.y * 0.675490319728851318359375), (_27939.x * 0.675490319728851318359375) + (_27939.y * (-0.7373688220977783203125)));
                                        _27937 += _20404;
                                        _27936 += (_20404 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20299 + (_20401 * _20376), _20325.xy, _20325.zw), _20126).xy, _20126));
                                        _27935++;
                                        continue;
                                    }
                                    _27938 = _27936 / _27937;
                                    break;
                                }
                                float _27934;
                                do
                                {
                                    int _20490 = int(_387._m22.z);
                                    if (_20490 <= 0)
                                    {
                                        float2 _20500 = fast::clamp(_20299, _20325.xy, _20325.zw);
                                        _27934 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_20500, _20126).xy, _20126);
                                        break;
                                    }
                                    float2 _20513 = (_20299 / _387._m22.xy) + float2(0.5);
                                    float2 _20514 = floor(_20513);
                                    float2 _20519 = _20513 - _20514;
                                    float2 _20522 = _20514 - float2(0.5);
                                    bool _20526 = _20490 == 1;
                                    if (_20526)
                                    {
                                        float2 _20529 = _20519 * 2.0;
                                        _20474[0] = float2(3.0) - _20529;
                                        _20474[1] = float2(1.0) + _20529;
                                        _20475[0] = ((float2(2.0) - _20519) / _20474[0]) - float2(1.0);
                                        _20475[1] = (_20519 / _20474[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20556 = _20519 * 3.0;
                                        _20474[0] = float2(4.0) - _20556;
                                        _20474[1] = float2(7.0);
                                        _20474[2] = float2(1.0) + _20556;
                                        _20475[0] = ((float2(3.0) - (_20519 * 2.0)) / _20474[0]) - float2(2.0);
                                        _20475[1] = (float2(3.0) + _20519) / _20474[1];
                                        _20475[2] = (_20519 / _20474[2]) + float2(2.0);
                                    }
                                    int _28866 = _20526 ? 2 : 3;
                                    int _27924;
                                    float _27927;
                                    _27927 = 0.0;
                                    _27924 = 0;
                                    float _27933;
                                    for (; _27924 < _28866; _27927 = _27933, _27924++)
                                    {
                                        _27933 = _27927;
                                        for (int _27930 = 0; _27930 < _28866; )
                                        {
                                            _27933 += ((_20474[_27930].x * _20474[_27924].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20522 + float2(_20475[_27930].x, _20475[_27924].y)), _20325.xy, _20325.zw), _20126).xy, _20126));
                                            _27930++;
                                            continue;
                                        }
                                    }
                                    _27934 = _27927 * (_20526 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _27938 = _27934;
                                break;
                            } while(false);
                            _27940 = _27938;
                            break;
                        }
                        uint _20138 = _19929 - _20032;
                        if (_20138 >= uint(_387._m21.w))
                        {
                            _27940 = 1.0;
                            break;
                        }
                        float _20159 = _387._m27[_20138].w * length(in.m_4657 - _387._m27[_20138].xyz);
                        float3 _20177 = ((in.m_4657 + (_5373 * (_20159 * _387._m25.x))) + (_19963 * (_20159 * _387._m25.y))) - _387._m27[_20138].xyz;
                        float3 _20179 = abs(_20177);
                        float _20181 = _20179.x;
                        float _20183 = _20179.y;
                        bool _20184 = _20181 >= _20183;
                        bool _20192;
                        if (_20184)
                        {
                            _20192 = _20181 >= _20179.z;
                        }
                        else
                        {
                            _20192 = _20184;
                        }
                        float _27904;
                        int _27906;
                        if (_20192)
                        {
                            _27906 = (_20177.x > 0.0) ? 0 : 1;
                            _27904 = _20181;
                        }
                        else
                        {
                            float _20204 = _20179.z;
                            bool _20205 = _20183 >= _20204;
                            int _27907;
                            if (_20205)
                            {
                                _27907 = (_20177.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _27907 = (_20177.z > 0.0) ? 4 : 5;
                            }
                            _27906 = _27907;
                            _27904 = _20205 ? _20183 : _20204;
                        }
                        if (_27904 <= 0.0)
                        {
                            _27940 = 1.0;
                            break;
                        }
                        float2 _20242 = float2(dot(_20177, _1308[_27906]), dot(_20177, _1317[_27906])) / float2(_27904 * _387._m24.z);
                        float _20249 = _387._m28[_20138].z + (_387._m28[_20138].w / _27904);
                        if (_20249 > 1.0)
                        {
                            _27940 = 1.0;
                            break;
                        }
                        float2 _20267 = _387._m28[_20138].xy + (float2(float(spvSMod(_27906, 3)), float(_27906 / 3)) * _387._m24.xy);
                        float2 _20662 = _20267 + (float2(0.5 + (0.5 * _20242.x), 0.5 - (0.5 * _20242.y)) * _387._m24.xy);
                        float2 _20675 = _387._m22.xy * 0.5;
                        float4 _20688 = float4(_20267 + _20675, (_20267 + _387._m24.xy) - _20675);
                        float _27922;
                        do
                        {
                            int _20705 = int(_387._m25.z);
                            if (_20705 > 0)
                            {
                                float2 _20739 = _387._m22.xy * _387._m25.w;
                                float _20741 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _20749 = 1.0 / float(_20705);
                                float _27920;
                                float _27921;
                                float2 _27923;
                                _27923 = float2(cos(_20741), sin(_20741));
                                _27921 = 0.0;
                                _27920 = 0.0;
                                for (int _27919 = 0; _27919 < _20705; )
                                {
                                    float _20760 = (float(_27919) + 0.5) * _20749;
                                    float2 _20764 = _27923 * sqrt(_20760);
                                    float _20767 = 1.0 - (0.5 * _20760);
                                    _27923 = float2((_27923.x * (-0.7373688220977783203125)) - (_27923.y * 0.675490319728851318359375), (_27923.x * 0.675490319728851318359375) + (_27923.y * (-0.7373688220977783203125)));
                                    _27921 += _20767;
                                    _27920 += (_20767 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20662 + (_20764 * _20739), _20688.xy, _20688.zw), _20249).xy, _20249));
                                    _27919++;
                                    continue;
                                }
                                _27922 = _27920 / _27921;
                                break;
                            }
                            float _27918;
                            do
                            {
                                int _20853 = int(_387._m22.z);
                                if (_20853 <= 0)
                                {
                                    _27918 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20662, _20688.xy, _20688.zw), _20249).xy, _20249);
                                    break;
                                }
                                float2 _20876 = (_20662 / _387._m22.xy) + float2(0.5);
                                float2 _20877 = floor(_20876);
                                float2 _20882 = _20876 - _20877;
                                float2 _20885 = _20877 - float2(0.5);
                                bool _20889 = _20853 == 1;
                                if (_20889)
                                {
                                    float2 _20892 = _20882 * 2.0;
                                    _20837[0] = float2(3.0) - _20892;
                                    _20837[1] = float2(1.0) + _20892;
                                    _20838[0] = ((float2(2.0) - _20882) / _20837[0]) - float2(1.0);
                                    _20838[1] = (_20882 / _20837[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _20919 = _20882 * 3.0;
                                    _20837[0] = float2(4.0) - _20919;
                                    _20837[1] = float2(7.0);
                                    _20837[2] = float2(1.0) + _20919;
                                    _20838[0] = ((float2(3.0) - (_20882 * 2.0)) / _20837[0]) - float2(2.0);
                                    _20838[1] = (float2(3.0) + _20882) / _20837[1];
                                    _20838[2] = (_20882 / _20837[2]) + float2(2.0);
                                }
                                int _28869 = _20889 ? 2 : 3;
                                int _27908;
                                float _27911;
                                _27911 = 0.0;
                                _27908 = 0;
                                float _27917;
                                for (; _27908 < _28869; _27911 = _27917, _27908++)
                                {
                                    _27917 = _27911;
                                    for (int _27914 = 0; _27914 < _28869; )
                                    {
                                        _27917 += ((_20837[_27914].x * _20837[_27908].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20885 + float2(_20838[_27914].x, _20838[_27908].y)), _20688.xy, _20688.zw), _20249).xy, _20249));
                                        _27914++;
                                        continue;
                                    }
                                }
                                _27918 = _27911 * (_20889 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _27922 = _27918;
                            break;
                        } while(false);
                        _27940 = _27922;
                        break;
                    } while(false);
                    _28087 = _19994 * _27940;
                }
                else
                {
                    _28087 = _19994;
                }
                float3 _6168 = fast::normalize(_19963 + _5362);
                float _6173 = fast::clamp(dot(_26374, _19963), 0.0, 1.0);
                float _6178 = fast::clamp(dot(_26374, _6168), 0.0, 1.0);
                float3 _21024 = _5728 + (_14141 * powr(1.0 - fast::clamp(dot(_5362, _6168), 0.0, 1.0), 5.0));
                float _21038 = ((_6178 * _6178) * _14156) + 1.0;
                _6216 = _28089 + (((((float3(1.0) - _21024) * _5722) + ((_21024 * ((_14151 / ((3.1415927410125732421875 * _21038) * _21038)) * (0.5 / fast::max((_6173 * _14182) + (_27215 * sqrt(((_6173 * _6173) * _14178) + _14151)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _6173) * _28087);
            }
            _28313 = _28089;
        }
        else
        {
            _28313 = _28090;
        }
        _28309 = _28313;
    }
    float4 _6233 = _6228.sample(_3627, _5036);
    float _6251 = -length(_5361);
    float _28415;
    if (_387._m9.w != 0.0)
    {
        float _6275 = _387._m9.w * (in.m_4657 - _387._m6.xyz).y;
        float _28412;
        if (abs(_6275) < 9.9999997473787516355514526367188e-05)
        {
            _28412 = 1.0 - (0.5 * _6275);
        }
        else
        {
            _28412 = (1.0 - exp(fast::min(-_6275, 60.0))) / _6275;
        }
        _28415 = 1.0 - exp((_6251 * (_387._m7.w * exp(fast::min((-_387._m9.w) * (_387._m6.y - _387._m6.w), 30.0)))) * _28412);
    }
    else
    {
        _28415 = 1.0 - exp(_6251 * _387._m7.w);
    }
    float3 _28479;
    if (_387._m34.z > 0.5)
    {
        float3 _28439;
        if (_387._m29.x > 0.5)
        {
            float _21137 = (_387._m29.z * _26374.x) - (_387._m29.w * _26374.z);
            float _21150 = (_387._m29.w * _26374.x) + (_387._m29.z * _26374.z);
            float _21168 = 1.09254801273345947265625 * _21137;
            spvUnsafeArray<float, 9> _24153 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26374.y, 0.48860299587249755859375 * _21150, 0.48860299587249755859375 * _21137, _21168 * _26374.y, (1.09254801273345947265625 * _26374.y) * _21150, 0.3153919875621795654296875 * (((3.0 * _21150) * _21150) - 1.0), _21168 * _21150, 0.546274006366729736328125 * ((_21137 * _21137) - (_26374.y * _26374.y)) });
            spvUnsafeArray<float, 9> _21082 = _24153;
            float3 _28438;
            _28438 = float3(0.0);
            for (int _28437 = 0; _28437 < 9; )
            {
                _28438 += (_3625.read(uint2((int2(496, 256) + int2(_28437, 0))), 0).xyz * _21082[_28437]);
                _28437++;
                continue;
            }
            _28439 = fast::max(_28438, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28439 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26374.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _28444;
        if (_387._m34.y > 0.5)
        {
            int _21345 = int(_387._m34.y);
            int _21348 = int(_387._m34.x);
            float3 _28443;
            _28443 = _28439;
            float3 _28745;
            for (int _28442 = 0; _28442 < _21345; _28443 = _28745, _28442++)
            {
                int _21360 = 8 * (_21348 + _28442);
                float4 _21569 = as_type<float4>(_2380._m0[_21360 + 3]);
                float4 _21613 = as_type<float4>(_2380._m0[_21360]);
                float4 _21619 = as_type<float4>(_2380._m0[_21360 + 1]);
                float4 _21625 = as_type<float4>(_2380._m0[_21360 + 2]);
                float3 _21587 = _21613.xyz;
                float _21591 = _21613.w;
                float3 _21594 = _21619.xyz;
                float _21598 = _21619.w;
                float3 _21601 = _21625.xyz;
                float _21605 = _21625.w;
                float3 _21607 = float3(dot(_21587, in.m_4657) + _21591, dot(_21594, in.m_4657) + _21598, dot(_21601, in.m_4657) + _21605);
                float3 _21369 = _21569.xyz;
                float _21371 = _21569.w;
                float _28482;
                do
                {
                    float3 _21637 = _21369 - abs(_21607);
                    float _21645 = fast::min(_21637.x, fast::min(_21637.y, _21637.z));
                    if (_21645 <= 0.0)
                    {
                        _28482 = 0.0;
                        break;
                    }
                    if (_21371 <= 0.0)
                    {
                        _28482 = 1.0;
                        break;
                    }
                    float _21657 = fast::min(_21645 / _21371, 1.0);
                    _28482 = (_21657 * _21657) * (3.0 - (2.0 * _21657));
                    break;
                } while(false);
                if (_28482 <= 0.0)
                {
                    _28745 = _28443;
                    continue;
                }
                float3 _21380 = as_type<float4>(_2380._m0[_21360 + 4]).xyz;
                float4 _21678 = as_type<float4>(_2380._m0[_21360 + 5]);
                int _21684 = int(((device uint*)&_2380._m0[_21360 + 6])[0u]);
                float _21694 = dot(_21587, _26374);
                float _21700 = dot(_21594, _26374);
                float _21706 = dot(_21601, _26374);
                float3 _21707 = float3(_21694, _21700, _21706);
                float3 _21400 = (in.m_4657 + (_26374 * _21678.x)) + (_5362 * _21678.y);
                float3 _21419 = fast::clamp((((float3(dot(_21587, _21400) + _21591, dot(_21594, _21400) + _21598, dot(_21601, _21400) + _21605) + _21369) / fast::max(_21369 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _21380) - float3(0.5), float3(0.0), _21380 - float3(1.0));
                int3 _21421 = int3(_21380);
                int3 _21428 = min(int3(_21419), max((_21421 - int3(2)), int3(0)));
                float3 _21432 = _21419 - float3(_21428);
                float _21787 = 0.48860299587249755859375 * _21700;
                float _21790 = 0.48860299587249755859375 * _21706;
                float _21793 = 0.48860299587249755859375 * _21694;
                float _21798 = 1.09254801273345947265625 * _21694;
                float _21801 = _21798 * _21700;
                float _21807 = (1.09254801273345947265625 * _21700) * _21706;
                float _21815 = 0.3153919875621795654296875 * (((3.0 * _21706) * _21706) - 1.0);
                float _21821 = _21798 * _21706;
                float _21835 = 0.546274006366729736328125 * ((_21694 * _21694) - (_21700 * _21700));
                int3 _21854 = _21421 - int3(1);
                int3 _21855 = min(_21428, _21854);
                int _21860 = _21421.x;
                int _21864 = _21421.y;
                int _21872 = _21684 + ((_21855.x + (_21860 * (_21855.y + (_21864 * _21855.z)))) * 4);
                float3 _21875 = float3(1.0) - _21432;
                float3 _21893 = (((((float3(_21855) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _21903 = dot(_21893 * rsqrt(fast::max(dot(_21893, _21893), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                float _21906 = _21875.x;
                float _21908 = _21875.y;
                float _21909 = _21906 * _21908;
                float _21911 = _21875.z;
                int _21935 = _21872 + 3;
                float _21921 = ((_21909 * _21911) * ((0.25 * (_21903 * _21903)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_21935])[1u])).y > 0.5);
                int _21965 = _21872 + 1;
                int _21969 = _21872 + 2;
                float2 _21981 = float2(as_type<half2>(_2380._m0[_21872].y));
                float2 _21990 = float2(as_type<half2>(_2380._m0[_21965].x));
                float2 _21999 = float2(as_type<half2>(_2380._m0[_21965].w));
                float2 _22008 = float2(as_type<half2>(_2380._m0[_21969].z));
                float3 _22096 = (((((((float3(float2(as_type<half2>(_2380._m0[_21872].x)), _21981.x) * 0.2820949852466583251953125) + (float3(_21981.y, float2(as_type<half2>(_2380._m0[_21872].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_21872].w)), _21990.x) * _21790)) + (float3(_21990.y, float2(as_type<half2>(_2380._m0[_21965].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_21965].z)), _21999.x) * _21801)) + (float3(_21999.y, float2(as_type<half2>(_2380._m0[_21969].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_21969].y)), _22008.x) * _21815)) + (float3(_22008.y, float2(as_type<half2>(_2380._m0[_21969].w))) * _21821);
                int3 _22124 = min((_21428 + int3(1, 0, 0)), _21854);
                int _22141 = _21684 + ((_22124.x + (_21860 * (_22124.y + (_21864 * _22124.z)))) * 4);
                float3 _22162 = (((((float3(_22124) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _22172 = dot(_22162 * rsqrt(fast::max(dot(_22162, _22162), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                float _22178 = _21432.x * _21908;
                int _22204 = _22141 + 3;
                float _22190 = ((_22178 * _21911) * ((0.25 * (_22172 * _22172)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22204])[1u])).y > 0.5);
                int _22234 = _22141 + 1;
                int _22238 = _22141 + 2;
                float2 _22250 = float2(as_type<half2>(_2380._m0[_22141].y));
                float2 _22259 = float2(as_type<half2>(_2380._m0[_22234].x));
                float2 _22268 = float2(as_type<half2>(_2380._m0[_22234].w));
                float2 _22277 = float2(as_type<half2>(_2380._m0[_22238].z));
                float3 _22365 = (((((((float3(float2(as_type<half2>(_2380._m0[_22141].x)), _22250.x) * 0.2820949852466583251953125) + (float3(_22250.y, float2(as_type<half2>(_2380._m0[_22141].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_22141].w)), _22259.x) * _21790)) + (float3(_22259.y, float2(as_type<half2>(_2380._m0[_22234].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_22234].z)), _22268.x) * _21801)) + (float3(_22268.y, float2(as_type<half2>(_2380._m0[_22238].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_22238].y)), _22277.x) * _21815)) + (float3(_22277.y, float2(as_type<half2>(_2380._m0[_22238].w))) * _21821);
                int3 _22393 = min((_21428 + int3(0, 1, 0)), _21854);
                int _22410 = _21684 + ((_22393.x + (_21860 * (_22393.y + (_21864 * _22393.z)))) * 4);
                float3 _22431 = (((((float3(_22393) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _22441 = dot(_22431 * rsqrt(fast::max(dot(_22431, _22431), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                float _22447 = _21906 * _21432.y;
                int _22473 = _22410 + 3;
                float _22459 = ((_22447 * _21911) * ((0.25 * (_22441 * _22441)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22473])[1u])).y > 0.5);
                int _22503 = _22410 + 1;
                int _22507 = _22410 + 2;
                float2 _22519 = float2(as_type<half2>(_2380._m0[_22410].y));
                float2 _22528 = float2(as_type<half2>(_2380._m0[_22503].x));
                float2 _22537 = float2(as_type<half2>(_2380._m0[_22503].w));
                float2 _22546 = float2(as_type<half2>(_2380._m0[_22507].z));
                float3 _22634 = (((((((float3(float2(as_type<half2>(_2380._m0[_22410].x)), _22519.x) * 0.2820949852466583251953125) + (float3(_22519.y, float2(as_type<half2>(_2380._m0[_22410].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_22410].w)), _22528.x) * _21790)) + (float3(_22528.y, float2(as_type<half2>(_2380._m0[_22503].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_22503].z)), _22537.x) * _21801)) + (float3(_22537.y, float2(as_type<half2>(_2380._m0[_22507].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_22507].y)), _22546.x) * _21815)) + (float3(_22546.y, float2(as_type<half2>(_2380._m0[_22507].w))) * _21821);
                int3 _22662 = min((_21428 + int3(1, 1, 0)), _21854);
                int _22679 = _21684 + ((_22662.x + (_21860 * (_22662.y + (_21864 * _22662.z)))) * 4);
                float3 _22700 = (((((float3(_22662) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _22710 = dot(_22700 * rsqrt(fast::max(dot(_22700, _22700), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                float _22716 = _21432.x * _21432.y;
                int _22742 = _22679 + 3;
                float _22728 = ((_22716 * _21911) * ((0.25 * (_22710 * _22710)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22742])[1u])).y > 0.5);
                int _22772 = _22679 + 1;
                int _22776 = _22679 + 2;
                float2 _22788 = float2(as_type<half2>(_2380._m0[_22679].y));
                float2 _22797 = float2(as_type<half2>(_2380._m0[_22772].x));
                float2 _22806 = float2(as_type<half2>(_2380._m0[_22772].w));
                float2 _22815 = float2(as_type<half2>(_2380._m0[_22776].z));
                float3 _22903 = (((((((float3(float2(as_type<half2>(_2380._m0[_22679].x)), _22788.x) * 0.2820949852466583251953125) + (float3(_22788.y, float2(as_type<half2>(_2380._m0[_22679].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_22679].w)), _22797.x) * _21790)) + (float3(_22797.y, float2(as_type<half2>(_2380._m0[_22772].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_22772].z)), _22806.x) * _21801)) + (float3(_22806.y, float2(as_type<half2>(_2380._m0[_22776].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_22776].y)), _22815.x) * _21815)) + (float3(_22815.y, float2(as_type<half2>(_2380._m0[_22776].w))) * _21821);
                int3 _22931 = min((_21428 + int3(0, 0, 1)), _21854);
                int _22948 = _21684 + ((_22931.x + (_21860 * (_22931.y + (_21864 * _22931.z)))) * 4);
                float3 _22969 = (((((float3(_22931) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _22979 = dot(_22969 * rsqrt(fast::max(dot(_22969, _22969), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                int _23011 = _22948 + 3;
                float _22997 = ((_21909 * _21432.z) * ((0.25 * (_22979 * _22979)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23011])[1u])).y > 0.5);
                int _23041 = _22948 + 1;
                int _23045 = _22948 + 2;
                float2 _23057 = float2(as_type<half2>(_2380._m0[_22948].y));
                float2 _23066 = float2(as_type<half2>(_2380._m0[_23041].x));
                float2 _23075 = float2(as_type<half2>(_2380._m0[_23041].w));
                float2 _23084 = float2(as_type<half2>(_2380._m0[_23045].z));
                float3 _23172 = (((((((float3(float2(as_type<half2>(_2380._m0[_22948].x)), _23057.x) * 0.2820949852466583251953125) + (float3(_23057.y, float2(as_type<half2>(_2380._m0[_22948].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_22948].w)), _23066.x) * _21790)) + (float3(_23066.y, float2(as_type<half2>(_2380._m0[_23041].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_23041].z)), _23075.x) * _21801)) + (float3(_23075.y, float2(as_type<half2>(_2380._m0[_23045].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_23045].y)), _23084.x) * _21815)) + (float3(_23084.y, float2(as_type<half2>(_2380._m0[_23045].w))) * _21821);
                float4 _21499 = (((float4((_22096 + (float3(float2(as_type<half2>(_2380._m0[_21935].x)), float2(as_type<half2>(_2380._m0[_21935].y)).x) * _21835)) * _21921, _21921) + float4((_22365 + (float3(float2(as_type<half2>(_2380._m0[_22204].x)), float2(as_type<half2>(_2380._m0[_22204].y)).x) * _21835)) * _22190, _22190)) + float4((_22634 + (float3(float2(as_type<half2>(_2380._m0[_22473].x)), float2(as_type<half2>(_2380._m0[_22473].y)).x) * _21835)) * _22459, _22459)) + float4((_22903 + (float3(float2(as_type<half2>(_2380._m0[_22742].x)), float2(as_type<half2>(_2380._m0[_22742].y)).x) * _21835)) * _22728, _22728)) + float4((_23172 + (float3(float2(as_type<half2>(_2380._m0[_23011].x)), float2(as_type<half2>(_2380._m0[_23011].y)).x) * _21835)) * _22997, _22997);
                int3 _23200 = min((_21428 + int3(1, 0, 1)), _21854);
                int _23217 = _21684 + ((_23200.x + (_21860 * (_23200.y + (_21864 * _23200.z)))) * 4);
                float3 _23238 = (((((float3(_23200) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _23248 = dot(_23238 * rsqrt(fast::max(dot(_23238, _23238), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                int _23280 = _23217 + 3;
                float _23266 = ((_22178 * _21432.z) * ((0.25 * (_23248 * _23248)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23280])[1u])).y > 0.5);
                int _23310 = _23217 + 1;
                int _23314 = _23217 + 2;
                float2 _23326 = float2(as_type<half2>(_2380._m0[_23217].y));
                float2 _23335 = float2(as_type<half2>(_2380._m0[_23310].x));
                float2 _23344 = float2(as_type<half2>(_2380._m0[_23310].w));
                float2 _23353 = float2(as_type<half2>(_2380._m0[_23314].z));
                float3 _23441 = (((((((float3(float2(as_type<half2>(_2380._m0[_23217].x)), _23326.x) * 0.2820949852466583251953125) + (float3(_23326.y, float2(as_type<half2>(_2380._m0[_23217].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_23217].w)), _23335.x) * _21790)) + (float3(_23335.y, float2(as_type<half2>(_2380._m0[_23310].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_23310].z)), _23344.x) * _21801)) + (float3(_23344.y, float2(as_type<half2>(_2380._m0[_23314].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_23314].y)), _23353.x) * _21815)) + (float3(_23353.y, float2(as_type<half2>(_2380._m0[_23314].w))) * _21821);
                int3 _23469 = min((_21428 + int3(0, 1, 1)), _21854);
                int _23486 = _21684 + ((_23469.x + (_21860 * (_23469.y + (_21864 * _23469.z)))) * 4);
                float3 _23507 = (((((float3(_23469) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _23517 = dot(_23507 * rsqrt(fast::max(dot(_23507, _23507), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                int _23549 = _23486 + 3;
                float _23535 = ((_22447 * _21432.z) * ((0.25 * (_23517 * _23517)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23549])[1u])).y > 0.5);
                int _23579 = _23486 + 1;
                int _23583 = _23486 + 2;
                float2 _23595 = float2(as_type<half2>(_2380._m0[_23486].y));
                float2 _23604 = float2(as_type<half2>(_2380._m0[_23579].x));
                float2 _23613 = float2(as_type<half2>(_2380._m0[_23579].w));
                float2 _23622 = float2(as_type<half2>(_2380._m0[_23583].z));
                float3 _23710 = (((((((float3(float2(as_type<half2>(_2380._m0[_23486].x)), _23595.x) * 0.2820949852466583251953125) + (float3(_23595.y, float2(as_type<half2>(_2380._m0[_23486].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_23486].w)), _23604.x) * _21790)) + (float3(_23604.y, float2(as_type<half2>(_2380._m0[_23579].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_23579].z)), _23613.x) * _21801)) + (float3(_23613.y, float2(as_type<half2>(_2380._m0[_23583].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_23583].y)), _23622.x) * _21815)) + (float3(_23622.y, float2(as_type<half2>(_2380._m0[_23583].w))) * _21821);
                int3 _23738 = min((_21428 + int3(1)), _21854);
                int _23755 = _21684 + ((_23738.x + (_21860 * (_23738.y + (_21864 * _23738.z)))) * 4);
                float3 _23776 = (((((float3(_23738) + float3(0.5)) / _21380) * _21369) * 2.0) - _21369) - _21607;
                float _23786 = dot(_23776 * rsqrt(fast::max(dot(_23776, _23776), 1.0000000133514319600180897396058e-10)), _21707) + 1.0;
                int _23818 = _23755 + 3;
                float _23804 = ((_22716 * _21432.z) * ((0.25 * (_23786 * _23786)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23818])[1u])).y > 0.5);
                int _23848 = _23755 + 1;
                int _23852 = _23755 + 2;
                float2 _23864 = float2(as_type<half2>(_2380._m0[_23755].y));
                float2 _23873 = float2(as_type<half2>(_2380._m0[_23848].x));
                float2 _23882 = float2(as_type<half2>(_2380._m0[_23848].w));
                float2 _23891 = float2(as_type<half2>(_2380._m0[_23852].z));
                float3 _23979 = (((((((float3(float2(as_type<half2>(_2380._m0[_23755].x)), _23864.x) * 0.2820949852466583251953125) + (float3(_23864.y, float2(as_type<half2>(_2380._m0[_23755].z))) * _21787)) + (float3(float2(as_type<half2>(_2380._m0[_23755].w)), _23873.x) * _21790)) + (float3(_23873.y, float2(as_type<half2>(_2380._m0[_23848].y))) * _21793)) + (float3(float2(as_type<half2>(_2380._m0[_23848].z)), _23882.x) * _21801)) + (float3(_23882.y, float2(as_type<half2>(_2380._m0[_23852].x))) * _21807)) + (float3(float2(as_type<half2>(_2380._m0[_23852].y)), _23891.x) * _21815)) + (float3(_23891.y, float2(as_type<half2>(_2380._m0[_23852].w))) * _21821);
                float4 _21538 = ((_21499 + float4((_23441 + (float3(float2(as_type<half2>(_2380._m0[_23280].x)), float2(as_type<half2>(_2380._m0[_23280].y)).x) * _21835)) * _23266, _23266)) + float4((_23710 + (float3(float2(as_type<half2>(_2380._m0[_23549].x)), float2(as_type<half2>(_2380._m0[_23549].y)).x) * _21835)) * _23535, _23535)) + float4((_23979 + (float3(float2(as_type<half2>(_2380._m0[_23818].x)), float2(as_type<half2>(_2380._m0[_23818].y)).x) * _21835)) * _23804, _23804);
                float _21542 = _21538.w;
                float3 _28746;
                if (_21542 > 9.9999997473787516355514526367188e-06)
                {
                    _28746 = mix(_28443, (fast::max(_21538.xyz, float3(0.0)) / float3(_21542)) * _21678.z, float3(_28482));
                }
                else
                {
                    _28746 = _28443;
                }
                _28745 = _28746;
            }
            _28444 = _28443;
        }
        else
        {
            _28444 = _28439;
        }
        _28479 = _28444 * _27329;
    }
    else
    {
        _28479 = mix(mix(_28309, _27174, float3(_3970._m1.y)) + ((_3970._m5.xyz * _6233.xyz) * (float3(1.0) + in.m_5375.yzw)), _387._m7.xyz, float3(_28415));
    }
    float3 _28480;
    if (_387._m33.w > 0.5)
    {
        _28480 = _28479 / (float3(1.0) + _28479);
    }
    else
    {
        _28480 = _28479;
    }
    out.m_6375 = float4(_28480, (in.m_5055.w * _3970._m0.w) * _26069.w);
    float2 _28481;
    do
    {
        if (in.m_6385.w <= 0.0)
        {
            _28481 = float2(0.0);
            break;
        }
        _28481 = ((in.m_6385.xy / float2(in.m_6385.w)) - (in.m_6384.xy / float2(in.m_6384.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6383 = _28481;
    return out;
}

