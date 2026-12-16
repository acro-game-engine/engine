// Generated from mesh_lite.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 9f22cf94ece06824
// glsl-fnv1a64: eed610d38f5ef1b9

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

struct _286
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

struct _2113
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

struct _2800
{
    float4 _m0[1024];
};

struct _2834
{
    float4 _m0[1024];
};

struct _2842
{
    float4 _m0[1024];
};

struct _2936
{
    uint4 _m0[1024];
};

struct _2957
{
    uint4 _m0[1024];
};

constant spvUnsafeArray<float3, 4> _907 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<int4, 6> _1825 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4340 [[color(0)]];
    float2 m_4348 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2809 [[user(locn0)]];
    float3 m_2185 [[user(locn1)]];
    float2 m_3176 [[user(locn2)]];
    float4 m_3206 [[user(locn3)]];
    float4 m_3521 [[user(locn5)]];
    float4 m_4349 [[user(locn6)]];
    float4 m_4350 [[user(locn7)]];
    float4 m_2190 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2113& _2115 [[buffer(2)]], constant _2800& _2802 [[buffer(3)]], constant _2834& _2836 [[buffer(4)]], constant _2842& _2844 [[buffer(5)]], constant _2936& _2938 [[buffer(6)]], constant _2957& _2959 [[buffer(7)]], constant _286& _288 [[buffer(15)]], texture2d<float> _308 [[texture(0)]], texture2d<float> _3197 [[texture(1)]], texture2d<float> _3600 [[texture(2)]], texture2d<float> _2584 [[texture(3)]], texture2d<float> _3123 [[texture(4)]], texture2d<float> _4230 [[texture(5)]], texture2d<float> _1763 [[texture(6)]], texture2d<float> _1869 [[texture(7)]], sampler _308Smplr [[sampler(0)]], sampler _1765 [[sampler(1)]], sampler _1871 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3190 = float2(dot(_2115._m2.xy, in.m_3176) + _2115._m2.z, dot(_2115._m3.xy, in.m_3176) + _2115._m3.z);
    float4 _3204 = _3197.sample(_1765, _3190);
    float3 _3215 = (in.m_3206.xyz * _2115._m0.xyz) * _3204.xyz;
    float3 _7906;
    if (_2115._m1.x > 0.5)
    {
        float2 _3236 = floor(in.m_2809.xz * float2(0.5));
        _7906 = _3215 * ((mod(abs(_3236.x + _3236.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _7906 = _3215;
    }
    float3 _3275 = fast::normalize(in.m_2185);
    float3 _7858;
    if (_2115._m6.y > 0.5)
    {
        float3 _3382 = in.m_2190.xyz - (_3275 * dot(_3275, in.m_2190.xyz));
        float3 _7859;
        if (dot(_3382, _3382) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3390 = fast::normalize(_3382);
            float4 _3405 = _2584.sample(_1765, _3190);
            float3 _7690;
            if (_2115._m6.z > 0.5)
            {
                float2 _7689;
                if (_2115._m6.z > 1.5)
                {
                    _7689 = _3405.xw;
                }
                else
                {
                    _7689 = _3405.xy;
                }
                float2 _3426 = (_7689 * 2.0) - float2(1.0);
                _7690 = float3(_3426, sqrt(fast::clamp(1.0 - dot(_3426, _3426), 0.0, 1.0)));
            }
            else
            {
                _7690 = (_3405.xyz * 2.0) - float3(1.0);
            }
            float2 _3448 = _7690.xy * _2115._m4.z;
            _7859 = fast::normalize(((_3390 * _3448.x) + ((cross(_3275, _3390) * ((in.m_2190.w < 0.0) ? (-1.0) : 1.0)) * _3448.y)) + (_3275 * _7690.z));
        }
        else
        {
            _7859 = _3275;
        }
        _7858 = _7859;
    }
    else
    {
        _7858 = _3275;
    }
    bool _3471 = _2115._m5.w > 0.5;
    float _7854;
    if (_3471)
    {
        _7854 = fast::clamp(_2115._m1.z, 0.0, 1.0);
    }
    else
    {
        _7854 = 0.0;
    }
    bool _3489;
    if (_3471)
    {
        _3489 = !gl_FrontFacing;
    }
    else
    {
        _3489 = _3471;
    }
    float3 _8309;
    if (_3489 && (_7854 <= 0.0))
    {
        _8309 = -_7858;
    }
    else
    {
        _8309 = _7858;
    }
    float3 _3501 = fast::normalize(_288._m4.xyz);
    float3 _3507 = _288._m6.xyz - in.m_2809;
    float3 _3508 = fast::normalize(_3507);
    float3 _3513 = fast::normalize(_3501 + _3508);
    float3 _3519 = _3275 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3524 = in.m_3521.x > 0.5;
    float3 _8290;
    float _8349;
    if ((_288._m5.w > 0.5) && _3524)
    {
        float _7881;
        float3 _7882;
        do
        {
            int _5252 = int(_288._m21.x);
            float _5260 = dot(_288._m20.xyz, in.m_2809) + _288._m20.w;
            int _7860;
            _7860 = 0;
            for (;;)
            {
                bool _5266 = _7860 < (_5252 - 1);
                bool _5274;
                if (_5266)
                {
                    _5274 = _5260 > _288._m16[_7860];
                }
                else
                {
                    _5274 = _5266;
                }
                if (_5274)
                {
                    _7860++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5260 > _288._m16[_7860])
            {
                _7882 = float3(1.0);
                _7881 = 1.0;
                break;
            }
            float _7862;
            do
            {
                float4 _5411 = _288._m14[_7860] * float4(in.m_2809 + (_3519 * _288._m18[_7860]), 1.0);
                float _5414 = _5411.x;
                bool _5415 = _5414 < 0.0;
                bool _5422;
                if (!_5415)
                {
                    _5422 = _5414 > 1.0;
                }
                else
                {
                    _5422 = _5415;
                }
                bool _5429;
                if (!_5422)
                {
                    _5429 = _5411.y < 0.0;
                }
                else
                {
                    _5429 = _5422;
                }
                bool _5436;
                if (!_5429)
                {
                    _5436 = _5411.y > 1.0;
                }
                else
                {
                    _5436 = _5429;
                }
                if (_5436)
                {
                    _7862 = 1.0;
                    break;
                }
                float2 _5449 = float2(float(_7860 & 1), float(_7860 >> 1)) * _288._m23.xy;
                float _5456 = fast::min(_5411.z, 1.0) - _288._m19[_7860];
                float2 _5492 = _288._m22.xy * 0.5;
                float4 _5505 = float4(_5449 + _5492, (_5449 + _288._m23.xy) - _5492);
                _7862 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_5449 + (_5411.xy * _288._m23.xy), _5505.xy, _5505.zw), _5456).xy, _5456);
                break;
            } while(false);
            float3 _7876;
            float _7879;
            if (_5260 > _288._m17[_7860])
            {
                float _5334 = (_5260 - _288._m17[_7860]) / (_288._m16[_7860] - _288._m17[_7860]);
                int _5336 = _7860 + 1;
                float3 _7877;
                float _7880;
                if (_5336 < _5252)
                {
                    float _7867;
                    do
                    {
                        float4 _5555 = _288._m14[_5336] * float4(in.m_2809 + (_3519 * _288._m18[_5336]), 1.0);
                        float _5558 = _5555.x;
                        bool _5559 = _5558 < 0.0;
                        bool _5566;
                        if (!_5559)
                        {
                            _5566 = _5558 > 1.0;
                        }
                        else
                        {
                            _5566 = _5559;
                        }
                        bool _5573;
                        if (!_5566)
                        {
                            _5573 = _5555.y < 0.0;
                        }
                        else
                        {
                            _5573 = _5566;
                        }
                        bool _5580;
                        if (!_5573)
                        {
                            _5580 = _5555.y > 1.0;
                        }
                        else
                        {
                            _5580 = _5573;
                        }
                        if (_5580)
                        {
                            _7867 = 1.0;
                            break;
                        }
                        float2 _5593 = float2(float(_5336 & 1), float(_5336 >> 1)) * _288._m23.xy;
                        float _5600 = fast::min(_5555.z, 1.0) - _288._m19[_5336];
                        float2 _5636 = _288._m22.xy * 0.5;
                        float4 _5649 = float4(_5593 + _5636, (_5593 + _288._m23.xy) - _5636);
                        _7867 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_5593 + (_5555.xy * _288._m23.xy), _5649.xy, _5649.zw), _5600).xy, _5600);
                        break;
                    } while(false);
                    _7880 = mix(_7862, _7867, _5334);
                    _7877 = mix(_907[_7860], _907[_5336], float3(_5334));
                }
                else
                {
                    _7880 = mix(_7862, 1.0, _5334);
                    _7877 = _907[_7860];
                }
                _7879 = _7880;
                _7876 = _7877;
            }
            else
            {
                _7879 = _7862;
                _7876 = _907[_7860];
            }
            _7882 = select(float3(1.0), _7876, bool3(_288._m22.w > 0.5));
            _7881 = _7879;
            break;
        } while(false);
        _8349 = _7881;
        _8290 = _7906 * _7882;
    }
    else
    {
        _8349 = 1.0;
        _8290 = _7906;
    }
    float3 _3563 = _288._m5.xyz * _288._m4.w;
    float _8151;
    if (_2115._m6.w > 0.5)
    {
        _8151 = 1.0;
    }
    else
    {
        _8151 = 1.0 + (_2115._m4.w * (_3123.sample(_1765, _3190).x - 1.0));
    }
    float _3619 = abs(in.m_2190.w);
    float _8411;
    if (_3619 > 0.0)
    {
        _8411 = _8151 * fast::min(_3619, 1.0);
    }
    else
    {
        _8411 = _8151;
    }
    float3 _8514;
    if (!_3471)
    {
        float _3635 = dot(_8309, _3501);
        float3 _8500;
        if (_288._m29.x > 0.5)
        {
            float _6993 = (_288._m29.z * _8309.x) - (_288._m29.w * _8309.z);
            float _7006 = (_288._m29.w * _8309.x) + (_288._m29.z * _8309.z);
            float _7024 = 1.09254801273345947265625 * _6993;
            spvUnsafeArray<float, 9> _7383 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8309.y, 0.48860299587249755859375 * _7006, 0.48860299587249755859375 * _6993, _7024 * _8309.y, (1.09254801273345947265625 * _8309.y) * _7006, 0.3153919875621795654296875 * (((3.0 * _7006) * _7006) - 1.0), _7024 * _7006, 0.546274006366729736328125 * ((_6993 * _6993) - (_8309.y * _8309.y)) });
            spvUnsafeArray<float, 9> _6938 = _7383;
            float3 _8499;
            _8499 = float3(0.0);
            for (int _8498 = 0; _8498 < 9; )
            {
                _8499 += (_1763.read(uint2((int2(496, 256) + int2(_8498, 0))), 0).xyz * _6938[_8498]);
                _8498++;
                continue;
            }
            _8500 = fast::max(_8499, float3(0.0)) * _288._m29.y;
        }
        else
        {
            _8500 = mix(_288._m9.xyz, _288._m8.xyz, float3((_8309.y * 0.5) + 0.5)) * _288._m8.w;
        }
        float3 _3685 = (_8290 * ((_8500 * _8411) + ((_3563 * fast::max(_3635, 0.0)) * _8349))) + ((_3563 * ((powr(fast::max(dot(_8309, _3513), 0.0), _2115._m1.w) * _2115._m1.z) * step(0.0, _3635))) * _8349);
        float3 _8516;
        if (_288._m13.w > 0.5)
        {
            float2 _7184 = fast::clamp(floor(gl_FragCoord.xy * _288._m12.xy), float2(0.0), _288._m13.xy - float2(1.0));
            uint _7212 = uint((((fast::clamp(floor((log2(fast::max(dot(_288._m11.xyz, in.m_2809) + _288._m11.w, 9.9999999747524270787835121154785e-07)) * _288._m12.z) + _288._m12.w), 0.0, _288._m13.z - 1.0) * _288._m13.y) + _7184.y) * _288._m13.x) + _7184.x);
            uint _7214 = _7212 >> uint(2);
            uint _7216 = _7212 & 3u;
            uint _7220 = _2938._m0[_7214][_7216] & 65535u;
            uint _7222 = _2938._m0[_7214][_7216] >> uint(16);
            float3 _8518;
            _8518 = _3685;
            float3 _3791;
            for (uint _8513 = _7220; _8513 < (_7220 + _7222); _8518 = _3791, _8513++)
            {
                uint _7228 = _8513 / 3u;
                uint _7241 = (_2959._m0[_7228 >> uint(2)][_7228 & 3u] >> ((_8513 - (_7228 * 3u)) * 10u)) & 1023u;
                float3 _7258 = _2802._m0[_7241].xyz - in.m_2809;
                float _7261 = dot(_7258, _7258);
                float _7265 = _7261 * _2802._m0[_7241].w;
                float _7270 = fast::clamp(1.0 - (_7265 * _7265), 0.0, 1.0);
                float3 _7275 = _7258 * rsqrt(fast::max(_7261, 9.9999999392252902907785028219223e-09));
                float _7293 = fast::clamp((dot(-_7275, _2844._m0[_7241].xyz) * _2836._m0[_7241].w) + _2844._m0[_7241].w, 0.0, 1.0);
                float3 _7306 = _2836._m0[_7241].xyz * ((((_7270 * _7270) * _7293) * _7293) / fast::max(_7261, 9.9999997473787516355514526367188e-05));
                float3 _8559;
                if (_3524)
                {
                    _8559 = _7306 * 1.0;
                }
                else
                {
                    _8559 = _7306;
                }
                float _3762 = dot(_8309, _7275);
                _3791 = _8518 + (((_8290 * fast::max(_3762, 0.0)) * _8559) + (_8559 * ((powr(fast::max(dot(_8309, fast::normalize(_7275 + _3508)), 0.0), _2115._m1.w) * _2115._m1.z) * step(0.0, _3762))));
            }
            _8516 = _8518;
        }
        else
        {
            _8516 = _3685;
        }
        _8514 = _8516;
    }
    else
    {
        float4 _3806 = _3600.sample(_1765, _3190);
        float _3814 = fast::clamp(_2115._m4.x * _3806.z, 0.0, 1.0);
        float _3822 = fast::clamp(_2115._m4.y * _3806.y, 0.04500000178813934326171875, 1.0);
        float _3841 = _3822 * _3822;
        float3 _3846 = _8290 * (1.0 - _3814);
        float3 _3852 = mix(float3(0.039999999105930328369140625), _8290, float3(_3814));
        bool _3856 = _7854 > 0.0;
        float3 _8335;
        if (_3856)
        {
            float3 _3861 = dfdx(in.m_2809);
            float3 _3863 = dfdy(in.m_2809);
            float3 _3864 = cross(_3861, _3863);
            float3 _8336;
            if (dot(_3864, _3864) > 9.9999996826552253889678874634872e-21)
            {
                _8336 = fast::normalize((fast::normalize(_3864) * ((dot(_3864, _3508) < 0.0) ? (-1.0) : 1.0)) + (_8309 - _3275));
            }
            else
            {
                _8336 = _8309;
            }
            _8335 = _8336;
        }
        else
        {
            _8335 = _8309;
        }
        float _3890 = fast::max(dot(_8335, _3508), 9.9999997473787516355514526367188e-05);
        float _3899 = dot(_8335, _3501);
        float _3900 = fast::clamp(_3899, 0.0, 1.0);
        float _3905 = fast::clamp(dot(_8335, _3513), 0.0, 1.0);
        float _3910 = fast::clamp(dot(_3508, _3513), 0.0, 1.0);
        float _8339;
        float _8340;
        if (_3856)
        {
            _8340 = fast::max(_3890, 0.5);
            _8339 = fast::max(_3910, 0.5);
        }
        else
        {
            _8340 = _3890;
            _8339 = _3910;
        }
        float3 _5867 = float3(1.0) - _3852;
        float3 _5870 = _3852 + (_5867 * powr(1.0 - _8339, 5.0));
        float _5877 = _3841 * _3841;
        float _5882 = _5877 - 1.0;
        float _5884 = ((_3905 * _3905) * _5882) + 1.0;
        float _5904 = 1.0 - _5877;
        float _5908 = sqrt(((_8340 * _8340) * _5904) + _5877);
        float3 _3956 = (((((float3(1.0) - _5870) * _3846) * fast::clamp(dot(_8309, _3501), 0.0, 1.0)) + (((_5870 * ((_5877 / ((3.1415927410125732421875 * _5884) * _5884)) * (0.5 / fast::max((_3900 * _5908) + (_8340 * sqrt(((_3900 * _3900) * _5904) + _5877)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3900)) * _3563) * _8349;
        float3 _8424;
        if (_3856)
        {
            _8424 = _3956 + (((((_3846 * _3563) * _8349) * _7854) * fast::clamp(-_3899, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3508, _3501), 0.0, 1.0), 3.0))));
        }
        else
        {
            _8424 = _3956;
        }
        float2 _8389;
        float3 _8397;
        float3 _8404;
        if (_288._m29.x > 0.5)
        {
            float4 _6002 = _1869.sample(_1871, (((float2(_8340, _3822) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _6061 = (_288._m29.z * _8309.x) - (_288._m29.w * _8309.z);
            float _6074 = (_288._m29.w * _8309.x) + (_288._m29.z * _8309.z);
            float _6092 = 1.09254801273345947265625 * _6061;
            spvUnsafeArray<float, 9> _7402 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8309.y, 0.48860299587249755859375 * _6074, 0.48860299587249755859375 * _6061, _6092 * _8309.y, (1.09254801273345947265625 * _8309.y) * _6074, 0.3153919875621795654296875 * (((3.0 * _6074) * _6074) - 1.0), _6092 * _6074, 0.546274006366729736328125 * ((_6061 * _6061) - (_8309.y * _8309.y)) });
            spvUnsafeArray<float, 9> _6006 = _7402;
            float3 _8372;
            _8372 = float3(0.0);
            for (int _8371 = 0; _8371 < 9; )
            {
                _8372 += (_1763.read(uint2((int2(496, 256) + int2(_8371, 0))), 0).xyz * _6006[_8371]);
                _8371++;
                continue;
            }
            float3 _4008 = reflect(-_3508, _8335);
            float _6187 = _4008.x;
            float _6192 = _4008.z;
            float2 _6224 = float2((precise::atan2((_288._m29.z * _6187) - (_288._m29.w * _6192), -((_288._m29.w * _6187) + (_288._m29.z * _6192))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4008.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _6156 = _3822 * 5.0;
            int _6159 = min(int(_6156), 4);
            float2 _6245 = (_6224 * float2(_1825[_6159].zw)) - float2(0.5);
            float2 _6247 = floor(_6245);
            float2 _6250 = _6245 - _6247;
            int _6253 = int(_6247.x);
            int _6256 = int(_6247.y);
            int _8375;
            if (_6253 < 0)
            {
                _8375 = _6253 + _1825[_6159].z;
            }
            else
            {
                _8375 = _6253;
            }
            int _8376;
            if (_8375 >= _1825[_6159].z)
            {
                _8376 = _8375 - _1825[_6159].z;
            }
            else
            {
                _8376 = _8375;
            }
            int _6276 = _8376 + 1;
            int _8575 = (_6276 == _1825[_6159].z) ? 0 : _6276;
            int _6291 = min((_6256 + 1), (_1825[_6159].w - 1));
            int _6293 = max(_6256, 0);
            float3 _6346 = float3(_6250.x);
            int _6166 = _6159 + 1;
            float2 _6378 = (_6224 * float2(_1825[_6166].zw)) - float2(0.5);
            float2 _6380 = floor(_6378);
            float2 _6383 = _6378 - _6380;
            int _6386 = int(_6380.x);
            int _6389 = int(_6380.y);
            int _8382;
            if (_6386 < 0)
            {
                _8382 = _6386 + _1825[_6166].z;
            }
            else
            {
                _8382 = _6386;
            }
            int _8383;
            if (_8382 >= _1825[_6166].z)
            {
                _8383 = _8382 - _1825[_6166].z;
            }
            else
            {
                _8383 = _8382;
            }
            int _6409 = _8383 + 1;
            int _8576 = (_6409 == _1825[_6166].z) ? 0 : _6409;
            int _6424 = min((_6389 + 1), (_1825[_6166].w - 1));
            int _6426 = max(_6389, 0);
            float3 _6479 = float3(_6383.x);
            float3 _6181 = mix(mix(mix(_1763.read(uint2((_1825[_6159].xy + int2(_8376, _6293))), 0).xyz, _1763.read(uint2((_1825[_6159].xy + int2(_8575, _6293))), 0).xyz, _6346), mix(_1763.read(uint2((_1825[_6159].xy + int2(_8376, _6291))), 0).xyz, _1763.read(uint2((_1825[_6159].xy + int2(_8575, _6291))), 0).xyz, _6346), float3(_6250.y)), mix(mix(_1763.read(uint2((_1825[_6166].xy + int2(_8383, _6426))), 0).xyz, _1763.read(uint2((_1825[_6166].xy + int2(_8576, _6426))), 0).xyz, _6479), mix(_1763.read(uint2((_1825[_6166].xy + int2(_8383, _6424))), 0).xyz, _1763.read(uint2((_1825[_6166].xy + int2(_8576, _6424))), 0).xyz, _6479), float3(_6383.y)), float3(_6156 - float(_6159))) * _288._m29.y;
            _8404 = _6181;
            _8397 = fast::max(_8372, float3(0.0)) * _288._m29.y;
            _8389 = _6002.xy;
        }
        else
        {
            float4 _5932 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _3822) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _5934 = _5932.x;
            float3 _5969 = mix(_288._m9.xyz, _288._m8.xyz, float3((_8309.y * 0.5) + 0.5)) * _288._m8.w;
            _8404 = mix(mix(_288._m9.xyz, _288._m8.xyz, float3((reflect(-_3508, _8335).y * 0.5) + 0.5)) * _288._m8.w, _5969, float3(_3822));
            _8397 = _5969;
            _8389 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_5934 * _5934, exp2((-9.27999973297119140625) * _8340)) * _5934) + _5932.y)) + _5932.zw;
        }
        float3 _4051 = (_3852 * _8389.x) + float3(_8389.y);
        float3 _4067 = _8424 + (((((float3(1.0) - _4051) * _3846) * _8397) + (_4051 * _8404)) * _8411);
        float3 _8515;
        if (_288._m13.w > 0.5)
        {
            float2 _6697 = fast::clamp(floor(gl_FragCoord.xy * _288._m12.xy), float2(0.0), _288._m13.xy - float2(1.0));
            uint _6725 = uint((((fast::clamp(floor((log2(fast::max(dot(_288._m11.xyz, in.m_2809) + _288._m11.w, 9.9999999747524270787835121154785e-07)) * _288._m12.z) + _288._m12.w), 0.0, _288._m13.z - 1.0) * _288._m13.y) + _6697.y) * _288._m13.x) + _6697.x);
            uint _6727 = _6725 >> uint(2);
            uint _6729 = _6725 & 3u;
            uint _6733 = _2938._m0[_6727][_6729] & 65535u;
            uint _6735 = _2938._m0[_6727][_6729] >> uint(16);
            float3 _8495;
            _8495 = _4067;
            float3 _4218;
            for (uint _8462 = _6733; _8462 < (_6733 + _6735); _8495 = _4218, _8462++)
            {
                uint _6741 = _8462 / 3u;
                uint _6754 = (_2959._m0[_6741 >> uint(2)][_6741 & 3u] >> ((_8462 - (_6741 * 3u)) * 10u)) & 1023u;
                float3 _6771 = _2802._m0[_6754].xyz - in.m_2809;
                float _6774 = dot(_6771, _6771);
                float _6778 = _6774 * _2802._m0[_6754].w;
                float _6783 = fast::clamp(1.0 - (_6778 * _6778), 0.0, 1.0);
                float3 _6788 = _6771 * rsqrt(fast::max(_6774, 9.9999999392252902907785028219223e-09));
                float _6806 = fast::clamp((dot(-_6788, _2844._m0[_6754].xyz) * _2836._m0[_6754].w) + _2844._m0[_6754].w, 0.0, 1.0);
                float3 _6819 = _2836._m0[_6754].xyz * ((((_6783 * _6783) * _6806) * _6806) / fast::max(_6774, 9.9999997473787516355514526367188e-05));
                float3 _8493;
                if (_3524)
                {
                    _8493 = _6819 * 1.0;
                }
                else
                {
                    _8493 = _6819;
                }
                float3 _4170 = fast::normalize(_6788 + _3508);
                float _4175 = fast::clamp(dot(_8309, _6788), 0.0, 1.0);
                float _4180 = fast::clamp(dot(_8309, _4170), 0.0, 1.0);
                float3 _6863 = _3852 + (_5867 * powr(1.0 - fast::clamp(dot(_3508, _4170), 0.0, 1.0), 5.0));
                float _6877 = ((_4180 * _4180) * _5882) + 1.0;
                _4218 = _8495 + (((((float3(1.0) - _6863) * _3846) + ((_6863 * ((_5877 / ((3.1415927410125732421875 * _6877) * _6877)) * (0.5 / fast::max((_4175 * _5908) + (_8340 * sqrt(((_4175 * _4175) * _5904) + _5877)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4175) * _8493);
            }
            _8515 = _8495;
        }
        else
        {
            _8515 = _4067;
        }
        _8514 = _8515;
    }
    float4 _4235 = _4230.sample(_1765, _3190);
    float _4253 = -length(_3507);
    float _8548;
    if (_288._m9.w != 0.0)
    {
        float _4277 = _288._m9.w * (in.m_2809 - _288._m6.xyz).y;
        float _8545;
        if (abs(_4277) < 9.9999997473787516355514526367188e-05)
        {
            _8545 = 1.0 - (0.5 * _4277);
        }
        else
        {
            _8545 = (1.0 - exp(fast::min(-_4277, 60.0))) / _4277;
        }
        _8548 = 1.0 - exp((_4253 * (_288._m7.w * exp(fast::min((-_288._m9.w) * (_288._m6.y - _288._m6.w), 30.0)))) * _8545);
    }
    else
    {
        _8548 = 1.0 - exp(_4253 * _288._m7.w);
    }
    float3 _4328 = mix(mix(_8514, _8290, float3(_2115._m1.y)) + ((_2115._m5.xyz * _4235.xyz) * (float3(1.0) + in.m_3521.yzw)), _288._m7.xyz, float3(_8548));
    float3 _8549;
    if (_288._m33.w > 0.5)
    {
        _8549 = _4328 / (float3(1.0) + _4328);
    }
    else
    {
        _8549 = _4328;
    }
    out.m_4340 = float4(_8549, (in.m_3206.w * _2115._m0.w) * _3204.w);
    float2 _8550;
    do
    {
        if (in.m_4350.w <= 0.0)
        {
            _8550 = float2(0.0);
            break;
        }
        _8550 = ((in.m_4350.xy / float2(in.m_4350.w)) - (in.m_4349.xy / float2(in.m_4349.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4348 = _8550;
    return out;
}

