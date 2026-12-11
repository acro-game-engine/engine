// Generated from sky_multiscatter.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 44c2324ce59a38d6
// glsl-fnv1a64: 5fd496fb65dfbcc0

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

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
    float4 m_584 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _45& _47 [[buffer(2)]], texture2d<float> _293 [[texture(1)]], sampler _297 [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    float2 _318 = gl_FragCoord.xy * float2(0.03125);
    float _324 = (_318.x * 2.0) - 1.0;
    float3 _339 = float3(0.0, _47._m3.x + (fast::clamp(_318.y, 0.00200000009499490261077880859375, 0.99800002574920654296875) * (_47._m3.y - _47._m3.x)), 0.0);
    float3 _348 = float3(sqrt(fast::max(1.0 - (_324 * _324), 0.0)), _324, 0.0);
    float3 _1076;
    float3 _1077;
    _1077 = float3(0.0);
    _1076 = float3(0.0);
    float3 _570;
    float3 _573;
    for (int _1075 = 0; _1075 < 64; _1077 = _573, _1076 = _570, _1075++)
    {
        float _364 = float(_1075);
        float _369 = 1.0 - ((_364 + 0.5) * 0.03125);
        float _374 = _364 * 2.3999631404876708984375;
        float _381 = sqrt(fast::max(1.0 - (_369 * _369), 0.0));
        float3 _392 = float3(_381 * cos(_374), _369, _381 * sin(_374));
        float _621 = dot(_339, _392);
        float _624 = dot(_339, _339);
        float _627 = _47._m3.x * _47._m3.x;
        float _628 = _624 - _627;
        bool _630 = _621 < 0.0;
        bool _639;
        if (_630)
        {
            _639 = ((_621 * _621) - _628) >= 0.0;
        }
        else
        {
            _639 = _630;
        }
        bool _652;
        if (_639)
        {
            _652 = ((-_621) - sqrt((_621 * _621) - _628)) >= 0.0;
        }
        else
        {
            _652 = _639;
        }
        float _1080;
        if (_652)
        {
            float _1079;
            do
            {
                float _690 = (_621 * _621) - _628;
                if (_690 < 0.0)
                {
                    _1079 = -1.0;
                    break;
                }
                float _696 = sqrt(_690);
                float _700 = (-_621) - _696;
                float _704 = _696 - _621;
                if (_700 >= 0.0)
                {
                    _1079 = _700;
                    break;
                }
                _1079 = (_704 >= 0.0) ? _704 : (-1.0);
                break;
            } while(false);
            _1080 = _1079;
        }
        else
        {
            float _1078;
            do
            {
                float _745 = (_621 * _621) - (_624 - (_47._m3.y * _47._m3.y));
                if (_745 < 0.0)
                {
                    _1078 = -1.0;
                    break;
                }
                float _751 = sqrt(_745);
                float _755 = (-_621) - _751;
                float _759 = _751 - _621;
                if (_755 >= 0.0)
                {
                    _1078 = _755;
                    break;
                }
                _1078 = (_759 >= 0.0) ? _759 : (-1.0);
                break;
            } while(false);
            _1080 = _1078;
        }
        float _425 = fast::max(_1080, 0.0) * 0.0500000007450580596923828125;
        float3 _1082;
        float3 _1083;
        float3 _1093;
        _1093 = float3(0.0);
        _1083 = float3(0.0);
        _1082 = float3(1.0);
        float3 _513;
        float3 _523;
        float3 _526;
        for (int _1081 = 0; _1081 < 20; _1093 = _523, _1083 = _513, _1082 = _526, _1081++)
        {
            float3 _448 = _339 + (_392 * ((float(_1081) + 0.5) * _425));
            float _451 = length(_448);
            float _782 = fast::max(_451 - _47._m3.x, 0.0);
            float _784 = -_782;
            float _794 = exp(_784 / _47._m5.w);
            float3 _817 = (_47._m4.xyz * exp(_784 / _47._m4.w)) + (_47._m5.xyz * _794);
            float3 _829 = (_817 + float3(_47._m6.x * _794)) + (_47._m7.xyz * fast::max(0.0, 1.0 - (abs(_782 - 25.0) * 0.066666670143604278564453125)));
            float _838 = dot(_448, _348);
            float _845 = dot(_448, _448) - _627;
            bool _847 = _838 < 0.0;
            bool _856;
            if (_847)
            {
                _856 = ((_838 * _838) - _845) >= 0.0;
            }
            else
            {
                _856 = _847;
            }
            bool _869;
            if (_856)
            {
                _869 = ((-_838) - sqrt((_838 * _838) - _845)) >= 0.0;
            }
            else
            {
                _869 = _856;
            }
            float3 _1108;
            if (_869)
            {
                _1108 = float3(0.0);
            }
            else
            {
                float _479 = dot(_448 / float3(_451), _348);
                float _904 = _47._m3.y * _47._m3.y;
                float _910 = sqrt(fast::max(_904 - _627, 0.0));
                float _913 = _451 * _451;
                float _919 = sqrt(fast::max(_913 - _627, 0.0));
                float _943 = _47._m3.y - _451;
                _1108 = _293.sample(_297, float2((fast::max(((-_451) * _479) + sqrt(fast::max((_913 * ((_479 * _479) - 1.0)) + _904, 0.0)), 0.0) - _943) / fast::max((_919 + _910) - _943, 9.9999997473787516355514526367188e-06), _919 / fast::max(_910, 9.9999997473787516355514526367188e-06)), level(0.0)).xyz;
            }
            float3 _491 = exp((-_829) * _425);
            float3 _499 = float3(1.0) / fast::max(_829, float3(1.0000000116860974230803549289703e-07));
            float3 _508 = float3(1.0) - _491;
            _513 = _1083 + (((_1082 * ((_817 * 0.079577468335628509521484375) * _1108)) * _508) * _499);
            _523 = _1093 + (((_1082 * _817) * _508) * _499);
            _526 = _1082 * _491;
        }
        float3 _1084;
        if (_652)
        {
            float3 _537 = _339 + (_392 * _1080);
            float _540 = length(_537);
            float _547 = dot(_537 / float3(_540), _348);
            float _995 = _47._m3.y * _47._m3.y;
            float _1001 = sqrt(fast::max(_995 - _627, 0.0));
            float _1004 = _540 * _540;
            float _1010 = sqrt(fast::max(_1004 - _627, 0.0));
            float _1034 = _47._m3.y - _540;
            _1084 = _1083 + ((((_1082 * _293.sample(_297, float2((fast::max(((-_540) * _547) + sqrt(fast::max((_1004 * ((_547 * _547) - 1.0)) + _995, 0.0)), 0.0) - _1034) / fast::max((_1010 + _1001) - _1034, 9.9999997473787516355514526367188e-06), _1010 / fast::max(_1001, 9.9999997473787516355514526367188e-06)), level(0.0)).xyz) * fast::max(_547, 0.0)) * _47._m8.xyz) * float3(0.3183098733425140380859375));
        }
        else
        {
            _1084 = _1083;
        }
        _570 = _1076 + _1084;
        _573 = _1077 + _1093;
    }
    out.m_584 = float4((_1076 * float3(0.015625)) / fast::max(float3(1.0) - (_1077 * float3(0.015625)), float3(0.001000000047497451305389404296875)), 1.0);
    return out;
}

