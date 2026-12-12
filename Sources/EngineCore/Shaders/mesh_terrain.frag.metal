// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8a01545364542ab2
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

struct _254
{
    float4 _m0[1];
};

struct _571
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

struct _1685
{
    uint _m0[1];
};

struct _1946
{
    uint _m0[1];
};

struct _2810
{
    float4 _m0[1024];
};

struct _2845
{
    float4 _m0[1024];
};

struct _2853
{
    float4 _m0[1024];
};

struct _2947
{
    uint4 _m0[1024];
};

struct _2969
{
    uint4 _m0[1024];
};

struct _3204
{
    float4 _m0;
};

struct _3297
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

constant spvUnsafeArray<float3, 4> _1167 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1483 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1492 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2647 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4088 [[color(0)]];
    float2 m_4096 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2820 [[user(locn0)]];
    float3 m_3189 [[user(locn1)]];
    float2 m_3184 [[user(locn2)]];
    float4 m_3201 [[user(locn3)]];
    float4 m_3352 [[user(locn5)]];
    float4 m_4097 [[user(locn6)]];
    float4 m_4098 [[user(locn7)]];
    float4 m_3242 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3297& _3299 [[buffer(2)]], constant _2810& _2812 [[buffer(3)]], constant _2845& _2847 [[buffer(4)]], constant _2853& _2855 [[buffer(5)]], constant _2947& _2949 [[buffer(6)]], constant _2969& _2971 [[buffer(7)]], constant _571& _573 [[buffer(15)]], constant _3204& _3206 [[buffer(16)]], const device _254& _256 [[buffer(20)]], const device _1685& _1687 [[buffer(22)]], const device _1946& _1948 [[buffer(24)]], texture2d<float> _591 [[texture(0)]], texture2d<float> _450 [[texture(1)]], texture2d<float> _338 [[texture(2)]], texture2d<float> _471 [[texture(3)]], texture2d<float> _3135 [[texture(4)]], texture2d<float> _353 [[texture(5)]], texture2d<float> _2586 [[texture(6)]], texture2d<float> _2691 [[texture(7)]], sampler _591Smplr [[sampler(0)]], sampler _340 [[sampler(1)]], sampler _2693 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _4224 = int(_256._m0[0].x + 0.5);
    int _4228 = int(_256._m0[0].y + 0.5);
    float2 _4236 = (in.m_3184 * _256._m0[0].z) + float2(_256._m0[0].w);
    float4 _4188 = _338.sample(_340, _4236, level(0.0));
    float4 _10646;
    if (_4224 > 4)
    {
        _10646 = _353.sample(_340, _4236, level(0.0));
    }
    else
    {
        _10646 = float4(0.0);
    }
    float4 _4189 = _10646;
    float2 _4258 = (in.m_3184 - float2(0.5)) * _256._m0[1].xy;
    float2 _4260 = dfdx(_4258);
    float2 _4262 = dfdy(_4258);
    float3 _10651;
    float3 _10655;
    float _10658;
    _10658 = 0.0;
    _10655 = float3(0.0);
    _10651 = float3(0.0);
    float3 _11849;
    float3 _11851;
    float _11852;
    for (int _10647 = 0; _10647 < 8; _10658 = _11852, _10655 = _11851, _10651 = _11849, _10647++)
    {
        if (_10647 >= _4224)
        {
            break;
        }
        float _10648;
        if (_10647 < 4)
        {
            _10648 = _4188[_10647];
        }
        else
        {
            _10648 = _4189[_10647 - 4];
        }
        if (_10648 < 0.001953125)
        {
            _11852 = _10658;
            _11851 = _10655;
            _11849 = _10651;
            continue;
        }
        int _4292 = 3 + (_10647 / 4);
        int _4294 = spvSMod(_10647, 4);
        float2 _4302 = _4260 * ((device float*)&_256._m0[_4292])[_4294];
        float2 _4305 = _4262 * ((device float*)&_256._m0[_4292])[_4294];
        float _4408 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_4302, _4302), dot(_4305, _4305)) * _256._m0[2].w) * _256._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_256._m0[2].w) - 2.0, 0.0));
        float _4421 = float(_10647);
        float _4436 = (0.5 * exp2(ceil(_4408))) / _256._m0[2].w;
        float2 _4450 = (float2(mod(_4421, _256._m0[2].y), floor(_4421 / _256._m0[2].y)) + fast::clamp(fract(_4258 * ((device float*)&_256._m0[_4292])[_4294]), float2(_4436), float2(1.0 - _4436))) / _256._m0[2].yz;
        float3 _10652;
        if (((_4228 >> _10647) & 1) != 0)
        {
            float3 _4339 = (_471.sample(_340, _4450, level(_4408)).xyz * 2.0) - float3(1.0);
            float2 _4344 = _4339.xy * _256._m0[1].z;
            float3 _10376 = _4339;
            _10376.x = _4344.x;
            _10376.y = _4344.y;
            _10652 = _10376;
        }
        else
        {
            _10652 = float3(0.0, 0.0, 1.0);
        }
        _11852 = _10658 + _10648;
        _11851 = _10655 + (_10652 * _10648);
        _11849 = _10651 + (_450.sample(_340, _4450, level(_4408)).xyz * _10648);
    }
    bool _4363 = _10658 > 0.0;
    float _10662;
    if (_4363)
    {
        _10662 = 1.0 / _10658;
    }
    else
    {
        _10662 = 0.0;
    }
    float3 _10668;
    if (_4363)
    {
        _10668 = _10655 * _10662;
    }
    else
    {
        _10668 = float3(0.0, 0.0, 1.0);
    }
    float3 _3216 = in.m_3201.xyz * fast::max(_10651 * _10662, float3(0.0));
    if (_3206._m0.y > 0.5)
    {
        if (1.0 < _3206._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _3240 = fast::normalize(in.m_3189);
    float3 _3251 = in.m_3242.xyz - (_3240 * dot(_3240, in.m_3242.xyz));
    bool _3256 = dot(_3251, _3251) > 9.9999999600419720025001879548654e-13;
    bool _3263;
    if (_3256)
    {
        _3263 = dot(_10668, _10668) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _3263 = _3256;
    }
    float3 _10674;
    if (_3263)
    {
        float3 _3267 = fast::normalize(_3251);
        float3 _3279 = fast::normalize(_10668);
        _10674 = fast::normalize(((_3267 * _3279.x) + ((cross(_3240, _3267) * ((in.m_3242.w < 0.0) ? (-1.0) : 1.0)) * _3279.y)) + (_3240 * _3279.z));
    }
    else
    {
        _10674 = _3240;
    }
    bool _3302 = _3299._m5.w > 0.5;
    float _10671;
    if (_3302)
    {
        _10671 = fast::clamp(_3299._m1.z, 0.0, 1.0);
    }
    else
    {
        _10671 = 0.0;
    }
    bool _3320;
    if (_3302)
    {
        _3320 = !gl_FrontFacing;
    }
    else
    {
        _3320 = _3302;
    }
    float3 _10784;
    if (_3320 && (_10671 <= 0.0))
    {
        _10784 = -_10674;
    }
    else
    {
        _10784 = _10674;
    }
    float3 _3332 = fast::normalize(_573._m4.xyz);
    float3 _3338 = _573._m6.xyz - in.m_2820;
    float3 _3339 = fast::normalize(_3338);
    float3 _3344 = fast::normalize(_3332 + _3339);
    float3 _3350 = _3240 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3355 = in.m_3352.x > 0.5;
    float3 _10886;
    float _10907;
    if ((_573._m5.w > 0.5) && _3355)
    {
        float _4487;
        float _10752;
        float3 _10753;
        do
        {
            int _4479 = int(_573._m21.x);
            _4487 = dot(_573._m20.xyz, in.m_2820) + _573._m20.w;
            int _10675;
            _10675 = 0;
            for (;;)
            {
                bool _4493 = _10675 < (_4479 - 1);
                bool _4501;
                if (_4493)
                {
                    _4501 = _4487 > _573._m16[_10675];
                }
                else
                {
                    _4501 = _4493;
                }
                if (_4501)
                {
                    _10675++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_4487 > _573._m16[_10675])
            {
                _10753 = float3(1.0);
                _10752 = 1.0;
                break;
            }
            float _4622;
            bool _4623;
            float _4519 = dot(_3350, _3332);
            float _4525 = sqrt(fast::max(1.0 - (_4519 * _4519), 0.0));
            float _10677;
            do
            {
                _4622 = _573._m25.z;
                _4623 = _4622 <= 0.0;
                if (_4623)
                {
                    _10677 = _573._m22.z;
                    break;
                }
                _10677 = fast::max(_573._m25.w * (length(float3(_573._m14[_10675][0].x, _573._m14[_10675][1].x, _573._m14[_10675][2].x)) / length(float3(_573._m14[0][0].x, _573._m14[0][1].x, _573._m14[0][2].x))), fast::min(_573._m25.w, 1.0));
                break;
            } while(false);
            float _10695;
            do
            {
                float4 _4680 = _573._m14[_10675] * float4(in.m_2820 + (_3350 * (_573._m18[_10675] * (1.0 + (_10677 * _4525)))), 1.0);
                float _4683 = _4680.x;
                bool _4684 = _4683 < 0.0;
                bool _4691;
                if (!_4684)
                {
                    _4691 = _4683 > 1.0;
                }
                else
                {
                    _4691 = _4684;
                }
                bool _4698;
                if (!_4691)
                {
                    _4698 = _4680.y < 0.0;
                }
                else
                {
                    _4698 = _4691;
                }
                bool _4705;
                if (!_4698)
                {
                    _4705 = _4680.y > 1.0;
                }
                else
                {
                    _4705 = _4698;
                }
                if (_4705)
                {
                    _10695 = 1.0;
                    break;
                }
                float2 _4718 = float2(float(_10675 & 1), float(_10675 >> 1)) * _573._m23.xy;
                float _4725 = fast::min(_4680.z, 1.0) - _573._m19[_10675];
                float2 _4748 = _4718 + (_4680.xy * _573._m23.xy);
                float2 _4761 = _573._m22.xy * 0.5;
                float4 _4774 = float4(_4718 + _4761, (_4718 + _573._m23.xy) - _4761);
                float _10693;
                do
                {
                    int _4791 = int(_4622);
                    if (_4791 > 0)
                    {
                        float2 _4825 = _573._m22.xy * _10677;
                        float _4827 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _4835 = 1.0 / float(_4791);
                        float _10691;
                        float _10692;
                        float2 _10694;
                        _10694 = float2(cos(_4827), sin(_4827));
                        _10692 = 0.0;
                        _10691 = 0.0;
                        for (int _10690 = 0; _10690 < _4791; )
                        {
                            float _4846 = (float(_10690) + 0.5) * _4835;
                            float _4853 = 1.0 - (0.5 * _4846);
                            float2 _4863 = fast::clamp(_4748 + ((_10694 * sqrt(_4846)) * _4825), _4774.xy, _4774.zw);
                            _10694 = float2((_10694.x * (-0.7373688220977783203125)) - (_10694.y * 0.675490319728851318359375), (_10694.x * 0.675490319728851318359375) + (_10694.y * (-0.7373688220977783203125)));
                            _10692 += _4853;
                            _10691 += (_4853 * spvDepthCast(_591).sample_compare(_591Smplr, float3(_4863, _4725).xy, _4725));
                            _10690++;
                            continue;
                        }
                        _10693 = _10691 / _10692;
                        break;
                    }
                    float _10689;
                    do
                    {
                        int _4939 = int(_573._m22.z);
                        if (_4939 <= 0)
                        {
                            _10689 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_4748, _4774.xy, _4774.zw), _4725).xy, _4725);
                            break;
                        }
                        float2 _4962 = (_4748 / _573._m22.xy) + float2(0.5);
                        float2 _4963 = floor(_4962);
                        float2 _4968 = _4962 - _4963;
                        float2 _4971 = _4963 - float2(0.5);
                        bool _4975 = _4939 == 1;
                        spvUnsafeArray<float2, 3> _4923;
                        spvUnsafeArray<float2, 3> _4924;
                        if (_4975)
                        {
                            float2 _4978 = _4968 * 2.0;
                            _4923[0] = float2(3.0) - _4978;
                            _4923[1] = float2(1.0) + _4978;
                            _4924[0] = ((float2(2.0) - _4968) / _4923[0]) - float2(1.0);
                            _4924[1] = (_4968 / _4923[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _5005 = _4968 * 3.0;
                            _4923[0] = float2(4.0) - _5005;
                            _4923[1] = float2(7.0);
                            _4923[2] = float2(1.0) + _5005;
                            _4924[0] = ((float2(3.0) - (_4968 * 2.0)) / _4923[0]) - float2(2.0);
                            _4924[1] = (float2(3.0) + _4968) / _4923[1];
                            _4924[2] = (_4968 / _4923[2]) + float2(2.0);
                        }
                        int _11974 = _4975 ? 2 : 3;
                        int _10679;
                        float _10682;
                        _10682 = 0.0;
                        _10679 = 0;
                        float _10688;
                        for (; _10679 < _11974; _10682 = _10688, _10679++)
                        {
                            _10688 = _10682;
                            for (int _10685 = 0; _10685 < _11974; )
                            {
                                float2 _5067 = fast::clamp(_573._m22.xy * (_4971 + float2(_4924[_10685].x, _4924[_10679].y)), _4774.xy, _4774.zw);
                                _10688 += ((_4923[_10685].x * _4923[_10679].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(_5067, _4725).xy, _4725));
                                _10685++;
                                continue;
                            }
                        }
                        _10689 = _10682 * (_4975 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _10693 = _10689;
                    break;
                } while(false);
                _10695 = _10693;
                break;
            } while(false);
            float3 _10747;
            float _10750;
            if (_4487 > _573._m17[_10675])
            {
                float _4561 = (_4487 - _573._m17[_10675]) / (_573._m16[_10675] - _573._m17[_10675]);
                int _4563 = _10675 + 1;
                float3 _10748;
                float _10751;
                if (_4563 < _4479)
                {
                    float _10706;
                    do
                    {
                        if (_4623)
                        {
                            _10706 = _573._m22.z;
                            break;
                        }
                        _10706 = fast::max(_573._m25.w * (length(float3(_573._m14[_4563][0].x, _573._m14[_4563][1].x, _573._m14[_4563][2].x)) / length(float3(_573._m14[0][0].x, _573._m14[0][1].x, _573._m14[0][2].x))), fast::min(_573._m25.w, 1.0));
                        break;
                    } while(false);
                    float _10725;
                    do
                    {
                        float4 _5166 = _573._m14[_4563] * float4(in.m_2820 + (_3350 * (_573._m18[_4563] * (1.0 + (_10706 * _4525)))), 1.0);
                        float _5169 = _5166.x;
                        bool _5170 = _5169 < 0.0;
                        bool _5177;
                        if (!_5170)
                        {
                            _5177 = _5169 > 1.0;
                        }
                        else
                        {
                            _5177 = _5170;
                        }
                        bool _5184;
                        if (!_5177)
                        {
                            _5184 = _5166.y < 0.0;
                        }
                        else
                        {
                            _5184 = _5177;
                        }
                        bool _5191;
                        if (!_5184)
                        {
                            _5191 = _5166.y > 1.0;
                        }
                        else
                        {
                            _5191 = _5184;
                        }
                        if (_5191)
                        {
                            _10725 = 1.0;
                            break;
                        }
                        float2 _5204 = float2(float(_4563 & 1), float(_4563 >> 1)) * _573._m23.xy;
                        float _5211 = fast::min(_5166.z, 1.0) - _573._m19[_4563];
                        float2 _5234 = _5204 + (_5166.xy * _573._m23.xy);
                        float2 _5247 = _573._m22.xy * 0.5;
                        float4 _5260 = float4(_5204 + _5247, (_5204 + _573._m23.xy) - _5247);
                        float _10723;
                        do
                        {
                            int _5277 = int(_4622);
                            if (_5277 > 0)
                            {
                                float2 _5311 = _573._m22.xy * _10706;
                                float _5313 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _5321 = 1.0 / float(_5277);
                                float _10721;
                                float _10722;
                                float2 _10724;
                                _10724 = float2(cos(_5313), sin(_5313));
                                _10722 = 0.0;
                                _10721 = 0.0;
                                for (int _10720 = 0; _10720 < _5277; )
                                {
                                    float _5332 = (float(_10720) + 0.5) * _5321;
                                    float _5339 = 1.0 - (0.5 * _5332);
                                    float2 _5349 = fast::clamp(_5234 + ((_10724 * sqrt(_5332)) * _5311), _5260.xy, _5260.zw);
                                    _10724 = float2((_10724.x * (-0.7373688220977783203125)) - (_10724.y * 0.675490319728851318359375), (_10724.x * 0.675490319728851318359375) + (_10724.y * (-0.7373688220977783203125)));
                                    _10722 += _5339;
                                    _10721 += (_5339 * spvDepthCast(_591).sample_compare(_591Smplr, float3(_5349, _5211).xy, _5211));
                                    _10720++;
                                    continue;
                                }
                                _10723 = _10721 / _10722;
                                break;
                            }
                            float _10719;
                            do
                            {
                                int _5425 = int(_573._m22.z);
                                if (_5425 <= 0)
                                {
                                    _10719 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_5234, _5260.xy, _5260.zw), _5211).xy, _5211);
                                    break;
                                }
                                float2 _5448 = (_5234 / _573._m22.xy) + float2(0.5);
                                float2 _5449 = floor(_5448);
                                float2 _5454 = _5448 - _5449;
                                float2 _5457 = _5449 - float2(0.5);
                                bool _5461 = _5425 == 1;
                                spvUnsafeArray<float2, 3> _5409;
                                spvUnsafeArray<float2, 3> _5410;
                                if (_5461)
                                {
                                    float2 _5464 = _5454 * 2.0;
                                    _5409[0] = float2(3.0) - _5464;
                                    _5409[1] = float2(1.0) + _5464;
                                    _5410[0] = ((float2(2.0) - _5454) / _5409[0]) - float2(1.0);
                                    _5410[1] = (_5454 / _5409[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _5491 = _5454 * 3.0;
                                    _5409[0] = float2(4.0) - _5491;
                                    _5409[1] = float2(7.0);
                                    _5409[2] = float2(1.0) + _5491;
                                    _5410[0] = ((float2(3.0) - (_5454 * 2.0)) / _5409[0]) - float2(2.0);
                                    _5410[1] = (float2(3.0) + _5454) / _5409[1];
                                    _5410[2] = (_5454 / _5409[2]) + float2(2.0);
                                }
                                int _11976 = _5461 ? 2 : 3;
                                int _10709;
                                float _10712;
                                _10712 = 0.0;
                                _10709 = 0;
                                float _10718;
                                for (; _10709 < _11976; _10712 = _10718, _10709++)
                                {
                                    _10718 = _10712;
                                    for (int _10715 = 0; _10715 < _11976; )
                                    {
                                        float2 _5553 = fast::clamp(_573._m22.xy * (_5457 + float2(_5410[_10715].x, _5410[_10709].y)), _5260.xy, _5260.zw);
                                        _10718 += ((_5409[_10715].x * _5409[_10709].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(_5553, _5211).xy, _5211));
                                        _10715++;
                                        continue;
                                    }
                                }
                                _10719 = _10712 * (_5461 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10723 = _10719;
                            break;
                        } while(false);
                        _10725 = _10723;
                        break;
                    } while(false);
                    _10751 = mix(_10695, _10725, _4561);
                    _10748 = mix(_1167[_10675], _1167[_4563], float3(_4561));
                }
                else
                {
                    _10751 = mix(_10695, 1.0, _4561);
                    _10748 = _1167[_10675];
                }
                _10750 = _10751;
                _10747 = _10748;
            }
            else
            {
                _10750 = _10695;
                _10747 = _1167[_10675];
            }
            _10753 = select(float3(1.0), _10747, bool3(_573._m22.w > 0.5));
            _10752 = _10750;
            break;
        } while(false);
        float _10908;
        if (_10752 > 0.0)
        {
            float _10833;
            do
            {
                float _5614 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_10784, _3332));
                if ((_573._m21.y < 0.5) || (_5614 <= 0.0))
                {
                    _10833 = 1.0;
                    break;
                }
                int _5625 = int(_573._m24.w);
                int2 _5628 = int2(gl_FragCoord.xy);
                float2 _5635 = float2(_5628) / float2(float(1 << _5625));
                int2 _5639 = _5628 >> int2(_5625);
                int _5642 = int(_573._m21.y);
                float _5653 = (0.004999999888241291046142578125 * _4487) + 0.001000000047497451305389404296875;
                float _5655 = 0.100000001490116119384765625 * _4487;
                float _10811;
                float _10812;
                float _10813;
                _10813 = 0.0;
                _10812 = 255.0;
                _10811 = 0.0;
                float _10819;
                float _10824;
                float _10828;
                float _11855;
                int _10810 = -1;
                float _10820 = _5655;
                for (; _10810 <= 1; _10813 = _10824, _10812 = _11855, _10811 = _10828, _10810++, _10820 = _10819)
                {
                    _10828 = _10811;
                    _10824 = _10813;
                    _10819 = _10820;
                    _11855 = _10812;
                    float _11856;
                    float _11864;
                    float _11866;
                    float _11867;
                    for (int _10815 = -1; _10815 <= 1; _10828 = _11867, _10824 = _11866, _10819 = _11864, _10815++, _11855 = _11856)
                    {
                        int2 _5670 = _5639 + int2(_10815, _10810);
                        int _5672 = _5670.x;
                        bool _5673 = _5672 < 0;
                        bool _5680;
                        if (!_5673)
                        {
                            _5680 = _5670.y < 0;
                        }
                        else
                        {
                            _5680 = _5673;
                        }
                        bool _5688;
                        if (!_5680)
                        {
                            _5688 = _5672 >= _5642;
                        }
                        else
                        {
                            _5688 = _5680;
                        }
                        if (_5688)
                        {
                            _11867 = _10828;
                            _11866 = _10824;
                            _11864 = _10819;
                            _11856 = _11855;
                            continue;
                        }
                        float2 _5697 = fast::max(float2(1.5) - abs(_5635 - float2(_5670)), float2(0.0));
                        float _5702 = _5697.x * _5697.y;
                        int _5709 = (_5670.y * _5642) + _5672;
                        float _5717 = abs(as_type<float>(_1687._m0[_5709] & 4294967040u) - _4487);
                        bool _5720 = _5717 < _10819;
                        float _11859;
                        if (_5720)
                        {
                            _11859 = float(_1687._m0[_5709] & 255u);
                        }
                        else
                        {
                            _11859 = _11855;
                        }
                        float _11980 = _5720 ? _5717 : _10819;
                        if ((_5702 <= 0.0) || (_5717 > _5653))
                        {
                            _11867 = _10828;
                            _11866 = _10824;
                            _11864 = _11980;
                            _11856 = _11859;
                            continue;
                        }
                        _11867 = _10828 + _5702;
                        _11866 = _10824 + (_5702 * float(_1687._m0[_5709] & 255u));
                        _11864 = _11980;
                        _11856 = _11859;
                    }
                }
                float _10814;
                if (_10811 > 0.0)
                {
                    _10814 = _10813 / (255.0 * _10811);
                }
                else
                {
                    _10814 = _10812 * 0.0039215688593685626983642578125;
                }
                _10833 = mix(1.0, _10814, _5614);
                break;
            } while(false);
            _10908 = _10752 * _10833;
        }
        else
        {
            _10908 = _10752;
        }
        _10907 = _10908;
        _10886 = _3216 * _10753;
    }
    else
    {
        _10907 = 1.0;
        _10886 = _3216;
    }
    float3 _3394 = _573._m5.xyz * _573._m4.w;
    float _3401 = abs(in.m_3242.w);
    float _10984;
    if (_3401 > 0.0)
    {
        _10984 = fast::min(_3401, 1.0);
    }
    else
    {
        _10984 = 1.0;
    }
    float3 _11500;
    if (!_3302)
    {
        float _3417 = dot(_10784, _3332);
        float3 _11353;
        if (_573._m29.x > 0.5)
        {
            float _5827 = (_573._m29.z * _10784.x) - (_573._m29.w * _10784.z);
            float _5840 = (_573._m29.w * _10784.x) + (_573._m29.z * _10784.z);
            float _5858 = 1.09254801273345947265625 * _5827;
            spvUnsafeArray<float, 9> _10309 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10784.y, 0.48860299587249755859375 * _5840, 0.48860299587249755859375 * _5827, _5858 * _10784.y, (1.09254801273345947265625 * _10784.y) * _5840, 0.3153919875621795654296875 * (((3.0 * _5840) * _5840) - 1.0), _5858 * _5840, 0.546274006366729736328125 * ((_5827 * _5827) - (_10784.y * _10784.y)) });
            spvUnsafeArray<float, 9> _5772 = _10309;
            float3 _11352;
            _11352 = float3(0.0);
            for (int _11351 = 0; _11351 < 9; )
            {
                _11352 += (_2586.read(uint2((int2(496, 256) + int2(_11351, 0))), 0).xyz * _5772[_11351]);
                _11351++;
                continue;
            }
            _11353 = fast::max(_11352, float3(0.0)) * _573._m29.y;
        }
        else
        {
            _11353 = mix(_573._m9.xyz, _573._m8.xyz, float3((_10784.y * 0.5) + 0.5)) * _573._m8.w;
        }
        float3 _3467 = (_10886 * ((_11353 * _10984) + ((_3394 * fast::max(_3417, 0.0)) * _10907))) + ((_3394 * ((powr(fast::max(dot(_10784, _3344), 0.0), _3299._m1.w) * _3299._m1.z) * step(0.0, _3417))) * _10907);
        bool _11402;
        float _11425;
        float3 _11434;
        float _11453;
        do
        {
            if (_573._m35.x < 0.5)
            {
                _11453 = 1.0;
                _11434 = float3(0.0);
                _11425 = 1.0;
                _11402 = false;
                break;
            }
            int _5966 = int(_573._m35.x);
            int _5969 = int(_573._m35.y);
            int _5972 = _5966 * _5969;
            int _6229 = int(_573._m35.w + 0.5);
            float _5982 = float(1 << int(_573._m35.z));
            float2 _5984 = float2(int2(gl_FragCoord.xy)) / float2(_5982);
            int2 _5987 = int2(floor(_5984));
            float2 _5991 = _5984 - float2(_5987);
            float _5997 = length(_3338);
            float _6002 = fwidth(_5997);
            float _6010 = ((0.00999999977648258209228515625 * _5997) + 0.00999999977648258209228515625) + ((1.5 * _6002) * _5982);
            float _11361;
            float _11362;
            float3 _11365;
            float _11368;
            _11368 = 0.0;
            _11365 = float3(0.0);
            _11362 = 0.0;
            _11361 = 0.0;
            float _11896;
            float _11901;
            float3 _11910;
            float _11913;
            for (int _11360 = 0; _11360 < 4; _11368 = _11913, _11365 = _11910, _11362 = _11901, _11361 = _11896, _11360++)
            {
                int2 _6020 = int2(_11360 & 1, _11360 >> 1);
                int2 _6029 = min((_5987 + _6020), int2(_5966 - 1, _5969 - 1));
                int _6036 = (_6029.y * _5966) + _6029.x;
                if (abs(as_type<float>(_1948._m0[_6036] & 4294967040u) - _5997) > _6010)
                {
                    _11913 = _11368;
                    _11910 = _11365;
                    _11901 = _11362;
                    _11896 = _11361;
                    continue;
                }
                float2 _6055 = mix(float2(1.0) - _5991, _5991, float2(_6020));
                float _6061 = fast::max(_6055.x * _6055.y, 0.00999999977648258209228515625);
                float3 _11912;
                float _11915;
                if ((_6229 & 2) != 0)
                {
                    int _6096 = (2 * _5972) + _6036;
                    _11915 = _11368 + (_6061 * as_type<float>(_1948._m0[(3 * _5972) + _6036]));
                    _11912 = _11365 + ((float3(float(_1948._m0[_6096] & 511u), float((_1948._m0[_6096] >> uint(9)) & 511u), float((_1948._m0[_6096] >> uint(18)) & 511u)) * exp2(float(int(_1948._m0[_6096] >> uint(27)) - 24))) * _6061);
                }
                else
                {
                    _11915 = _11368;
                    _11912 = _11365;
                }
                _11913 = _11915;
                _11910 = _11912;
                _11901 = _11362 + (_6061 * float(_1948._m0[_6036] & 255u));
                _11896 = _11361 + _6061;
            }
            if (_11361 < 9.9999997473787516355514526367188e-05)
            {
                _11453 = 1.0;
                _11434 = float3(0.0);
                _11425 = 1.0;
                _11402 = false;
                break;
            }
            _11453 = _11362 / (255.0 * _11361);
            _11434 = _11365 / float3(_11361);
            _11425 = _11368 / _11361;
            _11402 = true;
            break;
        } while(false);
        float3 _11502;
        if (_11402)
        {
            float3 _11474;
            do
            {
                int _6394 = int(_573._m35.w + 0.5);
                float3 _11473;
                if ((_6394 & 1) != 0)
                {
                    _11473 = fast::max(float3(_11453), ((((((_10886 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _11453) + ((_10886 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _11453) + ((_10886 * 2.755199909210205078125) + float3(0.69029998779296875))) * _11453);
                }
                else
                {
                    _11473 = float3(1.0);
                }
                float3 _6368 = _11353 * _11473;
                if ((_6394 & 2) == 0)
                {
                    _11474 = _6368;
                    break;
                }
                _11474 = mix(_6368, _11434 + (_6368 * _11425), float3(_573._m36.y));
                break;
            } while(false);
            _11502 = _3467 + ((_10886 * (_11474 - _11353)) * _10984);
        }
        else
        {
            _11502 = _3467;
        }
        float3 _11501;
        if (_573._m13.w > 0.5)
        {
            float2 _6453 = fast::clamp(floor(gl_FragCoord.xy * _573._m12.xy), float2(0.0), _573._m13.xy - float2(1.0));
            uint _6481 = uint((((fast::clamp(floor((log2(fast::max(dot(_573._m11.xyz, in.m_2820) + _573._m11.w, 9.9999999747524270787835121154785e-07)) * _573._m12.z) + _573._m12.w), 0.0, _573._m13.z - 1.0) * _573._m13.y) + _6453.y) * _573._m13.x) + _6453.x);
            uint _6483 = _6481 >> uint(2);
            uint _6485 = _6481 & 3u;
            uint _6489 = _2949._m0[_6483][_6485] & 65535u;
            uint _6491 = _2949._m0[_6483][_6485] >> uint(16);
            float3 _11503;
            _11503 = _11502;
            float3 _3573;
            spvUnsafeArray<float2, 3> _7055;
            spvUnsafeArray<float2, 3> _7056;
            spvUnsafeArray<float2, 3> _7418;
            spvUnsafeArray<float2, 3> _7419;
            for (uint _11499 = _6489; _11499 < (_6489 + _6491); _11503 = _3573, _11499++)
            {
                uint _6497 = _11499 / 3u;
                uint _6510 = (_2971._m0[_6497 >> uint(2)][_6497 & 3u] >> ((_11499 - (_6497 * 3u)) * 10u)) & 1023u;
                float3 _6527 = _2812._m0[_6510].xyz - in.m_2820;
                float _6530 = dot(_6527, _6527);
                float _6534 = _6530 * _2812._m0[_6510].w;
                float _6539 = fast::clamp(1.0 - (_6534 * _6534), 0.0, 1.0);
                float3 _6544 = _6527 * rsqrt(fast::max(_6530, 9.9999999392252902907785028219223e-09));
                float _6562 = fast::clamp((dot(-_6544, _2855._m0[_6510].xyz) * _2847._m0[_6510].w) + _2855._m0[_6510].w, 0.0, 1.0);
                float3 _6575 = _2847._m0[_6510].xyz * ((((_6539 * _6539) * _6562) * _6562) / fast::max(_6530, 9.9999997473787516355514526367188e-05));
                float3 _11806;
                if (_3355)
                {
                    float _11727;
                    do
                    {
                        uint _6613 = uint(_573._m21.z);
                        if (_6510 < _6613)
                        {
                            float _6635 = _573._m26[_6510].z * fast::max((_573._m15[_6510] * float4(in.m_2820, 1.0)).w, 0.0);
                            float4 _6659 = _573._m15[_6510] * float4((in.m_2820 + (_3350 * (_6635 * _573._m25.x))) + (_6544 * (_6635 * _573._m25.y)), 1.0);
                            float _6661 = _6659.w;
                            if (_6661 <= 0.0)
                            {
                                _11727 = 1.0;
                                break;
                            }
                            float3 _6670 = _6659.xyz / float3(_6661);
                            float _6672 = _6670.x;
                            bool _6673 = _6672 < 0.0;
                            bool _6680;
                            if (!_6673)
                            {
                                _6680 = _6672 > 1.0;
                            }
                            else
                            {
                                _6680 = _6673;
                            }
                            bool _6687;
                            if (!_6680)
                            {
                                _6687 = _6670.y < 0.0;
                            }
                            else
                            {
                                _6687 = _6680;
                            }
                            bool _6694;
                            if (!_6687)
                            {
                                _6694 = _6670.y > 1.0;
                            }
                            else
                            {
                                _6694 = _6687;
                            }
                            bool _6701;
                            if (!_6694)
                            {
                                _6701 = _6670.z > 1.0;
                            }
                            else
                            {
                                _6701 = _6694;
                            }
                            if (_6701)
                            {
                                _11727 = 1.0;
                                break;
                            }
                            float _6707 = _6670.z;
                            float2 _6880 = _573._m26[_6510].xy + (_6670.xy * _573._m23.zw);
                            float2 _6893 = _573._m22.xy * 0.5;
                            float4 _6906 = float4(_573._m26[_6510].xy + _6893, (_573._m26[_6510].xy + _573._m23.zw) - _6893);
                            float _11725;
                            do
                            {
                                int _6923 = int(_573._m25.z);
                                if (_6923 > 0)
                                {
                                    float2 _6957 = _573._m22.xy * _573._m25.w;
                                    float _6959 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _6967 = 1.0 / float(_6923);
                                    float _11723;
                                    float _11724;
                                    float2 _11726;
                                    _11726 = float2(cos(_6959), sin(_6959));
                                    _11724 = 0.0;
                                    _11723 = 0.0;
                                    for (int _11722 = 0; _11722 < _6923; )
                                    {
                                        float _6978 = (float(_11722) + 0.5) * _6967;
                                        float2 _6982 = _11726 * sqrt(_6978);
                                        float _6985 = 1.0 - (0.5 * _6978);
                                        _11726 = float2((_11726.x * (-0.7373688220977783203125)) - (_11726.y * 0.675490319728851318359375), (_11726.x * 0.675490319728851318359375) + (_11726.y * (-0.7373688220977783203125)));
                                        _11724 += _6985;
                                        _11723 += (_6985 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_6880 + (_6982 * _6957), _6906.xy, _6906.zw), _6707).xy, _6707));
                                        _11722++;
                                        continue;
                                    }
                                    _11725 = _11723 / _11724;
                                    break;
                                }
                                float _11721;
                                do
                                {
                                    int _7071 = int(_573._m22.z);
                                    if (_7071 <= 0)
                                    {
                                        float2 _7081 = fast::clamp(_6880, _6906.xy, _6906.zw);
                                        _11721 = spvDepthCast(_591).sample_compare(_591Smplr, float3(_7081, _6707).xy, _6707);
                                        break;
                                    }
                                    float2 _7094 = (_6880 / _573._m22.xy) + float2(0.5);
                                    float2 _7095 = floor(_7094);
                                    float2 _7100 = _7094 - _7095;
                                    float2 _7103 = _7095 - float2(0.5);
                                    bool _7107 = _7071 == 1;
                                    if (_7107)
                                    {
                                        float2 _7110 = _7100 * 2.0;
                                        _7055[0] = float2(3.0) - _7110;
                                        _7055[1] = float2(1.0) + _7110;
                                        _7056[0] = ((float2(2.0) - _7100) / _7055[0]) - float2(1.0);
                                        _7056[1] = (_7100 / _7055[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7137 = _7100 * 3.0;
                                        _7055[0] = float2(4.0) - _7137;
                                        _7055[1] = float2(7.0);
                                        _7055[2] = float2(1.0) + _7137;
                                        _7056[0] = ((float2(3.0) - (_7100 * 2.0)) / _7055[0]) - float2(2.0);
                                        _7056[1] = (float2(3.0) + _7100) / _7055[1];
                                        _7056[2] = (_7100 / _7055[2]) + float2(2.0);
                                    }
                                    int _11982 = _7107 ? 2 : 3;
                                    int _11711;
                                    float _11714;
                                    _11714 = 0.0;
                                    _11711 = 0;
                                    float _11720;
                                    for (; _11711 < _11982; _11714 = _11720, _11711++)
                                    {
                                        _11720 = _11714;
                                        for (int _11717 = 0; _11717 < _11982; )
                                        {
                                            _11720 += ((_7055[_11717].x * _7055[_11711].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_7103 + float2(_7056[_11717].x, _7056[_11711].y)), _6906.xy, _6906.zw), _6707).xy, _6707));
                                            _11717++;
                                            continue;
                                        }
                                    }
                                    _11721 = _11714 * (_7107 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11725 = _11721;
                                break;
                            } while(false);
                            _11727 = _11725;
                            break;
                        }
                        uint _6719 = _6510 - _6613;
                        if (_6719 >= uint(_573._m21.w))
                        {
                            _11727 = 1.0;
                            break;
                        }
                        float _6740 = _573._m27[_6719].w * length(in.m_2820 - _573._m27[_6719].xyz);
                        float3 _6758 = ((in.m_2820 + (_3350 * (_6740 * _573._m25.x))) + (_6544 * (_6740 * _573._m25.y))) - _573._m27[_6719].xyz;
                        float3 _6760 = abs(_6758);
                        float _6762 = _6760.x;
                        float _6764 = _6760.y;
                        bool _6765 = _6762 >= _6764;
                        bool _6773;
                        if (_6765)
                        {
                            _6773 = _6762 >= _6760.z;
                        }
                        else
                        {
                            _6773 = _6765;
                        }
                        float _11691;
                        int _11693;
                        if (_6773)
                        {
                            _11693 = (_6758.x > 0.0) ? 0 : 1;
                            _11691 = _6762;
                        }
                        else
                        {
                            float _6785 = _6760.z;
                            bool _6786 = _6764 >= _6785;
                            int _11694;
                            if (_6786)
                            {
                                _11694 = (_6758.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11694 = (_6758.z > 0.0) ? 4 : 5;
                            }
                            _11693 = _11694;
                            _11691 = _6786 ? _6764 : _6785;
                        }
                        if (_11691 <= 0.0)
                        {
                            _11727 = 1.0;
                            break;
                        }
                        float2 _6823 = float2(dot(_6758, _1483[_11693]), dot(_6758, _1492[_11693])) / float2(_11691 * _573._m24.z);
                        float _6830 = _573._m28[_6719].z + (_573._m28[_6719].w / _11691);
                        if (_6830 > 1.0)
                        {
                            _11727 = 1.0;
                            break;
                        }
                        float2 _6848 = _573._m28[_6719].xy + (float2(float(spvSMod(_11693, 3)), float(_11693 / 3)) * _573._m24.xy);
                        float2 _7243 = _6848 + (float2(0.5 + (0.5 * _6823.x), 0.5 - (0.5 * _6823.y)) * _573._m24.xy);
                        float2 _7256 = _573._m22.xy * 0.5;
                        float4 _7269 = float4(_6848 + _7256, (_6848 + _573._m24.xy) - _7256);
                        float _11709;
                        do
                        {
                            int _7286 = int(_573._m25.z);
                            if (_7286 > 0)
                            {
                                float2 _7320 = _573._m22.xy * _573._m25.w;
                                float _7322 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7330 = 1.0 / float(_7286);
                                float _11707;
                                float _11708;
                                float2 _11710;
                                _11710 = float2(cos(_7322), sin(_7322));
                                _11708 = 0.0;
                                _11707 = 0.0;
                                for (int _11706 = 0; _11706 < _7286; )
                                {
                                    float _7341 = (float(_11706) + 0.5) * _7330;
                                    float2 _7345 = _11710 * sqrt(_7341);
                                    float _7348 = 1.0 - (0.5 * _7341);
                                    _11710 = float2((_11710.x * (-0.7373688220977783203125)) - (_11710.y * 0.675490319728851318359375), (_11710.x * 0.675490319728851318359375) + (_11710.y * (-0.7373688220977783203125)));
                                    _11708 += _7348;
                                    _11707 += (_7348 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_7243 + (_7345 * _7320), _7269.xy, _7269.zw), _6830).xy, _6830));
                                    _11706++;
                                    continue;
                                }
                                _11709 = _11707 / _11708;
                                break;
                            }
                            float _11705;
                            do
                            {
                                int _7434 = int(_573._m22.z);
                                if (_7434 <= 0)
                                {
                                    _11705 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_7243, _7269.xy, _7269.zw), _6830).xy, _6830);
                                    break;
                                }
                                float2 _7457 = (_7243 / _573._m22.xy) + float2(0.5);
                                float2 _7458 = floor(_7457);
                                float2 _7463 = _7457 - _7458;
                                float2 _7466 = _7458 - float2(0.5);
                                bool _7470 = _7434 == 1;
                                if (_7470)
                                {
                                    float2 _7473 = _7463 * 2.0;
                                    _7418[0] = float2(3.0) - _7473;
                                    _7418[1] = float2(1.0) + _7473;
                                    _7419[0] = ((float2(2.0) - _7463) / _7418[0]) - float2(1.0);
                                    _7419[1] = (_7463 / _7418[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7500 = _7463 * 3.0;
                                    _7418[0] = float2(4.0) - _7500;
                                    _7418[1] = float2(7.0);
                                    _7418[2] = float2(1.0) + _7500;
                                    _7419[0] = ((float2(3.0) - (_7463 * 2.0)) / _7418[0]) - float2(2.0);
                                    _7419[1] = (float2(3.0) + _7463) / _7418[1];
                                    _7419[2] = (_7463 / _7418[2]) + float2(2.0);
                                }
                                int _11985 = _7470 ? 2 : 3;
                                int _11695;
                                float _11698;
                                _11698 = 0.0;
                                _11695 = 0;
                                float _11704;
                                for (; _11695 < _11985; _11698 = _11704, _11695++)
                                {
                                    _11704 = _11698;
                                    for (int _11701 = 0; _11701 < _11985; )
                                    {
                                        _11704 += ((_7418[_11701].x * _7418[_11695].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_7466 + float2(_7419[_11701].x, _7419[_11695].y)), _7269.xy, _7269.zw), _6830).xy, _6830));
                                        _11701++;
                                        continue;
                                    }
                                }
                                _11705 = _11698 * (_7470 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11709 = _11705;
                            break;
                        } while(false);
                        _11727 = _11709;
                        break;
                    } while(false);
                    _11806 = _6575 * _11727;
                }
                else
                {
                    _11806 = _6575;
                }
                float _3544 = dot(_10784, _6544);
                _3573 = _11503 + (((_10886 * fast::max(_3544, 0.0)) * _11806) + (_11806 * ((powr(fast::max(dot(_10784, fast::normalize(_6544 + _3339)), 0.0), _3299._m1.w) * _3299._m1.z) * step(0.0, _3544))));
            }
            _11501 = _11503;
        }
        else
        {
            _11501 = _11502;
        }
        _11500 = _11501;
    }
    else
    {
        float _3579 = fast::clamp(_256._m0[2].x, 0.0, 1.0);
        float _3583 = fast::clamp(_256._m0[1].w, 0.04500000178813934326171875, 1.0);
        float _3587 = _3583 * _3583;
        float3 _3592 = _10886 * (1.0 - _3579);
        float3 _3598 = mix(float3(0.039999999105930328369140625), _10886, float3(_3579));
        bool _3602 = _10671 > 0.0;
        float3 _10898;
        if (_3602)
        {
            float3 _3607 = dfdx(in.m_2820);
            float3 _3609 = dfdy(in.m_2820);
            float3 _3610 = cross(_3607, _3609);
            float3 _10899;
            if (dot(_3610, _3610) > 9.9999996826552253889678874634872e-21)
            {
                _10899 = fast::normalize((fast::normalize(_3610) * ((dot(_3610, _3339) < 0.0) ? (-1.0) : 1.0)) + (_10784 - _3240));
            }
            else
            {
                _10899 = _10784;
            }
            _10898 = _10899;
        }
        else
        {
            _10898 = _10784;
        }
        float _3636 = fast::max(dot(_10898, _3339), 9.9999997473787516355514526367188e-05);
        float _3645 = dot(_10898, _3332);
        float _3646 = fast::clamp(_3645, 0.0, 1.0);
        float _3651 = fast::clamp(dot(_10898, _3344), 0.0, 1.0);
        float _3656 = fast::clamp(dot(_3339, _3344), 0.0, 1.0);
        float _10902;
        float _10903;
        if (_3602)
        {
            _10903 = fast::max(_3636, 0.5);
            _10902 = fast::max(_3656, 0.5);
        }
        else
        {
            _10903 = _3636;
            _10902 = _3656;
        }
        float3 _7602 = float3(1.0) - _3598;
        float3 _7605 = _3598 + (_7602 * powr(1.0 - _10902, 5.0));
        float _7612 = _3587 * _3587;
        float _7617 = _7612 - 1.0;
        float _7619 = ((_3651 * _3651) * _7617) + 1.0;
        float _7639 = 1.0 - _7612;
        float _7643 = sqrt(((_10903 * _10903) * _7639) + _7612);
        float3 _3702 = (((((float3(1.0) - _7605) * _3592) * fast::clamp(dot(_10784, _3332), 0.0, 1.0)) + (((_7605 * ((_7612 / ((3.1415927410125732421875 * _7619) * _7619)) * (0.5 / fast::max((_3646 * _7643) + (_10903 * sqrt(((_3646 * _3646) * _7639) + _7612)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3646)) * _3394) * _10907;
        float3 _10998;
        if (_3602)
        {
            _10998 = _3702 + (((((_3592 * _3394) * _10907) * _10671) * fast::clamp(-_3645, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3339, _3332), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10998 = _3702;
        }
        float3 _10933;
        float2 _10949;
        float3 _10961;
        if (_573._m29.x > 0.5)
        {
            float4 _7676 = _2691.sample(_2693, (((float2(_10903, _3583) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7735 = (_573._m29.z * _10784.x) - (_573._m29.w * _10784.z);
            float _7748 = (_573._m29.w * _10784.x) + (_573._m29.z * _10784.z);
            float _7766 = 1.09254801273345947265625 * _7735;
            spvUnsafeArray<float, 9> _10290 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10784.y, 0.48860299587249755859375 * _7748, 0.48860299587249755859375 * _7735, _7766 * _10784.y, (1.09254801273345947265625 * _10784.y) * _7748, 0.3153919875621795654296875 * (((3.0 * _7748) * _7748) - 1.0), _7766 * _7748, 0.546274006366729736328125 * ((_7735 * _7735) - (_10784.y * _10784.y)) });
            spvUnsafeArray<float, 9> _7680 = _10290;
            float3 _10916;
            _10916 = float3(0.0);
            for (int _10915 = 0; _10915 < 9; )
            {
                _10916 += (_2586.read(uint2((int2(496, 256) + int2(_10915, 0))), 0).xyz * _7680[_10915]);
                _10915++;
                continue;
            }
            float3 _3756 = reflect(-_3339, _10898);
            float _7861 = _3756.x;
            float _7866 = _3756.z;
            float2 _7898 = float2((precise::atan2((_573._m29.z * _7861) - (_573._m29.w * _7866), -((_573._m29.w * _7861) + (_573._m29.z * _7866))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3756.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7830 = _3583 * 5.0;
            int _7833 = min(int(_7830), 4);
            float2 _7919 = (_7898 * float2(_2647[_7833].zw)) - float2(0.5);
            float2 _7921 = floor(_7919);
            float2 _7924 = _7919 - _7921;
            int _7927 = int(_7921.x);
            int _7930 = int(_7921.y);
            int _10918;
            if (_7927 < 0)
            {
                _10918 = _7927 + _2647[_7833].z;
            }
            else
            {
                _10918 = _7927;
            }
            int _10919;
            if (_10918 >= _2647[_7833].z)
            {
                _10919 = _10918 - _2647[_7833].z;
            }
            else
            {
                _10919 = _10918;
            }
            int _7950 = _10919 + 1;
            int _11986 = (_7950 == _2647[_7833].z) ? 0 : _7950;
            int _7965 = min((_7930 + 1), (_2647[_7833].w - 1));
            int _7967 = max(_7930, 0);
            float3 _8020 = float3(_7924.x);
            int _7840 = _7833 + 1;
            float2 _8052 = (_7898 * float2(_2647[_7840].zw)) - float2(0.5);
            float2 _8054 = floor(_8052);
            float2 _8057 = _8052 - _8054;
            int _8060 = int(_8054.x);
            int _8063 = int(_8054.y);
            int _10925;
            if (_8060 < 0)
            {
                _10925 = _8060 + _2647[_7840].z;
            }
            else
            {
                _10925 = _8060;
            }
            int _10926;
            if (_10925 >= _2647[_7840].z)
            {
                _10926 = _10925 - _2647[_7840].z;
            }
            else
            {
                _10926 = _10925;
            }
            int _8083 = _10926 + 1;
            int _11987 = (_8083 == _2647[_7840].z) ? 0 : _8083;
            int _8098 = min((_8063 + 1), (_2647[_7840].w - 1));
            int _8100 = max(_8063, 0);
            float3 _8153 = float3(_8057.x);
            float3 _7855 = mix(mix(mix(_2586.read(uint2((_2647[_7833].xy + int2(_10919, _7967))), 0).xyz, _2586.read(uint2((_2647[_7833].xy + int2(_11986, _7967))), 0).xyz, _8020), mix(_2586.read(uint2((_2647[_7833].xy + int2(_10919, _7965))), 0).xyz, _2586.read(uint2((_2647[_7833].xy + int2(_11986, _7965))), 0).xyz, _8020), float3(_7924.y)), mix(mix(_2586.read(uint2((_2647[_7840].xy + int2(_10926, _8100))), 0).xyz, _2586.read(uint2((_2647[_7840].xy + int2(_11987, _8100))), 0).xyz, _8153), mix(_2586.read(uint2((_2647[_7840].xy + int2(_10926, _8098))), 0).xyz, _2586.read(uint2((_2647[_7840].xy + int2(_11987, _8098))), 0).xyz, _8153), float3(_8057.y)), float3(_7830 - float(_7833))) * _573._m29.y;
            _10961 = fast::max(_10916, float3(0.0)) * _573._m29.y;
            _10949 = _7676.xy;
            _10933 = _7855;
        }
        else
        {
            float4 _8171 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _3583) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8173 = _8171.x;
            float3 _8208 = mix(_573._m9.xyz, _573._m8.xyz, float3((_10784.y * 0.5) + 0.5)) * _573._m8.w;
            _10961 = _8208;
            _10949 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8173 * _8173, exp2((-9.27999973297119140625) * _10903)) * _8173) + _8171.y)) + _8171.zw;
            _10933 = mix(mix(_573._m9.xyz, _573._m8.xyz, float3((reflect(-_3339, _10898).y * 0.5) + 0.5)) * _573._m8.w, _8208, float3(_3583));
        }
        bool _3782 = _3299._m6.w > 0.5;
        bool _3788;
        if (_3782)
        {
            _3788 = _573._m33.z > 0.5;
        }
        else
        {
            _3788 = _3782;
        }
        float3 _10970;
        if (_3788)
        {
            float3 _10946;
            do
            {
                float _8287 = ((_573._m32.x * (1.0 - smoothstep(_573._m33.x * 0.5, _573._m33.x, abs(dot(_573._m31.xyz, in.m_2820) - _573._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3350, _573._m31.xyz))) * (1.0 - smoothstep(_573._m32.y * 0.5, _573._m32.y, _3583));
                if (_8287 <= 0.0)
                {
                    _10946 = _10933;
                    break;
                }
                float4 _8312 = _573._m30 * float4(in.m_2820 + ((_10784 - (_573._m31.xyz * dot(_10784, _573._m31.xyz))) * _573._m32.w), 1.0);
                float2 _8325 = ((float2(_8312.x, -_8312.y) / float2(_8312.w)) * 0.5) + float2(0.5);
                float _8329 = _573._m32.z * _3583;
                float3 _10944;
                float _10945;
                _10945 = 0.0;
                _10944 = float3(0.0);
                for (int _10943 = 0; _10943 < 12; )
                {
                    float _8336 = float(_10943);
                    float _8344 = _8336 * 2.3999631404876708984375;
                    float2 _8356 = _8325 + (float2(cos(_8344) * _573._m33.y, sin(_8344)) * (sqrt((_8336 + 0.5) * 0.083333335816860198974609375) * _8329));
                    float2 _8361 = fast::min(_8356, float2(1.0) - _8356);
                    float _8367 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_8361.x, _8361.y));
                    float4 _8375 = _3135.sample(_340, fast::clamp(_8356, float2(0.0), float2(1.0)), level(0.0));
                    float3 _8377 = _8375.xyz;
                    _10945 += (_8375.w * _8367);
                    _10944 += ((_8377 / (float3(1.0) - fast::min(_8377, float3(0.99500000476837158203125)))) * _8367);
                    _10943++;
                    continue;
                }
                _10946 = mix(_10933, (_10944 * float3(0.083333335816860198974609375)) + (_10933 * (1.0 - (_10945 * 0.083333335816860198974609375))), float3(_8287));
                break;
            } while(false);
            _10970 = _10946;
        }
        else
        {
            _10970 = _10933;
        }
        float3 _3808 = (_3598 * _10949.x) + float3(_10949.y);
        float3 _3813 = (float3(1.0) - _3808) * _3592;
        float3 _3824 = _10998 + (((_3813 * _10961) + (_3808 * _10970)) * _10984);
        bool _11043;
        float2 _11044;
        float3 _11051;
        float3 _11058;
        float _11066;
        float3 _11075;
        float3 _11084;
        float _11094;
        do
        {
            if (_573._m35.x < 0.5)
            {
                _11094 = 1.0;
                _11084 = float3(0.0, 1.0, 0.0);
                _11075 = float3(0.0);
                _11066 = 1.0;
                _11058 = float3(0.0);
                _11051 = float3(0.0);
                _11044 = float2(0.0);
                _11043 = false;
                break;
            }
            int _8464 = int(_573._m35.x);
            int _8467 = int(_573._m35.y);
            int _8470 = _8464 * _8467;
            int _8727 = int(_573._m35.w + 0.5);
            float _8480 = float(1 << int(_573._m35.z));
            float2 _8482 = float2(int2(gl_FragCoord.xy)) / float2(_8480);
            int2 _8485 = int2(floor(_8482));
            float2 _8489 = _8482 - float2(_8485);
            float _8495 = length(_3338);
            float _8500 = fwidth(_8495);
            float _8508 = ((0.00999999977648258209228515625 * _8495) + 0.00999999977648258209228515625) + ((1.5 * _8500) * _8480);
            float _11002;
            float _11003;
            float3 _11004;
            float3 _11006;
            float _11009;
            float2 _11011;
            float3 _11013;
            float3 _11018;
            _11018 = float3(0.0);
            _11013 = float3(0.0);
            _11011 = float2(0.0);
            _11009 = 0.0;
            _11006 = float3(0.0);
            _11004 = float3(0.0);
            _11003 = 0.0;
            _11002 = 0.0;
            float _11868;
            float _11873;
            float3 _11878;
            float3 _11882;
            float _11885;
            float2 _11888;
            float3 _11890;
            float3 _11892;
            for (int _11001 = 0; _11001 < 4; _11018 = _11892, _11013 = _11890, _11011 = _11888, _11009 = _11885, _11006 = _11882, _11004 = _11878, _11003 = _11873, _11002 = _11868, _11001++)
            {
                int2 _8518 = int2(_11001 & 1, _11001 >> 1);
                int2 _8527 = min((_8485 + _8518), int2(_8464 - 1, _8467 - 1));
                int _8534 = (_8527.y * _8464) + _8527.x;
                if (abs(as_type<float>(_1948._m0[_8534] & 4294967040u) - _8495) > _8508)
                {
                    _11892 = _11018;
                    _11890 = _11013;
                    _11888 = _11011;
                    _11885 = _11009;
                    _11882 = _11006;
                    _11878 = _11004;
                    _11873 = _11003;
                    _11868 = _11002;
                    continue;
                }
                float2 _8553 = mix(float2(1.0) - _8489, _8489, float2(_8518));
                float _8559 = fast::max(_8553.x * _8553.y, 0.00999999977648258209228515625);
                float3 _11881;
                if ((_8727 & 1) != 0)
                {
                    float2 _8580 = unpack_snorm2x16_to_float(_1948._m0[_8470 + _8534]);
                    float _8733 = _8580.x;
                    float _8737 = _8580.y;
                    float _8739 = (1.0 - abs(_8733)) - abs(_8737);
                    float3 _8742 = float3(_8733, _8737, _8739);
                    float3 _11023;
                    if (_8739 < 0.0)
                    {
                        float2 _8761 = (float2(1.0) - abs(_8742.yx)) * float2((_8733 >= 0.0) ? 1.0 : (-1.0), (_8737 >= 0.0) ? 1.0 : (-1.0));
                        float3 _10588 = _8742;
                        _10588.x = _8761.x;
                        _10588.y = _8761.y;
                        _11023 = _10588;
                    }
                    else
                    {
                        _11023 = _8742;
                    }
                    _11881 = _11004 + (fast::normalize(_11023) * _8559);
                }
                else
                {
                    _11881 = _11004;
                }
                float3 _11884;
                float _11887;
                if ((_8727 & 2) != 0)
                {
                    int _8594 = (2 * _8470) + _8534;
                    _11887 = _11009 + (_8559 * as_type<float>(_1948._m0[(3 * _8470) + _8534]));
                    _11884 = _11006 + ((float3(float(_1948._m0[_8594] & 511u), float((_1948._m0[_8594] >> uint(9)) & 511u), float((_1948._m0[_8594] >> uint(18)) & 511u)) * exp2(float(int(_1948._m0[_8594] >> uint(27)) - 24))) * _8559);
                }
                else
                {
                    _11887 = _11009;
                    _11884 = _11006;
                }
                float2 _11889;
                float3 _11891;
                float3 _11893;
                if ((_8727 & 4) != 0)
                {
                    float2 _8623 = float2(as_type<half2>(_1948._m0[(5 * _8470) + _8534]));
                    int _8631 = (4 * _8470) + _8534;
                    int _8645 = (6 * _8470) + _8534;
                    _11893 = _11018 + ((float3(float(_1948._m0[_8645] & 511u), float((_1948._m0[_8645] >> uint(9)) & 511u), float((_1948._m0[_8645] >> uint(18)) & 511u)) * exp2(float(int(_1948._m0[_8645] >> uint(27)) - 24))) * (_8559 * _8623.y));
                    _11891 = _11013 + ((float3(float(_1948._m0[_8631] & 511u), float((_1948._m0[_8631] >> uint(9)) & 511u), float((_1948._m0[_8631] >> uint(18)) & 511u)) * exp2(float(int(_1948._m0[_8631] >> uint(27)) - 24))) * (_8559 * _8623.x));
                    _11889 = _11011 + (_8623 * _8559);
                }
                else
                {
                    _11893 = _11018;
                    _11891 = _11013;
                    _11889 = _11011;
                }
                _11892 = _11893;
                _11890 = _11891;
                _11888 = _11889;
                _11885 = _11887;
                _11882 = _11884;
                _11878 = _11881;
                _11873 = _11003 + (_8559 * float(_1948._m0[_8534] & 255u));
                _11868 = _11002 + _8559;
            }
            if (_11002 < 9.9999997473787516355514526367188e-05)
            {
                _11094 = 1.0;
                _11084 = float3(0.0, 1.0, 0.0);
                _11075 = float3(0.0);
                _11066 = 1.0;
                _11058 = float3(0.0);
                _11051 = float3(0.0);
                _11044 = float2(0.0);
                _11043 = false;
                break;
            }
            float3 _11093;
            if (dot(_11004, _11004) > 9.9999999392252902907785028219223e-09)
            {
                _11093 = fast::normalize(_11004);
            }
            else
            {
                _11093 = float3(0.0, 1.0, 0.0);
            }
            float3 _11014;
            if (_11011.x > 9.9999997473787516355514526367188e-06)
            {
                _11014 = _11013 / float3(_11011.x);
            }
            else
            {
                _11014 = float3(0.0);
            }
            float3 _11019;
            if (_11011.y > 9.9999997473787516355514526367188e-06)
            {
                _11019 = _11018 / float3(_11011.y);
            }
            else
            {
                _11019 = float3(0.0);
            }
            _11094 = _11003 / (255.0 * _11002);
            _11084 = _11093;
            _11075 = _11006 / float3(_11002);
            _11066 = _11009 / _11002;
            _11058 = _11014;
            _11051 = _11019;
            _11044 = _11011 / float2(_11002);
            _11043 = true;
            break;
        } while(false);
        float3 _11309;
        if (_11043)
        {
            bool _8855;
            int _8892;
            float3 _11105;
            do
            {
                _8892 = int(_573._m35.w + 0.5);
                _8855 = (_8892 & 1) != 0;
                float3 _11104;
                if (_8855)
                {
                    _11104 = fast::max(float3(_11094), ((((((_3592 * 2.040400028228759765625) - float3(0.3323999941349029541015625)) * _11094) + ((_3592 * (-4.79510021209716796875)) + float3(0.6417000293731689453125))) * _11094) + ((_3592 * 2.755199909210205078125) + float3(0.69029998779296875))) * _11094);
                }
                else
                {
                    _11104 = float3(1.0);
                }
                float3 _8866 = _10961 * _11104;
                if ((_8892 & 2) == 0)
                {
                    _11105 = _8866;
                    break;
                }
                _11105 = mix(_8866, _11075 + (_8866 * _11066), float3(_573._m36.y));
                break;
            } while(false);
            float3 _11130;
            do
            {
                float3 _11129;
                if (_8855)
                {
                    float _8946 = sqrt(fast::clamp(1.0 - _11094, 0.0, 1.0));
                    _11129 = _10970 * smoothstep((_8946 - 0.20000000298023223876953125) - _3583, _8946, dot(_11084, reflect(-_3339, _10898)));
                }
                else
                {
                    _11129 = _10970;
                }
                if ((_8892 & 4) == 0)
                {
                    _11130 = _11129;
                    break;
                }
                float _8968 = fast::max(_573._m36.w, 0.00999999977648258209228515625);
                float _8973 = fast::clamp(_3583 / (0.5 * _8968), 0.0, 1.0);
                _11130 = mix(_11129, mix(_11058, _11051, float3(_8973)), float3(fast::clamp((mix(_11044.x, _11044.y, _8973) * (1.0 - smoothstep(0.60000002384185791015625 * _8968, _8968, _3583))) * _573._m36.z, 0.0, 1.0)));
                break;
            } while(false);
            _11309 = _3824 + (((_3813 * (_11105 - _10961)) + (_3808 * (_11130 - _10970))) * _10984);
        }
        else
        {
            _11309 = _3824;
        }
        float3 _11504;
        if (_573._m13.w > 0.5)
        {
            float2 _9038 = fast::clamp(floor(gl_FragCoord.xy * _573._m12.xy), float2(0.0), _573._m13.xy - float2(1.0));
            uint _9066 = uint((((fast::clamp(floor((log2(fast::max(dot(_573._m11.xyz, in.m_2820) + _573._m11.w, 9.9999999747524270787835121154785e-07)) * _573._m12.z) + _573._m12.w), 0.0, _573._m13.z - 1.0) * _573._m13.y) + _9038.y) * _573._m13.x) + _9038.x);
            uint _9068 = _9066 >> uint(2);
            uint _9070 = _9066 & 3u;
            uint _9074 = _2949._m0[_9068][_9070] & 65535u;
            uint _9076 = _2949._m0[_9068][_9070] >> uint(16);
            float3 _11308;
            _11308 = _11309;
            float3 _3975;
            spvUnsafeArray<float2, 3> _9640;
            spvUnsafeArray<float2, 3> _9641;
            spvUnsafeArray<float2, 3> _10003;
            spvUnsafeArray<float2, 3> _10004;
            for (uint _11159 = _9074; _11159 < (_9074 + _9076); _11308 = _3975, _11159++)
            {
                uint _9082 = _11159 / 3u;
                uint _9095 = (_2971._m0[_9082 >> uint(2)][_9082 & 3u] >> ((_11159 - (_9082 * 3u)) * 10u)) & 1023u;
                float3 _9112 = _2812._m0[_9095].xyz - in.m_2820;
                float _9115 = dot(_9112, _9112);
                float _9119 = _9115 * _2812._m0[_9095].w;
                float _9124 = fast::clamp(1.0 - (_9119 * _9119), 0.0, 1.0);
                float3 _9129 = _9112 * rsqrt(fast::max(_9115, 9.9999999392252902907785028219223e-09));
                float _9147 = fast::clamp((dot(-_9129, _2855._m0[_9095].xyz) * _2847._m0[_9095].w) + _2855._m0[_9095].w, 0.0, 1.0);
                float3 _9160 = _2847._m0[_9095].xyz * ((((_9124 * _9124) * _9147) * _9147) / fast::max(_9115, 9.9999997473787516355514526367188e-05));
                float3 _11306;
                if (_3355)
                {
                    float _11196;
                    do
                    {
                        uint _9198 = uint(_573._m21.z);
                        if (_9095 < _9198)
                        {
                            float _9220 = _573._m26[_9095].z * fast::max((_573._m15[_9095] * float4(in.m_2820, 1.0)).w, 0.0);
                            float4 _9244 = _573._m15[_9095] * float4((in.m_2820 + (_3350 * (_9220 * _573._m25.x))) + (_9129 * (_9220 * _573._m25.y)), 1.0);
                            float _9246 = _9244.w;
                            if (_9246 <= 0.0)
                            {
                                _11196 = 1.0;
                                break;
                            }
                            float3 _9255 = _9244.xyz / float3(_9246);
                            float _9257 = _9255.x;
                            bool _9258 = _9257 < 0.0;
                            bool _9265;
                            if (!_9258)
                            {
                                _9265 = _9257 > 1.0;
                            }
                            else
                            {
                                _9265 = _9258;
                            }
                            bool _9272;
                            if (!_9265)
                            {
                                _9272 = _9255.y < 0.0;
                            }
                            else
                            {
                                _9272 = _9265;
                            }
                            bool _9279;
                            if (!_9272)
                            {
                                _9279 = _9255.y > 1.0;
                            }
                            else
                            {
                                _9279 = _9272;
                            }
                            bool _9286;
                            if (!_9279)
                            {
                                _9286 = _9255.z > 1.0;
                            }
                            else
                            {
                                _9286 = _9279;
                            }
                            if (_9286)
                            {
                                _11196 = 1.0;
                                break;
                            }
                            float _9292 = _9255.z;
                            float2 _9465 = _573._m26[_9095].xy + (_9255.xy * _573._m23.zw);
                            float2 _9478 = _573._m22.xy * 0.5;
                            float4 _9491 = float4(_573._m26[_9095].xy + _9478, (_573._m26[_9095].xy + _573._m23.zw) - _9478);
                            float _11194;
                            do
                            {
                                int _9508 = int(_573._m25.z);
                                if (_9508 > 0)
                                {
                                    float2 _9542 = _573._m22.xy * _573._m25.w;
                                    float _9544 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9552 = 1.0 / float(_9508);
                                    float _11192;
                                    float _11193;
                                    float2 _11195;
                                    _11195 = float2(cos(_9544), sin(_9544));
                                    _11193 = 0.0;
                                    _11192 = 0.0;
                                    for (int _11191 = 0; _11191 < _9508; )
                                    {
                                        float _9563 = (float(_11191) + 0.5) * _9552;
                                        float2 _9567 = _11195 * sqrt(_9563);
                                        float _9570 = 1.0 - (0.5 * _9563);
                                        _11195 = float2((_11195.x * (-0.7373688220977783203125)) - (_11195.y * 0.675490319728851318359375), (_11195.x * 0.675490319728851318359375) + (_11195.y * (-0.7373688220977783203125)));
                                        _11193 += _9570;
                                        _11192 += (_9570 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_9465 + (_9567 * _9542), _9491.xy, _9491.zw), _9292).xy, _9292));
                                        _11191++;
                                        continue;
                                    }
                                    _11194 = _11192 / _11193;
                                    break;
                                }
                                float _11190;
                                do
                                {
                                    int _9656 = int(_573._m22.z);
                                    if (_9656 <= 0)
                                    {
                                        float2 _9666 = fast::clamp(_9465, _9491.xy, _9491.zw);
                                        _11190 = spvDepthCast(_591).sample_compare(_591Smplr, float3(_9666, _9292).xy, _9292);
                                        break;
                                    }
                                    float2 _9679 = (_9465 / _573._m22.xy) + float2(0.5);
                                    float2 _9680 = floor(_9679);
                                    float2 _9685 = _9679 - _9680;
                                    float2 _9688 = _9680 - float2(0.5);
                                    bool _9692 = _9656 == 1;
                                    if (_9692)
                                    {
                                        float2 _9695 = _9685 * 2.0;
                                        _9640[0] = float2(3.0) - _9695;
                                        _9640[1] = float2(1.0) + _9695;
                                        _9641[0] = ((float2(2.0) - _9685) / _9640[0]) - float2(1.0);
                                        _9641[1] = (_9685 / _9640[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9722 = _9685 * 3.0;
                                        _9640[0] = float2(4.0) - _9722;
                                        _9640[1] = float2(7.0);
                                        _9640[2] = float2(1.0) + _9722;
                                        _9641[0] = ((float2(3.0) - (_9685 * 2.0)) / _9640[0]) - float2(2.0);
                                        _9641[1] = (float2(3.0) + _9685) / _9640[1];
                                        _9641[2] = (_9685 / _9640[2]) + float2(2.0);
                                    }
                                    int _11989 = _9692 ? 2 : 3;
                                    int _11180;
                                    float _11183;
                                    _11183 = 0.0;
                                    _11180 = 0;
                                    float _11189;
                                    for (; _11180 < _11989; _11183 = _11189, _11180++)
                                    {
                                        _11189 = _11183;
                                        for (int _11186 = 0; _11186 < _11989; )
                                        {
                                            _11189 += ((_9640[_11186].x * _9640[_11180].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_9688 + float2(_9641[_11186].x, _9641[_11180].y)), _9491.xy, _9491.zw), _9292).xy, _9292));
                                            _11186++;
                                            continue;
                                        }
                                    }
                                    _11190 = _11183 * (_9692 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11194 = _11190;
                                break;
                            } while(false);
                            _11196 = _11194;
                            break;
                        }
                        uint _9304 = _9095 - _9198;
                        if (_9304 >= uint(_573._m21.w))
                        {
                            _11196 = 1.0;
                            break;
                        }
                        float _9325 = _573._m27[_9304].w * length(in.m_2820 - _573._m27[_9304].xyz);
                        float3 _9343 = ((in.m_2820 + (_3350 * (_9325 * _573._m25.x))) + (_9129 * (_9325 * _573._m25.y))) - _573._m27[_9304].xyz;
                        float3 _9345 = abs(_9343);
                        float _9347 = _9345.x;
                        float _9349 = _9345.y;
                        bool _9350 = _9347 >= _9349;
                        bool _9358;
                        if (_9350)
                        {
                            _9358 = _9347 >= _9345.z;
                        }
                        else
                        {
                            _9358 = _9350;
                        }
                        float _11160;
                        int _11162;
                        if (_9358)
                        {
                            _11162 = (_9343.x > 0.0) ? 0 : 1;
                            _11160 = _9347;
                        }
                        else
                        {
                            float _9370 = _9345.z;
                            bool _9371 = _9349 >= _9370;
                            int _11163;
                            if (_9371)
                            {
                                _11163 = (_9343.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11163 = (_9343.z > 0.0) ? 4 : 5;
                            }
                            _11162 = _11163;
                            _11160 = _9371 ? _9349 : _9370;
                        }
                        if (_11160 <= 0.0)
                        {
                            _11196 = 1.0;
                            break;
                        }
                        float2 _9408 = float2(dot(_9343, _1483[_11162]), dot(_9343, _1492[_11162])) / float2(_11160 * _573._m24.z);
                        float _9415 = _573._m28[_9304].z + (_573._m28[_9304].w / _11160);
                        if (_9415 > 1.0)
                        {
                            _11196 = 1.0;
                            break;
                        }
                        float2 _9433 = _573._m28[_9304].xy + (float2(float(spvSMod(_11162, 3)), float(_11162 / 3)) * _573._m24.xy);
                        float2 _9828 = _9433 + (float2(0.5 + (0.5 * _9408.x), 0.5 - (0.5 * _9408.y)) * _573._m24.xy);
                        float2 _9841 = _573._m22.xy * 0.5;
                        float4 _9854 = float4(_9433 + _9841, (_9433 + _573._m24.xy) - _9841);
                        float _11178;
                        do
                        {
                            int _9871 = int(_573._m25.z);
                            if (_9871 > 0)
                            {
                                float2 _9905 = _573._m22.xy * _573._m25.w;
                                float _9907 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _573._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _9915 = 1.0 / float(_9871);
                                float _11176;
                                float _11177;
                                float2 _11179;
                                _11179 = float2(cos(_9907), sin(_9907));
                                _11177 = 0.0;
                                _11176 = 0.0;
                                for (int _11175 = 0; _11175 < _9871; )
                                {
                                    float _9926 = (float(_11175) + 0.5) * _9915;
                                    float2 _9930 = _11179 * sqrt(_9926);
                                    float _9933 = 1.0 - (0.5 * _9926);
                                    _11179 = float2((_11179.x * (-0.7373688220977783203125)) - (_11179.y * 0.675490319728851318359375), (_11179.x * 0.675490319728851318359375) + (_11179.y * (-0.7373688220977783203125)));
                                    _11177 += _9933;
                                    _11176 += (_9933 * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_9828 + (_9930 * _9905), _9854.xy, _9854.zw), _9415).xy, _9415));
                                    _11175++;
                                    continue;
                                }
                                _11178 = _11176 / _11177;
                                break;
                            }
                            float _11174;
                            do
                            {
                                int _10019 = int(_573._m22.z);
                                if (_10019 <= 0)
                                {
                                    _11174 = spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_9828, _9854.xy, _9854.zw), _9415).xy, _9415);
                                    break;
                                }
                                float2 _10042 = (_9828 / _573._m22.xy) + float2(0.5);
                                float2 _10043 = floor(_10042);
                                float2 _10048 = _10042 - _10043;
                                float2 _10051 = _10043 - float2(0.5);
                                bool _10055 = _10019 == 1;
                                if (_10055)
                                {
                                    float2 _10058 = _10048 * 2.0;
                                    _10003[0] = float2(3.0) - _10058;
                                    _10003[1] = float2(1.0) + _10058;
                                    _10004[0] = ((float2(2.0) - _10048) / _10003[0]) - float2(1.0);
                                    _10004[1] = (_10048 / _10003[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10085 = _10048 * 3.0;
                                    _10003[0] = float2(4.0) - _10085;
                                    _10003[1] = float2(7.0);
                                    _10003[2] = float2(1.0) + _10085;
                                    _10004[0] = ((float2(3.0) - (_10048 * 2.0)) / _10003[0]) - float2(2.0);
                                    _10004[1] = (float2(3.0) + _10048) / _10003[1];
                                    _10004[2] = (_10048 / _10003[2]) + float2(2.0);
                                }
                                int _11992 = _10055 ? 2 : 3;
                                int _11164;
                                float _11167;
                                _11167 = 0.0;
                                _11164 = 0;
                                float _11173;
                                for (; _11164 < _11992; _11167 = _11173, _11164++)
                                {
                                    _11173 = _11167;
                                    for (int _11170 = 0; _11170 < _11992; )
                                    {
                                        _11173 += ((_10003[_11170].x * _10003[_11164].y) * spvDepthCast(_591).sample_compare(_591Smplr, float3(fast::clamp(_573._m22.xy * (_10051 + float2(_10004[_11170].x, _10004[_11164].y)), _9854.xy, _9854.zw), _9415).xy, _9415));
                                        _11170++;
                                        continue;
                                    }
                                }
                                _11174 = _11167 * (_10055 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11178 = _11174;
                            break;
                        } while(false);
                        _11196 = _11178;
                        break;
                    } while(false);
                    _11306 = _9160 * _11196;
                }
                else
                {
                    _11306 = _9160;
                }
                float3 _3927 = fast::normalize(_9129 + _3339);
                float _3932 = fast::clamp(dot(_10784, _9129), 0.0, 1.0);
                float _3937 = fast::clamp(dot(_10784, _3927), 0.0, 1.0);
                float3 _10190 = _3598 + (_7602 * powr(1.0 - fast::clamp(dot(_3339, _3927), 0.0, 1.0), 5.0));
                float _10204 = ((_3937 * _3937) * _7617) + 1.0;
                _3975 = _11308 + (((((float3(1.0) - _10190) * _3592) + ((_10190 * ((_7612 / ((3.1415927410125732421875 * _10204) * _10204)) * (0.5 / fast::max((_3932 * _7643) + (_10903 * sqrt(((_3932 * _3932) * _7639) + _7612)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3932) * _11306);
            }
            _11504 = _11308;
        }
        else
        {
            _11504 = _11309;
        }
        _11500 = _11504;
    }
    float _4001 = -length(_3338);
    float _11568;
    if (_573._m9.w != 0.0)
    {
        float _4025 = _573._m9.w * (in.m_2820 - _573._m6.xyz).y;
        float _11565;
        if (abs(_4025) < 9.9999997473787516355514526367188e-05)
        {
            _11565 = 1.0 - (0.5 * _4025);
        }
        else
        {
            _11565 = (1.0 - exp(fast::min(-_4025, 60.0))) / _4025;
        }
        _11568 = 1.0 - exp((_4001 * (_573._m7.w * exp(fast::min((-_573._m9.w) * (_573._m6.y - _573._m6.w), 30.0)))) * _11565);
    }
    else
    {
        _11568 = 1.0 - exp(_4001 * _573._m7.w);
    }
    float3 _4076 = mix(mix(_11500, _10886, float3(_3299._m1.y)), _573._m7.xyz, float3(_11568));
    float3 _11569;
    if (_573._m33.w > 0.5)
    {
        _11569 = _4076 / (float3(1.0) + _4076);
    }
    else
    {
        _11569 = _4076;
    }
    out.m_4088 = float4(_11569, in.m_3201.w);
    float2 _11690;
    do
    {
        if (in.m_4098.w <= 0.0)
        {
            _11690 = float2(0.0);
            break;
        }
        _11690 = ((in.m_4098.xy / float2(in.m_4098.w)) - (in.m_4097.xy / float2(in.m_4097.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4096 = _11690;
    return out;
}

