// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d9e30ec1f2cd0e5a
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

constant float3 _41001 = {};
constant float2 _41039 = {};
constant float4 _41054 = {};
constant float _44954 = {};

constant spvUnsafeArray<float3, 4> _1161 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1478 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1487 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2543 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3775 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _5096 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_8213 [[color(0)]];
    float2 m_8221 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4749 [[user(locn0)]];
    float3 m_4132 [[user(locn1)]];
    float2 m_6715 [[user(locn2)]];
    float4 m_7310 [[user(locn3)]];
    float3 m_4165 [[user(locn4)]];
    float4 m_7638 [[user(locn5)]];
    float4 m_8222 [[user(locn6)]];
    float4 m_8223 [[user(locn7)]];
    float4 m_4137 [[user(locn8)]];
    float4 m_7330 [[user(locn9)]];
    float4 m_7954 [[user(locn10)]];
    float3 m_4271 [[user(locn11)]];
    float3 m_4273 [[user(locn12)]];
    float3 m_4275 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _4061& _4063 [[buffer(2)]], constant _4740& _4742 [[buffer(3)]], constant _4774& _4776 [[buffer(4)]], constant _4782& _4784 [[buffer(5)]], constant _4874& _4876 [[buffer(6)]], constant _4895& _4897 [[buffer(7)]], constant _485& _487 [[buffer(15)]], constant _4989& _4991 [[buffer(16)]], const device _2470& _2472 [[buffer(21)]], const device _1680& _1682 [[buffer(22)]], const device _1942& _1944 [[buffer(24)]], texture2d<float> _507 [[texture(0)]], texture2d<float> _7301 [[texture(1)]], texture2d<float> _7717 [[texture(2)]], texture2d<float> _4526 [[texture(3)]], texture2d<float> _7401 [[texture(4)]], texture2d<float> _8039 [[texture(5)]], texture2d<float> _3718 [[texture(6)]], texture2d<float> _3819 [[texture(7)]], sampler _507Smplr [[sampler(0)]], sampler _3720 [[sampler(1)]], sampler _3821 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _7291 = float2(dot(_4063._m2.xy, in.m_6715) + _4063._m2.z, dot(_4063._m3.xy, in.m_6715) + _4063._m3.z);
    bool _7295 = _4063._m7.x > 0.0;
    float4 _40970;
    float3 _40988;
    float3 _41008;
    float2 _41027;
    float4 _41046;
    float2 _41071;
    float4 _41091;
    float2 _41118;
    float4 _41140;
    if (_7295)
    {
        float3 _8371 = fast::normalize(transpose(float3x3(in.m_4271, in.m_4273, in.m_4275)) * fast::normalize(in.m_4132));
        float3 _8377 = fast::max(abs(_8371) - float3(0.5), float3(0.0));
        float3 _8380 = _8377 * _8377;
        float3 _8392 = _8380 / float3(fast::max((_8380.x + _8380.y) + _8380.z, 9.9999999392252902907785028219223e-09));
        float3 _8395 = in.m_4165 * _4063._m7.x;
        float3 _8397 = dfdx(in.m_4165);
        float3 _8399 = _8397 * _4063._m7.x;
        float3 _8401 = dfdy(in.m_4165);
        float3 _8403 = _8401 * _4063._m7.x;
        bool _8462 = (_4063._m7.y > 0.5) && (_4063._m7.y < 1.5);
        float2 _40958;
        if (_8462)
        {
            _40958 = _8395.yz;
        }
        else
        {
            _40958 = float2(_8395.z, -_8395.y);
        }
        float2 _8411 = _40958 + _4063._m7.zw;
        bool _8479 = _4063._m7.y > 1.5;
        float2 _40959;
        if (_8479)
        {
            _40959 = _8395.zx;
        }
        else
        {
            _40959 = _8395.xz;
        }
        float2 _8416 = _40959 + _4063._m7.zw;
        float2 _40960;
        if (_8462)
        {
            _40960 = _8395.yx;
        }
        else
        {
            _40960 = float2(_8395.x, -_8395.y);
        }
        float2 _8421 = _40960 + _4063._m7.zw;
        float2 _40961;
        if (_8462)
        {
            _40961 = _8399.yz;
        }
        else
        {
            _40961 = float2(_8399.z, -_8399.y);
        }
        float2 _40962;
        if (_8462)
        {
            _40962 = _8403.yz;
        }
        else
        {
            _40962 = float2(_8403.z, -_8403.y);
        }
        float4 _8432 = float4(_40961, _40962);
        float2 _40963;
        if (_8479)
        {
            _40963 = _8399.zx;
        }
        else
        {
            _40963 = _8399.xz;
        }
        float2 _40964;
        if (_8479)
        {
            _40964 = _8403.zx;
        }
        else
        {
            _40964 = _8403.xz;
        }
        float4 _8443 = float4(_40963, _40964);
        float2 _40965;
        if (_8462)
        {
            _40965 = _8399.yx;
        }
        else
        {
            _40965 = float2(_8399.x, -_8399.y);
        }
        float2 _40966;
        if (_8462)
        {
            _40966 = _8403.yx;
        }
        else
        {
            _40966 = float2(_8403.x, -_8403.y);
        }
        float4 _8454 = float4(_40965, _40966);
        float _8618 = _8392.x;
        float4 _40967;
        if (_8618 > 0.0)
        {
            _40967 = _7301.sample(_3720, _8411, gradient2d(_8432.xy, _8432.zw)) * _8618;
        }
        else
        {
            _40967 = float4(0.0);
        }
        float _8637 = _8392.y;
        float4 _40968;
        if (_8637 > 0.0)
        {
            _40968 = _40967 + (_7301.sample(_3720, _8416, gradient2d(_8443.xy, _8443.zw)) * _8637);
        }
        else
        {
            _40968 = _40967;
        }
        float _8656 = _8392.z;
        float4 _40969;
        if (_8656 > 0.0)
        {
            _40969 = _40968 + (_7301.sample(_3720, _8421, gradient2d(_8454.xy, _8454.zw)) * _8656);
        }
        else
        {
            _40969 = _40968;
        }
        _41140 = _8454;
        _41118 = _8421;
        _41091 = _8443;
        _41071 = _8416;
        _41046 = _8432;
        _41027 = _8411;
        _41008 = _8392;
        _40988 = _8371;
        _40970 = _40969;
    }
    else
    {
        _41140 = _41054;
        _41118 = _41039;
        _41091 = _41054;
        _41071 = _41039;
        _41046 = _41054;
        _41027 = _41039;
        _41008 = _41001;
        _40988 = _41001;
        _40970 = _7301.sample(_3720, _7291);
    }
    float3 _7334 = ((in.m_7310.xyz * _4063._m0.xyz) * _40970.xyz) * in.m_7330.xyz;
    float3 _40973;
    if (_4063._m1.x > 0.5)
    {
        float2 _7349 = floor(in.m_4749.xz * float2(0.5));
        _40973 = _7334 * ((mod(abs(_7349.x + _7349.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40973 = _7334;
    }
    float3 _41345;
    float _41934;
    float2 _42008;
    if (_4063._m3.w > 0.5)
    {
        float3 _8733;
        float2 _8740;
        float _40971;
        do
        {
            float3 _8704 = float4(_4063._m2.w, _4063._m3.w, 0.0, 0.0).xyy;
            float3 _8707 = floor(_8704 * float3(1.52587890625e-05));
            float3 _8712 = _8704 - (_8707 * 65536.0);
            float3 _8715 = floor(_8712 * float3(0.00390625));
            float3 _8723 = _8712 - (_8715 * 256.0);
            _8733 = (float3(_8723.x, _8715.x, _8707.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8740 = float2(_8723.y, _8715.y) * float2(0.0039215688593685626983642578125);
            float _8743 = _8707.y - 128.0;
            float _8749 = floor(_8743 * 0.03125) * 0.3333333432674407958984375;
            float3 _8755 = fast::normalize(in.m_4132);
            float _8759 = dot(_8755, in.m_4137.xyz);
            float _8771 = (_8759 / fast::max(length(in.m_4137.xyz - (_8755 * _8759)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8771) < (-2.0))
            {
                _40971 = 0.0;
                break;
            }
            float3 _8779 = in.m_4165 * (4.0 * exp2(mod(_8743, 32.0) * 0.3333333432674407958984375));
            float3 _8823 = floor(_8779);
            float3 _8826 = _8779 - _8823;
            float3 _8834 = (_8826 * _8826) * (float3(3.0) - (_8826 * 2.0));
            uint3 _8901 = uint3(int3(_8823));
            uint _8914 = (((_8901.x * 1597334677u) ^ (_8901.y * 3812015801u)) ^ (_8901.z * 2798796415u)) * 1597334677u;
            uint3 _8929 = uint3(int3(_8823 + float3(1.0, 0.0, 0.0)));
            uint _8942 = (((_8929.x * 1597334677u) ^ (_8929.y * 3812015801u)) ^ (_8929.z * 2798796415u)) * 1597334677u;
            float _8843 = _8834.x;
            uint3 _8957 = uint3(int3(_8823 + float3(0.0, 1.0, 0.0)));
            uint _8970 = (((_8957.x * 1597334677u) ^ (_8957.y * 3812015801u)) ^ (_8957.z * 2798796415u)) * 1597334677u;
            uint3 _8985 = uint3(int3(_8823 + float3(1.0, 1.0, 0.0)));
            uint _8998 = (((_8985.x * 1597334677u) ^ (_8985.y * 3812015801u)) ^ (_8985.z * 2798796415u)) * 1597334677u;
            float _8859 = _8834.y;
            uint3 _9013 = uint3(int3(_8823 + float3(0.0, 0.0, 1.0)));
            uint _9026 = (((_9013.x * 1597334677u) ^ (_9013.y * 3812015801u)) ^ (_9013.z * 2798796415u)) * 1597334677u;
            uint3 _9041 = uint3(int3(_8823 + float3(1.0, 0.0, 1.0)));
            uint _9054 = (((_9041.x * 1597334677u) ^ (_9041.y * 3812015801u)) ^ (_9041.z * 2798796415u)) * 1597334677u;
            uint3 _9069 = uint3(int3(_8823 + float3(0.0, 1.0, 1.0)));
            uint _9082 = (((_9069.x * 1597334677u) ^ (_9069.y * 3812015801u)) ^ (_9069.z * 2798796415u)) * 1597334677u;
            uint3 _9097 = uint3(int3(_8823 + float3(1.0)));
            uint _9110 = (((_9097.x * 1597334677u) ^ (_9097.y * 3812015801u)) ^ (_9097.z * 2798796415u)) * 1597334677u;
            float3 _8785 = (_8779 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _9136 = floor(_8785);
            float3 _9139 = _8785 - _9136;
            float3 _9147 = (_9139 * _9139) * (float3(3.0) - (_9139 * 2.0));
            uint3 _9214 = uint3(int3(_9136));
            uint _9227 = (((_9214.x * 1597334677u) ^ (_9214.y * 3812015801u)) ^ (_9214.z * 2798796415u)) * 1597334677u;
            uint3 _9242 = uint3(int3(_9136 + float3(1.0, 0.0, 0.0)));
            uint _9255 = (((_9242.x * 1597334677u) ^ (_9242.y * 3812015801u)) ^ (_9242.z * 2798796415u)) * 1597334677u;
            float _9156 = _9147.x;
            uint3 _9270 = uint3(int3(_9136 + float3(0.0, 1.0, 0.0)));
            uint _9283 = (((_9270.x * 1597334677u) ^ (_9270.y * 3812015801u)) ^ (_9270.z * 2798796415u)) * 1597334677u;
            uint3 _9298 = uint3(int3(_9136 + float3(1.0, 1.0, 0.0)));
            uint _9311 = (((_9298.x * 1597334677u) ^ (_9298.y * 3812015801u)) ^ (_9298.z * 2798796415u)) * 1597334677u;
            float _9172 = _9147.y;
            uint3 _9326 = uint3(int3(_9136 + float3(0.0, 0.0, 1.0)));
            uint _9339 = (((_9326.x * 1597334677u) ^ (_9326.y * 3812015801u)) ^ (_9326.z * 2798796415u)) * 1597334677u;
            uint3 _9354 = uint3(int3(_9136 + float3(1.0, 0.0, 1.0)));
            uint _9367 = (((_9354.x * 1597334677u) ^ (_9354.y * 3812015801u)) ^ (_9354.z * 2798796415u)) * 1597334677u;
            uint3 _9382 = uint3(int3(_9136 + float3(0.0, 1.0, 1.0)));
            uint _9395 = (((_9382.x * 1597334677u) ^ (_9382.y * 3812015801u)) ^ (_9382.z * 2798796415u)) * 1597334677u;
            uint3 _9410 = uint3(int3(_9136 + float3(1.0)));
            uint _9423 = (((_9410.x * 1597334677u) ^ (_9410.y * 3812015801u)) ^ (_9410.z * 2798796415u)) * 1597334677u;
            float _8790 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8749);
            float _8794 = ((mix(mix(mix(float((_8914 ^ (_8914 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8942 ^ (_8942 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8843), mix(float((_8970 ^ (_8970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8998 ^ (_8998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8843), _8859), mix(mix(float((_9026 ^ (_9026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9054 ^ (_9054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8843), mix(float((_9082 ^ (_9082 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9110 ^ (_9110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8843), _8859), _8834.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_9227 ^ (_9227 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9255 ^ (_9255 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9156), mix(float((_9283 ^ (_9283 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9311 ^ (_9311 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9156), _9172), mix(mix(float((_9339 ^ (_9339 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9367 ^ (_9367 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9156), mix(float((_9395 ^ (_9395 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_9423 ^ (_9423 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _9156), _9172), _9147.z) * 0.3499999940395355224609375)) - 0.5;
            _40971 = smoothstep(-_8790, _8790, (_8771 + (-24.450000762939453125)) + (_8794 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8749)));
            break;
        } while(false);
        _42008 = _8740;
        _41934 = _40971;
        _41345 = mix(_40973, (in.m_7310.xyz * _8733) * mix(float3(1.0), _40970.xyz * 2.0, float3(0.5)), float3(_40971));
    }
    else
    {
        _42008 = float2(0.0);
        _41934 = 0.0;
        _41345 = _40973;
    }
    float3 _7391 = fast::normalize(in.m_4132);
    bool _7395 = _4063._m6.w < (-0.5);
    float3 _40977;
    float3 _40985;
    float4 _41817;
    if (_7395)
    {
        float4 _7406 = _7401.sample(_3720, in.m_6715);
        float3 _7416 = in.m_4137.xyz - (_7391 * dot(_7391, in.m_4137.xyz));
        float3 _40976;
        if (dot(_7416, _7416) > 9.9999999600419720025001879548654e-13)
        {
            float3 _7424 = fast::normalize(_7416);
            _40976 = fast::normalize(((_7424 * ((_7406.x * 2.0) - 1.0)) + ((cross(_7391, _7424) * ((in.m_4137.w < 0.0) ? (-1.0) : 1.0)) * ((_7406.y * 2.0) - 1.0))) + (_7391 * ((_7406.z * 2.0) - 1.0)));
        }
        else
        {
            _40976 = _7391;
        }
        float3 _41003;
        if (_7295)
        {
            _41003 = fast::normalize(transpose(float3x3(in.m_4271, in.m_4273, in.m_4275)) * _40976);
        }
        else
        {
            _41003 = _40988;
        }
        _41817 = _7406;
        _40985 = _41003;
        _40977 = _40976;
    }
    else
    {
        _41817 = float4(0.5, 0.5, 1.0, 1.0);
        _40985 = _40988;
        _40977 = _7391;
    }
    bool _7480 = _4063._m6.y > 0.5;
    float3 _41163;
    if (_7480 && _7295)
    {
        bool _9470 = (_4063._m7.y > 0.5) && (_4063._m7.y < 1.5);
        float3 _9473 = sign(_40985 + float3(9.9999999747524270787835121154785e-07));
        float3 _41109;
        if (_41008.x > 0.0)
        {
            bool3 _9479 = bool3(_9470);
            float3 _9480 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _9479);
            float3 _9483 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _9479);
            float3 _9488 = float3(_9473.x, 0.0, 0.0);
            float4 _9601 = _4526.sample(_3720, _41027, gradient2d(_41046.xy, _41046.zw));
            float3 _41059;
            if (_4063._m6.z > 0.5)
            {
                float2 _41058;
                if (_4063._m6.z > 1.5)
                {
                    _41058 = _9601.xw;
                }
                else
                {
                    _41058 = _9601.xy;
                }
                float2 _9663 = (_41058 * 2.0) - float2(1.0);
                _41059 = float3(_9663, sqrt(fast::clamp(1.0 - dot(_9663, _9663), 0.0, 1.0)));
            }
            else
            {
                _41059 = (_9601.xyz * 2.0) - float3(1.0);
            }
            float2 _9685 = _41059.xy * _4063._m4.z;
            float3 _38643 = _41059;
            _38643.x = _9685.x;
            _38643.y = _9685.y;
            float3 _9613 = float3(dot(_40985, _9480), dot(_40985, _9483), dot(_40985, _9488)) + float3(0.0, 0.0, 1.0);
            float3 _9615 = _38643 * float3(-1.0, -1.0, 1.0);
            float3 _9626 = ((_9613 * dot(_9613, _9615)) / float3(_9613.z)) - _9615;
            _41109 = (((_9480 * _9626.x) + (_9483 * _9626.y)) + (_9488 * _9626.z)) * _41008.x;
        }
        else
        {
            _41109 = float3(0.0);
        }
        float3 _41158;
        if (_41008.y > 0.0)
        {
            bool3 _9504 = bool3(_4063._m7.y > 1.5);
            float3 _9505 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _9504);
            float3 _9509 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _9504);
            float3 _9514 = float3(0.0, _9473.y, 0.0);
            float4 _9706 = _4526.sample(_3720, _41071, gradient2d(_41091.xy, _41091.zw));
            float3 _41103;
            if (_4063._m6.z > 0.5)
            {
                float2 _41102;
                if (_4063._m6.z > 1.5)
                {
                    _41102 = _9706.xw;
                }
                else
                {
                    _41102 = _9706.xy;
                }
                float2 _9768 = (_41102 * 2.0) - float2(1.0);
                _41103 = float3(_9768, sqrt(fast::clamp(1.0 - dot(_9768, _9768), 0.0, 1.0)));
            }
            else
            {
                _41103 = (_9706.xyz * 2.0) - float3(1.0);
            }
            float2 _9790 = _41103.xy * _4063._m4.z;
            float3 _38654 = _41103;
            _38654.x = _9790.x;
            _38654.y = _9790.y;
            float3 _9718 = float3(dot(_40985, _9505), dot(_40985, _9509), dot(_40985, _9514)) + float3(0.0, 0.0, 1.0);
            float3 _9720 = _38654 * float3(-1.0, -1.0, 1.0);
            float3 _9731 = ((_9718 * dot(_9718, _9720)) / float3(_9718.z)) - _9720;
            _41158 = _41109 + ((((_9505 * _9731.x) + (_9509 * _9731.y)) + (_9514 * _9731.z)) * _41008.y);
        }
        else
        {
            _41158 = _41109;
        }
        float3 _41159;
        if (_41008.z > 0.0)
        {
            bool3 _9529 = bool3(_9470);
            float3 _9530 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _9529);
            float3 _9533 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _9529);
            float3 _9538 = float3(0.0, 0.0, _9473.z);
            float4 _9811 = _4526.sample(_3720, _41118, gradient2d(_41140.xy, _41140.zw));
            float3 _41152;
            if (_4063._m6.z > 0.5)
            {
                float2 _41151;
                if (_4063._m6.z > 1.5)
                {
                    _41151 = _9811.xw;
                }
                else
                {
                    _41151 = _9811.xy;
                }
                float2 _9873 = (_41151 * 2.0) - float2(1.0);
                _41152 = float3(_9873, sqrt(fast::clamp(1.0 - dot(_9873, _9873), 0.0, 1.0)));
            }
            else
            {
                _41152 = (_9811.xyz * 2.0) - float3(1.0);
            }
            float2 _9895 = _41152.xy * _4063._m4.z;
            float3 _38665 = _41152;
            _38665.x = _9895.x;
            _38665.y = _9895.y;
            float3 _9823 = float3(dot(_40985, _9530), dot(_40985, _9533), dot(_40985, _9538)) + float3(0.0, 0.0, 1.0);
            float3 _9825 = _38665 * float3(-1.0, -1.0, 1.0);
            float3 _9836 = ((_9823 * dot(_9823, _9825)) / float3(_9823.z)) - _9825;
            _41159 = _41158 + ((((_9530 * _9836.x) + (_9533 * _9836.y)) + (_9538 * _9836.z)) * _41008.z);
        }
        else
        {
            _41159 = _41158;
        }
        float3 _9559 = cross(in.m_4271, in.m_4273);
        _41163 = fast::normalize((float3x3(cross(in.m_4273, in.m_4275), cross(in.m_4275, in.m_4271), _9559) * _41159) * ((dot(_9559, in.m_4275) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _41164;
        if (_7480)
        {
            float3 _7501 = in.m_4137.xyz - (_40977 * dot(_40977, in.m_4137.xyz));
            float3 _41165;
            if (dot(_7501, _7501) > 9.9999999600419720025001879548654e-13)
            {
                float3 _7509 = fast::normalize(_7501);
                float4 _7524 = _4526.sample(_3720, _7291);
                float3 _40980;
                if (_4063._m6.z > 0.5)
                {
                    float2 _40979;
                    if (_4063._m6.z > 1.5)
                    {
                        _40979 = _7524.xw;
                    }
                    else
                    {
                        _40979 = _7524.xy;
                    }
                    float2 _7545 = (_40979 * 2.0) - float2(1.0);
                    _40980 = float3(_7545, sqrt(fast::clamp(1.0 - dot(_7545, _7545), 0.0, 1.0)));
                }
                else
                {
                    _40980 = (_7524.xyz * 2.0) - float3(1.0);
                }
                float2 _7567 = _40980.xy * _4063._m4.z;
                _41165 = fast::normalize(((_7509 * _7567.x) + ((cross(_40977, _7509) * ((in.m_4137.w < 0.0) ? (-1.0) : 1.0)) * _7567.y)) + (_40977 * _40980.z));
            }
            else
            {
                _41165 = _40977;
            }
            _41164 = _41165;
        }
        else
        {
            _41164 = _40977;
        }
        _41163 = _41164;
    }
    bool _7590 = _4063._m5.w > 0.5;
    float _41160;
    if (_7590)
    {
        _41160 = fast::clamp(_4063._m1.z, 0.0, 1.0);
    }
    else
    {
        _41160 = 0.0;
    }
    bool _7606;
    if (_7590)
    {
        _7606 = !gl_FrontFacing;
    }
    else
    {
        _7606 = _7590;
    }
    float3 _41275;
    if (_7606 && (_41160 <= 0.0))
    {
        _41275 = -_41163;
    }
    else
    {
        _41275 = _41163;
    }
    float3 _7618 = fast::normalize(_487._m4.xyz);
    float3 _7624 = _487._m6.xyz - in.m_4749;
    float3 _7625 = fast::normalize(_7624);
    float3 _7630 = fast::normalize(_7618 + _7625);
    float3 _7636 = _7391 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7641 = in.m_7638.x > 0.5;
    float3 _42074;
    float _42117;
    if ((_487._m5.w > 0.5) && _7641)
    {
        float _9937;
        float _41243;
        float3 _41244;
        do
        {
            int _9929 = int(_487._m21.x);
            _9937 = dot(_487._m20.xyz, in.m_4749) + _487._m20.w;
            int _41166;
            _41166 = 0;
            for (;;)
            {
                bool _9943 = _41166 < (_9929 - 1);
                bool _9951;
                if (_9943)
                {
                    _9951 = _9937 > _487._m16[_41166];
                }
                else
                {
                    _9951 = _9943;
                }
                if (_9951)
                {
                    _41166++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9937 > _487._m16[_41166])
            {
                _41244 = float3(1.0);
                _41243 = 1.0;
                break;
            }
            float _10072;
            bool _10073;
            float _9969 = dot(_7636, _7618);
            float _9975 = sqrt(fast::max(1.0 - (_9969 * _9969), 0.0));
            float _41168;
            do
            {
                _10072 = _487._m25.z;
                _10073 = _10072 <= 0.0;
                if (_10073)
                {
                    _41168 = _487._m22.z;
                    break;
                }
                _41168 = fast::max(_487._m25.w * (length(float3(_487._m14[_41166][0].x, _487._m14[_41166][1].x, _487._m14[_41166][2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                break;
            } while(false);
            float _41186;
            do
            {
                float4 _10130 = _487._m14[_41166] * float4(in.m_4749 + (_7636 * (_487._m18[_41166] * (1.0 + (_41168 * _9975)))), 1.0);
                float _10133 = _10130.x;
                bool _10134 = _10133 < 0.0;
                bool _10141;
                if (!_10134)
                {
                    _10141 = _10133 > 1.0;
                }
                else
                {
                    _10141 = _10134;
                }
                bool _10148;
                if (!_10141)
                {
                    _10148 = _10130.y < 0.0;
                }
                else
                {
                    _10148 = _10141;
                }
                bool _10155;
                if (!_10148)
                {
                    _10155 = _10130.y > 1.0;
                }
                else
                {
                    _10155 = _10148;
                }
                if (_10155)
                {
                    _41186 = 1.0;
                    break;
                }
                float2 _10168 = float2(float(_41166 & 1), float(_41166 >> 1)) * _487._m23.xy;
                float _10175 = fast::min(_10130.z, 1.0) - _487._m19[_41166];
                float2 _10198 = _10168 + (_10130.xy * _487._m23.xy);
                float2 _10211 = _487._m22.xy * 0.5;
                float4 _10224 = float4(_10168 + _10211, (_10168 + _487._m23.xy) - _10211);
                float _41184;
                do
                {
                    int _10241 = int(_10072);
                    if (_10241 > 0)
                    {
                        float2 _10275 = _487._m22.xy * _41168;
                        float _10277 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _10285 = 1.0 / float(_10241);
                        float _41182;
                        float _41183;
                        float2 _41185;
                        _41185 = float2(cos(_10277), sin(_10277));
                        _41183 = 0.0;
                        _41182 = 0.0;
                        for (int _41181 = 0; _41181 < _10241; )
                        {
                            float _10296 = (float(_41181) + 0.5) * _10285;
                            float _10303 = 1.0 - (0.5 * _10296);
                            float2 _10313 = fast::clamp(_10198 + ((_41185 * sqrt(_10296)) * _10275), _10224.xy, _10224.zw);
                            _41185 = float2((_41185.x * (-0.7373688220977783203125)) - (_41185.y * 0.675490319728851318359375), (_41185.x * 0.675490319728851318359375) + (_41185.y * (-0.7373688220977783203125)));
                            _41183 += _10303;
                            _41182 += (_10303 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10313, _10175).xy, _10175));
                            _41181++;
                            continue;
                        }
                        _41184 = _41182 / _41183;
                        break;
                    }
                    float _41180;
                    do
                    {
                        int _10389 = int(_487._m22.z);
                        if (_10389 <= 0)
                        {
                            _41180 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_10198, _10224.xy, _10224.zw), _10175).xy, _10175);
                            break;
                        }
                        float2 _10412 = (_10198 / _487._m22.xy) + float2(0.5);
                        float2 _10413 = floor(_10412);
                        float2 _10418 = _10412 - _10413;
                        float2 _10421 = _10413 - float2(0.5);
                        bool _10425 = _10389 == 1;
                        spvUnsafeArray<float2, 3> _10373;
                        spvUnsafeArray<float2, 3> _10374;
                        if (_10425)
                        {
                            float2 _10428 = _10418 * 2.0;
                            _10373[0] = float2(3.0) - _10428;
                            _10373[1] = float2(1.0) + _10428;
                            _10374[0] = ((float2(2.0) - _10418) / _10373[0]) - float2(1.0);
                            _10374[1] = (_10418 / _10373[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _10455 = _10418 * 3.0;
                            _10373[0] = float2(4.0) - _10455;
                            _10373[1] = float2(7.0);
                            _10373[2] = float2(1.0) + _10455;
                            _10374[0] = ((float2(3.0) - (_10418 * 2.0)) / _10373[0]) - float2(2.0);
                            _10374[1] = (float2(3.0) + _10418) / _10373[1];
                            _10374[2] = (_10418 / _10373[2]) + float2(2.0);
                        }
                        int _44969 = _10425 ? 2 : 3;
                        int _41170;
                        float _41173;
                        _41173 = 0.0;
                        _41170 = 0;
                        float _41179;
                        for (; _41170 < _44969; _41173 = _41179, _41170++)
                        {
                            _41179 = _41173;
                            for (int _41176 = 0; _41176 < _44969; )
                            {
                                float2 _10517 = fast::clamp(_487._m22.xy * (_10421 + float2(_10374[_41176].x, _10374[_41170].y)), _10224.xy, _10224.zw);
                                _41179 += ((_10373[_41176].x * _10373[_41170].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10517, _10175).xy, _10175));
                                _41176++;
                                continue;
                            }
                        }
                        _41180 = _41173 * (_10425 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _41184 = _41180;
                    break;
                } while(false);
                _41186 = _41184;
                break;
            } while(false);
            float3 _41238;
            float _41241;
            if (_9937 > _487._m17[_41166])
            {
                float _10011 = (_9937 - _487._m17[_41166]) / (_487._m16[_41166] - _487._m17[_41166]);
                int _10013 = _41166 + 1;
                float3 _41239;
                float _41242;
                if (_10013 < _9929)
                {
                    float _41197;
                    do
                    {
                        if (_10073)
                        {
                            _41197 = _487._m22.z;
                            break;
                        }
                        _41197 = fast::max(_487._m25.w * (length(float3(_487._m14[_10013][0].x, _487._m14[_10013][1].x, _487._m14[_10013][2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                        break;
                    } while(false);
                    float _41216;
                    do
                    {
                        float4 _10616 = _487._m14[_10013] * float4(in.m_4749 + (_7636 * (_487._m18[_10013] * (1.0 + (_41197 * _9975)))), 1.0);
                        float _10619 = _10616.x;
                        bool _10620 = _10619 < 0.0;
                        bool _10627;
                        if (!_10620)
                        {
                            _10627 = _10619 > 1.0;
                        }
                        else
                        {
                            _10627 = _10620;
                        }
                        bool _10634;
                        if (!_10627)
                        {
                            _10634 = _10616.y < 0.0;
                        }
                        else
                        {
                            _10634 = _10627;
                        }
                        bool _10641;
                        if (!_10634)
                        {
                            _10641 = _10616.y > 1.0;
                        }
                        else
                        {
                            _10641 = _10634;
                        }
                        if (_10641)
                        {
                            _41216 = 1.0;
                            break;
                        }
                        float2 _10654 = float2(float(_10013 & 1), float(_10013 >> 1)) * _487._m23.xy;
                        float _10661 = fast::min(_10616.z, 1.0) - _487._m19[_10013];
                        float2 _10684 = _10654 + (_10616.xy * _487._m23.xy);
                        float2 _10697 = _487._m22.xy * 0.5;
                        float4 _10710 = float4(_10654 + _10697, (_10654 + _487._m23.xy) - _10697);
                        float _41214;
                        do
                        {
                            int _10727 = int(_10072);
                            if (_10727 > 0)
                            {
                                float2 _10761 = _487._m22.xy * _41197;
                                float _10763 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10771 = 1.0 / float(_10727);
                                float _41212;
                                float _41213;
                                float2 _41215;
                                _41215 = float2(cos(_10763), sin(_10763));
                                _41213 = 0.0;
                                _41212 = 0.0;
                                for (int _41211 = 0; _41211 < _10727; )
                                {
                                    float _10782 = (float(_41211) + 0.5) * _10771;
                                    float _10789 = 1.0 - (0.5 * _10782);
                                    float2 _10799 = fast::clamp(_10684 + ((_41215 * sqrt(_10782)) * _10761), _10710.xy, _10710.zw);
                                    _41215 = float2((_41215.x * (-0.7373688220977783203125)) - (_41215.y * 0.675490319728851318359375), (_41215.x * 0.675490319728851318359375) + (_41215.y * (-0.7373688220977783203125)));
                                    _41213 += _10789;
                                    _41212 += (_10789 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_10799, _10661).xy, _10661));
                                    _41211++;
                                    continue;
                                }
                                _41214 = _41212 / _41213;
                                break;
                            }
                            float _41210;
                            do
                            {
                                int _10875 = int(_487._m22.z);
                                if (_10875 <= 0)
                                {
                                    _41210 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_10684, _10710.xy, _10710.zw), _10661).xy, _10661);
                                    break;
                                }
                                float2 _10898 = (_10684 / _487._m22.xy) + float2(0.5);
                                float2 _10899 = floor(_10898);
                                float2 _10904 = _10898 - _10899;
                                float2 _10907 = _10899 - float2(0.5);
                                bool _10911 = _10875 == 1;
                                spvUnsafeArray<float2, 3> _10859;
                                spvUnsafeArray<float2, 3> _10860;
                                if (_10911)
                                {
                                    float2 _10914 = _10904 * 2.0;
                                    _10859[0] = float2(3.0) - _10914;
                                    _10859[1] = float2(1.0) + _10914;
                                    _10860[0] = ((float2(2.0) - _10904) / _10859[0]) - float2(1.0);
                                    _10860[1] = (_10904 / _10859[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10941 = _10904 * 3.0;
                                    _10859[0] = float2(4.0) - _10941;
                                    _10859[1] = float2(7.0);
                                    _10859[2] = float2(1.0) + _10941;
                                    _10860[0] = ((float2(3.0) - (_10904 * 2.0)) / _10859[0]) - float2(2.0);
                                    _10860[1] = (float2(3.0) + _10904) / _10859[1];
                                    _10860[2] = (_10904 / _10859[2]) + float2(2.0);
                                }
                                int _44971 = _10911 ? 2 : 3;
                                int _41200;
                                float _41203;
                                _41203 = 0.0;
                                _41200 = 0;
                                float _41209;
                                for (; _41200 < _44971; _41203 = _41209, _41200++)
                                {
                                    _41209 = _41203;
                                    for (int _41206 = 0; _41206 < _44971; )
                                    {
                                        float2 _11003 = fast::clamp(_487._m22.xy * (_10907 + float2(_10860[_41206].x, _10860[_41200].y)), _10710.xy, _10710.zw);
                                        _41209 += ((_10859[_41206].x * _10859[_41200].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(_11003, _10661).xy, _10661));
                                        _41206++;
                                        continue;
                                    }
                                }
                                _41210 = _41203 * (_10911 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _41214 = _41210;
                            break;
                        } while(false);
                        _41216 = _41214;
                        break;
                    } while(false);
                    _41242 = mix(_41186, _41216, _10011);
                    _41239 = mix(_1161[_41166], _1161[_10013], float3(_10011));
                }
                else
                {
                    _41242 = mix(_41186, 1.0, _10011);
                    _41239 = _1161[_41166];
                }
                _41241 = _41242;
                _41238 = _41239;
            }
            else
            {
                _41241 = _41186;
                _41238 = _1161[_41166];
            }
            _41244 = select(float3(1.0), _41238, bool3(_487._m22.w > 0.5));
            _41243 = _41241;
            break;
        } while(false);
        float _42118;
        if (_41243 > 0.0)
        {
            float _41324;
            do
            {
                float _11064 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_41275, _7618));
                if ((_487._m21.y < 0.5) || (_11064 <= 0.0))
                {
                    _41324 = 1.0;
                    break;
                }
                int _11075 = int(_487._m24.w);
                int2 _11078 = int2(gl_FragCoord.xy);
                float2 _11085 = float2(_11078) / float2(float(1 << _11075));
                int2 _11089 = _11078 >> int2(_11075);
                int _11092 = int(_487._m21.y);
                float _11103 = (0.004999999888241291046142578125 * _9937) + 0.001000000047497451305389404296875;
                float _11105 = 0.100000001490116119384765625 * _9937;
                float _41302;
                float _41303;
                float _41304;
                _41304 = 0.0;
                _41303 = 255.0;
                _41302 = 0.0;
                float _41310;
                float _41315;
                float _41319;
                float _44544;
                int _41301 = -1;
                float _41311 = _11105;
                for (; _41301 <= 1; _41304 = _41315, _41303 = _44544, _41302 = _41319, _41301++, _41311 = _41310)
                {
                    _41319 = _41302;
                    _41315 = _41304;
                    _41310 = _41311;
                    _44544 = _41303;
                    float _44545;
                    float _44553;
                    float _44555;
                    float _44556;
                    for (int _41306 = -1; _41306 <= 1; _41319 = _44556, _41315 = _44555, _41310 = _44553, _41306++, _44544 = _44545)
                    {
                        int2 _11120 = _11089 + int2(_41306, _41301);
                        int _11122 = _11120.x;
                        bool _11123 = _11122 < 0;
                        bool _11130;
                        if (!_11123)
                        {
                            _11130 = _11120.y < 0;
                        }
                        else
                        {
                            _11130 = _11123;
                        }
                        bool _11138;
                        if (!_11130)
                        {
                            _11138 = _11122 >= _11092;
                        }
                        else
                        {
                            _11138 = _11130;
                        }
                        if (_11138)
                        {
                            _44556 = _41319;
                            _44555 = _41315;
                            _44553 = _41310;
                            _44545 = _44544;
                            continue;
                        }
                        float2 _11147 = fast::max(float2(1.5) - abs(_11085 - float2(_11120)), float2(0.0));
                        float _11152 = _11147.x * _11147.y;
                        int _11159 = (_11120.y * _11092) + _11122;
                        float _11167 = abs(as_type<float>(_1682._m0[_11159] & 4294967040u) - _9937);
                        bool _11170 = _11167 < _41310;
                        float _44548;
                        if (_11170)
                        {
                            _44548 = float(_1682._m0[_11159] & 255u);
                        }
                        else
                        {
                            _44548 = _44544;
                        }
                        float _44974 = _11170 ? _11167 : _41310;
                        if ((_11152 <= 0.0) || (_11167 > _11103))
                        {
                            _44556 = _41319;
                            _44555 = _41315;
                            _44553 = _44974;
                            _44545 = _44548;
                            continue;
                        }
                        _44556 = _41319 + _11152;
                        _44555 = _41315 + (_11152 * float(_1682._m0[_11159] & 255u));
                        _44553 = _44974;
                        _44545 = _44548;
                    }
                }
                float _41305;
                if (_41302 > 0.0)
                {
                    _41305 = _41304 / (255.0 * _41302);
                }
                else
                {
                    _41305 = _41303 * 0.0039215688593685626983642578125;
                }
                _41324 = mix(1.0, _41305, _11064);
                break;
            } while(false);
            _42118 = _41243 * _41324;
        }
        else
        {
            _42118 = _41243;
        }
        _42117 = _42118;
        _42074 = _41345 * _41244;
    }
    else
    {
        _42117 = 1.0;
        _42074 = _41345;
    }
    float3 _7680 = _487._m5.xyz * _487._m4.w;
    float _41764;
    if (_4063._m6.w > 0.5)
    {
        _41764 = 1.0;
    }
    else
    {
        float4 _41763;
        if (_7295)
        {
            float4 _41657;
            if (_41008.x > 0.0)
            {
                _41657 = _7401.sample(_3720, _41027, gradient2d(_41046.xy, _41046.zw)) * _41008.x;
            }
            else
            {
                _41657 = float4(0.0);
            }
            float4 _41761;
            if (_41008.y > 0.0)
            {
                _41761 = _41657 + (_7401.sample(_3720, _41071, gradient2d(_41091.xy, _41091.zw)) * _41008.y);
            }
            else
            {
                _41761 = _41657;
            }
            float4 _41762;
            if (_41008.z > 0.0)
            {
                _41762 = _41761 + (_7401.sample(_3720, _41118, gradient2d(_41140.xy, _41140.zw)) * _41008.z);
            }
            else
            {
                _41762 = _41761;
            }
            _41763 = _41762;
        }
        else
        {
            _41763 = _7401.sample(_3720, _7291);
        }
        _41764 = 1.0 + (_4063._m4.w * (_41763.x - 1.0));
    }
    float _41871;
    if (_7395)
    {
        float4 _41803;
        if (_7295)
        {
            float4 _41789;
            if (_41008.x > 0.0)
            {
                _41789 = _7717.sample(_3720, _41027, gradient2d(_41046.xy, _41046.zw)) * _41008.x;
            }
            else
            {
                _41789 = float4(0.0);
            }
            float4 _41801;
            if (_41008.y > 0.0)
            {
                _41801 = _41789 + (_7717.sample(_3720, _41071, gradient2d(_41091.xy, _41091.zw)) * _41008.y);
            }
            else
            {
                _41801 = _41789;
            }
            float4 _41802;
            if (_41008.z > 0.0)
            {
                _41802 = _41801 + (_7717.sample(_3720, _41118, gradient2d(_41140.xy, _41140.zw)) * _41008.z);
            }
            else
            {
                _41802 = _41801;
            }
            _41803 = _41802;
        }
        else
        {
            _41803 = _7717.sample(_3720, _7291);
        }
        _41871 = (1.0 + (_4063._m4.w * (_41803.x - 1.0))) * _41817.w;
    }
    else
    {
        _41871 = _41764;
    }
    float _7736 = abs(in.m_4137.w);
    float _42132;
    if (_7736 > 0.0)
    {
        _42132 = _41871 * fast::min(_7736, 1.0);
    }
    else
    {
        _42132 = _41871;
    }
    float3 _43404;
    float3 _44050;
    if (!_7590)
    {
        float _7753 = dot(_41275, _7618);
        float3 _43234;
        if (_487._m29.x > 0.5)
        {
            float _11399 = (_487._m29.z * _41275.x) - (_487._m29.w * _41275.z);
            float _11412 = (_487._m29.w * _41275.x) + (_487._m29.z * _41275.z);
            float _11430 = 1.09254801273345947265625 * _11399;
            spvUnsafeArray<float, 9> _38520 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41275.y, 0.48860299587249755859375 * _11412, 0.48860299587249755859375 * _11399, _11430 * _41275.y, (1.09254801273345947265625 * _41275.y) * _11412, 0.3153919875621795654296875 * (((3.0 * _11412) * _11412) - 1.0), _11430 * _11412, 0.546274006366729736328125 * ((_11399 * _11399) - (_41275.y * _41275.y)) });
            spvUnsafeArray<float, 9> _11344 = _38520;
            float3 _43233;
            _43233 = float3(0.0);
            for (int _43232 = 0; _43232 < 9; )
            {
                _43233 += (_3718.read(uint2((int2(496, 256) + int2(_43232, 0))), 0).xyz * _11344[_43232]);
                _43232++;
                continue;
            }
            _43234 = fast::max(_43233, float3(0.0)) * _487._m29.y;
        }
        else
        {
            _43234 = mix(_487._m9.xyz, _487._m8.xyz, float3((_41275.y * 0.5) + 0.5)) * _487._m8.w;
        }
        float3 _7803 = (_42074 * ((_43234 * _42132) + ((_7680 * fast::max(_7753, 0.0)) * _42117))) + ((_7680 * ((powr(fast::max(dot(_41275, _7630), 0.0), _4063._m1.w) * _4063._m1.z) * step(0.0, _7753))) * _42117);
        float3 _43363;
        float3 _43393;
        if (_487._m34.y > 0.5)
        {
            int _11607 = int(_487._m34.y);
            int _11610 = int(_487._m34.x);
            float3 _43244;
            _43244 = _43234;
            float3 _44704;
            for (int _43243 = 0; _43243 < _11607; _43244 = _44704, _43243++)
            {
                int _11622 = 8 * (_11610 + _43243);
                float4 _11831 = as_type<float4>(_2472._m0[_11622 + 3]);
                float4 _11875 = as_type<float4>(_2472._m0[_11622]);
                float4 _11881 = as_type<float4>(_2472._m0[_11622 + 1]);
                float4 _11887 = as_type<float4>(_2472._m0[_11622 + 2]);
                float3 _11849 = _11875.xyz;
                float _11853 = _11875.w;
                float3 _11856 = _11881.xyz;
                float _11860 = _11881.w;
                float3 _11863 = _11887.xyz;
                float _11867 = _11887.w;
                float3 _11869 = float3(dot(_11849, in.m_4749) + _11853, dot(_11856, in.m_4749) + _11860, dot(_11863, in.m_4749) + _11867);
                float3 _11631 = _11831.xyz;
                float _11633 = _11831.w;
                float _44537;
                do
                {
                    float3 _11899 = _11631 - abs(_11869);
                    float _11907 = fast::min(_11899.x, fast::min(_11899.y, _11899.z));
                    if (_11907 <= 0.0)
                    {
                        _44537 = 0.0;
                        break;
                    }
                    if (_11633 <= 0.0)
                    {
                        _44537 = 1.0;
                        break;
                    }
                    float _11919 = fast::min(_11907 / _11633, 1.0);
                    _44537 = (_11919 * _11919) * (3.0 - (2.0 * _11919));
                    break;
                } while(false);
                if (_44537 <= 0.0)
                {
                    _44704 = _43244;
                    continue;
                }
                float3 _11642 = as_type<float4>(_2472._m0[_11622 + 4]).xyz;
                float4 _11940 = as_type<float4>(_2472._m0[_11622 + 5]);
                int _11946 = int(((device uint*)&_2472._m0[_11622 + 6])[0u]);
                float _11956 = dot(_11849, _41275);
                float _11962 = dot(_11856, _41275);
                float _11968 = dot(_11863, _41275);
                float3 _11969 = float3(_11956, _11962, _11968);
                float3 _11662 = (in.m_4749 + (_41275 * _11940.x)) + (_7625 * _11940.y);
                float3 _11681 = fast::clamp((((float3(dot(_11849, _11662) + _11853, dot(_11856, _11662) + _11860, dot(_11863, _11662) + _11867) + _11631) / fast::max(_11631 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11642) - float3(0.5), float3(0.0), _11642 - float3(1.0));
                int3 _11683 = int3(_11642);
                int3 _11690 = min(int3(_11681), max((_11683 - int3(2)), int3(0)));
                float3 _11694 = _11681 - float3(_11690);
                float _12049 = 0.48860299587249755859375 * _11962;
                float _12052 = 0.48860299587249755859375 * _11968;
                float _12055 = 0.48860299587249755859375 * _11956;
                float _12060 = 1.09254801273345947265625 * _11956;
                float _12063 = _12060 * _11962;
                float _12069 = (1.09254801273345947265625 * _11962) * _11968;
                float _12077 = 0.3153919875621795654296875 * (((3.0 * _11968) * _11968) - 1.0);
                float _12083 = _12060 * _11968;
                float _12097 = 0.546274006366729736328125 * ((_11956 * _11956) - (_11962 * _11962));
                int3 _12116 = _11683 - int3(1);
                int3 _12117 = min(_11690, _12116);
                int _12122 = _11683.x;
                int _12126 = _11683.y;
                int _12134 = _11946 + ((_12117.x + (_12122 * (_12117.y + (_12126 * _12117.z)))) * 4);
                float3 _12137 = float3(1.0) - _11694;
                float3 _12155 = (((((float3(_12117) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _12165 = dot(_12155 * rsqrt(fast::max(dot(_12155, _12155), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                float _12168 = _12137.x;
                float _12170 = _12137.y;
                float _12171 = _12168 * _12170;
                float _12173 = _12137.z;
                int _12197 = _12134 + 3;
                float _12183 = ((_12171 * _12173) * ((0.25 * (_12165 * _12165)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12197])[1u])).y > 0.5);
                int _12227 = _12134 + 1;
                int _12231 = _12134 + 2;
                float2 _12243 = float2(as_type<half2>(_2472._m0[_12134].y));
                float2 _12252 = float2(as_type<half2>(_2472._m0[_12227].x));
                float2 _12261 = float2(as_type<half2>(_2472._m0[_12227].w));
                float2 _12270 = float2(as_type<half2>(_2472._m0[_12231].z));
                float3 _12358 = (((((((float3(float2(as_type<half2>(_2472._m0[_12134].x)), _12243.x) * 0.2820949852466583251953125) + (float3(_12243.y, float2(as_type<half2>(_2472._m0[_12134].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_12134].w)), _12252.x) * _12052)) + (float3(_12252.y, float2(as_type<half2>(_2472._m0[_12227].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_12227].z)), _12261.x) * _12063)) + (float3(_12261.y, float2(as_type<half2>(_2472._m0[_12231].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_12231].y)), _12270.x) * _12077)) + (float3(_12270.y, float2(as_type<half2>(_2472._m0[_12231].w))) * _12083);
                int3 _12386 = min((_11690 + int3(1, 0, 0)), _12116);
                int _12403 = _11946 + ((_12386.x + (_12122 * (_12386.y + (_12126 * _12386.z)))) * 4);
                float3 _12424 = (((((float3(_12386) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _12434 = dot(_12424 * rsqrt(fast::max(dot(_12424, _12424), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                float _12440 = _11694.x * _12170;
                int _12466 = _12403 + 3;
                float _12452 = ((_12440 * _12173) * ((0.25 * (_12434 * _12434)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12466])[1u])).y > 0.5);
                int _12496 = _12403 + 1;
                int _12500 = _12403 + 2;
                float2 _12512 = float2(as_type<half2>(_2472._m0[_12403].y));
                float2 _12521 = float2(as_type<half2>(_2472._m0[_12496].x));
                float2 _12530 = float2(as_type<half2>(_2472._m0[_12496].w));
                float2 _12539 = float2(as_type<half2>(_2472._m0[_12500].z));
                float3 _12627 = (((((((float3(float2(as_type<half2>(_2472._m0[_12403].x)), _12512.x) * 0.2820949852466583251953125) + (float3(_12512.y, float2(as_type<half2>(_2472._m0[_12403].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_12403].w)), _12521.x) * _12052)) + (float3(_12521.y, float2(as_type<half2>(_2472._m0[_12496].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_12496].z)), _12530.x) * _12063)) + (float3(_12530.y, float2(as_type<half2>(_2472._m0[_12500].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_12500].y)), _12539.x) * _12077)) + (float3(_12539.y, float2(as_type<half2>(_2472._m0[_12500].w))) * _12083);
                int3 _12655 = min((_11690 + int3(0, 1, 0)), _12116);
                int _12672 = _11946 + ((_12655.x + (_12122 * (_12655.y + (_12126 * _12655.z)))) * 4);
                float3 _12693 = (((((float3(_12655) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _12703 = dot(_12693 * rsqrt(fast::max(dot(_12693, _12693), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                float _12709 = _12168 * _11694.y;
                int _12735 = _12672 + 3;
                float _12721 = ((_12709 * _12173) * ((0.25 * (_12703 * _12703)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_12735])[1u])).y > 0.5);
                int _12765 = _12672 + 1;
                int _12769 = _12672 + 2;
                float2 _12781 = float2(as_type<half2>(_2472._m0[_12672].y));
                float2 _12790 = float2(as_type<half2>(_2472._m0[_12765].x));
                float2 _12799 = float2(as_type<half2>(_2472._m0[_12765].w));
                float2 _12808 = float2(as_type<half2>(_2472._m0[_12769].z));
                float3 _12896 = (((((((float3(float2(as_type<half2>(_2472._m0[_12672].x)), _12781.x) * 0.2820949852466583251953125) + (float3(_12781.y, float2(as_type<half2>(_2472._m0[_12672].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_12672].w)), _12790.x) * _12052)) + (float3(_12790.y, float2(as_type<half2>(_2472._m0[_12765].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_12765].z)), _12799.x) * _12063)) + (float3(_12799.y, float2(as_type<half2>(_2472._m0[_12769].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_12769].y)), _12808.x) * _12077)) + (float3(_12808.y, float2(as_type<half2>(_2472._m0[_12769].w))) * _12083);
                int3 _12924 = min((_11690 + int3(1, 1, 0)), _12116);
                int _12941 = _11946 + ((_12924.x + (_12122 * (_12924.y + (_12126 * _12924.z)))) * 4);
                float3 _12962 = (((((float3(_12924) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _12972 = dot(_12962 * rsqrt(fast::max(dot(_12962, _12962), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                float _12978 = _11694.x * _11694.y;
                int _13004 = _12941 + 3;
                float _12990 = ((_12978 * _12173) * ((0.25 * (_12972 * _12972)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13004])[1u])).y > 0.5);
                int _13034 = _12941 + 1;
                int _13038 = _12941 + 2;
                float2 _13050 = float2(as_type<half2>(_2472._m0[_12941].y));
                float2 _13059 = float2(as_type<half2>(_2472._m0[_13034].x));
                float2 _13068 = float2(as_type<half2>(_2472._m0[_13034].w));
                float2 _13077 = float2(as_type<half2>(_2472._m0[_13038].z));
                float3 _13165 = (((((((float3(float2(as_type<half2>(_2472._m0[_12941].x)), _13050.x) * 0.2820949852466583251953125) + (float3(_13050.y, float2(as_type<half2>(_2472._m0[_12941].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_12941].w)), _13059.x) * _12052)) + (float3(_13059.y, float2(as_type<half2>(_2472._m0[_13034].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_13034].z)), _13068.x) * _12063)) + (float3(_13068.y, float2(as_type<half2>(_2472._m0[_13038].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_13038].y)), _13077.x) * _12077)) + (float3(_13077.y, float2(as_type<half2>(_2472._m0[_13038].w))) * _12083);
                int3 _13193 = min((_11690 + int3(0, 0, 1)), _12116);
                int _13210 = _11946 + ((_13193.x + (_12122 * (_13193.y + (_12126 * _13193.z)))) * 4);
                float3 _13231 = (((((float3(_13193) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _13241 = dot(_13231 * rsqrt(fast::max(dot(_13231, _13231), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                int _13273 = _13210 + 3;
                float _13259 = ((_12171 * _11694.z) * ((0.25 * (_13241 * _13241)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13273])[1u])).y > 0.5);
                int _13303 = _13210 + 1;
                int _13307 = _13210 + 2;
                float2 _13319 = float2(as_type<half2>(_2472._m0[_13210].y));
                float2 _13328 = float2(as_type<half2>(_2472._m0[_13303].x));
                float2 _13337 = float2(as_type<half2>(_2472._m0[_13303].w));
                float2 _13346 = float2(as_type<half2>(_2472._m0[_13307].z));
                float3 _13434 = (((((((float3(float2(as_type<half2>(_2472._m0[_13210].x)), _13319.x) * 0.2820949852466583251953125) + (float3(_13319.y, float2(as_type<half2>(_2472._m0[_13210].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_13210].w)), _13328.x) * _12052)) + (float3(_13328.y, float2(as_type<half2>(_2472._m0[_13303].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_13303].z)), _13337.x) * _12063)) + (float3(_13337.y, float2(as_type<half2>(_2472._m0[_13307].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_13307].y)), _13346.x) * _12077)) + (float3(_13346.y, float2(as_type<half2>(_2472._m0[_13307].w))) * _12083);
                float4 _11761 = (((float4((_12358 + (float3(float2(as_type<half2>(_2472._m0[_12197].x)), float2(as_type<half2>(_2472._m0[_12197].y)).x) * _12097)) * _12183, _12183) + float4((_12627 + (float3(float2(as_type<half2>(_2472._m0[_12466].x)), float2(as_type<half2>(_2472._m0[_12466].y)).x) * _12097)) * _12452, _12452)) + float4((_12896 + (float3(float2(as_type<half2>(_2472._m0[_12735].x)), float2(as_type<half2>(_2472._m0[_12735].y)).x) * _12097)) * _12721, _12721)) + float4((_13165 + (float3(float2(as_type<half2>(_2472._m0[_13004].x)), float2(as_type<half2>(_2472._m0[_13004].y)).x) * _12097)) * _12990, _12990)) + float4((_13434 + (float3(float2(as_type<half2>(_2472._m0[_13273].x)), float2(as_type<half2>(_2472._m0[_13273].y)).x) * _12097)) * _13259, _13259);
                int3 _13462 = min((_11690 + int3(1, 0, 1)), _12116);
                int _13479 = _11946 + ((_13462.x + (_12122 * (_13462.y + (_12126 * _13462.z)))) * 4);
                float3 _13500 = (((((float3(_13462) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _13510 = dot(_13500 * rsqrt(fast::max(dot(_13500, _13500), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                int _13542 = _13479 + 3;
                float _13528 = ((_12440 * _11694.z) * ((0.25 * (_13510 * _13510)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13542])[1u])).y > 0.5);
                int _13572 = _13479 + 1;
                int _13576 = _13479 + 2;
                float2 _13588 = float2(as_type<half2>(_2472._m0[_13479].y));
                float2 _13597 = float2(as_type<half2>(_2472._m0[_13572].x));
                float2 _13606 = float2(as_type<half2>(_2472._m0[_13572].w));
                float2 _13615 = float2(as_type<half2>(_2472._m0[_13576].z));
                float3 _13703 = (((((((float3(float2(as_type<half2>(_2472._m0[_13479].x)), _13588.x) * 0.2820949852466583251953125) + (float3(_13588.y, float2(as_type<half2>(_2472._m0[_13479].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_13479].w)), _13597.x) * _12052)) + (float3(_13597.y, float2(as_type<half2>(_2472._m0[_13572].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_13572].z)), _13606.x) * _12063)) + (float3(_13606.y, float2(as_type<half2>(_2472._m0[_13576].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_13576].y)), _13615.x) * _12077)) + (float3(_13615.y, float2(as_type<half2>(_2472._m0[_13576].w))) * _12083);
                int3 _13731 = min((_11690 + int3(0, 1, 1)), _12116);
                int _13748 = _11946 + ((_13731.x + (_12122 * (_13731.y + (_12126 * _13731.z)))) * 4);
                float3 _13769 = (((((float3(_13731) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _13779 = dot(_13769 * rsqrt(fast::max(dot(_13769, _13769), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                int _13811 = _13748 + 3;
                float _13797 = ((_12709 * _11694.z) * ((0.25 * (_13779 * _13779)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_13811])[1u])).y > 0.5);
                int _13841 = _13748 + 1;
                int _13845 = _13748 + 2;
                float2 _13857 = float2(as_type<half2>(_2472._m0[_13748].y));
                float2 _13866 = float2(as_type<half2>(_2472._m0[_13841].x));
                float2 _13875 = float2(as_type<half2>(_2472._m0[_13841].w));
                float2 _13884 = float2(as_type<half2>(_2472._m0[_13845].z));
                float3 _13972 = (((((((float3(float2(as_type<half2>(_2472._m0[_13748].x)), _13857.x) * 0.2820949852466583251953125) + (float3(_13857.y, float2(as_type<half2>(_2472._m0[_13748].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_13748].w)), _13866.x) * _12052)) + (float3(_13866.y, float2(as_type<half2>(_2472._m0[_13841].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_13841].z)), _13875.x) * _12063)) + (float3(_13875.y, float2(as_type<half2>(_2472._m0[_13845].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_13845].y)), _13884.x) * _12077)) + (float3(_13884.y, float2(as_type<half2>(_2472._m0[_13845].w))) * _12083);
                int3 _14000 = min((_11690 + int3(1)), _12116);
                int _14017 = _11946 + ((_14000.x + (_12122 * (_14000.y + (_12126 * _14000.z)))) * 4);
                float3 _14038 = (((((float3(_14000) + float3(0.5)) / _11642) * _11631) * 2.0) - _11631) - _11869;
                float _14048 = dot(_14038 * rsqrt(fast::max(dot(_14038, _14038), 1.0000000133514319600180897396058e-10)), _11969) + 1.0;
                int _14080 = _14017 + 3;
                float _14066 = ((_12978 * _11694.z) * ((0.25 * (_14048 * _14048)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_14080])[1u])).y > 0.5);
                int _14110 = _14017 + 1;
                int _14114 = _14017 + 2;
                float2 _14126 = float2(as_type<half2>(_2472._m0[_14017].y));
                float2 _14135 = float2(as_type<half2>(_2472._m0[_14110].x));
                float2 _14144 = float2(as_type<half2>(_2472._m0[_14110].w));
                float2 _14153 = float2(as_type<half2>(_2472._m0[_14114].z));
                float3 _14241 = (((((((float3(float2(as_type<half2>(_2472._m0[_14017].x)), _14126.x) * 0.2820949852466583251953125) + (float3(_14126.y, float2(as_type<half2>(_2472._m0[_14017].z))) * _12049)) + (float3(float2(as_type<half2>(_2472._m0[_14017].w)), _14135.x) * _12052)) + (float3(_14135.y, float2(as_type<half2>(_2472._m0[_14110].y))) * _12055)) + (float3(float2(as_type<half2>(_2472._m0[_14110].z)), _14144.x) * _12063)) + (float3(_14144.y, float2(as_type<half2>(_2472._m0[_14114].x))) * _12069)) + (float3(float2(as_type<half2>(_2472._m0[_14114].y)), _14153.x) * _12077)) + (float3(_14153.y, float2(as_type<half2>(_2472._m0[_14114].w))) * _12083);
                float4 _11800 = ((_11761 + float4((_13703 + (float3(float2(as_type<half2>(_2472._m0[_13542].x)), float2(as_type<half2>(_2472._m0[_13542].y)).x) * _12097)) * _13528, _13528)) + float4((_13972 + (float3(float2(as_type<half2>(_2472._m0[_13811].x)), float2(as_type<half2>(_2472._m0[_13811].y)).x) * _12097)) * _13797, _13797)) + float4((_14241 + (float3(float2(as_type<half2>(_2472._m0[_14080].x)), float2(as_type<half2>(_2472._m0[_14080].y)).x) * _12097)) * _14066, _14066);
                float _11804 = _11800.w;
                float3 _44705;
                if (_11804 > 9.9999997473787516355514526367188e-06)
                {
                    _44705 = mix(_43244, (fast::max(_11800.xyz, float3(0.0)) / float3(_11804)) * _11940.z, float3(_44537));
                }
                else
                {
                    _44705 = _43244;
                }
                _44704 = _44705;
            }
            _43393 = _7803 + ((_42074 * (_43244 - _43234)) * _42132);
            _43363 = _43244;
        }
        else
        {
            _43393 = _7803;
            _43363 = _43234;
        }
        bool _43290;
        float _43313;
        float3 _43322;
        float _43341;
        do
        {
            if (_487._m35.x < 0.5)
            {
                _43341 = 1.0;
                _43322 = float3(0.0);
                _43313 = 1.0;
                _43290 = false;
                break;
            }
            int _14302 = int(_487._m35.x);
            int _14305 = int(_487._m35.y);
            int _14308 = _14302 * _14305;
            int _14565 = int(_487._m35.w + 0.5);
            float _14318 = float(1 << int(_487._m35.z));
            float2 _14320 = float2(int2(gl_FragCoord.xy)) / float2(_14318);
            int2 _14323 = int2(floor(_14320));
            float2 _14327 = _14320 - float2(_14323);
            float _14333 = length(_7624);
            float _14338 = fwidth(_14333);
            float _14346 = ((0.00999999977648258209228515625 * _14333) + 0.00999999977648258209228515625) + ((1.5 * _14338) * _14318);
            float _43249;
            float _43250;
            float3 _43253;
            float _43256;
            _43256 = 0.0;
            _43253 = float3(0.0);
            _43250 = 0.0;
            _43249 = 0.0;
            float _44715;
            float _44720;
            float3 _44729;
            float _44732;
            for (int _43248 = 0; _43248 < 4; _43256 = _44732, _43253 = _44729, _43250 = _44720, _43249 = _44715, _43248++)
            {
                int2 _14356 = int2(_43248 & 1, _43248 >> 1);
                int2 _14365 = min((_14323 + _14356), int2(_14302 - 1, _14305 - 1));
                int _14372 = (_14365.y * _14302) + _14365.x;
                if (abs(as_type<float>(_1944._m0[_14372] & 4294967040u) - _14333) > _14346)
                {
                    _44732 = _43256;
                    _44729 = _43253;
                    _44720 = _43250;
                    _44715 = _43249;
                    continue;
                }
                float2 _14391 = mix(float2(1.0) - _14327, _14327, float2(_14356));
                float _14397 = fast::max(_14391.x * _14391.y, 0.00999999977648258209228515625);
                float3 _44731;
                float _44734;
                if ((_14565 & 2) != 0)
                {
                    int _14432 = (2 * _14308) + _14372;
                    _44734 = _43256 + (_14397 * as_type<float>(_1944._m0[(3 * _14308) + _14372]));
                    _44731 = _43253 + ((float3(float(_1944._m0[_14432] & 511u), float((_1944._m0[_14432] >> uint(9)) & 511u), float((_1944._m0[_14432] >> uint(18)) & 511u)) * exp2(float(int(_1944._m0[_14432] >> uint(27)) - 24))) * _14397);
                }
                else
                {
                    _44734 = _43256;
                    _44731 = _43253;
                }
                _44732 = _44734;
                _44729 = _44731;
                _44720 = _43250 + (_14397 * float(_1944._m0[_14372] & 255u));
                _44715 = _43249 + _14397;
            }
            if (_43249 < 9.9999997473787516355514526367188e-05)
            {
                _43341 = 1.0;
                _43322 = float3(0.0);
                _43313 = 1.0;
                _43290 = false;
                break;
            }
            _43341 = _43250 / (255.0 * _43249);
            _43322 = _43253 / float3(_43249);
            _43313 = _43256 / _43249;
            _43290 = true;
            break;
        } while(false);
        float3 _43406;
        if (_43290)
        {
            float3 _43374;
            do
            {
                int _14730 = int(_487._m35.w + 0.5);
                float3 _43373;
                if ((_14730 & 1) != 0)
                {
                    _43373 = fast::max(float3(_43341), ((((((_42074 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _43341) + ((_42074 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _43341) + ((_42074 * 2.755199909210205078125) + float3(0.69029998779296875))) * _43341);
                }
                else
                {
                    _43373 = float3(1.0);
                }
                float3 _14704 = _43363 * _43373;
                if ((_14730 & 2) == 0)
                {
                    _43374 = _14704;
                    break;
                }
                _43374 = mix(_14704, _43322 + (_14704 * _43313), float3(_487._m36.y));
                break;
            } while(false);
            _43406 = _43393 + ((_42074 * (_43374 - _43363)) * _42132);
        }
        else
        {
            _43406 = _43393;
        }
        float3 _43405;
        if (_487._m13.w > 0.5)
        {
            float2 _14789 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
            uint _14817 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _14789.y) * _487._m13.x) + _14789.x);
            uint _14819 = _14817 >> uint(2);
            uint _14821 = _14817 & 3u;
            uint _14825 = _4876._m0[_14819][_14821] & 65535u;
            uint _14827 = _4876._m0[_14819][_14821] >> uint(16);
            float3 _43407;
            _43407 = _43406;
            float3 _7931;
            spvUnsafeArray<float2, 3> _15391;
            spvUnsafeArray<float2, 3> _15392;
            spvUnsafeArray<float2, 3> _15754;
            spvUnsafeArray<float2, 3> _15755;
            for (uint _43403 = _14825; _43403 < (_14825 + _14827); _43407 = _7931, _43403++)
            {
                uint _14833 = _43403 / 3u;
                uint _14846 = (_4897._m0[_14833 >> uint(2)][_14833 & 3u] >> ((_43403 - (_14833 * 3u)) * 10u)) & 1023u;
                float3 _14863 = _4742._m0[_14846].xyz - in.m_4749;
                float _14866 = dot(_14863, _14863);
                float _14870 = _14866 * _4742._m0[_14846].w;
                float _14875 = fast::clamp(1.0 - (_14870 * _14870), 0.0, 1.0);
                float3 _14880 = _14863 * rsqrt(fast::max(_14866, 9.9999999392252902907785028219223e-09));
                float _14898 = fast::clamp((dot(-_14880, _4784._m0[_14846].xyz) * _4776._m0[_14846].w) + _4784._m0[_14846].w, 0.0, 1.0);
                float3 _14911 = _4776._m0[_14846].xyz * ((((_14875 * _14875) * _14898) * _14898) / fast::max(_14866, 9.9999997473787516355514526367188e-05));
                float3 _44494;
                if (_7641)
                {
                    float _44431;
                    do
                    {
                        uint _14949 = uint(_487._m21.z);
                        if (_14846 < _14949)
                        {
                            float _14971 = _487._m26[_14846].z * fast::max((_487._m15[_14846] * float4(in.m_4749, 1.0)).w, 0.0);
                            float4 _14995 = _487._m15[_14846] * float4((in.m_4749 + (_7636 * (_14971 * _487._m25.x))) + (_14880 * (_14971 * _487._m25.y)), 1.0);
                            float _14997 = _14995.w;
                            if (_14997 <= 0.0)
                            {
                                _44431 = 1.0;
                                break;
                            }
                            float3 _15006 = _14995.xyz / float3(_14997);
                            float _15008 = _15006.x;
                            bool _15009 = _15008 < 0.0;
                            bool _15016;
                            if (!_15009)
                            {
                                _15016 = _15008 > 1.0;
                            }
                            else
                            {
                                _15016 = _15009;
                            }
                            bool _15023;
                            if (!_15016)
                            {
                                _15023 = _15006.y < 0.0;
                            }
                            else
                            {
                                _15023 = _15016;
                            }
                            bool _15030;
                            if (!_15023)
                            {
                                _15030 = _15006.y > 1.0;
                            }
                            else
                            {
                                _15030 = _15023;
                            }
                            bool _15037;
                            if (!_15030)
                            {
                                _15037 = _15006.z > 1.0;
                            }
                            else
                            {
                                _15037 = _15030;
                            }
                            if (_15037)
                            {
                                _44431 = 1.0;
                                break;
                            }
                            float _15043 = _15006.z;
                            float2 _15216 = _487._m26[_14846].xy + (_15006.xy * _487._m23.zw);
                            float2 _15229 = _487._m22.xy * 0.5;
                            float4 _15242 = float4(_487._m26[_14846].xy + _15229, (_487._m26[_14846].xy + _487._m23.zw) - _15229);
                            float _44429;
                            do
                            {
                                int _15259 = int(_487._m25.z);
                                if (_15259 > 0)
                                {
                                    float2 _15293 = _487._m22.xy * _487._m25.w;
                                    float _15295 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _15303 = 1.0 / float(_15259);
                                    float _44427;
                                    float _44428;
                                    float2 _44430;
                                    _44430 = float2(cos(_15295), sin(_15295));
                                    _44428 = 0.0;
                                    _44427 = 0.0;
                                    for (int _44426 = 0; _44426 < _15259; )
                                    {
                                        float _15314 = (float(_44426) + 0.5) * _15303;
                                        float2 _15318 = _44430 * sqrt(_15314);
                                        float _15321 = 1.0 - (0.5 * _15314);
                                        _44430 = float2((_44430.x * (-0.7373688220977783203125)) - (_44430.y * 0.675490319728851318359375), (_44430.x * 0.675490319728851318359375) + (_44430.y * (-0.7373688220977783203125)));
                                        _44428 += _15321;
                                        _44427 += (_15321 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15216 + (_15318 * _15293), _15242.xy, _15242.zw), _15043).xy, _15043));
                                        _44426++;
                                        continue;
                                    }
                                    _44429 = _44427 / _44428;
                                    break;
                                }
                                float _44425;
                                do
                                {
                                    int _15407 = int(_487._m22.z);
                                    if (_15407 <= 0)
                                    {
                                        float2 _15417 = fast::clamp(_15216, _15242.xy, _15242.zw);
                                        _44425 = spvDepthCast(_507).sample_compare(_507Smplr, float3(_15417, _15043).xy, _15043);
                                        break;
                                    }
                                    float2 _15430 = (_15216 / _487._m22.xy) + float2(0.5);
                                    float2 _15431 = floor(_15430);
                                    float2 _15436 = _15430 - _15431;
                                    float2 _15439 = _15431 - float2(0.5);
                                    bool _15443 = _15407 == 1;
                                    if (_15443)
                                    {
                                        float2 _15446 = _15436 * 2.0;
                                        _15391[0] = float2(3.0) - _15446;
                                        _15391[1] = float2(1.0) + _15446;
                                        _15392[0] = ((float2(2.0) - _15436) / _15391[0]) - float2(1.0);
                                        _15392[1] = (_15436 / _15391[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _15473 = _15436 * 3.0;
                                        _15391[0] = float2(4.0) - _15473;
                                        _15391[1] = float2(7.0);
                                        _15391[2] = float2(1.0) + _15473;
                                        _15392[0] = ((float2(3.0) - (_15436 * 2.0)) / _15391[0]) - float2(2.0);
                                        _15392[1] = (float2(3.0) + _15436) / _15391[1];
                                        _15392[2] = (_15436 / _15391[2]) + float2(2.0);
                                    }
                                    int _44976 = _15443 ? 2 : 3;
                                    int _44415;
                                    float _44418;
                                    _44418 = 0.0;
                                    _44415 = 0;
                                    float _44424;
                                    for (; _44415 < _44976; _44418 = _44424, _44415++)
                                    {
                                        _44424 = _44418;
                                        for (int _44421 = 0; _44421 < _44976; )
                                        {
                                            _44424 += ((_15391[_44421].x * _15391[_44415].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_15439 + float2(_15392[_44421].x, _15392[_44415].y)), _15242.xy, _15242.zw), _15043).xy, _15043));
                                            _44421++;
                                            continue;
                                        }
                                    }
                                    _44425 = _44418 * (_15443 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _44429 = _44425;
                                break;
                            } while(false);
                            _44431 = _44429;
                            break;
                        }
                        uint _15055 = _14846 - _14949;
                        if (_15055 >= uint(_487._m21.w))
                        {
                            _44431 = 1.0;
                            break;
                        }
                        float _15076 = _487._m27[_15055].w * length(in.m_4749 - _487._m27[_15055].xyz);
                        float3 _15094 = ((in.m_4749 + (_7636 * (_15076 * _487._m25.x))) + (_14880 * (_15076 * _487._m25.y))) - _487._m27[_15055].xyz;
                        float3 _15096 = abs(_15094);
                        float _15098 = _15096.x;
                        float _15100 = _15096.y;
                        bool _15101 = _15098 >= _15100;
                        bool _15109;
                        if (_15101)
                        {
                            _15109 = _15098 >= _15096.z;
                        }
                        else
                        {
                            _15109 = _15101;
                        }
                        float _44395;
                        int _44397;
                        if (_15109)
                        {
                            _44397 = (_15094.x > 0.0) ? 0 : 1;
                            _44395 = _15098;
                        }
                        else
                        {
                            float _15121 = _15096.z;
                            bool _15122 = _15100 >= _15121;
                            int _44398;
                            if (_15122)
                            {
                                _44398 = (_15094.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _44398 = (_15094.z > 0.0) ? 4 : 5;
                            }
                            _44397 = _44398;
                            _44395 = _15122 ? _15100 : _15121;
                        }
                        if (_44395 <= 0.0)
                        {
                            _44431 = 1.0;
                            break;
                        }
                        float2 _15159 = float2(dot(_15094, _1478[_44397]), dot(_15094, _1487[_44397])) / float2(_44395 * _487._m24.z);
                        float _15166 = _487._m28[_15055].z + (_487._m28[_15055].w / _44395);
                        if (_15166 > 1.0)
                        {
                            _44431 = 1.0;
                            break;
                        }
                        float2 _15184 = _487._m28[_15055].xy + (float2(float(spvSMod(_44397, 3)), float(_44397 / 3)) * _487._m24.xy);
                        float2 _15579 = _15184 + (float2(0.5 + (0.5 * _15159.x), 0.5 - (0.5 * _15159.y)) * _487._m24.xy);
                        float2 _15592 = _487._m22.xy * 0.5;
                        float4 _15605 = float4(_15184 + _15592, (_15184 + _487._m24.xy) - _15592);
                        float _44413;
                        do
                        {
                            int _15622 = int(_487._m25.z);
                            if (_15622 > 0)
                            {
                                float2 _15656 = _487._m22.xy * _487._m25.w;
                                float _15658 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _15666 = 1.0 / float(_15622);
                                float _44411;
                                float _44412;
                                float2 _44414;
                                _44414 = float2(cos(_15658), sin(_15658));
                                _44412 = 0.0;
                                _44411 = 0.0;
                                for (int _44410 = 0; _44410 < _15622; )
                                {
                                    float _15677 = (float(_44410) + 0.5) * _15666;
                                    float2 _15681 = _44414 * sqrt(_15677);
                                    float _15684 = 1.0 - (0.5 * _15677);
                                    _44414 = float2((_44414.x * (-0.7373688220977783203125)) - (_44414.y * 0.675490319728851318359375), (_44414.x * 0.675490319728851318359375) + (_44414.y * (-0.7373688220977783203125)));
                                    _44412 += _15684;
                                    _44411 += (_15684 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15579 + (_15681 * _15656), _15605.xy, _15605.zw), _15166).xy, _15166));
                                    _44410++;
                                    continue;
                                }
                                _44413 = _44411 / _44412;
                                break;
                            }
                            float _44409;
                            do
                            {
                                int _15770 = int(_487._m22.z);
                                if (_15770 <= 0)
                                {
                                    _44409 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_15579, _15605.xy, _15605.zw), _15166).xy, _15166);
                                    break;
                                }
                                float2 _15793 = (_15579 / _487._m22.xy) + float2(0.5);
                                float2 _15794 = floor(_15793);
                                float2 _15799 = _15793 - _15794;
                                float2 _15802 = _15794 - float2(0.5);
                                bool _15806 = _15770 == 1;
                                if (_15806)
                                {
                                    float2 _15809 = _15799 * 2.0;
                                    _15754[0] = float2(3.0) - _15809;
                                    _15754[1] = float2(1.0) + _15809;
                                    _15755[0] = ((float2(2.0) - _15799) / _15754[0]) - float2(1.0);
                                    _15755[1] = (_15799 / _15754[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _15836 = _15799 * 3.0;
                                    _15754[0] = float2(4.0) - _15836;
                                    _15754[1] = float2(7.0);
                                    _15754[2] = float2(1.0) + _15836;
                                    _15755[0] = ((float2(3.0) - (_15799 * 2.0)) / _15754[0]) - float2(2.0);
                                    _15755[1] = (float2(3.0) + _15799) / _15754[1];
                                    _15755[2] = (_15799 / _15754[2]) + float2(2.0);
                                }
                                int _44979 = _15806 ? 2 : 3;
                                int _44399;
                                float _44402;
                                _44402 = 0.0;
                                _44399 = 0;
                                float _44408;
                                for (; _44399 < _44979; _44402 = _44408, _44399++)
                                {
                                    _44408 = _44402;
                                    for (int _44405 = 0; _44405 < _44979; )
                                    {
                                        _44408 += ((_15754[_44405].x * _15754[_44399].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_15802 + float2(_15755[_44405].x, _15755[_44399].y)), _15605.xy, _15605.zw), _15166).xy, _15166));
                                        _44405++;
                                        continue;
                                    }
                                }
                                _44409 = _44402 * (_15806 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _44413 = _44409;
                            break;
                        } while(false);
                        _44431 = _44413;
                        break;
                    } while(false);
                    _44494 = _14911 * _44431;
                }
                else
                {
                    _44494 = _14911;
                }
                float _7902 = dot(_41275, _14880);
                _7931 = _43407 + (((_42074 * fast::max(_7902, 0.0)) * _44494) + (_44494 * ((powr(fast::max(dot(_41275, fast::normalize(_14880 + _7625)), 0.0), _4063._m1.w) * _4063._m1.z) * step(0.0, _7902))));
            }
            _43405 = _43407;
        }
        else
        {
            _43405 = _43406;
        }
        _44050 = float3(0.0);
        _43404 = _43405;
    }
    else
    {
        float4 _41917;
        if (_7295)
        {
            float4 _41901;
            if (_41008.x > 0.0)
            {
                _41901 = _7717.sample(_3720, _41027, gradient2d(_41046.xy, _41046.zw)) * _41008.x;
            }
            else
            {
                _41901 = float4(0.0);
            }
            float4 _41915;
            if (_41008.y > 0.0)
            {
                _41915 = _41901 + (_7717.sample(_3720, _41071, gradient2d(_41091.xy, _41091.zw)) * _41008.y);
            }
            else
            {
                _41915 = _41901;
            }
            float4 _41916;
            if (_41008.z > 0.0)
            {
                _41916 = _41915 + (_7717.sample(_3720, _41118, gradient2d(_41140.xy, _41140.zw)) * _41008.z);
            }
            else
            {
                _41916 = _41915;
            }
            _41917 = _41916;
        }
        else
        {
            _41917 = _7717.sample(_3720, _7291);
        }
        float _7958 = fast::clamp((_4063._m4.x * _41917.z) * in.m_7954.y, 0.0, 1.0);
        float _7968 = fast::clamp((_4063._m4.y * _41917.y) * in.m_7954.x, 0.04500000178813934326171875, 1.0);
        float _42133;
        float _42134;
        if (_41934 > 0.0)
        {
            _42134 = mix(_7958, _42008.y, _41934);
            _42133 = mix(_7968, fast::max(_42008.x, 0.04500000178813934326171875), _41934);
        }
        else
        {
            _42134 = _7958;
            _42133 = _7968;
        }
        float3 _43408;
        float3 _44070;
        if (_4991._m1.z > 0.5)
        {
            float2 _16100 = (in.m_6715 - float2(0.5)) * 2.0;
            float _16102 = length(_16100);
            bool _16108 = _16102 > 1.0;
            float2 _42899;
            if (_16108)
            {
                _42899 = _16100 / float2(_16102);
            }
            else
            {
                _42899 = _16100;
            }
            float3 _16607;
            float3 _42900;
            do
            {
                float _16567 = asin(fast::min(length(_42899), 1.0));
                float _16570 = asin(fast::clamp(_4991._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _16574 = fast::min(_16567 / _16570, 1.0);
                float _16578 = 1.0 - (_16574 * _16574);
                float _16590 = precise::atan2(_42899.y, _42899.x + 9.999999717180685365747194737196e-10);
                float _16592 = sin(_16567);
                float _16594 = cos(_16590);
                float _16599 = sin(_16590);
                float _16602 = cos(_16567);
                float3 _16603 = float3(_16592 * _16594, _16592 * _16599, _16602);
                float _16606 = 1.0 + ((0.07999999821186065673828125 * _16578) * _16578);
                _16607 = _16603 * _16606;
                if (_16567 >= _16570)
                {
                    _42900 = _16603;
                    break;
                }
                _42900 = fast::normalize(_16603 + ((float3(_16602 * _16594, _16602 * _16599, -_16592) * (((0.319999992847442626953125 * _16574) * _16578) / _16570)) / float3(_16606)));
                break;
            } while(false);
            float3 _42901;
            if (_16108)
            {
                _42901 = float3(_42900.xy, -_42900.z);
            }
            else
            {
                _42901 = _42900;
            }
            float3 _42904;
            float3 _42905;
            float3 _42906;
            if (dot(in.m_4137.xyz, in.m_4137.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _16144 = fast::normalize(cross(_7636, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _42906 = _7636;
                _42905 = _16144;
                _42904 = cross(_16144, _7636);
            }
            else
            {
                float3 _16150 = fast::normalize(in.m_4137.xyz);
                float3 _16156 = _7636 - (_16150 * _42901.x);
                float _16158 = length(_16156);
                float2 _16166 = _42901.yz / float2(fast::max(length(_42901.yz), 9.9999999747524270787835121154785e-07));
                float3 _42902;
                if (_16158 > 9.9999999747524270787835121154785e-07)
                {
                    _42902 = _16156 / float3(_16158);
                }
                else
                {
                    _42902 = _7636;
                }
                float3 _16180 = cross(_16150, _42902);
                float _16182 = _16166.x;
                float _16186 = _16166.y;
                _42906 = (_42902 * _16186) + (_16180 * _16182);
                _42905 = (_42902 * _16182) - (_16180 * _16186);
                _42904 = _16150;
            }
            float _16212 = 1.08000004291534423828125 - _4991._m6.z;
            bool _16214 = _16102 < 1.0;
            bool _16221;
            if (_16214)
            {
                _16221 = _16607.z > _16212;
            }
            else
            {
                _16221 = _16214;
            }
            float3 _42911;
            float _42915;
            float _42917;
            if (_16221)
            {
                float3 _16226 = refract(-float3(dot(_7625, _42904), dot(_7625, _42905), dot(_7625, _42906)), _42901, 0.7485029697418212890625);
                float _16229 = _16226.z;
                float2 _42910;
                if (_16229 < (-0.001000000047497451305389404296875))
                {
                    _42910 = _16607.xy + (_16226.xy * ((_16212 - _16607.z) / _16229));
                }
                else
                {
                    _42910 = _16100;
                }
                float _16251 = length(_42910);
                float _16252 = smoothstep(_4991._m4.w - 0.0350000001490116119384765625, _4991._m4.w + 0.014999999664723873138427734375, _16251);
                float _16664 = _16251 / _4991._m4.w;
                float _16670 = precise::atan2(_42910.y, _42910.x + 9.999999717180685365747194737196e-10);
                float2 _16675 = float2(cos(_16670), sin(_16670));
                float3 _16682 = float3(_16675 * 26.0, _16664 * 2.2000000476837158203125);
                float3 _16767 = floor(_16682);
                float3 _16770 = _16682 - _16767;
                float3 _16778 = (_16770 * _16770) * (float3(3.0) - (_16770 * 2.0));
                uint3 _16845 = uint3(int3(_16767));
                uint _16858 = (((_16845.x * 1597334677u) ^ (_16845.y * 3812015801u)) ^ (_16845.z * 2798796415u)) * 1597334677u;
                uint3 _16873 = uint3(int3(_16767 + float3(1.0, 0.0, 0.0)));
                uint _16886 = (((_16873.x * 1597334677u) ^ (_16873.y * 3812015801u)) ^ (_16873.z * 2798796415u)) * 1597334677u;
                float _16787 = _16778.x;
                uint3 _16901 = uint3(int3(_16767 + float3(0.0, 1.0, 0.0)));
                uint _16914 = (((_16901.x * 1597334677u) ^ (_16901.y * 3812015801u)) ^ (_16901.z * 2798796415u)) * 1597334677u;
                uint3 _16929 = uint3(int3(_16767 + float3(1.0, 1.0, 0.0)));
                uint _16942 = (((_16929.x * 1597334677u) ^ (_16929.y * 3812015801u)) ^ (_16929.z * 2798796415u)) * 1597334677u;
                float _16803 = _16778.y;
                uint3 _16957 = uint3(int3(_16767 + float3(0.0, 0.0, 1.0)));
                uint _16970 = (((_16957.x * 1597334677u) ^ (_16957.y * 3812015801u)) ^ (_16957.z * 2798796415u)) * 1597334677u;
                uint3 _16985 = uint3(int3(_16767 + float3(1.0, 0.0, 1.0)));
                uint _16998 = (((_16985.x * 1597334677u) ^ (_16985.y * 3812015801u)) ^ (_16985.z * 2798796415u)) * 1597334677u;
                uint3 _17013 = uint3(int3(_16767 + float3(0.0, 1.0, 1.0)));
                uint _17026 = (((_17013.x * 1597334677u) ^ (_17013.y * 3812015801u)) ^ (_17013.z * 2798796415u)) * 1597334677u;
                uint3 _17041 = uint3(int3(_16767 + float3(1.0)));
                uint _17054 = (((_17041.x * 1597334677u) ^ (_17041.y * 3812015801u)) ^ (_17041.z * 2798796415u)) * 1597334677u;
                float3 _16692 = float3(_16675 * 61.0, (_16664 * 4.0) + 7.0);
                float3 _17080 = floor(_16692);
                float3 _17083 = _16692 - _17080;
                float3 _17091 = (_17083 * _17083) * (float3(3.0) - (_17083 * 2.0));
                uint3 _17158 = uint3(int3(_17080));
                uint _17171 = (((_17158.x * 1597334677u) ^ (_17158.y * 3812015801u)) ^ (_17158.z * 2798796415u)) * 1597334677u;
                uint3 _17186 = uint3(int3(_17080 + float3(1.0, 0.0, 0.0)));
                uint _17199 = (((_17186.x * 1597334677u) ^ (_17186.y * 3812015801u)) ^ (_17186.z * 2798796415u)) * 1597334677u;
                float _17100 = _17091.x;
                uint3 _17214 = uint3(int3(_17080 + float3(0.0, 1.0, 0.0)));
                uint _17227 = (((_17214.x * 1597334677u) ^ (_17214.y * 3812015801u)) ^ (_17214.z * 2798796415u)) * 1597334677u;
                uint3 _17242 = uint3(int3(_17080 + float3(1.0, 1.0, 0.0)));
                uint _17255 = (((_17242.x * 1597334677u) ^ (_17242.y * 3812015801u)) ^ (_17242.z * 2798796415u)) * 1597334677u;
                float _17116 = _17091.y;
                uint3 _17270 = uint3(int3(_17080 + float3(0.0, 0.0, 1.0)));
                uint _17283 = (((_17270.x * 1597334677u) ^ (_17270.y * 3812015801u)) ^ (_17270.z * 2798796415u)) * 1597334677u;
                uint3 _17298 = uint3(int3(_17080 + float3(1.0, 0.0, 1.0)));
                uint _17311 = (((_17298.x * 1597334677u) ^ (_17298.y * 3812015801u)) ^ (_17298.z * 2798796415u)) * 1597334677u;
                uint3 _17326 = uint3(int3(_17080 + float3(0.0, 1.0, 1.0)));
                uint _17339 = (((_17326.x * 1597334677u) ^ (_17326.y * 3812015801u)) ^ (_17326.z * 2798796415u)) * 1597334677u;
                uint3 _17354 = uint3(int3(_17080 + float3(1.0)));
                uint _17367 = (((_17354.x * 1597334677u) ^ (_17354.y * 3812015801u)) ^ (_17354.z * 2798796415u)) * 1597334677u;
                float3 _16703 = float3(_16675 * 9.0, (_16664 * 7.0) + 3.0);
                float3 _17393 = floor(_16703);
                float3 _17396 = _16703 - _17393;
                float3 _17404 = (_17396 * _17396) * (float3(3.0) - (_17396 * 2.0));
                uint3 _17471 = uint3(int3(_17393));
                uint _17484 = (((_17471.x * 1597334677u) ^ (_17471.y * 3812015801u)) ^ (_17471.z * 2798796415u)) * 1597334677u;
                uint3 _17499 = uint3(int3(_17393 + float3(1.0, 0.0, 0.0)));
                uint _17512 = (((_17499.x * 1597334677u) ^ (_17499.y * 3812015801u)) ^ (_17499.z * 2798796415u)) * 1597334677u;
                float _17413 = _17404.x;
                uint3 _17527 = uint3(int3(_17393 + float3(0.0, 1.0, 0.0)));
                uint _17540 = (((_17527.x * 1597334677u) ^ (_17527.y * 3812015801u)) ^ (_17527.z * 2798796415u)) * 1597334677u;
                uint3 _17555 = uint3(int3(_17393 + float3(1.0, 1.0, 0.0)));
                uint _17568 = (((_17555.x * 1597334677u) ^ (_17555.y * 3812015801u)) ^ (_17555.z * 2798796415u)) * 1597334677u;
                float _17429 = _17404.y;
                uint3 _17583 = uint3(int3(_17393 + float3(0.0, 0.0, 1.0)));
                uint _17596 = (((_17583.x * 1597334677u) ^ (_17583.y * 3812015801u)) ^ (_17583.z * 2798796415u)) * 1597334677u;
                uint3 _17611 = uint3(int3(_17393 + float3(1.0, 0.0, 1.0)));
                uint _17624 = (((_17611.x * 1597334677u) ^ (_17611.y * 3812015801u)) ^ (_17611.z * 2798796415u)) * 1597334677u;
                uint3 _17639 = uint3(int3(_17393 + float3(0.0, 1.0, 1.0)));
                uint _17652 = (((_17639.x * 1597334677u) ^ (_17639.y * 3812015801u)) ^ (_17639.z * 2798796415u)) * 1597334677u;
                uint3 _17667 = uint3(int3(_17393 + float3(1.0)));
                uint _17680 = (((_17667.x * 1597334677u) ^ (_17667.y * 3812015801u)) ^ (_17667.z * 2798796415u)) * 1597334677u;
                float _16707 = 1.10000002384185791015625 * ((mix(mix(mix(float((_16858 ^ (_16858 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16886 ^ (_16886 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16787), mix(float((_16914 ^ (_16914 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16942 ^ (_16942 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16787), _16803), mix(mix(float((_16970 ^ (_16970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16998 ^ (_16998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16787), mix(float((_17026 ^ (_17026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17054 ^ (_17054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16787), _16803), _16778.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_17171 ^ (_17171 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17199 ^ (_17199 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17100), mix(float((_17227 ^ (_17227 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17255 ^ (_17255 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17100), _17116), mix(mix(float((_17283 ^ (_17283 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17311 ^ (_17311 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17100), mix(float((_17339 ^ (_17339 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17367 ^ (_17367 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17100), _17116), _17091.z) * 0.3499999940395355224609375));
                float3 _16730 = mix((_4991._m4.xyz * (0.449999988079071044921875 + _16707)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_17484 ^ (_17484 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17512 ^ (_17512 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17413), mix(float((_17540 ^ (_17540 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17568 ^ (_17568 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17413), _17429), mix(mix(float((_17596 ^ (_17596 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17624 ^ (_17624 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17413), mix(float((_17652 ^ (_17652 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17680 ^ (_17680 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17413), _17429), _17404.z))), (_4991._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_16664 - (_4991._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _17710 = _16100 / float2(fast::max(_16102, 9.9999997473787516355514526367188e-05));
                float3 _17718 = float3(_17710 * 6.0, (_16102 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17779 = floor(_17718);
                float3 _17782 = _17718 - _17779;
                float3 _17790 = (_17782 * _17782) * (float3(3.0) - (_17782 * 2.0));
                uint3 _17857 = uint3(int3(_17779));
                uint _17870 = (((_17857.x * 1597334677u) ^ (_17857.y * 3812015801u)) ^ (_17857.z * 2798796415u)) * 1597334677u;
                uint3 _17885 = uint3(int3(_17779 + float3(1.0, 0.0, 0.0)));
                uint _17898 = (((_17885.x * 1597334677u) ^ (_17885.y * 3812015801u)) ^ (_17885.z * 2798796415u)) * 1597334677u;
                float _17799 = _17790.x;
                uint3 _17913 = uint3(int3(_17779 + float3(0.0, 1.0, 0.0)));
                uint _17926 = (((_17913.x * 1597334677u) ^ (_17913.y * 3812015801u)) ^ (_17913.z * 2798796415u)) * 1597334677u;
                uint3 _17941 = uint3(int3(_17779 + float3(1.0, 1.0, 0.0)));
                uint _17954 = (((_17941.x * 1597334677u) ^ (_17941.y * 3812015801u)) ^ (_17941.z * 2798796415u)) * 1597334677u;
                float _17815 = _17790.y;
                uint3 _17969 = uint3(int3(_17779 + float3(0.0, 0.0, 1.0)));
                uint _17982 = (((_17969.x * 1597334677u) ^ (_17969.y * 3812015801u)) ^ (_17969.z * 2798796415u)) * 1597334677u;
                uint3 _17997 = uint3(int3(_17779 + float3(1.0, 0.0, 1.0)));
                uint _18010 = (((_17997.x * 1597334677u) ^ (_17997.y * 3812015801u)) ^ (_17997.z * 2798796415u)) * 1597334677u;
                uint3 _18025 = uint3(int3(_17779 + float3(0.0, 1.0, 1.0)));
                uint _18038 = (((_18025.x * 1597334677u) ^ (_18025.y * 3812015801u)) ^ (_18025.z * 2798796415u)) * 1597334677u;
                uint3 _18053 = uint3(int3(_17779 + float3(1.0)));
                uint _18066 = (((_18053.x * 1597334677u) ^ (_18053.y * 3812015801u)) ^ (_18053.z * 2798796415u)) * 1597334677u;
                float3 _17727 = float3(_17710 * 15.0, (_16102 * 5.0) + 9.30000019073486328125);
                float3 _18092 = floor(_17727);
                float3 _18095 = _17727 - _18092;
                float3 _18103 = (_18095 * _18095) * (float3(3.0) - (_18095 * 2.0));
                uint3 _18170 = uint3(int3(_18092));
                uint _18183 = (((_18170.x * 1597334677u) ^ (_18170.y * 3812015801u)) ^ (_18170.z * 2798796415u)) * 1597334677u;
                uint3 _18198 = uint3(int3(_18092 + float3(1.0, 0.0, 0.0)));
                uint _18211 = (((_18198.x * 1597334677u) ^ (_18198.y * 3812015801u)) ^ (_18198.z * 2798796415u)) * 1597334677u;
                float _18112 = _18103.x;
                uint3 _18226 = uint3(int3(_18092 + float3(0.0, 1.0, 0.0)));
                uint _18239 = (((_18226.x * 1597334677u) ^ (_18226.y * 3812015801u)) ^ (_18226.z * 2798796415u)) * 1597334677u;
                uint3 _18254 = uint3(int3(_18092 + float3(1.0, 1.0, 0.0)));
                uint _18267 = (((_18254.x * 1597334677u) ^ (_18254.y * 3812015801u)) ^ (_18254.z * 2798796415u)) * 1597334677u;
                float _18128 = _18103.y;
                uint3 _18282 = uint3(int3(_18092 + float3(0.0, 0.0, 1.0)));
                uint _18295 = (((_18282.x * 1597334677u) ^ (_18282.y * 3812015801u)) ^ (_18282.z * 2798796415u)) * 1597334677u;
                uint3 _18310 = uint3(int3(_18092 + float3(1.0, 0.0, 1.0)));
                uint _18323 = (((_18310.x * 1597334677u) ^ (_18310.y * 3812015801u)) ^ (_18310.z * 2798796415u)) * 1597334677u;
                uint3 _18338 = uint3(int3(_18092 + float3(0.0, 1.0, 1.0)));
                uint _18351 = (((_18338.x * 1597334677u) ^ (_18338.y * 3812015801u)) ^ (_18338.z * 2798796415u)) * 1597334677u;
                uint3 _18366 = uint3(int3(_18092 + float3(1.0)));
                uint _18379 = (((_18366.x * 1597334677u) ^ (_18366.y * 3812015801u)) ^ (_18366.z * 2798796415u)) * 1597334677u;
                float _17744 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_18183 ^ (_18183 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18211 ^ (_18211 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18112), mix(float((_18239 ^ (_18239 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18267 ^ (_18267 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18112), _18128), mix(mix(float((_18295 ^ (_18295 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18323 ^ (_18323 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18112), mix(float((_18351 ^ (_18351 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18379 ^ (_18379 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18112), _18128), _18103.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _16102);
                float _17753 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17870 ^ (_17870 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17898 ^ (_17898 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17799), mix(float((_17926 ^ (_17926 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17954 ^ (_17954 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17799), _17815), mix(mix(float((_17982 ^ (_17982 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18010 ^ (_18010 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17799), mix(float((_18038 ^ (_18038 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18066 ^ (_18066 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17799), _17815), _17790.z)) - 1.0), 24.0) + _17744) * smoothstep(_4991._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _16102);
                _42917 = _16252;
                _42915 = 1.0 - _16252;
                _42911 = mix(mix(float3(0.0040000001899898052215576171875), _16730 * (1.0 - ((_4991._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _16664))), float3(smoothstep(_4991._m5.w - 0.02500000037252902984619140625, _4991._m5.w + 0.02500000037252902984619140625, _16664))), mix(_4991._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _16102))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17753 * _4991._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4991._m6.x)), float3(_16252));
            }
            else
            {
                float2 _18409 = _16100 / float2(fast::max(_16102, 9.9999997473787516355514526367188e-05));
                float3 _18417 = float3(_18409 * 6.0, (_16102 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _18478 = floor(_18417);
                float3 _18481 = _18417 - _18478;
                float3 _18489 = (_18481 * _18481) * (float3(3.0) - (_18481 * 2.0));
                uint3 _18556 = uint3(int3(_18478));
                uint _18569 = (((_18556.x * 1597334677u) ^ (_18556.y * 3812015801u)) ^ (_18556.z * 2798796415u)) * 1597334677u;
                uint3 _18584 = uint3(int3(_18478 + float3(1.0, 0.0, 0.0)));
                uint _18597 = (((_18584.x * 1597334677u) ^ (_18584.y * 3812015801u)) ^ (_18584.z * 2798796415u)) * 1597334677u;
                float _18498 = _18489.x;
                uint3 _18612 = uint3(int3(_18478 + float3(0.0, 1.0, 0.0)));
                uint _18625 = (((_18612.x * 1597334677u) ^ (_18612.y * 3812015801u)) ^ (_18612.z * 2798796415u)) * 1597334677u;
                uint3 _18640 = uint3(int3(_18478 + float3(1.0, 1.0, 0.0)));
                uint _18653 = (((_18640.x * 1597334677u) ^ (_18640.y * 3812015801u)) ^ (_18640.z * 2798796415u)) * 1597334677u;
                float _18514 = _18489.y;
                uint3 _18668 = uint3(int3(_18478 + float3(0.0, 0.0, 1.0)));
                uint _18681 = (((_18668.x * 1597334677u) ^ (_18668.y * 3812015801u)) ^ (_18668.z * 2798796415u)) * 1597334677u;
                uint3 _18696 = uint3(int3(_18478 + float3(1.0, 0.0, 1.0)));
                uint _18709 = (((_18696.x * 1597334677u) ^ (_18696.y * 3812015801u)) ^ (_18696.z * 2798796415u)) * 1597334677u;
                uint3 _18724 = uint3(int3(_18478 + float3(0.0, 1.0, 1.0)));
                uint _18737 = (((_18724.x * 1597334677u) ^ (_18724.y * 3812015801u)) ^ (_18724.z * 2798796415u)) * 1597334677u;
                uint3 _18752 = uint3(int3(_18478 + float3(1.0)));
                uint _18765 = (((_18752.x * 1597334677u) ^ (_18752.y * 3812015801u)) ^ (_18752.z * 2798796415u)) * 1597334677u;
                float3 _18426 = float3(_18409 * 15.0, (_16102 * 5.0) + 9.30000019073486328125);
                float3 _18791 = floor(_18426);
                float3 _18794 = _18426 - _18791;
                float3 _18802 = (_18794 * _18794) * (float3(3.0) - (_18794 * 2.0));
                uint3 _18869 = uint3(int3(_18791));
                uint _18882 = (((_18869.x * 1597334677u) ^ (_18869.y * 3812015801u)) ^ (_18869.z * 2798796415u)) * 1597334677u;
                uint3 _18897 = uint3(int3(_18791 + float3(1.0, 0.0, 0.0)));
                uint _18910 = (((_18897.x * 1597334677u) ^ (_18897.y * 3812015801u)) ^ (_18897.z * 2798796415u)) * 1597334677u;
                float _18811 = _18802.x;
                uint3 _18925 = uint3(int3(_18791 + float3(0.0, 1.0, 0.0)));
                uint _18938 = (((_18925.x * 1597334677u) ^ (_18925.y * 3812015801u)) ^ (_18925.z * 2798796415u)) * 1597334677u;
                uint3 _18953 = uint3(int3(_18791 + float3(1.0, 1.0, 0.0)));
                uint _18966 = (((_18953.x * 1597334677u) ^ (_18953.y * 3812015801u)) ^ (_18953.z * 2798796415u)) * 1597334677u;
                float _18827 = _18802.y;
                uint3 _18981 = uint3(int3(_18791 + float3(0.0, 0.0, 1.0)));
                uint _18994 = (((_18981.x * 1597334677u) ^ (_18981.y * 3812015801u)) ^ (_18981.z * 2798796415u)) * 1597334677u;
                uint3 _19009 = uint3(int3(_18791 + float3(1.0, 0.0, 1.0)));
                uint _19022 = (((_19009.x * 1597334677u) ^ (_19009.y * 3812015801u)) ^ (_19009.z * 2798796415u)) * 1597334677u;
                uint3 _19037 = uint3(int3(_18791 + float3(0.0, 1.0, 1.0)));
                uint _19050 = (((_19037.x * 1597334677u) ^ (_19037.y * 3812015801u)) ^ (_19037.z * 2798796415u)) * 1597334677u;
                uint3 _19065 = uint3(int3(_18791 + float3(1.0)));
                uint _19078 = (((_19065.x * 1597334677u) ^ (_19065.y * 3812015801u)) ^ (_19065.z * 2798796415u)) * 1597334677u;
                float _18443 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_18882 ^ (_18882 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18910 ^ (_18910 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18811), mix(float((_18938 ^ (_18938 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18966 ^ (_18966 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18811), _18827), mix(mix(float((_18994 ^ (_18994 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19022 ^ (_19022 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18811), mix(float((_19050 ^ (_19050 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_19078 ^ (_19078 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18811), _18827), _18802.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _16102);
                float _18452 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_18569 ^ (_18569 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18597 ^ (_18597 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18498), mix(float((_18625 ^ (_18625 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18653 ^ (_18653 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18498), _18514), mix(mix(float((_18681 ^ (_18681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18709 ^ (_18709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18498), mix(float((_18737 ^ (_18737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18765 ^ (_18765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _18498), _18514), _18489.z)) - 1.0), 24.0) + _18443) * smoothstep(_4991._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _16102);
                _42917 = 1.0;
                _42915 = 0.0;
                _42911 = mix(_4991._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _16102))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_18452 * _4991._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4991._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4991._m4.w, _4991._m4.w + 0.070000000298023223876953125, _16102))));
            }
            float _16312 = _16100.y;
            float _16327 = _16108 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_16100.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _16312)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_16312))));
            float _16329 = mix(1.0, _16327, 0.60000002384185791015625);
            float _16332 = dot(_7636, _7618);
            float3 _16366 = mix(_7636, _42906, float3(_42915));
            float3 _16370 = reflect(-_7625, _7636);
            bool _19103 = _487._m29.x > 0.5;
            float3 _42935;
            float3 _42945;
            if (_19103)
            {
                float _19190 = _16366.x;
                float _19195 = _16366.z;
                float _19197 = (_487._m29.z * _19190) - (_487._m29.w * _19195);
                float _19199 = _16366.y;
                float _19210 = (_487._m29.w * _19190) + (_487._m29.z * _19195);
                float _19228 = 1.09254801273345947265625 * _19197;
                spvUnsafeArray<float, 9> _38382 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _19199, 0.48860299587249755859375 * _19210, 0.48860299587249755859375 * _19197, _19228 * _19199, (1.09254801273345947265625 * _19199) * _19210, 0.3153919875621795654296875 * (((3.0 * _19210) * _19210) - 1.0), _19228 * _19210, 0.546274006366729736328125 * ((_19197 * _19197) - (_19199 * _19199)) });
                spvUnsafeArray<float, 9> _19142 = _38382;
                float3 _42920;
                _42920 = float3(0.0);
                for (int _42919 = 0; _42919 < 9; )
                {
                    _42920 += (_3718.read(uint2((int2(496, 256) + int2(_42919, 0))), 0).xyz * _19142[_42919]);
                    _42919++;
                    continue;
                }
                float _19323 = _16370.x;
                float _19328 = _16370.z;
                float2 _19360 = float2((precise::atan2((_487._m29.z * _19323) - (_487._m29.w * _19328), -((_487._m29.w * _19323) + (_487._m29.z * _19328))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_16370.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _19381 = (_19360 * float2(512.0, 256.0)) - float2(0.5);
                float2 _19383 = floor(_19381);
                float2 _19386 = _19381 - _19383;
                int _19389 = int(_19383.x);
                int _19392 = int(_19383.y);
                int _42921;
                if (_19389 < 0)
                {
                    _42921 = _19389 + 512;
                }
                else
                {
                    _42921 = _19389;
                }
                int _42922;
                if (_42921 >= 512)
                {
                    _42922 = _42921 - 512;
                }
                else
                {
                    _42922 = _42921;
                }
                int _19412 = _42922 + 1;
                int _44980 = (_19412 == 512) ? 0 : _19412;
                int _19427 = min((_19392 + 1), 255);
                int _19429 = max(_19392, 0);
                float3 _19482 = float3(_19386.x);
                float2 _19514 = (_19360 * float2(256.0, 128.0)) - float2(0.5);
                float2 _19516 = floor(_19514);
                float2 _19519 = _19514 - _19516;
                int _19522 = int(_19516.x);
                int _19525 = int(_19516.y);
                int _42928;
                if (_19522 < 0)
                {
                    _42928 = _19522 + 256;
                }
                else
                {
                    _42928 = _19522;
                }
                int _42929;
                if (_42928 >= 256)
                {
                    _42929 = _42928 - 256;
                }
                else
                {
                    _42929 = _42928;
                }
                int _19545 = _42929 + 1;
                int _44981 = (_19545 == 256) ? 0 : _19545;
                int _19560 = min((_19525 + 1), 127);
                int _19562 = max(_19525, 0);
                float3 _19615 = float3(_19519.x);
                _42945 = mix(mix(mix(_3718.read(uint2(int2(_42922, _19429)), 0).xyz, _3718.read(uint2(int2(_44980, _19429)), 0).xyz, _19482), mix(_3718.read(uint2(int2(_42922, _19427)), 0).xyz, _3718.read(uint2(int2(_44980, _19427)), 0).xyz, _19482), float3(_19386.y)), mix(mix(_3718.read(uint2((int2(0, 256) + int2(_42929, _19562))), 0).xyz, _3718.read(uint2((int2(0, 256) + int2(_44981, _19562))), 0).xyz, _19615), mix(_3718.read(uint2((int2(0, 256) + int2(_42929, _19560))), 0).xyz, _3718.read(uint2((int2(0, 256) + int2(_44981, _19560))), 0).xyz, _19615), float3(_19519.y)), float3(0.3499999940395355224609375)) * _487._m29.y;
                _42935 = fast::max(_42920, float3(0.0)) * _487._m29.y;
            }
            else
            {
                float3 _19643 = mix(_487._m9.xyz, _487._m8.xyz, float3((_16366.y * 0.5) + 0.5)) * _487._m8.w;
                _42945 = mix(mix(_487._m9.xyz, _487._m8.xyz, float3((_16370.y * 0.5) + 0.5)) * _487._m8.w, _19643, float3(0.070000000298023223876953125));
                _42935 = _19643;
            }
            float3 _43036;
            if (_487._m34.y > 0.5)
            {
                int _19780 = int(_487._m34.y);
                int _19783 = int(_487._m34.x);
                float3 _42943;
                _42943 = _42935;
                float3 _44682;
                for (int _42942 = 0; _42942 < _19780; _42943 = _44682, _42942++)
                {
                    int _19795 = 8 * (_19783 + _42942);
                    float4 _20004 = as_type<float4>(_2472._m0[_19795 + 3]);
                    float4 _20048 = as_type<float4>(_2472._m0[_19795]);
                    float4 _20054 = as_type<float4>(_2472._m0[_19795 + 1]);
                    float4 _20060 = as_type<float4>(_2472._m0[_19795 + 2]);
                    float3 _20022 = _20048.xyz;
                    float _20026 = _20048.w;
                    float3 _20029 = _20054.xyz;
                    float _20033 = _20054.w;
                    float3 _20036 = _20060.xyz;
                    float _20040 = _20060.w;
                    float3 _20042 = float3(dot(_20022, in.m_4749) + _20026, dot(_20029, in.m_4749) + _20033, dot(_20036, in.m_4749) + _20040);
                    float3 _19804 = _20004.xyz;
                    float _19806 = _20004.w;
                    float _43227;
                    do
                    {
                        float3 _20072 = _19804 - abs(_20042);
                        float _20080 = fast::min(_20072.x, fast::min(_20072.y, _20072.z));
                        if (_20080 <= 0.0)
                        {
                            _43227 = 0.0;
                            break;
                        }
                        if (_19806 <= 0.0)
                        {
                            _43227 = 1.0;
                            break;
                        }
                        float _20092 = fast::min(_20080 / _19806, 1.0);
                        _43227 = (_20092 * _20092) * (3.0 - (2.0 * _20092));
                        break;
                    } while(false);
                    if (_43227 <= 0.0)
                    {
                        _44682 = _42943;
                        continue;
                    }
                    float3 _19815 = as_type<float4>(_2472._m0[_19795 + 4]).xyz;
                    float4 _20113 = as_type<float4>(_2472._m0[_19795 + 5]);
                    int _20119 = int(((device uint*)&_2472._m0[_19795 + 6])[0u]);
                    float _20129 = dot(_20022, _16366);
                    float _20135 = dot(_20029, _16366);
                    float _20141 = dot(_20036, _16366);
                    float3 _20142 = float3(_20129, _20135, _20141);
                    float3 _19835 = (in.m_4749 + (_16366 * _20113.x)) + (_7625 * _20113.y);
                    float3 _19854 = fast::clamp((((float3(dot(_20022, _19835) + _20026, dot(_20029, _19835) + _20033, dot(_20036, _19835) + _20040) + _19804) / fast::max(_19804 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19815) - float3(0.5), float3(0.0), _19815 - float3(1.0));
                    int3 _19856 = int3(_19815);
                    int3 _19863 = min(int3(_19854), max((_19856 - int3(2)), int3(0)));
                    float3 _19867 = _19854 - float3(_19863);
                    float _20222 = 0.48860299587249755859375 * _20135;
                    float _20225 = 0.48860299587249755859375 * _20141;
                    float _20228 = 0.48860299587249755859375 * _20129;
                    float _20233 = 1.09254801273345947265625 * _20129;
                    float _20236 = _20233 * _20135;
                    float _20242 = (1.09254801273345947265625 * _20135) * _20141;
                    float _20250 = 0.3153919875621795654296875 * (((3.0 * _20141) * _20141) - 1.0);
                    float _20256 = _20233 * _20141;
                    float _20270 = 0.546274006366729736328125 * ((_20129 * _20129) - (_20135 * _20135));
                    int3 _20289 = _19856 - int3(1);
                    int3 _20290 = min(_19863, _20289);
                    int _20295 = _19856.x;
                    int _20299 = _19856.y;
                    int _20307 = _20119 + ((_20290.x + (_20295 * (_20290.y + (_20299 * _20290.z)))) * 4);
                    float3 _20310 = float3(1.0) - _19867;
                    float3 _20328 = (((((float3(_20290) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _20338 = dot(_20328 * rsqrt(fast::max(dot(_20328, _20328), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    float _20341 = _20310.x;
                    float _20343 = _20310.y;
                    float _20344 = _20341 * _20343;
                    float _20346 = _20310.z;
                    int _20370 = _20307 + 3;
                    float _20356 = ((_20344 * _20346) * ((0.25 * (_20338 * _20338)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20370])[1u])).y > 0.5);
                    int _20400 = _20307 + 1;
                    int _20404 = _20307 + 2;
                    float2 _20416 = float2(as_type<half2>(_2472._m0[_20307].y));
                    float2 _20425 = float2(as_type<half2>(_2472._m0[_20400].x));
                    float2 _20434 = float2(as_type<half2>(_2472._m0[_20400].w));
                    float2 _20443 = float2(as_type<half2>(_2472._m0[_20404].z));
                    float3 _20531 = (((((((float3(float2(as_type<half2>(_2472._m0[_20307].x)), _20416.x) * 0.2820949852466583251953125) + (float3(_20416.y, float2(as_type<half2>(_2472._m0[_20307].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_20307].w)), _20425.x) * _20225)) + (float3(_20425.y, float2(as_type<half2>(_2472._m0[_20400].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_20400].z)), _20434.x) * _20236)) + (float3(_20434.y, float2(as_type<half2>(_2472._m0[_20404].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_20404].y)), _20443.x) * _20250)) + (float3(_20443.y, float2(as_type<half2>(_2472._m0[_20404].w))) * _20256);
                    int3 _20559 = min((_19863 + int3(1, 0, 0)), _20289);
                    int _20576 = _20119 + ((_20559.x + (_20295 * (_20559.y + (_20299 * _20559.z)))) * 4);
                    float3 _20597 = (((((float3(_20559) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _20607 = dot(_20597 * rsqrt(fast::max(dot(_20597, _20597), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    float _20610 = _19867.x;
                    float _20613 = _20610 * _20343;
                    int _20639 = _20576 + 3;
                    float _20625 = ((_20613 * _20346) * ((0.25 * (_20607 * _20607)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20639])[1u])).y > 0.5);
                    int _20669 = _20576 + 1;
                    int _20673 = _20576 + 2;
                    float2 _20685 = float2(as_type<half2>(_2472._m0[_20576].y));
                    float2 _20694 = float2(as_type<half2>(_2472._m0[_20669].x));
                    float2 _20703 = float2(as_type<half2>(_2472._m0[_20669].w));
                    float2 _20712 = float2(as_type<half2>(_2472._m0[_20673].z));
                    float3 _20800 = (((((((float3(float2(as_type<half2>(_2472._m0[_20576].x)), _20685.x) * 0.2820949852466583251953125) + (float3(_20685.y, float2(as_type<half2>(_2472._m0[_20576].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_20576].w)), _20694.x) * _20225)) + (float3(_20694.y, float2(as_type<half2>(_2472._m0[_20669].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_20669].z)), _20703.x) * _20236)) + (float3(_20703.y, float2(as_type<half2>(_2472._m0[_20673].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_20673].y)), _20712.x) * _20250)) + (float3(_20712.y, float2(as_type<half2>(_2472._m0[_20673].w))) * _20256);
                    int3 _20828 = min((_19863 + int3(0, 1, 0)), _20289);
                    int _20845 = _20119 + ((_20828.x + (_20295 * (_20828.y + (_20299 * _20828.z)))) * 4);
                    float3 _20866 = (((((float3(_20828) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _20876 = dot(_20866 * rsqrt(fast::max(dot(_20866, _20866), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    float _20881 = _19867.y;
                    float _20882 = _20341 * _20881;
                    int _20908 = _20845 + 3;
                    float _20894 = ((_20882 * _20346) * ((0.25 * (_20876 * _20876)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_20908])[1u])).y > 0.5);
                    int _20938 = _20845 + 1;
                    int _20942 = _20845 + 2;
                    float2 _20954 = float2(as_type<half2>(_2472._m0[_20845].y));
                    float2 _20963 = float2(as_type<half2>(_2472._m0[_20938].x));
                    float2 _20972 = float2(as_type<half2>(_2472._m0[_20938].w));
                    float2 _20981 = float2(as_type<half2>(_2472._m0[_20942].z));
                    float3 _21069 = (((((((float3(float2(as_type<half2>(_2472._m0[_20845].x)), _20954.x) * 0.2820949852466583251953125) + (float3(_20954.y, float2(as_type<half2>(_2472._m0[_20845].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_20845].w)), _20963.x) * _20225)) + (float3(_20963.y, float2(as_type<half2>(_2472._m0[_20938].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_20938].z)), _20972.x) * _20236)) + (float3(_20972.y, float2(as_type<half2>(_2472._m0[_20942].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_20942].y)), _20981.x) * _20250)) + (float3(_20981.y, float2(as_type<half2>(_2472._m0[_20942].w))) * _20256);
                    int3 _21097 = min((_19863 + int3(1, 1, 0)), _20289);
                    int _21114 = _20119 + ((_21097.x + (_20295 * (_21097.y + (_20299 * _21097.z)))) * 4);
                    float3 _21135 = (((((float3(_21097) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _21145 = dot(_21135 * rsqrt(fast::max(dot(_21135, _21135), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    float _21151 = _20610 * _20881;
                    int _21177 = _21114 + 3;
                    float _21163 = ((_21151 * _20346) * ((0.25 * (_21145 * _21145)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21177])[1u])).y > 0.5);
                    int _21207 = _21114 + 1;
                    int _21211 = _21114 + 2;
                    float2 _21223 = float2(as_type<half2>(_2472._m0[_21114].y));
                    float2 _21232 = float2(as_type<half2>(_2472._m0[_21207].x));
                    float2 _21241 = float2(as_type<half2>(_2472._m0[_21207].w));
                    float2 _21250 = float2(as_type<half2>(_2472._m0[_21211].z));
                    float3 _21338 = (((((((float3(float2(as_type<half2>(_2472._m0[_21114].x)), _21223.x) * 0.2820949852466583251953125) + (float3(_21223.y, float2(as_type<half2>(_2472._m0[_21114].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_21114].w)), _21232.x) * _20225)) + (float3(_21232.y, float2(as_type<half2>(_2472._m0[_21207].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_21207].z)), _21241.x) * _20236)) + (float3(_21241.y, float2(as_type<half2>(_2472._m0[_21211].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_21211].y)), _21250.x) * _20250)) + (float3(_21250.y, float2(as_type<half2>(_2472._m0[_21211].w))) * _20256);
                    int3 _21366 = min((_19863 + int3(0, 0, 1)), _20289);
                    int _21383 = _20119 + ((_21366.x + (_20295 * (_21366.y + (_20299 * _21366.z)))) * 4);
                    float3 _21404 = (((((float3(_21366) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _21414 = dot(_21404 * rsqrt(fast::max(dot(_21404, _21404), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    float _21422 = _19867.z;
                    int _21446 = _21383 + 3;
                    float _21432 = ((_20344 * _21422) * ((0.25 * (_21414 * _21414)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21446])[1u])).y > 0.5);
                    int _21476 = _21383 + 1;
                    int _21480 = _21383 + 2;
                    float2 _21492 = float2(as_type<half2>(_2472._m0[_21383].y));
                    float2 _21501 = float2(as_type<half2>(_2472._m0[_21476].x));
                    float2 _21510 = float2(as_type<half2>(_2472._m0[_21476].w));
                    float2 _21519 = float2(as_type<half2>(_2472._m0[_21480].z));
                    float3 _21607 = (((((((float3(float2(as_type<half2>(_2472._m0[_21383].x)), _21492.x) * 0.2820949852466583251953125) + (float3(_21492.y, float2(as_type<half2>(_2472._m0[_21383].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_21383].w)), _21501.x) * _20225)) + (float3(_21501.y, float2(as_type<half2>(_2472._m0[_21476].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_21476].z)), _21510.x) * _20236)) + (float3(_21510.y, float2(as_type<half2>(_2472._m0[_21480].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_21480].y)), _21519.x) * _20250)) + (float3(_21519.y, float2(as_type<half2>(_2472._m0[_21480].w))) * _20256);
                    float4 _19934 = (((float4((_20531 + (float3(float2(as_type<half2>(_2472._m0[_20370].x)), float2(as_type<half2>(_2472._m0[_20370].y)).x) * _20270)) * _20356, _20356) + float4((_20800 + (float3(float2(as_type<half2>(_2472._m0[_20639].x)), float2(as_type<half2>(_2472._m0[_20639].y)).x) * _20270)) * _20625, _20625)) + float4((_21069 + (float3(float2(as_type<half2>(_2472._m0[_20908].x)), float2(as_type<half2>(_2472._m0[_20908].y)).x) * _20270)) * _20894, _20894)) + float4((_21338 + (float3(float2(as_type<half2>(_2472._m0[_21177].x)), float2(as_type<half2>(_2472._m0[_21177].y)).x) * _20270)) * _21163, _21163)) + float4((_21607 + (float3(float2(as_type<half2>(_2472._m0[_21446].x)), float2(as_type<half2>(_2472._m0[_21446].y)).x) * _20270)) * _21432, _21432);
                    int3 _21635 = min((_19863 + int3(1, 0, 1)), _20289);
                    int _21652 = _20119 + ((_21635.x + (_20295 * (_21635.y + (_20299 * _21635.z)))) * 4);
                    float3 _21673 = (((((float3(_21635) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _21683 = dot(_21673 * rsqrt(fast::max(dot(_21673, _21673), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    int _21715 = _21652 + 3;
                    float _21701 = ((_20613 * _21422) * ((0.25 * (_21683 * _21683)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21715])[1u])).y > 0.5);
                    int _21745 = _21652 + 1;
                    int _21749 = _21652 + 2;
                    float2 _21761 = float2(as_type<half2>(_2472._m0[_21652].y));
                    float2 _21770 = float2(as_type<half2>(_2472._m0[_21745].x));
                    float2 _21779 = float2(as_type<half2>(_2472._m0[_21745].w));
                    float2 _21788 = float2(as_type<half2>(_2472._m0[_21749].z));
                    float3 _21876 = (((((((float3(float2(as_type<half2>(_2472._m0[_21652].x)), _21761.x) * 0.2820949852466583251953125) + (float3(_21761.y, float2(as_type<half2>(_2472._m0[_21652].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_21652].w)), _21770.x) * _20225)) + (float3(_21770.y, float2(as_type<half2>(_2472._m0[_21745].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_21745].z)), _21779.x) * _20236)) + (float3(_21779.y, float2(as_type<half2>(_2472._m0[_21749].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_21749].y)), _21788.x) * _20250)) + (float3(_21788.y, float2(as_type<half2>(_2472._m0[_21749].w))) * _20256);
                    int3 _21904 = min((_19863 + int3(0, 1, 1)), _20289);
                    int _21921 = _20119 + ((_21904.x + (_20295 * (_21904.y + (_20299 * _21904.z)))) * 4);
                    float3 _21942 = (((((float3(_21904) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _21952 = dot(_21942 * rsqrt(fast::max(dot(_21942, _21942), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    int _21984 = _21921 + 3;
                    float _21970 = ((_20882 * _21422) * ((0.25 * (_21952 * _21952)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_21984])[1u])).y > 0.5);
                    int _22014 = _21921 + 1;
                    int _22018 = _21921 + 2;
                    float2 _22030 = float2(as_type<half2>(_2472._m0[_21921].y));
                    float2 _22039 = float2(as_type<half2>(_2472._m0[_22014].x));
                    float2 _22048 = float2(as_type<half2>(_2472._m0[_22014].w));
                    float2 _22057 = float2(as_type<half2>(_2472._m0[_22018].z));
                    float3 _22145 = (((((((float3(float2(as_type<half2>(_2472._m0[_21921].x)), _22030.x) * 0.2820949852466583251953125) + (float3(_22030.y, float2(as_type<half2>(_2472._m0[_21921].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_21921].w)), _22039.x) * _20225)) + (float3(_22039.y, float2(as_type<half2>(_2472._m0[_22014].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_22014].z)), _22048.x) * _20236)) + (float3(_22048.y, float2(as_type<half2>(_2472._m0[_22018].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_22018].y)), _22057.x) * _20250)) + (float3(_22057.y, float2(as_type<half2>(_2472._m0[_22018].w))) * _20256);
                    int3 _22173 = min((_19863 + int3(1)), _20289);
                    int _22190 = _20119 + ((_22173.x + (_20295 * (_22173.y + (_20299 * _22173.z)))) * 4);
                    float3 _22211 = (((((float3(_22173) + float3(0.5)) / _19815) * _19804) * 2.0) - _19804) - _20042;
                    float _22221 = dot(_22211 * rsqrt(fast::max(dot(_22211, _22211), 1.0000000133514319600180897396058e-10)), _20142) + 1.0;
                    int _22253 = _22190 + 3;
                    float _22239 = ((_21151 * _21422) * ((0.25 * (_22221 * _22221)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_22253])[1u])).y > 0.5);
                    int _22283 = _22190 + 1;
                    int _22287 = _22190 + 2;
                    float2 _22299 = float2(as_type<half2>(_2472._m0[_22190].y));
                    float2 _22308 = float2(as_type<half2>(_2472._m0[_22283].x));
                    float2 _22317 = float2(as_type<half2>(_2472._m0[_22283].w));
                    float2 _22326 = float2(as_type<half2>(_2472._m0[_22287].z));
                    float3 _22414 = (((((((float3(float2(as_type<half2>(_2472._m0[_22190].x)), _22299.x) * 0.2820949852466583251953125) + (float3(_22299.y, float2(as_type<half2>(_2472._m0[_22190].z))) * _20222)) + (float3(float2(as_type<half2>(_2472._m0[_22190].w)), _22308.x) * _20225)) + (float3(_22308.y, float2(as_type<half2>(_2472._m0[_22283].y))) * _20228)) + (float3(float2(as_type<half2>(_2472._m0[_22283].z)), _22317.x) * _20236)) + (float3(_22317.y, float2(as_type<half2>(_2472._m0[_22287].x))) * _20242)) + (float3(float2(as_type<half2>(_2472._m0[_22287].y)), _22326.x) * _20250)) + (float3(_22326.y, float2(as_type<half2>(_2472._m0[_22287].w))) * _20256);
                    float4 _19973 = ((_19934 + float4((_21876 + (float3(float2(as_type<half2>(_2472._m0[_21715].x)), float2(as_type<half2>(_2472._m0[_21715].y)).x) * _20270)) * _21701, _21701)) + float4((_22145 + (float3(float2(as_type<half2>(_2472._m0[_21984].x)), float2(as_type<half2>(_2472._m0[_21984].y)).x) * _20270)) * _21970, _21970)) + float4((_22414 + (float3(float2(as_type<half2>(_2472._m0[_22253].x)), float2(as_type<half2>(_2472._m0[_22253].y)).x) * _20270)) * _22239, _22239);
                    float _19977 = _19973.w;
                    float3 _44683;
                    if (_19977 > 9.9999997473787516355514526367188e-06)
                    {
                        _44683 = mix(_42943, (fast::max(_19973.xyz, float3(0.0)) / float3(_19977)) * _20113.z, float3(_43227));
                    }
                    else
                    {
                        _44683 = _42943;
                    }
                    _44682 = _44683;
                }
                _43036 = _42943;
            }
            else
            {
                _43036 = _42935;
            }
            float3 _43057;
            if (_487._m34.x > 0.5)
            {
                int _22462 = int(_487._m34.x);
                float _42948;
                float3 _43014;
                _43014 = float3(0.0);
                _42948 = 0.0;
                float _44687;
                float3 _44688;
                for (int _42947 = 0; _42947 < _22462; _43014 = _44688, _42948 = _44687, _42947++)
                {
                    if (_42948 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _22474 = _42947 * 8;
                    float4 _22589 = as_type<float4>(_2472._m0[_22474]);
                    float4 _22595 = as_type<float4>(_2472._m0[_22474 + 1]);
                    float4 _22601 = as_type<float4>(_2472._m0[_22474 + 2]);
                    float3 _22563 = _22589.xyz;
                    float3 _22570 = _22595.xyz;
                    float3 _22577 = _22601.xyz;
                    float3 _22583 = float3(dot(_22563, in.m_4749) + _22589.w, dot(_22570, in.m_4749) + _22595.w, dot(_22577, in.m_4749) + _22601.w);
                    float4 _22607 = as_type<float4>(_2472._m0[_22474 + 3]);
                    float _22485 = _22607.w;
                    float _42949;
                    do
                    {
                        float3 _22619 = _22607.xyz - abs(_22583);
                        float _22627 = fast::min(_22619.x, fast::min(_22619.y, _22619.z));
                        if (_22627 <= 0.0)
                        {
                            _42949 = 0.0;
                            break;
                        }
                        if (_22485 <= 0.0)
                        {
                            _42949 = 1.0;
                            break;
                        }
                        float _22639 = fast::min(_22627 / _22485, 1.0);
                        _42949 = (_22639 * _22639) * (3.0 - (2.0 * _22639));
                        break;
                    } while(false);
                    if (_42949 <= 0.0)
                    {
                        _44688 = _43014;
                        _44687 = _42948;
                        continue;
                    }
                    float4 _22654 = as_type<float4>(_2472._m0[_22474 + 4]);
                    float4 _22660 = as_type<float4>(_2472._m0[_22474 + 5]);
                    float3 _22683 = float3(dot(_22563, _16370), dot(_22570, _16370), dot(_22577, _16370));
                    float3 _42951;
                    if (_22654.w > 0.5)
                    {
                        float3 _22507 = _22654.xyz;
                        float3 _22713 = -_22507;
                        float3 _22715 = fast::clamp(_22583, _22713, _22507);
                        float3 _22725 = step(float3(9.9999999747524270787835121154785e-07), abs(_22683));
                        float3 _22735 = mix(float3(1000000015047466219876688855040.0), (mix(_22713, _22507, step(float3(0.0), _22683)) - _22715) / mix(float3(9.9999999747524270787835121154785e-07), _22683, _22725), _22725);
                        float3 _22751 = (_22715 + (_22683 * fast::max(fast::min(_22735.x, fast::min(_22735.y, _22735.z)), 0.0))) - _22660.xyz;
                        float3 _42950;
                        if (dot(_22751, _22751) > 9.9999999600419720025001879548654e-13)
                        {
                            _42950 = fast::normalize(_22751);
                        }
                        else
                        {
                            _42950 = _22683;
                        }
                        _42951 = _42950;
                    }
                    else
                    {
                        _42951 = _22683;
                    }
                    int _22768 = int(((device uint*)&_2472._m0[_22474 + 6])[0u]);
                    float2 _22818 = float2((precise::atan2(_42951.x, -_42951.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42951.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _22865 = (_22818 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _22867 = floor(_22865);
                    float2 _22870 = _22865 - _22867;
                    int _22873 = int(_22867.x);
                    int _22876 = int(_22867.y);
                    int _42952;
                    if (_22873 < 0)
                    {
                        _42952 = _22873 + 256;
                    }
                    else
                    {
                        _42952 = _22873;
                    }
                    int _42953;
                    if (_42952 >= 256)
                    {
                        _42953 = _42952 - 256;
                    }
                    else
                    {
                        _42953 = _42952;
                    }
                    int _22896 = _42953 + 1;
                    int _44982 = (_22896 == 256) ? 0 : _22896;
                    int _22964 = _22768 + (max(_22876, 0) * 256);
                    int _22966 = _22964 + _42953;
                    int _22968 = _22966 >> 1;
                    uint2 _42959;
                    if ((_22966 & 1) == 0)
                    {
                        _42959 = _2472._m0[_22968].xy;
                    }
                    else
                    {
                        _42959 = _2472._m0[_22968].zw;
                    }
                    int _23004 = _22964 + _44982;
                    int _23006 = _23004 >> 1;
                    uint2 _42961;
                    if ((_23004 & 1) == 0)
                    {
                        _42961 = _2472._m0[_23006].xy;
                    }
                    else
                    {
                        _42961 = _2472._m0[_23006].zw;
                    }
                    int _23040 = _22768 + (min((_22876 + 1), 127) * 256);
                    int _23042 = _23040 + _42953;
                    int _23044 = _23042 >> 1;
                    uint2 _42964;
                    if ((_23042 & 1) == 0)
                    {
                        _42964 = _2472._m0[_23044].xy;
                    }
                    else
                    {
                        _42964 = _2472._m0[_23044].zw;
                    }
                    int _23080 = _23040 + _44982;
                    int _23082 = _23080 >> 1;
                    uint2 _42965;
                    if ((_23080 & 1) == 0)
                    {
                        _42965 = _2472._m0[_23082].xy;
                    }
                    else
                    {
                        _42965 = _2472._m0[_23082].zw;
                    }
                    float3 _22942 = float3(_22870.x);
                    int _23145 = _22768 + 32768;
                    float2 _23152 = (_22818 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _23154 = floor(_23152);
                    float2 _23157 = _23152 - _23154;
                    int _23160 = int(_23154.x);
                    int _23163 = int(_23154.y);
                    int _42966;
                    if (_23160 < 0)
                    {
                        _42966 = _23160 + 128;
                    }
                    else
                    {
                        _42966 = _23160;
                    }
                    int _42967;
                    if (_42966 >= 128)
                    {
                        _42967 = _42966 - 128;
                    }
                    else
                    {
                        _42967 = _42966;
                    }
                    int _23183 = _42967 + 1;
                    int _44983 = (_23183 == 128) ? 0 : _23183;
                    int _23251 = _23145 + (max(_23163, 0) * 128);
                    int _23253 = _23251 + _42967;
                    int _23255 = _23253 >> 1;
                    uint2 _42973;
                    if ((_23253 & 1) == 0)
                    {
                        _42973 = _2472._m0[_23255].xy;
                    }
                    else
                    {
                        _42973 = _2472._m0[_23255].zw;
                    }
                    int _23291 = _23251 + _44983;
                    int _23293 = _23291 >> 1;
                    uint2 _42975;
                    if ((_23291 & 1) == 0)
                    {
                        _42975 = _2472._m0[_23293].xy;
                    }
                    else
                    {
                        _42975 = _2472._m0[_23293].zw;
                    }
                    int _23327 = _23145 + (min((_23163 + 1), 63) * 128);
                    int _23329 = _23327 + _42967;
                    int _23331 = _23329 >> 1;
                    uint2 _42978;
                    if ((_23329 & 1) == 0)
                    {
                        _42978 = _2472._m0[_23331].xy;
                    }
                    else
                    {
                        _42978 = _2472._m0[_23331].zw;
                    }
                    int _23367 = _23327 + _44983;
                    int _23369 = _23367 >> 1;
                    uint2 _42979;
                    if ((_23367 & 1) == 0)
                    {
                        _42979 = _2472._m0[_23369].xy;
                    }
                    else
                    {
                        _42979 = _2472._m0[_23369].zw;
                    }
                    float3 _23229 = float3(_23157.x);
                    float3 _22523 = mix(mix(mix(float3(float2(as_type<half2>(_42959.x)), float2(as_type<half2>(_42959.y)).x), float3(float2(as_type<half2>(_42961.x)), float2(as_type<half2>(_42961.y)).x), _22942), mix(float3(float2(as_type<half2>(_42964.x)), float2(as_type<half2>(_42964.y)).x), float3(float2(as_type<half2>(_42965.x)), float2(as_type<half2>(_42965.y)).x), _22942), float3(_22870.y)), mix(mix(float3(float2(as_type<half2>(_42973.x)), float2(as_type<half2>(_42973.y)).x), float3(float2(as_type<half2>(_42975.x)), float2(as_type<half2>(_42975.y)).x), _23229), mix(float3(float2(as_type<half2>(_42978.x)), float2(as_type<half2>(_42978.y)).x), float3(float2(as_type<half2>(_42979.x)), float2(as_type<half2>(_42979.y)).x), _23229), float3(_23157.y)), float3(0.3499999940395355224609375)) * _22660.w;
                    float _22527 = _42949 * (1.0 - _42948);
                    _44688 = _43014 + (_22523 * _22527);
                    _44687 = _42948 + _22527;
                }
                _43057 = _43014 + (_42945 * (1.0 - _42948));
            }
            else
            {
                _43057 = _42945;
            }
            float3 _16382 = (((float3((fast::max((dot(_42906, _7618) * 0.64999997615814208984375) + (_16332 * 0.3499999940395355224609375), 0.0) * _42915) + (fast::max((_16332 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42917)) * _7680) * _42117) * _16329) + ((_43036 * _42132) * _16327);
            float _16386 = fast::max(dot(_7636, _7625), 9.9999997473787516355514526367188e-05);
            float _16392 = fast::clamp(_16332, 0.0, 1.0);
            float _16405 = fast::clamp(dot(_7636, _7630), 0.0, 1.0);
            float _23418 = ((_16405 * _16405) * (-0.999975979328155517578125)) + 1.0;
            float _23442 = sqrt(((_16386 * _16386) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _16423 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7625, _7630), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _23418) * _23418) * fast::max((_16392 * _23442) + (_16386 * sqrt(((_16392 * _16392) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _16392) * _7680) * _42117) * _16329;
            float3 _43092;
            float3 _43129;
            if (_487._m13.w > 0.5)
            {
                float2 _23487 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
                uint _23515 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _23487.y) * _487._m13.x) + _23487.x);
                uint _23517 = _23515 >> uint(2);
                uint _23519 = _23515 & 3u;
                uint _23523 = _4876._m0[_23517][_23519] & 65535u;
                uint _23525 = _4876._m0[_23517][_23519] >> uint(16);
                float3 _43093;
                float3 _43130;
                _43130 = _16382;
                _43093 = _16423;
                for (uint _43089 = _23523; _43089 < (_23523 + _23525); )
                {
                    uint _23531 = _43089 / 3u;
                    uint _23544 = (_4897._m0[_23531 >> uint(2)][_23531 & 3u] >> ((_43089 - (_23531 * 3u)) * 10u)) & 1023u;
                    float3 _23561 = _4742._m0[_23544].xyz - in.m_4749;
                    float _23564 = dot(_23561, _23561);
                    float _23568 = _23564 * _4742._m0[_23544].w;
                    float _23573 = fast::clamp(1.0 - (_23568 * _23568), 0.0, 1.0);
                    float3 _23578 = _23561 * rsqrt(fast::max(_23564, 9.9999999392252902907785028219223e-09));
                    float _23596 = fast::clamp((dot(-_23578, _4784._m0[_23544].xyz) * _4776._m0[_23544].w) + _4784._m0[_23544].w, 0.0, 1.0);
                    float3 _16449 = (_4776._m0[_23544].xyz * ((((_23573 * _23573) * _23596) * _23596) / fast::max(_23564, 9.9999997473787516355514526367188e-05))) * _16329;
                    float _16453 = dot(_7636, _23578);
                    float3 _16484 = fast::normalize(_23578 + _7625);
                    float _16486 = fast::clamp(_16453, 0.0, 1.0);
                    float _16499 = fast::clamp(dot(_7636, _16484), 0.0, 1.0);
                    float _23635 = ((_16499 * _16499) * (-0.999975979328155517578125)) + 1.0;
                    _43130 += (float3((fast::max((dot(_42906, _23578) * 0.64999997615814208984375) + (_16453 * 0.3499999940395355224609375), 0.0) * _42915) + (fast::max((_16453 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _42917)) * _16449);
                    _43093 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7625, _16484), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _23635) * _23635) * fast::max((_16486 * _23442) + (_16386 * sqrt(((_16486 * _16486) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _16486) * _16449);
                    _43089++;
                    continue;
                }
                _43129 = _43130;
                _43092 = _43093;
            }
            else
            {
                _43129 = _16382;
                _43092 = _16423;
            }
            float2 _43090;
            if (_19103)
            {
                _43090 = _3819.sample(_3821, (((float2(_16386, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _43090 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _16386)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _16531 = (float3(0.02500000037252902984619140625) * _43090.x) + float3(_43090.y);
            float3 _16539 = _43092 + ((_16531 * _43057) * mix(1.0, _16327, 0.699999988079071044921875));
            _44070 = _16539;
            _43408 = (((_42911 * _42074) * _43129) * (float3(1.0) - _16531)) + _16539;
        }
        else
        {
            float3 _42135;
            do
            {
                if ((_4991._m3.x <= 0.0) || (_4991._m3.y <= 0.0))
                {
                    _42135 = _41275;
                    break;
                }
                float3 _24245 = dfdx(in.m_4165);
                float3 _24247 = dfdy(in.m_4165);
                float _24254 = fast::max(length(_24245), length(_24247)) * _4991._m3.y;
                float _24257 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _24254);
                if (_24257 <= 0.0)
                {
                    _42135 = _41275;
                    break;
                }
                float3 _24265 = in.m_4165 * _4991._m3.y;
                float3 _24376 = floor(_24265);
                float3 _24379 = _24265 - _24376;
                float3 _24387 = (_24379 * _24379) * (float3(3.0) - (_24379 * 2.0));
                uint3 _24586 = uint3(int3(_24376));
                uint _24599 = (((_24586.x * 1597334677u) ^ (_24586.y * 3812015801u)) ^ (_24586.z * 2798796415u)) * 1597334677u;
                float _24606 = float((_24599 ^ (_24599 >> uint(16))) & 65535u);
                float _24607 = _24606 * 1.525902189314365386962890625e-05;
                uint3 _24614 = uint3(int3(_24376 + float3(1.0, 0.0, 0.0)));
                uint _24627 = (((_24614.x * 1597334677u) ^ (_24614.y * 3812015801u)) ^ (_24614.z * 2798796415u)) * 1597334677u;
                float _24635 = float((_24627 ^ (_24627 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24642 = uint3(int3(_24376 + float3(0.0, 1.0, 0.0)));
                uint _24655 = (((_24642.x * 1597334677u) ^ (_24642.y * 3812015801u)) ^ (_24642.z * 2798796415u)) * 1597334677u;
                float _24663 = float((_24655 ^ (_24655 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24670 = uint3(int3(_24376 + float3(1.0, 1.0, 0.0)));
                uint _24683 = (((_24670.x * 1597334677u) ^ (_24670.y * 3812015801u)) ^ (_24670.z * 2798796415u)) * 1597334677u;
                float _24691 = float((_24683 ^ (_24683 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24698 = uint3(int3(_24376 + float3(0.0, 0.0, 1.0)));
                uint _24711 = (((_24698.x * 1597334677u) ^ (_24698.y * 3812015801u)) ^ (_24698.z * 2798796415u)) * 1597334677u;
                float _24719 = float((_24711 ^ (_24711 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24726 = uint3(int3(_24376 + float3(1.0, 0.0, 1.0)));
                uint _24739 = (((_24726.x * 1597334677u) ^ (_24726.y * 3812015801u)) ^ (_24726.z * 2798796415u)) * 1597334677u;
                float _24747 = float((_24739 ^ (_24739 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24754 = uint3(int3(_24376 + float3(0.0, 1.0, 1.0)));
                uint _24767 = (((_24754.x * 1597334677u) ^ (_24754.y * 3812015801u)) ^ (_24754.z * 2798796415u)) * 1597334677u;
                float _24775 = float((_24767 ^ (_24767 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24782 = uint3(int3(_24376 + float3(1.0)));
                uint _24795 = (((_24782.x * 1597334677u) ^ (_24782.y * 3812015801u)) ^ (_24782.z * 2798796415u)) * 1597334677u;
                float _24419 = _24635 - _24607;
                float _24422 = _24663 - _24607;
                float _24425 = _24719 - _24607;
                float _24428 = _24607 - _24635;
                float _24432 = (_24428 - _24663) + _24691;
                float _24439 = ((_24607 - _24663) - _24719) + _24775;
                float _24446 = (_24428 - _24719) + _24747;
                float _24462 = (((((((_24606 * (-1.525902189314365386962890625e-05)) + _24635) + _24663) - _24691) + _24719) - _24747) - _24775) + (float((_24795 ^ (_24795 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24466 = _24387.x;
                float _24471 = _24387.y;
                float _24476 = _24387.z;
                float _24482 = _24432 * _24466;
                float _24490 = _24439 * _24471;
                float _24498 = _24446 * _24476;
                float _24509 = (_24462 * _24466) * _24471;
                float _24513 = ((((((_24607 + (_24419 * _24466)) + (_24422 * _24471)) + (_24425 * _24476)) + (_24482 * _24471)) + (_24490 * _24476)) + (_24498 * _24466)) + (_24509 * _24476);
                float _24270 = 1.0 - _24513;
                float3 _24282 = (_24265 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _24836 = floor(_24282);
                float3 _24839 = _24282 - _24836;
                float3 _24847 = (_24839 * _24839) * (float3(3.0) - (_24839 * 2.0));
                uint3 _25046 = uint3(int3(_24836));
                uint _25059 = (((_25046.x * 1597334677u) ^ (_25046.y * 3812015801u)) ^ (_25046.z * 2798796415u)) * 1597334677u;
                float _25066 = float((_25059 ^ (_25059 >> uint(16))) & 65535u);
                float _25067 = _25066 * 1.525902189314365386962890625e-05;
                uint3 _25074 = uint3(int3(_24836 + float3(1.0, 0.0, 0.0)));
                uint _25087 = (((_25074.x * 1597334677u) ^ (_25074.y * 3812015801u)) ^ (_25074.z * 2798796415u)) * 1597334677u;
                float _25095 = float((_25087 ^ (_25087 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25102 = uint3(int3(_24836 + float3(0.0, 1.0, 0.0)));
                uint _25115 = (((_25102.x * 1597334677u) ^ (_25102.y * 3812015801u)) ^ (_25102.z * 2798796415u)) * 1597334677u;
                float _25123 = float((_25115 ^ (_25115 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25130 = uint3(int3(_24836 + float3(1.0, 1.0, 0.0)));
                uint _25143 = (((_25130.x * 1597334677u) ^ (_25130.y * 3812015801u)) ^ (_25130.z * 2798796415u)) * 1597334677u;
                float _25151 = float((_25143 ^ (_25143 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25158 = uint3(int3(_24836 + float3(0.0, 0.0, 1.0)));
                uint _25171 = (((_25158.x * 1597334677u) ^ (_25158.y * 3812015801u)) ^ (_25158.z * 2798796415u)) * 1597334677u;
                float _25179 = float((_25171 ^ (_25171 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25186 = uint3(int3(_24836 + float3(1.0, 0.0, 1.0)));
                uint _25199 = (((_25186.x * 1597334677u) ^ (_25186.y * 3812015801u)) ^ (_25186.z * 2798796415u)) * 1597334677u;
                float _25207 = float((_25199 ^ (_25199 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25214 = uint3(int3(_24836 + float3(0.0, 1.0, 1.0)));
                uint _25227 = (((_25214.x * 1597334677u) ^ (_25214.y * 3812015801u)) ^ (_25214.z * 2798796415u)) * 1597334677u;
                float _25235 = float((_25227 ^ (_25227 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _25242 = uint3(int3(_24836 + float3(1.0)));
                uint _25255 = (((_25242.x * 1597334677u) ^ (_25242.y * 3812015801u)) ^ (_25242.z * 2798796415u)) * 1597334677u;
                float _24888 = _25067 - _25095;
                float _24892 = (_24888 - _25123) + _25151;
                float _24899 = ((_25067 - _25123) - _25179) + _25235;
                float _24906 = (_24888 - _25179) + _25207;
                float _24922 = (((((((_25066 * (-1.525902189314365386962890625e-05)) + _25095) + _25123) - _25151) + _25179) - _25207) - _25235) + (float((_25255 ^ (_25255 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24926 = _24847.x;
                float _24931 = _24847.y;
                float _24936 = _24847.z;
                float3 _24299 = ((float4(_24513, ((_24379 * 6.0) * (float3(1.0) - _24379)) * float3(((_24419 + (_24432 * _24471)) + _24498) + ((_24462 * _24471) * _24476), ((_24422 + (_24439 * _24476)) + _24482) + ((_24462 * _24476) * _24466), ((_24425 + (_24446 * _24466)) + _24490) + _24509)).yzw * (((4.0 * _24270) * _24270) * _24270)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_44954, ((_24839 * 6.0) * (float3(1.0) - _24839)) * float3((((_25095 - _25067) + (_24892 * _24931)) + (_24906 * _24936)) + ((_24922 * _24931) * _24936), (((_25123 - _25067) + (_24899 * _24936)) + (_24892 * _24926)) + ((_24922 * _24936) * _24926), (((_25179 - _25067) + (_24906 * _24926)) + (_24899 * _24931)) + ((_24922 * _24926) * _24931))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _24254 * 2.900000095367431640625)))) * ((0.25 * _4991._m3.x) * _24257);
                float3 _24307 = dfdx(in.m_4749);
                float3 _24309 = dfdy(in.m_4749);
                float3 _24312 = cross(_24309, _41275);
                float _24318 = dot(_24307, _24312);
                float _24320 = abs(_24318);
                if (_24320 < 9.9999996826552253889678874634872e-21)
                {
                    _42135 = _41275;
                    break;
                }
                _42135 = fast::normalize((_41275 * _24320) - (((_24312 * dot(_24299, _24245)) + (cross(_41275, _24307) * dot(_24299, _24247))) * sign(_24318)));
                break;
            } while(false);
            float _23845 = fast::max(dot(_42135, _7625), 9.9999997473787516355514526367188e-05);
            float3 _23853 = mix(float3(0.0280000008642673492431640625), _42074, float3(_42134));
            float3 _23859 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4991._m0.w, float3(0.0), float3(1.0));
            bool _23862 = _4991._m0.w > 0.0;
            bool _23868;
            if (_23862)
            {
                _23868 = _4991._m1.x > 0.0;
            }
            else
            {
                _23868 = _23862;
            }
            bool _23875 = _23868 && (isunordered(_4991._m1.w, 0.5) || _4991._m1.w <= 0.5);
            float _42136;
            if (_23868)
            {
                _42136 = _4991._m1.y;
            }
            else
            {
                _42136 = 0.0;
            }
            bool _23885 = _42136 > 0.0;
            float _42137;
            if (_23875 || _23885)
            {
                _42137 = fast::clamp(length(fwidth(_7636)) / fast::max(length(fwidth(in.m_4749)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _42137 = 0.0;
            }
            float _23899 = fast::max(_42137, 2.0);
            spvUnsafeArray<float3, 2> _5243;
            spvUnsafeArray<float3, 2> _5250;
            spvUnsafeArray<float3, 2> _5256;
            spvUnsafeArray<float3, 2> _5263;
            if (_23875)
            {
                float3 _25276 = (_4991._m0.xyz * (_4991._m1.x * 0.5)) * _42137;
                for (int _42138 = 0; _42138 < 2; )
                {
                    float3 _25286 = _25276 * ((_42138 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _25289 = _25286 * 1.35562622547149658203125;
                    _5243[_42138] = cos(_25289);
                    _5250[_42138] = sin(_25289);
                    float3 _25299 = _25286 * 2.8569700717926025390625;
                    _5256[_42138] = cos(_25299);
                    _5263[_42138] = sin(_25299);
                    _42138++;
                    continue;
                }
            }
            float3 _42144;
            if (_23875)
            {
                _42144 = fast::normalize(mix(_42135, _7636, float3(_23859.x)));
            }
            else
            {
                _42144 = _42135;
            }
            float3 _42146;
            if (_23875)
            {
                _42146 = fast::normalize(mix(_42135, _7636, float3(_23859.y * 0.60000002384185791015625)));
            }
            else
            {
                _42146 = _42135;
            }
            float3 _42148;
            if (_23875)
            {
                _42148 = fast::normalize(mix(_42135, _7636, float3(_23859.z * 0.4000000059604644775390625)));
            }
            else
            {
                _42148 = _42135;
            }
            float _23952 = dot(_42146, _7618);
            float3 _23956 = float3(dot(_42144, _7618), _23952, dot(_42148, _7618));
            float3 _42151;
            if (_23875)
            {
                float3 _25321 = fast::clamp(_23956, float3(-1.0), float3(1.0));
                float3 _25328 = sqrt(fast::max(float3(1.0) - (_25321 * _25321), float3(0.0)));
                float3 _42150;
                _42150 = float3(0.0);
                for (int _42149 = 0; _42149 < 2; )
                {
                    _42150 += ((((fast::max(_25321, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_25321 * _5243[_42149]) - (_25328 * _5250[_42149]), float3(0.0)) + fast::max((_25321 * _5243[_42149]) + (_25328 * _5250[_42149]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_25321 * _5256[_42149]) - (_25328 * _5263[_42149]), float3(0.0)) + fast::max((_25321 * _5256[_42149]) + (_25328 * _5263[_42149]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_42149 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _42149++;
                    continue;
                }
                _42151 = mix(fast::max(_23956, float3(0.0)), _42150, _23859);
            }
            else
            {
                _42151 = float3(fast::max(_23952, 0.0));
            }
            float3 _23973 = (_42151 * _7680) * _42117;
            float3 _42158;
            do
            {
                float _25442 = fast::clamp(dot(_42135, _7618), 0.0, 1.0);
                if (_25442 <= 0.0)
                {
                    _42158 = float3(0.0);
                    break;
                }
                float _25450 = fast::clamp(dot(_42135, _7630), 0.0, 1.0);
                float _25461 = fast::clamp(_42133 * _4991._m2.x, 0.04500000178813934326171875, 1.0);
                float _25464 = _25461 * _25461;
                float _25524 = _25464 * _25464;
                float _25527 = _25450 * _25450;
                float _25531 = (_25527 * (_25524 - 1.0)) + 1.0;
                float _25549 = _23845 * _23845;
                float _25551 = 1.0 - _25524;
                float _25560 = _25442 * _25442;
                float _25472 = (_25524 / ((3.1415927410125732421875 * _25531) * _25531)) * (0.5 / fast::max((_25442 * sqrt((_25549 * _25551) + _25524)) + (_23845 * sqrt((_25560 * _25551) + _25524)), 9.9999997473787516355514526367188e-06));
                float _42157;
                if (_4991._m2.w > 0.5)
                {
                    float _25481 = fast::clamp(_42133 * _4991._m2.y, 0.04500000178813934326171875, 1.0);
                    float _25484 = _25481 * _25481;
                    float _25579 = _25484 * _25484;
                    float _25586 = (_25527 * (_25579 - 1.0)) + 1.0;
                    float _25606 = 1.0 - _25579;
                    _42157 = mix(_25472, (_25579 / ((3.1415927410125732421875 * _25586) * _25586)) * (0.5 / fast::max((_25442 * sqrt((_25549 * _25606) + _25579)) + (_23845 * sqrt((_25560 * _25606) + _25579)), 9.9999997473787516355514526367188e-06)), _4991._m2.z);
                }
                else
                {
                    _42157 = _25472;
                }
                _42158 = (_23853 + ((float3(1.0) - _23853) * powr(1.0 - fast::clamp(dot(_7625, _7630), 0.0, 1.0), 5.0))) * ((_42157 * 3.1415927410125732421875) * _25442);
                break;
            } while(false);
            float3 _23986 = (_42158 * _7680) * _42117;
            bool _23997;
            if (_23885)
            {
                _23997 = dot(_7636, _7618) < 0.100000001490116119384765625;
            }
            else
            {
                _23997 = _23885;
            }
            bool _24003;
            if (_23997)
            {
                _24003 = _487._m4.w > 0.0;
            }
            else
            {
                _24003 = _23997;
            }
            float3 _42458;
            if (_24003)
            {
                float3 _42239;
                if (_7641)
                {
                    float3 _42238;
                    do
                    {
                        int _25655 = int(_487._m21.x);
                        if ((_487._m5.w < 0.5) || (_25655 == 0))
                        {
                            float _25763 = (1200.0 / _23899) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _25770 = (-_25763) * _25763;
                            _42238 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25770 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25770 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25770 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25770 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25770 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25770 * 0.13495276868343353271484375));
                            break;
                        }
                        float _25674 = dot(_487._m20.xyz, in.m_4749) + _487._m20.w;
                        int _42163;
                        _42163 = 0;
                        for (;;)
                        {
                            bool _25680 = _42163 < (_25655 - 1);
                            bool _25688;
                            if (_25680)
                            {
                                _25688 = _25674 > _487._m16[_42163];
                            }
                            else
                            {
                                _25688 = _25680;
                            }
                            if (_25688)
                            {
                                _42163++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_25674 > _487._m16[_42163])
                        {
                            float _25808 = (1200.0 / _23899) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _25815 = (-_25808) * _25808;
                            _42238 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25815 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25815 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25815 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25815 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25815 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25815 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _25860;
                        float3 _25712 = in.m_4749 - (_7636 * fast::max(_487._m18[_42163] * 2.0, 0.0040000001899898052215576171875));
                        float _42182;
                        do
                        {
                            _25860 = _487._m14[_42163];
                            float4 _25866 = _25860 * float4(_25712 + (_7618 * 0.0199999995529651641845703125), 1.0);
                            float _25869 = _25866.x;
                            bool _25870 = _25869 < 0.0;
                            bool _25877;
                            if (!_25870)
                            {
                                _25877 = _25869 > 1.0;
                            }
                            else
                            {
                                _25877 = _25870;
                            }
                            bool _25884;
                            if (!_25877)
                            {
                                _25884 = _25866.y < 0.0;
                            }
                            else
                            {
                                _25884 = _25877;
                            }
                            bool _25891;
                            if (!_25884)
                            {
                                _25891 = _25866.y > 1.0;
                            }
                            else
                            {
                                _25891 = _25884;
                            }
                            if (_25891)
                            {
                                _42182 = 1.0;
                                break;
                            }
                            float _25928;
                            float2 _25904 = float2(float(_42163 & 1), float(_42163 >> 1)) * _487._m23.xy;
                            float _25907 = fast::min(_25866.z, 1.0);
                            float _42165;
                            do
                            {
                                _25928 = _487._m25.z;
                                if (_25928 <= 0.0)
                                {
                                    _42165 = _487._m22.z;
                                    break;
                                }
                                _42165 = fast::max(_487._m25.w * (length(float3(_25860[0].x, _25860[1].x, _25860[2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25978 = _25904 + (_25866.xy * _487._m23.xy);
                            float2 _25991 = _487._m22.xy * 0.5;
                            float4 _26004 = float4(_25904 + _25991, (_25904 + _487._m23.xy) - _25991);
                            float _42180;
                            do
                            {
                                int _26021 = int(_25928);
                                if (_26021 > 0)
                                {
                                    float2 _26055 = _487._m22.xy * _42165;
                                    float _26057 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26065 = 1.0 / float(_26021);
                                    float _42178;
                                    float _42179;
                                    float2 _42181;
                                    _42181 = float2(cos(_26057), sin(_26057));
                                    _42179 = 0.0;
                                    _42178 = 0.0;
                                    for (int _42177 = 0; _42177 < _26021; )
                                    {
                                        float _26076 = (float(_42177) + 0.5) * _26065;
                                        float2 _26080 = _42181 * sqrt(_26076);
                                        float _26083 = 1.0 - (0.5 * _26076);
                                        _42181 = float2((_42181.x * (-0.7373688220977783203125)) - (_42181.y * 0.675490319728851318359375), (_42181.x * 0.675490319728851318359375) + (_42181.y * (-0.7373688220977783203125)));
                                        _42179 += _26083;
                                        _42178 += (_26083 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_25978 + (_26080 * _26055), _26004.xy, _26004.zw), _25907).xy, _25907));
                                        _42177++;
                                        continue;
                                    }
                                    _42180 = _42178 / _42179;
                                    break;
                                }
                                float _42176;
                                do
                                {
                                    int _26169 = int(_487._m22.z);
                                    if (_26169 <= 0)
                                    {
                                        _42176 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_25978, _26004.xy, _26004.zw), _25907).xy, _25907);
                                        break;
                                    }
                                    float2 _26192 = (_25978 / _487._m22.xy) + float2(0.5);
                                    float2 _26193 = floor(_26192);
                                    float2 _26198 = _26192 - _26193;
                                    float2 _26201 = _26193 - float2(0.5);
                                    bool _26205 = _26169 == 1;
                                    spvUnsafeArray<float2, 3> _26153;
                                    spvUnsafeArray<float2, 3> _26154;
                                    if (_26205)
                                    {
                                        float2 _26208 = _26198 * 2.0;
                                        _26153[0] = float2(3.0) - _26208;
                                        _26153[1] = float2(1.0) + _26208;
                                        _26154[0] = ((float2(2.0) - _26198) / _26153[0]) - float2(1.0);
                                        _26154[1] = (_26198 / _26153[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _26235 = _26198 * 3.0;
                                        _26153[0] = float2(4.0) - _26235;
                                        _26153[1] = float2(7.0);
                                        _26153[2] = float2(1.0) + _26235;
                                        _26154[0] = ((float2(3.0) - (_26198 * 2.0)) / _26153[0]) - float2(2.0);
                                        _26154[1] = (float2(3.0) + _26198) / _26153[1];
                                        _26154[2] = (_26198 / _26153[2]) + float2(2.0);
                                    }
                                    int _44985 = _26205 ? 2 : 3;
                                    int _42166;
                                    float _42169;
                                    _42169 = 0.0;
                                    _42166 = 0;
                                    float _42175;
                                    for (; _42166 < _44985; _42169 = _42175, _42166++)
                                    {
                                        _42175 = _42169;
                                        for (int _42172 = 0; _42172 < _44985; )
                                        {
                                            _42175 += ((_26153[_42172].x * _26153[_42166].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_26201 + float2(_26154[_42172].x, _26154[_42166].y)), _26004.xy, _26004.zw), _25907).xy, _25907));
                                            _42172++;
                                            continue;
                                        }
                                    }
                                    _42176 = _42169 * (_26205 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42180 = _42176;
                                break;
                            } while(false);
                            _42182 = _42180;
                            break;
                        } while(false);
                        if (_42182 <= 0.0)
                        {
                            _42238 = float3(0.0);
                            break;
                        }
                        float3 _42184;
                        float3 _42185;
                        _42185 = float3(1.0);
                        _42184 = float3(0.0);
                        float3 _25746;
                        float3 _26373;
                        spvUnsafeArray<float2, 3> _26682;
                        spvUnsafeArray<float2, 3> _26683;
                        for (int _42183 = 0; _42183 < 4; _42185 = _26373, _42184 = _25746, _42183++)
                        {
                            float _26337 = (_5096[_42183] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _26344 = (-_26337) * _26337;
                            _26373 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26344 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26344 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26344 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26344 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26344 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26344 * 0.13495276868343353271484375));
                            float _42215;
                            do
                            {
                                float4 _26395 = _25860 * float4(_25712 + (_7618 * _5096[_42183]), 1.0);
                                float _26398 = _26395.x;
                                bool _26399 = _26398 < 0.0;
                                bool _26406;
                                if (!_26399)
                                {
                                    _26406 = _26398 > 1.0;
                                }
                                else
                                {
                                    _26406 = _26399;
                                }
                                bool _26413;
                                if (!_26406)
                                {
                                    _26413 = _26395.y < 0.0;
                                }
                                else
                                {
                                    _26413 = _26406;
                                }
                                bool _26420;
                                if (!_26413)
                                {
                                    _26420 = _26395.y > 1.0;
                                }
                                else
                                {
                                    _26420 = _26413;
                                }
                                if (_26420)
                                {
                                    _42215 = 1.0;
                                    break;
                                }
                                float _26457;
                                float2 _26433 = float2(float(_42163 & 1), float(_42163 >> 1)) * _487._m23.xy;
                                float _26436 = fast::min(_26395.z, 1.0);
                                float _42198;
                                do
                                {
                                    _26457 = _487._m25.z;
                                    if (_26457 <= 0.0)
                                    {
                                        _42198 = _487._m22.z;
                                        break;
                                    }
                                    _42198 = fast::max(_487._m25.w * (length(float3(_25860[0].x, _25860[1].x, _25860[2].x)) / length(float3(_487._m14[0][0].x, _487._m14[0][1].x, _487._m14[0][2].x))), fast::min(_487._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _26507 = _26433 + (_26395.xy * _487._m23.xy);
                                float2 _26520 = _487._m22.xy * 0.5;
                                float4 _26533 = float4(_26433 + _26520, (_26433 + _487._m23.xy) - _26520);
                                float _42213;
                                do
                                {
                                    int _26550 = int(_26457);
                                    if (_26550 > 0)
                                    {
                                        float2 _26584 = _487._m22.xy * _42198;
                                        float _26586 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26594 = 1.0 / float(_26550);
                                        float _42211;
                                        float _42212;
                                        float2 _42214;
                                        _42214 = float2(cos(_26586), sin(_26586));
                                        _42212 = 0.0;
                                        _42211 = 0.0;
                                        for (int _42210 = 0; _42210 < _26550; )
                                        {
                                            float _26605 = (float(_42210) + 0.5) * _26594;
                                            float _26612 = 1.0 - (0.5 * _26605);
                                            float2 _26622 = fast::clamp(_26507 + ((_42214 * sqrt(_26605)) * _26584), _26533.xy, _26533.zw);
                                            _42214 = float2((_42214.x * (-0.7373688220977783203125)) - (_42214.y * 0.675490319728851318359375), (_42214.x * 0.675490319728851318359375) + (_42214.y * (-0.7373688220977783203125)));
                                            _42212 += _26612;
                                            _42211 += (_26612 * spvDepthCast(_507).sample_compare(_507Smplr, float3(_26622, _26436).xy, _26436));
                                            _42210++;
                                            continue;
                                        }
                                        _42213 = _42211 / _42212;
                                        break;
                                    }
                                    float _42209;
                                    do
                                    {
                                        int _26698 = int(_487._m22.z);
                                        if (_26698 <= 0)
                                        {
                                            _42209 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_26507, _26533.xy, _26533.zw), _26436).xy, _26436);
                                            break;
                                        }
                                        float2 _26721 = (_26507 / _487._m22.xy) + float2(0.5);
                                        float2 _26722 = floor(_26721);
                                        float2 _26727 = _26721 - _26722;
                                        float2 _26730 = _26722 - float2(0.5);
                                        bool _26734 = _26698 == 1;
                                        if (_26734)
                                        {
                                            float2 _26737 = _26727 * 2.0;
                                            _26682[0] = float2(3.0) - _26737;
                                            _26682[1] = float2(1.0) + _26737;
                                            _26683[0] = ((float2(2.0) - _26727) / _26682[0]) - float2(1.0);
                                            _26683[1] = (_26727 / _26682[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26764 = _26727 * 3.0;
                                            _26682[0] = float2(4.0) - _26764;
                                            _26682[1] = float2(7.0);
                                            _26682[2] = float2(1.0) + _26764;
                                            _26683[0] = ((float2(3.0) - (_26727 * 2.0)) / _26682[0]) - float2(2.0);
                                            _26683[1] = (float2(3.0) + _26727) / _26682[1];
                                            _26683[2] = (_26727 / _26682[2]) + float2(2.0);
                                        }
                                        int _44987 = _26734 ? 2 : 3;
                                        int _42199;
                                        float _42202;
                                        _42202 = 0.0;
                                        _42199 = 0;
                                        float _42208;
                                        for (; _42199 < _44987; _42202 = _42208, _42199++)
                                        {
                                            _42208 = _42202;
                                            for (int _42205 = 0; _42205 < _44987; )
                                            {
                                                _42208 += ((_26682[_42205].x * _26682[_42199].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_26730 + float2(_26683[_42205].x, _26683[_42199].y)), _26533.xy, _26533.zw), _26436).xy, _26436));
                                                _42205++;
                                                continue;
                                            }
                                        }
                                        _42209 = _42202 * (_26734 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _42213 = _42209;
                                    break;
                                } while(false);
                                _42215 = _42213;
                                break;
                            } while(false);
                            _25746 = _42184 + ((_42185 - _26373) * _42215);
                        }
                        _42238 = _42184;
                        break;
                    } while(false);
                    _42239 = _42238;
                }
                else
                {
                    float _26866 = (1200.0 / _23899) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                    float _26873 = (-_26866) * _26866;
                    _42239 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26873 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26873 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26873 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26873 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26873 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26873 * 0.13495276868343353271484375));
                }
                float _24020 = dot(_7636, _7618);
                _42458 = _23973 + ((_42239 * _7680) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _24020) * fast::clamp(0.300000011920928955078125 - _24020, 0.0, 1.0)) * _42136) * 2.0));
            }
            else
            {
                _42458 = _23973;
            }
            float3 _42457;
            float3 _42492;
            if (_487._m13.w > 0.5)
            {
                float2 _26938 = fast::clamp(floor(gl_FragCoord.xy * _487._m12.xy), float2(0.0), _487._m13.xy - float2(1.0));
                uint _26966 = uint((((fast::clamp(floor((log2(fast::max(dot(_487._m11.xyz, in.m_4749) + _487._m11.w, 9.9999999747524270787835121154785e-07)) * _487._m12.z) + _487._m12.w), 0.0, _487._m13.z - 1.0) * _487._m13.y) + _26938.y) * _487._m13.x) + _26938.x);
                uint _26968 = _26966 >> uint(2);
                uint _26970 = _26966 & 3u;
                uint _26974 = _4876._m0[_26968][_26970] & 65535u;
                uint _26976 = _4876._m0[_26968][_26970] >> uint(16);
                float3 _42459;
                float3 _42523;
                _42523 = _23986;
                _42459 = _42458;
                float3 _24106;
                spvUnsafeArray<float2, 3> _27540;
                spvUnsafeArray<float2, 3> _27541;
                spvUnsafeArray<float2, 3> _27903;
                spvUnsafeArray<float2, 3> _27904;
                spvUnsafeArray<float2, 3> _29007;
                spvUnsafeArray<float2, 3> _29008;
                spvUnsafeArray<float2, 3> _29370;
                spvUnsafeArray<float2, 3> _29371;
                spvUnsafeArray<float2, 3> _30070;
                spvUnsafeArray<float2, 3> _30071;
                spvUnsafeArray<float2, 3> _30433;
                spvUnsafeArray<float2, 3> _30434;
                float3 _44624;
                for (uint _42271 = _26974; _42271 < (_26974 + _26976); _42523 = _24106, _42459 = _44624, _42271++)
                {
                    uint _26982 = _42271 / 3u;
                    uint _26995 = (_4897._m0[_26982 >> uint(2)][_26982 & 3u] >> ((_42271 - (_26982 * 3u)) * 10u)) & 1023u;
                    float3 _27012 = _4742._m0[_26995].xyz - in.m_4749;
                    float _27015 = dot(_27012, _27012);
                    float _27019 = _27015 * _4742._m0[_26995].w;
                    float _27024 = fast::clamp(1.0 - (_27019 * _27019), 0.0, 1.0);
                    float3 _27029 = _27012 * rsqrt(fast::max(_27015, 9.9999999392252902907785028219223e-09));
                    float _27047 = fast::clamp((dot(-_27029, _4784._m0[_26995].xyz) * _4776._m0[_26995].w) + _4784._m0[_26995].w, 0.0, 1.0);
                    float3 _27060 = _4776._m0[_26995].xyz * ((((_27024 * _27024) * _27047) * _27047) / fast::max(_27015, 9.9999997473787516355514526367188e-05));
                    float _42587;
                    if (_7641)
                    {
                        float _42586;
                        do
                        {
                            uint _27098 = uint(_487._m21.z);
                            if (_26995 < _27098)
                            {
                                float _27120 = _487._m26[_26995].z * fast::max((_487._m15[_26995] * float4(in.m_4749, 1.0)).w, 0.0);
                                float4 _27144 = _487._m15[_26995] * float4((in.m_4749 + (_7636 * (_27120 * _487._m25.x))) + (_27029 * (_27120 * _487._m25.y)), 1.0);
                                float _27146 = _27144.w;
                                if (_27146 <= 0.0)
                                {
                                    _42586 = 1.0;
                                    break;
                                }
                                float3 _27155 = _27144.xyz / float3(_27146);
                                float _27157 = _27155.x;
                                bool _27158 = _27157 < 0.0;
                                bool _27165;
                                if (!_27158)
                                {
                                    _27165 = _27157 > 1.0;
                                }
                                else
                                {
                                    _27165 = _27158;
                                }
                                bool _27172;
                                if (!_27165)
                                {
                                    _27172 = _27155.y < 0.0;
                                }
                                else
                                {
                                    _27172 = _27165;
                                }
                                bool _27179;
                                if (!_27172)
                                {
                                    _27179 = _27155.y > 1.0;
                                }
                                else
                                {
                                    _27179 = _27172;
                                }
                                bool _27186;
                                if (!_27179)
                                {
                                    _27186 = _27155.z > 1.0;
                                }
                                else
                                {
                                    _27186 = _27179;
                                }
                                if (_27186)
                                {
                                    _42586 = 1.0;
                                    break;
                                }
                                float _27192 = _27155.z;
                                float2 _27365 = _487._m26[_26995].xy + (_27155.xy * _487._m23.zw);
                                float2 _27378 = _487._m22.xy * 0.5;
                                float4 _27391 = float4(_487._m26[_26995].xy + _27378, (_487._m26[_26995].xy + _487._m23.zw) - _27378);
                                float _42584;
                                do
                                {
                                    int _27408 = int(_487._m25.z);
                                    if (_27408 > 0)
                                    {
                                        float2 _27442 = _487._m22.xy * _487._m25.w;
                                        float _27444 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _27452 = 1.0 / float(_27408);
                                        float _42582;
                                        float _42583;
                                        float2 _42585;
                                        _42585 = float2(cos(_27444), sin(_27444));
                                        _42583 = 0.0;
                                        _42582 = 0.0;
                                        for (int _42581 = 0; _42581 < _27408; )
                                        {
                                            float _27463 = (float(_42581) + 0.5) * _27452;
                                            float2 _27467 = _42585 * sqrt(_27463);
                                            float _27470 = 1.0 - (0.5 * _27463);
                                            _42585 = float2((_42585.x * (-0.7373688220977783203125)) - (_42585.y * 0.675490319728851318359375), (_42585.x * 0.675490319728851318359375) + (_42585.y * (-0.7373688220977783203125)));
                                            _42583 += _27470;
                                            _42582 += (_27470 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27365 + (_27467 * _27442), _27391.xy, _27391.zw), _27192).xy, _27192));
                                            _42581++;
                                            continue;
                                        }
                                        _42584 = _42582 / _42583;
                                        break;
                                    }
                                    float _42580;
                                    do
                                    {
                                        int _27556 = int(_487._m22.z);
                                        if (_27556 <= 0)
                                        {
                                            float2 _27566 = fast::clamp(_27365, _27391.xy, _27391.zw);
                                            _42580 = spvDepthCast(_507).sample_compare(_507Smplr, float3(_27566, _27192).xy, _27192);
                                            break;
                                        }
                                        float2 _27579 = (_27365 / _487._m22.xy) + float2(0.5);
                                        float2 _27580 = floor(_27579);
                                        float2 _27585 = _27579 - _27580;
                                        float2 _27588 = _27580 - float2(0.5);
                                        bool _27592 = _27556 == 1;
                                        if (_27592)
                                        {
                                            float2 _27595 = _27585 * 2.0;
                                            _27540[0] = float2(3.0) - _27595;
                                            _27540[1] = float2(1.0) + _27595;
                                            _27541[0] = ((float2(2.0) - _27585) / _27540[0]) - float2(1.0);
                                            _27541[1] = (_27585 / _27540[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _27622 = _27585 * 3.0;
                                            _27540[0] = float2(4.0) - _27622;
                                            _27540[1] = float2(7.0);
                                            _27540[2] = float2(1.0) + _27622;
                                            _27541[0] = ((float2(3.0) - (_27585 * 2.0)) / _27540[0]) - float2(2.0);
                                            _27541[1] = (float2(3.0) + _27585) / _27540[1];
                                            _27541[2] = (_27585 / _27540[2]) + float2(2.0);
                                        }
                                        int _44989 = _27592 ? 2 : 3;
                                        int _42570;
                                        float _42573;
                                        _42573 = 0.0;
                                        _42570 = 0;
                                        float _42579;
                                        for (; _42570 < _44989; _42573 = _42579, _42570++)
                                        {
                                            _42579 = _42573;
                                            for (int _42576 = 0; _42576 < _44989; )
                                            {
                                                _42579 += ((_27540[_42576].x * _27540[_42570].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_27588 + float2(_27541[_42576].x, _27541[_42570].y)), _27391.xy, _27391.zw), _27192).xy, _27192));
                                                _42576++;
                                                continue;
                                            }
                                        }
                                        _42580 = _42573 * (_27592 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _42584 = _42580;
                                    break;
                                } while(false);
                                _42586 = _42584;
                                break;
                            }
                            uint _27204 = _26995 - _27098;
                            if (_27204 >= uint(_487._m21.w))
                            {
                                _42586 = 1.0;
                                break;
                            }
                            float _27225 = _487._m27[_27204].w * length(in.m_4749 - _487._m27[_27204].xyz);
                            float3 _27243 = ((in.m_4749 + (_7636 * (_27225 * _487._m25.x))) + (_27029 * (_27225 * _487._m25.y))) - _487._m27[_27204].xyz;
                            float3 _27245 = abs(_27243);
                            float _27247 = _27245.x;
                            float _27249 = _27245.y;
                            bool _27250 = _27247 >= _27249;
                            bool _27258;
                            if (_27250)
                            {
                                _27258 = _27247 >= _27245.z;
                            }
                            else
                            {
                                _27258 = _27250;
                            }
                            float _42550;
                            int _42552;
                            if (_27258)
                            {
                                _42552 = (_27243.x > 0.0) ? 0 : 1;
                                _42550 = _27247;
                            }
                            else
                            {
                                float _27270 = _27245.z;
                                bool _27271 = _27249 >= _27270;
                                int _42553;
                                if (_27271)
                                {
                                    _42553 = (_27243.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _42553 = (_27243.z > 0.0) ? 4 : 5;
                                }
                                _42552 = _42553;
                                _42550 = _27271 ? _27249 : _27270;
                            }
                            if (_42550 <= 0.0)
                            {
                                _42586 = 1.0;
                                break;
                            }
                            float2 _27308 = float2(dot(_27243, _1478[_42552]), dot(_27243, _1487[_42552])) / float2(_42550 * _487._m24.z);
                            float _27315 = _487._m28[_27204].z + (_487._m28[_27204].w / _42550);
                            if (_27315 > 1.0)
                            {
                                _42586 = 1.0;
                                break;
                            }
                            float2 _27333 = _487._m28[_27204].xy + (float2(float(spvSMod(_42552, 3)), float(_42552 / 3)) * _487._m24.xy);
                            float2 _27728 = _27333 + (float2(0.5 + (0.5 * _27308.x), 0.5 - (0.5 * _27308.y)) * _487._m24.xy);
                            float2 _27741 = _487._m22.xy * 0.5;
                            float4 _27754 = float4(_27333 + _27741, (_27333 + _487._m24.xy) - _27741);
                            float _42568;
                            do
                            {
                                int _27771 = int(_487._m25.z);
                                if (_27771 > 0)
                                {
                                    float2 _27805 = _487._m22.xy * _487._m25.w;
                                    float _27807 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _27815 = 1.0 / float(_27771);
                                    float _42566;
                                    float _42567;
                                    float2 _42569;
                                    _42569 = float2(cos(_27807), sin(_27807));
                                    _42567 = 0.0;
                                    _42566 = 0.0;
                                    for (int _42565 = 0; _42565 < _27771; )
                                    {
                                        float _27826 = (float(_42565) + 0.5) * _27815;
                                        float2 _27830 = _42569 * sqrt(_27826);
                                        float _27833 = 1.0 - (0.5 * _27826);
                                        _42569 = float2((_42569.x * (-0.7373688220977783203125)) - (_42569.y * 0.675490319728851318359375), (_42569.x * 0.675490319728851318359375) + (_42569.y * (-0.7373688220977783203125)));
                                        _42567 += _27833;
                                        _42566 += (_27833 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27728 + (_27830 * _27805), _27754.xy, _27754.zw), _27315).xy, _27315));
                                        _42565++;
                                        continue;
                                    }
                                    _42568 = _42566 / _42567;
                                    break;
                                }
                                float _42564;
                                do
                                {
                                    int _27919 = int(_487._m22.z);
                                    if (_27919 <= 0)
                                    {
                                        _42564 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_27728, _27754.xy, _27754.zw), _27315).xy, _27315);
                                        break;
                                    }
                                    float2 _27942 = (_27728 / _487._m22.xy) + float2(0.5);
                                    float2 _27943 = floor(_27942);
                                    float2 _27948 = _27942 - _27943;
                                    float2 _27951 = _27943 - float2(0.5);
                                    bool _27955 = _27919 == 1;
                                    if (_27955)
                                    {
                                        float2 _27958 = _27948 * 2.0;
                                        _27903[0] = float2(3.0) - _27958;
                                        _27903[1] = float2(1.0) + _27958;
                                        _27904[0] = ((float2(2.0) - _27948) / _27903[0]) - float2(1.0);
                                        _27904[1] = (_27948 / _27903[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27985 = _27948 * 3.0;
                                        _27903[0] = float2(4.0) - _27985;
                                        _27903[1] = float2(7.0);
                                        _27903[2] = float2(1.0) + _27985;
                                        _27904[0] = ((float2(3.0) - (_27948 * 2.0)) / _27903[0]) - float2(2.0);
                                        _27904[1] = (float2(3.0) + _27948) / _27903[1];
                                        _27904[2] = (_27948 / _27903[2]) + float2(2.0);
                                    }
                                    int _44992 = _27955 ? 2 : 3;
                                    int _42554;
                                    float _42557;
                                    _42557 = 0.0;
                                    _42554 = 0;
                                    float _42563;
                                    for (; _42554 < _44992; _42557 = _42563, _42554++)
                                    {
                                        _42563 = _42557;
                                        for (int _42560 = 0; _42560 < _44992; )
                                        {
                                            _42563 += ((_27903[_42560].x * _27903[_42554].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_27951 + float2(_27904[_42560].x, _27904[_42554].y)), _27754.xy, _27754.zw), _27315).xy, _27315));
                                            _42560++;
                                            continue;
                                        }
                                    }
                                    _42564 = _42557 * (_27955 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42568 = _42564;
                                break;
                            } while(false);
                            _42586 = _42568;
                            break;
                        } while(false);
                        _42587 = _42586;
                    }
                    else
                    {
                        _42587 = 1.0;
                    }
                    float _24070 = dot(_42146, _27029);
                    float3 _24074 = float3(dot(_42144, _27029), _24070, dot(_42148, _27029));
                    float3 _42590;
                    if (_23875)
                    {
                        float3 _28089 = fast::clamp(_24074, float3(-1.0), float3(1.0));
                        float3 _28096 = sqrt(fast::max(float3(1.0) - (_28089 * _28089), float3(0.0)));
                        float3 _42589;
                        _42589 = float3(0.0);
                        for (int _42588 = 0; _42588 < 2; )
                        {
                            _42589 += ((((fast::max(_28089, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_28089 * _5243[_42588]) - (_28096 * _5250[_42588]), float3(0.0)) + fast::max((_28089 * _5243[_42588]) + (_28096 * _5250[_42588]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_28089 * _5256[_42588]) - (_28096 * _5263[_42588]), float3(0.0)) + fast::max((_28089 * _5256[_42588]) + (_28096 * _5263[_42588]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_42588 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _42588++;
                            continue;
                        }
                        _42590 = mix(fast::max(_24074, float3(0.0)), _42589, _23859);
                    }
                    else
                    {
                        _42590 = float3(fast::max(_24070, 0.0));
                    }
                    float3 _24093 = _42459 + ((_42590 * _27060) * _42587);
                    float3 _42638;
                    do
                    {
                        float3 _28206 = fast::normalize(_27029 + _7625);
                        float _28210 = fast::clamp(dot(_42135, _27029), 0.0, 1.0);
                        if (_28210 <= 0.0)
                        {
                            _42638 = float3(0.0);
                            break;
                        }
                        float _28218 = fast::clamp(dot(_42135, _28206), 0.0, 1.0);
                        float _28229 = fast::clamp(_42133 * _4991._m2.x, 0.04500000178813934326171875, 1.0);
                        float _28232 = _28229 * _28229;
                        float _28292 = _28232 * _28232;
                        float _28295 = _28218 * _28218;
                        float _28299 = (_28295 * (_28292 - 1.0)) + 1.0;
                        float _28317 = _23845 * _23845;
                        float _28319 = 1.0 - _28292;
                        float _28328 = _28210 * _28210;
                        float _28240 = (_28292 / ((3.1415927410125732421875 * _28299) * _28299)) * (0.5 / fast::max((_28210 * sqrt((_28317 * _28319) + _28292)) + (_23845 * sqrt((_28328 * _28319) + _28292)), 9.9999997473787516355514526367188e-06));
                        float _42637;
                        if (_4991._m2.w > 0.5)
                        {
                            float _28249 = fast::clamp(_42133 * _4991._m2.y, 0.04500000178813934326171875, 1.0);
                            float _28252 = _28249 * _28249;
                            float _28347 = _28252 * _28252;
                            float _28354 = (_28295 * (_28347 - 1.0)) + 1.0;
                            float _28374 = 1.0 - _28347;
                            _42637 = mix(_28240, (_28347 / ((3.1415927410125732421875 * _28354) * _28354)) * (0.5 / fast::max((_28210 * sqrt((_28317 * _28374) + _28347)) + (_23845 * sqrt((_28328 * _28374) + _28347)), 9.9999997473787516355514526367188e-06)), _4991._m2.z);
                        }
                        else
                        {
                            _42637 = _28240;
                        }
                        _42638 = (_23853 + ((float3(1.0) - _23853) * powr(1.0 - fast::clamp(dot(_7625, _28206), 0.0, 1.0), 5.0))) * ((_42637 * 3.1415927410125732421875) * _28210);
                        break;
                    } while(false);
                    _24106 = _42523 + ((_42638 * _27060) * _42587);
                    bool _24115;
                    if (_23885)
                    {
                        _24115 = dot(_7636, _27029) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _24115 = _23885;
                    }
                    if (_24115)
                    {
                        float3 _42782;
                        if (_7641)
                        {
                            float3 _42781;
                            do
                            {
                                if (_26995 >= uint(_487._m21.z + _487._m21.w))
                                {
                                    float _28491 = (1200.0 / _23899) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                                    float _28498 = (-_28491) * _28491;
                                    _42781 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28498 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28498 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28498 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28498 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28498 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28498 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _28565;
                                bool _28568;
                                float3 _28436 = in.m_4749 - (_7636 * 0.0040000001899898052215576171875);
                                float3 _28440 = _28436 + (_27029 * 0.0199999995529651641845703125);
                                float _42700;
                                do
                                {
                                    _28565 = uint(_487._m21.z);
                                    _28568 = _26995 < _28565;
                                    if (_28568)
                                    {
                                        float _28587 = _487._m26[_26995].z * fast::max((_487._m15[_26995] * float4(_28440, 1.0)).w, 0.0);
                                        float4 _28611 = _487._m15[_26995] * float4((_28440 + (_7636 * (_28587 * _487._m25.x))) + (_27029 * (_28587 * _487._m25.y)), 1.0);
                                        float _28613 = _28611.w;
                                        if (_28613 <= 0.0)
                                        {
                                            _42700 = 1.0;
                                            break;
                                        }
                                        float3 _28622 = _28611.xyz / float3(_28613);
                                        float _28624 = _28622.x;
                                        bool _28625 = _28624 < 0.0;
                                        bool _28632;
                                        if (!_28625)
                                        {
                                            _28632 = _28624 > 1.0;
                                        }
                                        else
                                        {
                                            _28632 = _28625;
                                        }
                                        bool _28639;
                                        if (!_28632)
                                        {
                                            _28639 = _28622.y < 0.0;
                                        }
                                        else
                                        {
                                            _28639 = _28632;
                                        }
                                        bool _28646;
                                        if (!_28639)
                                        {
                                            _28646 = _28622.y > 1.0;
                                        }
                                        else
                                        {
                                            _28646 = _28639;
                                        }
                                        bool _28653;
                                        if (!_28646)
                                        {
                                            _28653 = _28622.z > 1.0;
                                        }
                                        else
                                        {
                                            _28653 = _28646;
                                        }
                                        if (_28653)
                                        {
                                            _42700 = 1.0;
                                            break;
                                        }
                                        float _28659 = _28622.z;
                                        float2 _28832 = _487._m26[_26995].xy + (_28622.xy * _487._m23.zw);
                                        float2 _28845 = _487._m22.xy * 0.5;
                                        float4 _28858 = float4(_487._m26[_26995].xy + _28845, (_487._m26[_26995].xy + _487._m23.zw) - _28845);
                                        float _42698;
                                        do
                                        {
                                            int _28875 = int(_487._m25.z);
                                            if (_28875 > 0)
                                            {
                                                float2 _28909 = _487._m22.xy * _487._m25.w;
                                                float _28911 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28919 = 1.0 / float(_28875);
                                                float _42696;
                                                float _42697;
                                                float2 _42699;
                                                _42699 = float2(cos(_28911), sin(_28911));
                                                _42697 = 0.0;
                                                _42696 = 0.0;
                                                for (int _42695 = 0; _42695 < _28875; )
                                                {
                                                    float _28930 = (float(_42695) + 0.5) * _28919;
                                                    float2 _28934 = _42699 * sqrt(_28930);
                                                    float _28937 = 1.0 - (0.5 * _28930);
                                                    _42699 = float2((_42699.x * (-0.7373688220977783203125)) - (_42699.y * 0.675490319728851318359375), (_42699.x * 0.675490319728851318359375) + (_42699.y * (-0.7373688220977783203125)));
                                                    _42697 += _28937;
                                                    _42696 += (_28937 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_28832 + (_28934 * _28909), _28858.xy, _28858.zw), _28659).xy, _28659));
                                                    _42695++;
                                                    continue;
                                                }
                                                _42698 = _42696 / _42697;
                                                break;
                                            }
                                            float _42694;
                                            do
                                            {
                                                int _29023 = int(_487._m22.z);
                                                if (_29023 <= 0)
                                                {
                                                    _42694 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_28832, _28858.xy, _28858.zw), _28659).xy, _28659);
                                                    break;
                                                }
                                                float2 _29046 = (_28832 / _487._m22.xy) + float2(0.5);
                                                float2 _29047 = floor(_29046);
                                                float2 _29052 = _29046 - _29047;
                                                float2 _29055 = _29047 - float2(0.5);
                                                bool _29059 = _29023 == 1;
                                                if (_29059)
                                                {
                                                    float2 _29062 = _29052 * 2.0;
                                                    _29007[0] = float2(3.0) - _29062;
                                                    _29007[1] = float2(1.0) + _29062;
                                                    _29008[0] = ((float2(2.0) - _29052) / _29007[0]) - float2(1.0);
                                                    _29008[1] = (_29052 / _29007[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29089 = _29052 * 3.0;
                                                    _29007[0] = float2(4.0) - _29089;
                                                    _29007[1] = float2(7.0);
                                                    _29007[2] = float2(1.0) + _29089;
                                                    _29008[0] = ((float2(3.0) - (_29052 * 2.0)) / _29007[0]) - float2(2.0);
                                                    _29008[1] = (float2(3.0) + _29052) / _29007[1];
                                                    _29008[2] = (_29052 / _29007[2]) + float2(2.0);
                                                }
                                                int _44994 = _29059 ? 2 : 3;
                                                int _42684;
                                                float _42687;
                                                _42687 = 0.0;
                                                _42684 = 0;
                                                float _42693;
                                                for (; _42684 < _44994; _42687 = _42693, _42684++)
                                                {
                                                    _42693 = _42687;
                                                    for (int _42690 = 0; _42690 < _44994; )
                                                    {
                                                        _42693 += ((_29007[_42690].x * _29007[_42684].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_29055 + float2(_29008[_42690].x, _29008[_42684].y)), _28858.xy, _28858.zw), _28659).xy, _28659));
                                                        _42690++;
                                                        continue;
                                                    }
                                                }
                                                _42694 = _42687 * (_29059 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _42698 = _42694;
                                            break;
                                        } while(false);
                                        _42700 = _42698;
                                        break;
                                    }
                                    uint _28671 = _26995 - _28565;
                                    if (_28671 >= uint(_487._m21.w))
                                    {
                                        _42700 = 1.0;
                                        break;
                                    }
                                    float _28692 = _487._m27[_28671].w * length(_28440 - _487._m27[_28671].xyz);
                                    float3 _28710 = ((_28440 + (_7636 * (_28692 * _487._m25.x))) + (_27029 * (_28692 * _487._m25.y))) - _487._m27[_28671].xyz;
                                    float3 _28712 = abs(_28710);
                                    float _28714 = _28712.x;
                                    float _28716 = _28712.y;
                                    bool _28717 = _28714 >= _28716;
                                    bool _28725;
                                    if (_28717)
                                    {
                                        _28725 = _28714 >= _28712.z;
                                    }
                                    else
                                    {
                                        _28725 = _28717;
                                    }
                                    float _42664;
                                    int _42666;
                                    if (_28725)
                                    {
                                        _42666 = (_28710.x > 0.0) ? 0 : 1;
                                        _42664 = _28714;
                                    }
                                    else
                                    {
                                        float _28737 = _28712.z;
                                        bool _28738 = _28716 >= _28737;
                                        int _42667;
                                        if (_28738)
                                        {
                                            _42667 = (_28710.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _42667 = (_28710.z > 0.0) ? 4 : 5;
                                        }
                                        _42666 = _42667;
                                        _42664 = _28738 ? _28716 : _28737;
                                    }
                                    if (_42664 <= 0.0)
                                    {
                                        _42700 = 1.0;
                                        break;
                                    }
                                    float2 _28775 = float2(dot(_28710, _1478[_42666]), dot(_28710, _1487[_42666])) / float2(_42664 * _487._m24.z);
                                    float _28782 = _487._m28[_28671].z + (_487._m28[_28671].w / _42664);
                                    if (_28782 > 1.0)
                                    {
                                        _42700 = 1.0;
                                        break;
                                    }
                                    float2 _28800 = _487._m28[_28671].xy + (float2(float(spvSMod(_42666, 3)), float(_42666 / 3)) * _487._m24.xy);
                                    float2 _29195 = _28800 + (float2(0.5 + (0.5 * _28775.x), 0.5 - (0.5 * _28775.y)) * _487._m24.xy);
                                    float2 _29208 = _487._m22.xy * 0.5;
                                    float4 _29221 = float4(_28800 + _29208, (_28800 + _487._m24.xy) - _29208);
                                    float _42682;
                                    do
                                    {
                                        int _29238 = int(_487._m25.z);
                                        if (_29238 > 0)
                                        {
                                            float2 _29272 = _487._m22.xy * _487._m25.w;
                                            float _29274 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _29282 = 1.0 / float(_29238);
                                            float _42680;
                                            float _42681;
                                            float2 _42683;
                                            _42683 = float2(cos(_29274), sin(_29274));
                                            _42681 = 0.0;
                                            _42680 = 0.0;
                                            for (int _42679 = 0; _42679 < _29238; )
                                            {
                                                float _29293 = (float(_42679) + 0.5) * _29282;
                                                float2 _29297 = _42683 * sqrt(_29293);
                                                float _29300 = 1.0 - (0.5 * _29293);
                                                _42683 = float2((_42683.x * (-0.7373688220977783203125)) - (_42683.y * 0.675490319728851318359375), (_42683.x * 0.675490319728851318359375) + (_42683.y * (-0.7373688220977783203125)));
                                                _42681 += _29300;
                                                _42680 += (_29300 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29195 + (_29297 * _29272), _29221.xy, _29221.zw), _28782).xy, _28782));
                                                _42679++;
                                                continue;
                                            }
                                            _42682 = _42680 / _42681;
                                            break;
                                        }
                                        float _42678;
                                        do
                                        {
                                            int _29386 = int(_487._m22.z);
                                            if (_29386 <= 0)
                                            {
                                                _42678 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29195, _29221.xy, _29221.zw), _28782).xy, _28782);
                                                break;
                                            }
                                            float2 _29409 = (_29195 / _487._m22.xy) + float2(0.5);
                                            float2 _29410 = floor(_29409);
                                            float2 _29415 = _29409 - _29410;
                                            float2 _29418 = _29410 - float2(0.5);
                                            bool _29422 = _29386 == 1;
                                            if (_29422)
                                            {
                                                float2 _29425 = _29415 * 2.0;
                                                _29370[0] = float2(3.0) - _29425;
                                                _29370[1] = float2(1.0) + _29425;
                                                _29371[0] = ((float2(2.0) - _29415) / _29370[0]) - float2(1.0);
                                                _29371[1] = (_29415 / _29370[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _29452 = _29415 * 3.0;
                                                _29370[0] = float2(4.0) - _29452;
                                                _29370[1] = float2(7.0);
                                                _29370[2] = float2(1.0) + _29452;
                                                _29371[0] = ((float2(3.0) - (_29415 * 2.0)) / _29370[0]) - float2(2.0);
                                                _29371[1] = (float2(3.0) + _29415) / _29370[1];
                                                _29371[2] = (_29415 / _29370[2]) + float2(2.0);
                                            }
                                            int _44997 = _29422 ? 2 : 3;
                                            int _42668;
                                            float _42671;
                                            _42671 = 0.0;
                                            _42668 = 0;
                                            float _42677;
                                            for (; _42668 < _44997; _42671 = _42677, _42668++)
                                            {
                                                _42677 = _42671;
                                                for (int _42674 = 0; _42674 < _44997; )
                                                {
                                                    _42677 += ((_29370[_42674].x * _29370[_42668].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_29418 + float2(_29371[_42674].x, _29371[_42668].y)), _29221.xy, _29221.zw), _28782).xy, _28782));
                                                    _42674++;
                                                    continue;
                                                }
                                            }
                                            _42678 = _42671 * (_29422 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _42682 = _42678;
                                        break;
                                    } while(false);
                                    _42700 = _42682;
                                    break;
                                } while(false);
                                if (_42700 <= 0.0)
                                {
                                    _42781 = float3(0.0);
                                    break;
                                }
                                float3 _42702;
                                float3 _42703;
                                _42703 = float3(1.0);
                                _42702 = float3(0.0);
                                float3 _28474;
                                float3 _29590;
                                for (int _42701 = 0; _42701 < 4; _42703 = _29590, _42702 = _28474, _42701++)
                                {
                                    float _29554 = (_5096[_42701] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                                    float _29561 = (-_29554) * _29554;
                                    _29590 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29561 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29561 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29561 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29561 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29561 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29561 * 0.13495276868343353271484375));
                                    float3 _28467 = _28436 + (_27029 * _5096[_42701]);
                                    float _42740;
                                    do
                                    {
                                        if (_28568)
                                        {
                                            float _29650 = _487._m26[_26995].z * fast::max((_487._m15[_26995] * float4(_28467, 1.0)).w, 0.0);
                                            float4 _29674 = _487._m15[_26995] * float4((_28467 + (_7636 * (_29650 * _487._m25.x))) + (_27029 * (_29650 * _487._m25.y)), 1.0);
                                            float _29676 = _29674.w;
                                            if (_29676 <= 0.0)
                                            {
                                                _42740 = 1.0;
                                                break;
                                            }
                                            float3 _29685 = _29674.xyz / float3(_29676);
                                            float _29687 = _29685.x;
                                            bool _29688 = _29687 < 0.0;
                                            bool _29695;
                                            if (!_29688)
                                            {
                                                _29695 = _29687 > 1.0;
                                            }
                                            else
                                            {
                                                _29695 = _29688;
                                            }
                                            bool _29702;
                                            if (!_29695)
                                            {
                                                _29702 = _29685.y < 0.0;
                                            }
                                            else
                                            {
                                                _29702 = _29695;
                                            }
                                            bool _29709;
                                            if (!_29702)
                                            {
                                                _29709 = _29685.y > 1.0;
                                            }
                                            else
                                            {
                                                _29709 = _29702;
                                            }
                                            bool _29716;
                                            if (!_29709)
                                            {
                                                _29716 = _29685.z > 1.0;
                                            }
                                            else
                                            {
                                                _29716 = _29709;
                                            }
                                            if (_29716)
                                            {
                                                _42740 = 1.0;
                                                break;
                                            }
                                            float _29722 = _29685.z;
                                            float2 _29895 = _487._m26[_26995].xy + (_29685.xy * _487._m23.zw);
                                            float2 _29908 = _487._m22.xy * 0.5;
                                            float4 _29921 = float4(_487._m26[_26995].xy + _29908, (_487._m26[_26995].xy + _487._m23.zw) - _29908);
                                            float _42738;
                                            do
                                            {
                                                int _29938 = int(_487._m25.z);
                                                if (_29938 > 0)
                                                {
                                                    float2 _29972 = _487._m22.xy * _487._m25.w;
                                                    float _29974 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29982 = 1.0 / float(_29938);
                                                    float _42736;
                                                    float _42737;
                                                    float2 _42739;
                                                    _42739 = float2(cos(_29974), sin(_29974));
                                                    _42737 = 0.0;
                                                    _42736 = 0.0;
                                                    for (int _42735 = 0; _42735 < _29938; )
                                                    {
                                                        float _29993 = (float(_42735) + 0.5) * _29982;
                                                        float2 _29997 = _42739 * sqrt(_29993);
                                                        float _30000 = 1.0 - (0.5 * _29993);
                                                        _42739 = float2((_42739.x * (-0.7373688220977783203125)) - (_42739.y * 0.675490319728851318359375), (_42739.x * 0.675490319728851318359375) + (_42739.y * (-0.7373688220977783203125)));
                                                        _42737 += _30000;
                                                        _42736 += (_30000 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29895 + (_29997 * _29972), _29921.xy, _29921.zw), _29722).xy, _29722));
                                                        _42735++;
                                                        continue;
                                                    }
                                                    _42738 = _42736 / _42737;
                                                    break;
                                                }
                                                float _42734;
                                                do
                                                {
                                                    int _30086 = int(_487._m22.z);
                                                    if (_30086 <= 0)
                                                    {
                                                        _42734 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_29895, _29921.xy, _29921.zw), _29722).xy, _29722);
                                                        break;
                                                    }
                                                    float2 _30109 = (_29895 / _487._m22.xy) + float2(0.5);
                                                    float2 _30110 = floor(_30109);
                                                    float2 _30115 = _30109 - _30110;
                                                    float2 _30118 = _30110 - float2(0.5);
                                                    bool _30122 = _30086 == 1;
                                                    if (_30122)
                                                    {
                                                        float2 _30125 = _30115 * 2.0;
                                                        _30070[0] = float2(3.0) - _30125;
                                                        _30070[1] = float2(1.0) + _30125;
                                                        _30071[0] = ((float2(2.0) - _30115) / _30070[0]) - float2(1.0);
                                                        _30071[1] = (_30115 / _30070[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _30152 = _30115 * 3.0;
                                                        _30070[0] = float2(4.0) - _30152;
                                                        _30070[1] = float2(7.0);
                                                        _30070[2] = float2(1.0) + _30152;
                                                        _30071[0] = ((float2(3.0) - (_30115 * 2.0)) / _30070[0]) - float2(2.0);
                                                        _30071[1] = (float2(3.0) + _30115) / _30070[1];
                                                        _30071[2] = (_30115 / _30070[2]) + float2(2.0);
                                                    }
                                                    int _44999 = _30122 ? 2 : 3;
                                                    int _42724;
                                                    float _42727;
                                                    _42727 = 0.0;
                                                    _42724 = 0;
                                                    float _42733;
                                                    for (; _42724 < _44999; _42727 = _42733, _42724++)
                                                    {
                                                        _42733 = _42727;
                                                        for (int _42730 = 0; _42730 < _44999; )
                                                        {
                                                            _42733 += ((_30070[_42730].x * _30070[_42724].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_30118 + float2(_30071[_42730].x, _30071[_42724].y)), _29921.xy, _29921.zw), _29722).xy, _29722));
                                                            _42730++;
                                                            continue;
                                                        }
                                                    }
                                                    _42734 = _42727 * (_30122 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _42738 = _42734;
                                                break;
                                            } while(false);
                                            _42740 = _42738;
                                            break;
                                        }
                                        uint _29734 = _26995 - _28565;
                                        if (_29734 >= uint(_487._m21.w))
                                        {
                                            _42740 = 1.0;
                                            break;
                                        }
                                        float _29755 = _487._m27[_29734].w * length(_28467 - _487._m27[_29734].xyz);
                                        float3 _29773 = ((_28467 + (_7636 * (_29755 * _487._m25.x))) + (_27029 * (_29755 * _487._m25.y))) - _487._m27[_29734].xyz;
                                        float3 _29775 = abs(_29773);
                                        float _29777 = _29775.x;
                                        float _29779 = _29775.y;
                                        bool _29780 = _29777 >= _29779;
                                        bool _29788;
                                        if (_29780)
                                        {
                                            _29788 = _29777 >= _29775.z;
                                        }
                                        else
                                        {
                                            _29788 = _29780;
                                        }
                                        float _42704;
                                        int _42706;
                                        if (_29788)
                                        {
                                            _42706 = (_29773.x > 0.0) ? 0 : 1;
                                            _42704 = _29777;
                                        }
                                        else
                                        {
                                            float _29800 = _29775.z;
                                            bool _29801 = _29779 >= _29800;
                                            int _42707;
                                            if (_29801)
                                            {
                                                _42707 = (_29773.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _42707 = (_29773.z > 0.0) ? 4 : 5;
                                            }
                                            _42706 = _42707;
                                            _42704 = _29801 ? _29779 : _29800;
                                        }
                                        if (_42704 <= 0.0)
                                        {
                                            _42740 = 1.0;
                                            break;
                                        }
                                        float2 _29838 = float2(dot(_29773, _1478[_42706]), dot(_29773, _1487[_42706])) / float2(_42704 * _487._m24.z);
                                        float _29845 = _487._m28[_29734].z + (_487._m28[_29734].w / _42704);
                                        if (_29845 > 1.0)
                                        {
                                            _42740 = 1.0;
                                            break;
                                        }
                                        float2 _29863 = _487._m28[_29734].xy + (float2(float(spvSMod(_42706, 3)), float(_42706 / 3)) * _487._m24.xy);
                                        float2 _30258 = _29863 + (float2(0.5 + (0.5 * _29838.x), 0.5 - (0.5 * _29838.y)) * _487._m24.xy);
                                        float2 _30271 = _487._m22.xy * 0.5;
                                        float4 _30284 = float4(_29863 + _30271, (_29863 + _487._m24.xy) - _30271);
                                        float _42722;
                                        do
                                        {
                                            int _30301 = int(_487._m25.z);
                                            if (_30301 > 0)
                                            {
                                                float2 _30335 = _487._m22.xy * _487._m25.w;
                                                float _30337 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _487._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _30345 = 1.0 / float(_30301);
                                                float _42720;
                                                float _42721;
                                                float2 _42723;
                                                _42723 = float2(cos(_30337), sin(_30337));
                                                _42721 = 0.0;
                                                _42720 = 0.0;
                                                for (int _42719 = 0; _42719 < _30301; )
                                                {
                                                    float _30356 = (float(_42719) + 0.5) * _30345;
                                                    float2 _30360 = _42723 * sqrt(_30356);
                                                    float _30363 = 1.0 - (0.5 * _30356);
                                                    _42723 = float2((_42723.x * (-0.7373688220977783203125)) - (_42723.y * 0.675490319728851318359375), (_42723.x * 0.675490319728851318359375) + (_42723.y * (-0.7373688220977783203125)));
                                                    _42721 += _30363;
                                                    _42720 += (_30363 * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_30258 + (_30360 * _30335), _30284.xy, _30284.zw), _29845).xy, _29845));
                                                    _42719++;
                                                    continue;
                                                }
                                                _42722 = _42720 / _42721;
                                                break;
                                            }
                                            float _42718;
                                            do
                                            {
                                                int _30449 = int(_487._m22.z);
                                                if (_30449 <= 0)
                                                {
                                                    _42718 = spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_30258, _30284.xy, _30284.zw), _29845).xy, _29845);
                                                    break;
                                                }
                                                float2 _30472 = (_30258 / _487._m22.xy) + float2(0.5);
                                                float2 _30473 = floor(_30472);
                                                float2 _30478 = _30472 - _30473;
                                                float2 _30481 = _30473 - float2(0.5);
                                                bool _30485 = _30449 == 1;
                                                if (_30485)
                                                {
                                                    float2 _30488 = _30478 * 2.0;
                                                    _30433[0] = float2(3.0) - _30488;
                                                    _30433[1] = float2(1.0) + _30488;
                                                    _30434[0] = ((float2(2.0) - _30478) / _30433[0]) - float2(1.0);
                                                    _30434[1] = (_30478 / _30433[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _30515 = _30478 * 3.0;
                                                    _30433[0] = float2(4.0) - _30515;
                                                    _30433[1] = float2(7.0);
                                                    _30433[2] = float2(1.0) + _30515;
                                                    _30434[0] = ((float2(3.0) - (_30478 * 2.0)) / _30433[0]) - float2(2.0);
                                                    _30434[1] = (float2(3.0) + _30478) / _30433[1];
                                                    _30434[2] = (_30478 / _30433[2]) + float2(2.0);
                                                }
                                                int _45002 = _30485 ? 2 : 3;
                                                int _42708;
                                                float _42711;
                                                _42711 = 0.0;
                                                _42708 = 0;
                                                float _42717;
                                                for (; _42708 < _45002; _42711 = _42717, _42708++)
                                                {
                                                    _42717 = _42711;
                                                    for (int _42714 = 0; _42714 < _45002; )
                                                    {
                                                        _42717 += ((_30433[_42714].x * _30433[_42708].y) * spvDepthCast(_507).sample_compare(_507Smplr, float3(fast::clamp(_487._m22.xy * (_30481 + float2(_30434[_42714].x, _30434[_42708].y)), _30284.xy, _30284.zw), _29845).xy, _29845));
                                                        _42714++;
                                                        continue;
                                                    }
                                                }
                                                _42718 = _42711 * (_30485 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _42722 = _42718;
                                            break;
                                        } while(false);
                                        _42740 = _42722;
                                        break;
                                    } while(false);
                                    _28474 = _42702 + ((_42703 - _29590) * _42740);
                                }
                                _42781 = _42702;
                                break;
                            } while(false);
                            _42782 = _42781;
                        }
                        else
                        {
                            float _30617 = (1200.0 / _23899) / (0.60000002384185791015625 + (6.0 * _4991._m1.y));
                            float _30624 = (-_30617) * _30617;
                            _42782 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_30624 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_30624 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_30624 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_30624 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_30624 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_30624 * 0.13495276868343353271484375));
                        }
                        float _24133 = dot(_7636, _27029);
                        _44624 = _24093 + ((_42782 * _27060) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _24133) * fast::clamp(0.300000011920928955078125 - _24133, 0.0, 1.0)) * _42136) * 2.0));
                    }
                    else
                    {
                        _44624 = _24093;
                    }
                }
                _42492 = _42523;
                _42457 = _42459;
            }
            else
            {
                _42492 = _23986;
                _42457 = _42458;
            }
            float _24160 = fast::clamp(_42133 * mix(_4991._m2.x, _4991._m2.y, _4991._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _24164 = reflect(-_7625, _42135);
            bool _30678 = _487._m29.x > 0.5;
            float3 _42322;
            float3 _42332;
            if (_30678)
            {
                float _30772 = (_487._m29.z * _42135.x) - (_487._m29.w * _42135.z);
                float _30785 = (_487._m29.w * _42135.x) + (_487._m29.z * _42135.z);
                float _30803 = 1.09254801273345947265625 * _30772;
                spvUnsafeArray<float, 9> _38244 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _42135.y, 0.48860299587249755859375 * _30785, 0.48860299587249755859375 * _30772, _30803 * _42135.y, (1.09254801273345947265625 * _42135.y) * _30785, 0.3153919875621795654296875 * (((3.0 * _30785) * _30785) - 1.0), _30803 * _30785, 0.546274006366729736328125 * ((_30772 * _30772) - (_42135.y * _42135.y)) });
                spvUnsafeArray<float, 9> _30717 = _38244;
                float3 _42307;
                _42307 = float3(0.0);
                for (int _42306 = 0; _42306 < 9; )
                {
                    _42307 += (_3718.read(uint2((int2(496, 256) + int2(_42306, 0))), 0).xyz * _30717[_42306]);
                    _42306++;
                    continue;
                }
                float _30898 = _24164.x;
                float _30903 = _24164.z;
                float2 _30935 = float2((precise::atan2((_487._m29.z * _30898) - (_487._m29.w * _30903), -((_487._m29.w * _30898) + (_487._m29.z * _30903))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_24164.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _30867 = _24160 * 5.0;
                int _30870 = min(int(_30867), 4);
                float2 _30956 = (_30935 * float2(_3775[_30870].zw)) - float2(0.5);
                float2 _30958 = floor(_30956);
                float2 _30961 = _30956 - _30958;
                int _30964 = int(_30958.x);
                int _30967 = int(_30958.y);
                int _42308;
                if (_30964 < 0)
                {
                    _42308 = _30964 + _3775[_30870].z;
                }
                else
                {
                    _42308 = _30964;
                }
                int _42309;
                if (_42308 >= _3775[_30870].z)
                {
                    _42309 = _42308 - _3775[_30870].z;
                }
                else
                {
                    _42309 = _42308;
                }
                int _30987 = _42309 + 1;
                int _45003 = (_30987 == _3775[_30870].z) ? 0 : _30987;
                int _31002 = min((_30967 + 1), (_3775[_30870].w - 1));
                int _31004 = max(_30967, 0);
                float3 _31057 = float3(_30961.x);
                int _30877 = _30870 + 1;
                float2 _31089 = (_30935 * float2(_3775[_30877].zw)) - float2(0.5);
                float2 _31091 = floor(_31089);
                float2 _31094 = _31089 - _31091;
                int _31097 = int(_31091.x);
                int _31100 = int(_31091.y);
                int _42315;
                if (_31097 < 0)
                {
                    _42315 = _31097 + _3775[_30877].z;
                }
                else
                {
                    _42315 = _31097;
                }
                int _42316;
                if (_42315 >= _3775[_30877].z)
                {
                    _42316 = _42315 - _3775[_30877].z;
                }
                else
                {
                    _42316 = _42315;
                }
                int _31120 = _42316 + 1;
                int _45004 = (_31120 == _3775[_30877].z) ? 0 : _31120;
                int _31135 = min((_31100 + 1), (_3775[_30877].w - 1));
                int _31137 = max(_31100, 0);
                float3 _31190 = float3(_31094.x);
                float3 _30892 = mix(mix(mix(_3718.read(uint2((_3775[_30870].xy + int2(_42309, _31004))), 0).xyz, _3718.read(uint2((_3775[_30870].xy + int2(_45003, _31004))), 0).xyz, _31057), mix(_3718.read(uint2((_3775[_30870].xy + int2(_42309, _31002))), 0).xyz, _3718.read(uint2((_3775[_30870].xy + int2(_45003, _31002))), 0).xyz, _31057), float3(_30961.y)), mix(mix(_3718.read(uint2((_3775[_30877].xy + int2(_42316, _31137))), 0).xyz, _3718.read(uint2((_3775[_30877].xy + int2(_45004, _31137))), 0).xyz, _31190), mix(_3718.read(uint2((_3775[_30877].xy + int2(_42316, _31135))), 0).xyz, _3718.read(uint2((_3775[_30877].xy + int2(_45004, _31135))), 0).xyz, _31190), float3(_31094.y)), float3(_30867 - float(_30870))) * _487._m29.y;
                _42332 = _30892;
                _42322 = fast::max(_42307, float3(0.0)) * _487._m29.y;
            }
            else
            {
                float3 _31218 = mix(_487._m9.xyz, _487._m8.xyz, float3((_42135.y * 0.5) + 0.5)) * _487._m8.w;
                _42332 = mix(mix(_487._m9.xyz, _487._m8.xyz, float3((_24164.y * 0.5) + 0.5)) * _487._m8.w, _31218, float3(_24160));
                _42322 = _31218;
            }
            float3 _42423;
            if (_487._m34.y > 0.5)
            {
                int _31355 = int(_487._m34.y);
                int _31358 = int(_487._m34.x);
                float3 _42330;
                _42330 = _42322;
                float3 _44617;
                for (int _42329 = 0; _42329 < _31355; _42330 = _44617, _42329++)
                {
                    int _31370 = 8 * (_31358 + _42329);
                    float4 _31579 = as_type<float4>(_2472._m0[_31370 + 3]);
                    float4 _31623 = as_type<float4>(_2472._m0[_31370]);
                    float4 _31629 = as_type<float4>(_2472._m0[_31370 + 1]);
                    float4 _31635 = as_type<float4>(_2472._m0[_31370 + 2]);
                    float3 _31597 = _31623.xyz;
                    float _31601 = _31623.w;
                    float3 _31604 = _31629.xyz;
                    float _31608 = _31629.w;
                    float3 _31611 = _31635.xyz;
                    float _31615 = _31635.w;
                    float3 _31617 = float3(dot(_31597, in.m_4749) + _31601, dot(_31604, in.m_4749) + _31608, dot(_31611, in.m_4749) + _31615);
                    float3 _31379 = _31579.xyz;
                    float _31381 = _31579.w;
                    float _42545;
                    do
                    {
                        float3 _31647 = _31379 - abs(_31617);
                        float _31655 = fast::min(_31647.x, fast::min(_31647.y, _31647.z));
                        if (_31655 <= 0.0)
                        {
                            _42545 = 0.0;
                            break;
                        }
                        if (_31381 <= 0.0)
                        {
                            _42545 = 1.0;
                            break;
                        }
                        float _31667 = fast::min(_31655 / _31381, 1.0);
                        _42545 = (_31667 * _31667) * (3.0 - (2.0 * _31667));
                        break;
                    } while(false);
                    if (_42545 <= 0.0)
                    {
                        _44617 = _42330;
                        continue;
                    }
                    float3 _31390 = as_type<float4>(_2472._m0[_31370 + 4]).xyz;
                    float4 _31688 = as_type<float4>(_2472._m0[_31370 + 5]);
                    int _31694 = int(((device uint*)&_2472._m0[_31370 + 6])[0u]);
                    float _31704 = dot(_31597, _42135);
                    float _31710 = dot(_31604, _42135);
                    float _31716 = dot(_31611, _42135);
                    float3 _31717 = float3(_31704, _31710, _31716);
                    float3 _31410 = (in.m_4749 + (_42135 * _31688.x)) + (_7625 * _31688.y);
                    float3 _31429 = fast::clamp((((float3(dot(_31597, _31410) + _31601, dot(_31604, _31410) + _31608, dot(_31611, _31410) + _31615) + _31379) / fast::max(_31379 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _31390) - float3(0.5), float3(0.0), _31390 - float3(1.0));
                    int3 _31431 = int3(_31390);
                    int3 _31438 = min(int3(_31429), max((_31431 - int3(2)), int3(0)));
                    float3 _31442 = _31429 - float3(_31438);
                    float _31797 = 0.48860299587249755859375 * _31710;
                    float _31800 = 0.48860299587249755859375 * _31716;
                    float _31803 = 0.48860299587249755859375 * _31704;
                    float _31808 = 1.09254801273345947265625 * _31704;
                    float _31811 = _31808 * _31710;
                    float _31817 = (1.09254801273345947265625 * _31710) * _31716;
                    float _31825 = 0.3153919875621795654296875 * (((3.0 * _31716) * _31716) - 1.0);
                    float _31831 = _31808 * _31716;
                    float _31845 = 0.546274006366729736328125 * ((_31704 * _31704) - (_31710 * _31710));
                    int3 _31864 = _31431 - int3(1);
                    int3 _31865 = min(_31438, _31864);
                    int _31870 = _31431.x;
                    int _31874 = _31431.y;
                    int _31882 = _31694 + ((_31865.x + (_31870 * (_31865.y + (_31874 * _31865.z)))) * 4);
                    float3 _31885 = float3(1.0) - _31442;
                    float3 _31903 = (((((float3(_31865) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _31913 = dot(_31903 * rsqrt(fast::max(dot(_31903, _31903), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    float _31916 = _31885.x;
                    float _31918 = _31885.y;
                    float _31919 = _31916 * _31918;
                    float _31921 = _31885.z;
                    int _31945 = _31882 + 3;
                    float _31931 = ((_31919 * _31921) * ((0.25 * (_31913 * _31913)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_31945])[1u])).y > 0.5);
                    int _31975 = _31882 + 1;
                    int _31979 = _31882 + 2;
                    float2 _31991 = float2(as_type<half2>(_2472._m0[_31882].y));
                    float2 _32000 = float2(as_type<half2>(_2472._m0[_31975].x));
                    float2 _32009 = float2(as_type<half2>(_2472._m0[_31975].w));
                    float2 _32018 = float2(as_type<half2>(_2472._m0[_31979].z));
                    float3 _32106 = (((((((float3(float2(as_type<half2>(_2472._m0[_31882].x)), _31991.x) * 0.2820949852466583251953125) + (float3(_31991.y, float2(as_type<half2>(_2472._m0[_31882].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_31882].w)), _32000.x) * _31800)) + (float3(_32000.y, float2(as_type<half2>(_2472._m0[_31975].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_31975].z)), _32009.x) * _31811)) + (float3(_32009.y, float2(as_type<half2>(_2472._m0[_31979].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_31979].y)), _32018.x) * _31825)) + (float3(_32018.y, float2(as_type<half2>(_2472._m0[_31979].w))) * _31831);
                    int3 _32134 = min((_31438 + int3(1, 0, 0)), _31864);
                    int _32151 = _31694 + ((_32134.x + (_31870 * (_32134.y + (_31874 * _32134.z)))) * 4);
                    float3 _32172 = (((((float3(_32134) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _32182 = dot(_32172 * rsqrt(fast::max(dot(_32172, _32172), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    float _32188 = _31442.x * _31918;
                    int _32214 = _32151 + 3;
                    float _32200 = ((_32188 * _31921) * ((0.25 * (_32182 * _32182)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32214])[1u])).y > 0.5);
                    int _32244 = _32151 + 1;
                    int _32248 = _32151 + 2;
                    float2 _32260 = float2(as_type<half2>(_2472._m0[_32151].y));
                    float2 _32269 = float2(as_type<half2>(_2472._m0[_32244].x));
                    float2 _32278 = float2(as_type<half2>(_2472._m0[_32244].w));
                    float2 _32287 = float2(as_type<half2>(_2472._m0[_32248].z));
                    float3 _32375 = (((((((float3(float2(as_type<half2>(_2472._m0[_32151].x)), _32260.x) * 0.2820949852466583251953125) + (float3(_32260.y, float2(as_type<half2>(_2472._m0[_32151].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_32151].w)), _32269.x) * _31800)) + (float3(_32269.y, float2(as_type<half2>(_2472._m0[_32244].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_32244].z)), _32278.x) * _31811)) + (float3(_32278.y, float2(as_type<half2>(_2472._m0[_32248].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_32248].y)), _32287.x) * _31825)) + (float3(_32287.y, float2(as_type<half2>(_2472._m0[_32248].w))) * _31831);
                    int3 _32403 = min((_31438 + int3(0, 1, 0)), _31864);
                    int _32420 = _31694 + ((_32403.x + (_31870 * (_32403.y + (_31874 * _32403.z)))) * 4);
                    float3 _32441 = (((((float3(_32403) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _32451 = dot(_32441 * rsqrt(fast::max(dot(_32441, _32441), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    float _32457 = _31916 * _31442.y;
                    int _32483 = _32420 + 3;
                    float _32469 = ((_32457 * _31921) * ((0.25 * (_32451 * _32451)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32483])[1u])).y > 0.5);
                    int _32513 = _32420 + 1;
                    int _32517 = _32420 + 2;
                    float2 _32529 = float2(as_type<half2>(_2472._m0[_32420].y));
                    float2 _32538 = float2(as_type<half2>(_2472._m0[_32513].x));
                    float2 _32547 = float2(as_type<half2>(_2472._m0[_32513].w));
                    float2 _32556 = float2(as_type<half2>(_2472._m0[_32517].z));
                    float3 _32644 = (((((((float3(float2(as_type<half2>(_2472._m0[_32420].x)), _32529.x) * 0.2820949852466583251953125) + (float3(_32529.y, float2(as_type<half2>(_2472._m0[_32420].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_32420].w)), _32538.x) * _31800)) + (float3(_32538.y, float2(as_type<half2>(_2472._m0[_32513].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_32513].z)), _32547.x) * _31811)) + (float3(_32547.y, float2(as_type<half2>(_2472._m0[_32517].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_32517].y)), _32556.x) * _31825)) + (float3(_32556.y, float2(as_type<half2>(_2472._m0[_32517].w))) * _31831);
                    int3 _32672 = min((_31438 + int3(1, 1, 0)), _31864);
                    int _32689 = _31694 + ((_32672.x + (_31870 * (_32672.y + (_31874 * _32672.z)))) * 4);
                    float3 _32710 = (((((float3(_32672) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _32720 = dot(_32710 * rsqrt(fast::max(dot(_32710, _32710), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    float _32726 = _31442.x * _31442.y;
                    int _32752 = _32689 + 3;
                    float _32738 = ((_32726 * _31921) * ((0.25 * (_32720 * _32720)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_32752])[1u])).y > 0.5);
                    int _32782 = _32689 + 1;
                    int _32786 = _32689 + 2;
                    float2 _32798 = float2(as_type<half2>(_2472._m0[_32689].y));
                    float2 _32807 = float2(as_type<half2>(_2472._m0[_32782].x));
                    float2 _32816 = float2(as_type<half2>(_2472._m0[_32782].w));
                    float2 _32825 = float2(as_type<half2>(_2472._m0[_32786].z));
                    float3 _32913 = (((((((float3(float2(as_type<half2>(_2472._m0[_32689].x)), _32798.x) * 0.2820949852466583251953125) + (float3(_32798.y, float2(as_type<half2>(_2472._m0[_32689].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_32689].w)), _32807.x) * _31800)) + (float3(_32807.y, float2(as_type<half2>(_2472._m0[_32782].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_32782].z)), _32816.x) * _31811)) + (float3(_32816.y, float2(as_type<half2>(_2472._m0[_32786].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_32786].y)), _32825.x) * _31825)) + (float3(_32825.y, float2(as_type<half2>(_2472._m0[_32786].w))) * _31831);
                    int3 _32941 = min((_31438 + int3(0, 0, 1)), _31864);
                    int _32958 = _31694 + ((_32941.x + (_31870 * (_32941.y + (_31874 * _32941.z)))) * 4);
                    float3 _32979 = (((((float3(_32941) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _32989 = dot(_32979 * rsqrt(fast::max(dot(_32979, _32979), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    int _33021 = _32958 + 3;
                    float _33007 = ((_31919 * _31442.z) * ((0.25 * (_32989 * _32989)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33021])[1u])).y > 0.5);
                    int _33051 = _32958 + 1;
                    int _33055 = _32958 + 2;
                    float2 _33067 = float2(as_type<half2>(_2472._m0[_32958].y));
                    float2 _33076 = float2(as_type<half2>(_2472._m0[_33051].x));
                    float2 _33085 = float2(as_type<half2>(_2472._m0[_33051].w));
                    float2 _33094 = float2(as_type<half2>(_2472._m0[_33055].z));
                    float3 _33182 = (((((((float3(float2(as_type<half2>(_2472._m0[_32958].x)), _33067.x) * 0.2820949852466583251953125) + (float3(_33067.y, float2(as_type<half2>(_2472._m0[_32958].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_32958].w)), _33076.x) * _31800)) + (float3(_33076.y, float2(as_type<half2>(_2472._m0[_33051].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_33051].z)), _33085.x) * _31811)) + (float3(_33085.y, float2(as_type<half2>(_2472._m0[_33055].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_33055].y)), _33094.x) * _31825)) + (float3(_33094.y, float2(as_type<half2>(_2472._m0[_33055].w))) * _31831);
                    float4 _31509 = (((float4((_32106 + (float3(float2(as_type<half2>(_2472._m0[_31945].x)), float2(as_type<half2>(_2472._m0[_31945].y)).x) * _31845)) * _31931, _31931) + float4((_32375 + (float3(float2(as_type<half2>(_2472._m0[_32214].x)), float2(as_type<half2>(_2472._m0[_32214].y)).x) * _31845)) * _32200, _32200)) + float4((_32644 + (float3(float2(as_type<half2>(_2472._m0[_32483].x)), float2(as_type<half2>(_2472._m0[_32483].y)).x) * _31845)) * _32469, _32469)) + float4((_32913 + (float3(float2(as_type<half2>(_2472._m0[_32752].x)), float2(as_type<half2>(_2472._m0[_32752].y)).x) * _31845)) * _32738, _32738)) + float4((_33182 + (float3(float2(as_type<half2>(_2472._m0[_33021].x)), float2(as_type<half2>(_2472._m0[_33021].y)).x) * _31845)) * _33007, _33007);
                    int3 _33210 = min((_31438 + int3(1, 0, 1)), _31864);
                    int _33227 = _31694 + ((_33210.x + (_31870 * (_33210.y + (_31874 * _33210.z)))) * 4);
                    float3 _33248 = (((((float3(_33210) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _33258 = dot(_33248 * rsqrt(fast::max(dot(_33248, _33248), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    int _33290 = _33227 + 3;
                    float _33276 = ((_32188 * _31442.z) * ((0.25 * (_33258 * _33258)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33290])[1u])).y > 0.5);
                    int _33320 = _33227 + 1;
                    int _33324 = _33227 + 2;
                    float2 _33336 = float2(as_type<half2>(_2472._m0[_33227].y));
                    float2 _33345 = float2(as_type<half2>(_2472._m0[_33320].x));
                    float2 _33354 = float2(as_type<half2>(_2472._m0[_33320].w));
                    float2 _33363 = float2(as_type<half2>(_2472._m0[_33324].z));
                    float3 _33451 = (((((((float3(float2(as_type<half2>(_2472._m0[_33227].x)), _33336.x) * 0.2820949852466583251953125) + (float3(_33336.y, float2(as_type<half2>(_2472._m0[_33227].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_33227].w)), _33345.x) * _31800)) + (float3(_33345.y, float2(as_type<half2>(_2472._m0[_33320].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_33320].z)), _33354.x) * _31811)) + (float3(_33354.y, float2(as_type<half2>(_2472._m0[_33324].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_33324].y)), _33363.x) * _31825)) + (float3(_33363.y, float2(as_type<half2>(_2472._m0[_33324].w))) * _31831);
                    int3 _33479 = min((_31438 + int3(0, 1, 1)), _31864);
                    int _33496 = _31694 + ((_33479.x + (_31870 * (_33479.y + (_31874 * _33479.z)))) * 4);
                    float3 _33517 = (((((float3(_33479) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _33527 = dot(_33517 * rsqrt(fast::max(dot(_33517, _33517), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    int _33559 = _33496 + 3;
                    float _33545 = ((_32457 * _31442.z) * ((0.25 * (_33527 * _33527)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33559])[1u])).y > 0.5);
                    int _33589 = _33496 + 1;
                    int _33593 = _33496 + 2;
                    float2 _33605 = float2(as_type<half2>(_2472._m0[_33496].y));
                    float2 _33614 = float2(as_type<half2>(_2472._m0[_33589].x));
                    float2 _33623 = float2(as_type<half2>(_2472._m0[_33589].w));
                    float2 _33632 = float2(as_type<half2>(_2472._m0[_33593].z));
                    float3 _33720 = (((((((float3(float2(as_type<half2>(_2472._m0[_33496].x)), _33605.x) * 0.2820949852466583251953125) + (float3(_33605.y, float2(as_type<half2>(_2472._m0[_33496].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_33496].w)), _33614.x) * _31800)) + (float3(_33614.y, float2(as_type<half2>(_2472._m0[_33589].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_33589].z)), _33623.x) * _31811)) + (float3(_33623.y, float2(as_type<half2>(_2472._m0[_33593].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_33593].y)), _33632.x) * _31825)) + (float3(_33632.y, float2(as_type<half2>(_2472._m0[_33593].w))) * _31831);
                    int3 _33748 = min((_31438 + int3(1)), _31864);
                    int _33765 = _31694 + ((_33748.x + (_31870 * (_33748.y + (_31874 * _33748.z)))) * 4);
                    float3 _33786 = (((((float3(_33748) + float3(0.5)) / _31390) * _31379) * 2.0) - _31379) - _31617;
                    float _33796 = dot(_33786 * rsqrt(fast::max(dot(_33786, _33786), 1.0000000133514319600180897396058e-10)), _31717) + 1.0;
                    int _33828 = _33765 + 3;
                    float _33814 = ((_32726 * _31442.z) * ((0.25 * (_33796 * _33796)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_33828])[1u])).y > 0.5);
                    int _33858 = _33765 + 1;
                    int _33862 = _33765 + 2;
                    float2 _33874 = float2(as_type<half2>(_2472._m0[_33765].y));
                    float2 _33883 = float2(as_type<half2>(_2472._m0[_33858].x));
                    float2 _33892 = float2(as_type<half2>(_2472._m0[_33858].w));
                    float2 _33901 = float2(as_type<half2>(_2472._m0[_33862].z));
                    float3 _33989 = (((((((float3(float2(as_type<half2>(_2472._m0[_33765].x)), _33874.x) * 0.2820949852466583251953125) + (float3(_33874.y, float2(as_type<half2>(_2472._m0[_33765].z))) * _31797)) + (float3(float2(as_type<half2>(_2472._m0[_33765].w)), _33883.x) * _31800)) + (float3(_33883.y, float2(as_type<half2>(_2472._m0[_33858].y))) * _31803)) + (float3(float2(as_type<half2>(_2472._m0[_33858].z)), _33892.x) * _31811)) + (float3(_33892.y, float2(as_type<half2>(_2472._m0[_33862].x))) * _31817)) + (float3(float2(as_type<half2>(_2472._m0[_33862].y)), _33901.x) * _31825)) + (float3(_33901.y, float2(as_type<half2>(_2472._m0[_33862].w))) * _31831);
                    float4 _31548 = ((_31509 + float4((_33451 + (float3(float2(as_type<half2>(_2472._m0[_33290].x)), float2(as_type<half2>(_2472._m0[_33290].y)).x) * _31845)) * _33276, _33276)) + float4((_33720 + (float3(float2(as_type<half2>(_2472._m0[_33559].x)), float2(as_type<half2>(_2472._m0[_33559].y)).x) * _31845)) * _33545, _33545)) + float4((_33989 + (float3(float2(as_type<half2>(_2472._m0[_33828].x)), float2(as_type<half2>(_2472._m0[_33828].y)).x) * _31845)) * _33814, _33814);
                    float _31552 = _31548.w;
                    float3 _44618;
                    if (_31552 > 9.9999997473787516355514526367188e-06)
                    {
                        _44618 = mix(_42330, (fast::max(_31548.xyz, float3(0.0)) / float3(_31552)) * _31688.z, float3(_42545));
                    }
                    else
                    {
                        _44618 = _42330;
                    }
                    _44617 = _44618;
                }
                _42423 = _42330;
            }
            else
            {
                _42423 = _42322;
            }
            float3 _42444;
            if (_487._m34.x > 0.5)
            {
                int _34037 = int(_487._m34.x);
                float _42335;
                float3 _42401;
                _42401 = float3(0.0);
                _42335 = 0.0;
                float _44622;
                float3 _44623;
                for (int _42334 = 0; _42334 < _34037; _42401 = _44623, _42335 = _44622, _42334++)
                {
                    if (_42335 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _34049 = _42334 * 8;
                    float4 _34164 = as_type<float4>(_2472._m0[_34049]);
                    float4 _34170 = as_type<float4>(_2472._m0[_34049 + 1]);
                    float4 _34176 = as_type<float4>(_2472._m0[_34049 + 2]);
                    float3 _34138 = _34164.xyz;
                    float3 _34145 = _34170.xyz;
                    float3 _34152 = _34176.xyz;
                    float3 _34158 = float3(dot(_34138, in.m_4749) + _34164.w, dot(_34145, in.m_4749) + _34170.w, dot(_34152, in.m_4749) + _34176.w);
                    float4 _34182 = as_type<float4>(_2472._m0[_34049 + 3]);
                    float _34060 = _34182.w;
                    float _42336;
                    do
                    {
                        float3 _34194 = _34182.xyz - abs(_34158);
                        float _34202 = fast::min(_34194.x, fast::min(_34194.y, _34194.z));
                        if (_34202 <= 0.0)
                        {
                            _42336 = 0.0;
                            break;
                        }
                        if (_34060 <= 0.0)
                        {
                            _42336 = 1.0;
                            break;
                        }
                        float _34214 = fast::min(_34202 / _34060, 1.0);
                        _42336 = (_34214 * _34214) * (3.0 - (2.0 * _34214));
                        break;
                    } while(false);
                    if (_42336 <= 0.0)
                    {
                        _44623 = _42401;
                        _44622 = _42335;
                        continue;
                    }
                    float4 _34229 = as_type<float4>(_2472._m0[_34049 + 4]);
                    float4 _34235 = as_type<float4>(_2472._m0[_34049 + 5]);
                    float3 _34258 = float3(dot(_34138, _24164), dot(_34145, _24164), dot(_34152, _24164));
                    float3 _42338;
                    if (_34229.w > 0.5)
                    {
                        float3 _34082 = _34229.xyz;
                        float3 _34288 = -_34082;
                        float3 _34290 = fast::clamp(_34158, _34288, _34082);
                        float3 _34300 = step(float3(9.9999999747524270787835121154785e-07), abs(_34258));
                        float3 _34310 = mix(float3(1000000015047466219876688855040.0), (mix(_34288, _34082, step(float3(0.0), _34258)) - _34290) / mix(float3(9.9999999747524270787835121154785e-07), _34258, _34300), _34300);
                        float3 _34326 = (_34290 + (_34258 * fast::max(fast::min(_34310.x, fast::min(_34310.y, _34310.z)), 0.0))) - _34235.xyz;
                        float3 _42337;
                        if (dot(_34326, _34326) > 9.9999999600419720025001879548654e-13)
                        {
                            _42337 = fast::normalize(_34326);
                        }
                        else
                        {
                            _42337 = _34258;
                        }
                        _42338 = _42337;
                    }
                    else
                    {
                        _42338 = _34258;
                    }
                    int _34343 = int(((device uint*)&_2472._m0[_34049 + 6])[0u]);
                    float2 _34393 = float2((precise::atan2(_42338.x, -_42338.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42338.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _34359 = _24160 * 5.0;
                    int _34362 = min(int(_34359), 4);
                    int _34433 = _34343 + _2543[_34362].x;
                    float2 _34440 = (_34393 * float2(_2543[_34362].yz)) - float2(0.5);
                    float2 _34442 = floor(_34440);
                    float2 _34445 = _34440 - _34442;
                    int _34448 = int(_34442.x);
                    int _34451 = int(_34442.y);
                    int _42339;
                    if (_34448 < 0)
                    {
                        _42339 = _34448 + _2543[_34362].y;
                    }
                    else
                    {
                        _42339 = _34448;
                    }
                    int _42340;
                    if (_42339 >= _2543[_34362].y)
                    {
                        _42340 = _42339 - _2543[_34362].y;
                    }
                    else
                    {
                        _42340 = _42339;
                    }
                    int _34471 = _42340 + 1;
                    int _45005 = (_34471 == _2543[_34362].y) ? 0 : _34471;
                    int _34539 = _34433 + (max(_34451, 0) * _2543[_34362].y);
                    int _34541 = _34539 + _42340;
                    int _34543 = _34541 >> 1;
                    uint2 _42346;
                    if ((_34541 & 1) == 0)
                    {
                        _42346 = _2472._m0[_34543].xy;
                    }
                    else
                    {
                        _42346 = _2472._m0[_34543].zw;
                    }
                    int _34579 = _34539 + _45005;
                    int _34581 = _34579 >> 1;
                    uint2 _42348;
                    if ((_34579 & 1) == 0)
                    {
                        _42348 = _2472._m0[_34581].xy;
                    }
                    else
                    {
                        _42348 = _2472._m0[_34581].zw;
                    }
                    int _34615 = _34433 + (min((_34451 + 1), (_2543[_34362].z - 1)) * _2543[_34362].y);
                    int _34617 = _34615 + _42340;
                    int _34619 = _34617 >> 1;
                    uint2 _42351;
                    if ((_34617 & 1) == 0)
                    {
                        _42351 = _2472._m0[_34619].xy;
                    }
                    else
                    {
                        _42351 = _2472._m0[_34619].zw;
                    }
                    int _34655 = _34615 + _45005;
                    int _34657 = _34655 >> 1;
                    uint2 _42352;
                    if ((_34655 & 1) == 0)
                    {
                        _42352 = _2472._m0[_34657].xy;
                    }
                    else
                    {
                        _42352 = _2472._m0[_34657].zw;
                    }
                    float3 _34517 = float3(_34445.x);
                    int _34368 = _34362 + 1;
                    int _34720 = _34343 + _2543[_34368].x;
                    float2 _34727 = (_34393 * float2(_2543[_34368].yz)) - float2(0.5);
                    float2 _34729 = floor(_34727);
                    float2 _34732 = _34727 - _34729;
                    int _34735 = int(_34729.x);
                    int _34738 = int(_34729.y);
                    int _42353;
                    if (_34735 < 0)
                    {
                        _42353 = _34735 + _2543[_34368].y;
                    }
                    else
                    {
                        _42353 = _34735;
                    }
                    int _42354;
                    if (_42353 >= _2543[_34368].y)
                    {
                        _42354 = _42353 - _2543[_34368].y;
                    }
                    else
                    {
                        _42354 = _42353;
                    }
                    int _34758 = _42354 + 1;
                    int _45006 = (_34758 == _2543[_34368].y) ? 0 : _34758;
                    int _34826 = _34720 + (max(_34738, 0) * _2543[_34368].y);
                    int _34828 = _34826 + _42354;
                    int _34830 = _34828 >> 1;
                    uint2 _42360;
                    if ((_34828 & 1) == 0)
                    {
                        _42360 = _2472._m0[_34830].xy;
                    }
                    else
                    {
                        _42360 = _2472._m0[_34830].zw;
                    }
                    int _34866 = _34826 + _45006;
                    int _34868 = _34866 >> 1;
                    uint2 _42362;
                    if ((_34866 & 1) == 0)
                    {
                        _42362 = _2472._m0[_34868].xy;
                    }
                    else
                    {
                        _42362 = _2472._m0[_34868].zw;
                    }
                    int _34902 = _34720 + (min((_34738 + 1), (_2543[_34368].z - 1)) * _2543[_34368].y);
                    int _34904 = _34902 + _42354;
                    int _34906 = _34904 >> 1;
                    uint2 _42365;
                    if ((_34904 & 1) == 0)
                    {
                        _42365 = _2472._m0[_34906].xy;
                    }
                    else
                    {
                        _42365 = _2472._m0[_34906].zw;
                    }
                    int _34942 = _34902 + _45006;
                    int _34944 = _34942 >> 1;
                    uint2 _42366;
                    if ((_34942 & 1) == 0)
                    {
                        _42366 = _2472._m0[_34944].xy;
                    }
                    else
                    {
                        _42366 = _2472._m0[_34944].zw;
                    }
                    float3 _34804 = float3(_34732.x);
                    float3 _34098 = mix(mix(mix(float3(float2(as_type<half2>(_42346.x)), float2(as_type<half2>(_42346.y)).x), float3(float2(as_type<half2>(_42348.x)), float2(as_type<half2>(_42348.y)).x), _34517), mix(float3(float2(as_type<half2>(_42351.x)), float2(as_type<half2>(_42351.y)).x), float3(float2(as_type<half2>(_42352.x)), float2(as_type<half2>(_42352.y)).x), _34517), float3(_34445.y)), mix(mix(float3(float2(as_type<half2>(_42360.x)), float2(as_type<half2>(_42360.y)).x), float3(float2(as_type<half2>(_42362.x)), float2(as_type<half2>(_42362.y)).x), _34804), mix(float3(float2(as_type<half2>(_42365.x)), float2(as_type<half2>(_42365.y)).x), float3(float2(as_type<half2>(_42366.x)), float2(as_type<half2>(_42366.y)).x), _34804), float3(_34732.y)), float3(_34359 - float(_34362))) * _34235.w;
                    float _34102 = _42336 * (1.0 - _42335);
                    _44623 = _42401 + (_34098 * _34102);
                    _44622 = _42335 + _34102;
                }
                _42444 = _42401 + (_42332 * (1.0 - _42335));
            }
            else
            {
                _42444 = _42332;
            }
            float2 _42445;
            if (_30678)
            {
                _42445 = _3819.sample(_3821, (((float2(_23845, _24160) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _35011 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24160) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _35013 = _35011.x;
                _42445 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_35013 * _35013, exp2((-9.27999973297119140625) * _23845)) * _35013) + _35011.y)) + _35011.zw;
            }
            float3 _24181 = (_23853 * _42445.x) + float3(_42445.y);
            float3 _24199 = _42492 + ((_24181 * _42444) * _42132);
            _44070 = _24199;
            _43408 = ((_42074 * (1.0 - _42134)) * ((_42457 * (float3(1.0) - _23853)) + (((float3(1.0) - _24181) * _42423) * _42132))) + _24199;
        }
        _44050 = _44070;
        _43404 = _43408;
    }
    float4 _8044 = _8039.sample(_3720, _7291);
    float _8065 = -length(_7624);
    float _43614;
    if (_487._m9.w != 0.0)
    {
        float _8089 = _487._m9.w * (in.m_4749 - _487._m6.xyz).y;
        float _43611;
        if (abs(_8089) < 9.9999997473787516355514526367188e-05)
        {
            _43611 = 1.0 - (0.5 * _8089);
        }
        else
        {
            _43611 = (1.0 - exp(fast::min(-_8089, 60.0))) / _8089;
        }
        _43614 = 1.0 - exp((_8065 * (_487._m7.w * exp(fast::min((-_487._m9.w) * (_487._m6.y - _487._m6.w), 30.0)))) * _43611);
    }
    else
    {
        _43614 = 1.0 - exp(_8065 * _487._m7.w);
    }
    float3 _44045;
    if (_487._m34.z > 0.5)
    {
        float3 _43833;
        if (_487._m29.x > 0.5)
        {
            float _35089 = (_487._m29.z * _41275.x) - (_487._m29.w * _41275.z);
            float _35102 = (_487._m29.w * _41275.x) + (_487._m29.z * _41275.z);
            float _35120 = 1.09254801273345947265625 * _35089;
            spvUnsafeArray<float, 9> _38106 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41275.y, 0.48860299587249755859375 * _35102, 0.48860299587249755859375 * _35089, _35120 * _41275.y, (1.09254801273345947265625 * _41275.y) * _35102, 0.3153919875621795654296875 * (((3.0 * _35102) * _35102) - 1.0), _35120 * _35102, 0.546274006366729736328125 * ((_35089 * _35089) - (_41275.y * _41275.y)) });
            spvUnsafeArray<float, 9> _35034 = _38106;
            float3 _43832;
            _43832 = float3(0.0);
            for (int _43831 = 0; _43831 < 9; )
            {
                _43832 += (_3718.read(uint2((int2(496, 256) + int2(_43831, 0))), 0).xyz * _35034[_43831]);
                _43831++;
                continue;
            }
            _43833 = fast::max(_43832, float3(0.0)) * _487._m29.y;
        }
        else
        {
            _43833 = mix(_487._m9.xyz, _487._m8.xyz, float3((_41275.y * 0.5) + 0.5)) * _487._m8.w;
        }
        float3 _43838;
        if (_487._m34.y > 0.5)
        {
            int _35297 = int(_487._m34.y);
            int _35300 = int(_487._m34.x);
            float3 _43837;
            _43837 = _43833;
            float3 _44744;
            for (int _43836 = 0; _43836 < _35297; _43837 = _44744, _43836++)
            {
                int _35312 = 8 * (_35300 + _43836);
                float4 _35521 = as_type<float4>(_2472._m0[_35312 + 3]);
                float4 _35565 = as_type<float4>(_2472._m0[_35312]);
                float4 _35571 = as_type<float4>(_2472._m0[_35312 + 1]);
                float4 _35577 = as_type<float4>(_2472._m0[_35312 + 2]);
                float3 _35539 = _35565.xyz;
                float _35543 = _35565.w;
                float3 _35546 = _35571.xyz;
                float _35550 = _35571.w;
                float3 _35553 = _35577.xyz;
                float _35557 = _35577.w;
                float3 _35559 = float3(dot(_35539, in.m_4749) + _35543, dot(_35546, in.m_4749) + _35550, dot(_35553, in.m_4749) + _35557);
                float3 _35321 = _35521.xyz;
                float _35323 = _35521.w;
                float _44390;
                do
                {
                    float3 _35589 = _35321 - abs(_35559);
                    float _35597 = fast::min(_35589.x, fast::min(_35589.y, _35589.z));
                    if (_35597 <= 0.0)
                    {
                        _44390 = 0.0;
                        break;
                    }
                    if (_35323 <= 0.0)
                    {
                        _44390 = 1.0;
                        break;
                    }
                    float _35609 = fast::min(_35597 / _35323, 1.0);
                    _44390 = (_35609 * _35609) * (3.0 - (2.0 * _35609));
                    break;
                } while(false);
                if (_44390 <= 0.0)
                {
                    _44744 = _43837;
                    continue;
                }
                float3 _35332 = as_type<float4>(_2472._m0[_35312 + 4]).xyz;
                float4 _35630 = as_type<float4>(_2472._m0[_35312 + 5]);
                int _35636 = int(((device uint*)&_2472._m0[_35312 + 6])[0u]);
                float _35646 = dot(_35539, _41275);
                float _35652 = dot(_35546, _41275);
                float _35658 = dot(_35553, _41275);
                float3 _35659 = float3(_35646, _35652, _35658);
                float3 _35352 = (in.m_4749 + (_41275 * _35630.x)) + (_7625 * _35630.y);
                float3 _35371 = fast::clamp((((float3(dot(_35539, _35352) + _35543, dot(_35546, _35352) + _35550, dot(_35553, _35352) + _35557) + _35321) / fast::max(_35321 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _35332) - float3(0.5), float3(0.0), _35332 - float3(1.0));
                int3 _35373 = int3(_35332);
                int3 _35380 = min(int3(_35371), max((_35373 - int3(2)), int3(0)));
                float3 _35384 = _35371 - float3(_35380);
                float _35739 = 0.48860299587249755859375 * _35652;
                float _35742 = 0.48860299587249755859375 * _35658;
                float _35745 = 0.48860299587249755859375 * _35646;
                float _35750 = 1.09254801273345947265625 * _35646;
                float _35753 = _35750 * _35652;
                float _35759 = (1.09254801273345947265625 * _35652) * _35658;
                float _35767 = 0.3153919875621795654296875 * (((3.0 * _35658) * _35658) - 1.0);
                float _35773 = _35750 * _35658;
                float _35787 = 0.546274006366729736328125 * ((_35646 * _35646) - (_35652 * _35652));
                int3 _35806 = _35373 - int3(1);
                int3 _35807 = min(_35380, _35806);
                int _35812 = _35373.x;
                int _35816 = _35373.y;
                int _35824 = _35636 + ((_35807.x + (_35812 * (_35807.y + (_35816 * _35807.z)))) * 4);
                float3 _35827 = float3(1.0) - _35384;
                float3 _35845 = (((((float3(_35807) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _35855 = dot(_35845 * rsqrt(fast::max(dot(_35845, _35845), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                float _35858 = _35827.x;
                float _35860 = _35827.y;
                float _35861 = _35858 * _35860;
                float _35863 = _35827.z;
                int _35887 = _35824 + 3;
                float _35873 = ((_35861 * _35863) * ((0.25 * (_35855 * _35855)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_35887])[1u])).y > 0.5);
                int _35917 = _35824 + 1;
                int _35921 = _35824 + 2;
                float2 _35933 = float2(as_type<half2>(_2472._m0[_35824].y));
                float2 _35942 = float2(as_type<half2>(_2472._m0[_35917].x));
                float2 _35951 = float2(as_type<half2>(_2472._m0[_35917].w));
                float2 _35960 = float2(as_type<half2>(_2472._m0[_35921].z));
                float3 _36048 = (((((((float3(float2(as_type<half2>(_2472._m0[_35824].x)), _35933.x) * 0.2820949852466583251953125) + (float3(_35933.y, float2(as_type<half2>(_2472._m0[_35824].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_35824].w)), _35942.x) * _35742)) + (float3(_35942.y, float2(as_type<half2>(_2472._m0[_35917].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_35917].z)), _35951.x) * _35753)) + (float3(_35951.y, float2(as_type<half2>(_2472._m0[_35921].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_35921].y)), _35960.x) * _35767)) + (float3(_35960.y, float2(as_type<half2>(_2472._m0[_35921].w))) * _35773);
                int3 _36076 = min((_35380 + int3(1, 0, 0)), _35806);
                int _36093 = _35636 + ((_36076.x + (_35812 * (_36076.y + (_35816 * _36076.z)))) * 4);
                float3 _36114 = (((((float3(_36076) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _36124 = dot(_36114 * rsqrt(fast::max(dot(_36114, _36114), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                float _36130 = _35384.x * _35860;
                int _36156 = _36093 + 3;
                float _36142 = ((_36130 * _35863) * ((0.25 * (_36124 * _36124)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36156])[1u])).y > 0.5);
                int _36186 = _36093 + 1;
                int _36190 = _36093 + 2;
                float2 _36202 = float2(as_type<half2>(_2472._m0[_36093].y));
                float2 _36211 = float2(as_type<half2>(_2472._m0[_36186].x));
                float2 _36220 = float2(as_type<half2>(_2472._m0[_36186].w));
                float2 _36229 = float2(as_type<half2>(_2472._m0[_36190].z));
                float3 _36317 = (((((((float3(float2(as_type<half2>(_2472._m0[_36093].x)), _36202.x) * 0.2820949852466583251953125) + (float3(_36202.y, float2(as_type<half2>(_2472._m0[_36093].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_36093].w)), _36211.x) * _35742)) + (float3(_36211.y, float2(as_type<half2>(_2472._m0[_36186].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_36186].z)), _36220.x) * _35753)) + (float3(_36220.y, float2(as_type<half2>(_2472._m0[_36190].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_36190].y)), _36229.x) * _35767)) + (float3(_36229.y, float2(as_type<half2>(_2472._m0[_36190].w))) * _35773);
                int3 _36345 = min((_35380 + int3(0, 1, 0)), _35806);
                int _36362 = _35636 + ((_36345.x + (_35812 * (_36345.y + (_35816 * _36345.z)))) * 4);
                float3 _36383 = (((((float3(_36345) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _36393 = dot(_36383 * rsqrt(fast::max(dot(_36383, _36383), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                float _36399 = _35858 * _35384.y;
                int _36425 = _36362 + 3;
                float _36411 = ((_36399 * _35863) * ((0.25 * (_36393 * _36393)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36425])[1u])).y > 0.5);
                int _36455 = _36362 + 1;
                int _36459 = _36362 + 2;
                float2 _36471 = float2(as_type<half2>(_2472._m0[_36362].y));
                float2 _36480 = float2(as_type<half2>(_2472._m0[_36455].x));
                float2 _36489 = float2(as_type<half2>(_2472._m0[_36455].w));
                float2 _36498 = float2(as_type<half2>(_2472._m0[_36459].z));
                float3 _36586 = (((((((float3(float2(as_type<half2>(_2472._m0[_36362].x)), _36471.x) * 0.2820949852466583251953125) + (float3(_36471.y, float2(as_type<half2>(_2472._m0[_36362].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_36362].w)), _36480.x) * _35742)) + (float3(_36480.y, float2(as_type<half2>(_2472._m0[_36455].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_36455].z)), _36489.x) * _35753)) + (float3(_36489.y, float2(as_type<half2>(_2472._m0[_36459].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_36459].y)), _36498.x) * _35767)) + (float3(_36498.y, float2(as_type<half2>(_2472._m0[_36459].w))) * _35773);
                int3 _36614 = min((_35380 + int3(1, 1, 0)), _35806);
                int _36631 = _35636 + ((_36614.x + (_35812 * (_36614.y + (_35816 * _36614.z)))) * 4);
                float3 _36652 = (((((float3(_36614) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _36662 = dot(_36652 * rsqrt(fast::max(dot(_36652, _36652), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                float _36668 = _35384.x * _35384.y;
                int _36694 = _36631 + 3;
                float _36680 = ((_36668 * _35863) * ((0.25 * (_36662 * _36662)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36694])[1u])).y > 0.5);
                int _36724 = _36631 + 1;
                int _36728 = _36631 + 2;
                float2 _36740 = float2(as_type<half2>(_2472._m0[_36631].y));
                float2 _36749 = float2(as_type<half2>(_2472._m0[_36724].x));
                float2 _36758 = float2(as_type<half2>(_2472._m0[_36724].w));
                float2 _36767 = float2(as_type<half2>(_2472._m0[_36728].z));
                float3 _36855 = (((((((float3(float2(as_type<half2>(_2472._m0[_36631].x)), _36740.x) * 0.2820949852466583251953125) + (float3(_36740.y, float2(as_type<half2>(_2472._m0[_36631].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_36631].w)), _36749.x) * _35742)) + (float3(_36749.y, float2(as_type<half2>(_2472._m0[_36724].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_36724].z)), _36758.x) * _35753)) + (float3(_36758.y, float2(as_type<half2>(_2472._m0[_36728].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_36728].y)), _36767.x) * _35767)) + (float3(_36767.y, float2(as_type<half2>(_2472._m0[_36728].w))) * _35773);
                int3 _36883 = min((_35380 + int3(0, 0, 1)), _35806);
                int _36900 = _35636 + ((_36883.x + (_35812 * (_36883.y + (_35816 * _36883.z)))) * 4);
                float3 _36921 = (((((float3(_36883) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _36931 = dot(_36921 * rsqrt(fast::max(dot(_36921, _36921), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                int _36963 = _36900 + 3;
                float _36949 = ((_35861 * _35384.z) * ((0.25 * (_36931 * _36931)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_36963])[1u])).y > 0.5);
                int _36993 = _36900 + 1;
                int _36997 = _36900 + 2;
                float2 _37009 = float2(as_type<half2>(_2472._m0[_36900].y));
                float2 _37018 = float2(as_type<half2>(_2472._m0[_36993].x));
                float2 _37027 = float2(as_type<half2>(_2472._m0[_36993].w));
                float2 _37036 = float2(as_type<half2>(_2472._m0[_36997].z));
                float3 _37124 = (((((((float3(float2(as_type<half2>(_2472._m0[_36900].x)), _37009.x) * 0.2820949852466583251953125) + (float3(_37009.y, float2(as_type<half2>(_2472._m0[_36900].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_36900].w)), _37018.x) * _35742)) + (float3(_37018.y, float2(as_type<half2>(_2472._m0[_36993].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_36993].z)), _37027.x) * _35753)) + (float3(_37027.y, float2(as_type<half2>(_2472._m0[_36997].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_36997].y)), _37036.x) * _35767)) + (float3(_37036.y, float2(as_type<half2>(_2472._m0[_36997].w))) * _35773);
                float4 _35451 = (((float4((_36048 + (float3(float2(as_type<half2>(_2472._m0[_35887].x)), float2(as_type<half2>(_2472._m0[_35887].y)).x) * _35787)) * _35873, _35873) + float4((_36317 + (float3(float2(as_type<half2>(_2472._m0[_36156].x)), float2(as_type<half2>(_2472._m0[_36156].y)).x) * _35787)) * _36142, _36142)) + float4((_36586 + (float3(float2(as_type<half2>(_2472._m0[_36425].x)), float2(as_type<half2>(_2472._m0[_36425].y)).x) * _35787)) * _36411, _36411)) + float4((_36855 + (float3(float2(as_type<half2>(_2472._m0[_36694].x)), float2(as_type<half2>(_2472._m0[_36694].y)).x) * _35787)) * _36680, _36680)) + float4((_37124 + (float3(float2(as_type<half2>(_2472._m0[_36963].x)), float2(as_type<half2>(_2472._m0[_36963].y)).x) * _35787)) * _36949, _36949);
                int3 _37152 = min((_35380 + int3(1, 0, 1)), _35806);
                int _37169 = _35636 + ((_37152.x + (_35812 * (_37152.y + (_35816 * _37152.z)))) * 4);
                float3 _37190 = (((((float3(_37152) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _37200 = dot(_37190 * rsqrt(fast::max(dot(_37190, _37190), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                int _37232 = _37169 + 3;
                float _37218 = ((_36130 * _35384.z) * ((0.25 * (_37200 * _37200)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37232])[1u])).y > 0.5);
                int _37262 = _37169 + 1;
                int _37266 = _37169 + 2;
                float2 _37278 = float2(as_type<half2>(_2472._m0[_37169].y));
                float2 _37287 = float2(as_type<half2>(_2472._m0[_37262].x));
                float2 _37296 = float2(as_type<half2>(_2472._m0[_37262].w));
                float2 _37305 = float2(as_type<half2>(_2472._m0[_37266].z));
                float3 _37393 = (((((((float3(float2(as_type<half2>(_2472._m0[_37169].x)), _37278.x) * 0.2820949852466583251953125) + (float3(_37278.y, float2(as_type<half2>(_2472._m0[_37169].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_37169].w)), _37287.x) * _35742)) + (float3(_37287.y, float2(as_type<half2>(_2472._m0[_37262].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_37262].z)), _37296.x) * _35753)) + (float3(_37296.y, float2(as_type<half2>(_2472._m0[_37266].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_37266].y)), _37305.x) * _35767)) + (float3(_37305.y, float2(as_type<half2>(_2472._m0[_37266].w))) * _35773);
                int3 _37421 = min((_35380 + int3(0, 1, 1)), _35806);
                int _37438 = _35636 + ((_37421.x + (_35812 * (_37421.y + (_35816 * _37421.z)))) * 4);
                float3 _37459 = (((((float3(_37421) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _37469 = dot(_37459 * rsqrt(fast::max(dot(_37459, _37459), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                int _37501 = _37438 + 3;
                float _37487 = ((_36399 * _35384.z) * ((0.25 * (_37469 * _37469)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37501])[1u])).y > 0.5);
                int _37531 = _37438 + 1;
                int _37535 = _37438 + 2;
                float2 _37547 = float2(as_type<half2>(_2472._m0[_37438].y));
                float2 _37556 = float2(as_type<half2>(_2472._m0[_37531].x));
                float2 _37565 = float2(as_type<half2>(_2472._m0[_37531].w));
                float2 _37574 = float2(as_type<half2>(_2472._m0[_37535].z));
                float3 _37662 = (((((((float3(float2(as_type<half2>(_2472._m0[_37438].x)), _37547.x) * 0.2820949852466583251953125) + (float3(_37547.y, float2(as_type<half2>(_2472._m0[_37438].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_37438].w)), _37556.x) * _35742)) + (float3(_37556.y, float2(as_type<half2>(_2472._m0[_37531].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_37531].z)), _37565.x) * _35753)) + (float3(_37565.y, float2(as_type<half2>(_2472._m0[_37535].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_37535].y)), _37574.x) * _35767)) + (float3(_37574.y, float2(as_type<half2>(_2472._m0[_37535].w))) * _35773);
                int3 _37690 = min((_35380 + int3(1)), _35806);
                int _37707 = _35636 + ((_37690.x + (_35812 * (_37690.y + (_35816 * _37690.z)))) * 4);
                float3 _37728 = (((((float3(_37690) + float3(0.5)) / _35332) * _35321) * 2.0) - _35321) - _35559;
                float _37738 = dot(_37728 * rsqrt(fast::max(dot(_37728, _37728), 1.0000000133514319600180897396058e-10)), _35659) + 1.0;
                int _37770 = _37707 + 3;
                float _37756 = ((_36668 * _35384.z) * ((0.25 * (_37738 * _37738)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_2472._m0[_37770])[1u])).y > 0.5);
                int _37800 = _37707 + 1;
                int _37804 = _37707 + 2;
                float2 _37816 = float2(as_type<half2>(_2472._m0[_37707].y));
                float2 _37825 = float2(as_type<half2>(_2472._m0[_37800].x));
                float2 _37834 = float2(as_type<half2>(_2472._m0[_37800].w));
                float2 _37843 = float2(as_type<half2>(_2472._m0[_37804].z));
                float3 _37931 = (((((((float3(float2(as_type<half2>(_2472._m0[_37707].x)), _37816.x) * 0.2820949852466583251953125) + (float3(_37816.y, float2(as_type<half2>(_2472._m0[_37707].z))) * _35739)) + (float3(float2(as_type<half2>(_2472._m0[_37707].w)), _37825.x) * _35742)) + (float3(_37825.y, float2(as_type<half2>(_2472._m0[_37800].y))) * _35745)) + (float3(float2(as_type<half2>(_2472._m0[_37800].z)), _37834.x) * _35753)) + (float3(_37834.y, float2(as_type<half2>(_2472._m0[_37804].x))) * _35759)) + (float3(float2(as_type<half2>(_2472._m0[_37804].y)), _37843.x) * _35767)) + (float3(_37843.y, float2(as_type<half2>(_2472._m0[_37804].w))) * _35773);
                float4 _35490 = ((_35451 + float4((_37393 + (float3(float2(as_type<half2>(_2472._m0[_37232].x)), float2(as_type<half2>(_2472._m0[_37232].y)).x) * _35787)) * _37218, _37218)) + float4((_37662 + (float3(float2(as_type<half2>(_2472._m0[_37501].x)), float2(as_type<half2>(_2472._m0[_37501].y)).x) * _35787)) * _37487, _37487)) + float4((_37931 + (float3(float2(as_type<half2>(_2472._m0[_37770].x)), float2(as_type<half2>(_2472._m0[_37770].y)).x) * _35787)) * _37756, _37756);
                float _35494 = _35490.w;
                float3 _44745;
                if (_35494 > 9.9999997473787516355514526367188e-06)
                {
                    _44745 = mix(_43837, (fast::max(_35490.xyz, float3(0.0)) / float3(_35494)) * _35630.z, float3(_44390));
                }
                else
                {
                    _44745 = _43837;
                }
                _44744 = _44745;
            }
            _43838 = _43837;
        }
        else
        {
            _43838 = _43833;
        }
        _44045 = _43838 * _42132;
    }
    else
    {
        _44045 = mix(mix(_43404, _42074, float3(_4063._m1.y)) + (((_4063._m5.xyz * _8044.xyz) * (float3(1.0) + in.m_7638.yzw)) * in.m_7954.z), _487._m7.xyz, float3(_43614));
    }
    float3 _44085;
    if (_487._m33.w > 0.5)
    {
        _44085 = _44045 / (float3(1.0) + _44045);
    }
    else
    {
        _44085 = _44045;
    }
    bool _8190 = _4991._m1.w > 0.5;
    bool _8196;
    if (_8190)
    {
        _8196 = _487._m33.w < 0.5;
    }
    else
    {
        _8196 = _8190;
    }
    float _44086;
    if (_8196)
    {
        _44086 = (-1.0) - fast::max(dot(_44050 * (1.0 - _43614), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _44086 = ((in.m_7310.w * _4063._m0.w) * _40970.w) * in.m_7330.w;
    }
    out.m_8213 = float4(_44085, _44086);
    float2 _44389;
    do
    {
        if (in.m_8223.w <= 0.0)
        {
            _44389 = float2(0.0);
            break;
        }
        _44389 = ((in.m_8223.xy / float2(in.m_8223.w)) - (in.m_8222.xy / float2(in.m_8222.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_8221 = _44389;
    return out;
}

