// Generated from mesh_impostor.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 740681d8002d36a9
// glsl-fnv1a64: add031c8bfe14938

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _506
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

struct vertex_main_out
{
    float3 m_575 [[user(locn0)]];
    float3 m_578 [[user(locn1)]];
    float2 m_582 [[user(locn2)]];
    float4 m_585 [[user(locn3)]];
    float3 m_618 [[user(locn4)]];
    float4 m_588 [[user(locn5)]];
    float4 m_591 [[user(locn6)]];
    float4 m_601 [[user(locn7)]];
    float4 m_611 [[user(locn8)]];
    float4 m_630 [[user(locn9)]];
    float4 m_640 [[user(locn10)]];
    float3 m_621 [[user(locn11)]];
    float3 m_624 [[user(locn12)]];
    float3 m_627 [[user(locn13)]];
    float4 m_649 [[user(locn14)]];
    float4 gl_Position [[position]];
};

struct vertex_main_in
{
    float3 m_519 [[attribute(0)]];
    float3 m_520 [[attribute(1)]];
    float2 m_522 [[attribute(2)]];
    float4 m_446 [[attribute(3)]];
    float4 m_448 [[attribute(4)]];
    float4 m_450 [[attribute(5)]];
    float4 m_452 [[attribute(6)]];
    float4 m_476 [[attribute(7)]];
    float4 m_478 [[attribute(8)]];
    float4 m_480 [[attribute(9)]];
    float4 m_482 [[attribute(10)]];
    float4 m_586 [[attribute(11)]];
    float4 m_589 [[attribute(12)]];
    float4 m_523 [[attribute(13)]];
};

