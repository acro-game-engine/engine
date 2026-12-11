// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 27b2791cecd48458
// glsl-fnv1a64: 1ae9cada3c0054df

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

struct _217
{
    float4 _m0[1];
};

struct _535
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

struct _1649
{
    uint _m0[1];
};

struct _2228
{
    float4 _m0[1024];
};

struct _2263
{
    float4 _m0[1024];
};

struct _2271
{
    float4 _m0[1024];
};

struct _2366
{
    uint4 _m0[1024];
};

struct _2388
{
    uint4 _m0[1024];
};

struct _2623
{
    float4 _m0;
};

struct _2716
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

constant spvUnsafeArray<float3, 4> _1131 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1447 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1456 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2064 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3431 [[color(0)]];
    float2 m_3439 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2238 [[user(locn0)]];
    float3 m_2608 [[user(locn1)]];
    float2 m_2603 [[user(locn2)]];
    float4 m_2620 [[user(locn3)]];
    float4 m_2771 [[user(locn5)]];
    float4 m_3440 [[user(locn6)]];
    float4 m_3441 [[user(locn7)]];
    float4 m_2661 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2716& _2718 [[buffer(2)]], constant _2228& _2230 [[buffer(3)]], constant _2263& _2265 [[buffer(4)]], constant _2271& _2273 [[buffer(5)]], constant _2366& _2368 [[buffer(6)]], constant _2388& _2390 [[buffer(7)]], constant _535& _537 [[buffer(15)]], constant _2623& _2625 [[buffer(16)]], const device _217& _219 [[buffer(20)]], const device _1649& _1651 [[buffer(22)]], texture2d<float> _555 [[texture(0)]], texture2d<float> _414 [[texture(1)]], texture2d<float> _301 [[texture(2)]], texture2d<float> _435 [[texture(3)]], texture2d<float> _2554 [[texture(4)]], texture2d<float> _317 [[texture(5)]], texture2d<float> _2003 [[texture(6)]], texture2d<float> _2108 [[texture(7)]], sampler _555Smplr [[sampler(0)]], sampler _303 [[sampler(1)]], sampler _2110 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _3554 = int(_219._m0[0].x + 0.5);
    int _3558 = int(_219._m0[0].y + 0.5);
    float2 _3566 = (in.m_2603 * _219._m0[0].z) + float2(_219._m0[0].w);
    float4 _3518 = _301.sample(_303, _3566, level(0.0));
    float4 _8772;
    if (_3554 > 4)
    {
        _8772 = _317.sample(_303, _3566, level(0.0));
    }
    else
    {
        _8772 = float4(0.0);
    }
    float4 _3519 = _8772;
    float2 _3588 = (in.m_2603 - float2(0.5)) * _219._m0[1].xy;
    float2 _3590 = dfdx(_3588);
    float2 _3592 = dfdy(_3588);
    float3 _8777;
    float3 _8781;
    float _8784;
    _8784 = 0.0;
    _8781 = float3(0.0);
    _8777 = float3(0.0);
    float3 _9587;
    float3 _9589;
    float _9590;
    for (int _8773 = 0; _8773 < 8; _8784 = _9590, _8781 = _9589, _8777 = _9587, _8773++)
    {
        if (_8773 >= _3554)
        {
            break;
        }
        float _8774;
        if (_8773 < 4)
        {
            _8774 = _3518[_8773];
        }
        else
        {
            _8774 = _3519[_8773 - 4];
        }
        if (_8774 < 0.001953125)
        {
            _9590 = _8784;
            _9589 = _8781;
            _9587 = _8777;
            continue;
        }
        int _3622 = 3 + (_8773 / 4);
        int _3624 = spvSMod(_8773, 4);
        float2 _3632 = _3590 * ((device float*)&_219._m0[_3622])[_3624];
        float2 _3635 = _3592 * ((device float*)&_219._m0[_3622])[_3624];
        float _3738 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_3632, _3632), dot(_3635, _3635)) * _219._m0[2].w) * _219._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_219._m0[2].w) - 2.0, 0.0));
        float _3751 = float(_8773);
        float _3766 = (0.5 * exp2(ceil(_3738))) / _219._m0[2].w;
        float2 _3780 = (float2(mod(_3751, _219._m0[2].y), floor(_3751 / _219._m0[2].y)) + fast::clamp(fract(_3588 * ((device float*)&_219._m0[_3622])[_3624]), float2(_3766), float2(1.0 - _3766))) / _219._m0[2].yz;
        float3 _8778;
        if (((_3558 >> _8773) & 1) != 0)
        {
            float3 _3669 = (_435.sample(_303, _3780, level(_3738)).xyz * 2.0) - float3(1.0);
            float2 _3674 = _3669.xy * _219._m0[1].z;
            float3 _8542 = _3669;
            _8542.x = _3674.x;
            _8542.y = _3674.y;
            _8778 = _8542;
        }
        else
        {
            _8778 = float3(0.0, 0.0, 1.0);
        }
        _9590 = _8784 + _8774;
        _9589 = _8781 + (_8778 * _8774);
        _9587 = _8777 + (_414.sample(_303, _3780, level(_3738)).xyz * _8774);
    }
    bool _3693 = _8784 > 0.0;
    float _8788;
    if (_3693)
    {
        _8788 = 1.0 / _8784;
    }
    else
    {
        _8788 = 0.0;
    }
    float3 _8794;
    if (_3693)
    {
        _8794 = _8781 * _8788;
    }
    else
    {
        _8794 = float3(0.0, 0.0, 1.0);
    }
    float3 _2635 = in.m_2620.xyz * fast::max(_8777 * _8788, float3(0.0));
    if (_2625._m0.y > 0.5)
    {
        if (1.0 < _2625._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _2659 = fast::normalize(in.m_2608);
    float3 _2670 = in.m_2661.xyz - (_2659 * dot(_2659, in.m_2661.xyz));
    bool _2675 = dot(_2670, _2670) > 9.9999999600419720025001879548654e-13;
    bool _2682;
    if (_2675)
    {
        _2682 = dot(_8794, _8794) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _2682 = _2675;
    }
    float3 _8800;
    if (_2682)
    {
        float3 _2686 = fast::normalize(_2670);
        float3 _2698 = fast::normalize(_8794);
        _8800 = fast::normalize(((_2686 * _2698.x) + ((cross(_2659, _2686) * ((in.m_2661.w < 0.0) ? (-1.0) : 1.0)) * _2698.y)) + (_2659 * _2698.z));
    }
    else
    {
        _8800 = _2659;
    }
    bool _2721 = _2718._m5.w > 0.5;
    float _8797;
    if (_2721)
    {
        _8797 = fast::clamp(_2718._m1.z, 0.0, 1.0);
    }
    else
    {
        _8797 = 0.0;
    }
    bool _2739;
    if (_2721)
    {
        _2739 = !gl_FrontFacing;
    }
    else
    {
        _2739 = _2721;
    }
    float3 _8910;
    if (_2739 && (_8797 <= 0.0))
    {
        _8910 = -_8800;
    }
    else
    {
        _8910 = _8800;
    }
    float3 _2751 = fast::normalize(_537._m4.xyz);
    float3 _2757 = _537._m6.xyz - in.m_2238;
    float3 _2758 = fast::normalize(_2757);
    float3 _2763 = fast::normalize(_2751 + _2758);
    float3 _2769 = _2659 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2774 = in.m_2771.x > 0.5;
    float3 _9012;
    float _9033;
    if ((_537._m5.w > 0.5) && _2774)
    {
        float _3817;
        float _8878;
        float3 _8879;
        do
        {
            int _3809 = int(_537._m21.x);
            _3817 = dot(_537._m20.xyz, in.m_2238) + _537._m20.w;
            int _8801;
            _8801 = 0;
            for (;;)
            {
                bool _3823 = _8801 < (_3809 - 1);
                bool _3831;
                if (_3823)
                {
                    _3831 = _3817 > _537._m16[_8801];
                }
                else
                {
                    _3831 = _3823;
                }
                if (_3831)
                {
                    _8801++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_3817 > _537._m16[_8801])
            {
                _8879 = float3(1.0);
                _8878 = 1.0;
                break;
            }
            float _3952;
            bool _3953;
            float _3849 = dot(_2769, _2751);
            float _3855 = sqrt(fast::max(1.0 - (_3849 * _3849), 0.0));
            float _8803;
            do
            {
                _3952 = _537._m25.z;
                _3953 = _3952 <= 0.0;
                if (_3953)
                {
                    _8803 = _537._m22.z;
                    break;
                }
                _8803 = fast::max(_537._m25.w * (length(float3(_537._m14[_8801][0].x, _537._m14[_8801][1].x, _537._m14[_8801][2].x)) / length(float3(_537._m14[0][0].x, _537._m14[0][1].x, _537._m14[0][2].x))), fast::min(_537._m25.w, 1.0));
                break;
            } while(false);
            float _8821;
            do
            {
                float4 _4010 = _537._m14[_8801] * float4(in.m_2238 + (_2769 * (_537._m18[_8801] * (1.0 + (_8803 * _3855)))), 1.0);
                float _4013 = _4010.x;
                bool _4014 = _4013 < 0.0;
                bool _4021;
                if (!_4014)
                {
                    _4021 = _4013 > 1.0;
                }
                else
                {
                    _4021 = _4014;
                }
                bool _4028;
                if (!_4021)
                {
                    _4028 = _4010.y < 0.0;
                }
                else
                {
                    _4028 = _4021;
                }
                bool _4035;
                if (!_4028)
                {
                    _4035 = _4010.y > 1.0;
                }
                else
                {
                    _4035 = _4028;
                }
                if (_4035)
                {
                    _8821 = 1.0;
                    break;
                }
                float2 _4048 = float2(float(_8801 & 1), float(_8801 >> 1)) * _537._m23.xy;
                float _4055 = fast::min(_4010.z, 1.0) - _537._m19[_8801];
                float2 _4078 = _4048 + (_4010.xy * _537._m23.xy);
                float2 _4091 = _537._m22.xy * 0.5;
                float4 _4104 = float4(_4048 + _4091, (_4048 + _537._m23.xy) - _4091);
                float _8819;
                do
                {
                    int _4121 = int(_3952);
                    if (_4121 > 0)
                    {
                        float2 _4155 = _537._m22.xy * _8803;
                        float _4157 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _4165 = 1.0 / float(_4121);
                        float _8817;
                        float _8818;
                        float2 _8820;
                        _8820 = float2(cos(_4157), sin(_4157));
                        _8818 = 0.0;
                        _8817 = 0.0;
                        for (int _8816 = 0; _8816 < _4121; )
                        {
                            float _4176 = (float(_8816) + 0.5) * _4165;
                            float _4183 = 1.0 - (0.5 * _4176);
                            float2 _4193 = fast::clamp(_4078 + ((_8820 * sqrt(_4176)) * _4155), _4104.xy, _4104.zw);
                            _8820 = float2((_8820.x * (-0.7373688220977783203125)) - (_8820.y * 0.675490319728851318359375), (_8820.x * 0.675490319728851318359375) + (_8820.y * (-0.7373688220977783203125)));
                            _8818 += _4183;
                            _8817 += (_4183 * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4193, _4055).xy, _4055));
                            _8816++;
                            continue;
                        }
                        _8819 = _8817 / _8818;
                        break;
                    }
                    float _8815;
                    do
                    {
                        int _4269 = int(_537._m22.z);
                        if (_4269 <= 0)
                        {
                            _8815 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_4078, _4104.xy, _4104.zw), _4055).xy, _4055);
                            break;
                        }
                        float2 _4292 = (_4078 / _537._m22.xy) + float2(0.5);
                        float2 _4293 = floor(_4292);
                        float2 _4298 = _4292 - _4293;
                        float2 _4301 = _4293 - float2(0.5);
                        bool _4305 = _4269 == 1;
                        spvUnsafeArray<float2, 3> _4253;
                        spvUnsafeArray<float2, 3> _4254;
                        if (_4305)
                        {
                            float2 _4308 = _4298 * 2.0;
                            _4253[0] = float2(3.0) - _4308;
                            _4253[1] = float2(1.0) + _4308;
                            _4254[0] = ((float2(2.0) - _4298) / _4253[0]) - float2(1.0);
                            _4254[1] = (_4298 / _4253[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _4335 = _4298 * 3.0;
                            _4253[0] = float2(4.0) - _4335;
                            _4253[1] = float2(7.0);
                            _4253[2] = float2(1.0) + _4335;
                            _4254[0] = ((float2(3.0) - (_4298 * 2.0)) / _4253[0]) - float2(2.0);
                            _4254[1] = (float2(3.0) + _4298) / _4253[1];
                            _4254[2] = (_4298 / _4253[2]) + float2(2.0);
                        }
                        int _9659 = _4305 ? 2 : 3;
                        int _8805;
                        float _8808;
                        _8808 = 0.0;
                        _8805 = 0;
                        float _8814;
                        for (; _8805 < _9659; _8808 = _8814, _8805++)
                        {
                            _8814 = _8808;
                            for (int _8811 = 0; _8811 < _9659; )
                            {
                                float2 _4397 = fast::clamp(_537._m22.xy * (_4301 + float2(_4254[_8811].x, _4254[_8805].y)), _4104.xy, _4104.zw);
                                _8814 += ((_4253[_8811].x * _4253[_8805].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4397, _4055).xy, _4055));
                                _8811++;
                                continue;
                            }
                        }
                        _8815 = _8808 * (_4305 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _8819 = _8815;
                    break;
                } while(false);
                _8821 = _8819;
                break;
            } while(false);
            float3 _8873;
            float _8876;
            if (_3817 > _537._m17[_8801])
            {
                float _3891 = (_3817 - _537._m17[_8801]) / (_537._m16[_8801] - _537._m17[_8801]);
                int _3893 = _8801 + 1;
                float3 _8874;
                float _8877;
                if (_3893 < _3809)
                {
                    float _8832;
                    do
                    {
                        if (_3953)
                        {
                            _8832 = _537._m22.z;
                            break;
                        }
                        _8832 = fast::max(_537._m25.w * (length(float3(_537._m14[_3893][0].x, _537._m14[_3893][1].x, _537._m14[_3893][2].x)) / length(float3(_537._m14[0][0].x, _537._m14[0][1].x, _537._m14[0][2].x))), fast::min(_537._m25.w, 1.0));
                        break;
                    } while(false);
                    float _8851;
                    do
                    {
                        float4 _4496 = _537._m14[_3893] * float4(in.m_2238 + (_2769 * (_537._m18[_3893] * (1.0 + (_8832 * _3855)))), 1.0);
                        float _4499 = _4496.x;
                        bool _4500 = _4499 < 0.0;
                        bool _4507;
                        if (!_4500)
                        {
                            _4507 = _4499 > 1.0;
                        }
                        else
                        {
                            _4507 = _4500;
                        }
                        bool _4514;
                        if (!_4507)
                        {
                            _4514 = _4496.y < 0.0;
                        }
                        else
                        {
                            _4514 = _4507;
                        }
                        bool _4521;
                        if (!_4514)
                        {
                            _4521 = _4496.y > 1.0;
                        }
                        else
                        {
                            _4521 = _4514;
                        }
                        if (_4521)
                        {
                            _8851 = 1.0;
                            break;
                        }
                        float2 _4534 = float2(float(_3893 & 1), float(_3893 >> 1)) * _537._m23.xy;
                        float _4541 = fast::min(_4496.z, 1.0) - _537._m19[_3893];
                        float2 _4564 = _4534 + (_4496.xy * _537._m23.xy);
                        float2 _4577 = _537._m22.xy * 0.5;
                        float4 _4590 = float4(_4534 + _4577, (_4534 + _537._m23.xy) - _4577);
                        float _8849;
                        do
                        {
                            int _4607 = int(_3952);
                            if (_4607 > 0)
                            {
                                float2 _4641 = _537._m22.xy * _8832;
                                float _4643 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _4651 = 1.0 / float(_4607);
                                float _8847;
                                float _8848;
                                float2 _8850;
                                _8850 = float2(cos(_4643), sin(_4643));
                                _8848 = 0.0;
                                _8847 = 0.0;
                                for (int _8846 = 0; _8846 < _4607; )
                                {
                                    float _4662 = (float(_8846) + 0.5) * _4651;
                                    float _4669 = 1.0 - (0.5 * _4662);
                                    float2 _4679 = fast::clamp(_4564 + ((_8850 * sqrt(_4662)) * _4641), _4590.xy, _4590.zw);
                                    _8850 = float2((_8850.x * (-0.7373688220977783203125)) - (_8850.y * 0.675490319728851318359375), (_8850.x * 0.675490319728851318359375) + (_8850.y * (-0.7373688220977783203125)));
                                    _8848 += _4669;
                                    _8847 += (_4669 * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4679, _4541).xy, _4541));
                                    _8846++;
                                    continue;
                                }
                                _8849 = _8847 / _8848;
                                break;
                            }
                            float _8845;
                            do
                            {
                                int _4755 = int(_537._m22.z);
                                if (_4755 <= 0)
                                {
                                    _8845 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_4564, _4590.xy, _4590.zw), _4541).xy, _4541);
                                    break;
                                }
                                float2 _4778 = (_4564 / _537._m22.xy) + float2(0.5);
                                float2 _4779 = floor(_4778);
                                float2 _4784 = _4778 - _4779;
                                float2 _4787 = _4779 - float2(0.5);
                                bool _4791 = _4755 == 1;
                                spvUnsafeArray<float2, 3> _4739;
                                spvUnsafeArray<float2, 3> _4740;
                                if (_4791)
                                {
                                    float2 _4794 = _4784 * 2.0;
                                    _4739[0] = float2(3.0) - _4794;
                                    _4739[1] = float2(1.0) + _4794;
                                    _4740[0] = ((float2(2.0) - _4784) / _4739[0]) - float2(1.0);
                                    _4740[1] = (_4784 / _4739[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _4821 = _4784 * 3.0;
                                    _4739[0] = float2(4.0) - _4821;
                                    _4739[1] = float2(7.0);
                                    _4739[2] = float2(1.0) + _4821;
                                    _4740[0] = ((float2(3.0) - (_4784 * 2.0)) / _4739[0]) - float2(2.0);
                                    _4740[1] = (float2(3.0) + _4784) / _4739[1];
                                    _4740[2] = (_4784 / _4739[2]) + float2(2.0);
                                }
                                int _9661 = _4791 ? 2 : 3;
                                int _8835;
                                float _8838;
                                _8838 = 0.0;
                                _8835 = 0;
                                float _8844;
                                for (; _8835 < _9661; _8838 = _8844, _8835++)
                                {
                                    _8844 = _8838;
                                    for (int _8841 = 0; _8841 < _9661; )
                                    {
                                        float2 _4883 = fast::clamp(_537._m22.xy * (_4787 + float2(_4740[_8841].x, _4740[_8835].y)), _4590.xy, _4590.zw);
                                        _8844 += ((_4739[_8841].x * _4739[_8835].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4883, _4541).xy, _4541));
                                        _8841++;
                                        continue;
                                    }
                                }
                                _8845 = _8838 * (_4791 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _8849 = _8845;
                            break;
                        } while(false);
                        _8851 = _8849;
                        break;
                    } while(false);
                    _8877 = mix(_8821, _8851, _3891);
                    _8874 = mix(_1131[_8801], _1131[_3893], float3(_3891));
                }
                else
                {
                    _8877 = mix(_8821, 1.0, _3891);
                    _8874 = _1131[_8801];
                }
                _8876 = _8877;
                _8873 = _8874;
            }
            else
            {
                _8876 = _8821;
                _8873 = _1131[_8801];
            }
            _8879 = select(float3(1.0), _8873, bool3(_537._m22.w > 0.5));
            _8878 = _8876;
            break;
        } while(false);
        float _9034;
        if (_8878 > 0.0)
        {
            float _8959;
            do
            {
                float _4944 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_8910, _2751));
                if ((_537._m21.y < 0.5) || (_4944 <= 0.0))
                {
                    _8959 = 1.0;
                    break;
                }
                int _4955 = int(_537._m24.w);
                int2 _4958 = int2(gl_FragCoord.xy);
                float2 _4965 = float2(_4958) / float2(float(1 << _4955));
                int2 _4969 = _4958 >> int2(_4955);
                int _4972 = int(_537._m21.y);
                float _4983 = (0.004999999888241291046142578125 * _3817) + 0.001000000047497451305389404296875;
                float _4985 = 0.100000001490116119384765625 * _3817;
                float _8937;
                float _8938;
                float _8939;
                _8939 = 0.0;
                _8938 = 255.0;
                _8937 = 0.0;
                float _8945;
                float _8950;
                float _8954;
                float _9593;
                int _8936 = -1;
                float _8946 = _4985;
                for (; _8936 <= 1; _8939 = _8950, _8938 = _9593, _8937 = _8954, _8936++, _8946 = _8945)
                {
                    _8954 = _8937;
                    _8950 = _8939;
                    _8945 = _8946;
                    _9593 = _8938;
                    float _9594;
                    float _9602;
                    float _9604;
                    float _9605;
                    for (int _8941 = -1; _8941 <= 1; _8954 = _9605, _8950 = _9604, _8945 = _9602, _8941++, _9593 = _9594)
                    {
                        int2 _5000 = _4969 + int2(_8941, _8936);
                        int _5002 = _5000.x;
                        bool _5003 = _5002 < 0;
                        bool _5010;
                        if (!_5003)
                        {
                            _5010 = _5000.y < 0;
                        }
                        else
                        {
                            _5010 = _5003;
                        }
                        bool _5018;
                        if (!_5010)
                        {
                            _5018 = _5002 >= _4972;
                        }
                        else
                        {
                            _5018 = _5010;
                        }
                        if (_5018)
                        {
                            _9605 = _8954;
                            _9604 = _8950;
                            _9602 = _8945;
                            _9594 = _9593;
                            continue;
                        }
                        float2 _5027 = fast::max(float2(1.5) - abs(_4965 - float2(_5000)), float2(0.0));
                        float _5032 = _5027.x * _5027.y;
                        int _5039 = (_5000.y * _4972) + _5002;
                        float _5047 = abs(as_type<float>(_1651._m0[_5039] & 4294967040u) - _3817);
                        bool _5050 = _5047 < _8945;
                        float _9597;
                        if (_5050)
                        {
                            _9597 = float(_1651._m0[_5039] & 255u);
                        }
                        else
                        {
                            _9597 = _9593;
                        }
                        float _9665 = _5050 ? _5047 : _8945;
                        if ((_5032 <= 0.0) || (_5047 > _4983))
                        {
                            _9605 = _8954;
                            _9604 = _8950;
                            _9602 = _9665;
                            _9594 = _9597;
                            continue;
                        }
                        _9605 = _8954 + _5032;
                        _9604 = _8950 + (_5032 * float(_1651._m0[_5039] & 255u));
                        _9602 = _9665;
                        _9594 = _9597;
                    }
                }
                float _8940;
                if (_8937 > 0.0)
                {
                    _8940 = _8939 / (255.0 * _8937);
                }
                else
                {
                    _8940 = _8938 * 0.0039215688593685626983642578125;
                }
                _8959 = mix(1.0, _8940, _4944);
                break;
            } while(false);
            _9034 = _8878 * _8959;
        }
        else
        {
            _9034 = _8878;
        }
        _9033 = _9034;
        _9012 = _2635 * _8879;
    }
    else
    {
        _9033 = 1.0;
        _9012 = _2635;
    }
    float3 _2813 = _537._m5.xyz * _537._m4.w;
    float _2820 = abs(in.m_2661.w);
    float _9110;
    if (_2820 > 0.0)
    {
        _9110 = fast::min(_2820, 1.0);
    }
    else
    {
        _9110 = 1.0;
    }
    float3 _9298;
    if (!_2721)
    {
        float _2836 = dot(_8910, _2751);
        float3 _9290;
        if (_537._m29.x > 0.5)
        {
            float _5157 = (_537._m29.z * _8910.x) - (_537._m29.w * _8910.z);
            float _5170 = (_537._m29.w * _8910.x) + (_537._m29.z * _8910.z);
            float _5188 = 1.09254801273345947265625 * _5157;
            spvUnsafeArray<float, 9> _8532 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8910.y, 0.48860299587249755859375 * _5170, 0.48860299587249755859375 * _5157, _5188 * _8910.y, (1.09254801273345947265625 * _8910.y) * _5170, 0.3153919875621795654296875 * (((3.0 * _5170) * _5170) - 1.0), _5188 * _5170, 0.546274006366729736328125 * ((_5157 * _5157) - (_8910.y * _8910.y)) });
            spvUnsafeArray<float, 9> _5102 = _8532;
            float3 _9289;
            _9289 = float3(0.0);
            for (int _9288 = 0; _9288 < 9; )
            {
                _9289 += (_2003.read(uint2((int2(496, 256) + int2(_9288, 0))), 0).xyz * _5102[_9288]);
                _9288++;
                continue;
            }
            _9290 = fast::max(_9289, float3(0.0)) * _537._m29.y;
        }
        else
        {
            _9290 = mix(_537._m9.xyz, _537._m8.xyz, float3((_8910.y * 0.5) + 0.5)) * _537._m8.w;
        }
        float3 _2886 = (_9012 * ((_9290 * _9110) + ((_2813 * fast::max(_2836, 0.0)) * _9033))) + ((_2813 * ((powr(fast::max(dot(_8910, _2763), 0.0), _2718._m1.w) * _2718._m1.z) * step(0.0, _2836))) * _9033);
        float3 _9299;
        if (_537._m13.w > 0.5)
        {
            float2 _5273 = fast::clamp(floor(gl_FragCoord.xy * _537._m12.xy), float2(0.0), _537._m13.xy - float2(1.0));
            uint _5301 = uint((((fast::clamp(floor((log2(fast::max(dot(_537._m11.xyz, in.m_2238) + _537._m11.w, 9.9999999747524270787835121154785e-07)) * _537._m12.z) + _537._m12.w), 0.0, _537._m13.z - 1.0) * _537._m13.y) + _5273.y) * _537._m13.x) + _5273.x);
            uint _5303 = _5301 >> uint(2);
            uint _5305 = _5301 & 3u;
            uint _5309 = _2368._m0[_5303][_5305] & 65535u;
            uint _5311 = _2368._m0[_5303][_5305] >> uint(16);
            float3 _9300;
            _9300 = _2886;
            float3 _2967;
            spvUnsafeArray<float2, 3> _5875;
            spvUnsafeArray<float2, 3> _5876;
            spvUnsafeArray<float2, 3> _6238;
            spvUnsafeArray<float2, 3> _6239;
            for (uint _9297 = _5309; _9297 < (_5309 + _5311); _9300 = _2967, _9297++)
            {
                uint _5317 = _9297 / 3u;
                uint _5330 = (_2390._m0[_5317 >> uint(2)][_5317 & 3u] >> ((_9297 - (_5317 * 3u)) * 10u)) & 1023u;
                float3 _5347 = _2230._m0[_5330].xyz - in.m_2238;
                float _5350 = dot(_5347, _5347);
                float _5354 = _5350 * _2230._m0[_5330].w;
                float _5359 = fast::clamp(1.0 - (_5354 * _5354), 0.0, 1.0);
                float3 _5364 = _5347 * rsqrt(fast::max(_5350, 9.9999999392252902907785028219223e-09));
                float _5382 = fast::clamp((dot(-_5364, _2273._m0[_5330].xyz) * _2265._m0[_5330].w) + _2273._m0[_5330].w, 0.0, 1.0);
                float3 _5395 = _2265._m0[_5330].xyz * ((((_5359 * _5359) * _5382) * _5382) / fast::max(_5350, 9.9999997473787516355514526367188e-05));
                float3 _9544;
                if (_2774)
                {
                    float _9478;
                    do
                    {
                        uint _5433 = uint(_537._m21.z);
                        if (_5330 < _5433)
                        {
                            float _5455 = _537._m26[_5330].z * fast::max((_537._m15[_5330] * float4(in.m_2238, 1.0)).w, 0.0);
                            float4 _5479 = _537._m15[_5330] * float4((in.m_2238 + (_2769 * (_5455 * _537._m25.x))) + (_5364 * (_5455 * _537._m25.y)), 1.0);
                            float _5481 = _5479.w;
                            if (_5481 <= 0.0)
                            {
                                _9478 = 1.0;
                                break;
                            }
                            float3 _5490 = _5479.xyz / float3(_5481);
                            float _5492 = _5490.x;
                            bool _5493 = _5492 < 0.0;
                            bool _5500;
                            if (!_5493)
                            {
                                _5500 = _5492 > 1.0;
                            }
                            else
                            {
                                _5500 = _5493;
                            }
                            bool _5507;
                            if (!_5500)
                            {
                                _5507 = _5490.y < 0.0;
                            }
                            else
                            {
                                _5507 = _5500;
                            }
                            bool _5514;
                            if (!_5507)
                            {
                                _5514 = _5490.y > 1.0;
                            }
                            else
                            {
                                _5514 = _5507;
                            }
                            bool _5521;
                            if (!_5514)
                            {
                                _5521 = _5490.z > 1.0;
                            }
                            else
                            {
                                _5521 = _5514;
                            }
                            if (_5521)
                            {
                                _9478 = 1.0;
                                break;
                            }
                            float _5527 = _5490.z;
                            float2 _5700 = _537._m26[_5330].xy + (_5490.xy * _537._m23.zw);
                            float2 _5713 = _537._m22.xy * 0.5;
                            float4 _5726 = float4(_537._m26[_5330].xy + _5713, (_537._m26[_5330].xy + _537._m23.zw) - _5713);
                            float _9476;
                            do
                            {
                                int _5743 = int(_537._m25.z);
                                if (_5743 > 0)
                                {
                                    float2 _5777 = _537._m22.xy * _537._m25.w;
                                    float _5779 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _5787 = 1.0 / float(_5743);
                                    float _9474;
                                    float _9475;
                                    float2 _9477;
                                    _9477 = float2(cos(_5779), sin(_5779));
                                    _9475 = 0.0;
                                    _9474 = 0.0;
                                    for (int _9473 = 0; _9473 < _5743; )
                                    {
                                        float _5798 = (float(_9473) + 0.5) * _5787;
                                        float2 _5802 = _9477 * sqrt(_5798);
                                        float _5805 = 1.0 - (0.5 * _5798);
                                        _9477 = float2((_9477.x * (-0.7373688220977783203125)) - (_9477.y * 0.675490319728851318359375), (_9477.x * 0.675490319728851318359375) + (_9477.y * (-0.7373688220977783203125)));
                                        _9475 += _5805;
                                        _9474 += (_5805 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_5700 + (_5802 * _5777), _5726.xy, _5726.zw), _5527).xy, _5527));
                                        _9473++;
                                        continue;
                                    }
                                    _9476 = _9474 / _9475;
                                    break;
                                }
                                float _9472;
                                do
                                {
                                    int _5891 = int(_537._m22.z);
                                    if (_5891 <= 0)
                                    {
                                        float2 _5901 = fast::clamp(_5700, _5726.xy, _5726.zw);
                                        _9472 = spvDepthCast(_555).sample_compare(_555Smplr, float3(_5901, _5527).xy, _5527);
                                        break;
                                    }
                                    float2 _5914 = (_5700 / _537._m22.xy) + float2(0.5);
                                    float2 _5915 = floor(_5914);
                                    float2 _5920 = _5914 - _5915;
                                    float2 _5923 = _5915 - float2(0.5);
                                    bool _5927 = _5891 == 1;
                                    if (_5927)
                                    {
                                        float2 _5930 = _5920 * 2.0;
                                        _5875[0] = float2(3.0) - _5930;
                                        _5875[1] = float2(1.0) + _5930;
                                        _5876[0] = ((float2(2.0) - _5920) / _5875[0]) - float2(1.0);
                                        _5876[1] = (_5920 / _5875[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _5957 = _5920 * 3.0;
                                        _5875[0] = float2(4.0) - _5957;
                                        _5875[1] = float2(7.0);
                                        _5875[2] = float2(1.0) + _5957;
                                        _5876[0] = ((float2(3.0) - (_5920 * 2.0)) / _5875[0]) - float2(2.0);
                                        _5876[1] = (float2(3.0) + _5920) / _5875[1];
                                        _5876[2] = (_5920 / _5875[2]) + float2(2.0);
                                    }
                                    int _9667 = _5927 ? 2 : 3;
                                    int _9462;
                                    float _9465;
                                    _9465 = 0.0;
                                    _9462 = 0;
                                    float _9471;
                                    for (; _9462 < _9667; _9465 = _9471, _9462++)
                                    {
                                        _9471 = _9465;
                                        for (int _9468 = 0; _9468 < _9667; )
                                        {
                                            _9471 += ((_5875[_9468].x * _5875[_9462].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_5923 + float2(_5876[_9468].x, _5876[_9462].y)), _5726.xy, _5726.zw), _5527).xy, _5527));
                                            _9468++;
                                            continue;
                                        }
                                    }
                                    _9472 = _9465 * (_5927 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _9476 = _9472;
                                break;
                            } while(false);
                            _9478 = _9476;
                            break;
                        }
                        uint _5539 = _5330 - _5433;
                        if (_5539 >= uint(_537._m21.w))
                        {
                            _9478 = 1.0;
                            break;
                        }
                        float _5560 = _537._m27[_5539].w * length(in.m_2238 - _537._m27[_5539].xyz);
                        float3 _5578 = ((in.m_2238 + (_2769 * (_5560 * _537._m25.x))) + (_5364 * (_5560 * _537._m25.y))) - _537._m27[_5539].xyz;
                        float3 _5580 = abs(_5578);
                        float _5582 = _5580.x;
                        float _5584 = _5580.y;
                        bool _5585 = _5582 >= _5584;
                        bool _5593;
                        if (_5585)
                        {
                            _5593 = _5582 >= _5580.z;
                        }
                        else
                        {
                            _5593 = _5585;
                        }
                        float _9442;
                        int _9444;
                        if (_5593)
                        {
                            _9444 = (_5578.x > 0.0) ? 0 : 1;
                            _9442 = _5582;
                        }
                        else
                        {
                            float _5605 = _5580.z;
                            bool _5606 = _5584 >= _5605;
                            int _9445;
                            if (_5606)
                            {
                                _9445 = (_5578.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _9445 = (_5578.z > 0.0) ? 4 : 5;
                            }
                            _9444 = _9445;
                            _9442 = _5606 ? _5584 : _5605;
                        }
                        if (_9442 <= 0.0)
                        {
                            _9478 = 1.0;
                            break;
                        }
                        float2 _5643 = float2(dot(_5578, _1447[_9444]), dot(_5578, _1456[_9444])) / float2(_9442 * _537._m24.z);
                        float _5650 = _537._m28[_5539].z + (_537._m28[_5539].w / _9442);
                        if (_5650 > 1.0)
                        {
                            _9478 = 1.0;
                            break;
                        }
                        float2 _5668 = _537._m28[_5539].xy + (float2(float(spvSMod(_9444, 3)), float(_9444 / 3)) * _537._m24.xy);
                        float2 _6063 = _5668 + (float2(0.5 + (0.5 * _5643.x), 0.5 - (0.5 * _5643.y)) * _537._m24.xy);
                        float2 _6076 = _537._m22.xy * 0.5;
                        float4 _6089 = float4(_5668 + _6076, (_5668 + _537._m24.xy) - _6076);
                        float _9460;
                        do
                        {
                            int _6106 = int(_537._m25.z);
                            if (_6106 > 0)
                            {
                                float2 _6140 = _537._m22.xy * _537._m25.w;
                                float _6142 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6150 = 1.0 / float(_6106);
                                float _9458;
                                float _9459;
                                float2 _9461;
                                _9461 = float2(cos(_6142), sin(_6142));
                                _9459 = 0.0;
                                _9458 = 0.0;
                                for (int _9457 = 0; _9457 < _6106; )
                                {
                                    float _6161 = (float(_9457) + 0.5) * _6150;
                                    float2 _6165 = _9461 * sqrt(_6161);
                                    float _6168 = 1.0 - (0.5 * _6161);
                                    _9461 = float2((_9461.x * (-0.7373688220977783203125)) - (_9461.y * 0.675490319728851318359375), (_9461.x * 0.675490319728851318359375) + (_9461.y * (-0.7373688220977783203125)));
                                    _9459 += _6168;
                                    _9458 += (_6168 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_6063 + (_6165 * _6140), _6089.xy, _6089.zw), _5650).xy, _5650));
                                    _9457++;
                                    continue;
                                }
                                _9460 = _9458 / _9459;
                                break;
                            }
                            float _9456;
                            do
                            {
                                int _6254 = int(_537._m22.z);
                                if (_6254 <= 0)
                                {
                                    _9456 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_6063, _6089.xy, _6089.zw), _5650).xy, _5650);
                                    break;
                                }
                                float2 _6277 = (_6063 / _537._m22.xy) + float2(0.5);
                                float2 _6278 = floor(_6277);
                                float2 _6283 = _6277 - _6278;
                                float2 _6286 = _6278 - float2(0.5);
                                bool _6290 = _6254 == 1;
                                if (_6290)
                                {
                                    float2 _6293 = _6283 * 2.0;
                                    _6238[0] = float2(3.0) - _6293;
                                    _6238[1] = float2(1.0) + _6293;
                                    _6239[0] = ((float2(2.0) - _6283) / _6238[0]) - float2(1.0);
                                    _6239[1] = (_6283 / _6238[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6320 = _6283 * 3.0;
                                    _6238[0] = float2(4.0) - _6320;
                                    _6238[1] = float2(7.0);
                                    _6238[2] = float2(1.0) + _6320;
                                    _6239[0] = ((float2(3.0) - (_6283 * 2.0)) / _6238[0]) - float2(2.0);
                                    _6239[1] = (float2(3.0) + _6283) / _6238[1];
                                    _6239[2] = (_6283 / _6238[2]) + float2(2.0);
                                }
                                int _9670 = _6290 ? 2 : 3;
                                int _9446;
                                float _9449;
                                _9449 = 0.0;
                                _9446 = 0;
                                float _9455;
                                for (; _9446 < _9670; _9449 = _9455, _9446++)
                                {
                                    _9455 = _9449;
                                    for (int _9452 = 0; _9452 < _9670; )
                                    {
                                        _9455 += ((_6238[_9452].x * _6238[_9446].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_6286 + float2(_6239[_9452].x, _6239[_9446].y)), _6089.xy, _6089.zw), _5650).xy, _5650));
                                        _9452++;
                                        continue;
                                    }
                                }
                                _9456 = _9449 * (_6290 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _9460 = _9456;
                            break;
                        } while(false);
                        _9478 = _9460;
                        break;
                    } while(false);
                    _9544 = _5395 * _9478;
                }
                else
                {
                    _9544 = _5395;
                }
                float _2938 = dot(_8910, _5364);
                _2967 = _9300 + (((_9012 * fast::max(_2938, 0.0)) * _9544) + (_9544 * ((powr(fast::max(dot(_8910, fast::normalize(_5364 + _2758)), 0.0), _2718._m1.w) * _2718._m1.z) * step(0.0, _2938))));
            }
            _9299 = _9300;
        }
        else
        {
            _9299 = _2886;
        }
        _9298 = _9299;
    }
    else
    {
        float _2973 = fast::clamp(_219._m0[2].x, 0.0, 1.0);
        float _2977 = fast::clamp(_219._m0[1].w, 0.04500000178813934326171875, 1.0);
        float _2981 = _2977 * _2977;
        float3 _2986 = _9012 * (1.0 - _2973);
        float3 _2992 = mix(float3(0.039999999105930328369140625), _9012, float3(_2973));
        bool _2996 = _8797 > 0.0;
        float3 _9024;
        if (_2996)
        {
            float3 _3001 = dfdx(in.m_2238);
            float3 _3003 = dfdy(in.m_2238);
            float3 _3004 = cross(_3001, _3003);
            float3 _9025;
            if (dot(_3004, _3004) > 9.9999996826552253889678874634872e-21)
            {
                _9025 = fast::normalize((fast::normalize(_3004) * ((dot(_3004, _2758) < 0.0) ? (-1.0) : 1.0)) + (_8910 - _2659));
            }
            else
            {
                _9025 = _8910;
            }
            _9024 = _9025;
        }
        else
        {
            _9024 = _8910;
        }
        float _3030 = fast::max(dot(_9024, _2758), 9.9999997473787516355514526367188e-05);
        float _3039 = dot(_9024, _2751);
        float _3040 = fast::clamp(_3039, 0.0, 1.0);
        float _3045 = fast::clamp(dot(_9024, _2763), 0.0, 1.0);
        float _3050 = fast::clamp(dot(_2758, _2763), 0.0, 1.0);
        float _9028;
        float _9029;
        if (_2996)
        {
            _9029 = fast::max(_3030, 0.5);
            _9028 = fast::max(_3050, 0.5);
        }
        else
        {
            _9029 = _3030;
            _9028 = _3050;
        }
        float3 _6422 = float3(1.0) - _2992;
        float3 _6425 = _2992 + (_6422 * powr(1.0 - _9028, 5.0));
        float _6432 = _2981 * _2981;
        float _6437 = _6432 - 1.0;
        float _6439 = ((_3045 * _3045) * _6437) + 1.0;
        float _6459 = 1.0 - _6432;
        float _6463 = sqrt(((_9029 * _9029) * _6459) + _6432);
        float3 _3096 = (((((float3(1.0) - _6425) * _2986) * fast::clamp(dot(_8910, _2751), 0.0, 1.0)) + (((_6425 * ((_6432 / ((3.1415927410125732421875 * _6439) * _6439)) * (0.5 / fast::max((_3040 * _6463) + (_9029 * sqrt(((_3040 * _3040) * _6459) + _6432)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3040)) * _2813) * _9033;
        float3 _9124;
        if (_2996)
        {
            _9124 = _3096 + (((((_2986 * _2813) * _9033) * _8797) * fast::clamp(-_3039, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2758, _2751), 0.0, 1.0), 3.0))));
        }
        else
        {
            _9124 = _3096;
        }
        float3 _9059;
        float2 _9075;
        float3 _9087;
        if (_537._m29.x > 0.5)
        {
            float4 _6496 = _2108.sample(_2110, (((float2(_9029, _2977) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _6555 = (_537._m29.z * _8910.x) - (_537._m29.w * _8910.z);
            float _6568 = (_537._m29.w * _8910.x) + (_537._m29.z * _8910.z);
            float _6586 = 1.09254801273345947265625 * _6555;
            spvUnsafeArray<float, 9> _8513 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8910.y, 0.48860299587249755859375 * _6568, 0.48860299587249755859375 * _6555, _6586 * _8910.y, (1.09254801273345947265625 * _8910.y) * _6568, 0.3153919875621795654296875 * (((3.0 * _6568) * _6568) - 1.0), _6586 * _6568, 0.546274006366729736328125 * ((_6555 * _6555) - (_8910.y * _8910.y)) });
            spvUnsafeArray<float, 9> _6500 = _8513;
            float3 _9042;
            _9042 = float3(0.0);
            for (int _9041 = 0; _9041 < 9; )
            {
                _9042 += (_2003.read(uint2((int2(496, 256) + int2(_9041, 0))), 0).xyz * _6500[_9041]);
                _9041++;
                continue;
            }
            float3 _3150 = reflect(-_2758, _9024);
            float _6681 = _3150.x;
            float _6686 = _3150.z;
            float2 _6718 = float2((precise::atan2((_537._m29.z * _6681) - (_537._m29.w * _6686), -((_537._m29.w * _6681) + (_537._m29.z * _6686))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3150.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _6650 = _2977 * 5.0;
            int _6653 = min(int(_6650), 4);
            float2 _6739 = (_6718 * float2(_2064[_6653].zw)) - float2(0.5);
            float2 _6741 = floor(_6739);
            float2 _6744 = _6739 - _6741;
            int _6747 = int(_6741.x);
            int _6750 = int(_6741.y);
            int _9044;
            if (_6747 < 0)
            {
                _9044 = _6747 + _2064[_6653].z;
            }
            else
            {
                _9044 = _6747;
            }
            int _9045;
            if (_9044 >= _2064[_6653].z)
            {
                _9045 = _9044 - _2064[_6653].z;
            }
            else
            {
                _9045 = _9044;
            }
            int _6770 = _9045 + 1;
            int _9671 = (_6770 == _2064[_6653].z) ? 0 : _6770;
            int _6785 = min((_6750 + 1), (_2064[_6653].w - 1));
            int _6787 = max(_6750, 0);
            float3 _6840 = float3(_6744.x);
            int _6660 = _6653 + 1;
            float2 _6872 = (_6718 * float2(_2064[_6660].zw)) - float2(0.5);
            float2 _6874 = floor(_6872);
            float2 _6877 = _6872 - _6874;
            int _6880 = int(_6874.x);
            int _6883 = int(_6874.y);
            int _9051;
            if (_6880 < 0)
            {
                _9051 = _6880 + _2064[_6660].z;
            }
            else
            {
                _9051 = _6880;
            }
            int _9052;
            if (_9051 >= _2064[_6660].z)
            {
                _9052 = _9051 - _2064[_6660].z;
            }
            else
            {
                _9052 = _9051;
            }
            int _6903 = _9052 + 1;
            int _9672 = (_6903 == _2064[_6660].z) ? 0 : _6903;
            int _6918 = min((_6883 + 1), (_2064[_6660].w - 1));
            int _6920 = max(_6883, 0);
            float3 _6973 = float3(_6877.x);
            float3 _6675 = mix(mix(mix(_2003.read(uint2((_2064[_6653].xy + int2(_9045, _6787))), 0).xyz, _2003.read(uint2((_2064[_6653].xy + int2(_9671, _6787))), 0).xyz, _6840), mix(_2003.read(uint2((_2064[_6653].xy + int2(_9045, _6785))), 0).xyz, _2003.read(uint2((_2064[_6653].xy + int2(_9671, _6785))), 0).xyz, _6840), float3(_6744.y)), mix(mix(_2003.read(uint2((_2064[_6660].xy + int2(_9052, _6920))), 0).xyz, _2003.read(uint2((_2064[_6660].xy + int2(_9672, _6920))), 0).xyz, _6973), mix(_2003.read(uint2((_2064[_6660].xy + int2(_9052, _6918))), 0).xyz, _2003.read(uint2((_2064[_6660].xy + int2(_9672, _6918))), 0).xyz, _6973), float3(_6877.y)), float3(_6650 - float(_6653))) * _537._m29.y;
            _9087 = fast::max(_9042, float3(0.0)) * _537._m29.y;
            _9075 = _6496.xy;
            _9059 = _6675;
        }
        else
        {
            float4 _6991 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _2977) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _6993 = _6991.x;
            float3 _7028 = mix(_537._m9.xyz, _537._m8.xyz, float3((_8910.y * 0.5) + 0.5)) * _537._m8.w;
            _9087 = _7028;
            _9075 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_6993 * _6993, exp2((-9.27999973297119140625) * _9029)) * _6993) + _6991.y)) + _6991.zw;
            _9059 = mix(mix(_537._m9.xyz, _537._m8.xyz, float3((reflect(-_2758, _9024).y * 0.5) + 0.5)) * _537._m8.w, _7028, float3(_2977));
        }
        bool _3176 = _2718._m6.w > 0.5;
        bool _3182;
        if (_3176)
        {
            _3182 = _537._m33.z > 0.5;
        }
        else
        {
            _3182 = _3176;
        }
        float3 _9096;
        if (_3182)
        {
            float3 _9072;
            do
            {
                float _7107 = ((_537._m32.x * (1.0 - smoothstep(_537._m33.x * 0.5, _537._m33.x, abs(dot(_537._m31.xyz, in.m_2238) - _537._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2769, _537._m31.xyz))) * (1.0 - smoothstep(_537._m32.y * 0.5, _537._m32.y, _2977));
                if (_7107 <= 0.0)
                {
                    _9072 = _9059;
                    break;
                }
                float4 _7132 = _537._m30 * float4(in.m_2238 + ((_8910 - (_537._m31.xyz * dot(_8910, _537._m31.xyz))) * _537._m32.w), 1.0);
                float2 _7145 = ((float2(_7132.x, -_7132.y) / float2(_7132.w)) * 0.5) + float2(0.5);
                float _7149 = _537._m32.z * _2977;
                float3 _9070;
                float _9071;
                _9071 = 0.0;
                _9070 = float3(0.0);
                for (int _9069 = 0; _9069 < 12; )
                {
                    float _7156 = float(_9069);
                    float _7164 = _7156 * 2.3999631404876708984375;
                    float2 _7176 = _7145 + (float2(cos(_7164) * _537._m33.y, sin(_7164)) * (sqrt((_7156 + 0.5) * 0.083333335816860198974609375) * _7149));
                    float2 _7181 = fast::min(_7176, float2(1.0) - _7176);
                    float _7187 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7181.x, _7181.y));
                    float4 _7195 = _2554.sample(_303, fast::clamp(_7176, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7197 = _7195.xyz;
                    _9071 += (_7195.w * _7187);
                    _9070 += ((_7197 / (float3(1.0) - fast::min(_7197, float3(0.99500000476837158203125)))) * _7187);
                    _9069++;
                    continue;
                }
                _9072 = mix(_9059, (_9070 * float3(0.083333335816860198974609375)) + (_9059 * (1.0 - (_9071 * 0.083333335816860198974609375))), float3(_7107));
                break;
            } while(false);
            _9096 = _9072;
        }
        else
        {
            _9096 = _9059;
        }
        float3 _3202 = (_2992 * _9075.x) + float3(_9075.y);
        float3 _3218 = _9124 + (((((float3(1.0) - _3202) * _2986) * _9087) + (_3202 * _9096)) * _9110);
        float3 _9301;
        if (_537._m13.w > 0.5)
        {
            float2 _7261 = fast::clamp(floor(gl_FragCoord.xy * _537._m12.xy), float2(0.0), _537._m13.xy - float2(1.0));
            uint _7289 = uint((((fast::clamp(floor((log2(fast::max(dot(_537._m11.xyz, in.m_2238) + _537._m11.w, 9.9999999747524270787835121154785e-07)) * _537._m12.z) + _537._m12.w), 0.0, _537._m13.z - 1.0) * _537._m13.y) + _7261.y) * _537._m13.x) + _7261.x);
            uint _7291 = _7289 >> uint(2);
            uint _7293 = _7289 & 3u;
            uint _7297 = _2368._m0[_7291][_7293] & 65535u;
            uint _7299 = _2368._m0[_7291][_7293] >> uint(16);
            float3 _9246;
            _9246 = _3218;
            float3 _3318;
            spvUnsafeArray<float2, 3> _7863;
            spvUnsafeArray<float2, 3> _7864;
            spvUnsafeArray<float2, 3> _8226;
            spvUnsafeArray<float2, 3> _8227;
            for (uint _9127 = _7297; _9127 < (_7297 + _7299); _9246 = _3318, _9127++)
            {
                uint _7305 = _9127 / 3u;
                uint _7318 = (_2390._m0[_7305 >> uint(2)][_7305 & 3u] >> ((_9127 - (_7305 * 3u)) * 10u)) & 1023u;
                float3 _7335 = _2230._m0[_7318].xyz - in.m_2238;
                float _7338 = dot(_7335, _7335);
                float _7342 = _7338 * _2230._m0[_7318].w;
                float _7347 = fast::clamp(1.0 - (_7342 * _7342), 0.0, 1.0);
                float3 _7352 = _7335 * rsqrt(fast::max(_7338, 9.9999999392252902907785028219223e-09));
                float _7370 = fast::clamp((dot(-_7352, _2273._m0[_7318].xyz) * _2265._m0[_7318].w) + _2273._m0[_7318].w, 0.0, 1.0);
                float3 _7383 = _2265._m0[_7318].xyz * ((((_7347 * _7347) * _7370) * _7370) / fast::max(_7338, 9.9999997473787516355514526367188e-05));
                float3 _9244;
                if (_2774)
                {
                    float _9164;
                    do
                    {
                        uint _7421 = uint(_537._m21.z);
                        if (_7318 < _7421)
                        {
                            float _7443 = _537._m26[_7318].z * fast::max((_537._m15[_7318] * float4(in.m_2238, 1.0)).w, 0.0);
                            float4 _7467 = _537._m15[_7318] * float4((in.m_2238 + (_2769 * (_7443 * _537._m25.x))) + (_7352 * (_7443 * _537._m25.y)), 1.0);
                            float _7469 = _7467.w;
                            if (_7469 <= 0.0)
                            {
                                _9164 = 1.0;
                                break;
                            }
                            float3 _7478 = _7467.xyz / float3(_7469);
                            float _7480 = _7478.x;
                            bool _7481 = _7480 < 0.0;
                            bool _7488;
                            if (!_7481)
                            {
                                _7488 = _7480 > 1.0;
                            }
                            else
                            {
                                _7488 = _7481;
                            }
                            bool _7495;
                            if (!_7488)
                            {
                                _7495 = _7478.y < 0.0;
                            }
                            else
                            {
                                _7495 = _7488;
                            }
                            bool _7502;
                            if (!_7495)
                            {
                                _7502 = _7478.y > 1.0;
                            }
                            else
                            {
                                _7502 = _7495;
                            }
                            bool _7509;
                            if (!_7502)
                            {
                                _7509 = _7478.z > 1.0;
                            }
                            else
                            {
                                _7509 = _7502;
                            }
                            if (_7509)
                            {
                                _9164 = 1.0;
                                break;
                            }
                            float _7515 = _7478.z;
                            float2 _7688 = _537._m26[_7318].xy + (_7478.xy * _537._m23.zw);
                            float2 _7701 = _537._m22.xy * 0.5;
                            float4 _7714 = float4(_537._m26[_7318].xy + _7701, (_537._m26[_7318].xy + _537._m23.zw) - _7701);
                            float _9162;
                            do
                            {
                                int _7731 = int(_537._m25.z);
                                if (_7731 > 0)
                                {
                                    float2 _7765 = _537._m22.xy * _537._m25.w;
                                    float _7767 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7775 = 1.0 / float(_7731);
                                    float _9160;
                                    float _9161;
                                    float2 _9163;
                                    _9163 = float2(cos(_7767), sin(_7767));
                                    _9161 = 0.0;
                                    _9160 = 0.0;
                                    for (int _9159 = 0; _9159 < _7731; )
                                    {
                                        float _7786 = (float(_9159) + 0.5) * _7775;
                                        float2 _7790 = _9163 * sqrt(_7786);
                                        float _7793 = 1.0 - (0.5 * _7786);
                                        _9163 = float2((_9163.x * (-0.7373688220977783203125)) - (_9163.y * 0.675490319728851318359375), (_9163.x * 0.675490319728851318359375) + (_9163.y * (-0.7373688220977783203125)));
                                        _9161 += _7793;
                                        _9160 += (_7793 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_7688 + (_7790 * _7765), _7714.xy, _7714.zw), _7515).xy, _7515));
                                        _9159++;
                                        continue;
                                    }
                                    _9162 = _9160 / _9161;
                                    break;
                                }
                                float _9158;
                                do
                                {
                                    int _7879 = int(_537._m22.z);
                                    if (_7879 <= 0)
                                    {
                                        float2 _7889 = fast::clamp(_7688, _7714.xy, _7714.zw);
                                        _9158 = spvDepthCast(_555).sample_compare(_555Smplr, float3(_7889, _7515).xy, _7515);
                                        break;
                                    }
                                    float2 _7902 = (_7688 / _537._m22.xy) + float2(0.5);
                                    float2 _7903 = floor(_7902);
                                    float2 _7908 = _7902 - _7903;
                                    float2 _7911 = _7903 - float2(0.5);
                                    bool _7915 = _7879 == 1;
                                    if (_7915)
                                    {
                                        float2 _7918 = _7908 * 2.0;
                                        _7863[0] = float2(3.0) - _7918;
                                        _7863[1] = float2(1.0) + _7918;
                                        _7864[0] = ((float2(2.0) - _7908) / _7863[0]) - float2(1.0);
                                        _7864[1] = (_7908 / _7863[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7945 = _7908 * 3.0;
                                        _7863[0] = float2(4.0) - _7945;
                                        _7863[1] = float2(7.0);
                                        _7863[2] = float2(1.0) + _7945;
                                        _7864[0] = ((float2(3.0) - (_7908 * 2.0)) / _7863[0]) - float2(2.0);
                                        _7864[1] = (float2(3.0) + _7908) / _7863[1];
                                        _7864[2] = (_7908 / _7863[2]) + float2(2.0);
                                    }
                                    int _9674 = _7915 ? 2 : 3;
                                    int _9148;
                                    float _9151;
                                    _9151 = 0.0;
                                    _9148 = 0;
                                    float _9157;
                                    for (; _9148 < _9674; _9151 = _9157, _9148++)
                                    {
                                        _9157 = _9151;
                                        for (int _9154 = 0; _9154 < _9674; )
                                        {
                                            _9157 += ((_7863[_9154].x * _7863[_9148].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_7911 + float2(_7864[_9154].x, _7864[_9148].y)), _7714.xy, _7714.zw), _7515).xy, _7515));
                                            _9154++;
                                            continue;
                                        }
                                    }
                                    _9158 = _9151 * (_7915 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _9162 = _9158;
                                break;
                            } while(false);
                            _9164 = _9162;
                            break;
                        }
                        uint _7527 = _7318 - _7421;
                        if (_7527 >= uint(_537._m21.w))
                        {
                            _9164 = 1.0;
                            break;
                        }
                        float _7548 = _537._m27[_7527].w * length(in.m_2238 - _537._m27[_7527].xyz);
                        float3 _7566 = ((in.m_2238 + (_2769 * (_7548 * _537._m25.x))) + (_7352 * (_7548 * _537._m25.y))) - _537._m27[_7527].xyz;
                        float3 _7568 = abs(_7566);
                        float _7570 = _7568.x;
                        float _7572 = _7568.y;
                        bool _7573 = _7570 >= _7572;
                        bool _7581;
                        if (_7573)
                        {
                            _7581 = _7570 >= _7568.z;
                        }
                        else
                        {
                            _7581 = _7573;
                        }
                        float _9128;
                        int _9130;
                        if (_7581)
                        {
                            _9130 = (_7566.x > 0.0) ? 0 : 1;
                            _9128 = _7570;
                        }
                        else
                        {
                            float _7593 = _7568.z;
                            bool _7594 = _7572 >= _7593;
                            int _9131;
                            if (_7594)
                            {
                                _9131 = (_7566.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _9131 = (_7566.z > 0.0) ? 4 : 5;
                            }
                            _9130 = _9131;
                            _9128 = _7594 ? _7572 : _7593;
                        }
                        if (_9128 <= 0.0)
                        {
                            _9164 = 1.0;
                            break;
                        }
                        float2 _7631 = float2(dot(_7566, _1447[_9130]), dot(_7566, _1456[_9130])) / float2(_9128 * _537._m24.z);
                        float _7638 = _537._m28[_7527].z + (_537._m28[_7527].w / _9128);
                        if (_7638 > 1.0)
                        {
                            _9164 = 1.0;
                            break;
                        }
                        float2 _7656 = _537._m28[_7527].xy + (float2(float(spvSMod(_9130, 3)), float(_9130 / 3)) * _537._m24.xy);
                        float2 _8051 = _7656 + (float2(0.5 + (0.5 * _7631.x), 0.5 - (0.5 * _7631.y)) * _537._m24.xy);
                        float2 _8064 = _537._m22.xy * 0.5;
                        float4 _8077 = float4(_7656 + _8064, (_7656 + _537._m24.xy) - _8064);
                        float _9146;
                        do
                        {
                            int _8094 = int(_537._m25.z);
                            if (_8094 > 0)
                            {
                                float2 _8128 = _537._m22.xy * _537._m25.w;
                                float _8130 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8138 = 1.0 / float(_8094);
                                float _9144;
                                float _9145;
                                float2 _9147;
                                _9147 = float2(cos(_8130), sin(_8130));
                                _9145 = 0.0;
                                _9144 = 0.0;
                                for (int _9143 = 0; _9143 < _8094; )
                                {
                                    float _8149 = (float(_9143) + 0.5) * _8138;
                                    float2 _8153 = _9147 * sqrt(_8149);
                                    float _8156 = 1.0 - (0.5 * _8149);
                                    _9147 = float2((_9147.x * (-0.7373688220977783203125)) - (_9147.y * 0.675490319728851318359375), (_9147.x * 0.675490319728851318359375) + (_9147.y * (-0.7373688220977783203125)));
                                    _9145 += _8156;
                                    _9144 += (_8156 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_8051 + (_8153 * _8128), _8077.xy, _8077.zw), _7638).xy, _7638));
                                    _9143++;
                                    continue;
                                }
                                _9146 = _9144 / _9145;
                                break;
                            }
                            float _9142;
                            do
                            {
                                int _8242 = int(_537._m22.z);
                                if (_8242 <= 0)
                                {
                                    _9142 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_8051, _8077.xy, _8077.zw), _7638).xy, _7638);
                                    break;
                                }
                                float2 _8265 = (_8051 / _537._m22.xy) + float2(0.5);
                                float2 _8266 = floor(_8265);
                                float2 _8271 = _8265 - _8266;
                                float2 _8274 = _8266 - float2(0.5);
                                bool _8278 = _8242 == 1;
                                if (_8278)
                                {
                                    float2 _8281 = _8271 * 2.0;
                                    _8226[0] = float2(3.0) - _8281;
                                    _8226[1] = float2(1.0) + _8281;
                                    _8227[0] = ((float2(2.0) - _8271) / _8226[0]) - float2(1.0);
                                    _8227[1] = (_8271 / _8226[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8308 = _8271 * 3.0;
                                    _8226[0] = float2(4.0) - _8308;
                                    _8226[1] = float2(7.0);
                                    _8226[2] = float2(1.0) + _8308;
                                    _8227[0] = ((float2(3.0) - (_8271 * 2.0)) / _8226[0]) - float2(2.0);
                                    _8227[1] = (float2(3.0) + _8271) / _8226[1];
                                    _8227[2] = (_8271 / _8226[2]) + float2(2.0);
                                }
                                int _9677 = _8278 ? 2 : 3;
                                int _9132;
                                float _9135;
                                _9135 = 0.0;
                                _9132 = 0;
                                float _9141;
                                for (; _9132 < _9677; _9135 = _9141, _9132++)
                                {
                                    _9141 = _9135;
                                    for (int _9138 = 0; _9138 < _9677; )
                                    {
                                        _9141 += ((_8226[_9138].x * _8226[_9132].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_8274 + float2(_8227[_9138].x, _8227[_9132].y)), _8077.xy, _8077.zw), _7638).xy, _7638));
                                        _9138++;
                                        continue;
                                    }
                                }
                                _9142 = _9135 * (_8278 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _9146 = _9142;
                            break;
                        } while(false);
                        _9164 = _9146;
                        break;
                    } while(false);
                    _9244 = _7383 * _9164;
                }
                else
                {
                    _9244 = _7383;
                }
                float3 _3270 = fast::normalize(_7352 + _2758);
                float _3275 = fast::clamp(dot(_8910, _7352), 0.0, 1.0);
                float _3280 = fast::clamp(dot(_8910, _3270), 0.0, 1.0);
                float3 _8413 = _2992 + (_6422 * powr(1.0 - fast::clamp(dot(_2758, _3270), 0.0, 1.0), 5.0));
                float _8427 = ((_3280 * _3280) * _6437) + 1.0;
                _3318 = _9246 + (((((float3(1.0) - _8413) * _2986) + ((_8413 * ((_6432 / ((3.1415927410125732421875 * _8427) * _8427)) * (0.5 / fast::max((_3275 * _6463) + (_9029 * sqrt(((_3275 * _3275) * _6459) + _6432)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3275) * _9244);
            }
            _9301 = _9246;
        }
        else
        {
            _9301 = _3218;
        }
        _9298 = _9301;
    }
    float _3344 = -length(_2757);
    float _9347;
    if (_537._m9.w != 0.0)
    {
        float _3368 = _537._m9.w * (in.m_2238 - _537._m6.xyz).y;
        float _9344;
        if (abs(_3368) < 9.9999997473787516355514526367188e-05)
        {
            _9344 = 1.0 - (0.5 * _3368);
        }
        else
        {
            _9344 = (1.0 - exp(fast::min(-_3368, 60.0))) / _3368;
        }
        _9347 = 1.0 - exp((_3344 * (_537._m7.w * exp(fast::min((-_537._m9.w) * (_537._m6.y - _537._m6.w), 30.0)))) * _9344);
    }
    else
    {
        _9347 = 1.0 - exp(_3344 * _537._m7.w);
    }
    float3 _3419 = mix(mix(_9298, _9012, float3(_2718._m1.y)), _537._m7.xyz, float3(_9347));
    float3 _9348;
    if (_537._m33.w > 0.5)
    {
        _9348 = _3419 / (float3(1.0) + _3419);
    }
    else
    {
        _9348 = _3419;
    }
    out.m_3431 = float4(_9348, in.m_2620.w);
    float2 _9441;
    do
    {
        if (in.m_3441.w <= 0.0)
        {
            _9441 = float2(0.0);
            break;
        }
        _9441 = ((in.m_3441.xy / float2(in.m_3441.w)) - (in.m_3440.xy / float2(in.m_3440.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3439 = _9441;
    return out;
}

