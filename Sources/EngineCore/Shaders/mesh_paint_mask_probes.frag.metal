// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 40aa56a5e33bb1ea
// glsl-fnv1a64: f3a42055fb35704b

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

constant float3 _26133 = {};
constant float2 _26171 = {};
constant float4 _26186 = {};

constant spvUnsafeArray<float3, 4> _991 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1308 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1317 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2451 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3682 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_6407 [[color(0)]];
    float2 m_6415 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4657 [[user(locn0)]];
    float3 m_4039 [[user(locn1)]];
    float2 m_5022 [[user(locn2)]];
    float4 m_5055 [[user(locn3)]];
    float3 m_4072 [[user(locn4)]];
    float4 m_5397 [[user(locn5)]];
    float4 m_6416 [[user(locn6)]];
    float4 m_6417 [[user(locn7)]];
    float4 m_4044 [[user(locn8)]];
    float4 m_5088 [[user(locn9)]];
    float4 m_5712 [[user(locn10)]];
    float3 m_4178 [[user(locn11)]];
    float3 m_4180 [[user(locn12)]];
    float3 m_4182 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3968& _3970 [[buffer(2)]], constant _4648& _4650 [[buffer(3)]], constant _4682& _4684 [[buffer(4)]], constant _4690& _4692 [[buffer(5)]], constant _4782& _4784 [[buffer(6)]], constant _4803& _4805 [[buffer(7)]], constant _385& _387 [[buffer(15)]], const device _2378& _2380 [[buffer(21)]], const device _1510& _1512 [[buffer(22)]], const device _1772& _1774 [[buffer(24)]], texture2d<float> _407 [[texture(0)]], texture2d<float> _5046 [[texture(1)]], texture2d<float> _5476 [[texture(2)]], texture2d<float> _4433 [[texture(3)]], texture2d<float> _4969 [[texture(4)]], texture2d<float> _6257 [[texture(5)]], texture2d<float> _3625 [[texture(6)]], texture2d<float> _3726 [[texture(7)]], sampler _407Smplr [[sampler(0)]], sampler _3627 [[sampler(1)]], sampler _3728 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5036 = float2(dot(_3970._m2.xy, in.m_5022) + _3970._m2.z, dot(_3970._m3.xy, in.m_5022) + _3970._m3.z);
    bool _5040 = _3970._m7.x > 0.0;
    float4 _26102;
    float3 _26120;
    float3 _26140;
    float2 _26159;
    float4 _26178;
    float2 _26203;
    float4 _26223;
    float2 _26250;
    float4 _26272;
    if (_5040)
    {
        float3 _6545 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * fast::normalize(in.m_4039));
        float3 _6551 = fast::max(abs(_6545) - float3(0.5), float3(0.0));
        float3 _6554 = _6551 * _6551;
        float3 _6566 = _6554 / float3(fast::max((_6554.x + _6554.y) + _6554.z, 9.9999999392252902907785028219223e-09));
        float3 _6569 = in.m_4072 * _3970._m7.x;
        float3 _6571 = dfdx(in.m_4072);
        float3 _6573 = _6571 * _3970._m7.x;
        float3 _6575 = dfdy(in.m_4072);
        float3 _6577 = _6575 * _3970._m7.x;
        bool _6636 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float2 _26090;
        if (_6636)
        {
            _26090 = _6569.yz;
        }
        else
        {
            _26090 = float2(_6569.z, -_6569.y);
        }
        float2 _6585 = _26090 + _3970._m7.zw;
        bool _6653 = _3970._m7.y > 1.5;
        float2 _26091;
        if (_6653)
        {
            _26091 = _6569.zx;
        }
        else
        {
            _26091 = _6569.xz;
        }
        float2 _6590 = _26091 + _3970._m7.zw;
        float2 _26092;
        if (_6636)
        {
            _26092 = _6569.yx;
        }
        else
        {
            _26092 = float2(_6569.x, -_6569.y);
        }
        float2 _6595 = _26092 + _3970._m7.zw;
        float2 _26093;
        if (_6636)
        {
            _26093 = _6573.yz;
        }
        else
        {
            _26093 = float2(_6573.z, -_6573.y);
        }
        float2 _26094;
        if (_6636)
        {
            _26094 = _6577.yz;
        }
        else
        {
            _26094 = float2(_6577.z, -_6577.y);
        }
        float4 _6606 = float4(_26093, _26094);
        float2 _26095;
        if (_6653)
        {
            _26095 = _6573.zx;
        }
        else
        {
            _26095 = _6573.xz;
        }
        float2 _26096;
        if (_6653)
        {
            _26096 = _6577.zx;
        }
        else
        {
            _26096 = _6577.xz;
        }
        float4 _6617 = float4(_26095, _26096);
        float2 _26097;
        if (_6636)
        {
            _26097 = _6573.yx;
        }
        else
        {
            _26097 = float2(_6573.x, -_6573.y);
        }
        float2 _26098;
        if (_6636)
        {
            _26098 = _6577.yx;
        }
        else
        {
            _26098 = float2(_6577.x, -_6577.y);
        }
        float4 _6628 = float4(_26097, _26098);
        float _6792 = _6566.x;
        float4 _26099;
        if (_6792 > 0.0)
        {
            _26099 = _5046.sample(_3627, _6585, gradient2d(_6606.xy, _6606.zw)) * _6792;
        }
        else
        {
            _26099 = float4(0.0);
        }
        float _6811 = _6566.y;
        float4 _26100;
        if (_6811 > 0.0)
        {
            _26100 = _26099 + (_5046.sample(_3627, _6590, gradient2d(_6617.xy, _6617.zw)) * _6811);
        }
        else
        {
            _26100 = _26099;
        }
        float _6830 = _6566.z;
        float4 _26101;
        if (_6830 > 0.0)
        {
            _26101 = _26100 + (_5046.sample(_3627, _6595, gradient2d(_6628.xy, _6628.zw)) * _6830);
        }
        else
        {
            _26101 = _26100;
        }
        _26272 = _6628;
        _26250 = _6595;
        _26223 = _6617;
        _26203 = _6590;
        _26178 = _6606;
        _26159 = _6585;
        _26140 = _6566;
        _26120 = _6545;
        _26102 = _26101;
    }
    else
    {
        _26272 = _26186;
        _26250 = _26171;
        _26223 = _26186;
        _26203 = _26171;
        _26178 = _26186;
        _26159 = _26171;
        _26140 = _26133;
        _26120 = _26133;
        _26102 = _5046.sample(_3627, _5036);
    }
    if ((_3970._m0.w * _26102.w) < _3970._m6.x)
    {
        discard_fragment();
    }
    float3 _5092 = ((in.m_5055.xyz * _3970._m0.xyz) * _26102.xyz) * in.m_5088.xyz;
    float3 _26105;
    if (_3970._m1.x > 0.5)
    {
        float2 _5107 = floor(in.m_4657.xz * float2(0.5));
        _26105 = _5092 * ((mod(abs(_5107.x + _5107.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _26105 = _5092;
    }
    float3 _26477;
    float _27066;
    float2 _27140;
    if (_3970._m3.w > 0.5)
    {
        float3 _6907;
        float2 _6914;
        float _26103;
        do
        {
            float3 _6878 = float4(_3970._m2.w, _3970._m3.w, 0.0, 0.0).xyy;
            float3 _6881 = floor(_6878 * float3(1.52587890625e-05));
            float3 _6886 = _6878 - (_6881 * 65536.0);
            float3 _6889 = floor(_6886 * float3(0.00390625));
            float3 _6897 = _6886 - (_6889 * 256.0);
            _6907 = (float3(_6897.x, _6889.x, _6881.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6914 = float2(_6897.y, _6889.y) * float2(0.0039215688593685626983642578125);
            float _6917 = _6881.y - 128.0;
            float _6923 = floor(_6917 * 0.03125) * 0.3333333432674407958984375;
            float3 _6929 = fast::normalize(in.m_4039);
            float _6933 = dot(_6929, in.m_4044.xyz);
            float _6945 = (_6933 / fast::max(length(in.m_4044.xyz - (_6929 * _6933)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6945) < (-2.0))
            {
                _26103 = 0.0;
                break;
            }
            float3 _6953 = in.m_4072 * (4.0 * exp2(mod(_6917, 32.0) * 0.3333333432674407958984375));
            float3 _6997 = floor(_6953);
            float3 _7000 = _6953 - _6997;
            float3 _7008 = (_7000 * _7000) * (float3(3.0) - (_7000 * 2.0));
            uint3 _7075 = uint3(int3(_6997));
            uint _7088 = (((_7075.x * 1597334677u) ^ (_7075.y * 3812015801u)) ^ (_7075.z * 2798796415u)) * 1597334677u;
            uint3 _7103 = uint3(int3(_6997 + float3(1.0, 0.0, 0.0)));
            uint _7116 = (((_7103.x * 1597334677u) ^ (_7103.y * 3812015801u)) ^ (_7103.z * 2798796415u)) * 1597334677u;
            float _7017 = _7008.x;
            uint3 _7131 = uint3(int3(_6997 + float3(0.0, 1.0, 0.0)));
            uint _7144 = (((_7131.x * 1597334677u) ^ (_7131.y * 3812015801u)) ^ (_7131.z * 2798796415u)) * 1597334677u;
            uint3 _7159 = uint3(int3(_6997 + float3(1.0, 1.0, 0.0)));
            uint _7172 = (((_7159.x * 1597334677u) ^ (_7159.y * 3812015801u)) ^ (_7159.z * 2798796415u)) * 1597334677u;
            float _7033 = _7008.y;
            uint3 _7187 = uint3(int3(_6997 + float3(0.0, 0.0, 1.0)));
            uint _7200 = (((_7187.x * 1597334677u) ^ (_7187.y * 3812015801u)) ^ (_7187.z * 2798796415u)) * 1597334677u;
            uint3 _7215 = uint3(int3(_6997 + float3(1.0, 0.0, 1.0)));
            uint _7228 = (((_7215.x * 1597334677u) ^ (_7215.y * 3812015801u)) ^ (_7215.z * 2798796415u)) * 1597334677u;
            uint3 _7243 = uint3(int3(_6997 + float3(0.0, 1.0, 1.0)));
            uint _7256 = (((_7243.x * 1597334677u) ^ (_7243.y * 3812015801u)) ^ (_7243.z * 2798796415u)) * 1597334677u;
            uint3 _7271 = uint3(int3(_6997 + float3(1.0)));
            uint _7284 = (((_7271.x * 1597334677u) ^ (_7271.y * 3812015801u)) ^ (_7271.z * 2798796415u)) * 1597334677u;
            float3 _6959 = (_6953 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7310 = floor(_6959);
            float3 _7313 = _6959 - _7310;
            float3 _7321 = (_7313 * _7313) * (float3(3.0) - (_7313 * 2.0));
            uint3 _7388 = uint3(int3(_7310));
            uint _7401 = (((_7388.x * 1597334677u) ^ (_7388.y * 3812015801u)) ^ (_7388.z * 2798796415u)) * 1597334677u;
            uint3 _7416 = uint3(int3(_7310 + float3(1.0, 0.0, 0.0)));
            uint _7429 = (((_7416.x * 1597334677u) ^ (_7416.y * 3812015801u)) ^ (_7416.z * 2798796415u)) * 1597334677u;
            float _7330 = _7321.x;
            uint3 _7444 = uint3(int3(_7310 + float3(0.0, 1.0, 0.0)));
            uint _7457 = (((_7444.x * 1597334677u) ^ (_7444.y * 3812015801u)) ^ (_7444.z * 2798796415u)) * 1597334677u;
            uint3 _7472 = uint3(int3(_7310 + float3(1.0, 1.0, 0.0)));
            uint _7485 = (((_7472.x * 1597334677u) ^ (_7472.y * 3812015801u)) ^ (_7472.z * 2798796415u)) * 1597334677u;
            float _7346 = _7321.y;
            uint3 _7500 = uint3(int3(_7310 + float3(0.0, 0.0, 1.0)));
            uint _7513 = (((_7500.x * 1597334677u) ^ (_7500.y * 3812015801u)) ^ (_7500.z * 2798796415u)) * 1597334677u;
            uint3 _7528 = uint3(int3(_7310 + float3(1.0, 0.0, 1.0)));
            uint _7541 = (((_7528.x * 1597334677u) ^ (_7528.y * 3812015801u)) ^ (_7528.z * 2798796415u)) * 1597334677u;
            uint3 _7556 = uint3(int3(_7310 + float3(0.0, 1.0, 1.0)));
            uint _7569 = (((_7556.x * 1597334677u) ^ (_7556.y * 3812015801u)) ^ (_7556.z * 2798796415u)) * 1597334677u;
            uint3 _7584 = uint3(int3(_7310 + float3(1.0)));
            uint _7597 = (((_7584.x * 1597334677u) ^ (_7584.y * 3812015801u)) ^ (_7584.z * 2798796415u)) * 1597334677u;
            float _6964 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6923);
            float _6968 = ((mix(mix(mix(float((_7088 ^ (_7088 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7116 ^ (_7116 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7017), mix(float((_7144 ^ (_7144 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7172 ^ (_7172 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7017), _7033), mix(mix(float((_7200 ^ (_7200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7228 ^ (_7228 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7017), mix(float((_7256 ^ (_7256 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7284 ^ (_7284 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7017), _7033), _7008.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7401 ^ (_7401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7429 ^ (_7429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7330), mix(float((_7457 ^ (_7457 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7485 ^ (_7485 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7330), _7346), mix(mix(float((_7513 ^ (_7513 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7541 ^ (_7541 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7330), mix(float((_7569 ^ (_7569 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7597 ^ (_7597 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7330), _7346), _7321.z) * 0.3499999940395355224609375)) - 0.5;
            _26103 = smoothstep(-_6964, _6964, (_6945 + (-24.450000762939453125)) + (_6968 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6923)));
            break;
        } while(false);
        _27140 = _6914;
        _27066 = _26103;
        _26477 = mix(_26105, (in.m_5055.xyz * _6907) * mix(float3(1.0), _26102.xyz * 2.0, float3(0.5)), float3(_26103));
    }
    else
    {
        _27140 = float2(0.0);
        _27066 = 0.0;
        _26477 = _26105;
    }
    float3 _5149 = fast::normalize(in.m_4039);
    bool _5153 = _3970._m6.w < (-0.5);
    float3 _26109;
    float3 _26117;
    float4 _26949;
    if (_5153)
    {
        float4 _5163 = _4969.sample(_3627, in.m_5022);
        float3 _5173 = in.m_4044.xyz - (_5149 * dot(_5149, in.m_4044.xyz));
        float3 _26108;
        if (dot(_5173, _5173) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5181 = fast::normalize(_5173);
            _26108 = fast::normalize(((_5181 * ((_5163.x * 2.0) - 1.0)) + ((cross(_5149, _5181) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * ((_5163.y * 2.0) - 1.0))) + (_5149 * ((_5163.z * 2.0) - 1.0)));
        }
        else
        {
            _26108 = _5149;
        }
        float3 _26135;
        if (_5040)
        {
            _26135 = fast::normalize(transpose(float3x3(in.m_4178, in.m_4180, in.m_4182)) * _26108);
        }
        else
        {
            _26135 = _26120;
        }
        _26949 = _5163;
        _26117 = _26135;
        _26109 = _26108;
    }
    else
    {
        _26949 = float4(0.5, 0.5, 1.0, 1.0);
        _26117 = _26120;
        _26109 = _5149;
    }
    bool _5237 = _3970._m6.y > 0.5;
    float3 _26295;
    if (_5237 && _5040)
    {
        bool _7644 = (_3970._m7.y > 0.5) && (_3970._m7.y < 1.5);
        float3 _7647 = sign(_26117 + float3(9.9999999747524270787835121154785e-07));
        float3 _26241;
        if (_26140.x > 0.0)
        {
            bool3 _7653 = bool3(_7644);
            float3 _7654 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7653);
            float3 _7657 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7653);
            float3 _7662 = float3(_7647.x, 0.0, 0.0);
            float4 _7775 = _4433.sample(_3627, _26159, gradient2d(_26178.xy, _26178.zw));
            float3 _26191;
            if (_3970._m6.z > 0.5)
            {
                float2 _26190;
                if (_3970._m6.z > 1.5)
                {
                    _26190 = _7775.xw;
                }
                else
                {
                    _26190 = _7775.xy;
                }
                float2 _7837 = (_26190 * 2.0) - float2(1.0);
                _26191 = float3(_7837, sqrt(fast::clamp(1.0 - dot(_7837, _7837), 0.0, 1.0)));
            }
            else
            {
                _26191 = (_7775.xyz * 2.0) - float3(1.0);
            }
            float2 _7859 = _26191.xy * _3970._m4.z;
            float3 _24619 = _26191;
            _24619.x = _7859.x;
            _24619.y = _7859.y;
            float3 _7787 = float3(dot(_26117, _7654), dot(_26117, _7657), dot(_26117, _7662)) + float3(0.0, 0.0, 1.0);
            float3 _7789 = _24619 * float3(-1.0, -1.0, 1.0);
            float3 _7800 = ((_7787 * dot(_7787, _7789)) / float3(_7787.z)) - _7789;
            _26241 = (((_7654 * _7800.x) + (_7657 * _7800.y)) + (_7662 * _7800.z)) * _26140.x;
        }
        else
        {
            _26241 = float3(0.0);
        }
        float3 _26290;
        if (_26140.y > 0.0)
        {
            bool3 _7678 = bool3(_3970._m7.y > 1.5);
            float3 _7679 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7678);
            float3 _7683 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7678);
            float3 _7688 = float3(0.0, _7647.y, 0.0);
            float4 _7880 = _4433.sample(_3627, _26203, gradient2d(_26223.xy, _26223.zw));
            float3 _26235;
            if (_3970._m6.z > 0.5)
            {
                float2 _26234;
                if (_3970._m6.z > 1.5)
                {
                    _26234 = _7880.xw;
                }
                else
                {
                    _26234 = _7880.xy;
                }
                float2 _7942 = (_26234 * 2.0) - float2(1.0);
                _26235 = float3(_7942, sqrt(fast::clamp(1.0 - dot(_7942, _7942), 0.0, 1.0)));
            }
            else
            {
                _26235 = (_7880.xyz * 2.0) - float3(1.0);
            }
            float2 _7964 = _26235.xy * _3970._m4.z;
            float3 _24630 = _26235;
            _24630.x = _7964.x;
            _24630.y = _7964.y;
            float3 _7892 = float3(dot(_26117, _7679), dot(_26117, _7683), dot(_26117, _7688)) + float3(0.0, 0.0, 1.0);
            float3 _7894 = _24630 * float3(-1.0, -1.0, 1.0);
            float3 _7905 = ((_7892 * dot(_7892, _7894)) / float3(_7892.z)) - _7894;
            _26290 = _26241 + ((((_7679 * _7905.x) + (_7683 * _7905.y)) + (_7688 * _7905.z)) * _26140.y);
        }
        else
        {
            _26290 = _26241;
        }
        float3 _26291;
        if (_26140.z > 0.0)
        {
            bool3 _7703 = bool3(_7644);
            float3 _7704 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7703);
            float3 _7707 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7703);
            float3 _7712 = float3(0.0, 0.0, _7647.z);
            float4 _7985 = _4433.sample(_3627, _26250, gradient2d(_26272.xy, _26272.zw));
            float3 _26284;
            if (_3970._m6.z > 0.5)
            {
                float2 _26283;
                if (_3970._m6.z > 1.5)
                {
                    _26283 = _7985.xw;
                }
                else
                {
                    _26283 = _7985.xy;
                }
                float2 _8047 = (_26283 * 2.0) - float2(1.0);
                _26284 = float3(_8047, sqrt(fast::clamp(1.0 - dot(_8047, _8047), 0.0, 1.0)));
            }
            else
            {
                _26284 = (_7985.xyz * 2.0) - float3(1.0);
            }
            float2 _8069 = _26284.xy * _3970._m4.z;
            float3 _24641 = _26284;
            _24641.x = _8069.x;
            _24641.y = _8069.y;
            float3 _7997 = float3(dot(_26117, _7704), dot(_26117, _7707), dot(_26117, _7712)) + float3(0.0, 0.0, 1.0);
            float3 _7999 = _24641 * float3(-1.0, -1.0, 1.0);
            float3 _8010 = ((_7997 * dot(_7997, _7999)) / float3(_7997.z)) - _7999;
            _26291 = _26290 + ((((_7704 * _8010.x) + (_7707 * _8010.y)) + (_7712 * _8010.z)) * _26140.z);
        }
        else
        {
            _26291 = _26290;
        }
        float3 _7733 = cross(in.m_4178, in.m_4180);
        _26295 = fast::normalize((float3x3(cross(in.m_4180, in.m_4182), cross(in.m_4182, in.m_4178), _7733) * _26291) * ((dot(_7733, in.m_4182) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _26296;
        if (_5237)
        {
            float3 _5258 = in.m_4044.xyz - (_26109 * dot(_26109, in.m_4044.xyz));
            float3 _26297;
            if (dot(_5258, _5258) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5266 = fast::normalize(_5258);
                float4 _5281 = _4433.sample(_3627, _5036);
                float3 _26112;
                if (_3970._m6.z > 0.5)
                {
                    float2 _26111;
                    if (_3970._m6.z > 1.5)
                    {
                        _26111 = _5281.xw;
                    }
                    else
                    {
                        _26111 = _5281.xy;
                    }
                    float2 _5302 = (_26111 * 2.0) - float2(1.0);
                    _26112 = float3(_5302, sqrt(fast::clamp(1.0 - dot(_5302, _5302), 0.0, 1.0)));
                }
                else
                {
                    _26112 = (_5281.xyz * 2.0) - float3(1.0);
                }
                float2 _5324 = _26112.xy * _3970._m4.z;
                _26297 = fast::normalize(((_5266 * _5324.x) + ((cross(_26109, _5266) * ((in.m_4044.w < 0.0) ? (-1.0) : 1.0)) * _5324.y)) + (_26109 * _26112.z));
            }
            else
            {
                _26297 = _26109;
            }
            _26296 = _26297;
        }
        else
        {
            _26296 = _26109;
        }
        _26295 = _26296;
    }
    bool _5347 = _3970._m5.w > 0.5;
    float _26292;
    if (_5347)
    {
        _26292 = fast::clamp(_3970._m1.z, 0.0, 1.0);
    }
    else
    {
        _26292 = 0.0;
    }
    bool _5365;
    if (_5347)
    {
        _5365 = !gl_FrontFacing;
    }
    else
    {
        _5365 = _5347;
    }
    float3 _26407;
    if (_5365 && (_26292 <= 0.0))
    {
        _26407 = -_26295;
    }
    else
    {
        _26407 = _26295;
    }
    float3 _5377 = fast::normalize(_387._m4.xyz);
    float3 _5383 = _387._m6.xyz - in.m_4657;
    float3 _5384 = fast::normalize(_5383);
    float3 _5389 = fast::normalize(_5377 + _5384);
    float3 _5395 = _5149 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5400 = in.m_5397.x > 0.5;
    float3 _27207;
    float _27259;
    if ((_387._m5.w > 0.5) && _5400)
    {
        float _8111;
        float _26375;
        float3 _26376;
        do
        {
            int _8103 = int(_387._m21.x);
            _8111 = dot(_387._m20.xyz, in.m_4657) + _387._m20.w;
            int _26298;
            _26298 = 0;
            for (;;)
            {
                bool _8117 = _26298 < (_8103 - 1);
                bool _8125;
                if (_8117)
                {
                    _8125 = _8111 > _387._m16[_26298];
                }
                else
                {
                    _8125 = _8117;
                }
                if (_8125)
                {
                    _26298++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8111 > _387._m16[_26298])
            {
                _26376 = float3(1.0);
                _26375 = 1.0;
                break;
            }
            float _8246;
            bool _8247;
            float _8143 = dot(_5395, _5377);
            float _8149 = sqrt(fast::max(1.0 - (_8143 * _8143), 0.0));
            float _26300;
            do
            {
                _8246 = _387._m25.z;
                _8247 = _8246 <= 0.0;
                if (_8247)
                {
                    _26300 = _387._m22.z;
                    break;
                }
                _26300 = fast::max(_387._m25.w * (length(float3(_387._m14[_26298][0].x, _387._m14[_26298][1].x, _387._m14[_26298][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                break;
            } while(false);
            float _26318;
            do
            {
                float4 _8304 = _387._m14[_26298] * float4(in.m_4657 + (_5395 * (_387._m18[_26298] * (1.0 + (_26300 * _8149)))), 1.0);
                float _8307 = _8304.x;
                bool _8308 = _8307 < 0.0;
                bool _8315;
                if (!_8308)
                {
                    _8315 = _8307 > 1.0;
                }
                else
                {
                    _8315 = _8308;
                }
                bool _8322;
                if (!_8315)
                {
                    _8322 = _8304.y < 0.0;
                }
                else
                {
                    _8322 = _8315;
                }
                bool _8329;
                if (!_8322)
                {
                    _8329 = _8304.y > 1.0;
                }
                else
                {
                    _8329 = _8322;
                }
                if (_8329)
                {
                    _26318 = 1.0;
                    break;
                }
                float2 _8342 = float2(float(_26298 & 1), float(_26298 >> 1)) * _387._m23.xy;
                float _8349 = fast::min(_8304.z, 1.0) - _387._m19[_26298];
                float2 _8372 = _8342 + (_8304.xy * _387._m23.xy);
                float2 _8385 = _387._m22.xy * 0.5;
                float4 _8398 = float4(_8342 + _8385, (_8342 + _387._m23.xy) - _8385);
                float _26316;
                do
                {
                    int _8415 = int(_8246);
                    if (_8415 > 0)
                    {
                        float2 _8449 = _387._m22.xy * _26300;
                        float _8451 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8459 = 1.0 / float(_8415);
                        float _26314;
                        float _26315;
                        float2 _26317;
                        _26317 = float2(cos(_8451), sin(_8451));
                        _26315 = 0.0;
                        _26314 = 0.0;
                        for (int _26313 = 0; _26313 < _8415; )
                        {
                            float _8470 = (float(_26313) + 0.5) * _8459;
                            float _8477 = 1.0 - (0.5 * _8470);
                            float2 _8487 = fast::clamp(_8372 + ((_26317 * sqrt(_8470)) * _8449), _8398.xy, _8398.zw);
                            _26317 = float2((_26317.x * (-0.7373688220977783203125)) - (_26317.y * 0.675490319728851318359375), (_26317.x * 0.675490319728851318359375) + (_26317.y * (-0.7373688220977783203125)));
                            _26315 += _8477;
                            _26314 += (_8477 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8487, _8349).xy, _8349));
                            _26313++;
                            continue;
                        }
                        _26316 = _26314 / _26315;
                        break;
                    }
                    float _26312;
                    do
                    {
                        int _8563 = int(_387._m22.z);
                        if (_8563 <= 0)
                        {
                            _26312 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8372, _8398.xy, _8398.zw), _8349).xy, _8349);
                            break;
                        }
                        float2 _8586 = (_8372 / _387._m22.xy) + float2(0.5);
                        float2 _8587 = floor(_8586);
                        float2 _8592 = _8586 - _8587;
                        float2 _8595 = _8587 - float2(0.5);
                        bool _8599 = _8563 == 1;
                        spvUnsafeArray<float2, 3> _8547;
                        spvUnsafeArray<float2, 3> _8548;
                        if (_8599)
                        {
                            float2 _8602 = _8592 * 2.0;
                            _8547[0] = float2(3.0) - _8602;
                            _8547[1] = float2(1.0) + _8602;
                            _8548[0] = ((float2(2.0) - _8592) / _8547[0]) - float2(1.0);
                            _8548[1] = (_8592 / _8547[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8629 = _8592 * 3.0;
                            _8547[0] = float2(4.0) - _8629;
                            _8547[1] = float2(7.0);
                            _8547[2] = float2(1.0) + _8629;
                            _8548[0] = ((float2(3.0) - (_8592 * 2.0)) / _8547[0]) - float2(2.0);
                            _8548[1] = (float2(3.0) + _8592) / _8547[1];
                            _8548[2] = (_8592 / _8547[2]) + float2(2.0);
                        }
                        int _29105 = _8599 ? 2 : 3;
                        int _26302;
                        float _26305;
                        _26305 = 0.0;
                        _26302 = 0;
                        float _26311;
                        for (; _26302 < _29105; _26305 = _26311, _26302++)
                        {
                            _26311 = _26305;
                            for (int _26308 = 0; _26308 < _29105; )
                            {
                                float2 _8691 = fast::clamp(_387._m22.xy * (_8595 + float2(_8548[_26308].x, _8548[_26302].y)), _8398.xy, _8398.zw);
                                _26311 += ((_8547[_26308].x * _8547[_26302].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8691, _8349).xy, _8349));
                                _26308++;
                                continue;
                            }
                        }
                        _26312 = _26305 * (_8599 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _26316 = _26312;
                    break;
                } while(false);
                _26318 = _26316;
                break;
            } while(false);
            float3 _26370;
            float _26373;
            if (_8111 > _387._m17[_26298])
            {
                float _8185 = (_8111 - _387._m17[_26298]) / (_387._m16[_26298] - _387._m17[_26298]);
                int _8187 = _26298 + 1;
                float3 _26371;
                float _26374;
                if (_8187 < _8103)
                {
                    float _26329;
                    do
                    {
                        if (_8247)
                        {
                            _26329 = _387._m22.z;
                            break;
                        }
                        _26329 = fast::max(_387._m25.w * (length(float3(_387._m14[_8187][0].x, _387._m14[_8187][1].x, _387._m14[_8187][2].x)) / length(float3(_387._m14[0][0].x, _387._m14[0][1].x, _387._m14[0][2].x))), fast::min(_387._m25.w, 1.0));
                        break;
                    } while(false);
                    float _26348;
                    do
                    {
                        float4 _8790 = _387._m14[_8187] * float4(in.m_4657 + (_5395 * (_387._m18[_8187] * (1.0 + (_26329 * _8149)))), 1.0);
                        float _8793 = _8790.x;
                        bool _8794 = _8793 < 0.0;
                        bool _8801;
                        if (!_8794)
                        {
                            _8801 = _8793 > 1.0;
                        }
                        else
                        {
                            _8801 = _8794;
                        }
                        bool _8808;
                        if (!_8801)
                        {
                            _8808 = _8790.y < 0.0;
                        }
                        else
                        {
                            _8808 = _8801;
                        }
                        bool _8815;
                        if (!_8808)
                        {
                            _8815 = _8790.y > 1.0;
                        }
                        else
                        {
                            _8815 = _8808;
                        }
                        if (_8815)
                        {
                            _26348 = 1.0;
                            break;
                        }
                        float2 _8828 = float2(float(_8187 & 1), float(_8187 >> 1)) * _387._m23.xy;
                        float _8835 = fast::min(_8790.z, 1.0) - _387._m19[_8187];
                        float2 _8858 = _8828 + (_8790.xy * _387._m23.xy);
                        float2 _8871 = _387._m22.xy * 0.5;
                        float4 _8884 = float4(_8828 + _8871, (_8828 + _387._m23.xy) - _8871);
                        float _26346;
                        do
                        {
                            int _8901 = int(_8246);
                            if (_8901 > 0)
                            {
                                float2 _8935 = _387._m22.xy * _26329;
                                float _8937 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8945 = 1.0 / float(_8901);
                                float _26344;
                                float _26345;
                                float2 _26347;
                                _26347 = float2(cos(_8937), sin(_8937));
                                _26345 = 0.0;
                                _26344 = 0.0;
                                for (int _26343 = 0; _26343 < _8901; )
                                {
                                    float _8956 = (float(_26343) + 0.5) * _8945;
                                    float _8963 = 1.0 - (0.5 * _8956);
                                    float2 _8973 = fast::clamp(_8858 + ((_26347 * sqrt(_8956)) * _8935), _8884.xy, _8884.zw);
                                    _26347 = float2((_26347.x * (-0.7373688220977783203125)) - (_26347.y * 0.675490319728851318359375), (_26347.x * 0.675490319728851318359375) + (_26347.y * (-0.7373688220977783203125)));
                                    _26345 += _8963;
                                    _26344 += (_8963 * spvDepthCast(_407).sample_compare(_407Smplr, float3(_8973, _8835).xy, _8835));
                                    _26343++;
                                    continue;
                                }
                                _26346 = _26344 / _26345;
                                break;
                            }
                            float _26342;
                            do
                            {
                                int _9049 = int(_387._m22.z);
                                if (_9049 <= 0)
                                {
                                    _26342 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_8858, _8884.xy, _8884.zw), _8835).xy, _8835);
                                    break;
                                }
                                float2 _9072 = (_8858 / _387._m22.xy) + float2(0.5);
                                float2 _9073 = floor(_9072);
                                float2 _9078 = _9072 - _9073;
                                float2 _9081 = _9073 - float2(0.5);
                                bool _9085 = _9049 == 1;
                                spvUnsafeArray<float2, 3> _9033;
                                spvUnsafeArray<float2, 3> _9034;
                                if (_9085)
                                {
                                    float2 _9088 = _9078 * 2.0;
                                    _9033[0] = float2(3.0) - _9088;
                                    _9033[1] = float2(1.0) + _9088;
                                    _9034[0] = ((float2(2.0) - _9078) / _9033[0]) - float2(1.0);
                                    _9034[1] = (_9078 / _9033[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9115 = _9078 * 3.0;
                                    _9033[0] = float2(4.0) - _9115;
                                    _9033[1] = float2(7.0);
                                    _9033[2] = float2(1.0) + _9115;
                                    _9034[0] = ((float2(3.0) - (_9078 * 2.0)) / _9033[0]) - float2(2.0);
                                    _9034[1] = (float2(3.0) + _9078) / _9033[1];
                                    _9034[2] = (_9078 / _9033[2]) + float2(2.0);
                                }
                                int _29107 = _9085 ? 2 : 3;
                                int _26332;
                                float _26335;
                                _26335 = 0.0;
                                _26332 = 0;
                                float _26341;
                                for (; _26332 < _29107; _26335 = _26341, _26332++)
                                {
                                    _26341 = _26335;
                                    for (int _26338 = 0; _26338 < _29107; )
                                    {
                                        float2 _9177 = fast::clamp(_387._m22.xy * (_9081 + float2(_9034[_26338].x, _9034[_26332].y)), _8884.xy, _8884.zw);
                                        _26341 += ((_9033[_26338].x * _9033[_26332].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(_9177, _8835).xy, _8835));
                                        _26338++;
                                        continue;
                                    }
                                }
                                _26342 = _26335 * (_9085 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26346 = _26342;
                            break;
                        } while(false);
                        _26348 = _26346;
                        break;
                    } while(false);
                    _26374 = mix(_26318, _26348, _8185);
                    _26371 = mix(_991[_26298], _991[_8187], float3(_8185));
                }
                else
                {
                    _26374 = mix(_26318, 1.0, _8185);
                    _26371 = _991[_26298];
                }
                _26373 = _26374;
                _26370 = _26371;
            }
            else
            {
                _26373 = _26318;
                _26370 = _991[_26298];
            }
            _26376 = select(float3(1.0), _26370, bool3(_387._m22.w > 0.5));
            _26375 = _26373;
            break;
        } while(false);
        float _27260;
        if (_26375 > 0.0)
        {
            float _26456;
            do
            {
                float _9238 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_26407, _5377));
                if ((_387._m21.y < 0.5) || (_9238 <= 0.0))
                {
                    _26456 = 1.0;
                    break;
                }
                int _9249 = int(_387._m24.w);
                int2 _9252 = int2(gl_FragCoord.xy);
                float2 _9259 = float2(_9252) / float2(float(1 << _9249));
                int2 _9263 = _9252 >> int2(_9249);
                int _9266 = int(_387._m21.y);
                float _9277 = (0.004999999888241291046142578125 * _8111) + 0.001000000047497451305389404296875;
                float _9279 = 0.100000001490116119384765625 * _8111;
                float _26434;
                float _26435;
                float _26436;
                _26436 = 0.0;
                _26435 = 255.0;
                _26434 = 0.0;
                float _26442;
                float _26447;
                float _26451;
                float _28866;
                int _26433 = -1;
                float _26443 = _9279;
                for (; _26433 <= 1; _26436 = _26447, _26435 = _28866, _26434 = _26451, _26433++, _26443 = _26442)
                {
                    _26451 = _26434;
                    _26447 = _26436;
                    _26442 = _26443;
                    _28866 = _26435;
                    float _28867;
                    float _28875;
                    float _28877;
                    float _28878;
                    for (int _26438 = -1; _26438 <= 1; _26451 = _28878, _26447 = _28877, _26442 = _28875, _26438++, _28866 = _28867)
                    {
                        int2 _9294 = _9263 + int2(_26438, _26433);
                        int _9296 = _9294.x;
                        bool _9297 = _9296 < 0;
                        bool _9304;
                        if (!_9297)
                        {
                            _9304 = _9294.y < 0;
                        }
                        else
                        {
                            _9304 = _9297;
                        }
                        bool _9312;
                        if (!_9304)
                        {
                            _9312 = _9296 >= _9266;
                        }
                        else
                        {
                            _9312 = _9304;
                        }
                        if (_9312)
                        {
                            _28878 = _26451;
                            _28877 = _26447;
                            _28875 = _26442;
                            _28867 = _28866;
                            continue;
                        }
                        float2 _9321 = fast::max(float2(1.5) - abs(_9259 - float2(_9294)), float2(0.0));
                        float _9326 = _9321.x * _9321.y;
                        int _9333 = (_9294.y * _9266) + _9296;
                        float _9341 = abs(as_type<float>(_1512._m0[_9333] & 4294967040u) - _8111);
                        bool _9344 = _9341 < _26442;
                        float _28870;
                        if (_9344)
                        {
                            _28870 = float(_1512._m0[_9333] & 255u);
                        }
                        else
                        {
                            _28870 = _28866;
                        }
                        float _29110 = _9344 ? _9341 : _26442;
                        if ((_9326 <= 0.0) || (_9341 > _9277))
                        {
                            _28878 = _26451;
                            _28877 = _26447;
                            _28875 = _29110;
                            _28867 = _28870;
                            continue;
                        }
                        _28878 = _26451 + _9326;
                        _28877 = _26447 + (_9326 * float(_1512._m0[_9333] & 255u));
                        _28875 = _29110;
                        _28867 = _28870;
                    }
                }
                float _26437;
                if (_26434 > 0.0)
                {
                    _26437 = _26436 / (255.0 * _26434);
                }
                else
                {
                    _26437 = _26435 * 0.0039215688593685626983642578125;
                }
                _26456 = mix(1.0, _26437, _9238);
                break;
            } while(false);
            _27260 = _26375 * _26456;
        }
        else
        {
            _27260 = _26375;
        }
        _27259 = _27260;
        _27207 = _26477 * _26376;
    }
    else
    {
        _27259 = 1.0;
        _27207 = _26477;
    }
    float3 _5439 = _387._m5.xyz * _387._m4.w;
    bool _5443 = _3970._m6.w > 0.5;
    float _26896;
    if (_5443)
    {
        _26896 = 1.0;
    }
    else
    {
        float4 _26895;
        if (_5040)
        {
            float4 _26789;
            if (_26140.x > 0.0)
            {
                _26789 = _4969.sample(_3627, _26159, gradient2d(_26178.xy, _26178.zw)) * _26140.x;
            }
            else
            {
                _26789 = float4(0.0);
            }
            float4 _26893;
            if (_26140.y > 0.0)
            {
                _26893 = _26789 + (_4969.sample(_3627, _26203, gradient2d(_26223.xy, _26223.zw)) * _26140.y);
            }
            else
            {
                _26893 = _26789;
            }
            float4 _26894;
            if (_26140.z > 0.0)
            {
                _26894 = _26893 + (_4969.sample(_3627, _26250, gradient2d(_26272.xy, _26272.zw)) * _26140.z);
            }
            else
            {
                _26894 = _26893;
            }
            _26895 = _26894;
        }
        else
        {
            _26895 = _4969.sample(_3627, _5036);
        }
        _26896 = 1.0 + (_3970._m4.w * (_26895.x - 1.0));
    }
    float _27003;
    if (_5153)
    {
        float4 _26935;
        if (_5040)
        {
            float4 _26921;
            if (_26140.x > 0.0)
            {
                _26921 = _5476.sample(_3627, _26159, gradient2d(_26178.xy, _26178.zw)) * _26140.x;
            }
            else
            {
                _26921 = float4(0.0);
            }
            float4 _26933;
            if (_26140.y > 0.0)
            {
                _26933 = _26921 + (_5476.sample(_3627, _26203, gradient2d(_26223.xy, _26223.zw)) * _26140.y);
            }
            else
            {
                _26933 = _26921;
            }
            float4 _26934;
            if (_26140.z > 0.0)
            {
                _26934 = _26933 + (_5476.sample(_3627, _26250, gradient2d(_26272.xy, _26272.zw)) * _26140.z);
            }
            else
            {
                _26934 = _26933;
            }
            _26935 = _26934;
        }
        else
        {
            _26935 = _5476.sample(_3627, _5036);
        }
        _27003 = (1.0 + (_3970._m4.w * (_26935.x - 1.0))) * _26949.w;
    }
    else
    {
        _27003 = _26896;
    }
    float _5495 = abs(in.m_4044.w);
    float _27362;
    if (_5495 > 0.0)
    {
        _27362 = _27003 * fast::min(_5495, 1.0);
    }
    else
    {
        _27362 = _27003;
    }
    float3 _28342;
    if (!_5347)
    {
        float _5511 = dot(_26407, _5377);
        float3 _28172;
        if (_387._m29.x > 0.5)
        {
            float _9573 = (_387._m29.z * _26407.x) - (_387._m29.w * _26407.z);
            float _9586 = (_387._m29.w * _26407.x) + (_387._m29.z * _26407.z);
            float _9604 = 1.09254801273345947265625 * _9573;
            spvUnsafeArray<float, 9> _24461 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26407.y, 0.48860299587249755859375 * _9586, 0.48860299587249755859375 * _9573, _9604 * _26407.y, (1.09254801273345947265625 * _26407.y) * _9586, 0.3153919875621795654296875 * (((3.0 * _9586) * _9586) - 1.0), _9604 * _9586, 0.546274006366729736328125 * ((_9573 * _9573) - (_26407.y * _26407.y)) });
            spvUnsafeArray<float, 9> _9518 = _24461;
            float3 _28171;
            _28171 = float3(0.0);
            for (int _28170 = 0; _28170 < 9; )
            {
                _28171 += (_3625.read(uint2((int2(496, 256) + int2(_28170, 0))), 0).xyz * _9518[_28170]);
                _28170++;
                continue;
            }
            _28172 = fast::max(_28171, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28172 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26407.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _5561 = (_27207 * ((_28172 * _27362) + ((_5439 * fast::max(_5511, 0.0)) * _27259))) + ((_5439 * ((powr(fast::max(dot(_26407, _5389), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5511))) * _27259);
        float3 _28301;
        float3 _28331;
        if (_387._m34.y > 0.5)
        {
            int _9781 = int(_387._m34.y);
            int _9784 = int(_387._m34.x);
            float3 _28182;
            _28182 = _28172;
            float3 _28935;
            for (int _28181 = 0; _28181 < _9781; _28182 = _28935, _28181++)
            {
                int _9796 = 8 * (_9784 + _28181);
                float4 _10005 = as_type<float4>(_2380._m0[_9796 + 3]);
                float4 _10049 = as_type<float4>(_2380._m0[_9796]);
                float4 _10055 = as_type<float4>(_2380._m0[_9796 + 1]);
                float4 _10061 = as_type<float4>(_2380._m0[_9796 + 2]);
                float3 _10023 = _10049.xyz;
                float _10027 = _10049.w;
                float3 _10030 = _10055.xyz;
                float _10034 = _10055.w;
                float3 _10037 = _10061.xyz;
                float _10041 = _10061.w;
                float3 _10043 = float3(dot(_10023, in.m_4657) + _10027, dot(_10030, in.m_4657) + _10034, dot(_10037, in.m_4657) + _10041);
                float3 _9805 = _10005.xyz;
                float _9807 = _10005.w;
                float _28859;
                do
                {
                    float3 _10073 = _9805 - abs(_10043);
                    float _10081 = fast::min(_10073.x, fast::min(_10073.y, _10073.z));
                    if (_10081 <= 0.0)
                    {
                        _28859 = 0.0;
                        break;
                    }
                    if (_9807 <= 0.0)
                    {
                        _28859 = 1.0;
                        break;
                    }
                    float _10093 = fast::min(_10081 / _9807, 1.0);
                    _28859 = (_10093 * _10093) * (3.0 - (2.0 * _10093));
                    break;
                } while(false);
                if (_28859 <= 0.0)
                {
                    _28935 = _28182;
                    continue;
                }
                float3 _9816 = as_type<float4>(_2380._m0[_9796 + 4]).xyz;
                float4 _10114 = as_type<float4>(_2380._m0[_9796 + 5]);
                int _10120 = int(((device uint*)&_2380._m0[_9796 + 6])[0u]);
                float _10130 = dot(_10023, _26407);
                float _10136 = dot(_10030, _26407);
                float _10142 = dot(_10037, _26407);
                float3 _10143 = float3(_10130, _10136, _10142);
                float3 _9836 = (in.m_4657 + (_26407 * _10114.x)) + (_5384 * _10114.y);
                float3 _9855 = fast::clamp((((float3(dot(_10023, _9836) + _10027, dot(_10030, _9836) + _10034, dot(_10037, _9836) + _10041) + _9805) / fast::max(_9805 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9816) - float3(0.5), float3(0.0), _9816 - float3(1.0));
                int3 _9857 = int3(_9816);
                int3 _9864 = min(int3(_9855), max((_9857 - int3(2)), int3(0)));
                float3 _9868 = _9855 - float3(_9864);
                float _10223 = 0.48860299587249755859375 * _10136;
                float _10226 = 0.48860299587249755859375 * _10142;
                float _10229 = 0.48860299587249755859375 * _10130;
                float _10234 = 1.09254801273345947265625 * _10130;
                float _10237 = _10234 * _10136;
                float _10243 = (1.09254801273345947265625 * _10136) * _10142;
                float _10251 = 0.3153919875621795654296875 * (((3.0 * _10142) * _10142) - 1.0);
                float _10257 = _10234 * _10142;
                float _10271 = 0.546274006366729736328125 * ((_10130 * _10130) - (_10136 * _10136));
                int3 _10290 = _9857 - int3(1);
                int3 _10291 = min(_9864, _10290);
                int _10296 = _9857.x;
                int _10300 = _9857.y;
                int _10308 = _10120 + ((_10291.x + (_10296 * (_10291.y + (_10300 * _10291.z)))) * 4);
                float3 _10311 = float3(1.0) - _9868;
                float3 _10329 = (((((float3(_10291) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _10339 = dot(_10329 * rsqrt(fast::max(dot(_10329, _10329), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                float _10342 = _10311.x;
                float _10344 = _10311.y;
                float _10345 = _10342 * _10344;
                float _10347 = _10311.z;
                int _10371 = _10308 + 3;
                float _10357 = ((_10345 * _10347) * ((0.25 * (_10339 * _10339)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10371])[1u])).y > 0.5);
                int _10401 = _10308 + 1;
                int _10405 = _10308 + 2;
                float2 _10417 = float2(as_type<half2>(_2380._m0[_10308].y));
                float2 _10426 = float2(as_type<half2>(_2380._m0[_10401].x));
                float2 _10435 = float2(as_type<half2>(_2380._m0[_10401].w));
                float2 _10444 = float2(as_type<half2>(_2380._m0[_10405].z));
                float3 _10532 = (((((((float3(float2(as_type<half2>(_2380._m0[_10308].x)), _10417.x) * 0.2820949852466583251953125) + (float3(_10417.y, float2(as_type<half2>(_2380._m0[_10308].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_10308].w)), _10426.x) * _10226)) + (float3(_10426.y, float2(as_type<half2>(_2380._m0[_10401].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_10401].z)), _10435.x) * _10237)) + (float3(_10435.y, float2(as_type<half2>(_2380._m0[_10405].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_10405].y)), _10444.x) * _10251)) + (float3(_10444.y, float2(as_type<half2>(_2380._m0[_10405].w))) * _10257);
                int3 _10560 = min((_9864 + int3(1, 0, 0)), _10290);
                int _10577 = _10120 + ((_10560.x + (_10296 * (_10560.y + (_10300 * _10560.z)))) * 4);
                float3 _10598 = (((((float3(_10560) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _10608 = dot(_10598 * rsqrt(fast::max(dot(_10598, _10598), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                float _10614 = _9868.x * _10344;
                int _10640 = _10577 + 3;
                float _10626 = ((_10614 * _10347) * ((0.25 * (_10608 * _10608)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10640])[1u])).y > 0.5);
                int _10670 = _10577 + 1;
                int _10674 = _10577 + 2;
                float2 _10686 = float2(as_type<half2>(_2380._m0[_10577].y));
                float2 _10695 = float2(as_type<half2>(_2380._m0[_10670].x));
                float2 _10704 = float2(as_type<half2>(_2380._m0[_10670].w));
                float2 _10713 = float2(as_type<half2>(_2380._m0[_10674].z));
                float3 _10801 = (((((((float3(float2(as_type<half2>(_2380._m0[_10577].x)), _10686.x) * 0.2820949852466583251953125) + (float3(_10686.y, float2(as_type<half2>(_2380._m0[_10577].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_10577].w)), _10695.x) * _10226)) + (float3(_10695.y, float2(as_type<half2>(_2380._m0[_10670].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_10670].z)), _10704.x) * _10237)) + (float3(_10704.y, float2(as_type<half2>(_2380._m0[_10674].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_10674].y)), _10713.x) * _10251)) + (float3(_10713.y, float2(as_type<half2>(_2380._m0[_10674].w))) * _10257);
                int3 _10829 = min((_9864 + int3(0, 1, 0)), _10290);
                int _10846 = _10120 + ((_10829.x + (_10296 * (_10829.y + (_10300 * _10829.z)))) * 4);
                float3 _10867 = (((((float3(_10829) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _10877 = dot(_10867 * rsqrt(fast::max(dot(_10867, _10867), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                float _10883 = _10342 * _9868.y;
                int _10909 = _10846 + 3;
                float _10895 = ((_10883 * _10347) * ((0.25 * (_10877 * _10877)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_10909])[1u])).y > 0.5);
                int _10939 = _10846 + 1;
                int _10943 = _10846 + 2;
                float2 _10955 = float2(as_type<half2>(_2380._m0[_10846].y));
                float2 _10964 = float2(as_type<half2>(_2380._m0[_10939].x));
                float2 _10973 = float2(as_type<half2>(_2380._m0[_10939].w));
                float2 _10982 = float2(as_type<half2>(_2380._m0[_10943].z));
                float3 _11070 = (((((((float3(float2(as_type<half2>(_2380._m0[_10846].x)), _10955.x) * 0.2820949852466583251953125) + (float3(_10955.y, float2(as_type<half2>(_2380._m0[_10846].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_10846].w)), _10964.x) * _10226)) + (float3(_10964.y, float2(as_type<half2>(_2380._m0[_10939].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_10939].z)), _10973.x) * _10237)) + (float3(_10973.y, float2(as_type<half2>(_2380._m0[_10943].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_10943].y)), _10982.x) * _10251)) + (float3(_10982.y, float2(as_type<half2>(_2380._m0[_10943].w))) * _10257);
                int3 _11098 = min((_9864 + int3(1, 1, 0)), _10290);
                int _11115 = _10120 + ((_11098.x + (_10296 * (_11098.y + (_10300 * _11098.z)))) * 4);
                float3 _11136 = (((((float3(_11098) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _11146 = dot(_11136 * rsqrt(fast::max(dot(_11136, _11136), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                float _11152 = _9868.x * _9868.y;
                int _11178 = _11115 + 3;
                float _11164 = ((_11152 * _10347) * ((0.25 * (_11146 * _11146)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11178])[1u])).y > 0.5);
                int _11208 = _11115 + 1;
                int _11212 = _11115 + 2;
                float2 _11224 = float2(as_type<half2>(_2380._m0[_11115].y));
                float2 _11233 = float2(as_type<half2>(_2380._m0[_11208].x));
                float2 _11242 = float2(as_type<half2>(_2380._m0[_11208].w));
                float2 _11251 = float2(as_type<half2>(_2380._m0[_11212].z));
                float3 _11339 = (((((((float3(float2(as_type<half2>(_2380._m0[_11115].x)), _11224.x) * 0.2820949852466583251953125) + (float3(_11224.y, float2(as_type<half2>(_2380._m0[_11115].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_11115].w)), _11233.x) * _10226)) + (float3(_11233.y, float2(as_type<half2>(_2380._m0[_11208].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_11208].z)), _11242.x) * _10237)) + (float3(_11242.y, float2(as_type<half2>(_2380._m0[_11212].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_11212].y)), _11251.x) * _10251)) + (float3(_11251.y, float2(as_type<half2>(_2380._m0[_11212].w))) * _10257);
                int3 _11367 = min((_9864 + int3(0, 0, 1)), _10290);
                int _11384 = _10120 + ((_11367.x + (_10296 * (_11367.y + (_10300 * _11367.z)))) * 4);
                float3 _11405 = (((((float3(_11367) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _11415 = dot(_11405 * rsqrt(fast::max(dot(_11405, _11405), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                int _11447 = _11384 + 3;
                float _11433 = ((_10345 * _9868.z) * ((0.25 * (_11415 * _11415)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11447])[1u])).y > 0.5);
                int _11477 = _11384 + 1;
                int _11481 = _11384 + 2;
                float2 _11493 = float2(as_type<half2>(_2380._m0[_11384].y));
                float2 _11502 = float2(as_type<half2>(_2380._m0[_11477].x));
                float2 _11511 = float2(as_type<half2>(_2380._m0[_11477].w));
                float2 _11520 = float2(as_type<half2>(_2380._m0[_11481].z));
                float3 _11608 = (((((((float3(float2(as_type<half2>(_2380._m0[_11384].x)), _11493.x) * 0.2820949852466583251953125) + (float3(_11493.y, float2(as_type<half2>(_2380._m0[_11384].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_11384].w)), _11502.x) * _10226)) + (float3(_11502.y, float2(as_type<half2>(_2380._m0[_11477].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_11477].z)), _11511.x) * _10237)) + (float3(_11511.y, float2(as_type<half2>(_2380._m0[_11481].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_11481].y)), _11520.x) * _10251)) + (float3(_11520.y, float2(as_type<half2>(_2380._m0[_11481].w))) * _10257);
                float4 _9935 = (((float4((_10532 + (float3(float2(as_type<half2>(_2380._m0[_10371].x)), float2(as_type<half2>(_2380._m0[_10371].y)).x) * _10271)) * _10357, _10357) + float4((_10801 + (float3(float2(as_type<half2>(_2380._m0[_10640].x)), float2(as_type<half2>(_2380._m0[_10640].y)).x) * _10271)) * _10626, _10626)) + float4((_11070 + (float3(float2(as_type<half2>(_2380._m0[_10909].x)), float2(as_type<half2>(_2380._m0[_10909].y)).x) * _10271)) * _10895, _10895)) + float4((_11339 + (float3(float2(as_type<half2>(_2380._m0[_11178].x)), float2(as_type<half2>(_2380._m0[_11178].y)).x) * _10271)) * _11164, _11164)) + float4((_11608 + (float3(float2(as_type<half2>(_2380._m0[_11447].x)), float2(as_type<half2>(_2380._m0[_11447].y)).x) * _10271)) * _11433, _11433);
                int3 _11636 = min((_9864 + int3(1, 0, 1)), _10290);
                int _11653 = _10120 + ((_11636.x + (_10296 * (_11636.y + (_10300 * _11636.z)))) * 4);
                float3 _11674 = (((((float3(_11636) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _11684 = dot(_11674 * rsqrt(fast::max(dot(_11674, _11674), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                int _11716 = _11653 + 3;
                float _11702 = ((_10614 * _9868.z) * ((0.25 * (_11684 * _11684)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11716])[1u])).y > 0.5);
                int _11746 = _11653 + 1;
                int _11750 = _11653 + 2;
                float2 _11762 = float2(as_type<half2>(_2380._m0[_11653].y));
                float2 _11771 = float2(as_type<half2>(_2380._m0[_11746].x));
                float2 _11780 = float2(as_type<half2>(_2380._m0[_11746].w));
                float2 _11789 = float2(as_type<half2>(_2380._m0[_11750].z));
                float3 _11877 = (((((((float3(float2(as_type<half2>(_2380._m0[_11653].x)), _11762.x) * 0.2820949852466583251953125) + (float3(_11762.y, float2(as_type<half2>(_2380._m0[_11653].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_11653].w)), _11771.x) * _10226)) + (float3(_11771.y, float2(as_type<half2>(_2380._m0[_11746].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_11746].z)), _11780.x) * _10237)) + (float3(_11780.y, float2(as_type<half2>(_2380._m0[_11750].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_11750].y)), _11789.x) * _10251)) + (float3(_11789.y, float2(as_type<half2>(_2380._m0[_11750].w))) * _10257);
                int3 _11905 = min((_9864 + int3(0, 1, 1)), _10290);
                int _11922 = _10120 + ((_11905.x + (_10296 * (_11905.y + (_10300 * _11905.z)))) * 4);
                float3 _11943 = (((((float3(_11905) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _11953 = dot(_11943 * rsqrt(fast::max(dot(_11943, _11943), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                int _11985 = _11922 + 3;
                float _11971 = ((_10883 * _9868.z) * ((0.25 * (_11953 * _11953)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_11985])[1u])).y > 0.5);
                int _12015 = _11922 + 1;
                int _12019 = _11922 + 2;
                float2 _12031 = float2(as_type<half2>(_2380._m0[_11922].y));
                float2 _12040 = float2(as_type<half2>(_2380._m0[_12015].x));
                float2 _12049 = float2(as_type<half2>(_2380._m0[_12015].w));
                float2 _12058 = float2(as_type<half2>(_2380._m0[_12019].z));
                float3 _12146 = (((((((float3(float2(as_type<half2>(_2380._m0[_11922].x)), _12031.x) * 0.2820949852466583251953125) + (float3(_12031.y, float2(as_type<half2>(_2380._m0[_11922].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_11922].w)), _12040.x) * _10226)) + (float3(_12040.y, float2(as_type<half2>(_2380._m0[_12015].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_12015].z)), _12049.x) * _10237)) + (float3(_12049.y, float2(as_type<half2>(_2380._m0[_12019].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_12019].y)), _12058.x) * _10251)) + (float3(_12058.y, float2(as_type<half2>(_2380._m0[_12019].w))) * _10257);
                int3 _12174 = min((_9864 + int3(1)), _10290);
                int _12191 = _10120 + ((_12174.x + (_10296 * (_12174.y + (_10300 * _12174.z)))) * 4);
                float3 _12212 = (((((float3(_12174) + float3(0.5)) / _9816) * _9805) * 2.0) - _9805) - _10043;
                float _12222 = dot(_12212 * rsqrt(fast::max(dot(_12212, _12212), 1.0000000133514319600180897396058e-10)), _10143) + 1.0;
                int _12254 = _12191 + 3;
                float _12240 = ((_11152 * _9868.z) * ((0.25 * (_12222 * _12222)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_12254])[1u])).y > 0.5);
                int _12284 = _12191 + 1;
                int _12288 = _12191 + 2;
                float2 _12300 = float2(as_type<half2>(_2380._m0[_12191].y));
                float2 _12309 = float2(as_type<half2>(_2380._m0[_12284].x));
                float2 _12318 = float2(as_type<half2>(_2380._m0[_12284].w));
                float2 _12327 = float2(as_type<half2>(_2380._m0[_12288].z));
                float3 _12415 = (((((((float3(float2(as_type<half2>(_2380._m0[_12191].x)), _12300.x) * 0.2820949852466583251953125) + (float3(_12300.y, float2(as_type<half2>(_2380._m0[_12191].z))) * _10223)) + (float3(float2(as_type<half2>(_2380._m0[_12191].w)), _12309.x) * _10226)) + (float3(_12309.y, float2(as_type<half2>(_2380._m0[_12284].y))) * _10229)) + (float3(float2(as_type<half2>(_2380._m0[_12284].z)), _12318.x) * _10237)) + (float3(_12318.y, float2(as_type<half2>(_2380._m0[_12288].x))) * _10243)) + (float3(float2(as_type<half2>(_2380._m0[_12288].y)), _12327.x) * _10251)) + (float3(_12327.y, float2(as_type<half2>(_2380._m0[_12288].w))) * _10257);
                float4 _9974 = ((_9935 + float4((_11877 + (float3(float2(as_type<half2>(_2380._m0[_11716].x)), float2(as_type<half2>(_2380._m0[_11716].y)).x) * _10271)) * _11702, _11702)) + float4((_12146 + (float3(float2(as_type<half2>(_2380._m0[_11985].x)), float2(as_type<half2>(_2380._m0[_11985].y)).x) * _10271)) * _11971, _11971)) + float4((_12415 + (float3(float2(as_type<half2>(_2380._m0[_12254].x)), float2(as_type<half2>(_2380._m0[_12254].y)).x) * _10271)) * _12240, _12240);
                float _9978 = _9974.w;
                float3 _28936;
                if (_9978 > 9.9999997473787516355514526367188e-06)
                {
                    _28936 = mix(_28182, (fast::max(_9974.xyz, float3(0.0)) / float3(_9978)) * _10114.z, float3(_28859));
                }
                else
                {
                    _28936 = _28182;
                }
                _28935 = _28936;
            }
            _28331 = _5561 + ((_27207 * (_28182 - _28172)) * _27362);
            _28301 = _28182;
        }
        else
        {
            _28331 = _5561;
            _28301 = _28172;
        }
        bool _28228;
        float _28251;
        float3 _28260;
        float _28279;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _28279 = 1.0;
                _28260 = float3(0.0);
                _28251 = 1.0;
                _28228 = false;
                break;
            }
            int _12476 = int(_387._m35.x);
            int _12479 = int(_387._m35.y);
            int _12482 = _12476 * _12479;
            int _12739 = int(_387._m35.w + 0.5);
            float _12492 = float(1 << int(_387._m35.z));
            float2 _12494 = float2(int2(gl_FragCoord.xy)) / float2(_12492);
            int2 _12497 = int2(floor(_12494));
            float2 _12501 = _12494 - float2(_12497);
            float _12507 = length(_5383);
            float _12512 = fwidth(_12507);
            float _12520 = ((0.00999999977648258209228515625 * _12507) + 0.00999999977648258209228515625) + ((1.5 * _12512) * _12492);
            float _28187;
            float _28188;
            float3 _28191;
            float _28194;
            _28194 = 0.0;
            _28191 = float3(0.0);
            _28188 = 0.0;
            _28187 = 0.0;
            float _28946;
            float _28951;
            float3 _28960;
            float _28963;
            for (int _28186 = 0; _28186 < 4; _28194 = _28963, _28191 = _28960, _28188 = _28951, _28187 = _28946, _28186++)
            {
                int2 _12530 = int2(_28186 & 1, _28186 >> 1);
                int2 _12539 = min((_12497 + _12530), int2(_12476 - 1, _12479 - 1));
                int _12546 = (_12539.y * _12476) + _12539.x;
                if (abs(as_type<float>(_1774._m0[_12546] & 4294967040u) - _12507) > _12520)
                {
                    _28963 = _28194;
                    _28960 = _28191;
                    _28951 = _28188;
                    _28946 = _28187;
                    continue;
                }
                float2 _12565 = mix(float2(1.0) - _12501, _12501, float2(_12530));
                float _12571 = fast::max(_12565.x * _12565.y, 0.00999999977648258209228515625);
                float3 _28962;
                float _28965;
                if ((_12739 & 2) != 0)
                {
                    int _12606 = (2 * _12482) + _12546;
                    _28965 = _28194 + (_12571 * as_type<float>(_1774._m0[(3 * _12482) + _12546]));
                    _28962 = _28191 + ((float3(float(_1774._m0[_12606] & 511u), float((_1774._m0[_12606] >> uint(9)) & 511u), float((_1774._m0[_12606] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_12606] >> uint(27)) - 24))) * _12571);
                }
                else
                {
                    _28965 = _28194;
                    _28962 = _28191;
                }
                _28963 = _28965;
                _28960 = _28962;
                _28951 = _28188 + (_12571 * float(_1774._m0[_12546] & 255u));
                _28946 = _28187 + _12571;
            }
            if (_28187 < 9.9999997473787516355514526367188e-05)
            {
                _28279 = 1.0;
                _28260 = float3(0.0);
                _28251 = 1.0;
                _28228 = false;
                break;
            }
            _28279 = _28188 / (255.0 * _28187);
            _28260 = _28191 / float3(_28187);
            _28251 = _28194 / _28187;
            _28228 = true;
            break;
        } while(false);
        float3 _28344;
        if (_28228)
        {
            float3 _28312;
            do
            {
                int _12904 = int(_387._m35.w + 0.5);
                float3 _28311;
                if ((_12904 & 1) != 0)
                {
                    _28311 = fast::max(float3(_28279), ((((((_27207 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _28279) + ((_27207 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _28279) + ((_27207 * 2.755199909210205078125) + float3(0.69029998779296875))) * _28279);
                }
                else
                {
                    _28311 = float3(1.0);
                }
                float3 _12878 = _28301 * _28311;
                if ((_12904 & 2) == 0)
                {
                    _28312 = _12878;
                    break;
                }
                _28312 = mix(_12878, _28260 + (_12878 * _28251), float3(_387._m36.y));
                break;
            } while(false);
            _28344 = _28331 + ((_27207 * (_28312 - _28301)) * _27362);
        }
        else
        {
            _28344 = _28331;
        }
        float3 _28343;
        if (_387._m13.w > 0.5)
        {
            float2 _12963 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _12991 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _12963.y) * _387._m13.x) + _12963.x);
            uint _12993 = _12991 >> uint(2);
            uint _12995 = _12991 & 3u;
            uint _12999 = _4784._m0[_12993][_12995] & 65535u;
            uint _13001 = _4784._m0[_12993][_12995] >> uint(16);
            float3 _28345;
            _28345 = _28344;
            float3 _5689;
            spvUnsafeArray<float2, 3> _13565;
            spvUnsafeArray<float2, 3> _13566;
            spvUnsafeArray<float2, 3> _13928;
            spvUnsafeArray<float2, 3> _13929;
            for (uint _28341 = _12999; _28341 < (_12999 + _13001); _28345 = _5689, _28341++)
            {
                uint _13007 = _28341 / 3u;
                uint _13020 = (_4805._m0[_13007 >> uint(2)][_13007 & 3u] >> ((_28341 - (_13007 * 3u)) * 10u)) & 1023u;
                float3 _13037 = _4650._m0[_13020].xyz - in.m_4657;
                float _13040 = dot(_13037, _13037);
                float _13044 = _13040 * _4650._m0[_13020].w;
                float _13049 = fast::clamp(1.0 - (_13044 * _13044), 0.0, 1.0);
                float3 _13054 = _13037 * rsqrt(fast::max(_13040, 9.9999999392252902907785028219223e-09));
                float _13072 = fast::clamp((dot(-_13054, _4692._m0[_13020].xyz) * _4684._m0[_13020].w) + _4692._m0[_13020].w, 0.0, 1.0);
                float3 _13085 = _4684._m0[_13020].xyz * ((((_13049 * _13049) * _13072) * _13072) / fast::max(_13040, 9.9999997473787516355514526367188e-05));
                float3 _28816;
                if (_5400)
                {
                    float _28753;
                    do
                    {
                        uint _13123 = uint(_387._m21.z);
                        if (_13020 < _13123)
                        {
                            float _13145 = _387._m26[_13020].z * fast::max((_387._m15[_13020] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _13169 = _387._m15[_13020] * float4((in.m_4657 + (_5395 * (_13145 * _387._m25.x))) + (_13054 * (_13145 * _387._m25.y)), 1.0);
                            float _13171 = _13169.w;
                            if (_13171 <= 0.0)
                            {
                                _28753 = 1.0;
                                break;
                            }
                            float3 _13180 = _13169.xyz / float3(_13171);
                            float _13182 = _13180.x;
                            bool _13183 = _13182 < 0.0;
                            bool _13190;
                            if (!_13183)
                            {
                                _13190 = _13182 > 1.0;
                            }
                            else
                            {
                                _13190 = _13183;
                            }
                            bool _13197;
                            if (!_13190)
                            {
                                _13197 = _13180.y < 0.0;
                            }
                            else
                            {
                                _13197 = _13190;
                            }
                            bool _13204;
                            if (!_13197)
                            {
                                _13204 = _13180.y > 1.0;
                            }
                            else
                            {
                                _13204 = _13197;
                            }
                            bool _13211;
                            if (!_13204)
                            {
                                _13211 = _13180.z > 1.0;
                            }
                            else
                            {
                                _13211 = _13204;
                            }
                            if (_13211)
                            {
                                _28753 = 1.0;
                                break;
                            }
                            float _13217 = _13180.z;
                            float2 _13390 = _387._m26[_13020].xy + (_13180.xy * _387._m23.zw);
                            float2 _13403 = _387._m22.xy * 0.5;
                            float4 _13416 = float4(_387._m26[_13020].xy + _13403, (_387._m26[_13020].xy + _387._m23.zw) - _13403);
                            float _28751;
                            do
                            {
                                int _13433 = int(_387._m25.z);
                                if (_13433 > 0)
                                {
                                    float2 _13467 = _387._m22.xy * _387._m25.w;
                                    float _13469 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _13477 = 1.0 / float(_13433);
                                    float _28749;
                                    float _28750;
                                    float2 _28752;
                                    _28752 = float2(cos(_13469), sin(_13469));
                                    _28750 = 0.0;
                                    _28749 = 0.0;
                                    for (int _28748 = 0; _28748 < _13433; )
                                    {
                                        float _13488 = (float(_28748) + 0.5) * _13477;
                                        float2 _13492 = _28752 * sqrt(_13488);
                                        float _13495 = 1.0 - (0.5 * _13488);
                                        _28752 = float2((_28752.x * (-0.7373688220977783203125)) - (_28752.y * 0.675490319728851318359375), (_28752.x * 0.675490319728851318359375) + (_28752.y * (-0.7373688220977783203125)));
                                        _28750 += _13495;
                                        _28749 += (_13495 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13390 + (_13492 * _13467), _13416.xy, _13416.zw), _13217).xy, _13217));
                                        _28748++;
                                        continue;
                                    }
                                    _28751 = _28749 / _28750;
                                    break;
                                }
                                float _28747;
                                do
                                {
                                    int _13581 = int(_387._m22.z);
                                    if (_13581 <= 0)
                                    {
                                        float2 _13591 = fast::clamp(_13390, _13416.xy, _13416.zw);
                                        _28747 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_13591, _13217).xy, _13217);
                                        break;
                                    }
                                    float2 _13604 = (_13390 / _387._m22.xy) + float2(0.5);
                                    float2 _13605 = floor(_13604);
                                    float2 _13610 = _13604 - _13605;
                                    float2 _13613 = _13605 - float2(0.5);
                                    bool _13617 = _13581 == 1;
                                    if (_13617)
                                    {
                                        float2 _13620 = _13610 * 2.0;
                                        _13565[0] = float2(3.0) - _13620;
                                        _13565[1] = float2(1.0) + _13620;
                                        _13566[0] = ((float2(2.0) - _13610) / _13565[0]) - float2(1.0);
                                        _13566[1] = (_13610 / _13565[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _13647 = _13610 * 3.0;
                                        _13565[0] = float2(4.0) - _13647;
                                        _13565[1] = float2(7.0);
                                        _13565[2] = float2(1.0) + _13647;
                                        _13566[0] = ((float2(3.0) - (_13610 * 2.0)) / _13565[0]) - float2(2.0);
                                        _13566[1] = (float2(3.0) + _13610) / _13565[1];
                                        _13566[2] = (_13610 / _13565[2]) + float2(2.0);
                                    }
                                    int _29112 = _13617 ? 2 : 3;
                                    int _28737;
                                    float _28740;
                                    _28740 = 0.0;
                                    _28737 = 0;
                                    float _28746;
                                    for (; _28737 < _29112; _28740 = _28746, _28737++)
                                    {
                                        _28746 = _28740;
                                        for (int _28743 = 0; _28743 < _29112; )
                                        {
                                            _28746 += ((_13565[_28743].x * _13565[_28737].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13613 + float2(_13566[_28743].x, _13566[_28737].y)), _13416.xy, _13416.zw), _13217).xy, _13217));
                                            _28743++;
                                            continue;
                                        }
                                    }
                                    _28747 = _28740 * (_13617 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _28751 = _28747;
                                break;
                            } while(false);
                            _28753 = _28751;
                            break;
                        }
                        uint _13229 = _13020 - _13123;
                        if (_13229 >= uint(_387._m21.w))
                        {
                            _28753 = 1.0;
                            break;
                        }
                        float _13250 = _387._m27[_13229].w * length(in.m_4657 - _387._m27[_13229].xyz);
                        float3 _13268 = ((in.m_4657 + (_5395 * (_13250 * _387._m25.x))) + (_13054 * (_13250 * _387._m25.y))) - _387._m27[_13229].xyz;
                        float3 _13270 = abs(_13268);
                        float _13272 = _13270.x;
                        float _13274 = _13270.y;
                        bool _13275 = _13272 >= _13274;
                        bool _13283;
                        if (_13275)
                        {
                            _13283 = _13272 >= _13270.z;
                        }
                        else
                        {
                            _13283 = _13275;
                        }
                        float _28717;
                        int _28719;
                        if (_13283)
                        {
                            _28719 = (_13268.x > 0.0) ? 0 : 1;
                            _28717 = _13272;
                        }
                        else
                        {
                            float _13295 = _13270.z;
                            bool _13296 = _13274 >= _13295;
                            int _28720;
                            if (_13296)
                            {
                                _28720 = (_13268.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _28720 = (_13268.z > 0.0) ? 4 : 5;
                            }
                            _28719 = _28720;
                            _28717 = _13296 ? _13274 : _13295;
                        }
                        if (_28717 <= 0.0)
                        {
                            _28753 = 1.0;
                            break;
                        }
                        float2 _13333 = float2(dot(_13268, _1308[_28719]), dot(_13268, _1317[_28719])) / float2(_28717 * _387._m24.z);
                        float _13340 = _387._m28[_13229].z + (_387._m28[_13229].w / _28717);
                        if (_13340 > 1.0)
                        {
                            _28753 = 1.0;
                            break;
                        }
                        float2 _13358 = _387._m28[_13229].xy + (float2(float(spvSMod(_28719, 3)), float(_28719 / 3)) * _387._m24.xy);
                        float2 _13753 = _13358 + (float2(0.5 + (0.5 * _13333.x), 0.5 - (0.5 * _13333.y)) * _387._m24.xy);
                        float2 _13766 = _387._m22.xy * 0.5;
                        float4 _13779 = float4(_13358 + _13766, (_13358 + _387._m24.xy) - _13766);
                        float _28735;
                        do
                        {
                            int _13796 = int(_387._m25.z);
                            if (_13796 > 0)
                            {
                                float2 _13830 = _387._m22.xy * _387._m25.w;
                                float _13832 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _13840 = 1.0 / float(_13796);
                                float _28733;
                                float _28734;
                                float2 _28736;
                                _28736 = float2(cos(_13832), sin(_13832));
                                _28734 = 0.0;
                                _28733 = 0.0;
                                for (int _28732 = 0; _28732 < _13796; )
                                {
                                    float _13851 = (float(_28732) + 0.5) * _13840;
                                    float2 _13855 = _28736 * sqrt(_13851);
                                    float _13858 = 1.0 - (0.5 * _13851);
                                    _28736 = float2((_28736.x * (-0.7373688220977783203125)) - (_28736.y * 0.675490319728851318359375), (_28736.x * 0.675490319728851318359375) + (_28736.y * (-0.7373688220977783203125)));
                                    _28734 += _13858;
                                    _28733 += (_13858 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13753 + (_13855 * _13830), _13779.xy, _13779.zw), _13340).xy, _13340));
                                    _28732++;
                                    continue;
                                }
                                _28735 = _28733 / _28734;
                                break;
                            }
                            float _28731;
                            do
                            {
                                int _13944 = int(_387._m22.z);
                                if (_13944 <= 0)
                                {
                                    _28731 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_13753, _13779.xy, _13779.zw), _13340).xy, _13340);
                                    break;
                                }
                                float2 _13967 = (_13753 / _387._m22.xy) + float2(0.5);
                                float2 _13968 = floor(_13967);
                                float2 _13973 = _13967 - _13968;
                                float2 _13976 = _13968 - float2(0.5);
                                bool _13980 = _13944 == 1;
                                if (_13980)
                                {
                                    float2 _13983 = _13973 * 2.0;
                                    _13928[0] = float2(3.0) - _13983;
                                    _13928[1] = float2(1.0) + _13983;
                                    _13929[0] = ((float2(2.0) - _13973) / _13928[0]) - float2(1.0);
                                    _13929[1] = (_13973 / _13928[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14010 = _13973 * 3.0;
                                    _13928[0] = float2(4.0) - _14010;
                                    _13928[1] = float2(7.0);
                                    _13928[2] = float2(1.0) + _14010;
                                    _13929[0] = ((float2(3.0) - (_13973 * 2.0)) / _13928[0]) - float2(2.0);
                                    _13929[1] = (float2(3.0) + _13973) / _13928[1];
                                    _13929[2] = (_13973 / _13928[2]) + float2(2.0);
                                }
                                int _29115 = _13980 ? 2 : 3;
                                int _28721;
                                float _28724;
                                _28724 = 0.0;
                                _28721 = 0;
                                float _28730;
                                for (; _28721 < _29115; _28724 = _28730, _28721++)
                                {
                                    _28730 = _28724;
                                    for (int _28727 = 0; _28727 < _29115; )
                                    {
                                        _28730 += ((_13928[_28727].x * _13928[_28721].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_13976 + float2(_13929[_28727].x, _13929[_28721].y)), _13779.xy, _13779.zw), _13340).xy, _13340));
                                        _28727++;
                                        continue;
                                    }
                                }
                                _28731 = _28724 * (_13980 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _28735 = _28731;
                            break;
                        } while(false);
                        _28753 = _28735;
                        break;
                    } while(false);
                    _28816 = _13085 * _28753;
                }
                else
                {
                    _28816 = _13085;
                }
                float _5660 = dot(_26407, _13054);
                _5689 = _28345 + (((_27207 * fast::max(_5660, 0.0)) * _28816) + (_28816 * ((powr(fast::max(dot(_26407, fast::normalize(_13054 + _5384)), 0.0), _3970._m1.w) * _3970._m1.z) * step(0.0, _5660))));
            }
            _28343 = _28345;
        }
        else
        {
            _28343 = _28344;
        }
        _28342 = _28343;
    }
    else
    {
        float4 _27049;
        if (_5040)
        {
            float4 _27033;
            if (_26140.x > 0.0)
            {
                _27033 = _5476.sample(_3627, _26159, gradient2d(_26178.xy, _26178.zw)) * _26140.x;
            }
            else
            {
                _27033 = float4(0.0);
            }
            float4 _27047;
            if (_26140.y > 0.0)
            {
                _27047 = _27033 + (_5476.sample(_3627, _26203, gradient2d(_26223.xy, _26223.zw)) * _26140.y);
            }
            else
            {
                _27047 = _27033;
            }
            float4 _27048;
            if (_26140.z > 0.0)
            {
                _27048 = _27047 + (_5476.sample(_3627, _26250, gradient2d(_26272.xy, _26272.zw)) * _26140.z);
            }
            else
            {
                _27048 = _27047;
            }
            _27049 = _27048;
        }
        else
        {
            _27049 = _5476.sample(_3627, _5036);
        }
        float _5716 = fast::clamp((_3970._m4.x * _27049.z) * in.m_5712.y, 0.0, 1.0);
        float _5727 = fast::clamp((_3970._m4.y * _27049.y) * in.m_5712.x, 0.04500000178813934326171875, 1.0);
        float _27198;
        float _27216;
        if (_27066 > 0.0)
        {
            _27216 = mix(_5716, _27140.y, _27066);
            _27198 = mix(_5727, fast::max(_27140.x, 0.04500000178813934326171875), _27066);
        }
        else
        {
            _27216 = _5716;
            _27198 = _5727;
        }
        float _5746 = _27198 * _27198;
        float3 _5751 = _27207 * (1.0 - _27216);
        float3 _5757 = mix(float3(0.039999999105930328369140625), _27207, float3(_27216));
        bool _5761 = _26292 > 0.0;
        float3 _27243;
        if (_5761)
        {
            float3 _5766 = dfdx(in.m_4657);
            float3 _5768 = dfdy(in.m_4657);
            float3 _5769 = cross(_5766, _5768);
            float3 _27244;
            if (dot(_5769, _5769) > 9.9999996826552253889678874634872e-21)
            {
                _27244 = fast::normalize((fast::normalize(_5769) * ((dot(_5769, _5384) < 0.0) ? (-1.0) : 1.0)) + (_26407 - _5149));
            }
            else
            {
                _27244 = _26407;
            }
            _27243 = _27244;
        }
        else
        {
            _27243 = _26407;
        }
        float _5795 = fast::max(dot(_27243, _5384), 9.9999997473787516355514526367188e-05);
        float _5804 = dot(_27243, _5377);
        float _5805 = fast::clamp(_5804, 0.0, 1.0);
        float _5810 = fast::clamp(dot(_27243, _5389), 0.0, 1.0);
        float _5815 = fast::clamp(dot(_5384, _5389), 0.0, 1.0);
        float _27247;
        float _27248;
        if (_5761)
        {
            _27248 = fast::max(_5795, 0.5);
            _27247 = fast::max(_5815, 0.5);
        }
        else
        {
            _27248 = _5795;
            _27247 = _5815;
        }
        float3 _14173 = float3(1.0) - _5757;
        float3 _14176 = _5757 + (_14173 * powr(1.0 - _27247, 5.0));
        float _14183 = _5746 * _5746;
        float _14188 = _14183 - 1.0;
        float _14190 = ((_5810 * _5810) * _14188) + 1.0;
        float _14210 = 1.0 - _14183;
        float _14214 = sqrt(((_27248 * _27248) * _14210) + _14183);
        float3 _5861 = (((((float3(1.0) - _14176) * _5751) * fast::clamp(dot(_26407, _5377), 0.0, 1.0)) + (((_14176 * ((_14183 / ((3.1415927410125732421875 * _14190) * _14190)) * (0.5 / fast::max((_5805 * _14214) + (_27248 * sqrt(((_5805 * _5805) * _14210) + _14183)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5805)) * _5439) * _27259;
        float3 _27376;
        if (_5761)
        {
            _27376 = _5861 + (((((_5751 * _5439) * _27259) * _26292) * fast::clamp(-_5804, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_5384, _5377), 0.0, 1.0), 3.0))));
        }
        else
        {
            _27376 = _5861;
        }
        bool _5896 = _387._m29.x > 0.5;
        float3 _27298;
        float2 _27322;
        float3 _27334;
        if (_5896)
        {
            float4 _14247 = _3726.sample(_3728, (((float2(_27248, _27198) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _14306 = (_387._m29.z * _26407.x) - (_387._m29.w * _26407.z);
            float _14319 = (_387._m29.w * _26407.x) + (_387._m29.z * _26407.z);
            float _14337 = 1.09254801273345947265625 * _14306;
            spvUnsafeArray<float, 9> _24323 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26407.y, 0.48860299587249755859375 * _14319, 0.48860299587249755859375 * _14306, _14337 * _26407.y, (1.09254801273345947265625 * _26407.y) * _14319, 0.3153919875621795654296875 * (((3.0 * _14319) * _14319) - 1.0), _14337 * _14319, 0.546274006366729736328125 * ((_14306 * _14306) - (_26407.y * _26407.y)) });
            spvUnsafeArray<float, 9> _14251 = _24323;
            float3 _27280;
            _27280 = float3(0.0);
            for (int _27279 = 0; _27279 < 9; )
            {
                _27280 += (_3625.read(uint2((int2(496, 256) + int2(_27279, 0))), 0).xyz * _14251[_27279]);
                _27279++;
                continue;
            }
            float3 _5913 = reflect(-_5384, _27243);
            float _14432 = _5913.x;
            float _14437 = _5913.z;
            float2 _14469 = float2((precise::atan2((_387._m29.z * _14432) - (_387._m29.w * _14437), -((_387._m29.w * _14432) + (_387._m29.z * _14437))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5913.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _14401 = _27198 * 5.0;
            int _14404 = min(int(_14401), 4);
            float2 _14490 = (_14469 * float2(_3682[_14404].zw)) - float2(0.5);
            float2 _14492 = floor(_14490);
            float2 _14495 = _14490 - _14492;
            int _14498 = int(_14492.x);
            int _14501 = int(_14492.y);
            int _27283;
            if (_14498 < 0)
            {
                _27283 = _14498 + _3682[_14404].z;
            }
            else
            {
                _27283 = _14498;
            }
            int _27284;
            if (_27283 >= _3682[_14404].z)
            {
                _27284 = _27283 - _3682[_14404].z;
            }
            else
            {
                _27284 = _27283;
            }
            int _14521 = _27284 + 1;
            int _29116 = (_14521 == _3682[_14404].z) ? 0 : _14521;
            int _14536 = min((_14501 + 1), (_3682[_14404].w - 1));
            int _14538 = max(_14501, 0);
            float3 _14591 = float3(_14495.x);
            int _14411 = _14404 + 1;
            float2 _14623 = (_14469 * float2(_3682[_14411].zw)) - float2(0.5);
            float2 _14625 = floor(_14623);
            float2 _14628 = _14623 - _14625;
            int _14631 = int(_14625.x);
            int _14634 = int(_14625.y);
            int _27290;
            if (_14631 < 0)
            {
                _27290 = _14631 + _3682[_14411].z;
            }
            else
            {
                _27290 = _14631;
            }
            int _27291;
            if (_27290 >= _3682[_14411].z)
            {
                _27291 = _27290 - _3682[_14411].z;
            }
            else
            {
                _27291 = _27290;
            }
            int _14654 = _27291 + 1;
            int _29117 = (_14654 == _3682[_14411].z) ? 0 : _14654;
            int _14669 = min((_14634 + 1), (_3682[_14411].w - 1));
            int _14671 = max(_14634, 0);
            float3 _14724 = float3(_14628.x);
            float3 _14426 = mix(mix(mix(_3625.read(uint2((_3682[_14404].xy + int2(_27284, _14538))), 0).xyz, _3625.read(uint2((_3682[_14404].xy + int2(_29116, _14538))), 0).xyz, _14591), mix(_3625.read(uint2((_3682[_14404].xy + int2(_27284, _14536))), 0).xyz, _3625.read(uint2((_3682[_14404].xy + int2(_29116, _14536))), 0).xyz, _14591), float3(_14495.y)), mix(mix(_3625.read(uint2((_3682[_14411].xy + int2(_27291, _14671))), 0).xyz, _3625.read(uint2((_3682[_14411].xy + int2(_29117, _14671))), 0).xyz, _14724), mix(_3625.read(uint2((_3682[_14411].xy + int2(_27291, _14669))), 0).xyz, _3625.read(uint2((_3682[_14411].xy + int2(_29117, _14669))), 0).xyz, _14724), float3(_14628.y)), float3(_14401 - float(_14404))) * _387._m29.y;
            _27334 = fast::max(_27280, float3(0.0)) * _387._m29.y;
            _27322 = _14247.xy;
            _27298 = _14426;
        }
        else
        {
            float4 _14742 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _27198) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _14744 = _14742.x;
            float3 _14779 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26407.y * 0.5) + 0.5)) * _387._m8.w;
            _27334 = _14779;
            _27322 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_14744 * _14744, exp2((-9.27999973297119140625) * _27248)) * _14744) + _14742.y)) + _14742.zw;
            _27298 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5384, _27243).y * 0.5) + 0.5)) * _387._m8.w, _14779, float3(_27198));
        }
        bool _5945;
        if (_5443)
        {
            _5945 = _387._m33.z > 0.5;
        }
        else
        {
            _5945 = _5443;
        }
        float3 _27343;
        if (_5945)
        {
            float3 _27319;
            do
            {
                float _14858 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5395, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27198));
                if (_14858 <= 0.0)
                {
                    _27319 = _27298;
                    break;
                }
                float4 _14883 = _387._m30 * float4(in.m_4657 + ((_26407 - (_387._m31.xyz * dot(_26407, _387._m31.xyz))) * _387._m32.w), 1.0);
                float2 _14896 = ((float2(_14883.x, -_14883.y) / float2(_14883.w)) * 0.5) + float2(0.5);
                float _14900 = _387._m32.z * _27198;
                float3 _27317;
                float _27318;
                _27318 = 0.0;
                _27317 = float3(0.0);
                for (int _27316 = 0; _27316 < 12; )
                {
                    float _14907 = float(_27316);
                    float _14915 = _14907 * 2.3999631404876708984375;
                    float2 _14927 = _14896 + (float2(cos(_14915) * _387._m33.y, sin(_14915)) * (sqrt((_14907 + 0.5) * 0.083333335816860198974609375) * _14900));
                    float2 _14932 = fast::min(_14927, float2(1.0) - _14927);
                    float _14938 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_14932.x, _14932.y));
                    float4 _14946 = _4969.sample(_3627, fast::clamp(_14927, float2(0.0), float2(1.0)), level(0.0));
                    float3 _14948 = _14946.xyz;
                    _27318 += (_14946.w * _14938);
                    _27317 += ((_14948 / (float3(1.0) - fast::min(_14948, float3(0.99500000476837158203125)))) * _14938);
                    _27316++;
                    continue;
                }
                _27319 = mix(_27298, (_27317 * float3(0.083333335816860198974609375)) + (_27298 * (1.0 - (_27318 * 0.083333335816860198974609375))), float3(_14858));
                break;
            } while(false);
            _27343 = _27319;
        }
        else
        {
            _27343 = _27298;
        }
        float3 _5965 = (_5757 * _27322.x) + float3(_27322.y);
        float3 _5970 = (float3(1.0) - _5965) * _5751;
        float3 _5981 = _27376 + (((_5970 * _27334) + (_5965 * _27343)) * _27362);
        float3 _27818;
        float3 _27871;
        float3 _27926;
        if ((_387._m34.x + _387._m34.y) > 0.5)
        {
            float3 _27384;
            if (_387._m34.y > 0.5)
            {
                int _15104 = int(_387._m34.y);
                int _15107 = int(_387._m34.x);
                float3 _27383;
                _27383 = _27334;
                float3 _28879;
                for (int _27382 = 0; _27382 < _15104; _27383 = _28879, _27382++)
                {
                    int _15119 = 8 * (_15107 + _27382);
                    float4 _15328 = as_type<float4>(_2380._m0[_15119 + 3]);
                    float4 _15372 = as_type<float4>(_2380._m0[_15119]);
                    float4 _15378 = as_type<float4>(_2380._m0[_15119 + 1]);
                    float4 _15384 = as_type<float4>(_2380._m0[_15119 + 2]);
                    float3 _15346 = _15372.xyz;
                    float _15350 = _15372.w;
                    float3 _15353 = _15378.xyz;
                    float _15357 = _15378.w;
                    float3 _15360 = _15384.xyz;
                    float _15364 = _15384.w;
                    float3 _15366 = float3(dot(_15346, in.m_4657) + _15350, dot(_15353, in.m_4657) + _15357, dot(_15360, in.m_4657) + _15364);
                    float3 _15128 = _15328.xyz;
                    float _15130 = _15328.w;
                    float _28165;
                    do
                    {
                        float3 _15396 = _15128 - abs(_15366);
                        float _15404 = fast::min(_15396.x, fast::min(_15396.y, _15396.z));
                        if (_15404 <= 0.0)
                        {
                            _28165 = 0.0;
                            break;
                        }
                        if (_15130 <= 0.0)
                        {
                            _28165 = 1.0;
                            break;
                        }
                        float _15416 = fast::min(_15404 / _15130, 1.0);
                        _28165 = (_15416 * _15416) * (3.0 - (2.0 * _15416));
                        break;
                    } while(false);
                    if (_28165 <= 0.0)
                    {
                        _28879 = _27383;
                        continue;
                    }
                    float3 _15139 = as_type<float4>(_2380._m0[_15119 + 4]).xyz;
                    float4 _15437 = as_type<float4>(_2380._m0[_15119 + 5]);
                    int _15443 = int(((device uint*)&_2380._m0[_15119 + 6])[0u]);
                    float _15453 = dot(_15346, _26407);
                    float _15459 = dot(_15353, _26407);
                    float _15465 = dot(_15360, _26407);
                    float3 _15466 = float3(_15453, _15459, _15465);
                    float3 _15159 = (in.m_4657 + (_26407 * _15437.x)) + (_5384 * _15437.y);
                    float3 _15178 = fast::clamp((((float3(dot(_15346, _15159) + _15350, dot(_15353, _15159) + _15357, dot(_15360, _15159) + _15364) + _15128) / fast::max(_15128 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _15139) - float3(0.5), float3(0.0), _15139 - float3(1.0));
                    int3 _15180 = int3(_15139);
                    int3 _15187 = min(int3(_15178), max((_15180 - int3(2)), int3(0)));
                    float3 _15191 = _15178 - float3(_15187);
                    float _15546 = 0.48860299587249755859375 * _15459;
                    float _15549 = 0.48860299587249755859375 * _15465;
                    float _15552 = 0.48860299587249755859375 * _15453;
                    float _15557 = 1.09254801273345947265625 * _15453;
                    float _15560 = _15557 * _15459;
                    float _15566 = (1.09254801273345947265625 * _15459) * _15465;
                    float _15574 = 0.3153919875621795654296875 * (((3.0 * _15465) * _15465) - 1.0);
                    float _15580 = _15557 * _15465;
                    float _15594 = 0.546274006366729736328125 * ((_15453 * _15453) - (_15459 * _15459));
                    int3 _15613 = _15180 - int3(1);
                    int3 _15614 = min(_15187, _15613);
                    int _15619 = _15180.x;
                    int _15623 = _15180.y;
                    int _15631 = _15443 + ((_15614.x + (_15619 * (_15614.y + (_15623 * _15614.z)))) * 4);
                    float3 _15634 = float3(1.0) - _15191;
                    float3 _15652 = (((((float3(_15614) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _15662 = dot(_15652 * rsqrt(fast::max(dot(_15652, _15652), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    float _15665 = _15634.x;
                    float _15667 = _15634.y;
                    float _15668 = _15665 * _15667;
                    float _15670 = _15634.z;
                    int _15694 = _15631 + 3;
                    float _15680 = ((_15668 * _15670) * ((0.25 * (_15662 * _15662)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15694])[1u])).y > 0.5);
                    int _15724 = _15631 + 1;
                    int _15728 = _15631 + 2;
                    float2 _15740 = float2(as_type<half2>(_2380._m0[_15631].y));
                    float2 _15749 = float2(as_type<half2>(_2380._m0[_15724].x));
                    float2 _15758 = float2(as_type<half2>(_2380._m0[_15724].w));
                    float2 _15767 = float2(as_type<half2>(_2380._m0[_15728].z));
                    float3 _15855 = (((((((float3(float2(as_type<half2>(_2380._m0[_15631].x)), _15740.x) * 0.2820949852466583251953125) + (float3(_15740.y, float2(as_type<half2>(_2380._m0[_15631].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_15631].w)), _15749.x) * _15549)) + (float3(_15749.y, float2(as_type<half2>(_2380._m0[_15724].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_15724].z)), _15758.x) * _15560)) + (float3(_15758.y, float2(as_type<half2>(_2380._m0[_15728].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_15728].y)), _15767.x) * _15574)) + (float3(_15767.y, float2(as_type<half2>(_2380._m0[_15728].w))) * _15580);
                    int3 _15883 = min((_15187 + int3(1, 0, 0)), _15613);
                    int _15900 = _15443 + ((_15883.x + (_15619 * (_15883.y + (_15623 * _15883.z)))) * 4);
                    float3 _15921 = (((((float3(_15883) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _15931 = dot(_15921 * rsqrt(fast::max(dot(_15921, _15921), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    float _15937 = _15191.x * _15667;
                    int _15963 = _15900 + 3;
                    float _15949 = ((_15937 * _15670) * ((0.25 * (_15931 * _15931)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_15963])[1u])).y > 0.5);
                    int _15993 = _15900 + 1;
                    int _15997 = _15900 + 2;
                    float2 _16009 = float2(as_type<half2>(_2380._m0[_15900].y));
                    float2 _16018 = float2(as_type<half2>(_2380._m0[_15993].x));
                    float2 _16027 = float2(as_type<half2>(_2380._m0[_15993].w));
                    float2 _16036 = float2(as_type<half2>(_2380._m0[_15997].z));
                    float3 _16124 = (((((((float3(float2(as_type<half2>(_2380._m0[_15900].x)), _16009.x) * 0.2820949852466583251953125) + (float3(_16009.y, float2(as_type<half2>(_2380._m0[_15900].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_15900].w)), _16018.x) * _15549)) + (float3(_16018.y, float2(as_type<half2>(_2380._m0[_15993].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_15993].z)), _16027.x) * _15560)) + (float3(_16027.y, float2(as_type<half2>(_2380._m0[_15997].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_15997].y)), _16036.x) * _15574)) + (float3(_16036.y, float2(as_type<half2>(_2380._m0[_15997].w))) * _15580);
                    int3 _16152 = min((_15187 + int3(0, 1, 0)), _15613);
                    int _16169 = _15443 + ((_16152.x + (_15619 * (_16152.y + (_15623 * _16152.z)))) * 4);
                    float3 _16190 = (((((float3(_16152) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _16200 = dot(_16190 * rsqrt(fast::max(dot(_16190, _16190), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    float _16206 = _15665 * _15191.y;
                    int _16232 = _16169 + 3;
                    float _16218 = ((_16206 * _15670) * ((0.25 * (_16200 * _16200)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16232])[1u])).y > 0.5);
                    int _16262 = _16169 + 1;
                    int _16266 = _16169 + 2;
                    float2 _16278 = float2(as_type<half2>(_2380._m0[_16169].y));
                    float2 _16287 = float2(as_type<half2>(_2380._m0[_16262].x));
                    float2 _16296 = float2(as_type<half2>(_2380._m0[_16262].w));
                    float2 _16305 = float2(as_type<half2>(_2380._m0[_16266].z));
                    float3 _16393 = (((((((float3(float2(as_type<half2>(_2380._m0[_16169].x)), _16278.x) * 0.2820949852466583251953125) + (float3(_16278.y, float2(as_type<half2>(_2380._m0[_16169].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_16169].w)), _16287.x) * _15549)) + (float3(_16287.y, float2(as_type<half2>(_2380._m0[_16262].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_16262].z)), _16296.x) * _15560)) + (float3(_16296.y, float2(as_type<half2>(_2380._m0[_16266].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_16266].y)), _16305.x) * _15574)) + (float3(_16305.y, float2(as_type<half2>(_2380._m0[_16266].w))) * _15580);
                    int3 _16421 = min((_15187 + int3(1, 1, 0)), _15613);
                    int _16438 = _15443 + ((_16421.x + (_15619 * (_16421.y + (_15623 * _16421.z)))) * 4);
                    float3 _16459 = (((((float3(_16421) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _16469 = dot(_16459 * rsqrt(fast::max(dot(_16459, _16459), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    float _16475 = _15191.x * _15191.y;
                    int _16501 = _16438 + 3;
                    float _16487 = ((_16475 * _15670) * ((0.25 * (_16469 * _16469)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16501])[1u])).y > 0.5);
                    int _16531 = _16438 + 1;
                    int _16535 = _16438 + 2;
                    float2 _16547 = float2(as_type<half2>(_2380._m0[_16438].y));
                    float2 _16556 = float2(as_type<half2>(_2380._m0[_16531].x));
                    float2 _16565 = float2(as_type<half2>(_2380._m0[_16531].w));
                    float2 _16574 = float2(as_type<half2>(_2380._m0[_16535].z));
                    float3 _16662 = (((((((float3(float2(as_type<half2>(_2380._m0[_16438].x)), _16547.x) * 0.2820949852466583251953125) + (float3(_16547.y, float2(as_type<half2>(_2380._m0[_16438].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_16438].w)), _16556.x) * _15549)) + (float3(_16556.y, float2(as_type<half2>(_2380._m0[_16531].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_16531].z)), _16565.x) * _15560)) + (float3(_16565.y, float2(as_type<half2>(_2380._m0[_16535].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_16535].y)), _16574.x) * _15574)) + (float3(_16574.y, float2(as_type<half2>(_2380._m0[_16535].w))) * _15580);
                    int3 _16690 = min((_15187 + int3(0, 0, 1)), _15613);
                    int _16707 = _15443 + ((_16690.x + (_15619 * (_16690.y + (_15623 * _16690.z)))) * 4);
                    float3 _16728 = (((((float3(_16690) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _16738 = dot(_16728 * rsqrt(fast::max(dot(_16728, _16728), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    int _16770 = _16707 + 3;
                    float _16756 = ((_15668 * _15191.z) * ((0.25 * (_16738 * _16738)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_16770])[1u])).y > 0.5);
                    int _16800 = _16707 + 1;
                    int _16804 = _16707 + 2;
                    float2 _16816 = float2(as_type<half2>(_2380._m0[_16707].y));
                    float2 _16825 = float2(as_type<half2>(_2380._m0[_16800].x));
                    float2 _16834 = float2(as_type<half2>(_2380._m0[_16800].w));
                    float2 _16843 = float2(as_type<half2>(_2380._m0[_16804].z));
                    float3 _16931 = (((((((float3(float2(as_type<half2>(_2380._m0[_16707].x)), _16816.x) * 0.2820949852466583251953125) + (float3(_16816.y, float2(as_type<half2>(_2380._m0[_16707].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_16707].w)), _16825.x) * _15549)) + (float3(_16825.y, float2(as_type<half2>(_2380._m0[_16800].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_16800].z)), _16834.x) * _15560)) + (float3(_16834.y, float2(as_type<half2>(_2380._m0[_16804].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_16804].y)), _16843.x) * _15574)) + (float3(_16843.y, float2(as_type<half2>(_2380._m0[_16804].w))) * _15580);
                    float4 _15258 = (((float4((_15855 + (float3(float2(as_type<half2>(_2380._m0[_15694].x)), float2(as_type<half2>(_2380._m0[_15694].y)).x) * _15594)) * _15680, _15680) + float4((_16124 + (float3(float2(as_type<half2>(_2380._m0[_15963].x)), float2(as_type<half2>(_2380._m0[_15963].y)).x) * _15594)) * _15949, _15949)) + float4((_16393 + (float3(float2(as_type<half2>(_2380._m0[_16232].x)), float2(as_type<half2>(_2380._m0[_16232].y)).x) * _15594)) * _16218, _16218)) + float4((_16662 + (float3(float2(as_type<half2>(_2380._m0[_16501].x)), float2(as_type<half2>(_2380._m0[_16501].y)).x) * _15594)) * _16487, _16487)) + float4((_16931 + (float3(float2(as_type<half2>(_2380._m0[_16770].x)), float2(as_type<half2>(_2380._m0[_16770].y)).x) * _15594)) * _16756, _16756);
                    int3 _16959 = min((_15187 + int3(1, 0, 1)), _15613);
                    int _16976 = _15443 + ((_16959.x + (_15619 * (_16959.y + (_15623 * _16959.z)))) * 4);
                    float3 _16997 = (((((float3(_16959) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _17007 = dot(_16997 * rsqrt(fast::max(dot(_16997, _16997), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    int _17039 = _16976 + 3;
                    float _17025 = ((_15937 * _15191.z) * ((0.25 * (_17007 * _17007)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17039])[1u])).y > 0.5);
                    int _17069 = _16976 + 1;
                    int _17073 = _16976 + 2;
                    float2 _17085 = float2(as_type<half2>(_2380._m0[_16976].y));
                    float2 _17094 = float2(as_type<half2>(_2380._m0[_17069].x));
                    float2 _17103 = float2(as_type<half2>(_2380._m0[_17069].w));
                    float2 _17112 = float2(as_type<half2>(_2380._m0[_17073].z));
                    float3 _17200 = (((((((float3(float2(as_type<half2>(_2380._m0[_16976].x)), _17085.x) * 0.2820949852466583251953125) + (float3(_17085.y, float2(as_type<half2>(_2380._m0[_16976].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_16976].w)), _17094.x) * _15549)) + (float3(_17094.y, float2(as_type<half2>(_2380._m0[_17069].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_17069].z)), _17103.x) * _15560)) + (float3(_17103.y, float2(as_type<half2>(_2380._m0[_17073].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_17073].y)), _17112.x) * _15574)) + (float3(_17112.y, float2(as_type<half2>(_2380._m0[_17073].w))) * _15580);
                    int3 _17228 = min((_15187 + int3(0, 1, 1)), _15613);
                    int _17245 = _15443 + ((_17228.x + (_15619 * (_17228.y + (_15623 * _17228.z)))) * 4);
                    float3 _17266 = (((((float3(_17228) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _17276 = dot(_17266 * rsqrt(fast::max(dot(_17266, _17266), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    int _17308 = _17245 + 3;
                    float _17294 = ((_16206 * _15191.z) * ((0.25 * (_17276 * _17276)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17308])[1u])).y > 0.5);
                    int _17338 = _17245 + 1;
                    int _17342 = _17245 + 2;
                    float2 _17354 = float2(as_type<half2>(_2380._m0[_17245].y));
                    float2 _17363 = float2(as_type<half2>(_2380._m0[_17338].x));
                    float2 _17372 = float2(as_type<half2>(_2380._m0[_17338].w));
                    float2 _17381 = float2(as_type<half2>(_2380._m0[_17342].z));
                    float3 _17469 = (((((((float3(float2(as_type<half2>(_2380._m0[_17245].x)), _17354.x) * 0.2820949852466583251953125) + (float3(_17354.y, float2(as_type<half2>(_2380._m0[_17245].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_17245].w)), _17363.x) * _15549)) + (float3(_17363.y, float2(as_type<half2>(_2380._m0[_17338].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_17338].z)), _17372.x) * _15560)) + (float3(_17372.y, float2(as_type<half2>(_2380._m0[_17342].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_17342].y)), _17381.x) * _15574)) + (float3(_17381.y, float2(as_type<half2>(_2380._m0[_17342].w))) * _15580);
                    int3 _17497 = min((_15187 + int3(1)), _15613);
                    int _17514 = _15443 + ((_17497.x + (_15619 * (_17497.y + (_15623 * _17497.z)))) * 4);
                    float3 _17535 = (((((float3(_17497) + float3(0.5)) / _15139) * _15128) * 2.0) - _15128) - _15366;
                    float _17545 = dot(_17535 * rsqrt(fast::max(dot(_17535, _17535), 1.0000000133514319600180897396058e-10)), _15466) + 1.0;
                    int _17577 = _17514 + 3;
                    float _17563 = ((_16475 * _15191.z) * ((0.25 * (_17545 * _17545)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_17577])[1u])).y > 0.5);
                    int _17607 = _17514 + 1;
                    int _17611 = _17514 + 2;
                    float2 _17623 = float2(as_type<half2>(_2380._m0[_17514].y));
                    float2 _17632 = float2(as_type<half2>(_2380._m0[_17607].x));
                    float2 _17641 = float2(as_type<half2>(_2380._m0[_17607].w));
                    float2 _17650 = float2(as_type<half2>(_2380._m0[_17611].z));
                    float3 _17738 = (((((((float3(float2(as_type<half2>(_2380._m0[_17514].x)), _17623.x) * 0.2820949852466583251953125) + (float3(_17623.y, float2(as_type<half2>(_2380._m0[_17514].z))) * _15546)) + (float3(float2(as_type<half2>(_2380._m0[_17514].w)), _17632.x) * _15549)) + (float3(_17632.y, float2(as_type<half2>(_2380._m0[_17607].y))) * _15552)) + (float3(float2(as_type<half2>(_2380._m0[_17607].z)), _17641.x) * _15560)) + (float3(_17641.y, float2(as_type<half2>(_2380._m0[_17611].x))) * _15566)) + (float3(float2(as_type<half2>(_2380._m0[_17611].y)), _17650.x) * _15574)) + (float3(_17650.y, float2(as_type<half2>(_2380._m0[_17611].w))) * _15580);
                    float4 _15297 = ((_15258 + float4((_17200 + (float3(float2(as_type<half2>(_2380._m0[_17039].x)), float2(as_type<half2>(_2380._m0[_17039].y)).x) * _15594)) * _17025, _17025)) + float4((_17469 + (float3(float2(as_type<half2>(_2380._m0[_17308].x)), float2(as_type<half2>(_2380._m0[_17308].y)).x) * _15594)) * _17294, _17294)) + float4((_17738 + (float3(float2(as_type<half2>(_2380._m0[_17577].x)), float2(as_type<half2>(_2380._m0[_17577].y)).x) * _15594)) * _17563, _17563);
                    float _15301 = _15297.w;
                    float3 _28880;
                    if (_15301 > 9.9999997473787516355514526367188e-06)
                    {
                        _28880 = mix(_27383, (fast::max(_15297.xyz, float3(0.0)) / float3(_15301)) * _15437.z, float3(_28165));
                    }
                    else
                    {
                        _28880 = _27383;
                    }
                    _28879 = _28880;
                }
                _27384 = _27383;
            }
            else
            {
                _27384 = _27334;
            }
            float3 _27612;
            if (_387._m34.x > 0.5)
            {
                float3 _27421;
                if (_5896)
                {
                    float3 _6030 = reflect(-_5384, _27243);
                    float _17803 = _6030.x;
                    float _17808 = _6030.z;
                    float2 _17840 = float2((precise::atan2((_387._m29.z * _17803) - (_387._m29.w * _17808), -((_387._m29.w * _17803) + (_387._m29.z * _17808))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_6030.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17772 = _27198 * 5.0;
                    int _17775 = min(int(_17772), 4);
                    float2 _17861 = (_17840 * float2(_3682[_17775].zw)) - float2(0.5);
                    float2 _17863 = floor(_17861);
                    float2 _17866 = _17861 - _17863;
                    int _17869 = int(_17863.x);
                    int _17872 = int(_17863.y);
                    int _27407;
                    if (_17869 < 0)
                    {
                        _27407 = _17869 + _3682[_17775].z;
                    }
                    else
                    {
                        _27407 = _17869;
                    }
                    int _27408;
                    if (_27407 >= _3682[_17775].z)
                    {
                        _27408 = _27407 - _3682[_17775].z;
                    }
                    else
                    {
                        _27408 = _27407;
                    }
                    int _17892 = _27408 + 1;
                    int _29118 = (_17892 == _3682[_17775].z) ? 0 : _17892;
                    int _17907 = min((_17872 + 1), (_3682[_17775].w - 1));
                    int _17909 = max(_17872, 0);
                    float3 _17962 = float3(_17866.x);
                    int _17782 = _17775 + 1;
                    float2 _17994 = (_17840 * float2(_3682[_17782].zw)) - float2(0.5);
                    float2 _17996 = floor(_17994);
                    float2 _17999 = _17994 - _17996;
                    int _18002 = int(_17996.x);
                    int _18005 = int(_17996.y);
                    int _27414;
                    if (_18002 < 0)
                    {
                        _27414 = _18002 + _3682[_17782].z;
                    }
                    else
                    {
                        _27414 = _18002;
                    }
                    int _27415;
                    if (_27414 >= _3682[_17782].z)
                    {
                        _27415 = _27414 - _3682[_17782].z;
                    }
                    else
                    {
                        _27415 = _27414;
                    }
                    int _18025 = _27415 + 1;
                    int _29119 = (_18025 == _3682[_17782].z) ? 0 : _18025;
                    int _18040 = min((_18005 + 1), (_3682[_17782].w - 1));
                    int _18042 = max(_18005, 0);
                    float3 _18095 = float3(_17999.x);
                    float3 _17797 = mix(mix(mix(_3625.read(uint2((_3682[_17775].xy + int2(_27408, _17909))), 0).xyz, _3625.read(uint2((_3682[_17775].xy + int2(_29118, _17909))), 0).xyz, _17962), mix(_3625.read(uint2((_3682[_17775].xy + int2(_27408, _17907))), 0).xyz, _3625.read(uint2((_3682[_17775].xy + int2(_29118, _17907))), 0).xyz, _17962), float3(_17866.y)), mix(mix(_3625.read(uint2((_3682[_17782].xy + int2(_27415, _18042))), 0).xyz, _3625.read(uint2((_3682[_17782].xy + int2(_29119, _18042))), 0).xyz, _18095), mix(_3625.read(uint2((_3682[_17782].xy + int2(_27415, _18040))), 0).xyz, _3625.read(uint2((_3682[_17782].xy + int2(_29119, _18040))), 0).xyz, _18095), float3(_17999.y)), float3(_17772 - float(_17775))) * _387._m29.y;
                    _27421 = _17797;
                }
                else
                {
                    _27421 = mix(mix(_387._m9.xyz, _387._m8.xyz, float3((reflect(-_5384, _27243).y * 0.5) + 0.5)) * _387._m8.w, _27334, float3(_27198));
                }
                float3 _6050 = reflect(-_5384, _27243);
                int _18161 = int(_387._m34.x);
                float _27437;
                float3 _27503;
                _27503 = float3(0.0);
                _27437 = 0.0;
                float _28893;
                float3 _28894;
                for (int _27436 = 0; _27436 < _18161; _27503 = _28894, _27437 = _28893, _27436++)
                {
                    if (_27437 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _18173 = _27436 * 8;
                    float4 _18288 = as_type<float4>(_2380._m0[_18173]);
                    float4 _18294 = as_type<float4>(_2380._m0[_18173 + 1]);
                    float4 _18300 = as_type<float4>(_2380._m0[_18173 + 2]);
                    float3 _18262 = _18288.xyz;
                    float3 _18269 = _18294.xyz;
                    float3 _18276 = _18300.xyz;
                    float3 _18282 = float3(dot(_18262, in.m_4657) + _18288.w, dot(_18269, in.m_4657) + _18294.w, dot(_18276, in.m_4657) + _18300.w);
                    float4 _18306 = as_type<float4>(_2380._m0[_18173 + 3]);
                    float _18184 = _18306.w;
                    float _27438;
                    do
                    {
                        float3 _18318 = _18306.xyz - abs(_18282);
                        float _18326 = fast::min(_18318.x, fast::min(_18318.y, _18318.z));
                        if (_18326 <= 0.0)
                        {
                            _27438 = 0.0;
                            break;
                        }
                        if (_18184 <= 0.0)
                        {
                            _27438 = 1.0;
                            break;
                        }
                        float _18338 = fast::min(_18326 / _18184, 1.0);
                        _27438 = (_18338 * _18338) * (3.0 - (2.0 * _18338));
                        break;
                    } while(false);
                    if (_27438 <= 0.0)
                    {
                        _28894 = _27503;
                        _28893 = _27437;
                        continue;
                    }
                    float4 _18353 = as_type<float4>(_2380._m0[_18173 + 4]);
                    float4 _18359 = as_type<float4>(_2380._m0[_18173 + 5]);
                    float3 _18382 = float3(dot(_18262, _6050), dot(_18269, _6050), dot(_18276, _6050));
                    float3 _27440;
                    if (_18353.w > 0.5)
                    {
                        float3 _18206 = _18353.xyz;
                        float3 _18412 = -_18206;
                        float3 _18414 = fast::clamp(_18282, _18412, _18206);
                        float3 _18424 = step(float3(9.9999999747524270787835121154785e-07), abs(_18382));
                        float3 _18434 = mix(float3(1000000015047466219876688855040.0), (mix(_18412, _18206, step(float3(0.0), _18382)) - _18414) / mix(float3(9.9999999747524270787835121154785e-07), _18382, _18424), _18424);
                        float3 _18450 = (_18414 + (_18382 * fast::max(fast::min(_18434.x, fast::min(_18434.y, _18434.z)), 0.0))) - _18359.xyz;
                        float3 _27439;
                        if (dot(_18450, _18450) > 9.9999999600419720025001879548654e-13)
                        {
                            _27439 = fast::normalize(_18450);
                        }
                        else
                        {
                            _27439 = _18382;
                        }
                        _27440 = _27439;
                    }
                    else
                    {
                        _27440 = _18382;
                    }
                    int _18467 = int(((device uint*)&_2380._m0[_18173 + 6])[0u]);
                    float2 _18517 = float2((precise::atan2(_27440.x, -_27440.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_27440.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _18483 = _27198 * 5.0;
                    int _18486 = min(int(_18483), 4);
                    int _18557 = _18467 + _2451[_18486].x;
                    float2 _18564 = (_18517 * float2(_2451[_18486].yz)) - float2(0.5);
                    float2 _18566 = floor(_18564);
                    float2 _18569 = _18564 - _18566;
                    int _18572 = int(_18566.x);
                    int _18575 = int(_18566.y);
                    int _27441;
                    if (_18572 < 0)
                    {
                        _27441 = _18572 + _2451[_18486].y;
                    }
                    else
                    {
                        _27441 = _18572;
                    }
                    int _27442;
                    if (_27441 >= _2451[_18486].y)
                    {
                        _27442 = _27441 - _2451[_18486].y;
                    }
                    else
                    {
                        _27442 = _27441;
                    }
                    int _18595 = _27442 + 1;
                    int _29120 = (_18595 == _2451[_18486].y) ? 0 : _18595;
                    int _18663 = _18557 + (max(_18575, 0) * _2451[_18486].y);
                    int _18665 = _18663 + _27442;
                    int _18667 = _18665 >> 1;
                    uint2 _27448;
                    if ((_18665 & 1) == 0)
                    {
                        _27448 = _2380._m0[_18667].xy;
                    }
                    else
                    {
                        _27448 = _2380._m0[_18667].zw;
                    }
                    int _18703 = _18663 + _29120;
                    int _18705 = _18703 >> 1;
                    uint2 _27450;
                    if ((_18703 & 1) == 0)
                    {
                        _27450 = _2380._m0[_18705].xy;
                    }
                    else
                    {
                        _27450 = _2380._m0[_18705].zw;
                    }
                    int _18739 = _18557 + (min((_18575 + 1), (_2451[_18486].z - 1)) * _2451[_18486].y);
                    int _18741 = _18739 + _27442;
                    int _18743 = _18741 >> 1;
                    uint2 _27453;
                    if ((_18741 & 1) == 0)
                    {
                        _27453 = _2380._m0[_18743].xy;
                    }
                    else
                    {
                        _27453 = _2380._m0[_18743].zw;
                    }
                    int _18779 = _18739 + _29120;
                    int _18781 = _18779 >> 1;
                    uint2 _27454;
                    if ((_18779 & 1) == 0)
                    {
                        _27454 = _2380._m0[_18781].xy;
                    }
                    else
                    {
                        _27454 = _2380._m0[_18781].zw;
                    }
                    float3 _18641 = float3(_18569.x);
                    int _18492 = _18486 + 1;
                    int _18844 = _18467 + _2451[_18492].x;
                    float2 _18851 = (_18517 * float2(_2451[_18492].yz)) - float2(0.5);
                    float2 _18853 = floor(_18851);
                    float2 _18856 = _18851 - _18853;
                    int _18859 = int(_18853.x);
                    int _18862 = int(_18853.y);
                    int _27455;
                    if (_18859 < 0)
                    {
                        _27455 = _18859 + _2451[_18492].y;
                    }
                    else
                    {
                        _27455 = _18859;
                    }
                    int _27456;
                    if (_27455 >= _2451[_18492].y)
                    {
                        _27456 = _27455 - _2451[_18492].y;
                    }
                    else
                    {
                        _27456 = _27455;
                    }
                    int _18882 = _27456 + 1;
                    int _29121 = (_18882 == _2451[_18492].y) ? 0 : _18882;
                    int _18950 = _18844 + (max(_18862, 0) * _2451[_18492].y);
                    int _18952 = _18950 + _27456;
                    int _18954 = _18952 >> 1;
                    uint2 _27462;
                    if ((_18952 & 1) == 0)
                    {
                        _27462 = _2380._m0[_18954].xy;
                    }
                    else
                    {
                        _27462 = _2380._m0[_18954].zw;
                    }
                    int _18990 = _18950 + _29121;
                    int _18992 = _18990 >> 1;
                    uint2 _27464;
                    if ((_18990 & 1) == 0)
                    {
                        _27464 = _2380._m0[_18992].xy;
                    }
                    else
                    {
                        _27464 = _2380._m0[_18992].zw;
                    }
                    int _19026 = _18844 + (min((_18862 + 1), (_2451[_18492].z - 1)) * _2451[_18492].y);
                    int _19028 = _19026 + _27456;
                    int _19030 = _19028 >> 1;
                    uint2 _27467;
                    if ((_19028 & 1) == 0)
                    {
                        _27467 = _2380._m0[_19030].xy;
                    }
                    else
                    {
                        _27467 = _2380._m0[_19030].zw;
                    }
                    int _19066 = _19026 + _29121;
                    int _19068 = _19066 >> 1;
                    uint2 _27468;
                    if ((_19066 & 1) == 0)
                    {
                        _27468 = _2380._m0[_19068].xy;
                    }
                    else
                    {
                        _27468 = _2380._m0[_19068].zw;
                    }
                    float3 _18928 = float3(_18856.x);
                    float3 _18222 = mix(mix(mix(float3(float2(as_type<half2>(_27448.x)), float2(as_type<half2>(_27448.y)).x), float3(float2(as_type<half2>(_27450.x)), float2(as_type<half2>(_27450.y)).x), _18641), mix(float3(float2(as_type<half2>(_27453.x)), float2(as_type<half2>(_27453.y)).x), float3(float2(as_type<half2>(_27454.x)), float2(as_type<half2>(_27454.y)).x), _18641), float3(_18569.y)), mix(mix(float3(float2(as_type<half2>(_27462.x)), float2(as_type<half2>(_27462.y)).x), float3(float2(as_type<half2>(_27464.x)), float2(as_type<half2>(_27464.y)).x), _18928), mix(float3(float2(as_type<half2>(_27467.x)), float2(as_type<half2>(_27467.y)).x), float3(float2(as_type<half2>(_27468.x)), float2(as_type<half2>(_27468.y)).x), _18928), float3(_18856.y)), float3(_18483 - float(_18486))) * _18359.w;
                    float _18226 = _27438 * (1.0 - _27437);
                    _28894 = _27503 + (_18222 * _18226);
                    _28893 = _27437 + _18226;
                }
                float3 _18244 = _27503 + (_27421 * (1.0 - _27437));
                bool _6067;
                if (_5443)
                {
                    _6067 = _387._m33.z > 0.5;
                }
                else
                {
                    _6067 = _5443;
                }
                float3 _27613;
                if (_6067)
                {
                    float3 _27579;
                    do
                    {
                        float _19153 = ((_387._m32.x * (1.0 - smoothstep(_387._m33.x * 0.5, _387._m33.x, abs(dot(_387._m31.xyz, in.m_4657) - _387._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_5395, _387._m31.xyz))) * (1.0 - smoothstep(_387._m32.y * 0.5, _387._m32.y, _27198));
                        if (_19153 <= 0.0)
                        {
                            _27579 = _18244;
                            break;
                        }
                        float4 _19178 = _387._m30 * float4(in.m_4657 + ((_26407 - (_387._m31.xyz * dot(_26407, _387._m31.xyz))) * _387._m32.w), 1.0);
                        float2 _19191 = ((float2(_19178.x, -_19178.y) / float2(_19178.w)) * 0.5) + float2(0.5);
                        float _19195 = _387._m32.z * _27198;
                        float3 _27577;
                        float _27578;
                        _27578 = 0.0;
                        _27577 = float3(0.0);
                        for (int _27576 = 0; _27576 < 12; )
                        {
                            float _19202 = float(_27576);
                            float _19210 = _19202 * 2.3999631404876708984375;
                            float2 _19222 = _19191 + (float2(cos(_19210) * _387._m33.y, sin(_19210)) * (sqrt((_19202 + 0.5) * 0.083333335816860198974609375) * _19195));
                            float2 _19227 = fast::min(_19222, float2(1.0) - _19222);
                            float _19233 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_19227.x, _19227.y));
                            float4 _19241 = _4969.sample(_3627, fast::clamp(_19222, float2(0.0), float2(1.0)), level(0.0));
                            float3 _19243 = _19241.xyz;
                            _27578 += (_19241.w * _19233);
                            _27577 += ((_19243 / (float3(1.0) - fast::min(_19243, float3(0.99500000476837158203125)))) * _19233);
                            _27576++;
                            continue;
                        }
                        _27579 = mix(_18244, (_27577 * float3(0.083333335816860198974609375)) + (_18244 * (1.0 - (_27578 * 0.083333335816860198974609375))), float3(_19153));
                        break;
                    } while(false);
                    _27613 = _27579;
                }
                else
                {
                    _27613 = _18244;
                }
                _27612 = _27613;
            }
            else
            {
                _27612 = _27343;
            }
            _27926 = _5981 + (((_5970 * (_27384 - _27334)) + (_5965 * (_27612 - _27343))) * _27362);
            _27871 = _27612;
            _27818 = _27384;
        }
        else
        {
            _27926 = _5981;
            _27871 = _27343;
            _27818 = _27334;
        }
        bool _27756;
        float2 _27757;
        float3 _27764;
        float3 _27771;
        float _27779;
        float3 _27788;
        float3 _27797;
        float _27807;
        do
        {
            if (_387._m35.x < 0.5)
            {
                _27807 = 1.0;
                _27797 = float3(0.0, 1.0, 0.0);
                _27788 = float3(0.0);
                _27779 = 1.0;
                _27771 = float3(0.0);
                _27764 = float3(0.0);
                _27757 = float2(0.0);
                _27756 = false;
                break;
            }
            int _19330 = int(_387._m35.x);
            int _19333 = int(_387._m35.y);
            int _19336 = _19330 * _19333;
            int _19593 = int(_387._m35.w + 0.5);
            float _19346 = float(1 << int(_387._m35.z));
            float2 _19348 = float2(int2(gl_FragCoord.xy)) / float2(_19346);
            int2 _19351 = int2(floor(_19348));
            float2 _19355 = _19348 - float2(_19351);
            float _19361 = length(_5383);
            float _19366 = fwidth(_19361);
            float _19374 = ((0.00999999977648258209228515625 * _19361) + 0.00999999977648258209228515625) + ((1.5 * _19366) * _19346);
            float _27715;
            float _27716;
            float3 _27717;
            float3 _27719;
            float _27722;
            float2 _27724;
            float3 _27726;
            float3 _27731;
            _27731 = float3(0.0);
            _27726 = float3(0.0);
            _27724 = float2(0.0);
            _27722 = 0.0;
            _27719 = float3(0.0);
            _27717 = float3(0.0);
            _27716 = 0.0;
            _27715 = 0.0;
            float _28904;
            float _28909;
            float3 _28914;
            float3 _28918;
            float _28921;
            float2 _28924;
            float3 _28926;
            float3 _28928;
            for (int _27714 = 0; _27714 < 4; _27731 = _28928, _27726 = _28926, _27724 = _28924, _27722 = _28921, _27719 = _28918, _27717 = _28914, _27716 = _28909, _27715 = _28904, _27714++)
            {
                int2 _19384 = int2(_27714 & 1, _27714 >> 1);
                int2 _19393 = min((_19351 + _19384), int2(_19330 - 1, _19333 - 1));
                int _19400 = (_19393.y * _19330) + _19393.x;
                if (abs(as_type<float>(_1774._m0[_19400] & 4294967040u) - _19361) > _19374)
                {
                    _28928 = _27731;
                    _28926 = _27726;
                    _28924 = _27724;
                    _28921 = _27722;
                    _28918 = _27719;
                    _28914 = _27717;
                    _28909 = _27716;
                    _28904 = _27715;
                    continue;
                }
                float2 _19419 = mix(float2(1.0) - _19355, _19355, float2(_19384));
                float _19425 = fast::max(_19419.x * _19419.y, 0.00999999977648258209228515625);
                float3 _28917;
                if ((_19593 & 1) != 0)
                {
                    float2 _19446 = unpack_snorm2x16_to_float(_1774._m0[_19336 + _19400]);
                    float _19599 = _19446.x;
                    float _19603 = _19446.y;
                    float _19605 = (1.0 - abs(_19599)) - abs(_19603);
                    float3 _19608 = float3(_19599, _19603, _19605);
                    float3 _27736;
                    if (_19605 < 0.0)
                    {
                        float2 _19627 = (float2(1.0) - abs(_19608.yx)) * float2((_19599 >= 0.0) ? 1.0 : (-1.0), (_19603 >= 0.0) ? 1.0 : (-1.0));
                        float3 _25666 = _19608;
                        _25666.x = _19627.x;
                        _25666.y = _19627.y;
                        _27736 = _25666;
                    }
                    else
                    {
                        _27736 = _19608;
                    }
                    _28917 = _27717 + (fast::normalize(_27736) * _19425);
                }
                else
                {
                    _28917 = _27717;
                }
                float3 _28920;
                float _28923;
                if ((_19593 & 2) != 0)
                {
                    int _19460 = (2 * _19336) + _19400;
                    _28923 = _27722 + (_19425 * as_type<float>(_1774._m0[(3 * _19336) + _19400]));
                    _28920 = _27719 + ((float3(float(_1774._m0[_19460] & 511u), float((_1774._m0[_19460] >> uint(9)) & 511u), float((_1774._m0[_19460] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19460] >> uint(27)) - 24))) * _19425);
                }
                else
                {
                    _28923 = _27722;
                    _28920 = _27719;
                }
                float2 _28925;
                float3 _28927;
                float3 _28929;
                if ((_19593 & 4) != 0)
                {
                    float2 _19489 = float2(as_type<half2>(_1774._m0[(5 * _19336) + _19400]));
                    int _19497 = (4 * _19336) + _19400;
                    int _19511 = (6 * _19336) + _19400;
                    _28929 = _27731 + ((float3(float(_1774._m0[_19511] & 511u), float((_1774._m0[_19511] >> uint(9)) & 511u), float((_1774._m0[_19511] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19511] >> uint(27)) - 24))) * (_19425 * _19489.y));
                    _28927 = _27726 + ((float3(float(_1774._m0[_19497] & 511u), float((_1774._m0[_19497] >> uint(9)) & 511u), float((_1774._m0[_19497] >> uint(18)) & 511u)) * exp2(float(int(_1774._m0[_19497] >> uint(27)) - 24))) * (_19425 * _19489.x));
                    _28925 = _27724 + (_19489 * _19425);
                }
                else
                {
                    _28929 = _27731;
                    _28927 = _27726;
                    _28925 = _27724;
                }
                _28928 = _28929;
                _28926 = _28927;
                _28924 = _28925;
                _28921 = _28923;
                _28918 = _28920;
                _28914 = _28917;
                _28909 = _27716 + (_19425 * float(_1774._m0[_19400] & 255u));
                _28904 = _27715 + _19425;
            }
            if (_27715 < 9.9999997473787516355514526367188e-05)
            {
                _27807 = 1.0;
                _27797 = float3(0.0, 1.0, 0.0);
                _27788 = float3(0.0);
                _27779 = 1.0;
                _27771 = float3(0.0);
                _27764 = float3(0.0);
                _27757 = float2(0.0);
                _27756 = false;
                break;
            }
            float3 _27806;
            if (dot(_27717, _27717) > 9.9999999392252902907785028219223e-09)
            {
                _27806 = fast::normalize(_27717);
            }
            else
            {
                _27806 = float3(0.0, 1.0, 0.0);
            }
            float3 _27727;
            if (_27724.x > 9.9999997473787516355514526367188e-06)
            {
                _27727 = _27726 / float3(_27724.x);
            }
            else
            {
                _27727 = float3(0.0);
            }
            float3 _27732;
            if (_27724.y > 9.9999997473787516355514526367188e-06)
            {
                _27732 = _27731 / float3(_27724.y);
            }
            else
            {
                _27732 = float3(0.0);
            }
            _27807 = _27716 / (255.0 * _27715);
            _27797 = _27806;
            _27788 = _27719 / float3(_27715);
            _27779 = _27722 / _27715;
            _27771 = _27727;
            _27764 = _27732;
            _27757 = _27724 / float2(_27715);
            _27756 = true;
            break;
        } while(false);
        float3 _28123;
        if (_27756)
        {
            bool _19721;
            int _19758;
            float3 _27829;
            do
            {
                _19758 = int(_387._m35.w + 0.5);
                _19721 = (_19758 & 1) != 0;
                float3 _27828;
                if (_19721)
                {
                    _27828 = fast::max(float3(_27807), ((((((_5751 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _27807) + ((_5751 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _27807) + ((_5751 * 2.755199909210205078125) + float3(0.69029998779296875))) * _27807);
                }
                else
                {
                    _27828 = float3(1.0);
                }
                float3 _19732 = _27818 * _27828;
                if ((_19758 & 2) == 0)
                {
                    _27829 = _19732;
                    break;
                }
                _27829 = mix(_19732, _27788 + (_19732 * _27779), float3(_387._m36.y));
                break;
            } while(false);
            float3 _27899;
            do
            {
                float3 _27898;
                if (_19721)
                {
                    float _19812 = sqrt(fast::clamp(1.0 - _27807, 0.0, 1.0));
                    _27898 = _27871 * smoothstep((_19812 - 0.20000000298023223876953125) - _27198, _19812, dot(_27797, reflect(-_5384, _27243)));
                }
                else
                {
                    _27898 = _27871;
                }
                if ((_19758 & 4) == 0)
                {
                    _27899 = _27898;
                    break;
                }
                float _19834 = fast::max(_387._m36.w, 0.00999999977648258209228515625);
                float _19839 = fast::clamp(_27198 / (0.5 * _19834), 0.0, 1.0);
                _27899 = mix(_27898, mix(_27771, _27764, float3(_19839)), float3(fast::clamp((mix(_27757.x, _27757.y, _19839) * (1.0 - smoothstep(0.60000002384185791015625 * _19834, _19834, _27198))) * _387._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _28123 = _27926 + (((_5970 * (_27829 - _27818)) + (_5965 * (_27899 - _27871))) * _27362);
        }
        else
        {
            _28123 = _27926;
        }
        float3 _28346;
        if (_387._m13.w > 0.5)
        {
            float2 _19904 = fast::clamp(floor(gl_FragCoord.xy * _387._m12.xy), float2(0.0), _387._m13.xy - float2(1.0));
            uint _19932 = uint((((fast::clamp(floor((log2(fast::max(dot(_387._m11.xyz, in.m_4657) + _387._m11.w, 9.9999999747524270787835121154785e-07)) * _387._m12.z) + _387._m12.w), 0.0, _387._m13.z - 1.0) * _387._m13.y) + _19904.y) * _387._m13.x) + _19904.x);
            uint _19934 = _19932 >> uint(2);
            uint _19936 = _19932 & 3u;
            uint _19940 = _4784._m0[_19934][_19936] & 65535u;
            uint _19942 = _4784._m0[_19934][_19936] >> uint(16);
            float3 _28122;
            _28122 = _28123;
            float3 _6245;
            spvUnsafeArray<float2, 3> _20506;
            spvUnsafeArray<float2, 3> _20507;
            spvUnsafeArray<float2, 3> _20869;
            spvUnsafeArray<float2, 3> _20870;
            for (uint _27936 = _19940; _27936 < (_19940 + _19942); _28122 = _6245, _27936++)
            {
                uint _19948 = _27936 / 3u;
                uint _19961 = (_4805._m0[_19948 >> uint(2)][_19948 & 3u] >> ((_27936 - (_19948 * 3u)) * 10u)) & 1023u;
                float3 _19978 = _4650._m0[_19961].xyz - in.m_4657;
                float _19981 = dot(_19978, _19978);
                float _19985 = _19981 * _4650._m0[_19961].w;
                float _19990 = fast::clamp(1.0 - (_19985 * _19985), 0.0, 1.0);
                float3 _19995 = _19978 * rsqrt(fast::max(_19981, 9.9999999392252902907785028219223e-09));
                float _20013 = fast::clamp((dot(-_19995, _4692._m0[_19961].xyz) * _4684._m0[_19961].w) + _4692._m0[_19961].w, 0.0, 1.0);
                float3 _20026 = _4684._m0[_19961].xyz * ((((_19990 * _19990) * _20013) * _20013) / fast::max(_19981, 9.9999997473787516355514526367188e-05));
                float3 _28120;
                if (_5400)
                {
                    float _27973;
                    do
                    {
                        uint _20064 = uint(_387._m21.z);
                        if (_19961 < _20064)
                        {
                            float _20086 = _387._m26[_19961].z * fast::max((_387._m15[_19961] * float4(in.m_4657, 1.0)).w, 0.0);
                            float4 _20110 = _387._m15[_19961] * float4((in.m_4657 + (_5395 * (_20086 * _387._m25.x))) + (_19995 * (_20086 * _387._m25.y)), 1.0);
                            float _20112 = _20110.w;
                            if (_20112 <= 0.0)
                            {
                                _27973 = 1.0;
                                break;
                            }
                            float3 _20121 = _20110.xyz / float3(_20112);
                            float _20123 = _20121.x;
                            bool _20124 = _20123 < 0.0;
                            bool _20131;
                            if (!_20124)
                            {
                                _20131 = _20123 > 1.0;
                            }
                            else
                            {
                                _20131 = _20124;
                            }
                            bool _20138;
                            if (!_20131)
                            {
                                _20138 = _20121.y < 0.0;
                            }
                            else
                            {
                                _20138 = _20131;
                            }
                            bool _20145;
                            if (!_20138)
                            {
                                _20145 = _20121.y > 1.0;
                            }
                            else
                            {
                                _20145 = _20138;
                            }
                            bool _20152;
                            if (!_20145)
                            {
                                _20152 = _20121.z > 1.0;
                            }
                            else
                            {
                                _20152 = _20145;
                            }
                            if (_20152)
                            {
                                _27973 = 1.0;
                                break;
                            }
                            float _20158 = _20121.z;
                            float2 _20331 = _387._m26[_19961].xy + (_20121.xy * _387._m23.zw);
                            float2 _20344 = _387._m22.xy * 0.5;
                            float4 _20357 = float4(_387._m26[_19961].xy + _20344, (_387._m26[_19961].xy + _387._m23.zw) - _20344);
                            float _27971;
                            do
                            {
                                int _20374 = int(_387._m25.z);
                                if (_20374 > 0)
                                {
                                    float2 _20408 = _387._m22.xy * _387._m25.w;
                                    float _20410 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _20418 = 1.0 / float(_20374);
                                    float _27969;
                                    float _27970;
                                    float2 _27972;
                                    _27972 = float2(cos(_20410), sin(_20410));
                                    _27970 = 0.0;
                                    _27969 = 0.0;
                                    for (int _27968 = 0; _27968 < _20374; )
                                    {
                                        float _20429 = (float(_27968) + 0.5) * _20418;
                                        float2 _20433 = _27972 * sqrt(_20429);
                                        float _20436 = 1.0 - (0.5 * _20429);
                                        _27972 = float2((_27972.x * (-0.7373688220977783203125)) - (_27972.y * 0.675490319728851318359375), (_27972.x * 0.675490319728851318359375) + (_27972.y * (-0.7373688220977783203125)));
                                        _27970 += _20436;
                                        _27969 += (_20436 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20331 + (_20433 * _20408), _20357.xy, _20357.zw), _20158).xy, _20158));
                                        _27968++;
                                        continue;
                                    }
                                    _27971 = _27969 / _27970;
                                    break;
                                }
                                float _27967;
                                do
                                {
                                    int _20522 = int(_387._m22.z);
                                    if (_20522 <= 0)
                                    {
                                        float2 _20532 = fast::clamp(_20331, _20357.xy, _20357.zw);
                                        _27967 = spvDepthCast(_407).sample_compare(_407Smplr, float3(_20532, _20158).xy, _20158);
                                        break;
                                    }
                                    float2 _20545 = (_20331 / _387._m22.xy) + float2(0.5);
                                    float2 _20546 = floor(_20545);
                                    float2 _20551 = _20545 - _20546;
                                    float2 _20554 = _20546 - float2(0.5);
                                    bool _20558 = _20522 == 1;
                                    if (_20558)
                                    {
                                        float2 _20561 = _20551 * 2.0;
                                        _20506[0] = float2(3.0) - _20561;
                                        _20506[1] = float2(1.0) + _20561;
                                        _20507[0] = ((float2(2.0) - _20551) / _20506[0]) - float2(1.0);
                                        _20507[1] = (_20551 / _20506[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _20588 = _20551 * 3.0;
                                        _20506[0] = float2(4.0) - _20588;
                                        _20506[1] = float2(7.0);
                                        _20506[2] = float2(1.0) + _20588;
                                        _20507[0] = ((float2(3.0) - (_20551 * 2.0)) / _20506[0]) - float2(2.0);
                                        _20507[1] = (float2(3.0) + _20551) / _20506[1];
                                        _20507[2] = (_20551 / _20506[2]) + float2(2.0);
                                    }
                                    int _29123 = _20558 ? 2 : 3;
                                    int _27957;
                                    float _27960;
                                    _27960 = 0.0;
                                    _27957 = 0;
                                    float _27966;
                                    for (; _27957 < _29123; _27960 = _27966, _27957++)
                                    {
                                        _27966 = _27960;
                                        for (int _27963 = 0; _27963 < _29123; )
                                        {
                                            _27966 += ((_20506[_27963].x * _20506[_27957].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20554 + float2(_20507[_27963].x, _20507[_27957].y)), _20357.xy, _20357.zw), _20158).xy, _20158));
                                            _27963++;
                                            continue;
                                        }
                                    }
                                    _27967 = _27960 * (_20558 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _27971 = _27967;
                                break;
                            } while(false);
                            _27973 = _27971;
                            break;
                        }
                        uint _20170 = _19961 - _20064;
                        if (_20170 >= uint(_387._m21.w))
                        {
                            _27973 = 1.0;
                            break;
                        }
                        float _20191 = _387._m27[_20170].w * length(in.m_4657 - _387._m27[_20170].xyz);
                        float3 _20209 = ((in.m_4657 + (_5395 * (_20191 * _387._m25.x))) + (_19995 * (_20191 * _387._m25.y))) - _387._m27[_20170].xyz;
                        float3 _20211 = abs(_20209);
                        float _20213 = _20211.x;
                        float _20215 = _20211.y;
                        bool _20216 = _20213 >= _20215;
                        bool _20224;
                        if (_20216)
                        {
                            _20224 = _20213 >= _20211.z;
                        }
                        else
                        {
                            _20224 = _20216;
                        }
                        float _27937;
                        int _27939;
                        if (_20224)
                        {
                            _27939 = (_20209.x > 0.0) ? 0 : 1;
                            _27937 = _20213;
                        }
                        else
                        {
                            float _20236 = _20211.z;
                            bool _20237 = _20215 >= _20236;
                            int _27940;
                            if (_20237)
                            {
                                _27940 = (_20209.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _27940 = (_20209.z > 0.0) ? 4 : 5;
                            }
                            _27939 = _27940;
                            _27937 = _20237 ? _20215 : _20236;
                        }
                        if (_27937 <= 0.0)
                        {
                            _27973 = 1.0;
                            break;
                        }
                        float2 _20274 = float2(dot(_20209, _1308[_27939]), dot(_20209, _1317[_27939])) / float2(_27937 * _387._m24.z);
                        float _20281 = _387._m28[_20170].z + (_387._m28[_20170].w / _27937);
                        if (_20281 > 1.0)
                        {
                            _27973 = 1.0;
                            break;
                        }
                        float2 _20299 = _387._m28[_20170].xy + (float2(float(spvSMod(_27939, 3)), float(_27939 / 3)) * _387._m24.xy);
                        float2 _20694 = _20299 + (float2(0.5 + (0.5 * _20274.x), 0.5 - (0.5 * _20274.y)) * _387._m24.xy);
                        float2 _20707 = _387._m22.xy * 0.5;
                        float4 _20720 = float4(_20299 + _20707, (_20299 + _387._m24.xy) - _20707);
                        float _27955;
                        do
                        {
                            int _20737 = int(_387._m25.z);
                            if (_20737 > 0)
                            {
                                float2 _20771 = _387._m22.xy * _387._m25.w;
                                float _20773 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _387._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _20781 = 1.0 / float(_20737);
                                float _27953;
                                float _27954;
                                float2 _27956;
                                _27956 = float2(cos(_20773), sin(_20773));
                                _27954 = 0.0;
                                _27953 = 0.0;
                                for (int _27952 = 0; _27952 < _20737; )
                                {
                                    float _20792 = (float(_27952) + 0.5) * _20781;
                                    float2 _20796 = _27956 * sqrt(_20792);
                                    float _20799 = 1.0 - (0.5 * _20792);
                                    _27956 = float2((_27956.x * (-0.7373688220977783203125)) - (_27956.y * 0.675490319728851318359375), (_27956.x * 0.675490319728851318359375) + (_27956.y * (-0.7373688220977783203125)));
                                    _27954 += _20799;
                                    _27953 += (_20799 * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20694 + (_20796 * _20771), _20720.xy, _20720.zw), _20281).xy, _20281));
                                    _27952++;
                                    continue;
                                }
                                _27955 = _27953 / _27954;
                                break;
                            }
                            float _27951;
                            do
                            {
                                int _20885 = int(_387._m22.z);
                                if (_20885 <= 0)
                                {
                                    _27951 = spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_20694, _20720.xy, _20720.zw), _20281).xy, _20281);
                                    break;
                                }
                                float2 _20908 = (_20694 / _387._m22.xy) + float2(0.5);
                                float2 _20909 = floor(_20908);
                                float2 _20914 = _20908 - _20909;
                                float2 _20917 = _20909 - float2(0.5);
                                bool _20921 = _20885 == 1;
                                if (_20921)
                                {
                                    float2 _20924 = _20914 * 2.0;
                                    _20869[0] = float2(3.0) - _20924;
                                    _20869[1] = float2(1.0) + _20924;
                                    _20870[0] = ((float2(2.0) - _20914) / _20869[0]) - float2(1.0);
                                    _20870[1] = (_20914 / _20869[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _20951 = _20914 * 3.0;
                                    _20869[0] = float2(4.0) - _20951;
                                    _20869[1] = float2(7.0);
                                    _20869[2] = float2(1.0) + _20951;
                                    _20870[0] = ((float2(3.0) - (_20914 * 2.0)) / _20869[0]) - float2(2.0);
                                    _20870[1] = (float2(3.0) + _20914) / _20869[1];
                                    _20870[2] = (_20914 / _20869[2]) + float2(2.0);
                                }
                                int _29126 = _20921 ? 2 : 3;
                                int _27941;
                                float _27944;
                                _27944 = 0.0;
                                _27941 = 0;
                                float _27950;
                                for (; _27941 < _29126; _27944 = _27950, _27941++)
                                {
                                    _27950 = _27944;
                                    for (int _27947 = 0; _27947 < _29126; )
                                    {
                                        _27950 += ((_20869[_27947].x * _20869[_27941].y) * spvDepthCast(_407).sample_compare(_407Smplr, float3(fast::clamp(_387._m22.xy * (_20917 + float2(_20870[_27947].x, _20870[_27941].y)), _20720.xy, _20720.zw), _20281).xy, _20281));
                                        _27947++;
                                        continue;
                                    }
                                }
                                _27951 = _27944 * (_20921 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _27955 = _27951;
                            break;
                        } while(false);
                        _27973 = _27955;
                        break;
                    } while(false);
                    _28120 = _20026 * _27973;
                }
                else
                {
                    _28120 = _20026;
                }
                float3 _6197 = fast::normalize(_19995 + _5384);
                float _6202 = fast::clamp(dot(_26407, _19995), 0.0, 1.0);
                float _6207 = fast::clamp(dot(_26407, _6197), 0.0, 1.0);
                float3 _21056 = _5757 + (_14173 * powr(1.0 - fast::clamp(dot(_5384, _6197), 0.0, 1.0), 5.0));
                float _21070 = ((_6207 * _6207) * _14188) + 1.0;
                _6245 = _28122 + (((((float3(1.0) - _21056) * _5751) + ((_21056 * ((_14183 / ((3.1415927410125732421875 * _21070) * _21070)) * (0.5 / fast::max((_6202 * _14214) + (_27248 * sqrt(((_6202 * _6202) * _14210) + _14183)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _6202) * _28120);
            }
            _28346 = _28122;
        }
        else
        {
            _28346 = _28123;
        }
        _28342 = _28346;
    }
    float4 _6262 = _6257.sample(_3627, _5036);
    float _6283 = -length(_5383);
    float _28448;
    if (_387._m9.w != 0.0)
    {
        float _6307 = _387._m9.w * (in.m_4657 - _387._m6.xyz).y;
        float _28445;
        if (abs(_6307) < 9.9999997473787516355514526367188e-05)
        {
            _28445 = 1.0 - (0.5 * _6307);
        }
        else
        {
            _28445 = (1.0 - exp(fast::min(-_6307, 60.0))) / _6307;
        }
        _28448 = 1.0 - exp((_6283 * (_387._m7.w * exp(fast::min((-_387._m9.w) * (_387._m6.y - _387._m6.w), 30.0)))) * _28445);
    }
    else
    {
        _28448 = 1.0 - exp(_6283 * _387._m7.w);
    }
    float3 _28512;
    if (_387._m34.z > 0.5)
    {
        float3 _28472;
        if (_387._m29.x > 0.5)
        {
            float _21169 = (_387._m29.z * _26407.x) - (_387._m29.w * _26407.z);
            float _21182 = (_387._m29.w * _26407.x) + (_387._m29.z * _26407.z);
            float _21200 = 1.09254801273345947265625 * _21169;
            spvUnsafeArray<float, 9> _24185 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _26407.y, 0.48860299587249755859375 * _21182, 0.48860299587249755859375 * _21169, _21200 * _26407.y, (1.09254801273345947265625 * _26407.y) * _21182, 0.3153919875621795654296875 * (((3.0 * _21182) * _21182) - 1.0), _21200 * _21182, 0.546274006366729736328125 * ((_21169 * _21169) - (_26407.y * _26407.y)) });
            spvUnsafeArray<float, 9> _21114 = _24185;
            float3 _28471;
            _28471 = float3(0.0);
            for (int _28470 = 0; _28470 < 9; )
            {
                _28471 += (_3625.read(uint2((int2(496, 256) + int2(_28470, 0))), 0).xyz * _21114[_28470]);
                _28470++;
                continue;
            }
            _28472 = fast::max(_28471, float3(0.0)) * _387._m29.y;
        }
        else
        {
            _28472 = mix(_387._m9.xyz, _387._m8.xyz, float3((_26407.y * 0.5) + 0.5)) * _387._m8.w;
        }
        float3 _28477;
        if (_387._m34.y > 0.5)
        {
            int _21377 = int(_387._m34.y);
            int _21380 = int(_387._m34.x);
            float3 _28476;
            _28476 = _28472;
            float3 _28975;
            for (int _28475 = 0; _28475 < _21377; _28476 = _28975, _28475++)
            {
                int _21392 = 8 * (_21380 + _28475);
                float4 _21601 = as_type<float4>(_2380._m0[_21392 + 3]);
                float4 _21645 = as_type<float4>(_2380._m0[_21392]);
                float4 _21651 = as_type<float4>(_2380._m0[_21392 + 1]);
                float4 _21657 = as_type<float4>(_2380._m0[_21392 + 2]);
                float3 _21619 = _21645.xyz;
                float _21623 = _21645.w;
                float3 _21626 = _21651.xyz;
                float _21630 = _21651.w;
                float3 _21633 = _21657.xyz;
                float _21637 = _21657.w;
                float3 _21639 = float3(dot(_21619, in.m_4657) + _21623, dot(_21626, in.m_4657) + _21630, dot(_21633, in.m_4657) + _21637);
                float3 _21401 = _21601.xyz;
                float _21403 = _21601.w;
                float _28712;
                do
                {
                    float3 _21669 = _21401 - abs(_21639);
                    float _21677 = fast::min(_21669.x, fast::min(_21669.y, _21669.z));
                    if (_21677 <= 0.0)
                    {
                        _28712 = 0.0;
                        break;
                    }
                    if (_21403 <= 0.0)
                    {
                        _28712 = 1.0;
                        break;
                    }
                    float _21689 = fast::min(_21677 / _21403, 1.0);
                    _28712 = (_21689 * _21689) * (3.0 - (2.0 * _21689));
                    break;
                } while(false);
                if (_28712 <= 0.0)
                {
                    _28975 = _28476;
                    continue;
                }
                float3 _21412 = as_type<float4>(_2380._m0[_21392 + 4]).xyz;
                float4 _21710 = as_type<float4>(_2380._m0[_21392 + 5]);
                int _21716 = int(((device uint*)&_2380._m0[_21392 + 6])[0u]);
                float _21726 = dot(_21619, _26407);
                float _21732 = dot(_21626, _26407);
                float _21738 = dot(_21633, _26407);
                float3 _21739 = float3(_21726, _21732, _21738);
                float3 _21432 = (in.m_4657 + (_26407 * _21710.x)) + (_5384 * _21710.y);
                float3 _21451 = fast::clamp((((float3(dot(_21619, _21432) + _21623, dot(_21626, _21432) + _21630, dot(_21633, _21432) + _21637) + _21401) / fast::max(_21401 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _21412) - float3(0.5), float3(0.0), _21412 - float3(1.0));
                int3 _21453 = int3(_21412);
                int3 _21460 = min(int3(_21451), max((_21453 - int3(2)), int3(0)));
                float3 _21464 = _21451 - float3(_21460);
                float _21819 = 0.48860299587249755859375 * _21732;
                float _21822 = 0.48860299587249755859375 * _21738;
                float _21825 = 0.48860299587249755859375 * _21726;
                float _21830 = 1.09254801273345947265625 * _21726;
                float _21833 = _21830 * _21732;
                float _21839 = (1.09254801273345947265625 * _21732) * _21738;
                float _21847 = 0.3153919875621795654296875 * (((3.0 * _21738) * _21738) - 1.0);
                float _21853 = _21830 * _21738;
                float _21867 = 0.546274006366729736328125 * ((_21726 * _21726) - (_21732 * _21732));
                int3 _21886 = _21453 - int3(1);
                int3 _21887 = min(_21460, _21886);
                int _21892 = _21453.x;
                int _21896 = _21453.y;
                int _21904 = _21716 + ((_21887.x + (_21892 * (_21887.y + (_21896 * _21887.z)))) * 4);
                float3 _21907 = float3(1.0) - _21464;
                float3 _21925 = (((((float3(_21887) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _21935 = dot(_21925 * rsqrt(fast::max(dot(_21925, _21925), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                float _21938 = _21907.x;
                float _21940 = _21907.y;
                float _21941 = _21938 * _21940;
                float _21943 = _21907.z;
                int _21967 = _21904 + 3;
                float _21953 = ((_21941 * _21943) * ((0.25 * (_21935 * _21935)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_21967])[1u])).y > 0.5);
                int _21997 = _21904 + 1;
                int _22001 = _21904 + 2;
                float2 _22013 = float2(as_type<half2>(_2380._m0[_21904].y));
                float2 _22022 = float2(as_type<half2>(_2380._m0[_21997].x));
                float2 _22031 = float2(as_type<half2>(_2380._m0[_21997].w));
                float2 _22040 = float2(as_type<half2>(_2380._m0[_22001].z));
                float3 _22128 = (((((((float3(float2(as_type<half2>(_2380._m0[_21904].x)), _22013.x) * 0.2820949852466583251953125) + (float3(_22013.y, float2(as_type<half2>(_2380._m0[_21904].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_21904].w)), _22022.x) * _21822)) + (float3(_22022.y, float2(as_type<half2>(_2380._m0[_21997].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_21997].z)), _22031.x) * _21833)) + (float3(_22031.y, float2(as_type<half2>(_2380._m0[_22001].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_22001].y)), _22040.x) * _21847)) + (float3(_22040.y, float2(as_type<half2>(_2380._m0[_22001].w))) * _21853);
                int3 _22156 = min((_21460 + int3(1, 0, 0)), _21886);
                int _22173 = _21716 + ((_22156.x + (_21892 * (_22156.y + (_21896 * _22156.z)))) * 4);
                float3 _22194 = (((((float3(_22156) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _22204 = dot(_22194 * rsqrt(fast::max(dot(_22194, _22194), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                float _22210 = _21464.x * _21940;
                int _22236 = _22173 + 3;
                float _22222 = ((_22210 * _21943) * ((0.25 * (_22204 * _22204)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22236])[1u])).y > 0.5);
                int _22266 = _22173 + 1;
                int _22270 = _22173 + 2;
                float2 _22282 = float2(as_type<half2>(_2380._m0[_22173].y));
                float2 _22291 = float2(as_type<half2>(_2380._m0[_22266].x));
                float2 _22300 = float2(as_type<half2>(_2380._m0[_22266].w));
                float2 _22309 = float2(as_type<half2>(_2380._m0[_22270].z));
                float3 _22397 = (((((((float3(float2(as_type<half2>(_2380._m0[_22173].x)), _22282.x) * 0.2820949852466583251953125) + (float3(_22282.y, float2(as_type<half2>(_2380._m0[_22173].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_22173].w)), _22291.x) * _21822)) + (float3(_22291.y, float2(as_type<half2>(_2380._m0[_22266].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_22266].z)), _22300.x) * _21833)) + (float3(_22300.y, float2(as_type<half2>(_2380._m0[_22270].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_22270].y)), _22309.x) * _21847)) + (float3(_22309.y, float2(as_type<half2>(_2380._m0[_22270].w))) * _21853);
                int3 _22425 = min((_21460 + int3(0, 1, 0)), _21886);
                int _22442 = _21716 + ((_22425.x + (_21892 * (_22425.y + (_21896 * _22425.z)))) * 4);
                float3 _22463 = (((((float3(_22425) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _22473 = dot(_22463 * rsqrt(fast::max(dot(_22463, _22463), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                float _22479 = _21938 * _21464.y;
                int _22505 = _22442 + 3;
                float _22491 = ((_22479 * _21943) * ((0.25 * (_22473 * _22473)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22505])[1u])).y > 0.5);
                int _22535 = _22442 + 1;
                int _22539 = _22442 + 2;
                float2 _22551 = float2(as_type<half2>(_2380._m0[_22442].y));
                float2 _22560 = float2(as_type<half2>(_2380._m0[_22535].x));
                float2 _22569 = float2(as_type<half2>(_2380._m0[_22535].w));
                float2 _22578 = float2(as_type<half2>(_2380._m0[_22539].z));
                float3 _22666 = (((((((float3(float2(as_type<half2>(_2380._m0[_22442].x)), _22551.x) * 0.2820949852466583251953125) + (float3(_22551.y, float2(as_type<half2>(_2380._m0[_22442].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_22442].w)), _22560.x) * _21822)) + (float3(_22560.y, float2(as_type<half2>(_2380._m0[_22535].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_22535].z)), _22569.x) * _21833)) + (float3(_22569.y, float2(as_type<half2>(_2380._m0[_22539].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_22539].y)), _22578.x) * _21847)) + (float3(_22578.y, float2(as_type<half2>(_2380._m0[_22539].w))) * _21853);
                int3 _22694 = min((_21460 + int3(1, 1, 0)), _21886);
                int _22711 = _21716 + ((_22694.x + (_21892 * (_22694.y + (_21896 * _22694.z)))) * 4);
                float3 _22732 = (((((float3(_22694) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _22742 = dot(_22732 * rsqrt(fast::max(dot(_22732, _22732), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                float _22748 = _21464.x * _21464.y;
                int _22774 = _22711 + 3;
                float _22760 = ((_22748 * _21943) * ((0.25 * (_22742 * _22742)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_22774])[1u])).y > 0.5);
                int _22804 = _22711 + 1;
                int _22808 = _22711 + 2;
                float2 _22820 = float2(as_type<half2>(_2380._m0[_22711].y));
                float2 _22829 = float2(as_type<half2>(_2380._m0[_22804].x));
                float2 _22838 = float2(as_type<half2>(_2380._m0[_22804].w));
                float2 _22847 = float2(as_type<half2>(_2380._m0[_22808].z));
                float3 _22935 = (((((((float3(float2(as_type<half2>(_2380._m0[_22711].x)), _22820.x) * 0.2820949852466583251953125) + (float3(_22820.y, float2(as_type<half2>(_2380._m0[_22711].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_22711].w)), _22829.x) * _21822)) + (float3(_22829.y, float2(as_type<half2>(_2380._m0[_22804].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_22804].z)), _22838.x) * _21833)) + (float3(_22838.y, float2(as_type<half2>(_2380._m0[_22808].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_22808].y)), _22847.x) * _21847)) + (float3(_22847.y, float2(as_type<half2>(_2380._m0[_22808].w))) * _21853);
                int3 _22963 = min((_21460 + int3(0, 0, 1)), _21886);
                int _22980 = _21716 + ((_22963.x + (_21892 * (_22963.y + (_21896 * _22963.z)))) * 4);
                float3 _23001 = (((((float3(_22963) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _23011 = dot(_23001 * rsqrt(fast::max(dot(_23001, _23001), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                int _23043 = _22980 + 3;
                float _23029 = ((_21941 * _21464.z) * ((0.25 * (_23011 * _23011)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23043])[1u])).y > 0.5);
                int _23073 = _22980 + 1;
                int _23077 = _22980 + 2;
                float2 _23089 = float2(as_type<half2>(_2380._m0[_22980].y));
                float2 _23098 = float2(as_type<half2>(_2380._m0[_23073].x));
                float2 _23107 = float2(as_type<half2>(_2380._m0[_23073].w));
                float2 _23116 = float2(as_type<half2>(_2380._m0[_23077].z));
                float3 _23204 = (((((((float3(float2(as_type<half2>(_2380._m0[_22980].x)), _23089.x) * 0.2820949852466583251953125) + (float3(_23089.y, float2(as_type<half2>(_2380._m0[_22980].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_22980].w)), _23098.x) * _21822)) + (float3(_23098.y, float2(as_type<half2>(_2380._m0[_23073].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_23073].z)), _23107.x) * _21833)) + (float3(_23107.y, float2(as_type<half2>(_2380._m0[_23077].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_23077].y)), _23116.x) * _21847)) + (float3(_23116.y, float2(as_type<half2>(_2380._m0[_23077].w))) * _21853);
                float4 _21531 = (((float4((_22128 + (float3(float2(as_type<half2>(_2380._m0[_21967].x)), float2(as_type<half2>(_2380._m0[_21967].y)).x) * _21867)) * _21953, _21953) + float4((_22397 + (float3(float2(as_type<half2>(_2380._m0[_22236].x)), float2(as_type<half2>(_2380._m0[_22236].y)).x) * _21867)) * _22222, _22222)) + float4((_22666 + (float3(float2(as_type<half2>(_2380._m0[_22505].x)), float2(as_type<half2>(_2380._m0[_22505].y)).x) * _21867)) * _22491, _22491)) + float4((_22935 + (float3(float2(as_type<half2>(_2380._m0[_22774].x)), float2(as_type<half2>(_2380._m0[_22774].y)).x) * _21867)) * _22760, _22760)) + float4((_23204 + (float3(float2(as_type<half2>(_2380._m0[_23043].x)), float2(as_type<half2>(_2380._m0[_23043].y)).x) * _21867)) * _23029, _23029);
                int3 _23232 = min((_21460 + int3(1, 0, 1)), _21886);
                int _23249 = _21716 + ((_23232.x + (_21892 * (_23232.y + (_21896 * _23232.z)))) * 4);
                float3 _23270 = (((((float3(_23232) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _23280 = dot(_23270 * rsqrt(fast::max(dot(_23270, _23270), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                int _23312 = _23249 + 3;
                float _23298 = ((_22210 * _21464.z) * ((0.25 * (_23280 * _23280)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23312])[1u])).y > 0.5);
                int _23342 = _23249 + 1;
                int _23346 = _23249 + 2;
                float2 _23358 = float2(as_type<half2>(_2380._m0[_23249].y));
                float2 _23367 = float2(as_type<half2>(_2380._m0[_23342].x));
                float2 _23376 = float2(as_type<half2>(_2380._m0[_23342].w));
                float2 _23385 = float2(as_type<half2>(_2380._m0[_23346].z));
                float3 _23473 = (((((((float3(float2(as_type<half2>(_2380._m0[_23249].x)), _23358.x) * 0.2820949852466583251953125) + (float3(_23358.y, float2(as_type<half2>(_2380._m0[_23249].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_23249].w)), _23367.x) * _21822)) + (float3(_23367.y, float2(as_type<half2>(_2380._m0[_23342].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_23342].z)), _23376.x) * _21833)) + (float3(_23376.y, float2(as_type<half2>(_2380._m0[_23346].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_23346].y)), _23385.x) * _21847)) + (float3(_23385.y, float2(as_type<half2>(_2380._m0[_23346].w))) * _21853);
                int3 _23501 = min((_21460 + int3(0, 1, 1)), _21886);
                int _23518 = _21716 + ((_23501.x + (_21892 * (_23501.y + (_21896 * _23501.z)))) * 4);
                float3 _23539 = (((((float3(_23501) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _23549 = dot(_23539 * rsqrt(fast::max(dot(_23539, _23539), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                int _23581 = _23518 + 3;
                float _23567 = ((_22479 * _21464.z) * ((0.25 * (_23549 * _23549)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23581])[1u])).y > 0.5);
                int _23611 = _23518 + 1;
                int _23615 = _23518 + 2;
                float2 _23627 = float2(as_type<half2>(_2380._m0[_23518].y));
                float2 _23636 = float2(as_type<half2>(_2380._m0[_23611].x));
                float2 _23645 = float2(as_type<half2>(_2380._m0[_23611].w));
                float2 _23654 = float2(as_type<half2>(_2380._m0[_23615].z));
                float3 _23742 = (((((((float3(float2(as_type<half2>(_2380._m0[_23518].x)), _23627.x) * 0.2820949852466583251953125) + (float3(_23627.y, float2(as_type<half2>(_2380._m0[_23518].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_23518].w)), _23636.x) * _21822)) + (float3(_23636.y, float2(as_type<half2>(_2380._m0[_23611].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_23611].z)), _23645.x) * _21833)) + (float3(_23645.y, float2(as_type<half2>(_2380._m0[_23615].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_23615].y)), _23654.x) * _21847)) + (float3(_23654.y, float2(as_type<half2>(_2380._m0[_23615].w))) * _21853);
                int3 _23770 = min((_21460 + int3(1)), _21886);
                int _23787 = _21716 + ((_23770.x + (_21892 * (_23770.y + (_21896 * _23770.z)))) * 4);
                float3 _23808 = (((((float3(_23770) + float3(0.5)) / _21412) * _21401) * 2.0) - _21401) - _21639;
                float _23818 = dot(_23808 * rsqrt(fast::max(dot(_23808, _23808), 1.0000000133514319600180897396058e-10)), _21739) + 1.0;
                int _23850 = _23787 + 3;
                float _23836 = ((_22748 * _21464.z) * ((0.25 * (_23818 * _23818)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2380._m0[_23850])[1u])).y > 0.5);
                int _23880 = _23787 + 1;
                int _23884 = _23787 + 2;
                float2 _23896 = float2(as_type<half2>(_2380._m0[_23787].y));
                float2 _23905 = float2(as_type<half2>(_2380._m0[_23880].x));
                float2 _23914 = float2(as_type<half2>(_2380._m0[_23880].w));
                float2 _23923 = float2(as_type<half2>(_2380._m0[_23884].z));
                float3 _24011 = (((((((float3(float2(as_type<half2>(_2380._m0[_23787].x)), _23896.x) * 0.2820949852466583251953125) + (float3(_23896.y, float2(as_type<half2>(_2380._m0[_23787].z))) * _21819)) + (float3(float2(as_type<half2>(_2380._m0[_23787].w)), _23905.x) * _21822)) + (float3(_23905.y, float2(as_type<half2>(_2380._m0[_23880].y))) * _21825)) + (float3(float2(as_type<half2>(_2380._m0[_23880].z)), _23914.x) * _21833)) + (float3(_23914.y, float2(as_type<half2>(_2380._m0[_23884].x))) * _21839)) + (float3(float2(as_type<half2>(_2380._m0[_23884].y)), _23923.x) * _21847)) + (float3(_23923.y, float2(as_type<half2>(_2380._m0[_23884].w))) * _21853);
                float4 _21570 = ((_21531 + float4((_23473 + (float3(float2(as_type<half2>(_2380._m0[_23312].x)), float2(as_type<half2>(_2380._m0[_23312].y)).x) * _21867)) * _23298, _23298)) + float4((_23742 + (float3(float2(as_type<half2>(_2380._m0[_23581].x)), float2(as_type<half2>(_2380._m0[_23581].y)).x) * _21867)) * _23567, _23567)) + float4((_24011 + (float3(float2(as_type<half2>(_2380._m0[_23850].x)), float2(as_type<half2>(_2380._m0[_23850].y)).x) * _21867)) * _23836, _23836);
                float _21574 = _21570.w;
                float3 _28976;
                if (_21574 > 9.9999997473787516355514526367188e-06)
                {
                    _28976 = mix(_28476, (fast::max(_21570.xyz, float3(0.0)) / float3(_21574)) * _21710.z, float3(_28712));
                }
                else
                {
                    _28976 = _28476;
                }
                _28975 = _28976;
            }
            _28477 = _28476;
        }
        else
        {
            _28477 = _28472;
        }
        _28512 = _28477 * _27362;
    }
    else
    {
        _28512 = mix(mix(_28342, _27207, float3(_3970._m1.y)) + (((_3970._m5.xyz * _6262.xyz) * (float3(1.0) + in.m_5397.yzw)) * in.m_5712.z), _387._m7.xyz, float3(_28448));
    }
    float3 _28513;
    if (_387._m33.w > 0.5)
    {
        _28513 = _28512 / (float3(1.0) + _28512);
    }
    else
    {
        _28513 = _28512;
    }
    out.m_6407 = float4(_28513, in.m_5055.w * in.m_5088.w);
    float2 _28711;
    do
    {
        if (in.m_6417.w <= 0.0)
        {
            _28711 = float2(0.0);
            break;
        }
        _28711 = ((in.m_6417.xy / float2(in.m_6417.w)) - (in.m_6416.xy / float2(in.m_6416.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6415 = _28711;
    return out;
}

