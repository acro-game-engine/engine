// Generated from cloud_shadow.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c39cad43a91ab81f
// glsl-fnv1a64: df21e6d5cceb3577

#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

struct _45
{
    float4x4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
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
    float4 _m14;
    float4x4 _m15;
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
    float4x4 _m26;
    float4x4 _m27;
    float4 _m28;
};

struct fragment_main_out
{
    float4 m_469 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _45& _47 [[buffer(2)]], texture2d<float> _320 [[texture(1)]], texture2d<float> _221 [[texture(3)]], sampler _130 [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    do
    {
        bool _457 = _47._m20.y < 0.02999999932944774627685546875;
        bool _465;
        if (!_457)
        {
            _465 = _47._m19.w < 0.5;
        }
        else
        {
            _465 = _457;
        }
        if (_465)
        {
            out.m_469 = float4(1.0);
            break;
        }
        float2 _483 = _47._m23.xy + (((gl_FragCoord.xy * float2(0.00390625)) - float2(0.5)) * _47._m23.z);
        float _487 = _47._m23.w * 0.001000000047497451305389404296875;
        float3 _504 = float3((_483.x - _47._m28.x) * 0.001000000047497451305389404296875, _47._m3.x + _487, (_483.y - _47._m28.z) * 0.001000000047497451305389404296875);
        float _513 = fast::max(_47._m16.x - _487, 0.0) / _47._m20.y;
        float _533 = (fast::min(fast::max(_47._m16.y - _487, 0.0) / _47._m20.y, _513 + 30.0) - _513) * 0.0625;
        float _1096;
        _1096 = 0.0;
        float _566;
        for (int _1095 = 0; _1095 < 16; _1096 = _566, _1095++)
        {
            float3 _555 = _504 + (_47._m20.xyz * (_513 + ((float(_1095) + 0.5) * _533)));
            float _1099;
            do
            {
                float _647 = length(_555);
                float _836 = _47._m3.x + _47._m16.x;
                float _655 = (_647 - _836) / fast::max((_47._m3.x + _47._m16.y) - _836, 0.001000000047497451305389404296875);
                if ((_655 <= 0.0) || (_655 >= 1.0))
                {
                    _1099 = 0.0;
                    break;
                }
                float2 _674 = (_555.xz + (_47._m28.xz * 0.001000000047497451305389404296875)) + _47._m18.xy;
                float4 _687 = _221.sample(_130, ((_674 / float2(_47._m17.w)) + float2(_47._m18.z)), level(0.0));
                float _698 = smoothstep(0.699999988079071044921875 - _47._m16.z, 1.2999999523162841796875 - _47._m16.z, _687.x);
                if (_698 <= 0.0)
                {
                    _1099 = 0.0;
                    break;
                }
                float _710 = fast::clamp(_47._m16.w + ((_687.y - 0.5) * 0.5), 0.0, 1.0);
                float _712 = mix(0.3499999940395355224609375, 1.0, _698);
                float _722 = 1.0 - _698;
                float _732 = smoothstep(0.0, 0.0599999986588954925537109375 + (0.100000001490116119384765625 * _722), _655) * (1.0 - smoothstep(mix(0.07999999821186065673828125, 0.449999988079071044921875, _710) * _712, mix(0.300000011920928955078125, 1.0, _710) * _712, _655));
                if (_732 <= 0.0)
                {
                    _1099 = 0.0;
                    break;
                }
                float3 _879 = fract((float3(_674.x, _647 - _47._m3.x, _674.y) + ((float3(_47._m18.x, 0.0, _47._m18.y) * _655) * 0.100000001490116119384765625)) * float3(0.20000000298023223876953125)) * 64.0;
                float _882 = _879.z - 0.5;
                float _884 = floor(_882);
                float _892 = mod(_884 + 64.0, 64.0);
                float _896 = mod(_884 + 1.0, 64.0);
                float2 _910 = _879.xy;
                float4 _946 = mix(_320.sample(_130, ((((float2(mod(_892, 8.0), floor(_892 * 0.125)) * 66.0) + float2(1.0)) + _910) * float2(0.00189393945038318634033203125)), level(0.0)), _320.sample(_130, ((((float2(mod(_896, 8.0), floor(_896 * 0.125)) * 66.0) + float2(1.0)) + _910) * float2(0.00189393945038318634033203125)), level(0.0)), float4(_882 - _884));
                float _768 = ((_946.y * 0.625) + (_946.z * 0.25)) + (_946.w * 0.125);
                _1099 = (fast::clamp(((((_946.x - (_768 - 1.0)) / fast::max(2.0 - _768, 9.9999997473787516355514526367188e-05)) * _732) - _722) / fast::max(_698, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * _698) * _47._m17.x;
                break;
            } while(false);
            _566 = _1096 + (_1099 * _533);
        }
        float _579 = mix(1.0, exp(_1096 * (-40.0)), _47._m18.w);
        out.m_469 = float4(_579, _579, _579, 1.0);
        break;
    } while(false);
    return out;
}

