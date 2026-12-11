// Generated from decal.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8387407cbf157675
// glsl-fnv1a64: 0c25c26eb52d7739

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

struct _163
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
};

struct _1710
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
};

struct _2186
{
    uint4 _m0[1024];
};

struct _2220
{
    uint4 _m0[1024];
};

struct _2240
{
    float4 _m0[1024];
};

struct _2275
{
    float4 _m0[1024];
};

struct _2283
{
    float4 _m0[1024];
};

constant spvUnsafeArray<float3, 6> _1090 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1099 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1511 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_2404 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _1710& _1712 [[buffer(2)]], constant _2240& _2242 [[buffer(3)]], constant _2275& _2277 [[buffer(4)]], constant _2283& _2285 [[buffer(5)]], constant _2186& _2188 [[buffer(6)]], constant _2220& _2222 [[buffer(7)]], constant _163& _165 [[buffer(15)]], texture2d<float> _186 [[texture(0)]], texture2d<float> _1911 [[texture(1)]], texture2d<float> _1679 [[texture(2)]], texture2d<float> _1449 [[texture(6)]], texture2d<float> _1555 [[texture(7)]], sampler _186Smplr [[sampler(0)]], sampler _1451 [[sampler(1)]], sampler _1557 [[sampler(7)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    int2 _1745 = int2(_1679.get_width(), _1679.get_height());
    int2 _1749 = int2(gl_FragCoord.xy);
    int2 _2458 = _1745 - int2(1);
    int2 _2459 = clamp(_1749, int2(0), _2458);
    float _2473 = float(_1745.x);
    float _2483 = float(_1745.y);
    float4 _2495 = _1712._m2 * float4((((float(_2459.x) + 0.5) / _2473) * 2.0) - 1.0, 1.0 - (((float(_2459.y) + 0.5) / _2483) * 2.0), _1679.read(uint2(_2459), 0).x, 1.0);
    float3 _2501 = _2495.xyz / float3(_2495.w);
    float4 _2510 = float4(_2501, 1.0);
    float4 _2511 = _1712._m1 * _2510;
    if (any(abs(_2511.xyz) > float3(0.5)))
    {
        discard_fragment();
    }
    int2 _2522 = clamp(_1749 + int2(1, 0), int2(0), _2458);
    float4 _2558 = _1712._m2 * float4((((float(_2522.x) + 0.5) / _2473) * 2.0) - 1.0, 1.0 - (((float(_2522.y) + 0.5) / _2483) * 2.0), _1679.read(uint2(_2522), 0).x, 1.0);
    int2 _2574 = clamp(_1749 - int2(1, 0), int2(0), _2458);
    float4 _2610 = _1712._m2 * float4((((float(_2574.x) + 0.5) / _2473) * 2.0) - 1.0, 1.0 - (((float(_2574.y) + 0.5) / _2483) * 2.0), _1679.read(uint2(_2574), 0).x, 1.0);
    int2 _2626 = clamp(_1749 + int2(0, 1), int2(0), _2458);
    float4 _2662 = _1712._m2 * float4((((float(_2626.x) + 0.5) / _2473) * 2.0) - 1.0, 1.0 - (((float(_2626.y) + 0.5) / _2483) * 2.0), _1679.read(uint2(_2626), 0).x, 1.0);
    int2 _2678 = clamp(_1749 - int2(0, 1), int2(0), _2458);
    float4 _2714 = _1712._m2 * float4((((float(_2678.x) + 0.5) / _2473) * 2.0) - 1.0, 1.0 - (((float(_2678.y) + 0.5) / _2483) * 2.0), _1679.read(uint2(_2678), 0).x, 1.0);
    float3 _1802 = (_2558.xyz / float3(_2558.w)) - _2501;
    float3 _1806 = _2501 - (_2610.xyz / float3(_2610.w));
    float3 _1810 = (_2662.xyz / float3(_2662.w)) - _2501;
    float3 _1814 = _2501 - (_2714.xyz / float3(_2714.w));
    float3 _1826 = select(_1806, _1802, bool3(dot(_1802, _1802) < dot(_1806, _1806)));
    float3 _1838 = select(_1814, _1810, bool3(dot(_1810, _1810) < dot(_1814, _1814)));
    float3 _1844 = _165._m6.xyz - _2501;
    float3 _1848 = cross(_1826, _1838);
    float3 _5775;
    if (dot(_1848, _1848) > 9.9999996826552253889678874634872e-21)
    {
        _5775 = fast::normalize(_1848);
    }
    else
    {
        _5775 = fast::normalize(_1844);
    }
    float3 _5780;
    if (dot(_5775, _1844) < 0.0)
    {
        _5780 = -_5775;
    }
    else
    {
        _5780 = _5775;
    }
    float3 _1872 = fast::normalize(_1844);
    float2 _1889 = _2511.xy;
    float4 _5778;
    if (_1712._m4.w > 0.5)
    {
        _5778 = _1911.sample(_1451, float2(_2511.x + 0.5, 0.5 - _2511.y), gradient2d(((_1712._m1 * float4(_2501 + _1826, 1.0)).xy - _1889) * float2(1.0, -1.0), ((_1712._m1 * float4(_2501 + _1838, 1.0)).xy - _1889) * float2(1.0, -1.0)));
    }
    else
    {
        _5778 = float4(1.0);
    }
    float3 _1928 = _1712._m3.xyz * _5778.xyz;
    float _1934 = _1712._m3.w * _5778.w;
    float _5781;
    if (_1712._m4.z > 0.0)
    {
        _5781 = _1934 * fast::clamp(dot(_5780, -_1712._m5.xyz) / _1712._m4.z, 0.0, 1.0);
    }
    else
    {
        _5781 = _1934;
    }
    if (_5781 <= 0.0)
    {
        discard_fragment();
    }
    float _1963 = _1712._m4.y * _1712._m4.y;
    float3 _1971 = fast::normalize(_165._m4.xyz);
    float3 _1976 = fast::normalize(_1971 + _1872);
    float _5895;
    if (_165._m5.w > 0.5)
    {
        float _5838;
        do
        {
            int _2771 = int(_165._m21.x);
            float _2779 = dot(_165._m20.xyz, _2501) + _165._m20.w;
            int _5785;
            _5785 = 0;
            for (;;)
            {
                bool _2785 = _5785 < (_2771 - 1);
                bool _2793;
                if (_2785)
                {
                    _2793 = _2779 > _165._m16[_5785];
                }
                else
                {
                    _2793 = _2785;
                }
                if (_2793)
                {
                    _5785++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_2779 > _165._m16[_5785])
            {
                _5838 = 1.0;
                break;
            }
            float _2914;
            bool _2915;
            float _2811 = dot(_5780, _1971);
            float _2817 = sqrt(fast::max(1.0 - (_2811 * _2811), 0.0));
            float _5787;
            do
            {
                _2914 = _165._m25.z;
                _2915 = _2914 <= 0.0;
                if (_2915)
                {
                    _5787 = _165._m22.z;
                    break;
                }
                _5787 = fast::max(_165._m25.w * (length(float3(_165._m14[_5785][0].x, _165._m14[_5785][1].x, _165._m14[_5785][2].x)) / length(float3(_165._m14[0][0].x, _165._m14[0][1].x, _165._m14[0][2].x))), fast::min(_165._m25.w, 1.0));
                break;
            } while(false);
            float _5805;
            do
            {
                float4 _2972 = _165._m14[_5785] * float4(_2501 + (_5780 * (_165._m18[_5785] * (1.0 + (_5787 * _2817)))), 1.0);
                float _2975 = _2972.x;
                bool _2976 = _2975 < 0.0;
                bool _2983;
                if (!_2976)
                {
                    _2983 = _2975 > 1.0;
                }
                else
                {
                    _2983 = _2976;
                }
                bool _2990;
                if (!_2983)
                {
                    _2990 = _2972.y < 0.0;
                }
                else
                {
                    _2990 = _2983;
                }
                bool _2997;
                if (!_2990)
                {
                    _2997 = _2972.y > 1.0;
                }
                else
                {
                    _2997 = _2990;
                }
                if (_2997)
                {
                    _5805 = 1.0;
                    break;
                }
                float2 _3010 = float2(float(_5785 & 1), float(_5785 >> 1)) * _165._m23.xy;
                float _3017 = fast::min(_2972.z, 1.0) - _165._m19[_5785];
                float2 _3040 = _3010 + (_2972.xy * _165._m23.xy);
                float2 _3053 = _165._m22.xy * 0.5;
                float4 _3066 = float4(_3010 + _3053, (_3010 + _165._m23.xy) - _3053);
                float _5803;
                do
                {
                    int _3083 = int(_2914);
                    if (_3083 > 0)
                    {
                        float2 _3117 = _165._m22.xy * _5787;
                        float _3119 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _165._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _3127 = 1.0 / float(_3083);
                        float _5801;
                        float _5802;
                        float2 _5804;
                        _5804 = float2(cos(_3119), sin(_3119));
                        _5802 = 0.0;
                        _5801 = 0.0;
                        for (int _5800 = 0; _5800 < _3083; )
                        {
                            float _3138 = (float(_5800) + 0.5) * _3127;
                            float2 _3142 = _5804 * sqrt(_3138);
                            float _3145 = 1.0 - (0.5 * _3138);
                            _5804 = float2((_5804.x * (-0.7373688220977783203125)) - (_5804.y * 0.675490319728851318359375), (_5804.x * 0.675490319728851318359375) + (_5804.y * (-0.7373688220977783203125)));
                            _5802 += _3145;
                            _5801 += (_3145 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3040 + (_3142 * _3117), _3066.xy, _3066.zw), _3017).xy, _3017));
                            _5800++;
                            continue;
                        }
                        _5803 = _5801 / _5802;
                        break;
                    }
                    float _5799;
                    do
                    {
                        int _3231 = int(_165._m22.z);
                        if (_3231 <= 0)
                        {
                            _5799 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3040, _3066.xy, _3066.zw), _3017).xy, _3017);
                            break;
                        }
                        float2 _3254 = (_3040 / _165._m22.xy) + float2(0.5);
                        float2 _3255 = floor(_3254);
                        float2 _3260 = _3254 - _3255;
                        float2 _3263 = _3255 - float2(0.5);
                        bool _3267 = _3231 == 1;
                        spvUnsafeArray<float2, 3> _3215;
                        spvUnsafeArray<float2, 3> _3216;
                        if (_3267)
                        {
                            float2 _3270 = _3260 * 2.0;
                            _3215[0] = float2(3.0) - _3270;
                            _3215[1] = float2(1.0) + _3270;
                            _3216[0] = ((float2(2.0) - _3260) / _3215[0]) - float2(1.0);
                            _3216[1] = (_3260 / _3215[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _3297 = _3260 * 3.0;
                            _3215[0] = float2(4.0) - _3297;
                            _3215[1] = float2(7.0);
                            _3215[2] = float2(1.0) + _3297;
                            _3216[0] = ((float2(3.0) - (_3260 * 2.0)) / _3215[0]) - float2(2.0);
                            _3216[1] = (float2(3.0) + _3260) / _3215[1];
                            _3216[2] = (_3260 / _3215[2]) + float2(2.0);
                        }
                        int _6175 = _3267 ? 2 : 3;
                        int _5789;
                        float _5792;
                        _5792 = 0.0;
                        _5789 = 0;
                        float _5798;
                        for (; _5789 < _6175; _5792 = _5798, _5789++)
                        {
                            _5798 = _5792;
                            for (int _5795 = 0; _5795 < _6175; )
                            {
                                _5798 += ((_3215[_5795].x * _3215[_5789].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_3263 + float2(_3216[_5795].x, _3216[_5789].y)), _3066.xy, _3066.zw), _3017).xy, _3017));
                                _5795++;
                                continue;
                            }
                        }
                        _5799 = _5792 * (_3267 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _5803 = _5799;
                    break;
                } while(false);
                _5805 = _5803;
                break;
            } while(false);
            float _5836;
            if (_2779 > _165._m17[_5785])
            {
                float _2853 = (_2779 - _165._m17[_5785]) / (_165._m16[_5785] - _165._m17[_5785]);
                int _2855 = _5785 + 1;
                float _5837;
                if (_2855 < _2771)
                {
                    float _5816;
                    do
                    {
                        if (_2915)
                        {
                            _5816 = _165._m22.z;
                            break;
                        }
                        _5816 = fast::max(_165._m25.w * (length(float3(_165._m14[_2855][0].x, _165._m14[_2855][1].x, _165._m14[_2855][2].x)) / length(float3(_165._m14[0][0].x, _165._m14[0][1].x, _165._m14[0][2].x))), fast::min(_165._m25.w, 1.0));
                        break;
                    } while(false);
                    float _5835;
                    do
                    {
                        float4 _3458 = _165._m14[_2855] * float4(_2501 + (_5780 * (_165._m18[_2855] * (1.0 + (_5816 * _2817)))), 1.0);
                        float _3461 = _3458.x;
                        bool _3462 = _3461 < 0.0;
                        bool _3469;
                        if (!_3462)
                        {
                            _3469 = _3461 > 1.0;
                        }
                        else
                        {
                            _3469 = _3462;
                        }
                        bool _3476;
                        if (!_3469)
                        {
                            _3476 = _3458.y < 0.0;
                        }
                        else
                        {
                            _3476 = _3469;
                        }
                        bool _3483;
                        if (!_3476)
                        {
                            _3483 = _3458.y > 1.0;
                        }
                        else
                        {
                            _3483 = _3476;
                        }
                        if (_3483)
                        {
                            _5835 = 1.0;
                            break;
                        }
                        float2 _3496 = float2(float(_2855 & 1), float(_2855 >> 1)) * _165._m23.xy;
                        float _3503 = fast::min(_3458.z, 1.0) - _165._m19[_2855];
                        float2 _3526 = _3496 + (_3458.xy * _165._m23.xy);
                        float2 _3539 = _165._m22.xy * 0.5;
                        float4 _3552 = float4(_3496 + _3539, (_3496 + _165._m23.xy) - _3539);
                        float _5833;
                        do
                        {
                            int _3569 = int(_2914);
                            if (_3569 > 0)
                            {
                                float2 _3603 = _165._m22.xy * _5816;
                                float _3605 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _165._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _3613 = 1.0 / float(_3569);
                                float _5831;
                                float _5832;
                                float2 _5834;
                                _5834 = float2(cos(_3605), sin(_3605));
                                _5832 = 0.0;
                                _5831 = 0.0;
                                for (int _5830 = 0; _5830 < _3569; )
                                {
                                    float _3624 = (float(_5830) + 0.5) * _3613;
                                    float2 _3628 = _5834 * sqrt(_3624);
                                    float _3631 = 1.0 - (0.5 * _3624);
                                    _5834 = float2((_5834.x * (-0.7373688220977783203125)) - (_5834.y * 0.675490319728851318359375), (_5834.x * 0.675490319728851318359375) + (_5834.y * (-0.7373688220977783203125)));
                                    _5832 += _3631;
                                    _5831 += (_3631 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3526 + (_3628 * _3603), _3552.xy, _3552.zw), _3503).xy, _3503));
                                    _5830++;
                                    continue;
                                }
                                _5833 = _5831 / _5832;
                                break;
                            }
                            float _5829;
                            do
                            {
                                int _3717 = int(_165._m22.z);
                                if (_3717 <= 0)
                                {
                                    _5829 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3526, _3552.xy, _3552.zw), _3503).xy, _3503);
                                    break;
                                }
                                float2 _3740 = (_3526 / _165._m22.xy) + float2(0.5);
                                float2 _3741 = floor(_3740);
                                float2 _3746 = _3740 - _3741;
                                float2 _3749 = _3741 - float2(0.5);
                                bool _3753 = _3717 == 1;
                                spvUnsafeArray<float2, 3> _3701;
                                spvUnsafeArray<float2, 3> _3702;
                                if (_3753)
                                {
                                    float2 _3756 = _3746 * 2.0;
                                    _3701[0] = float2(3.0) - _3756;
                                    _3701[1] = float2(1.0) + _3756;
                                    _3702[0] = ((float2(2.0) - _3746) / _3701[0]) - float2(1.0);
                                    _3702[1] = (_3746 / _3701[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _3783 = _3746 * 3.0;
                                    _3701[0] = float2(4.0) - _3783;
                                    _3701[1] = float2(7.0);
                                    _3701[2] = float2(1.0) + _3783;
                                    _3702[0] = ((float2(3.0) - (_3746 * 2.0)) / _3701[0]) - float2(2.0);
                                    _3702[1] = (float2(3.0) + _3746) / _3701[1];
                                    _3702[2] = (_3746 / _3701[2]) + float2(2.0);
                                }
                                int _6177 = _3753 ? 2 : 3;
                                int _5819;
                                float _5822;
                                _5822 = 0.0;
                                _5819 = 0;
                                float _5828;
                                for (; _5819 < _6177; _5822 = _5828, _5819++)
                                {
                                    _5828 = _5822;
                                    for (int _5825 = 0; _5825 < _6177; )
                                    {
                                        _5828 += ((_3701[_5825].x * _3701[_5819].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_3749 + float2(_3702[_5825].x, _3702[_5819].y)), _3552.xy, _3552.zw), _3503).xy, _3503));
                                        _5825++;
                                        continue;
                                    }
                                }
                                _5829 = _5822 * (_3753 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _5833 = _5829;
                            break;
                        } while(false);
                        _5835 = _5833;
                        break;
                    } while(false);
                    _5837 = mix(_5805, _5835, _2853);
                }
                else
                {
                    _5837 = mix(_5805, 1.0, _2853);
                }
                _5836 = _5837;
            }
            else
            {
                _5836 = _5805;
            }
            _5838 = _5836;
            break;
        } while(false);
        _5895 = _5838;
    }
    else
    {
        _5895 = 1.0;
    }
    float _2003 = fast::max(dot(_5780, _1872), 9.9999997473787516355514526367188e-05);
    float _2008 = fast::clamp(dot(_5780, _1971), 0.0, 1.0);
    float _2013 = fast::clamp(dot(_5780, _1976), 0.0, 1.0);
    float3 _3887 = float3(0.959999978542327880859375) * powr(1.0 - fast::clamp(dot(_1872, _1976), 0.0, 1.0), 5.0);
    float _3895 = _1963 * _1963;
    float _3900 = _3895 - 1.0;
    float _3902 = ((_2013 * _2013) * _3900) + 1.0;
    float _3922 = 1.0 - _3895;
    float _3926 = sqrt(((_2003 * _2003) * _3922) + _3895);
    float2 _5914;
    float3 _5922;
    float3 _5929;
    if (_165._m29.x > 0.5)
    {
        float4 _3959 = _1555.sample(_1557, (((float2(_2003, _1712._m4.y) * 31.0) + float2(0.5)) * float2(0.03125)));
        float _4018 = (_165._m29.z * _5780.x) - (_165._m29.w * _5780.z);
        float _4031 = (_165._m29.w * _5780.x) + (_165._m29.z * _5780.z);
        float _4049 = 1.09254801273345947265625 * _4018;
        spvUnsafeArray<float, 9> _5612 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _5780.y, 0.48860299587249755859375 * _4031, 0.48860299587249755859375 * _4018, _4049 * _5780.y, (1.09254801273345947265625 * _5780.y) * _4031, 0.3153919875621795654296875 * (((3.0 * _4031) * _4031) - 1.0), _4049 * _4031, 0.546274006366729736328125 * ((_4018 * _4018) - (_5780.y * _5780.y)) });
        spvUnsafeArray<float, 9> _3963 = _5612;
        float3 _5897;
        _5897 = float3(0.0);
        for (int _5896 = 0; _5896 < 9; )
        {
            _5897 += (_1449.read(uint2((int2(496, 256) + int2(_5896, 0))), 0).xyz * _3963[_5896]);
            _5896++;
            continue;
        }
        float3 _2074 = reflect(-_1872, _5780);
        float _4144 = _2074.x;
        float _4149 = _2074.z;
        float2 _4181 = float2((precise::atan2((_165._m29.z * _4144) - (_165._m29.w * _4149), -((_165._m29.w * _4144) + (_165._m29.z * _4149))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_2074.y, -1.0, 1.0)) * 0.3183098733425140380859375);
        float _4113 = _1712._m4.y * 5.0;
        int _4116 = min(int(_4113), 4);
        float2 _4202 = (_4181 * float2(_1511[_4116].zw)) - float2(0.5);
        float2 _4204 = floor(_4202);
        float2 _4207 = _4202 - _4204;
        int _4210 = int(_4204.x);
        int _4213 = int(_4204.y);
        int _5900;
        if (_4210 < 0)
        {
            _5900 = _4210 + _1511[_4116].z;
        }
        else
        {
            _5900 = _4210;
        }
        int _5901;
        if (_5900 >= _1511[_4116].z)
        {
            _5901 = _5900 - _1511[_4116].z;
        }
        else
        {
            _5901 = _5900;
        }
        int _4233 = _5901 + 1;
        int _6178 = (_4233 == _1511[_4116].z) ? 0 : _4233;
        int _4248 = min((_4213 + 1), (_1511[_4116].w - 1));
        int _4250 = max(_4213, 0);
        float3 _4303 = float3(_4207.x);
        int _4123 = _4116 + 1;
        float2 _4335 = (_4181 * float2(_1511[_4123].zw)) - float2(0.5);
        float2 _4337 = floor(_4335);
        float2 _4340 = _4335 - _4337;
        int _4343 = int(_4337.x);
        int _4346 = int(_4337.y);
        int _5907;
        if (_4343 < 0)
        {
            _5907 = _4343 + _1511[_4123].z;
        }
        else
        {
            _5907 = _4343;
        }
        int _5908;
        if (_5907 >= _1511[_4123].z)
        {
            _5908 = _5907 - _1511[_4123].z;
        }
        else
        {
            _5908 = _5907;
        }
        int _4366 = _5908 + 1;
        int _6179 = (_4366 == _1511[_4123].z) ? 0 : _4366;
        int _4381 = min((_4346 + 1), (_1511[_4123].w - 1));
        int _4383 = max(_4346, 0);
        float3 _4436 = float3(_4340.x);
        float3 _4138 = mix(mix(mix(_1449.read(uint2((_1511[_4116].xy + int2(_5901, _4250))), 0).xyz, _1449.read(uint2((_1511[_4116].xy + int2(_6178, _4250))), 0).xyz, _4303), mix(_1449.read(uint2((_1511[_4116].xy + int2(_5901, _4248))), 0).xyz, _1449.read(uint2((_1511[_4116].xy + int2(_6178, _4248))), 0).xyz, _4303), float3(_4207.y)), mix(mix(_1449.read(uint2((_1511[_4123].xy + int2(_5908, _4383))), 0).xyz, _1449.read(uint2((_1511[_4123].xy + int2(_6179, _4383))), 0).xyz, _4436), mix(_1449.read(uint2((_1511[_4123].xy + int2(_5908, _4381))), 0).xyz, _1449.read(uint2((_1511[_4123].xy + int2(_6179, _4381))), 0).xyz, _4436), float3(_4340.y)), float3(_4113 - float(_4116))) * _165._m29.y;
        _5929 = _4138;
        _5922 = fast::max(_5897, float3(0.0)) * _165._m29.y;
        _5914 = _3959.xy;
    }
    else
    {
        float4 _4454 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _1712._m4.y) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
        float _4456 = _4454.x;
        float3 _4491 = mix(_165._m9.xyz, _165._m8.xyz, float3((_5780.y * 0.5) + 0.5)) * _165._m8.w;
        _5929 = mix(mix(_165._m9.xyz, _165._m8.xyz, float3((reflect(-_1872, _5780).y * 0.5) + 0.5)) * _165._m8.w, _4491, float3(_1712._m4.y));
        _5922 = _4491;
        _5914 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_4456 * _4456, exp2((-9.27999973297119140625) * _2003)) * _4456) + _4454.y)) + _4454.zw;
    }
    float3 _2106 = (float3(0.039999999105930328369140625) * _5914.x) + float3(_5914.y);
    float3 _2118 = ((((((float3(0.959999978542327880859375) - _3887) * _1928) + (((float3(0.039999999105930328369140625) + _3887) * ((_3895 / ((3.1415927410125732421875 * _3902) * _3902)) * (0.5 / fast::max((_2008 * _3926) + (_2003 * sqrt(((_2008 * _2008) * _3922) + _3895)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _2008) * (_165._m5.xyz * _165._m4.w)) * _5895) + ((((float3(1.0) - _2106) * _1928) * _5922) + (_2106 * _5929));
    float3 _5939;
    if (_165._m13.w > 0.5)
    {
        float2 _2150 = fast::clamp(floor(gl_FragCoord.xy * _165._m12.xy), float2(0.0), _165._m13.xy - float2(1.0));
        uint _2181 = uint((((fast::clamp(floor((log2(fast::max(dot(_165._m11.xyz, _2501) + _165._m11.w, 9.9999999747524270787835121154785e-07)) * _165._m12.z) + _165._m12.w), 0.0, _165._m13.z - 1.0) * _165._m13.y) + _2150.y) * _165._m13.x) + _2150.x);
        uint _2190 = _2181 >> uint(2);
        uint _2192 = _2181 & 3u;
        uint _2199 = _2188._m0[_2190][_2192] & 65535u;
        uint _2202 = _2188._m0[_2190][_2192] >> uint(16);
        float3 _5940;
        _5940 = _2118;
        float3 _2379;
        spvUnsafeArray<float2, 3> _4988;
        spvUnsafeArray<float2, 3> _4989;
        spvUnsafeArray<float2, 3> _5351;
        spvUnsafeArray<float2, 3> _5352;
        for (uint _5938 = _2199; _5938 < (_2199 + _2202); _5940 = _2379, _5938++)
        {
            uint _2217 = _5938 / 3u;
            uint _2237 = (_2222._m0[_2217 >> uint(2)][_2217 & 3u] >> ((_5938 - (_2217 * 3u)) * 10u)) & 1023u;
            float3 _2250 = _2242._m0[_2237].xyz - _2501;
            float _2254 = dot(_2250, _2250);
            float _2259 = _2254 * _2242._m0[_2237].w;
            float _2265 = fast::clamp(1.0 - (_2259 * _2259), 0.0, 1.0);
            float3 _2272 = _2250 * rsqrt(fast::max(_2254, 9.9999999392252902907785028219223e-09));
            float _2301 = fast::clamp((dot(-_2272, _2285._m0[_2237].xyz) * _2277._m0[_2237].w) + _2285._m0[_2237].w, 0.0, 1.0);
            float _6023;
            do
            {
                uint _4546 = uint(_165._m21.z);
                if (_2237 < _4546)
                {
                    float _4568 = _165._m26[_2237].z * fast::max((_165._m15[_2237] * _2510).w, 0.0);
                    float4 _4592 = _165._m15[_2237] * float4((_2501 + (_5780 * (_4568 * _165._m25.x))) + (_2272 * (_4568 * _165._m25.y)), 1.0);
                    float _4594 = _4592.w;
                    if (_4594 <= 0.0)
                    {
                        _6023 = 1.0;
                        break;
                    }
                    float3 _4603 = _4592.xyz / float3(_4594);
                    float _4605 = _4603.x;
                    bool _4606 = _4605 < 0.0;
                    bool _4613;
                    if (!_4606)
                    {
                        _4613 = _4605 > 1.0;
                    }
                    else
                    {
                        _4613 = _4606;
                    }
                    bool _4620;
                    if (!_4613)
                    {
                        _4620 = _4603.y < 0.0;
                    }
                    else
                    {
                        _4620 = _4613;
                    }
                    bool _4627;
                    if (!_4620)
                    {
                        _4627 = _4603.y > 1.0;
                    }
                    else
                    {
                        _4627 = _4620;
                    }
                    bool _4634;
                    if (!_4627)
                    {
                        _4634 = _4603.z > 1.0;
                    }
                    else
                    {
                        _4634 = _4627;
                    }
                    if (_4634)
                    {
                        _6023 = 1.0;
                        break;
                    }
                    float _4640 = _4603.z;
                    float2 _4813 = _165._m26[_2237].xy + (_4603.xy * _165._m23.zw);
                    float2 _4826 = _165._m22.xy * 0.5;
                    float4 _4839 = float4(_165._m26[_2237].xy + _4826, (_165._m26[_2237].xy + _165._m23.zw) - _4826);
                    float _6021;
                    do
                    {
                        int _4856 = int(_165._m25.z);
                        if (_4856 > 0)
                        {
                            float2 _4890 = _165._m22.xy * _165._m25.w;
                            float _4892 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _165._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                            float _4900 = 1.0 / float(_4856);
                            float _6019;
                            float _6020;
                            float2 _6022;
                            _6022 = float2(cos(_4892), sin(_4892));
                            _6020 = 0.0;
                            _6019 = 0.0;
                            for (int _6018 = 0; _6018 < _4856; )
                            {
                                float _4911 = (float(_6018) + 0.5) * _4900;
                                float2 _4915 = _6022 * sqrt(_4911);
                                float _4918 = 1.0 - (0.5 * _4911);
                                _6022 = float2((_6022.x * (-0.7373688220977783203125)) - (_6022.y * 0.675490319728851318359375), (_6022.x * 0.675490319728851318359375) + (_6022.y * (-0.7373688220977783203125)));
                                _6020 += _4918;
                                _6019 += (_4918 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_4813 + (_4915 * _4890), _4839.xy, _4839.zw), _4640).xy, _4640));
                                _6018++;
                                continue;
                            }
                            _6021 = _6019 / _6020;
                            break;
                        }
                        float _6017;
                        do
                        {
                            int _5004 = int(_165._m22.z);
                            if (_5004 <= 0)
                            {
                                _6017 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_4813, _4839.xy, _4839.zw), _4640).xy, _4640);
                                break;
                            }
                            float2 _5027 = (_4813 / _165._m22.xy) + float2(0.5);
                            float2 _5028 = floor(_5027);
                            float2 _5033 = _5027 - _5028;
                            float2 _5036 = _5028 - float2(0.5);
                            bool _5040 = _5004 == 1;
                            if (_5040)
                            {
                                float2 _5043 = _5033 * 2.0;
                                _4988[0] = float2(3.0) - _5043;
                                _4988[1] = float2(1.0) + _5043;
                                _4989[0] = ((float2(2.0) - _5033) / _4988[0]) - float2(1.0);
                                _4989[1] = (_5033 / _4988[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5070 = _5033 * 3.0;
                                _4988[0] = float2(4.0) - _5070;
                                _4988[1] = float2(7.0);
                                _4988[2] = float2(1.0) + _5070;
                                _4989[0] = ((float2(3.0) - (_5033 * 2.0)) / _4988[0]) - float2(2.0);
                                _4989[1] = (float2(3.0) + _5033) / _4988[1];
                                _4989[2] = (_5033 / _4988[2]) + float2(2.0);
                            }
                            int _6181 = _5040 ? 2 : 3;
                            int _6007;
                            float _6010;
                            _6010 = 0.0;
                            _6007 = 0;
                            float _6016;
                            for (; _6007 < _6181; _6010 = _6016, _6007++)
                            {
                                _6016 = _6010;
                                for (int _6013 = 0; _6013 < _6181; )
                                {
                                    _6016 += ((_4988[_6013].x * _4988[_6007].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_5036 + float2(_4989[_6013].x, _4989[_6007].y)), _4839.xy, _4839.zw), _4640).xy, _4640));
                                    _6013++;
                                    continue;
                                }
                            }
                            _6017 = _6010 * (_5040 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _6021 = _6017;
                        break;
                    } while(false);
                    _6023 = _6021;
                    break;
                }
                uint _4652 = _2237 - _4546;
                if (_4652 >= uint(_165._m21.w))
                {
                    _6023 = 1.0;
                    break;
                }
                float _4673 = _165._m27[_4652].w * length(_2501 - _165._m27[_4652].xyz);
                float3 _4691 = ((_2501 + (_5780 * (_4673 * _165._m25.x))) + (_2272 * (_4673 * _165._m25.y))) - _165._m27[_4652].xyz;
                float3 _4693 = abs(_4691);
                float _4695 = _4693.x;
                float _4697 = _4693.y;
                bool _4698 = _4695 >= _4697;
                bool _4706;
                if (_4698)
                {
                    _4706 = _4695 >= _4693.z;
                }
                else
                {
                    _4706 = _4698;
                }
                float _5987;
                int _5989;
                if (_4706)
                {
                    _5989 = (_4691.x > 0.0) ? 0 : 1;
                    _5987 = _4695;
                }
                else
                {
                    float _4718 = _4693.z;
                    bool _4719 = _4697 >= _4718;
                    int _5990;
                    if (_4719)
                    {
                        _5990 = (_4691.y > 0.0) ? 2 : 3;
                    }
                    else
                    {
                        _5990 = (_4691.z > 0.0) ? 4 : 5;
                    }
                    _5989 = _5990;
                    _5987 = _4719 ? _4697 : _4718;
                }
                if (_5987 <= 0.0)
                {
                    _6023 = 1.0;
                    break;
                }
                float2 _4756 = float2(dot(_4691, _1090[_5989]), dot(_4691, _1099[_5989])) / float2(_5987 * _165._m24.z);
                float _4763 = _165._m28[_4652].z + (_165._m28[_4652].w / _5987);
                if (_4763 > 1.0)
                {
                    _6023 = 1.0;
                    break;
                }
                float2 _4781 = _165._m28[_4652].xy + (float2(float(spvSMod(_5989, 3)), float(_5989 / 3)) * _165._m24.xy);
                float2 _5176 = _4781 + (float2(0.5 + (0.5 * _4756.x), 0.5 - (0.5 * _4756.y)) * _165._m24.xy);
                float2 _5189 = _165._m22.xy * 0.5;
                float4 _5202 = float4(_4781 + _5189, (_4781 + _165._m24.xy) - _5189);
                float _6005;
                do
                {
                    int _5219 = int(_165._m25.z);
                    if (_5219 > 0)
                    {
                        float2 _5253 = _165._m22.xy * _165._m25.w;
                        float _5255 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _165._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _5263 = 1.0 / float(_5219);
                        float _6003;
                        float _6004;
                        float2 _6006;
                        _6006 = float2(cos(_5255), sin(_5255));
                        _6004 = 0.0;
                        _6003 = 0.0;
                        for (int _6002 = 0; _6002 < _5219; )
                        {
                            float _5274 = (float(_6002) + 0.5) * _5263;
                            float2 _5278 = _6006 * sqrt(_5274);
                            float _5281 = 1.0 - (0.5 * _5274);
                            _6006 = float2((_6006.x * (-0.7373688220977783203125)) - (_6006.y * 0.675490319728851318359375), (_6006.x * 0.675490319728851318359375) + (_6006.y * (-0.7373688220977783203125)));
                            _6004 += _5281;
                            _6003 += (_5281 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_5176 + (_5278 * _5253), _5202.xy, _5202.zw), _4763).xy, _4763));
                            _6002++;
                            continue;
                        }
                        _6005 = _6003 / _6004;
                        break;
                    }
                    float _6001;
                    do
                    {
                        int _5367 = int(_165._m22.z);
                        if (_5367 <= 0)
                        {
                            float2 _5377 = fast::clamp(_5176, _5202.xy, _5202.zw);
                            _6001 = spvDepthCast(_186).sample_compare(_186Smplr, float3(_5377, _4763).xy, _4763);
                            break;
                        }
                        float2 _5390 = (_5176 / _165._m22.xy) + float2(0.5);
                        float2 _5391 = floor(_5390);
                        float2 _5396 = _5390 - _5391;
                        float2 _5399 = _5391 - float2(0.5);
                        bool _5403 = _5367 == 1;
                        if (_5403)
                        {
                            float2 _5406 = _5396 * 2.0;
                            _5351[0] = float2(3.0) - _5406;
                            _5351[1] = float2(1.0) + _5406;
                            _5352[0] = ((float2(2.0) - _5396) / _5351[0]) - float2(1.0);
                            _5352[1] = (_5396 / _5351[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _5433 = _5396 * 3.0;
                            _5351[0] = float2(4.0) - _5433;
                            _5351[1] = float2(7.0);
                            _5351[2] = float2(1.0) + _5433;
                            _5352[0] = ((float2(3.0) - (_5396 * 2.0)) / _5351[0]) - float2(2.0);
                            _5352[1] = (float2(3.0) + _5396) / _5351[1];
                            _5352[2] = (_5396 / _5351[2]) + float2(2.0);
                        }
                        int _6184 = _5403 ? 2 : 3;
                        int _5991;
                        float _5994;
                        _5994 = 0.0;
                        _5991 = 0;
                        float _6000;
                        for (; _5991 < _6184; _5994 = _6000, _5991++)
                        {
                            _6000 = _5994;
                            for (int _5997 = 0; _5997 < _6184; )
                            {
                                _6000 += ((_5351[_5997].x * _5351[_5991].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_5399 + float2(_5352[_5997].x, _5352[_5991].y)), _5202.xy, _5202.zw), _4763).xy, _4763));
                                _5997++;
                                continue;
                            }
                        }
                        _6001 = _5994 * (_5403 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _6005 = _6001;
                    break;
                } while(false);
                _6023 = _6005;
                break;
            } while(false);
            float3 _2331 = fast::normalize(_2272 + _1872);
            float _2336 = fast::clamp(dot(_5780, _2272), 0.0, 1.0);
            float _2341 = fast::clamp(dot(_5780, _2331), 0.0, 1.0);
            float3 _5537 = float3(0.959999978542327880859375) * powr(1.0 - fast::clamp(dot(_1872, _2331), 0.0, 1.0), 5.0);
            float _5552 = ((_2341 * _2341) * _3900) + 1.0;
            _2379 = _5940 + (((((float3(0.959999978542327880859375) - _5537) * _1928) + (((float3(0.039999999105930328369140625) + _5537) * ((_3895 / ((3.1415927410125732421875 * _5552) * _5552)) * (0.5 / fast::max((_2336 * _3926) + (_2003 * sqrt(((_2336 * _2336) * _3922) + _3895)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _2336) * ((_2277._m0[_2237].xyz * ((((_2265 * _2265) * _2301) * _2301) / fast::max(_2254, 9.9999997473787516355514526367188e-05))) * _6023));
        }
        _5939 = _5940;
    }
    else
    {
        _5939 = _2118;
    }
    out.m_2404 = float4(mix(_5939 + (_1928 * _1712._m4.x), _165._m7.xyz, float3(1.0 - exp((-length(_1844)) * _165._m7.w))), _5781);
    return out;
}

