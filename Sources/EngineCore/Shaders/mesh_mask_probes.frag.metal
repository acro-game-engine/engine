// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7ce193ed38acf9ca
// glsl-fnv1a64: 3f9e411b55f032e3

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

constant float3 _26114 = {};
constant float2 _26152 = {};
constant float4 _26167 = {};

constant spvUnsafeArray<float3, 4> _991 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1308 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1317 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2451 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3682 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_6388 [[color(0)]];
    float2 m_6396 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4657 [[user(locn0)]];
    float3 m_4039 [[user(locn1)]];
    float2 m_5022 [[user(locn2)]];
    float4 m_5055 [[user(locn3)]];
    float3 m_4072 [[user(locn4)]];
    float4 m_5388 [[user(locn5)]];
    float4 m_6397 [[user(locn6)]];
    float4 m_6398 [[user(locn7)]];
    float4 m_4044 [[user(locn8)]];
    float3 m_4178 [[user(locn11)]];
    float3 m_4180 [[user(locn12)]];
    float3 m_4182 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3968& _3970 [[buffer(2)]], constant _4648& _4650 [[buffer(3)]], constant _4682& _4684 [[buffer(4)]], constant _4690& _4692 [[buffer(5)]], constant _4782& _4784 [[buffer(6)]], constant _4803& _4805 [[buffer(7)]], constant _385& _387 [[buffer(15)]], const device _2378& _2380 [[buffer(21)]], const device _1510& _1512 [[buffer(22)]], const device _1772& _1774 [[buffer(24)]], texture2d<float> _407 [[texture(0)]], texture2d<float> _5046 [[texture(1)]], texture2d<float> _5467 [[texture(2)]], texture2d<float> _4433 [[texture(3)]], texture2d<float> _4969 [[texture(4)]], texture2d<float> _6241 [[texture(5)]], texture2d<float> _3625 [[texture(6)]], texture2d<float> _3726 [[texture(7)]], sampler _407Smplr [[sampler(0)]], sampler _3627 [[sampler(1)]], sampler _3728 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5036 = float2(dot(_3970._m2.xy, in.m_5022) + _3970._m2.z, dot(_3970._m3.xy, in.m_5022) + _3970._m3.z);
    bool _5040 = _3970._m7.x > 0.0;
    float4 _26083;
    float3 _26101;
    float3 _26121;
    float2 _26140;
    float4 _26159;
    float2 _26184;
    float4 _26204;
    float2 _26231;
    float4 _26253;
    if (_5040)
    {
        float3 _6526 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * fast::normalize(in.m_4039));
        float3 _6532 = fast::max(abs(_6526) - float3(0.5), float3(0.0));
        float3 _6535 = _6532 * _6532;
        float3 _6547 = _6535 / float3(fast::max((_6535.x + _6535.y) + _6535.z, 9.9999999392252902907785028219223e-09));
        float3 _6550 = in.m_4072 * _3970._m7.x;
        float3 _6552 = dfdx(in.m_4072);
        float3 _6554 = _6552 * _3970._m7.x;
        float3 _6556 = dfdy(in.m_4072);
        float3 _6558 = _6556 * _3970._m7.x;
        bool _6617 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float2 _26071;
        if (_6617)
        {
            _26071 = _6550.yz;
        }
        else
        {
            _26071 = float2(_6550.z, -_6550.y);
        }
        float2 _6566 = _26071 + _3970._m7.zw;
        bool _6634 = _3970._m7.y > 1.5;
        float2 _26072;
        if (_6634)
        {
            _26072 = _6550.zx;
        }
        else
        {
            _26072 = _6550.xz;
        }
        float2 _6571 = _26072 + _3970._m7.zw;
        float2 _26073;
        if (_6617)
        {
            _26073 = _6550.yx;
        }
        else
        {
            _26073 = float2(_6550.x, -_6550.y);
        }
        float2 _6576 = _26073 + _3970._m7.zw;
        float2 _26074;
        if (_6617)
        {
            _26074 = _6554.yz;
        }
        else
        {
            _26074 = float2(_6554.z, -_6554.y);
        }
        float2 _26075;
        if (_6617)
        {
            _26075 = _6558.yz;
        }
        else
        {
            _26075 = float2(_6558.z, -_6558.y);
        }
        float4 _6587 = float4(_26074, _26075);
        float2 _26076;
        if (_6634)
        {
            _26076 = _6554.zx;
        }
        else
        {
            _26076 = _6554.xz;
        }
        float2 _26077;
        if (_6634)
        {
            _26077 = _6558.zx;
        }
        else
        {
            _26077 = _6558.xz;
        }
        float4 _6598 = float4(_26076, _26077);
        float2 _26078;
        if (_6617)
        {
            _26078 = _6554.yx;
        }
        else
        {
            _26078 = float2(_6554.x, -_6554.y);
        }
        float2 _26079;
        if (_6617)
        {
            _26079 = _6558.yx;
        }
        else
        {
            _26079 = float2(_6558.x, -_6558.y);
        }
        float4 _6609 = float4(_26078, _26079);
        float _6773 = _6547.x;
        float4 _26080;
        if (_6773 > 0.0)
        {
            _26080 = _5046.sample(_3627, _6566, gradient2d(_6587.xy, _6587.zw)) * _6773;
        }
        else
        {
            _26080 = float4(0.0);
        }
        float _6792 = _6547.y;
        float4 _26081;
        if (_6792 > 0.0)
        {
            _26081 = _26080 + (_5046.sample(_3627, _6571, gradient2d(_6598.xy, _6598.zw)) * _6792);
        }
        else
        {
            _26081 = _26080;
        }
        float _6811 = _6547.z;
        float4 _26082;
        if (_6811 > 0.0)
        {
            _26082 = _26081 + (_5046.sample(_3627, _6576, gradient2d(_6609.xy, _6609.zw)) * _6811);
        }
        else
        {
            _26082 = _26081;
        }
        _26253 = _6609;
        _26231 = _6576;
        _26204 = _6598;
        _26184 = _6571;
        _26159 = _6587;
        _26140 = _6566;
        _26121 = _6547;
        _26101 = _6526;
        _26083 = _26082;
    }
    else
    {
        _26253 = _26167;
        _26231 = _26152;
        _26204 = _26167;
        _26184 = _26152;
        _26159 = _26167;
        _26140 = _26152;
        _26121 = _26114;
        _26101 = _26114;
        _26083 = _5046.sample(_3627, _5036);
    }
    float3 _5064 = (in.m_5055.xyz * _3970._m0.xyz) * _26083.xyz;
    if ((_3970._m0.w * _26083.w) < _3970._m6.x)
    {
        discard_fragment();
    }
    float3 _26086;
    if (_3970._m1.x > 0.5)
    {
        float2 _5098 = floor(in.m_4657.xz * float2(0.5));
        _26086 = _5064 * ((mod(abs(_5098.x + _5098.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _26086 = _5064;
    }
    float3 _26458;
    float _27047;
    float2 _27121;
    if (_3970._m3.w > 0.5)
    {
        float3 _6888;
        float2 _6895;
        float _26084;
        do
        {
            float3 _6859 = float4(_3970._m2.w, _3970._m3.w, 0.0, 0.0).xyy;
            float3 _6862 = floor(_6859 * float3(1.52587890625e-05));
            float3 _6867 = _6859 - (_6862 * 65536.0);
            float3 _6870 = floor(_6867 * float3(0.00390625));
            float3 _6878 = _6867 - (_6870 * 256.0);
            _6888 = (float3(_6878.x, _6870.x, _6862.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6895 = float2(_6878.y, _6870.y) * float2(0.0039215688593685626983642578125);
            float _6898 = _6862.y - 128.0;
            float _6904 = floor(_6898 * 0.03125) * 0.3333333432674407958984375;
            float3 _6910 = fast::normalize(in.m_4039);
            float _6914 = dot(_6910, in.m_4044.xyz);
            float _6926 = (_6914 / fast::max(length(in.m_4044.xyz - (_6910 * _6914)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6926) < (-2.0))
            {
                _26084 = 0.0;
                break;
            }
            float3 _6934 = in.m_4072 * (4.0 * exp2(mod(_6898, 32.0) * 0.3333333432674407958984375));
            float3 _6978 = floor(_6934);
            float3 _6981 = _6934 - _6978;
            float3 _6989 = (_6981 * _6981) * (float3(3.0) - (_6981 * 2.0));
            uint3 _7056 = uint3(int3(_6978));
            uint _7069 = (((_7056.x * 1597334677u) ^ (_7056.y * 3812015801u)) ^ (_7056.z * 2798796415u)) * 1597334677u;
            uint3 _7084 = uint3(int3(_6978 + float3(1.0, 0.0, 0.0)));
            uint _7097 = (((_7084.x * 1597334677u) ^ (_7084.y * 3812015801u)) ^ (_7084.z * 2798796415u)) * 1597334677u;
            float _6998 = _6989.x;
            uint3 _7112 = uint3(int3(_6978 + float3(0.0, 1.0, 0.0)));
            uint _7125 = (((_7112.x * 1597334677u) ^ (_7112.y * 3812015801u)) ^ (_7112.z * 2798796415u)) * 1597334677u;
            uint3 _7140 = uint3(int3(_6978 + float3(1.0, 1.0, 0.0)));
            uint _7153 = (((_7140.x * 1597334677u) ^ (_7140.y * 3812015801u)) ^ (_7140.z * 2798796415u)) * 1597334677u;
            float _7014 = _6989.y;
            uint3 _7168 = uint3(int3(_6978 + float3(0.0, 0.0, 1.0)));
            uint _7181 = (((_7168.x * 1597334677u) ^ (_7168.y * 3812015801u)) ^ (_7168.z * 2798796415u)) * 1597334677u;
            uint3 _7196 = uint3(int3(_6978 + float3(1.0, 0.0, 1.0)));
            uint _7209 = (((_7196.x * 1597334677u) ^ (_7196.y * 3812015801u)) ^ (_7196.z * 2798796415u)) * 1597334677u;
            uint3 _7224 = uint3(int3(_6978 + float3(0.0, 1.0, 1.0)));
            uint _7237 = (((_7224.x * 1597334677u) ^ (_7224.y * 3812015801u)) ^ (_7224.z * 2798796415u)) * 1597334677u;
            uint3 _7252 = uint3(int3(_6978 + float3(1.0)));
            uint _7265 = (((_7252.x * 1597334677u) ^ (_7252.y * 3812015801u)) ^ (_7252.z * 2798796415u)) * 1597334677u;
            float3 _6940 = (_6934 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7291 = floor(_6940);
            float3 _7294 = _6940 - _7291;
            float3 _7302 = (_7294 * _7294) * (float3(3.0) - (_7294 * 2.0));
            uint3 _7369 = uint3(int3(_7291));
            uint _7382 = (((_7369.x * 1597334677u) ^ (_7369.y * 3812015801u)) ^ (_7369.z * 2798796415u)) * 1597334677u;
            uint3 _7397 = uint3(int3(_7291 + float3(1.0, 0.0, 0.0)));
            uint _7410 = (((_7397.x * 1597334677u) ^ (_7397.y * 3812015801u)) ^ (_7397.z * 2798796415u)) * 1597334677u;
            float _7311 = _7302.x;
            uint3 _7425 = uint3(int3(_7291 + float3(0.0, 1.0, 0.0)));
            uint _7438 = (((_7425.x * 1597334677u) ^ (_7425.y * 3812015801u)) ^ (_7425.z * 2798796415u)) * 1597334677u;
            uint3 _7453 = uint3(int3(_7291 + float3(1.0, 1.0, 0.0)));
            uint _7466 = (((_7453.x * 1597334677u) ^ (_7453.y * 3812015801u)) ^ (_7453.z * 2798796415u)) * 1597334677u;
            float _7327 = _7302.y;
            uint3 _7481 = uint3(int3(_7291 + float3(0.0, 0.0, 1.0)));
            uint _7494 = (((_7481.x * 1597334677u) ^ (_7481.y * 3812015801u)) ^ (_7481.z * 2798796415u)) * 1597334677u;
            uint3 _7509 = uint3(int3(_7291 + float3(1.0, 0.0, 1.0)));
            uint _7522 = (((_7509.x * 1597334677u) ^ (_7509.y * 3812015801u)) ^ (_7509.z * 2798796415u)) * 1597334677u;
            uint3 _7537 = uint3(int3(_7291 + float3(0.0, 1.0, 1.0)));
            uint _7550 = (((_7537.x * 1597334677u) ^ (_7537.y * 3812015801u)) ^ (_7537.z * 2798796415u)) * 1597334677u;
            uint3 _7565 = uint3(int3(_7291 + float3(1.0)));
            uint _7578 = (((_7565.x * 1597334677u) ^ (_7565.y * 3812015801u)) ^ (_7565.z * 2798796415u)) * 1597334677u;
            float _6945 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6904);
            float _6949 = ((mix(mix(mix(float((_7069 ^ (_7069 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7097 ^ (_7097 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6998), mix(float((_7125 ^ (_7125 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7153 ^ (_7153 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6998), _7014), mix(mix(float((_7181 ^ (_7181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7209 ^ (_7209 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6998), mix(float((_7237 ^ (_7237 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7265 ^ (_7265 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6998), _7014), _6989.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7382 ^ (_7382 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7410 ^ (_7410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7311), mix(float((_7438 ^ (_7438 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7466 ^ (_7466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7311), _7327), mix(mix(float((_7494 ^ (_7494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7522 ^ (_7522 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7311), mix(float((_7550 ^ (_7550 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7578 ^ (_7578 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7311), _7327), _7302.z) * 0.3499999940395355224609375)) - 0.5;
            _26084 = smoothstep(-_6945, _6945, (_6926 + (-24.450000762939453125)) + (_6949 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6904)));
            break;
        } while(false);
        _27121 = _6895;
        _27047 = _26084;
        _26458 = mix(_26086, (in.m_5055.xyz * _6888) * mix(float3(1.0), _26083.xyz * 2.0, float3(0.5)), float3(_26084));
    }
    else
    {
        _27121 = float2(0.0);
        _27047 = 0.0;
        _26458 = _26086;
    }
    float3 _5140 = fast::normalize(in.m_4039);
    bool _5144 = _3970._m6.w < (-0.5);
    float3 _26090;
    float3 _26098;
    float4 _26930;
    if (_5144)
    {
        float4 _5154 = _4969.sample(_3627, in.m_5022);
        float3 _5164 = in.m_4044.xyz - (_5140 * dot(_5140, in.m_4044.xyz));
        float3 _26089;
        if (dot(_5164, _5164) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5172 = fast::normalize(_5164);
            _26089 = fast::normalize(((_5172 * ((_5154.x * 2.0) - 1.0)) + ((cross(_5140, _5172) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * ((_5154.y * 2.0) - 1.0))) + (_5140 * ((_5154.z * 2.0) - 1.0)));
        }
        else
        {
            _26089 = _5140;
        }
        float3 _26116;
        if (_5040)
        {
            _26116 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * _26089);
        }
        else
        {
            _26116 = _26101;
        }
        _26930 = _5154;
        _26098 = _26116;
        _26090 = _26089;
    }
    else
    {
        _26930 = float4(0.5, 0.5, 1.0, 1.0);
        _26098 = _26101;
        _26090 = _5140;
    }
    bool _5228 = _3970._m6.y > 0.5;
    float3 _26276;
    if (_5228 && _5040)
    {
        bool _7625 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float3 _7628 = sign(_26098 + float3(9.9999999747524270787835121154785e-07));
        float3 _26222;
        if (_26121.x > 0.0)
        {
            bool3 _7634 = bool3(_7625);
            float3 _7635 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7634);
            float3 _7638 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7634);
            float3 _7643 = float3(_7628.x, 0.0, 0.0);
            float4 _7756 = _4433.sample(_3627, _26140, gradient2d(_26159.xy, _26159.zw));
            float3 _26172;
            if (_3970._m6.z > 0.5)
            {
                float2 _26171;
                if (_3970._m6.z > 1.5)
                {
                    _26171 = _7756.xw;
                }
                else
                {
                    _26171 = _7756.xy;
                }
                float2 _7818 = (_26171 * 2.0) - float2(1.0);
                _26172 = float3(_7818, sqrt(fast::clamp(1.0 - dot(_7818, _7818), 0.0, 1.0)));
            }
            else
            {
                _26172 = (_7756.xyz * 2.0) - float3(1.0);
            }
            float2 _7840 = _26172.xy * _3970._m4.z;
            float3 _24600 = _26172;
            _24600.x = _7840.x;
            _24600.y = _7840.y;
            float3 _7768 = float3(dot(_26098, _7635), dot(_26098, _7638), dot(_26098, _7643)) + float3(0.0, 0.0, 1.0);
            float3 _7770 = _24600 * float3(-1.0, -1.0, 1.0);
            float3 _7781 = ((_7768 * dot(_7768, _7770)) / float3(_7768.z)) - _7770;
            _26222 = (((_7635 * _7781.x) + (_7638 * _7781.y)) + (_7643 * _7781.z)) * _26121.x;
        }
        else
        {
            _26222 = float3(0.0);
        }
        float3 _26271;
        if (_26121.y > 0.0)
        {
            bool3 _7659 = bool3(_3970._m7.y > 1.5);
            float3 _7660 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7659);
            float3 _7664 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7659);
            float3 _7669 = float3(0.0, _7628.y, 0.0);
            float4 _7861 = _4433.sample(_3627, _26184, gradient2d(_26204.xy, _26204.zw));
            float3 _26216;
            if (_3970._m6.z > 0.5)
            {
                float2 _26215;
                if (_3970._m6.z > 1.5)
                {
                    _26215 = _7861.xw;
                }
                else
                {
                    _26215 = _7861.xy;
                }
                float2 _7923 = (_26215 * 2.0) - float2(1.0);
                _26216 = float3(_7923, sqrt(fast::clamp(1.0 - dot(_7923, _7923), 0.0, 1.0)));
            }
            else
            {
                _26216 = (_7861.xyz * 2.0) - float3(1.0);
            }
            float2 _7945 = _26216.xy * _3970._m4.z;
            float3 _24611 = _26216;
            _24611.x = _7945.x;
            _24611.y = _7945.y;
            float3 _7873 = float3(dot(_26098, _7660), dot(_26098, _7664), dot(_26098, _7669)) + float3(0.0, 0.0, 1.0);
            float3 _7875 = _24611 * float3(-1.0, -1.0, 1.0);
            float3 _7886 = ((_7873 * dot(_7873, _7875)) / float3(_7873.z)) - _7875;
            _26271 = _26222 + ((((_7660 * _7886.x) + (_7664 * _7886.y)) + (_7669 * _7886.z)) * _26121.y);
        }
        else
        {
            _26271 = _26222;
        }
        float3 _26272;
        if (_26121.z > 0.0)
        {
            bool3 _7684 = bool3(_7625);
            float3 _7685 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7684);
            float3 _7688 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7684);
            float3 _7693 = float3(0.0, 0.0, _7628.z);
            float4 _7966 = _4433.sample(_3627, _26231, gradient2d(_26253.xy, _26253.zw));
            float3 _26265;
            if (_3970._m6.z > 0.5)
            {
                float2 _26264;
                if (_3970._m6.z > 1.5)
                {
                    _26264 = _7966.xw;
                }
                else
                {
                    _26264 = _7966.xy;
                }
                float2 _8028 = (_26264 * 2.0) - float2(1.0);
                _26265 = float3(_8028, sqrt(fast::clamp(1.0 - dot(_8028, _8028), 0.0, 1.0)));
            }
            else
            {
                _26265 = (_7966.xyz * 2.0) - float3(1.0);
            }
            float2 _8050 = _26265.xy * _3970._m4.z;
            float3 _24622 = _26265;
            _24622.x = _8050.x;
            _24622.y = _8050.y;
            float3 _7978 = float3(dot(_26098, _7685), dot(_26098, _7688), dot(_26098, _7693)) + float3(0.0, 0.0, 1.0);
            float3 _7980 = _24622 * float3(-1.0, -1.0, 1.0);
            float3 _7991 = ((_7978 * dot(_7978, _7980)) / float3(_7978.z)) - _7980;
            _26272 = _26271 + ((((_7685 * _7991.x) + (_7688 * _7991.y)) + (_7693 * _7991.z)) * _26121.z);
        }
        else
        {
            _26272 = _26271;
        }
        float3 _7714 = cross(in.m_4178, in.m_4180);
        _26276 = fast::normalize((float3x3(cross(in.m_4180, in.m_4182), cross(in.m_4182, in.m_4178), _7714) * _26272) * ((dot(_7714, in.m_4182) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _26277;
        if (_5228)
        {
            float3 _5249 = in.m_4044.xyz - (_26090 * dot(_26090, in.m_4044.xyz));
            float3 _26278;
            if (dot(_5249, _5249) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5257 = fast::normalize(_5249);
                float4 _5272 = _4433.sample(_3627, _5036);
                float3 _26093;
                if (_3970._m6.z > 0.5)
                {
                    float2 _26092;
                    if (_3970._m6.z > 1.5)
                    {
                        _26092 = _5272.xw;
                    }
                    else
                    {
                        _26092 = _5272.xy;
                    }
                    float2 _5293 = (_26092 * 2.0) - float2(1.0);
                    _26093 = float3(_5293, sqrt(fast::clamp(1.0 - dot(_5293, _5293), 0.0, 1.0)));
                }
                else
                {
                    _26093 = (_5272.xyz * 2.0) - float3(1.0);
                }
                float2 _5315 = _26093.xy * _3970._m4.z;
                _26278 = fast::normalize(((_5257 * _5315.x) + ((cross(_26090, _5257) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * _5315.y)) + (_26090 * _26093.z));
            }
            else
            {
                _26278 = _26090;
            }
            _26277 = _26278;
        }
        else
        {
            _26277 = _26090;
        }
        _26276 = _26277;
    }
    bool _5338 = _3970._m5.w > 0.5;
    float _26273;
    if (_5338)
    {
        _26273 = fast::clamp(_3970._m1.z, 0.0, 1.0);
    }
    else
    {
        _26273 = 0.0;
    }
    bool _5356;
    if (_5338)
    {
        _5356 = !gl_FrontFacing;
    }
    else
    {
        _5356 = _5338;
    }
    float3 _26388;
    if (_5356 && (_26273 <= 0.0))
    {
        _26388 = -_26276;
    }
    else
    {
        _26388 = _26276;
    }
    float3 _5368 = fast::normalize(_387._m4.xyz);
    float3 _5374 = _387._m6.xyz - in.m_4657;
    float3 _5375 = fast::normalize(_5374);
    float3 _5380 = fast::normalize(_5368 + _5375);
    float3 _5386 = _5140 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5391 = in.m_5388.x > 0.5;
    float3 _27188;
    float _27240;
    if ((_387._m5.w > 0.5) && _5391)
    {
        float _8092;
        float _26356;
        float3 _26357;
        do
        {
            int _8084 = int(_387._m21.x);
            _8092 = dot(_387._m20.xyz, in.m_4657) + _387._m20.w;
            int _26279;
            _26279 = 0;
            for (;;)
            {
                bool _8098 = _26279 < (_8084 - 1);
                bool _8106;
                if (_8098)
                {
                    _8106 = _8092 > _387._m16[_26279];
                }
                else
                {
                    _8106 = _8098;
                }
                if (_8106)
                {
                    _26279++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8092 > _387._m16[_26279])
            {
                _26357 = float3(1.0);
                _26356 = 1.0;
                break;
            }
            float _8227;
            bool _8228;
            float _8124 = dot(_5386, _5368);
            float _8130 = sqrt(fast::max(1.0 - (_8124 * _8124), 0.0));
            float _26281;
            do
            {
                _8227 = _387._m25.z;
                _8228 = _8227 <= 0.0;
                if (_8228)
                {
                    _26281 = _387._m22.z;
                    break;
                }
                _26281 = fast::max(_387._m25.w * (length(float3(_387._m14[_26279][0].x, _387._m14[_26279][1].x, _387._m14[_26279][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                break;
            } while(false);
            float _26299;
            do
            {
                float4 _8285 = _387._m14[_26279] * float4(in.m_4657 + (_5386 * (_387._m18[_26279] * (1.0 + (_26281 * _8130)))), 1.0);
                float _8288 = _8285.x;
                bool _8289 = _8288 < 0.0;
                bool _8296;
                if (!_8289)
                {
                    _8296 = _8288 > 1.0;
                }
                else
                {
                    _8296 = _8289;
                }
                bool _8303;
                if (!_8296)
                {
                    _8303 = _8285.y < 0.0;
                }
                else
                {
                    _8303 = _8296;
                }
                bool _8310;
                if (!_8303)
                {
                    _8310 = _8285.y > 1.0;
                }
                else
                {
                    _8310 = _8303;
                }
                if (_8310)
                {
                    _26299 = 1.0;
                    break;
                }
                float2 _8323 = float2(float(_26279 & 1), float(_26279 >> 1)) * _387._m23.xy;
                float _8330 = fast::min(_8285.z, 1.0) - _387._m19[_26279];
                float2 _8353 = _8323 + (_8285.xy * _387._m23.xy);
                float2 _8366 = _387._m22.xy * 0.5;
                float4 _8379 = float4(_8323 + _8366, (_8323 + _387._m23.xy) - _8366);
                float _26297;
                do
                {
                    int _8396 = int(_8227);
                    if (_8396 > 0)
                    {
                        float2 _8430 = _387._m22.xy * _26281;
                        float _8432 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8440 = 1.0 / float(_8396);
                        float _26295;
                        float _26296;
                        float2 _26298;
                        _26298 = float2(cos(_8432), sin(_8432));
                        _26296 = 0.0;
                        _26295 = 0.0;
                        for (int _26294 = 0; _26294 < _8396; )
                        {
                            float _8451 = (float(_26294) + 0.5) * _8440;
                            float _8458 = 1.0 - (0.5 * _8451);
                            float2 _8468 = fast::clamp(_8353 + ((_26298 * sqrt(_8451)) * _8430), _8379.xy, _8379.zw);
                            _26298 = float2((_26298.x * (-0.7373688220977783203125)) - (_26298.y * 0.675490319728851318359375), (_26298.x * 0.675490319728851318359375) + (_26298.y * (-0.7373688220977783203125)));
                            _26296 += _8458;
                            _26295 += (_8458 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8468, _8330).xy, _8330));
                            _26294++;
                            continue;
                        }
                        _26297 = _26295 / _26296;
                        break;
                    }
                    float _26293;
                    do
                    {
                        int _8544 = int(_387._m22.z);
                        if (_8544 <= 0)
                        {
                            _26293 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8353, _8379.xy, _8379.zw), _8330).xy, _8330);
                            break;
                        }
                        float2 _8567 = (_8353 / _387._m22.xy) + float2(0.5);
                        float2 _8568 = floor(_8567);
                        float2 _8573 = _8567 - _8568;
                        float2 _8576 = _8568 - float2(0.5);
                        bool _8580 = _8544 == 1;
                        spvUnsafeArray<float2, 3> _8528;
                        spvUnsafeArray<float2, 3> _8529;
                        if (_8580)
                        {
                            float2 _8583 = _8573 * 2.0;
                            _8528[0] = float2(3.0) - _8583;
                            _8528[1] = float2(1.0) + _8583;
                            _8529[0] = ((float2(2.0) - _8573) / _8528[0]) - float2(1.0);
                            _8529[1] = (_8573 / _8528[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8610 = _8573 * 3.0;
                            _8528[0] = float2(4.0) - _8610;
                            _8528[1] = float2(7.0);
                            _8528[2] = float2(1.0) + _8610;
                            _8529[0] = ((float2(3.0) - (_8573 * 2.0)) / _8528[0]) - float2(2.0);
                            _8529[1] = (float2(3.0) + _8573) / _8528[1];
                            _8529[2] = (_8573 / _8528[2]) + float2(2.0);
                        }
                        int _29086 = _8580 ? 2 : 3;
                        int _26283;
                        float _26286;
                        _26286 = 0.0;
                        _26283 = 0;
                        float _26292;
                        for (; _26283 < _29086; _26286 = _26292, _26283++)
                        {
                            _26292 = _26286;
                            for (int _26289 = 0; _26289 < _29086; )
                            {
                                float2 _8672 = fast::clamp(_387._m22.xy * (_8576 + float2(_8529[_26289].x, _8529[_26283].y)), _8379.xy, _8379.zw);
                                _26292 += ((_8528[_26289].x * _8528[_26283].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8672, _8330).xy, _8330));
                                _26289++;
                                continue;
                            }
                        }
                        _26293 = _26286 * (_8580 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _26297 = _26293;
                    break;
                } while(false);
                _26299 = _26297;
                break;
            } while(false);
            float3 _26351;
            float _26354;
            if (_8092 > _387._m17[_26279])
            {
                float _8166 = (_8092 - _387._m17[_26279]) / (_387._m16[_26279] - _387._m17[_26279]);
                int _8168 = _26279 + 1;
                float3 _26352;
                float _26355;
                if (_8168 < _8084)
                {
                    float _26310;
                    do
                    {
                        if (_8228)
                        {
                            _26310 = _387._m22.z;
                            break;
                        }
                        _26310 = fast::max(_387._m25.w * (length(float3(_387._m14[_8168][0].x, _387._m14[_8168][1].x, _387._m14[_8168][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                        break;
                    } while(false);
                    float _26329;
                    do
                    {
                        float4 _8771 = _387._m14[_8168] * float4(in.m_4657 + (_5386 * (_387._m18[_8168] * (1.0 + (_26310 * _8130)))), 1.0);
                        float _8774 = _8771.x;
                        bool _8775 = _8774 < 0.0;
                        bool _8782;
                        if (!_8775)
                        {
                            _8782 = _8774 > 1.0;
                        }
                        else
                        {
                            _8782 = _8775;
                        }
                        bool _8789;
                        if (!_8782)
                        {
                            _8789 = _8771.y < 0.0;
                        }
                        else
                        {
                            _8789 = _8782;
                        }
                        bool _8796;
                        if (!_8789)
                        {
                            _8796 = _8771.y > 1.0;
                        }
                        else
                        {
                            _8796 = _8789;
                        }
                        if (_8796)
                        {
                            _26329 = 1.0;
                            break;
                        }
                        float2 _8809 = float2(float(_8168 & 1), float(_8168 >> 1)) * _387._m23.xy;
                        float _8816 = fast::min(_8771.z, 1.0) - _387._m19[_8168];
                        float2 _8839 = _8809 + (_8771.xy * _387._m23.xy);
                        float2 _8852 = _387._m22.xy * 0.5;
                        float4 _8865 = float4(_8809 + _8852, (_8809 + _387._m23.xy) - _8852);
                        float _26327;
                        do
                        {
                            int _8882 = int(_8227);
                            if (_8882 > 0)
                            {
                                float2 _8916 = _387._m22.xy * _26310;
                                float _8918 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8926 = 1.0 / float(_8882);
                                float _26325;
                                float _26326;
                                float2 _26328;
                                _26328 = float2(cos(_8918), sin(_8918));
                                _26326 = 0.0;
                                _26325 = 0.0;
                                for (int _26324 = 0; _26324 < _8882; )
                                {
                                    float _8937 = (float(_26324) + 0.5) * _8926;
                                    float _8944 = 1.0 - (0.5 * _8937);
                                    float2 _8954 = fast::clamp(_8839 + ((_26328 * sqrt(_8937)) * _8916), _8865.xy, _8865.zw);
                                    _26328 = float2((_26328.x * (-0.7373688220977783203125)) - (_26328.y * 0.675490319728851318359375), (_26328.x * 0.675490319728851318359375) + (_26328.y * (-0.7373688220977783203125)));
                                    _26326 += _8944;
                                    _26325 += (_8944 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8954, _8816).xy, _8816));
                                    _26324++;
                                    continue;
                                }
                                _26327 = _26325 / _26326;
                                break;
                            }
                            float _26323;
                            do
                            {
                                int _9030 = int(_387._m22.z);
                                if (_9030 <= 0)
                                {
                                    _26323 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8839, _8865.xy, _8865.zw), _8816).xy, _8816);
                                    break;
                                }
                                float2 _9053 = (_8839 / _387._m22.xy) + float2(0.5);
                                float2 _9054 = floor(_9053);
                                float2 _9059 = _9053 - _9054;
                                float2 _9062 = _9054 - float2(0.5);
                                bool _9066 = _9030 == 1;
                                spvUnsafeArray<float2, 3> _9014;
                                spvUnsafeArray<float2, 3> _9015;
                                if (_9066)
                                {
                                    float2 _9069 = _9059 * 2.0;
                                    _9014[0] = float2(3.0) - _9069;
                                    _9014[1] = float2(1.0) + _9069;
                                    _9015[0] = ((float2(2.0) - _9059) / _9014[0]) - float2(1.0);
                                    _9015[1] = (_9059 / _9014[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9096 = _9059 * 3.0;
                                    _9014[0] = float2(4.0) - _9096;
                                    _9014[1] = float2(7.0);
                                    _9014[2] = float2(1.0) + _9096;
                                    _9015[0] = ((float2(3.0) - (_9059 * 2.0)) / _9014[0]) - float2(2.0);
                                    _9015[1] = (float2(3.0) + _9059) / _9014[1];
                                    _9015[2] = (_9059 / _9014[2]) + float2(2.0);
                                }
                                int _29088 = _9066 ? 2 : 3;
                                int _26313;
                                float _26316;
                                _26316 = 0.0;
                                _26313 = 0;
                                float _26322;
                                for (; _26313 < _29088; _26316 = _26322, _26313++)
                                {
                                    _26322 = _26316;
                                    for (int _26319 = 0; _26319 < _29088; )
                                    {
                                        float2 _9158 = fast::clamp(_387._m22.xy * (_9062 + float2(_9015[_26319].x, _9015[_26313].y)), _8865.xy, _8865.zw);
                                        _26322 += ((_9014[_26319].x * _9014[_26313].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_9158, _8816).xy, _8816));
                                        _26319++;
                                        continue;
                                    }
                                }
                                _26323 = _26316 * (_9066 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26327 = _26323;
                            break;
                        } while(false);
                        _26329 = _26327;
                        break;
                    } while(false);
                    _26355 = mix(_26299, _26329, _8166);
                    _26352 = mix(_991[_26279], _991[_8168], float3(_8166));
                }
                else
                {
                    _26355 = mix(_26299, 1.0, _8166);
                    _26352 = _991[_26279];
                }
                _26354 = _26355;
                _26351 = _26352;
            }
            else
            {
                _26354 = _26299;
                _26351 = _991[_26279];
            }
            _26357 = select(float3(1.0), _26351, bool3(_387._m22.w > 0.5));
            _26356 = _26354;
            break;
        } while(false);
        float _27241;
        if (_26356 > 0.0)
        {
            float _26437;
            do
            {
                float _9219 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_26388, _5368));
                if ((_387._m21.y < 0.5) || (_9219 <= 0.0))
                {
                    _26437 = 1.0;
                    break;
                }
                int _9230 = int(_387._m24.w);
                int2 _9233 = int2(gl_FragCoord.xy);
                float2 _9240 = float2(_9233) / float2(float(1 << _9230));
                int2 _9244 = _9233 >> int2(_9230);
                int _9247 = int(_387._m21.y);
                float _9258 = (0.004999999888241291046142578125 * _8092) + 0.001000000047497451305389404296875;
                float _9260 = 0.100000001490116119384765625 * _8092;
                float _26415;
                float _26416;
                float _26417;
                _26417 = 0.0;
                _26416 = 255.0;
                _26415 = 0.0;
                float _26423;
                float _26428;
                float _26432;
                float _28847;
                int _26414 = -1;
                float _26424 = _9260;
                for (; _26414 <= 1; _26417 = _26428, _26416 = _28847, _26415 = _26432, _26414++, _26424 = _26423)
                {
                    _26432 = _26415;
                    _26428 = _26417;
                    _26423 = _26424;
                    _28847 = _26416;
                    float _28848;
                    float _28856;
                    float _28858;
                    float _28859;
                    for (int _26419 = -1; _26419 <= 1; _26432 = _28859, _26428 = _28858, _26423 = _28856, _26419++, _28847 = _28848)
                    {
                        int2 _9275 = _9244 + int2(_26419, _26414);
                        int _9277 = _9275.x;
                        bool _9278 = _9277 < 0;
                        bool _9285;
                        if (!_9278)
                        {
                            _9285 = _9275.y < 0;
                        }
                        else
                        {
                            _9285 = _9278;
                        }
                        bool _9293;
                        if (!_9285)
                        {
                            _9293 = _9277 >= _9247;
                        }
                        else
                        {
                            _9293 = _9285;
                        }
                        if (_9293)
                        {
                            _28859 = _26432;
                            _28858 = _26428;
                            _28856 = _26423;
                            _28848 = _28847;
                            continue;
                        }
                        float2 _9302 = fast::max(float2(1.5) - abs(_9240 - float2(_9275)), float2(0.0));
                        float _9307 = _9302.x * _9302.y;
                        int _9314 = (_9275.y * _9247) + _9277;
                        float _9322 = abs(as_type<float>(_1512._m0[_9314] & 4294967040u) - _8092);
                        bool _9325 = _9322 < _26423;
                        float _28851;
                        if (_9325)
                        {
                            _28851 = float(_1512._m0[_9314] & 255u);
                        }
                        else
                        {
                            _28851 = _28847;
                        }
                        float _29091 = _9325 ? _9322 : _26423;
                        if ((_9307 <= 0.0) || (_9322 > _9258))
                        {
                            _28859 = _26432;
                            _28858 = _26428;
                            _28856 = _29091;
                            _28848 = _28851;
                            continue;
                        }
                        _28859 = _26432 + _9307;
                        _28858 = _26428 + (_9307 * float(_1512._m0[_9314] & 255u));
                        _28856 = _29091;
                        _28848 = _28851;
                    }
                }
                float _26418;
                if (_26415 > 0.0)
                {
                    _26418 = _26417 / (255.0 * _26415);
                }
                else
                {
                    _26418 = _26416 * 0.0039215688593685626983642578125;
                }
                _26437 = mix(1.0, _26418, _9219);
                break;
            } while(false);
            _27241 = _26356 * _26437;
        }
        else
        {
            _27241 = _26356;
        }
        _27240 = _27241;
        _27188 = _26458 * _26357;
    }
    else
    {
        _27240 = 1.0;
        _27188 = _26458;
    }
    float3 _5430 = _387._m5.xyz * _387._m4.w;
    bool _5434 = _3970._m6.w > 0.5;
    float _26877;
    if (_5434)
    {
        _26877 = 1.0;
    }
    else
    {
        float4 _26876;
        if (_5040)
        {
            float4 _26770;
            if (_26121.x > 0.0)
            {
                _26770 = _4969.sample(_3627, _26140, gradient2d(_26159.xy, _26159.zw)) * _26121.x;
            }
            else
            {
                _26770 = float4(0.0);
            }
            float4 _26874;
            if (_26121.y > 0.0)
            {
                _26874 = _26770 + (_4969.sample(_3627, _26184, gradient2d(_26204.xy, _26204.zw)) * _26121.y);
            }
            else
            {
                _26874 = _26770;
            }
            float4 _26875;
            if (_26121.z > 0.0)
            {
                _26875 = _26874 + (_4969.sample(_3627, _26231, gradient2d(_26253.xy, _26253.zw)) * _26121.z);
            }
            else
            {
                _26875 = _26874;
            }
            _26876 = _26875;
        }
        else
        {
            _26876 = _4969.sample(_3627, _5036);
        }
        _26877 = 1.0 + (_3970._m4.w * (_26876.x - 1.0));
    }
    float _26984;
    if (_5144)
    {
        float4 _26916;
        if (_5040)
        {
            float4 _26902;
            if (_26121.x > 0.0)
            {
                _26902 = _5467.sample(_3627, _26140, gradient2d(_26159.xy, _26159.zw)) * _26121.x;
            }
            else
            {
                _26902 = float4(0.0);
            }
            float4 _26914;
            if (_26121.y > 0.0)
            {
                _26914 = _26902 + (_5467.sample(_3627, _26184, gradient2d(_26204.xy, _26204.zw)) * _26121.y);
            }
            else
            {
                _26914 = _26902;
            }
            float4 _26915;
            if (_26121.z > 0.0)
            {
                _26915 = _26914 + (_5467.sample(_3627, _26231, gradient2d(_26253.xy, _26253.zw)) * _26121.z);
            }
            else
            {
                _26915 = _26914;
            }
            _26916 = _26915;
        }
        else
        {
            _26916 = _5467.sample(_3627, _5036);
        }
        _26984 = (1.0 + (_3970._m4.w * (_26916.x - 1.0))) * _26930.w;
    }
    else
    {
        _26984 = _26877;
    }
    float _5486 = abs(in.m_4044.w);
    float _27343;
    if (_5486 > 0.0)
    {
        _27343 = _26984 * fast::min(_5486, 1.0);
    }
    else
    {
        _27343 = _26984;
    }
    float3 _28323;
    if (!_5338)
    {
        float _5502 = dot(_26388, _5368);
        float3 _28153;
        if (_387._m29.x > 0.5)
        {
            float _9554 = (_387._m29.z * _26388.x) - (_387._m29.w * _26388.z);
            float _9567 = (_387._m29.w * _26388.x) + (_387._m29.z * _26388.z);
            float _9585 = 1.09254801273345947265625 * _9554;
            spvUnsafeArray<float, 9> _24442 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26388.y, 0.48860299587249755859375 * _9567, 0.48860299587249755859375 * _9554, _9585 * _26388.y, (1.09254801273345947265625 * _26388.y) * _9567, 0.3153919875621795654296875 * (((3.0 * _9567) * _9567) - 1.0), _9585 * _9567, 0.546274006366729736328125 * ((_9554 * _9554) - (_26388.y * _26388.y)) });
            spvUnsafeArray<float, 9> _9499 = _24442;
            float3 _28152;
            _28152 = float3(0.0);
            for (int _28151 = 0; _28151 < 9; )
            {
                _28152 += (_3625.read(uint2((int2(496, 256) + int2(_28151, 0))), 0).xyz * _9499[_28151]);
                _28151++;
                continue;
            }
            _28153 = fast::max(_28152, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28153 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26388.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _5552 = (_27188 * ((_28153 * _27343) + ((_5430 * fast::max(_5502, 0.0)) * _27240))) + ((_5430 * ((powr(fast::max(dot(_26388, _5380), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5502))) * _27240);
        float3 _28282;
        float3 _28312;
        if (_387._m34.y > 0.5)
        {
            int _9762 = int(_387._m34.y);
            int _9765 = int(_387._m34.x);
            float3 _28163;
            _28163 = _28153;
            float3 _28916;
            for (int _28162 = 0; _28162 < _9762; _28163 = _28916, _28162++)
            {
                int _9777 = 8 * (_9765 + _28162);
                float4 _9986 = as_type<float4>(_2380._m0[_9777 + 3]);
                float4 _10030 = as_type<float4>(_2380._m0[_9777]);
                float4 _10036 = as_type<float4>(_2380._m0[_9777 + 1]);
                float4 _10042 = as_type<float4>(_2380._m0[_9777 + 2]);
                float3 _10004 = _10030.xyz;
                float _10008 = _10030.w;
                float3 _10011 = _10036.xyz;
                float _10015 = _10036.w;
                float3 _10018 = _10042.xyz;
                float _10022 = _10042.w;
                float3 _10024 = float3(dot(_10004, in.m_4657) + _10008, dot(_10011, in.m_4657) + _10015, dot(_10018, in.m_4657) + _10022);
                float3 _9786 = _9986.xyz;
                float _9788 = _9986.w;
                float _28840;
                do
                {
                    float3 _10054 = _9786 - abs(_10024);
                    float _10062 = fast::min(_10054.x, fast::min(_10054.y, _10054.z));
                    if (_10062 <= 0.0)
                    {
                        _28840 = 0.0;
                        break;
                    }
                    if (_9788 <= 0.0)
                    {
                        _28840 = 1.0;
                        break;
                    }
                    float _10074 = fast::min(_10062 / _9788, 1.0);
                    _28840 = (_10074 * _10074) * (3.0 - (2.0 * _10074));
                    break;
                } while(false);
                if (_28840 <= 0.0)
                {
                    _28916 = _28163;
                    continue;
                }
                float3 _9797 = as_type<float4>(_2380._m0[_9777 + 4]).xyz;
                float4 _10095 = as_type<float4>(_2380._m0[_9777 + 5]);
                int _10101 = int(((device uint*)&_2380._m0[_9777 + 6])[0u]);
                float _10111 = dot(_10004, _26388);
                float _10117 = dot(_10011, _26388);
                float _10123 = dot(_10018, _26388);
                float3 _10124 = float3(_10111, _10117, _10123);
                float3 _9817 = (in.m_4657 + (_26388 * _10095.x)) + (_5375 * _10095.y);
                float3 _9836 = fast::clamp((((float3(dot(_10004, _9817) + _10008, dot(_10011, _9817) + _10015, dot(_10018, _9817) + _10022) + _9786) / fast::max(_9786 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9797) - float3(0.5), float3(0.0), _9797 - float3(1.0));
                int3 _9838 = int3(_9797);
                int3 _9845 = min(int3(_9836), max((_9838 - int3(2)), int3(0)));
                float3 _9849 = _9836 - float3(_9845);
                float _10204 = 0.48860299587249755859375 * _10117;
                float _10207 = 0.48860299587249755859375 * _10123;
                float _10210 = 0.48860299587249755859375 * _10111;
                float _10215 = 1.09254801273345947265625 * _10111;
                float _10218 = _10215 * _10117;
                float _10224 = (1.09254801273345947265625 * _10117) * _10123;
                float _10232 = 0.3153919875621795654296875 * (((3.0 * _10123) * _10123) - 1.0);
                float _10238 = _10215 * _10123;
                float _10252 = 0.546274006366729736328125 * ((_10111 * _10111) - (_10117 * _10117));
                int3 _10271 = _9838 - int3(1);
                int3 _10272 = min(_9845, _10271);
                int _10277 = _9838.x;
                int _10281 = _9838.y;
                int _10289 = _10101 + ((_10272.x + (_10277 * (_10272.y + (_10281 * _10272.z)))) * 4);
                float3 _10292 = float3(1.0) - _9849;
                float3 _10310 = (((((float3(_10272) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _10320 = dot(_10310 * rsqrt(fast::max(dot(_10310, _10310), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                float _10323 = _10292.x;
                float _10325 = _10292.y;
                float _10326 = _10323 * _10325;
                float _10328 = _10292.z;
                int _10352 = _10289 + 3;
                float _10338 = ((_10326 * _10328) * ((0.25 * (_10320 * _10320)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10352])[1u])).y > 0.5);
                int _10382 = _10289 + 1;
                int _10386 = _10289 + 2;
                float2 _10398 = float2(as_type<half2>(_2380._m0[_10289].y));
                float2 _10407 = float2(as_type<half2>(_2380._m0[_10382].x));
                float2 _10416 = float2(as_type<half2>(_2380._m0[_10382].w));
                float2 _10425 = float2(as_type<half2>(_2380._m0[_10386].z));
                float3 _10513 = (((((((float3(float2(as_type<half2>(_2380._m0[_10289].x)), _10398.x) * 0.2820949852466583251953125) + (float3(_10398.y, float2(as_type<half2>(_2380._m0[_10289].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_10289].w)), _10407.x) * _10207)) + (float3(_10407.y, float2(as_type<half2>(_2380._m0[_10382].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10382].z)), _10416.x) * _10218)) + (float3(_10416.y, float2(as_type<half2>(_2380._m0[_10386].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_10386].y)), _10425.x) * _10232)) + (float3(_10425.y, float2(as_type<half2>(_2380._m0[_10386].w))) * _10238);
                int3 _10541 = min((_9845 + int3(1, 0, 0)), _10271);
                int _10558 = _10101 + ((_10541.x + (_10277 * (_10541.y + (_10281 * _10541.z)))) * 4);
                float3 _10579 = (((((float3(_10541) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _10589 = dot(_10579 * rsqrt(fast::max(dot(_10579, _10579), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                float _10595 = _9849.x * _10325;
                int _10621 = _10558 + 3;
                float _10607 = ((_10595 * _10328) * ((0.25 * (_10589 * _10589)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10621])[1u])).y > 0.5);
                int _10651 = _10558 + 1;
                int _10655 = _10558 + 2;
                float2 _10667 = float2(as_type<half2>(_2380._m0[_10558].y));
                float2 _10676 = float2(as_type<half2>(_2380._m0[_10651].x));
                float2 _10685 = float2(as_type<half2>(_2380._m0[_10651].w));
                float2 _10694 = float2(as_type<half2>(_2380._m0[_10655].z));
                float3 _10782 = (((((((float3(float2(as_type<half2>(_2380._m0[_10558].x)), _10667.x) * 0.2820949852466583251953125) + (float3(_10667.y, float2(as_type<half2>(_2380._m0[_10558].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_10558].w)), _10676.x) * _10207)) + (float3(_10676.y, float2(as_type<half2>(_2380._m0[_10651].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10651].z)), _10685.x) * _10218)) + (float3(_10685.y, float2(as_type<half2>(_2380._m0[_10655].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_10655].y)), _10694.x) * _10232)) + (float3(_10694.y, float2(as_type<half2>(_2380._m0[_10655].w))) * _10238);
                int3 _10810 = min((_9845 + int3(0, 1, 0)), _10271);
                int _10827 = _10101 + ((_10810.x + (_10277 * (_10810.y + (_10281 * _10810.z)))) * 4);
                float3 _10848 = (((((float3(_10810) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _10858 = dot(_10848 * rsqrt(fast::max(dot(_10848, _10848), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                float _10864 = _10323 * _9849.y;
                int _10890 = _10827 + 3;
                float _10876 = ((_10864 * _10328) * ((0.25 * (_10858 * _10858)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10890])[1u])).y > 0.5);
                int _10920 = _10827 + 1;
                int _10924 = _10827 + 2;
                float2 _10936 = float2(as_type<half2>(_2380._m0[_10827].y));
                float2 _10945 = float2(as_type<half2>(_2380._m0[_10920].x));
                float2 _10954 = float2(as_type<half2>(_2380._m0[_10920].w));
                float2 _10963 = float2(as_type<half2>(_2380._m0[_10924].z));
                float3 _11051 = (((((((float3(float2(as_type<half2>(_2380._m0[_10827].x)), _10936.x) * 0.2820949852466583251953125) + (float3(_10936.y, float2(as_type<half2>(_2380._m0[_10827].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_10827].w)), _10945.x) * _10207)) + (float3(_10945.y, float2(as_type<half2>(_2380._m0[_10920].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_10920].z)), _10954.x) * _10218)) + (float3(_10954.y, float2(as_type<half2>(_2380._m0[_10924].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_10924].y)), _10963.x) * _10232)) + (float3(_10963.y, float2(as_type<half2>(_2380._m0[_10924].w))) * _10238);
                int3 _11079 = min((_9845 + int3(1, 1, 0)), _10271);
                int _11096 = _10101 + ((_11079.x + (_10277 * (_11079.y + (_10281 * _11079.z)))) * 4);
                float3 _11117 = (((((float3(_11079) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _11127 = dot(_11117 * rsqrt(fast::max(dot(_11117, _11117), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                float _11133 = _9849.x * _9849.y;
                int _11159 = _11096 + 3;
                float _11145 = ((_11133 * _10328) * ((0.25 * (_11127 * _11127)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11159])[1u])).y > 0.5);
                int _11189 = _11096 + 1;
                int _11193 = _11096 + 2;
                float2 _11205 = float2(as_type<half2>(_2380._m0[_11096].y));
                float2 _11214 = float2(as_type<half2>(_2380._m0[_11189].x));
                float2 _11223 = float2(as_type<half2>(_2380._m0[_11189].w));
                float2 _11232 = float2(as_type<half2>(_2380._m0[_11193].z));
                float3 _11320 = (((((((float3(float2(as_type<half2>(_2380._m0[_11096].x)), _11205.x) * 0.2820949852466583251953125) + (float3(_11205.y, float2(as_type<half2>(_2380._m0[_11096].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_11096].w)), _11214.x) * _10207)) + (float3(_11214.y, float2(as_type<half2>(_2380._m0[_11189].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11189].z)), _11223.x) * _10218)) + (float3(_11223.y, float2(as_type<half2>(_2380._m0[_11193].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_11193].y)), _11232.x) * _10232)) + (float3(_11232.y, float2(as_type<half2>(_2380._m0[_11193].w))) * _10238);
                int3 _11348 = min((_9845 + int3(0, 0, 1)), _10271);
                int _11365 = _10101 + ((_11348.x + (_10277 * (_11348.y + (_10281 * _11348.z)))) * 4);
                float3 _11386 = (((((float3(_11348) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _11396 = dot(_11386 * rsqrt(fast::max(dot(_11386, _11386), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                int _11428 = _11365 + 3;
                float _11414 = ((_10326 * _9849.z) * ((0.25 * (_11396 * _11396)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11428])[1u])).y > 0.5);
                int _11458 = _11365 + 1;
                int _11462 = _11365 + 2;
                float2 _11474 = float2(as_type<half2>(_2380._m0[_11365].y));
                float2 _11483 = float2(as_type<half2>(_2380._m0[_11458].x));
                float2 _11492 = float2(as_type<half2>(_2380._m0[_11458].w));
                float2 _11501 = float2(as_type<half2>(_2380._m0[_11462].z));
                float3 _11589 = (((((((float3(float2(as_type<half2>(_2380._m0[_11365].x)), _11474.x) * 0.2820949852466583251953125) + (float3(_11474.y, float2(as_type<half2>(_2380._m0[_11365].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_11365].w)), _11483.x) * _10207)) + (float3(_11483.y, float2(as_type<half2>(_2380._m0[_11458].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11458].z)), _11492.x) * _10218)) + (float3(_11492.y, float2(as_type<half2>(_2380._m0[_11462].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_11462].y)), _11501.x) * _10232)) + (float3(_11501.y, float2(as_type<half2>(_2380._m0[_11462].w))) * _10238);
                float4 _9916 = (((float4((_10513 + (float3(float2(as_type<half2>(_2380._m0[_10352].x)), float2(as_type<half2>(_2380._m0[_10352].y)).x) * _10252)) * _10338, _10338) + float4((_10782 + (float3(float2(as_type<half2>(_2380._m0[_10621].x)), float2(as_type<half2>(_2380._m0[_10621].y)).x) * _10252)) * _10607, _10607)) + float4((_11051 + (float3(float2(as_type<half2>(_2380._m0[_10890].x)), float2(as_type<half2>(_2380._m0[_10890].y)).x) * _10252)) * _10876, _10876)) + float4((_11320 + (float3(float2(as_type<half2>(_2380._m0[_11159].x)), float2(as_type<half2>(_2380._m0[_11159].y)).x) * _10252)) * _11145, _11145)) + float4((_11589 + (float3(float2(as_type<half2>(_2380._m0[_11428].x)), float2(as_type<half2>(_2380._m0[_11428].y)).x) * _10252)) * _11414, _11414);
                int3 _11617 = min((_9845 + int3(1, 0, 1)), _10271);
                int _11634 = _10101 + ((_11617.x + (_10277 * (_11617.y + (_10281 * _11617.z)))) * 4);
                float3 _11655 = (((((float3(_11617) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _11665 = dot(_11655 * rsqrt(fast::max(dot(_11655, _11655), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                int _11697 = _11634 + 3;
                float _11683 = ((_10595 * _9849.z) * ((0.25 * (_11665 * _11665)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11697])[1u])).y > 0.5);
                int _11727 = _11634 + 1;
                int _11731 = _11634 + 2;
                float2 _11743 = float2(as_type<half2>(_2380._m0[_11634].y));
                float2 _11752 = float2(as_type<half2>(_2380._m0[_11727].x));
                float2 _11761 = float2(as_type<half2>(_2380._m0[_11727].w));
                float2 _11770 = float2(as_type<half2>(_2380._m0[_11731].z));
                float3 _11858 = (((((((float3(float2(as_type<half2>(_2380._m0[_11634].x)), _11743.x) * 0.2820949852466583251953125) + (float3(_11743.y, float2(as_type<half2>(_2380._m0[_11634].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_11634].w)), _11752.x) * _10207)) + (float3(_11752.y, float2(as_type<half2>(_2380._m0[_11727].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11727].z)), _11761.x) * _10218)) + (float3(_11761.y, float2(as_type<half2>(_2380._m0[_11731].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_11731].y)), _11770.x) * _10232)) + (float3(_11770.y, float2(as_type<half2>(_2380._m0[_11731].w))) * _10238);
                int3 _11886 = min((_9845 + int3(0, 1, 1)), _10271);
                int _11903 = _10101 + ((_11886.x + (_10277 * (_11886.y + (_10281 * _11886.z)))) * 4);
                float3 _11924 = (((((float3(_11886) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _11934 = dot(_11924 * rsqrt(fast::max(dot(_11924, _11924), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                int _11966 = _11903 + 3;
                float _11952 = ((_10864 * _9849.z) * ((0.25 * (_11934 * _11934)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11966])[1u])).y > 0.5);
                int _11996 = _11903 + 1;
                int _12000 = _11903 + 2;
                float2 _12012 = float2(as_type<half2>(_2380._m0[_11903].y));
                float2 _12021 = float2(as_type<half2>(_2380._m0[_11996].x));
                float2 _12030 = float2(as_type<half2>(_2380._m0[_11996].w));
                float2 _12039 = float2(as_type<half2>(_2380._m0[_12000].z));
                float3 _12127 = (((((((float3(float2(as_type<half2>(_2380._m0[_11903].x)), _12012.x) * 0.2820949852466583251953125) + (float3(_12012.y, float2(as_type<half2>(_2380._m0[_11903].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_11903].w)), _12021.x) * _10207)) + (float3(_12021.y, float2(as_type<half2>(_2380._m0[_11996].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_11996].z)), _12030.x) * _10218)) + (float3(_12030.y, float2(as_type<half2>(_2380._m0[_12000].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_12000].y)), _12039.x) * _10232)) + (float3(_12039.y, float2(as_type<half2>(_2380._m0[_12000].w))) * _10238);
                int3 _12155 = min((_9845 + int3(1)), _10271);
                int _12172 = _10101 + ((_12155.x + (_10277 * (_12155.y + (_10281 * _12155.z)))) * 4);
                float3 _12193 = (((((float3(_12155) + float3(0.5)) / _9797) * _9786) * 2.0) - _9786) - _10024;
                float _12203 = dot(_12193 * rsqrt(fast::max(dot(_12193, _12193), 1.0000000133514319600180897396058e-10)), _10124) + 1.0;
                int _12235 = _12172 + 3;
                float _12221 = ((_11133 * _9849.z) * ((0.25 * (_12203 * _12203)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_12235])[1u])).y > 0.5);
                int _12265 = _12172 + 1;
                int _12269 = _12172 + 2;
                float2 _12281 = float2(as_type<half2>(_2380._m0[_12172].y));
                float2 _12290 = float2(as_type<half2>(_2380._m0[_12265].x));
                float2 _12299 = float2(as_type<half2>(_2380._m0[_12265].w));
                float2 _12308 = float2(as_type<half2>(_2380._m0[_12269].z));
                float3 _12396 = (((((((float3(float2(as_type<half2>(_2380._m0[_12172].x)), _12281.x) * 0.2820949852466583251953125) + (float3(_12281.y, float2(as_type<half2>(_2380._m0[_12172].z))) * _10204)) + (float3(float2(as_type<half2>(_2380._m0[_12172].w)), _12290.x) * _10207)) + (float3(_12290.y, float2(as_type<half2>(_2380._m0[_12265].y))) * _10210)) + (float3(float2(as_type<half2>(_2380._m0[_12265].z)), _12299.x) * _10218)) + (float3(_12299.y, float2(as_type<half2>(_2380._m0[_12269].x))) * _10224)) + (float3(float2(as_type<half2>(_2380._m0[_12269].y)), _12308.x) * _10232)) + (float3(_12308.y, float2(as_type<half2>(_2380._m0[_12269].w))) * _10238);
                float4 _9955 = ((_9916 + float4((_11858 + (float3(float2(as_type<half2>(_2380._m0[_11697].x)), float2(as_type<half2>(_2380._m0[_11697].y)).x) * _10252)) * _11683, _11683)) + float4((_12127 + (float3(float2(as_type<half2>(_2380._m0[_11966].x)), float2(as_type<half2>(_2380._m0[_11966].y)).x) * _10252)) * _11952, _11952)) + float4((_12396 + (float3(float2(as_type<half2>(_2380._m0[_12235].x)), float2(as_type<half2>(_2380._m0[_12235].y)).x) * _10252)) * _12221, _12221);
                float _9959 = _9955.w;
                float3 _28917;
                if (_9959 > 9.9999997473787516355514526367188e-06)
                {
                    _28917 = mix(_28163, (fast::max(_9955.xyz, float3(0.0)) / float3(_9959)) * _10095.z, float3(_28840));
                }
                else
                {
                    _28917 = _28163;
                }
                _28916 = _28917;
            }
            _28312 = _5552 + ((_27188 * (_28163 - _28153)) * _27343);
            _28282 = _28163;
        }
        else
        {
            _28312 = _5552;
            _28282 = _28153;
        }
        bool _28209;
        float _28232;
        float3 _28241;
        float _28260;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _28260 = 1.0;
                _28241 = float3(0.0);
                _28232 = 1.0;
                _28209 = false;
                break;
            }
            int _12457 = int(_387._m35.x);
            int _12460 = int(_387._m35.y);
            int _12463 = _12457 * _12460;
            int _12720 = int(_387._m35.w + 0.5);
            float _12473 = float(1 << int(_387._m35.z));
            float2 _12475 = float2(int2(gl_FragCoord.xy)) / float2(_12473);
            int2 _12478 = int2(floor(_12475));
            float2 _12482 = _12475 - float2(_12478);
            float _12488 = length(_5374);
            float _12493 = fwidth(_12488);
            float _12501 = ((0.00999999977648258209228515625 * _12488) + 0.00999999977648258209228515625) + ((1.5 * _12493) * _12473);
            float _28168;
            float _28169;
            float3 _28172;
            float _28175;
            _28175 = 0.0;
            _28172 = float3(0.0);
            _28169 = 0.0;
            _28168 = 0.0;
            float _28927;
            float _28932;
            float3 _28941;
            float _28944;
            for (int _28167 = 0; _28167 < 4; _28175 = _28944, _28172 = _28941, _28169 = _28932, _28168 = _28927, _28167++)
            {
                int2 _12511 = int2(_28167 & 1, _28167 >> 1);
                int2 _12520 = min((_12478 + _12511), int2(_12457 - 1, _12460 - 1));
                int _12527 = (_12520.y * _12457) + _12520.x;
                if (abs(as_type<float>(_1774._m0[_12527] & 4294967040u) - _12488) > _12501)
                {
                    _28944 = _28175;
                    _28941 = _28172;
                    _28932 = _28169;
                    _28927 = _28168;
                    continue;
                }
                float2 _12546 = mix(float2(1.0) - _12482, _12482, float2(_12511));
                float _12552 = fast::max(_12546.x * _12546.y, 0.00999999977648258209228515625);
                float3 _28943;
                float _28946;
                if ((_12720 & 2) != 0)
                {
                    int _12587 = (2 * _12463) + _12527;
                    _28946 = _28175 + (_12552 * as_type<float>(_1774._m0[(3 * _12463) + _12527]));
                    _28943 = _28172 + ((float3(float(_1774._m0[_12587] & 511u), float((_1774._m0[_12587] >> uint(9)) & 511u), float((_1774._m0[_12587] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_12587] >> uint(27)) - 24))) * _12552);
                }
                else
                {
                    _28946 = _28175;
                    _28943 = _28172;
                }
                _28944 = _28946;
                _28941 = _28943;
                _28932 = _28169 + (_12552 * float(_1774._m0[_12527] & 255u));
                _28927 = _28168 + _12552;
            }
            if (_28168 < 9.9999997473787516355514526367188e-05)
            {
                _28260 = 1.0;
                _28241 = float3(0.0);
                _28232 = 1.0;
                _28209 = false;
                break;
            }
            _28260 = _28169 / (255.0 * _28168);
            _28241 = _28172 / float3(_28168);
            _28232 = _28175 / _28168;
            _28209 = true;
            break;
        } while(false);
        float3 _28325;
        if (_28209)
        {
            float3 _28293;
            do
            {
                int _12885 = int(_387._m35.w + 0.5);
                float3 _28292;
                if ((_12885 & 1) != 0)
                {
                    _28292 = fast::max(float3(_28260), ((((((_27188 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _28260) + ((_27188 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _28260) + ((_27188 * 2.755199909210205078125) + float3(0.69029998779296875))) * _28260);
                }
                else
                {
                    _28292 = float3(1.0);
                }
                float3 _12859 = _28282 * _28292;
                if ((_12885 & 2) == 0)
                {
                    _28293 = _12859;
                    break;
                }
                _28293 = mix(_12859, _28241 + (_12859 * _28232), float3(_387._m36.y));
                break;
            } while(false);
            _28325 = _28312 + ((_27188 * (_28293 - _28282)) * _27343);
        }
        else
        {
            _28325 = _28312;
        }
        float3 _28324;
        if (_387._m13.w > 0.5)
        {
            float2 _12944 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _12972 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _12944.y) * _387._m13.x) + _12944.x);
            uint _12974 = _12972 >> uint(2);
            uint _12976 = _12972 & 3u;
            uint _12980 = _4784._m0[_12974][_12976] & 65535u;
            uint _12982 = _4784._m0[_12974][_12976] >> uint(16);
            float3 _28326;
            _28326 = _28325;
            float3 _5680;
            spvUnsafeArray<float2, 3> _13546;
            spvUnsafeArray<float2, 3> _13547;
            spvUnsafeArray<float2, 3> _13909;
            spvUnsafeArray<float2, 3> _13910;
            for (uint _28322 = _12980; _28322 < (_12980 + _12982); _28326 = _5680, _28322++)
            {
                uint _12988 = _28322 / 3u;
                uint _13001 = (_4805._m0[_12988 >> uint(2)][_12988 & 3u] >> ((_28322 - (_12988 * 3u)) * 10u)) & 1023u;
                float3 _13018 = _4650._m0[_13001].xyz - in.m_4657;
                float _13021 = dot(_13018, _13018);
                float _13025 = _13021 * _4650._m0[_13001].w;
                float _13030 = fast::clamp(1.0 - (_13025 * _13025), 0.0, 1.0);
                float3 _13035 = _13018 * rsqrt(fast::max(_13021, 9.9999999392252902907785028219223e-09));
                float _13053 = fast::clamp((dot(-_13035, _4692._m0[_13001].xyz) * _4684._m0[_13001].w) + _4692._m0[_13001].w, 0.0, 1.0);
                float3 _13066 = _4684._m0[_13001].xyz * ((((_13030 * _13030) * _13053) * _13053) / fast::max(_13021, 9.9999997473787516355514526367188e-05));
                float3 _28797;
                if (_5391)
                {
                    float _28734;
                    do
                    {
                        uint _13104 = uint(_387._m21.z);
                        if (_13001 < _13104)
                        {
                            float _13126 = _387._m26[_13001].z * fast::max((_387._m15[_13001] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _13150 = _387._m15[_13001] * float4((in.m_4657 + (_5386 * (_13126 * _387._m25.x))) + (_13035 * (_13126 * _387._m25.y)), 1.0);
                            float _13152 = _13150.w;
                            if (_13152 <= 0.0)
                            {
                                _28734 = 1.0;
                                break;
                            }
                            float3 _13161 = _13150.xyz / float3(_13152);
                            float _13163 = _13161.x;
                            bool _13164 = _13163 < 0.0;
                            bool _13171;
                            if (!_13164)
                            {
                                _13171 = _13163 > 1.0;
                            }
                            else
                            {
                                _13171 = _13164;
                            }
                            bool _13178;
                            if (!_13171)
                            {
                                _13178 = _13161.y < 0.0;
                            }
                            else
                            {
                                _13178 = _13171;
                            }
                            bool _13185;
                            if (!_13178)
                            {
                                _13185 = _13161.y > 1.0;
                            }
                            else
                            {
                                _13185 = _13178;
                            }
                            bool _13192;
                            if (!_13185)
                            {
                                _13192 = _13161.z > 1.0;
                            }
                            else
                            {
                                _13192 = _13185;
                            }
                            if (_13192)
                            {
                                _28734 = 1.0;
                                break;
                            }
                            float _13198 = _13161.z;
                            float2 _13371 = _387._m26[_13001].xy + (_13161.xy * _387._m23.zw);
                            float2 _13384 = _387._m22.xy * 0.5;
                            float4 _13397 = float4(_387._m26[_13001].xy + _13384, (_387._m26[_13001].xy + _387._m23.zw) - _13384);
                            float _28732;
                            do
                            {
                                int _13414 = int(_387._m25.z);
                                if (_13414 > 0)
                                {
                                    float2 _13448 = _387._m22.xy * _387._m25.w;
                                    float _13450 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _13458 = 1.0 / float(_13414);
                                    float _28730;
                                    float _28731;
                                    float2 _28733;
                                    _28733 = float2(cos(_13450), sin(_13450));
                                    _28731 = 0.0;
                                    _28730 = 0.0;
                                    for (int _28729 = 0; _28729 < _13414; )
                                    {
                                        float _13469 = (float(_28729) + 0.5) * _13458;
                                        float2 _13473 = _28733 * sqrt(_13469);
                                        float _13476 = 1.0 - (0.5 * _13469);
                                        _28733 = float2((_28733.x * (-0.7373688220977783203125)) - (_28733.y * 0.675490319728851318359375), (_28733.x * 0.675490319728851318359375) + (_28733.y * (-0.7373688220977783203125)));
                                        _28731 += _13476;
                                        _28730 += (_13476 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13371 + (_13473 * _13448), _13397.xy, _13397.zw), _13198).xy, _13198));
                                        _28729++;
                                        continue;
                                    }
                                    _28732 = _28730 / _28731;
                                    break;
                                }
                                float _28728;
                                do
                                {
                                    int _13562 = int(_387._m22.z);
                                    if (_13562 <= 0)
                                    {
                                        float2 _13572 = fast::clamp(_13371, _13397.xy, _13397.zw);
                                        _28728 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_13572, _13198).xy, _13198);
                                        break;
                                    }
                                    float2 _13585 = (_13371 / _387._m22.xy) + float2(0.5);
                                    float2 _13586 = floor(_13585);
                                    float2 _13591 = _13585 - _13586;
                                    float2 _13594 = _13586 - float2(0.5);
                                    bool _13598 = _13562 == 1;
                                    if (_13598)
                                    {
                                        float2 _13601 = _13591 * 2.0;
                                        _13546[0] = float2(3.0) - _13601;
                                        _13546[1] = float2(1.0) + _13601;
                                        _13547[0] = ((float2(2.0) - _13591) / _13546[0]) - float2(1.0);
                                        _13547[1] = (_13591 / _13546[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _13628 = _13591 * 3.0;
                                        _13546[0] = float2(4.0) - _13628;
                                        _13546[1] = float2(7.0);
                                        _13546[2] = float2(1.0) + _13628;
                                        _13547[0] = ((float2(3.0) - (_13591 * 2.0)) / _13546[0]) - float2(2.0);
                                        _13547[1] = (float2(3.0) + _13591) / _13546[1];
                                        _13547[2] = (_13591 / _13546[2]) + float2(2.0);
                                    }
                                    int _29093 = _13598 ? 2 : 3;
                                    int _28718;
                                    float _28721;
                                    _28721 = 0.0;
                                    _28718 = 0;
                                    float _28727;
                                    for (; _28718 < _29093; _28721 = _28727, _28718++)
                                    {
                                        _28727 = _28721;
                                        for (int _28724 = 0; _28724 < _29093; )
                                        {
                                            _28727 += ((_13546[_28724].x * _13546[_28718].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13594 + float2(_13547[_28724].x, _13547[_28718].y)), _13397.xy, _13397.zw), _13198).xy, _13198));
                                            _28724++;
                                            continue;
                                        }
                                    }
                                    _28728 = _28721 * (_13598 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _28732 = _28728;
                                break;
                            } while(false);
                            _28734 = _28732;
                            break;
                        }
                        uint _13210 = _13001 - _13104;
                        if (_13210 >= uint(_387._m21.w))
                        {
                            _28734 = 1.0;
                            break;
                        }
                        float _13231 = _387._m27[_13210].w * length(in.m_4657 - _387._m27[_13210].xyz);
                        float3 _13249 = ((in.m_4657 + (_5386 * (_13231 * _387._m25.x))) + (_13035 * (_13231 * _387._m25.y))) - _387._m27[_13210].xyz;
                        float3 _13251 = abs(_13249);
                        float _13253 = _13251.x;
                        float _13255 = _13251.y;
                        bool _13256 = _13253 >= _13255;
                        bool _13264;
                        if (_13256)
                        {
                            _13264 = _13253 >= _13251.z;
                        }
                        else
                        {
                            _13264 = _13256;
                        }
                        float _28698;
                        int _28700;
                        if (_13264)
                        {
                            _28700 = (_13249.x > 0.0) ? 0 : 1;
                            _28698 = _13253;
                        }
                        else
                        {
                            float _13276 = _13251.z;
                            bool _13277 = _13255 >= _13276;
                            int _28701;
                            if (_13277)
                            {
                                _28701 = (_13249.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _28701 = (_13249.z > 0.0) ? 4 : 5;
                            }
                            _28700 = _28701;
                            _28698 = _13277 ? _13255 : _13276;
                        }
                        if (_28698 <= 0.0)
                        {
                            _28734 = 1.0;
                            break;
                        }
                        float2 _13314 = float2(dot(_13249, _1308[_28700]), dot(_13249, _1317[_28700])) / float2(_28698 * _387._m24.z);
                        float _13321 = _387._m28[_13210].z + (_387._m28[_13210].w / _28698);
                        if (_13321 > 1.0)
                        {
                            _28734 = 1.0;
                            break;
                        }
                        float2 _13339 = _387._m28[_13210].xy + (float2(float(spvSMod(_28700, 3)), float(_28700 / 3)) * _387._m24.xy);
                        float2 _13734 = _13339 + (float2(0.5 + (0.5 * _13314.x), 0.5 - (0.5 * _13314.y)) * _387._m24.xy);
                        float2 _13747 = _387._m22.xy * 0.5;
                        float4 _13760 = float4(_13339 + _13747, (_13339 + _387._m24.xy) - _13747);
                        float _28716;
                        do
                        {
                            int _13777 = int(_387._m25.z);
                            if (_13777 > 0)
                            {
                                float2 _13811 = _387._m22.xy * _387._m25.w;
                                float _13813 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _13821 = 1.0 / float(_13777);
                                float _28714;
                                float _28715;
                                float2 _28717;
                                _28717 = float2(cos(_13813), sin(_13813));
                                _28715 = 0.0;
                                _28714 = 0.0;
                                for (int _28713 = 0; _28713 < _13777; )
                                {
                                    float _13832 = (float(_28713) + 0.5) * _13821;
                                    float2 _13836 = _28717 * sqrt(_13832);
                                    float _13839 = 1.0 - (0.5 * _13832);
                                    _28717 = float2((_28717.x * (-0.7373688220977783203125)) - (_28717.y * 0.675490319728851318359375), (_28717.x * 0.675490319728851318359375) + (_28717.y * (-0.7373688220977783203125)));
                                    _28715 += _13839;
                                    _28714 += (_13839 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13734 + (_13836 * _13811), _13760.xy, _13760.zw), _13321).xy, _13321));
                                    _28713++;
                                    continue;
                                }
                                _28716 = _28714 / _28715;
                                break;
                            }
                            float _28712;
                            do
                            {
                                int _13925 = int(_387._m22.z);
                                if (_13925 <= 0)
                                {
                                    _28712 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13734, _13760.xy, _13760.zw), _13321).xy, _13321);
                                    break;
                                }
                                float2 _13948 = (_13734 / _387._m22.xy) + float2(0.5);
                                float2 _13949 = floor(_13948);
                                float2 _13954 = _13948 - _13949;
                                float2 _13957 = _13949 - float2(0.5);
                                bool _13961 = _13925 == 1;
                                if (_13961)
                                {
                                    float2 _13964 = _13954 * 2.0;
                                    _13909[0] = float2(3.0) - _13964;
                                    _13909[1] = float2(1.0) + _13964;
                                    _13910[0] = ((float2(2.0) - _13954) / _13909[0]) - float2(1.0);
                                    _13910[1] = (_13954 / _13909[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _13991 = _13954 * 3.0;
                                    _13909[0] = float2(4.0) - _13991;
                                    _13909[1] = float2(7.0);
                                    _13909[2] = float2(1.0) + _13991;
                                    _13910[0] = ((float2(3.0) - (_13954 * 2.0)) / _13909[0]) - float2(2.0);
                                    _13910[1] = (float2(3.0) + _13954) / _13909[1];
                                    _13910[2] = (_13954 / _13909[2]) + float2(2.0);
                                }
                                int _29096 = _13961 ? 2 : 3;
                                int _28702;
                                float _28705;
                                _28705 = 0.0;
                                _28702 = 0;
                                float _28711;
                                for (; _28702 < _29096; _28705 = _28711, _28702++)
                                {
                                    _28711 = _28705;
                                    for (int _28708 = 0; _28708 < _29096; )
                                    {
                                        _28711 += ((_13909[_28708].x * _13909[_28702].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13957 + float2(_13910[_28708].x, _13910[_28702].y)), _13760.xy, _13760.zw), _13321).xy, _13321));
                                        _28708++;
                                        continue;
                                    }
                                }
                                _28712 = _28705 * (_13961 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _28716 = _28712;
                            break;
                        } while(false);
                        _28734 = _28716;
                        break;
                    } while(false);
                    _28797 = _13066 * _28734;
                }
                else
                {
                    _28797 = _13066;
                }
                float _5651 = dot(_26388, _13035);
                _5680 = _28326 + (((_27188 * fast::max(_5651, 0.0)) * _28797) + (_28797 * ((powr(fast::max(dot(_26388, fast::normalize(_13035 + _5375)), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5651))));
            }
            _28324 = _28326;
        }
        else
        {
            _28324 = _28325;
        }
        _28323 = _28324;
    }
    else
    {
        float4 _27030;
        if (_5040)
        {
            float4 _27014;
            if (_26121.x > 0.0)
            {
                _27014 = _5467.sample(_3627, _26140, gradient2d(_26159.xy, _26159.zw)) * _26121.x;
            }
            else
            {
                _27014 = float4(0.0);
            }
            float4 _27028;
            if (_26121.y > 0.0)
            {
                _27028 = _27014 + (_5467.sample(_3627, _26184, gradient2d(_26204.xy, _26204.zw)) * _26121.y);
            }
            else
            {
                _27028 = _27014;
            }
            float4 _27029;
            if (_26121.z > 0.0)
            {
                _27029 = _27028 + (_5467.sample(_3627, _26231, gradient2d(_26253.xy, _26253.zw)) * _26121.z);
            }
            else
            {
                _27029 = _27028;
            }
            _27030 = _27029;
        }
        else
        {
            _27030 = _5467.sample(_3627, _5036);
        }
        float _5703 = fast::clamp(_3970._m4.x * _27030.z, 0.0, 1.0);
        float _5711 = fast::clamp(_3970._m4.y * _27030.y, 0.04500000178813934326171875, 1.0);
        float _27179;
        float _27197;
        if (_27047 > 0.0)
        {
            _27197 = mix(_5703, _27121.y, _27047);
            _27179 = mix(_5711, fast::max(_27121.x, 0.04500000178813934326171875), _27047);
        }
        else
        {
            _27197 = _5703;
            _27179 = _5711;
        }
        float _5730 = _27179 * _27179;
        float3 _5735 = _27188 * (1.0 - _27197);
        float3 _5741 = mix(float3(0.039999999105930328369140625), _27188, float3(_27197));
        bool _5745 = _26273 > 0.0;
        float3 _27224;
        if (_5745)
        {
            float3 _5750 = dfdx(in.m_4657);
            float3 _5752 = dfdy(in.m_4657);
            float3 _5753 = cross(_5750, _5752);
            float3 _27225;
            if (dot(_5753, _5753) > 9.9999996826552253889678874634872e-21)
            {
                _27225 = fast::normalize((fast::normalize(_5753) * ((dot(_5753, _5375) < 0.0) ? (-1.0) : 1.0)) + (_26388 - _5140));
            }
            else
            {
                _27225 = _26388;
            }
            _27224 = _27225;
        }
        else
        {
            _27224 = _26388;
        }
        float _5779 = fast::max(dot(_27224, _5375), 9.9999997473787516355514526367188e-05);
        float _5788 = dot(_27224, _5368);
        float _5789 = fast::clamp(_5788, 0.0, 1.0);
        float _5794 = fast::clamp(dot(_27224, _5380), 0.0, 1.0);
        float _5799 = fast::clamp(dot(_5375, _5380), 0.0, 1.0);
        float _27228;
        float _27229;
        if (_5745)
        {
            _27229 = fast::max(_5779, 0.5);
            _27228 = fast::max(_5799, 0.5);
        }
        else
        {
            _27229 = _5779;
            _27228 = _5799;
        }
        float3 _14154 = float3(1.0) - _5741;
        float3 _14157 = _5741 + (_14154 * powr(1.0 - _27228, 5.0));
        float _14164 = _5730 * _5730;
        float _14169 = _14164 - 1.0;
        float _14171 = ((_5794 * _5794) * _14169) + 1.0;
        float _14191 = 1.0 - _14164;
        float _14195 = sqrt(((_27229 * _27229) * _14191) + _14164);
        float3 _5845 = (((((float3(1.0) - _14157) * _5735) * fast::clamp(dot(_26388, _5368), 0.0, 1.0)) + (((_14157 * ((_14164 / ((3.1415927410125732421875 * _14171) * _14171)) * (0.5 / fast::max((_5789 * _14195) + (_27229 * sqrt(((_5789 * _5789) * _14191) + _14164)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5789)) * _5430) * _27240;
        float3 _27357;
        if (_5745)
        {
            _27357 = _5845 + (((((_5735 * _5430) * _27240) * _26273) * fast::clamp(-_5788, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_5375, _5368), 0.0, 1.0), 3.0))));
        }
        else
        {
            _27357 = _5845;
        }
        bool _5880 = _387._m29.x > 0.5;
        float3 _27279;
        float2 _27303;
        float3 _27315;
        if (_5880)
        {
            float4 _14228 = _3726.sample(_3728, (((float2(_27229, _27179) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _14287 = (_387._m29.z * _26388.x) - (_387._m29.w * _26388.z);
            float _14300 = (_387._m29.w * _26388.x) + (_387._m29.z * _26388.z);
            float _14318 = 1.09254801273345947265625 * _14287;
            spvUnsafeArray<float, 9> _24304 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26388.y, 0.48860299587249755859375 * _14300, 0.48860299587249755859375 * _14287, _14318 * _26388.y, (1.09254801273345947265625 * _26388.y) * _14300, 0.3153919875621795654296875 * (((3.0 * _14300) * _14300) - 1.0), _14318 * _14300, 0.546274006366729736328125 * ((_14287 * _14287) - (_26388.y * _26388.y)) });
            spvUnsafeArray<float, 9> _14232 = _24304;
            float3 _27261;
            _27261 = float3(0.0);
            for (int _27260 = 0; _27260 < 9; )
            {
                _27261 += (_3625.read(uint2((int2(496, 256) + int2(_27260, 0))), 0).xyz * _14232[_27260]);
                _27260++;
                continue;
            }
            float3 _5897 = reflect(-_5375, _27224);
            float _14413 = _5897.x;
            float _14418 = _5897.z;
            float2 _14450 = float2((precise::atan2((_387._m29.z * _14413) - (_387._m29.w * _14418), -((_387._m29.w * _14413) + (_387._m29.z * _14418))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5897.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _14382 = _27179 * 5.0;
            int _14385 = min(int(_14382), 4);
            float2 _14471 = (_14450 * float2(_3682[_14385].zw)) - float2(0.5);
            float2 _14473 = floor(_14471);
            float2 _14476 = _14471 - _14473;
            int _14479 = int(_14473.x);
            int _14482 = int(_14473.y);
            int _27264;
            if (_14479 < 0)
            {
                _27264 = _14479 + _3682[_14385].z;
            }
            else
            {
                _27264 = _14479;
            }
            int _27265;
            if (_27264 >= _3682[_14385].z)
            {
                _27265 = _27264 - _3682[_14385].z;
            }
            else
            {
                _27265 = _27264;
            }
            int _14502 = _27265 + 1;
            int _29097 = (_14502 == _3682[_14385].z) ? 0 : _14502;
            int _14517 = min((_14482 + 1), (_3682[_14385].w - 1));
            int _14519 = max(_14482, 0);
            float3 _14572 = float3(_14476.x);
            int _14392 = _14385 + 1;
            float2 _14604 = (_14450 * float2(_3682[_14392].zw)) - float2(0.5);
            float2 _14606 = floor(_14604);
            float2 _14609 = _14604 - _14606;
            int _14612 = int(_14606.x);
            int _14615 = int(_14606.y);
            int _27271;
            if (_14612 < 0)
            {
                _27271 = _14612 + _3682[_14392].z;
            }
            else
            {
                _27271 = _14612;
            }
            int _27272;
            if (_27271 >= _3682[_14392].z)
            {
                _27272 = _27271 - _3682[_14392].z;
            }
            else
            {
                _27272 = _27271;
            }
            int _14635 = _27272 + 1;
            int _29098 = (_14635 == _3682[_14392].z) ? 0 : _14635;
            int _14650 = min((_14615 + 1), (_3682[_14392].w - 1));
            int _14652 = max(_14615, 0);
            float3 _14705 = float3(_14609.x);
            float3 _14407 = mix(mix(mix(_3625.read(uint2((_3682[_14385].xy + int2(_27265, _14519))), 0).xyz, _3625.read(uint2((_3682[_14385].xy + int2(_29097, _14519))), 0).xyz, _14572), mix(_3625.read(uint2((_3682[_14385].xy + int2(_27265, _14517))), 0).xyz, _3625.read(uint2((_3682[_14385].xy + int2(_29097, _14517))), 0).xyz, _14572), float3(_14476.y)), mix(mix(_3625.read(uint2((_3682[_14392].xy + int2(_27272, _14652))), 0).xyz, _3625.read(uint2((_3682[_14392].xy + int2(_29098, _14652))), 0).xyz, _14705), mix(_3625.read(uint2((_3682[_14392].xy + int2(_27272, _14650))), 0).xyz, _3625.read(uint2((_3682[_14392].xy + int2(_29098, _14650))), 0).xyz, _14705), float3(_14609.y)), float3(_14382 - float(_14385))) * _387._m29.y;
            _27315 = fast::max(_27261, float3(0.0)) * _387._m29.y;
            _27303 = _14228.xy;
            _27279 = _14407;
        }
        else
        {
            float4 _14723 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _27179) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _14725 = _14723.x;
            float3 _14760 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26388.y * 0.5) + 0.5)) * _387._m8.w;
            _27315 = _14760;
            _27303 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_14725 * _14725, exp2((-9.27999973297119140625) * _27229)) * _14725) + _14723.y)) + _14723.zw;
            _27279 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5375, _27224).y * 0.5) + 0.5)) * _387._m8.w, _14760, float3(_27179));
        }
        bool _5929;
        if (_5434)
        {
            _5929 = _387._m33.z > 0.5;
        }
        else
        {
            _5929 = _5434;
        }
        float3 _27324;
        if (_5929)
        {
            float3 _27300;
            do
            {
                float _14839 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5386, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27179));
                if (_14839 <= 0.0)
                {
                    _27300 = _27279;
                    break;
                }
                float4 _14864 = _387._m30 * float4(in.m_4657 + ((_26388 - (_387._m31.xyz * dot(_26388, _387._m31.xyz))) * _387._m32.w), 1.0);
                float2 _14877 = ((float2(_14864.x, -_14864.y) / float2(_14864.w)) * 0.5) + float2(0.5);
                float _14881 = _387._m32.z * _27179;
                float3 _27298;
                float _27299;
                _27299 = 0.0;
                _27298 = float3(0.0);
                for (int _27297 = 0; _27297 < 12; )
                {
                    float _14888 = float(_27297);
                    float _14896 = _14888 * 2.3999631404876708984375;
                    float2 _14908 = _14877 + (float2(cos(_14896) * _387._m33.y, sin(_14896)) * (sqrt((_14888 + 0.5) * 0.083333335816860198974609375) * _14881));
                    float2 _14913 = fast::min(_14908, float2(1.0) - _14908);
                    float _14919 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_14913.x, _14913.y));
                    float4 _14927 = _4969.sample(_3627, fast::clamp(_14908, float2(0.0), float2(1.0)), level(0.0));
                    float3 _14929 = _14927.xyz;
                    _27299 += (_14927.w * _14919);
                    _27298 += ((_14929 / (float3(1.0) - fast::min(_14929, float3(0.99500000476837158203125)))) * _14919);
                    _27297++;
                    continue;
                }
                _27300 = mix(_27279, (_27298 * float3(0.083333335816860198974609375)) + (_27279 * (1.0 - (_27299 * 0.083333335816860198974609375))), float3(_14839));
                break;
            } while(false);
            _27324 = _27300;
        }
        else
        {
            _27324 = _27279;
        }
        float3 _5949 = (_5741 * _27303.x) + float3(_27303.y);
        float3 _5954 = (float3(1.0) - _5949) * _5735;
        float3 _5965 = _27357 + (((_5954 * _27315) + (_5949 * _27324)) * _27343);
        float3 _27799;
        float3 _27852;
        float3 _27907;
        if ((_387._m34.x + _387._m34.y) > 0.5)
        {
            float3 _27365;
            if (_387._m34.y > 0.5)
            {
                int _15085 = int(_387._m34.y);
                int _15088 = int(_387._m34.x);
                float3 _27364;
                _27364 = _27315;
                float3 _28860;
                for (int _27363 = 0; _27363 < _15085; _27364 = _28860, _27363++)
                {
                    int _15100 = 8 * (_15088 + _27363);
                    float4 _15309 = as_type<float4>(_2380._m0[_15100 + 3]);
                    float4 _15353 = as_type<float4>(_2380._m0[_15100]);
                    float4 _15359 = as_type<float4>(_2380._m0[_15100 + 1]);
                    float4 _15365 = as_type<float4>(_2380._m0[_15100 + 2]);
                    float3 _15327 = _15353.xyz;
                    float _15331 = _15353.w;
                    float3 _15334 = _15359.xyz;
                    float _15338 = _15359.w;
                    float3 _15341 = _15365.xyz;
                    float _15345 = _15365.w;
                    float3 _15347 = float3(dot(_15327, in.m_4657) + _15331, dot(_15334, in.m_4657) + _15338, dot(_15341, in.m_4657) + _15345);
                    float3 _15109 = _15309.xyz;
                    float _15111 = _15309.w;
                    float _28146;
                    do
                    {
                        float3 _15377 = _15109 - abs(_15347);
                        float _15385 = fast::min(_15377.x, fast::min(_15377.y, _15377.z));
                        if (_15385 <= 0.0)
                        {
                            _28146 = 0.0;
                            break;
                        }
                        if (_15111 <= 0.0)
                        {
                            _28146 = 1.0;
                            break;
                        }
                        float _15397 = fast::min(_15385 / _15111, 1.0);
                        _28146 = (_15397 * _15397) * (3.0 - (2.0 * _15397));
                        break;
                    } while(false);
                    if (_28146 <= 0.0)
                    {
                        _28860 = _27364;
                        continue;
                    }
                    float3 _15120 = as_type<float4>(_2380._m0[_15100 + 4]).xyz;
                    float4 _15418 = as_type<float4>(_2380._m0[_15100 + 5]);
                    int _15424 = int(((device uint*)&_2380._m0[_15100 + 6])[0u]);
                    float _15434 = dot(_15327, _26388);
                    float _15440 = dot(_15334, _26388);
                    float _15446 = dot(_15341, _26388);
                    float3 _15447 = float3(_15434, _15440, _15446);
                    float3 _15140 = (in.m_4657 + (_26388 * _15418.x)) + (_5375 * _15418.y);
                    float3 _15159 = fast::clamp((((float3(dot(_15327, _15140) + _15331, dot(_15334, _15140) + _15338, dot(_15341, _15140) + _15345) + _15109) / fast::max(_15109 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _15120) - float3(0.5), float3(0.0), _15120 - float3(1.0));
                    int3 _15161 = int3(_15120);
                    int3 _15168 = min(int3(_15159), max((_15161 - int3(2)), int3(0)));
                    float3 _15172 = _15159 - float3(_15168);
                    float _15527 = 0.48860299587249755859375 * _15440;
                    float _15530 = 0.48860299587249755859375 * _15446;
                    float _15533 = 0.48860299587249755859375 * _15434;
                    float _15538 = 1.09254801273345947265625 * _15434;
                    float _15541 = _15538 * _15440;
                    float _15547 = (1.09254801273345947265625 * _15440) * _15446;
                    float _15555 = 0.3153919875621795654296875 * (((3.0 * _15446) * _15446) - 1.0);
                    float _15561 = _15538 * _15446;
                    float _15575 = 0.546274006366729736328125 * ((_15434 * _15434) - (_15440 * _15440));
                    int3 _15594 = _15161 - int3(1);
                    int3 _15595 = min(_15168, _15594);
                    int _15600 = _15161.x;
                    int _15604 = _15161.y;
                    int _15612 = _15424 + ((_15595.x + (_15600 * (_15595.y + (_15604 * _15595.z)))) * 4);
                    float3 _15615 = float3(1.0) - _15172;
                    float3 _15633 = (((((float3(_15595) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _15643 = dot(_15633 * rsqrt(fast::max(dot(_15633, _15633), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    float _15646 = _15615.x;
                    float _15648 = _15615.y;
                    float _15649 = _15646 * _15648;
                    float _15651 = _15615.z;
                    int _15675 = _15612 + 3;
                    float _15661 = ((_15649 * _15651) * ((0.25 * (_15643 * _15643)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15675])[1u])).y > 0.5);
                    int _15705 = _15612 + 1;
                    int _15709 = _15612 + 2;
                    float2 _15721 = float2(as_type<half2>(_2380._m0[_15612].y));
                    float2 _15730 = float2(as_type<half2>(_2380._m0[_15705].x));
                    float2 _15739 = float2(as_type<half2>(_2380._m0[_15705].w));
                    float2 _15748 = float2(as_type<half2>(_2380._m0[_15709].z));
                    float3 _15836 = (((((((float3(float2(as_type<half2>(_2380._m0[_15612].x)), _15721.x) * 0.2820949852466583251953125) + (float3(_15721.y, float2(as_type<half2>(_2380._m0[_15612].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_15612].w)), _15730.x) * _15530)) + (float3(_15730.y, float2(as_type<half2>(_2380._m0[_15705].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_15705].z)), _15739.x) * _15541)) + (float3(_15739.y, float2(as_type<half2>(_2380._m0[_15709].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_15709].y)), _15748.x) * _15555)) + (float3(_15748.y, float2(as_type<half2>(_2380._m0[_15709].w))) * _15561);
                    int3 _15864 = min((_15168 + int3(1, 0, 0)), _15594);
                    int _15881 = _15424 + ((_15864.x + (_15600 * (_15864.y + (_15604 * _15864.z)))) * 4);
                    float3 _15902 = (((((float3(_15864) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _15912 = dot(_15902 * rsqrt(fast::max(dot(_15902, _15902), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    float _15918 = _15172.x * _15648;
                    int _15944 = _15881 + 3;
                    float _15930 = ((_15918 * _15651) * ((0.25 * (_15912 * _15912)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15944])[1u])).y > 0.5);
                    int _15974 = _15881 + 1;
                    int _15978 = _15881 + 2;
                    float2 _15990 = float2(as_type<half2>(_2380._m0[_15881].y));
                    float2 _15999 = float2(as_type<half2>(_2380._m0[_15974].x));
                    float2 _16008 = float2(as_type<half2>(_2380._m0[_15974].w));
                    float2 _16017 = float2(as_type<half2>(_2380._m0[_15978].z));
                    float3 _16105 = (((((((float3(float2(as_type<half2>(_2380._m0[_15881].x)), _15990.x) * 0.2820949852466583251953125) + (float3(_15990.y, float2(as_type<half2>(_2380._m0[_15881].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_15881].w)), _15999.x) * _15530)) + (float3(_15999.y, float2(as_type<half2>(_2380._m0[_15974].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_15974].z)), _16008.x) * _15541)) + (float3(_16008.y, float2(as_type<half2>(_2380._m0[_15978].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_15978].y)), _16017.x) * _15555)) + (float3(_16017.y, float2(as_type<half2>(_2380._m0[_15978].w))) * _15561);
                    int3 _16133 = min((_15168 + int3(0, 1, 0)), _15594);
                    int _16150 = _15424 + ((_16133.x + (_15600 * (_16133.y + (_15604 * _16133.z)))) * 4);
                    float3 _16171 = (((((float3(_16133) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _16181 = dot(_16171 * rsqrt(fast::max(dot(_16171, _16171), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    float _16187 = _15646 * _15172.y;
                    int _16213 = _16150 + 3;
                    float _16199 = ((_16187 * _15651) * ((0.25 * (_16181 * _16181)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16213])[1u])).y > 0.5);
                    int _16243 = _16150 + 1;
                    int _16247 = _16150 + 2;
                    float2 _16259 = float2(as_type<half2>(_2380._m0[_16150].y));
                    float2 _16268 = float2(as_type<half2>(_2380._m0[_16243].x));
                    float2 _16277 = float2(as_type<half2>(_2380._m0[_16243].w));
                    float2 _16286 = float2(as_type<half2>(_2380._m0[_16247].z));
                    float3 _16374 = (((((((float3(float2(as_type<half2>(_2380._m0[_16150].x)), _16259.x) * 0.2820949852466583251953125) + (float3(_16259.y, float2(as_type<half2>(_2380._m0[_16150].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_16150].w)), _16268.x) * _15530)) + (float3(_16268.y, float2(as_type<half2>(_2380._m0[_16243].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16243].z)), _16277.x) * _15541)) + (float3(_16277.y, float2(as_type<half2>(_2380._m0[_16247].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_16247].y)), _16286.x) * _15555)) + (float3(_16286.y, float2(as_type<half2>(_2380._m0[_16247].w))) * _15561);
                    int3 _16402 = min((_15168 + int3(1, 1, 0)), _15594);
                    int _16419 = _15424 + ((_16402.x + (_15600 * (_16402.y + (_15604 * _16402.z)))) * 4);
                    float3 _16440 = (((((float3(_16402) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _16450 = dot(_16440 * rsqrt(fast::max(dot(_16440, _16440), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    float _16456 = _15172.x * _15172.y;
                    int _16482 = _16419 + 3;
                    float _16468 = ((_16456 * _15651) * ((0.25 * (_16450 * _16450)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16482])[1u])).y > 0.5);
                    int _16512 = _16419 + 1;
                    int _16516 = _16419 + 2;
                    float2 _16528 = float2(as_type<half2>(_2380._m0[_16419].y));
                    float2 _16537 = float2(as_type<half2>(_2380._m0[_16512].x));
                    float2 _16546 = float2(as_type<half2>(_2380._m0[_16512].w));
                    float2 _16555 = float2(as_type<half2>(_2380._m0[_16516].z));
                    float3 _16643 = (((((((float3(float2(as_type<half2>(_2380._m0[_16419].x)), _16528.x) * 0.2820949852466583251953125) + (float3(_16528.y, float2(as_type<half2>(_2380._m0[_16419].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_16419].w)), _16537.x) * _15530)) + (float3(_16537.y, float2(as_type<half2>(_2380._m0[_16512].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16512].z)), _16546.x) * _15541)) + (float3(_16546.y, float2(as_type<half2>(_2380._m0[_16516].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_16516].y)), _16555.x) * _15555)) + (float3(_16555.y, float2(as_type<half2>(_2380._m0[_16516].w))) * _15561);
                    int3 _16671 = min((_15168 + int3(0, 0, 1)), _15594);
                    int _16688 = _15424 + ((_16671.x + (_15600 * (_16671.y + (_15604 * _16671.z)))) * 4);
                    float3 _16709 = (((((float3(_16671) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _16719 = dot(_16709 * rsqrt(fast::max(dot(_16709, _16709), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    int _16751 = _16688 + 3;
                    float _16737 = ((_15649 * _15172.z) * ((0.25 * (_16719 * _16719)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16751])[1u])).y > 0.5);
                    int _16781 = _16688 + 1;
                    int _16785 = _16688 + 2;
                    float2 _16797 = float2(as_type<half2>(_2380._m0[_16688].y));
                    float2 _16806 = float2(as_type<half2>(_2380._m0[_16781].x));
                    float2 _16815 = float2(as_type<half2>(_2380._m0[_16781].w));
                    float2 _16824 = float2(as_type<half2>(_2380._m0[_16785].z));
                    float3 _16912 = (((((((float3(float2(as_type<half2>(_2380._m0[_16688].x)), _16797.x) * 0.2820949852466583251953125) + (float3(_16797.y, float2(as_type<half2>(_2380._m0[_16688].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_16688].w)), _16806.x) * _15530)) + (float3(_16806.y, float2(as_type<half2>(_2380._m0[_16781].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_16781].z)), _16815.x) * _15541)) + (float3(_16815.y, float2(as_type<half2>(_2380._m0[_16785].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_16785].y)), _16824.x) * _15555)) + (float3(_16824.y, float2(as_type<half2>(_2380._m0[_16785].w))) * _15561);
                    float4 _15239 = (((float4((_15836 + (float3(float2(as_type<half2>(_2380._m0[_15675].x)), float2(as_type<half2>(_2380._m0[_15675].y)).x) * _15575)) * _15661, _15661) + float4((_16105 + (float3(float2(as_type<half2>(_2380._m0[_15944].x)), float2(as_type<half2>(_2380._m0[_15944].y)).x) * _15575)) * _15930, _15930)) + float4((_16374 + (float3(float2(as_type<half2>(_2380._m0[_16213].x)), float2(as_type<half2>(_2380._m0[_16213].y)).x) * _15575)) * _16199, _16199)) + float4((_16643 + (float3(float2(as_type<half2>(_2380._m0[_16482].x)), float2(as_type<half2>(_2380._m0[_16482].y)).x) * _15575)) * _16468, _16468)) + float4((_16912 + (float3(float2(as_type<half2>(_2380._m0[_16751].x)), float2(as_type<half2>(_2380._m0[_16751].y)).x) * _15575)) * _16737, _16737);
                    int3 _16940 = min((_15168 + int3(1, 0, 1)), _15594);
                    int _16957 = _15424 + ((_16940.x + (_15600 * (_16940.y + (_15604 * _16940.z)))) * 4);
                    float3 _16978 = (((((float3(_16940) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _16988 = dot(_16978 * rsqrt(fast::max(dot(_16978, _16978), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    int _17020 = _16957 + 3;
                    float _17006 = ((_15918 * _15172.z) * ((0.25 * (_16988 * _16988)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17020])[1u])).y > 0.5);
                    int _17050 = _16957 + 1;
                    int _17054 = _16957 + 2;
                    float2 _17066 = float2(as_type<half2>(_2380._m0[_16957].y));
                    float2 _17075 = float2(as_type<half2>(_2380._m0[_17050].x));
                    float2 _17084 = float2(as_type<half2>(_2380._m0[_17050].w));
                    float2 _17093 = float2(as_type<half2>(_2380._m0[_17054].z));
                    float3 _17181 = (((((((float3(float2(as_type<half2>(_2380._m0[_16957].x)), _17066.x) * 0.2820949852466583251953125) + (float3(_17066.y, float2(as_type<half2>(_2380._m0[_16957].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_16957].w)), _17075.x) * _15530)) + (float3(_17075.y, float2(as_type<half2>(_2380._m0[_17050].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_17050].z)), _17084.x) * _15541)) + (float3(_17084.y, float2(as_type<half2>(_2380._m0[_17054].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_17054].y)), _17093.x) * _15555)) + (float3(_17093.y, float2(as_type<half2>(_2380._m0[_17054].w))) * _15561);
                    int3 _17209 = min((_15168 + int3(0, 1, 1)), _15594);
                    int _17226 = _15424 + ((_17209.x + (_15600 * (_17209.y + (_15604 * _17209.z)))) * 4);
                    float3 _17247 = (((((float3(_17209) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _17257 = dot(_17247 * rsqrt(fast::max(dot(_17247, _17247), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    int _17289 = _17226 + 3;
                    float _17275 = ((_16187 * _15172.z) * ((0.25 * (_17257 * _17257)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17289])[1u])).y > 0.5);
                    int _17319 = _17226 + 1;
                    int _17323 = _17226 + 2;
                    float2 _17335 = float2(as_type<half2>(_2380._m0[_17226].y));
                    float2 _17344 = float2(as_type<half2>(_2380._m0[_17319].x));
                    float2 _17353 = float2(as_type<half2>(_2380._m0[_17319].w));
                    float2 _17362 = float2(as_type<half2>(_2380._m0[_17323].z));
                    float3 _17450 = (((((((float3(float2(as_type<half2>(_2380._m0[_17226].x)), _17335.x) * 0.2820949852466583251953125) + (float3(_17335.y, float2(as_type<half2>(_2380._m0[_17226].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_17226].w)), _17344.x) * _15530)) + (float3(_17344.y, float2(as_type<half2>(_2380._m0[_17319].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_17319].z)), _17353.x) * _15541)) + (float3(_17353.y, float2(as_type<half2>(_2380._m0[_17323].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_17323].y)), _17362.x) * _15555)) + (float3(_17362.y, float2(as_type<half2>(_2380._m0[_17323].w))) * _15561);
                    int3 _17478 = min((_15168 + int3(1)), _15594);
                    int _17495 = _15424 + ((_17478.x + (_15600 * (_17478.y + (_15604 * _17478.z)))) * 4);
                    float3 _17516 = (((((float3(_17478) + float3(0.5)) / _15120) * _15109) * 2.0) - _15109) - _15347;
                    float _17526 = dot(_17516 * rsqrt(fast::max(dot(_17516, _17516), 1.0000000133514319600180897396058e-10)), _15447) + 1.0;
                    int _17558 = _17495 + 3;
                    float _17544 = ((_16456 * _15172.z) * ((0.25 * (_17526 * _17526)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17558])[1u])).y > 0.5);
                    int _17588 = _17495 + 1;
                    int _17592 = _17495 + 2;
                    float2 _17604 = float2(as_type<half2>(_2380._m0[_17495].y));
                    float2 _17613 = float2(as_type<half2>(_2380._m0[_17588].x));
                    float2 _17622 = float2(as_type<half2>(_2380._m0[_17588].w));
                    float2 _17631 = float2(as_type<half2>(_2380._m0[_17592].z));
                    float3 _17719 = (((((((float3(float2(as_type<half2>(_2380._m0[_17495].x)), _17604.x) * 0.2820949852466583251953125) + (float3(_17604.y, float2(as_type<half2>(_2380._m0[_17495].z))) * _15527)) + (float3(float2(as_type<half2>(_2380._m0[_17495].w)), _17613.x) * _15530)) + (float3(_17613.y, float2(as_type<half2>(_2380._m0[_17588].y))) * _15533)) + (float3(float2(as_type<half2>(_2380._m0[_17588].z)), _17622.x) * _15541)) + (float3(_17622.y, float2(as_type<half2>(_2380._m0[_17592].x))) * _15547)) + (float3(float2(as_type<half2>(_2380._m0[_17592].y)), _17631.x) * _15555)) + (float3(_17631.y, float2(as_type<half2>(_2380._m0[_17592].w))) * _15561);
                    float4 _15278 = ((_15239 + float4((_17181 + (float3(float2(as_type<half2>(_2380._m0[_17020].x)), float2(as_type<half2>(_2380._m0[_17020].y)).x) * _15575)) * _17006, _17006)) + float4((_17450 + (float3(float2(as_type<half2>(_2380._m0[_17289].x)), float2(as_type<half2>(_2380._m0[_17289].y)).x) * _15575)) * _17275, _17275)) + float4((_17719 + (float3(float2(as_type<half2>(_2380._m0[_17558].x)), float2(as_type<half2>(_2380._m0[_17558].y)).x) * _15575)) * _17544, _17544);
                    float _15282 = _15278.w;
                    float3 _28861;
                    if (_15282 > 9.9999997473787516355514526367188e-06)
                    {
                        _28861 = mix(_27364, (fast::max(_15278.xyz, float3(0.0)) / float3(_15282)) * _15418.z, float3(_28146));
                    }
                    else
                    {
                        _28861 = _27364;
                    }
                    _28860 = _28861;
                }
                _27365 = _27364;
            }
            else
            {
                _27365 = _27315;
            }
            float3 _27593;
            if (_387._m34.x > 0.5)
            {
                float3 _27402;
                if (_5880)
                {
                    float3 _6014 = reflect(-_5375, _27224);
                    float _17784 = _6014.x;
                    float _17789 = _6014.z;
                    float2 _17821 = float2((precise::atan2((_387._m29.z * _17784) - (_387._m29.w * _17789), -((_387._m29.w * _17784) + (_387._m29.z * _17789))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_6014.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17753 = _27179 * 5.0;
                    int _17756 = min(int(_17753), 4);
                    float2 _17842 = (_17821 * float2(_3682[_17756].zw)) - float2(0.5);
                    float2 _17844 = floor(_17842);
                    float2 _17847 = _17842 - _17844;
                    int _17850 = int(_17844.x);
                    int _17853 = int(_17844.y);
                    int _27388;
                    if (_17850 < 0)
                    {
                        _27388 = _17850 + _3682[_17756].z;
                    }
                    else
                    {
                        _27388 = _17850;
                    }
                    int _27389;
                    if (_27388 >= _3682[_17756].z)
                    {
                        _27389 = _27388 - _3682[_17756].z;
                    }
                    else
                    {
                        _27389 = _27388;
                    }
                    int _17873 = _27389 + 1;
                    int _29099 = (_17873 == _3682[_17756].z) ? 0 : _17873;
                    int _17888 = min((_17853 + 1), (_3682[_17756].w - 1));
                    int _17890 = max(_17853, 0);
                    float3 _17943 = float3(_17847.x);
                    int _17763 = _17756 + 1;
                    float2 _17975 = (_17821 * float2(_3682[_17763].zw)) - float2(0.5);
                    float2 _17977 = floor(_17975);
                    float2 _17980 = _17975 - _17977;
                    int _17983 = int(_17977.x);
                    int _17986 = int(_17977.y);
                    int _27395;
                    if (_17983 < 0)
                    {
                        _27395 = _17983 + _3682[_17763].z;
                    }
                    else
                    {
                        _27395 = _17983;
                    }
                    int _27396;
                    if (_27395 >= _3682[_17763].z)
                    {
                        _27396 = _27395 - _3682[_17763].z;
                    }
                    else
                    {
                        _27396 = _27395;
                    }
                    int _18006 = _27396 + 1;
                    int _29100 = (_18006 == _3682[_17763].z) ? 0 : _18006;
                    int _18021 = min((_17986 + 1), (_3682[_17763].w - 1));
                    int _18023 = max(_17986, 0);
                    float3 _18076 = float3(_17980.x);
                    float3 _17778 = mix(mix(mix(_3625.read(uint2((_3682[_17756].xy + int2(_27389, _17890))), 0).xyz, _3625.read(uint2((_3682[_17756].xy + int2(_29099, _17890))), 0).xyz, _17943), mix(_3625.read(uint2((_3682[_17756].xy + int2(_27389, _17888))), 0).xyz, _3625.read(uint2((_3682[_17756].xy + int2(_29099, _17888))), 0).xyz, _17943), float3(_17847.y)), mix(mix(_3625.read(uint2((_3682[_17763].xy + int2(_27396, _18023))), 0).xyz, _3625.read(uint2((_3682[_17763].xy + int2(_29100, _18023))), 0).xyz, _18076), mix(_3625.read(uint2((_3682[_17763].xy + int2(_27396, _18021))), 0).xyz, _3625.read(uint2((_3682[_17763].xy + int2(_29100, _18021))), 0).xyz, _18076), float3(_17980.y)), float3(_17753 - float(_17756))) * _387._m29.y;
                    _27402 = _17778;
                }
                else
                {
                    _27402 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5375, _27224).y * 0.5) + 0.5)) * _387._m8.w, _27315, float3(_27179));
                }
                float3 _6034 = reflect(-_5375, _27224);
                int _18142 = int(_387._m34.x);
                float _27418;
                float3 _27484;
                _27484 = float3(0.0);
                _27418 = 0.0;
                float _28874;
                float3 _28875;
                for (int _27417 = 0; _27417 < _18142; _27484 = _28875, _27418 = _28874, _27417++)
                {
                    if (_27418 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _18154 = _27417 * 8;
                    float4 _18269 = as_type<float4>(_2380._m0[_18154]);
                    float4 _18275 = as_type<float4>(_2380._m0[_18154 + 1]);
                    float4 _18281 = as_type<float4>(_2380._m0[_18154 + 2]);
                    float3 _18243 = _18269.xyz;
                    float3 _18250 = _18275.xyz;
                    float3 _18257 = _18281.xyz;
                    float3 _18263 = float3(dot(_18243, in.m_4657) + _18269.w, dot(_18250, in.m_4657) + _18275.w, dot(_18257, in.m_4657) + _18281.w);
                    float4 _18287 = as_type<float4>(_2380._m0[_18154 + 3]);
                    float _18165 = _18287.w;
                    float _27419;
                    do
                    {
                        float3 _18299 = _18287.xyz - abs(_18263);
                        float _18307 = fast::min(_18299.x, fast::min(_18299.y, _18299.z));
                        if (_18307 <= 0.0)
                        {
                            _27419 = 0.0;
                            break;
                        }
                        if (_18165 <= 0.0)
                        {
                            _27419 = 1.0;
                            break;
                        }
                        float _18319 = fast::min(_18307 / _18165, 1.0);
                        _27419 = (_18319 * _18319) * (3.0 - (2.0 * _18319));
                        break;
                    } while(false);
                    if (_27419 <= 0.0)
                    {
                        _28875 = _27484;
                        _28874 = _27418;
                        continue;
                    }
                    float4 _18334 = as_type<float4>(_2380._m0[_18154 + 4]);
                    float4 _18340 = as_type<float4>(_2380._m0[_18154 + 5]);
                    float3 _18363 = float3(dot(_18243, _6034), dot(_18250, _6034), dot(_18257, _6034));
                    float3 _27421;
                    if (_18334.w > 0.5)
                    {
                        float3 _18187 = _18334.xyz;
                        float3 _18393 = -_18187;
                        float3 _18395 = fast::clamp(_18263, _18393, _18187);
                        float3 _18405 = step(float3(9.9999999747524270787835121154785e-07), abs(_18363));
                        float3 _18415 = mix(float3(1000000015047466219876688855040.0), (mix(_18393, _18187, step(float3(0.0), _18363)) - _18395) / mix(float3(9.9999999747524270787835121154785e-07), _18363, _18405), _18405);
                        float3 _18431 = (_18395 + (_18363 * fast::max(fast::min(_18415.x, fast::min(_18415.y, _18415.z)), 0.0))) - _18340.xyz;
                        float3 _27420;
                        if (dot(_18431, _18431) > 9.9999999600419720025001879548654e-13)
                        {
                            _27420 = fast::normalize(_18431);
                        }
                        else
                        {
                            _27420 = _18363;
                        }
                        _27421 = _27420;
                    }
                    else
                    {
                        _27421 = _18363;
                    }
                    int _18448 = int(((device uint*)&_2380._m0[_18154 + 6])[0u]);
                    float2 _18498 = float2((precise::atan2(_27421.x, -_27421.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_27421.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _18464 = _27179 * 5.0;
                    int _18467 = min(int(_18464), 4);
                    int _18538 = _18448 + _2451[_18467].x;
                    float2 _18545 = (_18498 * float2(_2451[_18467].yz)) - float2(0.5);
                    float2 _18547 = floor(_18545);
                    float2 _18550 = _18545 - _18547;
                    int _18553 = int(_18547.x);
                    int _18556 = int(_18547.y);
                    int _27422;
                    if (_18553 < 0)
                    {
                        _27422 = _18553 + _2451[_18467].y;
                    }
                    else
                    {
                        _27422 = _18553;
                    }
                    int _27423;
                    if (_27422 >= _2451[_18467].y)
                    {
                        _27423 = _27422 - _2451[_18467].y;
                    }
                    else
                    {
                        _27423 = _27422;
                    }
                    int _18576 = _27423 + 1;
                    int _29101 = (_18576 == _2451[_18467].y) ? 0 : _18576;
                    int _18644 = _18538 + (max(_18556, 0) * _2451[_18467].y);
                    int _18646 = _18644 + _27423;
                    int _18648 = _18646 >> 1;
                    uint2 _27429;
                    if ((_18646 & 1) == 0)
                    {
                        _27429 = _2380._m0[_18648].xy;
                    }
                    else
                    {
                        _27429 = _2380._m0[_18648].zw;
                    }
                    int _18684 = _18644 + _29101;
                    int _18686 = _18684 >> 1;
                    uint2 _27431;
                    if ((_18684 & 1) == 0)
                    {
                        _27431 = _2380._m0[_18686].xy;
                    }
                    else
                    {
                        _27431 = _2380._m0[_18686].zw;
                    }
                    int _18720 = _18538 + (min((_18556 + 1), (_2451[_18467].z - 1)) * _2451[_18467].y);
                    int _18722 = _18720 + _27423;
                    int _18724 = _18722 >> 1;
                    uint2 _27434;
                    if ((_18722 & 1) == 0)
                    {
                        _27434 = _2380._m0[_18724].xy;
                    }
                    else
                    {
                        _27434 = _2380._m0[_18724].zw;
                    }
                    int _18760 = _18720 + _29101;
                    int _18762 = _18760 >> 1;
                    uint2 _27435;
                    if ((_18760 & 1) == 0)
                    {
                        _27435 = _2380._m0[_18762].xy;
                    }
                    else
                    {
                        _27435 = _2380._m0[_18762].zw;
                    }
                    float3 _18622 = float3(_18550.x);
                    int _18473 = _18467 + 1;
                    int _18825 = _18448 + _2451[_18473].x;
                    float2 _18832 = (_18498 * float2(_2451[_18473].yz)) - float2(0.5);
                    float2 _18834 = floor(_18832);
                    float2 _18837 = _18832 - _18834;
                    int _18840 = int(_18834.x);
                    int _18843 = int(_18834.y);
                    int _27436;
                    if (_18840 < 0)
                    {
                        _27436 = _18840 + _2451[_18473].y;
                    }
                    else
                    {
                        _27436 = _18840;
                    }
                    int _27437;
                    if (_27436 >= _2451[_18473].y)
                    {
                        _27437 = _27436 - _2451[_18473].y;
                    }
                    else
                    {
                        _27437 = _27436;
                    }
                    int _18863 = _27437 + 1;
                    int _29102 = (_18863 == _2451[_18473].y) ? 0 : _18863;
                    int _18931 = _18825 + (max(_18843, 0) * _2451[_18473].y);
                    int _18933 = _18931 + _27437;
                    int _18935 = _18933 >> 1;
                    uint2 _27443;
                    if ((_18933 & 1) == 0)
                    {
                        _27443 = _2380._m0[_18935].xy;
                    }
                    else
                    {
                        _27443 = _2380._m0[_18935].zw;
                    }
                    int _18971 = _18931 + _29102;
                    int _18973 = _18971 >> 1;
                    uint2 _27445;
                    if ((_18971 & 1) == 0)
                    {
                        _27445 = _2380._m0[_18973].xy;
                    }
                    else
                    {
                        _27445 = _2380._m0[_18973].zw;
                    }
                    int _19007 = _18825 + (min((_18843 + 1), (_2451[_18473].z - 1)) * _2451[_18473].y);
                    int _19009 = _19007 + _27437;
                    int _19011 = _19009 >> 1;
                    uint2 _27448;
                    if ((_19009 & 1) == 0)
                    {
                        _27448 = _2380._m0[_19011].xy;
                    }
                    else
                    {
                        _27448 = _2380._m0[_19011].zw;
                    }
                    int _19047 = _19007 + _29102;
                    int _19049 = _19047 >> 1;
                    uint2 _27449;
                    if ((_19047 & 1) == 0)
                    {
                        _27449 = _2380._m0[_19049].xy;
                    }
                    else
                    {
                        _27449 = _2380._m0[_19049].zw;
                    }
                    float3 _18909 = float3(_18837.x);
                    float3 _18203 = mix(mix(mix(float3(float2(as_type<half2>(_27429.x)), float2(as_type<half2>(_27429.y)).x), float3(float2(as_type<half2>(_27431.x)), float2(as_type<half2>(_27431.y)).x), _18622), mix(float3(float2(as_type<half2>(_27434.x)), float2(as_type<half2>(_27434.y)).x), float3(float2(as_type<half2>(_27435.x)), float2(as_type<half2>(_27435.y)).x), _18622), float3(_18550.y)), mix(mix(float3(float2(as_type<half2>(_27443.x)), float2(as_type<half2>(_27443.y)).x), float3(float2(as_type<half2>(_27445.x)), float2(as_type<half2>(_27445.y)).x), _18909), mix(float3(float2(as_type<half2>(_27448.x)), float2(as_type<half2>(_27448.y)).x), float3(float2(as_type<half2>(_27449.x)), float2(as_type<half2>(_27449.y)).x), _18909), float3(_18837.y)), float3(_18464 - float(_18467))) * _18340.w;
                    float _18207 = _27419 * (1.0 - _27418);
                    _28875 = _27484 + (_18203 * _18207);
                    _28874 = _27418 + _18207;
                }
                float3 _18225 = _27484 + (_27402 * (1.0 - _27418));
                bool _6051;
                if (_5434)
                {
                    _6051 = _387._m33.z > 0.5;
                }
                else
                {
                    _6051 = _5434;
                }
                float3 _27594;
                if (_6051)
                {
                    float3 _27560;
                    do
                    {
                        float _19134 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5386, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27179));
                        if (_19134 <= 0.0)
                        {
                            _27560 = _18225;
                            break;
                        }
                        float4 _19159 = _387._m30 * float4(in.m_4657 + ((_26388 - (_387._m31.xyz * dot(_26388, _387._m31.xyz))) * _387._m32.w), 1.0);
                        float2 _19172 = ((float2(_19159.x, -_19159.y) / float2(_19159.w)) * 0.5) + float2(0.5);
                        float _19176 = _387._m32.z * _27179;
                        float3 _27558;
                        float _27559;
                        _27559 = 0.0;
                        _27558 = float3(0.0);
                        for (int _27557 = 0; _27557 < 12; )
                        {
                            float _19183 = float(_27557);
                            float _19191 = _19183 * 2.3999631404876708984375;
                            float2 _19203 = _19172 + (float2(cos(_19191) * _387._m33.y, sin(_19191)) * (sqrt((_19183 + 0.5) * 0.083333335816860198974609375) * _19176));
                            float2 _19208 = fast::min(_19203, float2(1.0) - _19203);
                            float _19214 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_19208.x, _19208.y));
                            float4 _19222 = _4969.sample(_3627, fast::clamp(_19203, float2(0.0), float2(1.0)), level(0.0));
                            float3 _19224 = _19222.xyz;
                            _27559 += (_19222.w * _19214);
                            _27558 += ((_19224 / (float3(1.0) - fast::min(_19224, float3(0.99500000476837158203125)))) * _19214);
                            _27557++;
                            continue;
                        }
                        _27560 = mix(_18225, (_27558 * float3(0.083333335816860198974609375)) + (_18225 * (1.0 - (_27559 * 0.083333335816860198974609375))), float3(_19134));
                        break;
                    } while(false);
                    _27594 = _27560;
                }
                else
                {
                    _27594 = _18225;
                }
                _27593 = _27594;
            }
            else
            {
                _27593 = _27324;
            }
            _27907 = _5965 + (((_5954 * (_27365 - _27315)) + (_5949 * (_27593 - _27324))) * _27343);
            _27852 = _27593;
            _27799 = _27365;
        }
        else
        {
            _27907 = _5965;
            _27852 = _27324;
            _27799 = _27315;
        }
        bool _27737;
        float2 _27738;
        float3 _27745;
        float3 _27752;
        float _27760;
        float3 _27769;
        float3 _27778;
        float _27788;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _27788 = 1.0;
                _27778 = float3(0.0, 1.0, 0.0);
                _27769 = float3(0.0);
                _27760 = 1.0;
                _27752 = float3(0.0);
                _27745 = float3(0.0);
                _27738 = float2(0.0);
                _27737 = false;
                break;
            }
            int _19311 = int(_387._m35.x);
            int _19314 = int(_387._m35.y);
            int _19317 = _19311 * _19314;
            int _19574 = int(_387._m35.w + 0.5);
            float _19327 = float(1 << int(_387._m35.z));
            float2 _19329 = float2(int2(gl_FragCoord.xy)) / float2(_19327);
            int2 _19332 = int2(floor(_19329));
            float2 _19336 = _19329 - float2(_19332);
            float _19342 = length(_5374);
            float _19347 = fwidth(_19342);
            float _19355 = ((0.00999999977648258209228515625 * _19342) + 0.00999999977648258209228515625) + ((1.5 * _19347) * _19327);
            float _27696;
            float _27697;
            float3 _27698;
            float3 _27700;
            float _27703;
            float2 _27705;
            float3 _27707;
            float3 _27712;
            _27712 = float3(0.0);
            _27707 = float3(0.0);
            _27705 = float2(0.0);
            _27703 = 0.0;
            _27700 = float3(0.0);
            _27698 = float3(0.0);
            _27697 = 0.0;
            _27696 = 0.0;
            float _28885;
            float _28890;
            float3 _28895;
            float3 _28899;
            float _28902;
            float2 _28905;
            float3 _28907;
            float3 _28909;
            for (int _27695 = 0; _27695 < 4; _27712 = _28909, _27707 = _28907, _27705 = _28905, _27703 = _28902, _27700 = _28899, _27698 = _28895, _27697 = _28890, _27696 = _28885, _27695++)
            {
                int2 _19365 = int2(_27695 & 1, _27695 >> 1);
                int2 _19374 = min((_19332 + _19365), int2(_19311 - 1, _19314 - 1));
                int _19381 = (_19374.y * _19311) + _19374.x;
                if (abs(as_type<float>(_1774._m0[_19381] & 4294967040u) - _19342) > _19355)
                {
                    _28909 = _27712;
                    _28907 = _27707;
                    _28905 = _27705;
                    _28902 = _27703;
                    _28899 = _27700;
                    _28895 = _27698;
                    _28890 = _27697;
                    _28885 = _27696;
                    continue;
                }
                float2 _19400 = mix(float2(1.0) - _19336, _19336, float2(_19365));
                float _19406 = fast::max(_19400.x * _19400.y, 0.00999999977648258209228515625);
                float3 _28898;
                if ((_19574 & 1) != 0)
                {
                    float2 _19427 = unpack_snorm2x16_to_float(_1774._m0[_19317 + _19381]);
                    float _19580 = _19427.x;
                    float _19584 = _19427.y;
                    float _19586 = (1.0 - abs(_19580)) - abs(_19584);
                    float3 _19589 = float3(_19580, _19584, _19586);
                    float3 _27717;
                    if (_19586 < 0.0)
                    {
                        float2 _19608 = (float2(1.0) - abs(_19589.yx)) * float2((_19580 >= 0.0) ? 1.0 : (-1.0), (_19584 >= 0.0) ? 1.0 : (-1.0));
                        float3 _25647 = _19589;
                        _25647.x = _19608.x;
                        _25647.y = _19608.y;
                        _27717 = _25647;
                    }
                    else
                    {
                        _27717 = _19589;
                    }
                    _28898 = _27698 + (fast::normalize(_27717) * _19406);
                }
                else
                {
                    _28898 = _27698;
                }
                float3 _28901;
                float _28904;
                if ((_19574 & 2) != 0)
                {
                    int _19441 = (2 * _19317) + _19381;
                    _28904 = _27703 + (_19406 * as_type<float>(_1774._m0[(3 * _19317) + _19381]));
                    _28901 = _27700 + ((float3(float(_1774._m0[_19441] & 511u), float((_1774._m0[_19441] >> uint(9)) & 511u), float((_1774._m0[_19441] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19441] >> uint(27)) - 24))) * _19406);
                }
                else
                {
                    _28904 = _27703;
                    _28901 = _27700;
                }
                float2 _28906;
                float3 _28908;
                float3 _28910;
                if ((_19574 & 4) != 0)
                {
                    float2 _19470 = float2(as_type<half2>(_1774._m0[(5 * _19317) + _19381]));
                    int _19478 = (4 * _19317) + _19381;
                    int _19492 = (6 * _19317) + _19381;
                    _28910 = _27712 + ((float3(float(_1774._m0[_19492] & 511u), float((_1774._m0[_19492] >> uint(9)) & 511u), float((_1774._m0[_19492] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19492] >> uint(27)) - 24))) * (_19406 * _19470.y));
                    _28908 = _27707 + ((float3(float(_1774._m0[_19478] & 511u), float((_1774._m0[_19478] >> uint(9)) & 511u), float((_1774._m0[_19478] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19478] >> uint(27)) - 24))) * (_19406 * _19470.x));
                    _28906 = _27705 + (_19470 * _19406);
                }
                else
                {
                    _28910 = _27712;
                    _28908 = _27707;
                    _28906 = _27705;
                }
                _28909 = _28910;
                _28907 = _28908;
                _28905 = _28906;
                _28902 = _28904;
                _28899 = _28901;
                _28895 = _28898;
                _28890 = _27697 + (_19406 * float(_1774._m0[_19381] & 255u));
                _28885 = _27696 + _19406;
            }
            if (_27696 < 9.9999997473787516355514526367188e-05)
            {
                _27788 = 1.0;
                _27778 = float3(0.0, 1.0, 0.0);
                _27769 = float3(0.0);
                _27760 = 1.0;
                _27752 = float3(0.0);
                _27745 = float3(0.0);
                _27738 = float2(0.0);
                _27737 = false;
                break;
            }
            float3 _27787;
            if (dot(_27698, _27698) > 9.9999999392252902907785028219223e-09)
            {
                _27787 = fast::normalize(_27698);
            }
            else
            {
                _27787 = float3(0.0, 1.0, 0.0);
            }
            float3 _27708;
            if (_27705.x > 9.9999997473787516355514526367188e-06)
            {
                _27708 = _27707 / float3(_27705.x);
            }
            else
            {
                _27708 = float3(0.0);
            }
            float3 _27713;
            if (_27705.y > 9.9999997473787516355514526367188e-06)
            {
                _27713 = _27712 / float3(_27705.y);
            }
            else
            {
                _27713 = float3(0.0);
            }
            _27788 = _27697 / (255.0 * _27696);
            _27778 = _27787;
            _27769 = _27700 / float3(_27696);
            _27760 = _27703 / _27696;
            _27752 = _27708;
            _27745 = _27713;
            _27738 = _27705 / float2(_27696);
            _27737 = true;
            break;
        } while(false);
        float3 _28104;
        if (_27737)
        {
            bool _19702;
            int _19739;
            float3 _27810;
            do
            {
                _19739 = int(_387._m35.w + 0.5);
                _19702 = (_19739 & 1) != 0;
                float3 _27809;
                if (_19702)
                {
                    _27809 = fast::max(float3(_27788), ((((((_5735 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _27788) + ((_5735 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _27788) + ((_5735 * 2.755199909210205078125) + float3(0.69029998779296875))) * _27788);
                }
                else
                {
                    _27809 = float3(1.0);
                }
                float3 _19713 = _27799 * _27809;
                if ((_19739 & 2) == 0)
                {
                    _27810 = _19713;
                    break;
                }
                _27810 = mix(_19713, _27769 + (_19713 * _27760), float3(_387._m36.y));
                break;
            } while(false);
            float3 _27880;
            do
            {
                float3 _27879;
                if (_19702)
                {
                    float _19793 = sqrt(fast::clamp(1.0 - _27788, 0.0, 1.0));
                    _27879 = _27852 * smoothstep((_19793 - 0.20000000298023223876953125) - _27179, _19793, dot(_27778, reflect(-_5375, _27224)));
                }
                else
                {
                    _27879 = _27852;
                }
                if ((_19739 & 4) == 0)
                {
                    _27880 = _27879;
                    break;
                }
                float _19815 = fast::max(_387._m36.w, 0.00999999977648258209228515625);
                float _19820 = fast::clamp(_27179 / (0.5 * _19815), 0.0, 1.0);
                _27880 = mix(_27879, mix(_27752, _27745, float3(_19820)), float3(fast::clamp((mix(_27738.x, _27738.y, _19820) * (1.0 - smoothstep(0.60000002384185791015625 * _19815, _19815, _27179))) * _387._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _28104 = _27907 + (((_5954 * (_27810 - _27799)) + (_5949 * (_27880 - _27852))) * _27343);
        }
        else
        {
            _28104 = _27907;
        }
        float3 _28327;
        if (_387._m13.w > 0.5)
        {
            float2 _19885 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _19913 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _19885.y) * _387._m13.x) + _19885.x);
            uint _19915 = _19913 >> uint(2);
            uint _19917 = _19913 & 3u;
            uint _19921 = _4784._m0[_19915][_19917] & 65535u;
            uint _19923 = _4784._m0[_19915][_19917] >> uint(16);
            float3 _28103;
            _28103 = _28104;
            float3 _6229;
            spvUnsafeArray<float2, 3> _20487;
            spvUnsafeArray<float2, 3> _20488;
            spvUnsafeArray<float2, 3> _20850;
            spvUnsafeArray<float2, 3> _20851;
            for (uint _27917 = _19921; _27917 < (_19921 + _19923); _28103 = _6229, _27917++)
            {
                uint _19929 = _27917 / 3u;
                uint _19942 = (_4805._m0[_19929 >> uint(2)][_19929 & 3u] >> ((_27917 - (_19929 * 3u)) * 10u)) & 1023u;
                float3 _19959 = _4650._m0[_19942].xyz - in.m_4657;
                float _19962 = dot(_19959, _19959);
                float _19966 = _19962 * _4650._m0[_19942].w;
                float _19971 = fast::clamp(1.0 - (_19966 * _19966), 0.0, 1.0);
                float3 _19976 = _19959 * rsqrt(fast::max(_19962, 9.9999999392252902907785028219223e-09));
                float _19994 = fast::clamp((dot(-_19976, _4692._m0[_19942].xyz) * _4684._m0[_19942].w) + _4692._m0[_19942].w, 0.0, 1.0);
                float3 _20007 = _4684._m0[_19942].xyz * ((((_19971 * _19971) * _19994) * _19994) / fast::max(_19962, 9.9999997473787516355514526367188e-05));
                float3 _28101;
                if (_5391)
                {
                    float _27954;
                    do
                    {
                        uint _20045 = uint(_387._m21.z);
                        if (_19942 < _20045)
                        {
                            float _20067 = _387._m26[_19942].z * fast::max((_387._m15[_19942] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _20091 = _387._m15[_19942] * float4((in.m_4657 + (_5386 * (_20067 * _387._m25.x))) + (_19976 * (_20067 * _387._m25.y)), 1.0);
                            float _20093 = _20091.w;
                            if (_20093 <= 0.0)
                            {
                                _27954 = 1.0;
                                break;
                            }
                            float3 _20102 = _20091.xyz / float3(_20093);
                            float _20104 = _20102.x;
                            bool _20105 = _20104 < 0.0;
                            bool _20112;
                            if (!_20105)
                            {
                                _20112 = _20104 > 1.0;
                            }
                            else
                            {
                                _20112 = _20105;
                            }
                            bool _20119;
                            if (!_20112)
                            {
                                _20119 = _20102.y < 0.0;
                            }
                            else
                            {
                                _20119 = _20112;
                            }
                            bool _20126;
                            if (!_20119)
                            {
                                _20126 = _20102.y > 1.0;
                            }
                            else
                            {
                                _20126 = _20119;
                            }
                            bool _20133;
                            if (!_20126)
                            {
                                _20133 = _20102.z > 1.0;
                            }
                            else
                            {
                                _20133 = _20126;
                            }
                            if (_20133)
                            {
                                _27954 = 1.0;
                                break;
                            }
                            float _20139 = _20102.z;
                            float2 _20312 = _387._m26[_19942].xy + (_20102.xy * _387._m23.zw);
                            float2 _20325 = _387._m22.xy * 0.5;
                            float4 _20338 = float4(_387._m26[_19942].xy + _20325, (_387._m26[_19942].xy + _387._m23.zw) - _20325);
                            float _27952;
                            do
                            {
                                int _20355 = int(_387._m25.z);
                                if (_20355 > 0)
                                {
                                    float2 _20389 = _387._m22.xy * _387._m25.w;
                                    float _20391 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _20399 = 1.0 / float(_20355);
                                    float _27950;
                                    float _27951;
                                    float2 _27953;
                                    _27953 = float2(cos(_20391), sin(_20391));
                                    _27951 = 0.0;
                                    _27950 = 0.0;
                                    for (int _27949 = 0; _27949 < _20355; )
                                    {
                                        float _20410 = (float(_27949) + 0.5) * _20399;
                                        float2 _20414 = _27953 * sqrt(_20410);
                                        float _20417 = 1.0 - (0.5 * _20410);
                                        _27953 = float2((_27953.x * (-0.7373688220977783203125)) - (_27953.y * 0.675490319728851318359375), (_27953.x * 0.675490319728851318359375) + (_27953.y * (-0.7373688220977783203125)));
                                        _27951 += _20417;
                                        _27950 += (_20417 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20312 + (_20414 * _20389), _20338.xy, _20338.zw), _20139).xy, _20139));
                                        _27949++;
                                        continue;
                                    }
                                    _27952 = _27950 / _27951;
                                    break;
                                }
                                float _27948;
                                do
                                {
                                    int _20503 = int(_387._m22.z);
                                    if (_20503 <= 0)
                                    {
                                        float2 _20513 = fast::clamp(_20312, _20338.xy, _20338.zw);
                                        _27948 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_20513, _20139).xy, _20139);
                                        break;
                                    }
                                    float2 _20526 = (_20312 / _387._m22.xy) + float2(0.5);
                                    float2 _20527 = floor(_20526);
                                    float2 _20532 = _20526 - _20527;
                                    float2 _20535 = _20527 - float2(0.5);
                                    bool _20539 = _20503 == 1;
                                    if (_20539)
                                    {
                                        float2 _20542 = _20532 * 2.0;
                                        _20487[0] = float2(3.0) - _20542;
                                        _20487[1] = float2(1.0) + _20542;
                                        _20488[0] = ((float2(2.0) - _20532) / _20487[0]) - float2(1.0);
                                        _20488[1] = (_20532 / _20487[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20569 = _20532 * 3.0;
                                        _20487[0] = float2(4.0) - _20569;
                                        _20487[1] = float2(7.0);
                                        _20487[2] = float2(1.0) + _20569;
                                        _20488[0] = ((float2(3.0) - (_20532 * 2.0)) / _20487[0]) - float2(2.0);
                                        _20488[1] = (float2(3.0) + _20532) / _20487[1];
                                        _20488[2] = (_20532 / _20487[2]) + float2(2.0);
                                    }
                                    int _29104 = _20539 ? 2 : 3;
                                    int _27938;
                                    float _27941;
                                    _27941 = 0.0;
                                    _27938 = 0;
                                    float _27947;
                                    for (; _27938 < _29104; _27941 = _27947, _27938++)
                                    {
                                        _27947 = _27941;
                                        for (int _27944 = 0; _27944 < _29104; )
                                        {
                                            _27947 += ((_20487[_27944].x * _20487[_27938].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20535 + float2(_20488[_27944].x, _20488[_27938].y)), _20338.xy, _20338.zw), _20139).xy, _20139));
                                            _27944++;
                                            continue;
                                        }
                                    }
                                    _27948 = _27941 * (_20539 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _27952 = _27948;
                                break;
                            } while(false);
                            _27954 = _27952;
                            break;
                        }
                        uint _20151 = _19942 - _20045;
                        if (_20151 >= uint(_387._m21.w))
                        {
                            _27954 = 1.0;
                            break;
                        }
                        float _20172 = _387._m27[_20151].w * length(in.m_4657 - _387._m27[_20151].xyz);
                        float3 _20190 = ((in.m_4657 + (_5386 * (_20172 * _387._m25.x))) + (_19976 * (_20172 * _387._m25.y))) - _387._m27[_20151].xyz;
                        float3 _20192 = abs(_20190);
                        float _20194 = _20192.x;
                        float _20196 = _20192.y;
                        bool _20197 = _20194 >= _20196;
                        bool _20205;
                        if (_20197)
                        {
                            _20205 = _20194 >= _20192.z;
                        }
                        else
                        {
                            _20205 = _20197;
                        }
                        float _27918;
                        int _27920;
                        if (_20205)
                        {
                            _27920 = (_20190.x > 0.0) ? 0 : 1;
                            _27918 = _20194;
                        }
                        else
                        {
                            float _20217 = _20192.z;
                            bool _20218 = _20196 >= _20217;
                            int _27921;
                            if (_20218)
                            {
                                _27921 = (_20190.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _27921 = (_20190.z > 0.0) ? 4 : 5;
                            }
                            _27920 = _27921;
                            _27918 = _20218 ? _20196 : _20217;
                        }
                        if (_27918 <= 0.0)
                        {
                            _27954 = 1.0;
                            break;
                        }
                        float2 _20255 = float2(dot(_20190, _1308[_27920]), dot(_20190, _1317[_27920])) / float2(_27918 * _387._m24.z);
                        float _20262 = _387._m28[_20151].z + (_387._m28[_20151].w / _27918);
                        if (_20262 > 1.0)
                        {
                            _27954 = 1.0;
                            break;
                        }
                        float2 _20280 = _387._m28[_20151].xy + (float2(float(spvSMod(_27920, 3)), float(_27920 / 3)) * _387._m24.xy);
                        float2 _20675 = _20280 + (float2(0.5 + (0.5 * _20255.x), 0.5 - (0.5 * _20255.y)) * _387._m24.xy);
                        float2 _20688 = _387._m22.xy * 0.5;
                        float4 _20701 = float4(_20280 + _20688, (_20280 + _387._m24.xy) - _20688);
                        float _27936;
                        do
                        {
                            int _20718 = int(_387._m25.z);
                            if (_20718 > 0)
                            {
                                float2 _20752 = _387._m22.xy * _387._m25.w;
                                float _20754 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _20762 = 1.0 / float(_20718);
                                float _27934;
                                float _27935;
                                float2 _27937;
                                _27937 = float2(cos(_20754), sin(_20754));
                                _27935 = 0.0;
                                _27934 = 0.0;
                                for (int _27933 = 0; _27933 < _20718; )
                                {
                                    float _20773 = (float(_27933) + 0.5) * _20762;
                                    float2 _20777 = _27937 * sqrt(_20773);
                                    float _20780 = 1.0 - (0.5 * _20773);
                                    _27937 = float2((_27937.x * (-0.7373688220977783203125)) - (_27937.y * 0.675490319728851318359375), (_27937.x * 0.675490319728851318359375) + (_27937.y * (-0.7373688220977783203125)));
                                    _27935 += _20780;
                                    _27934 += (_20780 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20675 + (_20777 * _20752), _20701.xy, _20701.zw), _20262).xy, _20262));
                                    _27933++;
                                    continue;
                                }
                                _27936 = _27934 / _27935;
                                break;
                            }
                            float _27932;
                            do
                            {
                                int _20866 = int(_387._m22.z);
                                if (_20866 <= 0)
                                {
                                    _27932 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20675, _20701.xy, _20701.zw), _20262).xy, _20262);
                                    break;
                                }
                                float2 _20889 = (_20675 / _387._m22.xy) + float2(0.5);
                                float2 _20890 = floor(_20889);
                                float2 _20895 = _20889 - _20890;
                                float2 _20898 = _20890 - float2(0.5);
                                bool _20902 = _20866 == 1;
                                if (_20902)
                                {
                                    float2 _20905 = _20895 * 2.0;
                                    _20850[0] = float2(3.0) - _20905;
                                    _20850[1] = float2(1.0) + _20905;
                                    _20851[0] = ((float2(2.0) - _20895) / _20850[0]) - float2(1.0);
                                    _20851[1] = (_20895 / _20850[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _20932 = _20895 * 3.0;
                                    _20850[0] = float2(4.0) - _20932;
                                    _20850[1] = float2(7.0);
                                    _20850[2] = float2(1.0) + _20932;
                                    _20851[0] = ((float2(3.0) - (_20895 * 2.0)) / _20850[0]) - float2(2.0);
                                    _20851[1] = (float2(3.0) + _20895) / _20850[1];
                                    _20851[2] = (_20895 / _20850[2]) + float2(2.0);
                                }
                                int _29107 = _20902 ? 2 : 3;
                                int _27922;
                                float _27925;
                                _27925 = 0.0;
                                _27922 = 0;
                                float _27931;
                                for (; _27922 < _29107; _27925 = _27931, _27922++)
                                {
                                    _27931 = _27925;
                                    for (int _27928 = 0; _27928 < _29107; )
                                    {
                                        _27931 += ((_20850[_27928].x * _20850[_27922].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20898 + float2(_20851[_27928].x, _20851[_27922].y)), _20701.xy, _20701.zw), _20262).xy, _20262));
                                        _27928++;
                                        continue;
                                    }
                                }
                                _27932 = _27925 * (_20902 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _27936 = _27932;
                            break;
                        } while(false);
                        _27954 = _27936;
                        break;
                    } while(false);
                    _28101 = _20007 * _27954;
                }
                else
                {
                    _28101 = _20007;
                }
                float3 _6181 = fast::normalize(_19976 + _5375);
                float _6186 = fast::clamp(dot(_26388, _19976), 0.0, 1.0);
                float _6191 = fast::clamp(dot(_26388, _6181), 0.0, 1.0);
                float3 _21037 = _5741 + (_14154 * powr(1.0 - fast::clamp(dot(_5375, _6181), 0.0, 1.0), 5.0));
                float _21051 = ((_6191 * _6191) * _14169) + 1.0;
                _6229 = _28103 + (((((float3(1.0) - _21037) * _5735) + ((_21037 * ((_14164 / ((3.1415927410125732421875 * _21051) * _21051)) * (0.5 / fast::max((_6186 * _14195) + (_27229 * sqrt(((_6186 * _6186) * _14191) + _14164)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _6186) * _28101);
            }
            _28327 = _28103;
        }
        else
        {
            _28327 = _28104;
        }
        _28323 = _28327;
    }
    float4 _6246 = _6241.sample(_3627, _5036);
    float _6264 = -length(_5374);
    float _28429;
    if (_387._m9.w != 0.0)
    {
        float _6288 = _387._m9.w * (in.m_4657 - _387._m6.xyz).y;
        float _28426;
        if (abs(_6288) < 9.9999997473787516355514526367188e-05)
        {
            _28426 = 1.0 - (0.5 * _6288);
        }
        else
        {
            _28426 = (1.0 - exp(fast::min(-_6288, 60.0))) / _6288;
        }
        _28429 = 1.0 - exp((_6264 * (_387._m7.w * exp(fast::min((-_387._m9.w) * (_387._m6.y - _387._m6.w), 30.0)))) * _28426);
    }
    else
    {
        _28429 = 1.0 - exp(_6264 * _387._m7.w);
    }
    float3 _28493;
    if (_387._m34.z > 0.5)
    {
        float3 _28453;
        if (_387._m29.x > 0.5)
        {
            float _21150 = (_387._m29.z * _26388.x) - (_387._m29.w * _26388.z);
            float _21163 = (_387._m29.w * _26388.x) + (_387._m29.z * _26388.z);
            float _21181 = 1.09254801273345947265625 * _21150;
            spvUnsafeArray<float, 9> _24166 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26388.y, 0.48860299587249755859375 * _21163, 0.48860299587249755859375 * _21150, _21181 * _26388.y, (1.09254801273345947265625 * _26388.y) * _21163, 0.3153919875621795654296875 * (((3.0 * _21163) * _21163) - 1.0), _21181 * _21163, 0.546274006366729736328125 * ((_21150 * _21150) - (_26388.y * _26388.y)) });
            spvUnsafeArray<float, 9> _21095 = _24166;
            float3 _28452;
            _28452 = float3(0.0);
            for (int _28451 = 0; _28451 < 9; )
            {
                _28452 += (_3625.read(uint2((int2(496, 256) + int2(_28451, 0))), 0).xyz * _21095[_28451]);
                _28451++;
                continue;
            }
            _28453 = fast::max(_28452, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28453 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26388.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _28458;
        if (_387._m34.y > 0.5)
        {
            int _21358 = int(_387._m34.y);
            int _21361 = int(_387._m34.x);
            float3 _28457;
            _28457 = _28453;
            float3 _28956;
            for (int _28456 = 0; _28456 < _21358; _28457 = _28956, _28456++)
            {
                int _21373 = 8 * (_21361 + _28456);
                float4 _21582 = as_type<float4>(_2380._m0[_21373 + 3]);
                float4 _21626 = as_type<float4>(_2380._m0[_21373]);
                float4 _21632 = as_type<float4>(_2380._m0[_21373 + 1]);
                float4 _21638 = as_type<float4>(_2380._m0[_21373 + 2]);
                float3 _21600 = _21626.xyz;
                float _21604 = _21626.w;
                float3 _21607 = _21632.xyz;
                float _21611 = _21632.w;
                float3 _21614 = _21638.xyz;
                float _21618 = _21638.w;
                float3 _21620 = float3(dot(_21600, in.m_4657) + _21604, dot(_21607, in.m_4657) + _21611, dot(_21614, in.m_4657) + _21618);
                float3 _21382 = _21582.xyz;
                float _21384 = _21582.w;
                float _28693;
                do
                {
                    float3 _21650 = _21382 - abs(_21620);
                    float _21658 = fast::min(_21650.x, fast::min(_21650.y, _21650.z));
                    if (_21658 <= 0.0)
                    {
                        _28693 = 0.0;
                        break;
                    }
                    if (_21384 <= 0.0)
                    {
                        _28693 = 1.0;
                        break;
                    }
                    float _21670 = fast::min(_21658 / _21384, 1.0);
                    _28693 = (_21670 * _21670) * (3.0 - (2.0 * _21670));
                    break;
                } while(false);
                if (_28693 <= 0.0)
                {
                    _28956 = _28457;
                    continue;
                }
                float3 _21393 = as_type<float4>(_2380._m0[_21373 + 4]).xyz;
                float4 _21691 = as_type<float4>(_2380._m0[_21373 + 5]);
                int _21697 = int(((device uint*)&_2380._m0[_21373 + 6])[0u]);
                float _21707 = dot(_21600, _26388);
                float _21713 = dot(_21607, _26388);
                float _21719 = dot(_21614, _26388);
                float3 _21720 = float3(_21707, _21713, _21719);
                float3 _21413 = (in.m_4657 + (_26388 * _21691.x)) + (_5375 * _21691.y);
                float3 _21432 = fast::clamp((((float3(dot(_21600, _21413) + _21604, dot(_21607, _21413) + _21611, dot(_21614, _21413) + _21618) + _21382) / fast::max(_21382 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _21393) - float3(0.5), float3(0.0), _21393 - float3(1.0));
                int3 _21434 = int3(_21393);
                int3 _21441 = min(int3(_21432), max((_21434 - int3(2)), int3(0)));
                float3 _21445 = _21432 - float3(_21441);
                float _21800 = 0.48860299587249755859375 * _21713;
                float _21803 = 0.48860299587249755859375 * _21719;
                float _21806 = 0.48860299587249755859375 * _21707;
                float _21811 = 1.09254801273345947265625 * _21707;
                float _21814 = _21811 * _21713;
                float _21820 = (1.09254801273345947265625 * _21713) * _21719;
                float _21828 = 0.3153919875621795654296875 * (((3.0 * _21719) * _21719) - 1.0);
                float _21834 = _21811 * _21719;
                float _21848 = 0.546274006366729736328125 * ((_21707 * _21707) - (_21713 * _21713));
                int3 _21867 = _21434 - int3(1);
                int3 _21868 = min(_21441, _21867);
                int _21873 = _21434.x;
                int _21877 = _21434.y;
                int _21885 = _21697 + ((_21868.x + (_21873 * (_21868.y + (_21877 * _21868.z)))) * 4);
                float3 _21888 = float3(1.0) - _21445;
                float3 _21906 = (((((float3(_21868) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _21916 = dot(_21906 * rsqrt(fast::max(dot(_21906, _21906), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                float _21919 = _21888.x;
                float _21921 = _21888.y;
                float _21922 = _21919 * _21921;
                float _21924 = _21888.z;
                int _21948 = _21885 + 3;
                float _21934 = ((_21922 * _21924) * ((0.25 * (_21916 * _21916)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_21948])[1u])).y > 0.5);
                int _21978 = _21885 + 1;
                int _21982 = _21885 + 2;
                float2 _21994 = float2(as_type<half2>(_2380._m0[_21885].y));
                float2 _22003 = float2(as_type<half2>(_2380._m0[_21978].x));
                float2 _22012 = float2(as_type<half2>(_2380._m0[_21978].w));
                float2 _22021 = float2(as_type<half2>(_2380._m0[_21982].z));
                float3 _22109 = (((((((float3(float2(as_type<half2>(_2380._m0[_21885].x)), _21994.x) * 0.2820949852466583251953125) + (float3(_21994.y, float2(as_type<half2>(_2380._m0[_21885].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_21885].w)), _22003.x) * _21803)) + (float3(_22003.y, float2(as_type<half2>(_2380._m0[_21978].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_21978].z)), _22012.x) * _21814)) + (float3(_22012.y, float2(as_type<half2>(_2380._m0[_21982].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_21982].y)), _22021.x) * _21828)) + (float3(_22021.y, float2(as_type<half2>(_2380._m0[_21982].w))) * _21834);
                int3 _22137 = min((_21441 + int3(1, 0, 0)), _21867);
                int _22154 = _21697 + ((_22137.x + (_21873 * (_22137.y + (_21877 * _22137.z)))) * 4);
                float3 _22175 = (((((float3(_22137) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _22185 = dot(_22175 * rsqrt(fast::max(dot(_22175, _22175), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                float _22191 = _21445.x * _21921;
                int _22217 = _22154 + 3;
                float _22203 = ((_22191 * _21924) * ((0.25 * (_22185 * _22185)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22217])[1u])).y > 0.5);
                int _22247 = _22154 + 1;
                int _22251 = _22154 + 2;
                float2 _22263 = float2(as_type<half2>(_2380._m0[_22154].y));
                float2 _22272 = float2(as_type<half2>(_2380._m0[_22247].x));
                float2 _22281 = float2(as_type<half2>(_2380._m0[_22247].w));
                float2 _22290 = float2(as_type<half2>(_2380._m0[_22251].z));
                float3 _22378 = (((((((float3(float2(as_type<half2>(_2380._m0[_22154].x)), _22263.x) * 0.2820949852466583251953125) + (float3(_22263.y, float2(as_type<half2>(_2380._m0[_22154].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_22154].w)), _22272.x) * _21803)) + (float3(_22272.y, float2(as_type<half2>(_2380._m0[_22247].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22247].z)), _22281.x) * _21814)) + (float3(_22281.y, float2(as_type<half2>(_2380._m0[_22251].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_22251].y)), _22290.x) * _21828)) + (float3(_22290.y, float2(as_type<half2>(_2380._m0[_22251].w))) * _21834);
                int3 _22406 = min((_21441 + int3(0, 1, 0)), _21867);
                int _22423 = _21697 + ((_22406.x + (_21873 * (_22406.y + (_21877 * _22406.z)))) * 4);
                float3 _22444 = (((((float3(_22406) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _22454 = dot(_22444 * rsqrt(fast::max(dot(_22444, _22444), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                float _22460 = _21919 * _21445.y;
                int _22486 = _22423 + 3;
                float _22472 = ((_22460 * _21924) * ((0.25 * (_22454 * _22454)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22486])[1u])).y > 0.5);
                int _22516 = _22423 + 1;
                int _22520 = _22423 + 2;
                float2 _22532 = float2(as_type<half2>(_2380._m0[_22423].y));
                float2 _22541 = float2(as_type<half2>(_2380._m0[_22516].x));
                float2 _22550 = float2(as_type<half2>(_2380._m0[_22516].w));
                float2 _22559 = float2(as_type<half2>(_2380._m0[_22520].z));
                float3 _22647 = (((((((float3(float2(as_type<half2>(_2380._m0[_22423].x)), _22532.x) * 0.2820949852466583251953125) + (float3(_22532.y, float2(as_type<half2>(_2380._m0[_22423].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_22423].w)), _22541.x) * _21803)) + (float3(_22541.y, float2(as_type<half2>(_2380._m0[_22516].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22516].z)), _22550.x) * _21814)) + (float3(_22550.y, float2(as_type<half2>(_2380._m0[_22520].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_22520].y)), _22559.x) * _21828)) + (float3(_22559.y, float2(as_type<half2>(_2380._m0[_22520].w))) * _21834);
                int3 _22675 = min((_21441 + int3(1, 1, 0)), _21867);
                int _22692 = _21697 + ((_22675.x + (_21873 * (_22675.y + (_21877 * _22675.z)))) * 4);
                float3 _22713 = (((((float3(_22675) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _22723 = dot(_22713 * rsqrt(fast::max(dot(_22713, _22713), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                float _22729 = _21445.x * _21445.y;
                int _22755 = _22692 + 3;
                float _22741 = ((_22729 * _21924) * ((0.25 * (_22723 * _22723)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22755])[1u])).y > 0.5);
                int _22785 = _22692 + 1;
                int _22789 = _22692 + 2;
                float2 _22801 = float2(as_type<half2>(_2380._m0[_22692].y));
                float2 _22810 = float2(as_type<half2>(_2380._m0[_22785].x));
                float2 _22819 = float2(as_type<half2>(_2380._m0[_22785].w));
                float2 _22828 = float2(as_type<half2>(_2380._m0[_22789].z));
                float3 _22916 = (((((((float3(float2(as_type<half2>(_2380._m0[_22692].x)), _22801.x) * 0.2820949852466583251953125) + (float3(_22801.y, float2(as_type<half2>(_2380._m0[_22692].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_22692].w)), _22810.x) * _21803)) + (float3(_22810.y, float2(as_type<half2>(_2380._m0[_22785].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_22785].z)), _22819.x) * _21814)) + (float3(_22819.y, float2(as_type<half2>(_2380._m0[_22789].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_22789].y)), _22828.x) * _21828)) + (float3(_22828.y, float2(as_type<half2>(_2380._m0[_22789].w))) * _21834);
                int3 _22944 = min((_21441 + int3(0, 0, 1)), _21867);
                int _22961 = _21697 + ((_22944.x + (_21873 * (_22944.y + (_21877 * _22944.z)))) * 4);
                float3 _22982 = (((((float3(_22944) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _22992 = dot(_22982 * rsqrt(fast::max(dot(_22982, _22982), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                int _23024 = _22961 + 3;
                float _23010 = ((_21922 * _21445.z) * ((0.25 * (_22992 * _22992)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23024])[1u])).y > 0.5);
                int _23054 = _22961 + 1;
                int _23058 = _22961 + 2;
                float2 _23070 = float2(as_type<half2>(_2380._m0[_22961].y));
                float2 _23079 = float2(as_type<half2>(_2380._m0[_23054].x));
                float2 _23088 = float2(as_type<half2>(_2380._m0[_23054].w));
                float2 _23097 = float2(as_type<half2>(_2380._m0[_23058].z));
                float3 _23185 = (((((((float3(float2(as_type<half2>(_2380._m0[_22961].x)), _23070.x) * 0.2820949852466583251953125) + (float3(_23070.y, float2(as_type<half2>(_2380._m0[_22961].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_22961].w)), _23079.x) * _21803)) + (float3(_23079.y, float2(as_type<half2>(_2380._m0[_23054].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23054].z)), _23088.x) * _21814)) + (float3(_23088.y, float2(as_type<half2>(_2380._m0[_23058].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_23058].y)), _23097.x) * _21828)) + (float3(_23097.y, float2(as_type<half2>(_2380._m0[_23058].w))) * _21834);
                float4 _21512 = (((float4((_22109 + (float3(float2(as_type<half2>(_2380._m0[_21948].x)), float2(as_type<half2>(_2380._m0[_21948].y)).x) * _21848)) * _21934, _21934) + float4((_22378 + (float3(float2(as_type<half2>(_2380._m0[_22217].x)), float2(as_type<half2>(_2380._m0[_22217].y)).x) * _21848)) * _22203, _22203)) + float4((_22647 + (float3(float2(as_type<half2>(_2380._m0[_22486].x)), float2(as_type<half2>(_2380._m0[_22486].y)).x) * _21848)) * _22472, _22472)) + float4((_22916 + (float3(float2(as_type<half2>(_2380._m0[_22755].x)), float2(as_type<half2>(_2380._m0[_22755].y)).x) * _21848)) * _22741, _22741)) + float4((_23185 + (float3(float2(as_type<half2>(_2380._m0[_23024].x)), float2(as_type<half2>(_2380._m0[_23024].y)).x) * _21848)) * _23010, _23010);
                int3 _23213 = min((_21441 + int3(1, 0, 1)), _21867);
                int _23230 = _21697 + ((_23213.x + (_21873 * (_23213.y + (_21877 * _23213.z)))) * 4);
                float3 _23251 = (((((float3(_23213) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _23261 = dot(_23251 * rsqrt(fast::max(dot(_23251, _23251), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                int _23293 = _23230 + 3;
                float _23279 = ((_22191 * _21445.z) * ((0.25 * (_23261 * _23261)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23293])[1u])).y > 0.5);
                int _23323 = _23230 + 1;
                int _23327 = _23230 + 2;
                float2 _23339 = float2(as_type<half2>(_2380._m0[_23230].y));
                float2 _23348 = float2(as_type<half2>(_2380._m0[_23323].x));
                float2 _23357 = float2(as_type<half2>(_2380._m0[_23323].w));
                float2 _23366 = float2(as_type<half2>(_2380._m0[_23327].z));
                float3 _23454 = (((((((float3(float2(as_type<half2>(_2380._m0[_23230].x)), _23339.x) * 0.2820949852466583251953125) + (float3(_23339.y, float2(as_type<half2>(_2380._m0[_23230].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_23230].w)), _23348.x) * _21803)) + (float3(_23348.y, float2(as_type<half2>(_2380._m0[_23323].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23323].z)), _23357.x) * _21814)) + (float3(_23357.y, float2(as_type<half2>(_2380._m0[_23327].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_23327].y)), _23366.x) * _21828)) + (float3(_23366.y, float2(as_type<half2>(_2380._m0[_23327].w))) * _21834);
                int3 _23482 = min((_21441 + int3(0, 1, 1)), _21867);
                int _23499 = _21697 + ((_23482.x + (_21873 * (_23482.y + (_21877 * _23482.z)))) * 4);
                float3 _23520 = (((((float3(_23482) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _23530 = dot(_23520 * rsqrt(fast::max(dot(_23520, _23520), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                int _23562 = _23499 + 3;
                float _23548 = ((_22460 * _21445.z) * ((0.25 * (_23530 * _23530)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23562])[1u])).y > 0.5);
                int _23592 = _23499 + 1;
                int _23596 = _23499 + 2;
                float2 _23608 = float2(as_type<half2>(_2380._m0[_23499].y));
                float2 _23617 = float2(as_type<half2>(_2380._m0[_23592].x));
                float2 _23626 = float2(as_type<half2>(_2380._m0[_23592].w));
                float2 _23635 = float2(as_type<half2>(_2380._m0[_23596].z));
                float3 _23723 = (((((((float3(float2(as_type<half2>(_2380._m0[_23499].x)), _23608.x) * 0.2820949852466583251953125) + (float3(_23608.y, float2(as_type<half2>(_2380._m0[_23499].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_23499].w)), _23617.x) * _21803)) + (float3(_23617.y, float2(as_type<half2>(_2380._m0[_23592].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23592].z)), _23626.x) * _21814)) + (float3(_23626.y, float2(as_type<half2>(_2380._m0[_23596].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_23596].y)), _23635.x) * _21828)) + (float3(_23635.y, float2(as_type<half2>(_2380._m0[_23596].w))) * _21834);
                int3 _23751 = min((_21441 + int3(1)), _21867);
                int _23768 = _21697 + ((_23751.x + (_21873 * (_23751.y + (_21877 * _23751.z)))) * 4);
                float3 _23789 = (((((float3(_23751) + float3(0.5)) / _21393) * _21382) * 2.0) - _21382) - _21620;
                float _23799 = dot(_23789 * rsqrt(fast::max(dot(_23789, _23789), 1.0000000133514319600180897396058e-10)), _21720) + 1.0;
                int _23831 = _23768 + 3;
                float _23817 = ((_22729 * _21445.z) * ((0.25 * (_23799 * _23799)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23831])[1u])).y > 0.5);
                int _23861 = _23768 + 1;
                int _23865 = _23768 + 2;
                float2 _23877 = float2(as_type<half2>(_2380._m0[_23768].y));
                float2 _23886 = float2(as_type<half2>(_2380._m0[_23861].x));
                float2 _23895 = float2(as_type<half2>(_2380._m0[_23861].w));
                float2 _23904 = float2(as_type<half2>(_2380._m0[_23865].z));
                float3 _23992 = (((((((float3(float2(as_type<half2>(_2380._m0[_23768].x)), _23877.x) * 0.2820949852466583251953125) + (float3(_23877.y, float2(as_type<half2>(_2380._m0[_23768].z))) * _21800)) + (float3(float2(as_type<half2>(_2380._m0[_23768].w)), _23886.x) * _21803)) + (float3(_23886.y, float2(as_type<half2>(_2380._m0[_23861].y))) * _21806)) + (float3(float2(as_type<half2>(_2380._m0[_23861].z)), _23895.x) * _21814)) + (float3(_23895.y, float2(as_type<half2>(_2380._m0[_23865].x))) * _21820)) + (float3(float2(as_type<half2>(_2380._m0[_23865].y)), _23904.x) * _21828)) + (float3(_23904.y, float2(as_type<half2>(_2380._m0[_23865].w))) * _21834);
                float4 _21551 = ((_21512 + float4((_23454 + (float3(float2(as_type<half2>(_2380._m0[_23293].x)), float2(as_type<half2>(_2380._m0[_23293].y)).x) * _21848)) * _23279, _23279)) + float4((_23723 + (float3(float2(as_type<half2>(_2380._m0[_23562].x)), float2(as_type<half2>(_2380._m0[_23562].y)).x) * _21848)) * _23548, _23548)) + float4((_23992 + (float3(float2(as_type<half2>(_2380._m0[_23831].x)), float2(as_type<half2>(_2380._m0[_23831].y)).x) * _21848)) * _23817, _23817);
                float _21555 = _21551.w;
                float3 _28957;
                if (_21555 > 9.9999997473787516355514526367188e-06)
                {
                    _28957 = mix(_28457, (fast::max(_21551.xyz, float3(0.0)) / float3(_21555)) * _21691.z, float3(_28693));
                }
                else
                {
                    _28957 = _28457;
                }
                _28956 = _28957;
            }
            _28458 = _28457;
        }
        else
        {
            _28458 = _28453;
        }
        _28493 = _28458 * _27343;
    }
    else
    {
        _28493 = mix(mix(_28323, _27188, float3(_3970._m1.y)) + ((_3970._m5.xyz * _6246.xyz) * (float3(1.0) + in.m_5388.yzw)), _387._m7.xyz, float3(_28429));
    }
    float3 _28494;
    if (_387._m33.w > 0.5)
    {
        _28494 = _28493 / (float3(1.0) + _28493);
    }
    else
    {
        _28494 = _28493;
    }
    out.m_6388 = float4(_28494, in.m_5055.w);
    float2 _28692;
    do
    {
        if (in.m_6398.w <= 0.0)
        {
            _28692 = float2(0.0);
            break;
        }
        _28692 = ((in.m_6398.xy / float2(in.m_6398.w)) - (in.m_6397.xy / float2(in.m_6397.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6396 = _28692;
    return out;
}