vertex vertex_main_out vertex_main(vertex_main_in in [[stage_in]], constant _506& _508 [[buffer(15)]])
{
    vertex_main_out out = {};
    float4 _696 = float4(in.m_519, 1.0);
    float3 _698 = (float4x4(in.m_446, in.m_448, in.m_450, in.m_452) * _696).xyz;
    float3 _709 = float3x3(in.m_446.xyz, in.m_448.xyz, in.m_450.xyz) * in.m_523.xyz;
    float _712 = fast::max(length(_709), 9.9999999747524270787835121154785e-07);
    float3 _716 = _709 / float3(_712);
    float3 _719 = fast::normalize(in.m_448.xyz);
    float3 _727 = fast::normalize(_716 - (_719 * dot(_716, _719)));
    float3 _730 = cross(_727, _719);
    float _734 = in.m_520.x * _712;
    float _737 = fast::max(in.m_520.y, 2.0);
    float3 _743 = float4(_508._m6.xyz, 1.0).xyz;
    float3 _745 = _743 - _698;
    float3 _1830;
    if (dot(_745, _745) > 9.9999999600419720025001879548654e-13)
    {
        _1830 = fast::normalize(_745);
    }
    else
    {
        _1830 = _719;
    }
    float _764 = dot(_1830, _727);
    float _767 = dot(_1830, _719);
    float _770 = dot(_1830, _730);
    float3 _946 = float3(_764, _767, _770) / float3(fast::max((abs(_764) + abs(fast::max(_767, 0.0))) + abs(_770), 9.9999999747524270787835121154785e-07));
    float _948 = _946.x;
    float _950 = _946.z;
    float _778 = _737 - 1.0;
    float2 _779 = ((float2(_948 + _950, _948 - _950) * 0.5) + float2(0.5)) * _778;
    float2 _785 = fast::clamp(floor(_779), float2(0.0), float2(_737 - 2.0));
    float2 _789 = fast::clamp(_779 - _785, float2(0.0), float2(1.0));
    float _791 = _789.x;
    float _793 = _789.y;
    float2 _1837;
    float3 _1846;
    if (_791 >= _793)
    {
        _1846 = float3(1.0 - _791, _791 - _793, _793);
        _1837 = _785 + float2(1.0, 0.0);
    }
    else
    {
        _1846 = float3(1.0 - _793, _793 - _791, _791);
        _1837 = _785 + float2(0.0, 1.0);
    }
    float2 _827 = _785 + float2(1.0);
    float3 _830 = cross(_719, _1830);
    float3 _1832;
    if (dot(_830, _830) > 9.9999999392252902907785028219223e-09)
    {
        _1832 = fast::normalize(_830);
    }
    else
    {
        _1832 = _727;
    }
    float3 _855 = ((_1832 * in.m_522.x) + (cross(_1830, _1832) * in.m_522.y)) * _734;
    float3 _858 = _698 + _855;
    float3 _882 = float3(dot(_855, _727), dot(_855, _719), dot(_855, _730)) / float3(_734);
    float2 _968 = float2(_778);
    float2 _972 = ((_785 / _968) * 2.0) - float2(1.0);
    float _1002 = _972.x;
    float _1004 = _972.y;
    float _1006 = (_1002 + _1004) * 0.5;
    float _1012 = (_1002 - _1004) * 0.5;
    float3 _1022 = fast::normalize(float3(_1006, (1.0 - abs(_1006)) - abs(_1012), _1012));
    float3 _1834;
    if (_1022.y > 0.999000012874603271484375)
    {
        _1834 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1834 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _1022));
    }
    float2 _1037 = ((_1837 / _968) * 2.0) - float2(1.0);
    float _1067 = _1037.x;
    float _1069 = _1037.y;
    float _1071 = (_1067 + _1069) * 0.5;
    float _1077 = (_1067 - _1069) * 0.5;
    float3 _1087 = fast::normalize(float3(_1071, (1.0 - abs(_1071)) - abs(_1077), _1077));
    float3 _1838;
    if (_1087.y > 0.999000012874603271484375)
    {
        _1838 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1838 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _1087));
    }
    float2 _1102 = ((_827 / _968) * 2.0) - float2(1.0);
    float _1132 = _1102.x;
    float _1134 = _1102.y;
    float _1136 = (_1132 + _1134) * 0.5;
    float _1142 = (_1132 - _1134) * 0.5;
    float3 _1152 = fast::normalize(float3(_1136, (1.0 - abs(_1136)) - abs(_1142), _1142));
    float3 _1839;
    if (_1152.y > 0.999000012874603271484375)
    {
        _1839 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1839 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _1152));
    }
    float3 _1195 = (float4x4(in.m_476, in.m_478, in.m_480, in.m_482) * _696).xyz;
    float3 _1206 = float3x3(in.m_476.xyz, in.m_478.xyz, in.m_480.xyz) * in.m_523.xyz;
    float _1209 = fast::max(length(_1206), 9.9999999747524270787835121154785e-07);
    float3 _1213 = _1206 / float3(_1209);
    float3 _1216 = fast::normalize(in.m_478.xyz);
    float3 _1242 = _743 - _1195;
    float3 _1848;
    if (dot(_1242, _1242) > 9.9999999600419720025001879548654e-13)
    {
        _1848 = fast::normalize(_1242);
    }
    else
    {
        _1848 = _1216;
    }
    float3 _1327 = cross(_1216, _1848);
    float3 _1850;
    if (dot(_1327, _1327) > 9.9999999392252902907785028219223e-09)
    {
        _1850 = fast::normalize(_1327);
    }
    else
    {
        _1850 = fast::normalize(_1213 - (_1216 * dot(_1213, _1216)));
    }
    float4 _565 = float4(_858, 1.0);
    out.gl_Position = _508._m0 * _565;
    out.gl_Position.y = -out.gl_Position.y;
    out.m_575 = _858;
    out.m_578 = _1830;
    out.m_582 = (float2(dot(_882, _1834), dot(_882, cross(_1022, _1834))) * 0.5) + float2(0.5);
    out.m_585 = in.m_586;
    out.m_588 = in.m_589;
    out.m_591 = _508._m2 * _565;
    out.m_601 = _508._m3 * float4(_1195 + (((_1850 * in.m_522.x) + (cross(_1848, _1850) * in.m_522.y)) * (in.m_520.x * _1209)), 1.0);
    out.m_611 = float4(_1832, 1.0);
    out.m_618 = _882;
    out.m_621 = _727;
    out.m_624 = _719;
    out.m_627 = _730;
    out.m_630 = float4((float2(dot(_882, _1838), dot(_882, cross(_1087, _1838))) * 0.5) + float2(0.5), (float2(dot(_882, _1839), dot(_882, cross(_1152, _1839))) * 0.5) + float2(0.5));
    out.m_640 = float4(_1846, _737);
    out.m_649 = float4((_785.y * _737) + _785.x, (_1837.y * _737) + _1837.x, (_827.y * _737) + _827.x, 0.0);
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

