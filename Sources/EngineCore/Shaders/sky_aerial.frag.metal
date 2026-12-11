// Generated from sky_aerial.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 5a3eed96376ad2a2
// glsl-fnv1a64: 5bca6c19a130d571

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _83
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
    float4 m_798 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _83& _85 [[buffer(2)]], texture2d<float> _401 [[texture(1)]], texture2d<float> _441 [[texture(2)]], sampler _405 [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    int2 _704 = int2(gl_FragCoord.xy);
    int _707 = _704.x;
    int _709 = _707 / 32;
    float2 _725 = (float2(float(_707 - (_709 * 32)), float(_704.y)) + float2(0.5)) * float2(0.03125);
    float4 _740 = _85._m0 * float4((_725.x * 2.0) - 1.0, 1.0 - (_725.y * 2.0), 1.0, 1.0);
    float3 _748 = fast::normalize(_740.xyz / float3(_740.w));
    float3 _756 = float3(0.0, _85._m3.x + fast::max(_85._m3.z, 0.001000000047497451305389404296875), 0.0);
    float _834 = (float(_709) + 1.0) * 0.03125;
    float _840 = (_85._m6.w * _834) * _834;
    float _847 = dot(_756, _748);
    float _853 = _85._m3.x * _85._m3.x;
    float _854 = dot(_756, _756) - _853;
    bool _856 = _847 < 0.0;
    bool _865;
    if (_856)
    {
        _865 = ((_847 * _847) - _854) >= 0.0;
    }
    else
    {
        _865 = _856;
    }
    bool _878;
    if (_865)
    {
        _878 = ((-_847) - sqrt((_847 * _847) - _854)) >= 0.0;
    }
    else
    {
        _878 = _865;
    }
    float _1741;
    if (_878)
    {
        float _1740;
        do
        {
            float _916 = (_847 * _847) - _854;
            if (_916 < 0.0)
            {
                _1740 = -1.0;
                break;
            }
            float _922 = sqrt(_916);
            float _926 = (-_847) - _922;
            float _930 = _922 - _847;
            if (_926 >= 0.0)
            {
                _1740 = _926;
                break;
            }
            _1740 = (_930 >= 0.0) ? _930 : (-1.0);
            break;
        } while(false);
        _1741 = fast::min(_840, _1740);
    }
    else
    {
        _1741 = _840;
    }
    int _780 = 4 + (_709 / 3);
    float _995 = dot(_748, _85._m9.xyz);
    float _998 = dot(_748, _85._m11.xyz);
    float _1183 = 1.0 + (_995 * _995);
    float _1184 = 0.0596831031143665313720703125 * _1183;
    float _1190 = _85._m6.y * _85._m6.y;
    float _1197 = (0.119366206228733062744140625 * (1.0 - _1190)) / (2.0 + _1190);
    float _1207 = 1.0 + _1190;
    float _1209 = 2.0 * _85._m6.y;
    float _1215 = (_1197 * _1183) / powr(fast::max(_1207 - (_1209 * _995), 9.9999997473787516355514526367188e-05), 1.5);
    float _1221 = 1.0 + (_998 * _998);
    float _1222 = 0.0596831031143665313720703125 * _1221;
    float _1253 = (_1197 * _1221) / powr(fast::max(_1207 - (_1209 * _998), 9.9999997473787516355514526367188e-05), 1.5);
    bool _1019 = ((_85._m12.x + _85._m12.y) + _85._m12.z) > 0.0;
    float3 _1743;
    float3 _1744;
    _1744 = float3(1.0);
    _1743 = float3(0.0);
    float _1061;
    float3 _1170;
    float3 _1173;
    int _1742 = 0;
    float _1749 = 0.0;
    for (; _1742 < _780; _1749 = _1061, _1744 = _1173, _1743 = _1170, _1742++)
    {
        float _1354;
        float _1027 = float(_1742);
        float _1030 = float(_780);
        _1061 = _1741 * ((_1027 + 1.0) / _1030);
        float3 _1072 = _756 + (_748 * (_1741 * ((_1027 + 0.5) / _1030)));
        float _1074 = length(_1072);
        float3 _1078 = _1072 / float3(_1074);
        float _1081 = _1074 - _85._m3.x;
        float _1265 = fast::max(_1081, 0.0);
        float _1267 = -_1265;
        float _1277 = exp(_1267 / _85._m5.w);
        float3 _1288 = _85._m4.xyz * exp(_1267 / _85._m4.w);
        float3 _1294 = _85._m5.xyz * _1277;
        float3 _1300 = _1288 + _1294;
        float3 _1312 = (_1300 + float3(_85._m6.x * _1277)) + (_85._m7.xyz * fast::max(0.0, 1.0 - (abs(_1265 - 25.0) * 0.066666670143604278564453125)));
        float3 _1750;
        do
        {
            float _1347 = dot(_1072, _85._m9.xyz);
            _1354 = dot(_1072, _1072) - _853;
            bool _1356 = _1347 < 0.0;
            bool _1365;
            if (_1356)
            {
                _1365 = ((_1347 * _1347) - _1354) >= 0.0;
            }
            else
            {
                _1365 = _1356;
            }
            bool _1378;
            if (_1365)
            {
                _1378 = ((-_1347) - sqrt((_1347 * _1347) - _1354)) >= 0.0;
            }
            else
            {
                _1378 = _1365;
            }
            if (_1378)
            {
                _1750 = float3(0.0);
                break;
            }
            float _1336 = _1347 / _1074;
            float _1413 = _85._m3.y * _85._m3.y;
            float _1419 = sqrt(fast::max(_1413 - _853, 0.0));
            float _1422 = _1074 * _1074;
            float _1428 = sqrt(fast::max(_1422 - _853, 0.0));
            float _1452 = _85._m3.y - _1074;
            _1750 = _401.sample(_405, float2((fast::max(((-_1074) * _1336) + sqrt(fast::max((_1422 * ((_1336 * _1336) - 1.0)) + _1413, 0.0)), 0.0) - _1452) / fast::max((_1428 + _1419) - _1452, 9.9999997473787516355514526367188e-06), _1428 / fast::max(_1419, 9.9999997473787516355514526367188e-06)), level(0.0)).xyz;
            break;
        } while(false);
        float _1502 = fast::clamp(_1081 / (_85._m3.y - _85._m3.x), 0.0, 1.0);
        float3 _1116 = ((((_1288 * _1184) + (_1294 * _1215)) * _1750) + ((_1300 * _441.sample(_405, float2((dot(_1078, _85._m9.xyz) * 0.5) + 0.5, _1502), level(0.0)).xyz) * _85._m3.w)) * _85._m10.xyz;
        float3 _1755;
        if (_1019)
        {
            float3 _1751;
            do
            {
                float _1549 = dot(_1072, _85._m11.xyz);
                bool _1558 = _1549 < 0.0;
                bool _1567;
                if (_1558)
                {
                    _1567 = ((_1549 * _1549) - _1354) >= 0.0;
                }
                else
                {
                    _1567 = _1558;
                }
                bool _1580;
                if (_1567)
                {
                    _1580 = ((-_1549) - sqrt((_1549 * _1549) - _1354)) >= 0.0;
                }
                else
                {
                    _1580 = _1567;
                }
                if (_1580)
                {
                    _1751 = float3(0.0);
                    break;
                }
                float _1538 = _1549 / _1074;
                float _1615 = _85._m3.y * _85._m3.y;
                float _1621 = sqrt(fast::max(_1615 - _853, 0.0));
                float _1624 = _1074 * _1074;
                float _1630 = sqrt(fast::max(_1624 - _853, 0.0));
                float _1654 = _85._m3.y - _1074;
                _1751 = _401.sample(_405, float2((fast::max(((-_1074) * _1538) + sqrt(fast::max((_1624 * ((_1538 * _1538) - 1.0)) + _1615, 0.0)), 0.0) - _1654) / fast::max((_1630 + _1621) - _1654, 9.9999997473787516355514526367188e-06), _1630 / fast::max(_1621, 9.9999997473787516355514526367188e-06)), level(0.0)).xyz;
                break;
            } while(false);
            _1755 = _1116 + (((((_1288 * _1222) + (_1294 * _1253)) * _1751) + ((_1300 * _441.sample(_405, float2((dot(_1078, _85._m11.xyz) * 0.5) + 0.5, _1502), level(0.0)).xyz) * _85._m3.w)) * _85._m12.xyz);
        }
        else
        {
            _1755 = _1116;
        }
        float3 _1156 = exp((-_1312) * (_1061 - _1749));
        _1170 = _1743 + (_1744 * ((_1755 - (_1755 * _1156)) / fast::max(_1312, float3(1.0000000116860974230803549289703e-07))));
        _1173 = _1744 * _1156;
    }
    out.m_798 = float4(_1743 * _85._m14.xyz, dot(_1744, float3(0.3333333432674407958984375)));
    return out;
}

