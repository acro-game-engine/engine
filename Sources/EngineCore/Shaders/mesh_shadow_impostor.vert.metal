// Generated from mesh_shadow_impostor.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 674748a32d849dcf
// glsl-fnv1a64: e44b64829b1d734f

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _482
{
    float4 _m0;
};

struct _505
{
    float4x4 _m0;
    float4x4 _m1;
};

struct vertex_main_out
{
    float2 m_526 [[user(locn0)]];
    float4 m_529 [[user(locn1)]];
    float4 m_539 [[user(locn2)]];
    float4 m_548 [[user(locn3)]];
    float4 gl_Position [[position]];
};

struct vertex_main_in
{
    float3 m_477 [[attribute(0)]];
    float3 m_478 [[attribute(1)]];
    float2 m_480 [[attribute(2)]];
    float4 m_446 [[attribute(3)]];
    float4 m_448 [[attribute(4)]];
    float4 m_450 [[attribute(5)]];
    float4 m_452 [[attribute(6)]];
    float4 m_481 [[attribute(13)]];
};

vertex vertex_main_out vertex_main(vertex_main_in in [[stage_in]], constant _505& _507 [[buffer(15)]], constant _482& _484 [[buffer(16)]])
{
    vertex_main_out out = {};
    float3 _597 = (float4x4(in.m_446, in.m_448, in.m_450, in.m_452) * float4(in.m_477, 1.0)).xyz;
    float3 _608 = float3x3(in.m_446.xyz, in.m_448.xyz, in.m_450.xyz) * in.m_481.xyz;
    float _611 = fast::max(length(_608), 9.9999999747524270787835121154785e-07);
    float3 _615 = _608 / float3(_611);
    float3 _618 = fast::normalize(in.m_448.xyz);
    float3 _626 = fast::normalize(_615 - (_618 * dot(_615, _618)));
    float3 _629 = cross(_626, _618);
    float _633 = in.m_478.x * _611;
    float _636 = fast::max(in.m_478.y, 2.0);
    float3 _1141;
    if (_484._m0.w > 0.5)
    {
        _1141 = _484._m0.xyz - _597;
    }
    else
    {
        _1141 = _484._m0.xyz;
    }
    float3 _1142;
    if (dot(_1141, _1141) > 9.9999999600419720025001879548654e-13)
    {
        _1142 = fast::normalize(_1141);
    }
    else
    {
        _1142 = _618;
    }
    float _663 = dot(_1142, _626);
    float _666 = dot(_1142, _618);
    float _669 = dot(_1142, _629);
    float3 _845 = float3(_663, _666, _669) / float3(fast::max((abs(_663) + abs(fast::max(_666, 0.0))) + abs(_669), 9.9999999747524270787835121154785e-07));
    float _847 = _845.x;
    float _849 = _845.z;
    float _677 = _636 - 1.0;
    float2 _678 = ((float2(_847 + _849, _847 - _849) * 0.5) + float2(0.5)) * _677;
    float2 _684 = fast::clamp(floor(_678), float2(0.0), float2(_636 - 2.0));
    float2 _688 = fast::clamp(_678 - _684, float2(0.0), float2(1.0));
    float _690 = _688.x;
    float _692 = _688.y;
    float2 _1149;
    float3 _1158;
    if (_690 >= _692)
    {
        _1158 = float3(1.0 - _690, _690 - _692, _692);
        _1149 = _684 + float2(1.0, 0.0);
    }
    else
    {
        _1158 = float3(1.0 - _692, _692 - _690, _690);
        _1149 = _684 + float2(0.0, 1.0);
    }
    float2 _726 = _684 + float2(1.0);
    float3 _729 = cross(_618, _1142);
    float3 _1144;
    if (dot(_729, _729) > 9.9999999392252902907785028219223e-09)
    {
        _1144 = fast::normalize(_729);
    }
    else
    {
        _1144 = _626;
    }
    float3 _754 = ((_1144 * in.m_480.x) + (cross(_1142, _1144) * in.m_480.y)) * _633;
    float3 _781 = float3(dot(_754, _626), dot(_754, _618), dot(_754, _629)) / float3(_633);
    float2 _867 = float2(_677);
    float2 _871 = ((_684 / _867) * 2.0) - float2(1.0);
    float _901 = _871.x;
    float _903 = _871.y;
    float _905 = (_901 + _903) * 0.5;
    float _911 = (_901 - _903) * 0.5;
    float3 _921 = fast::normalize(float3(_905, (1.0 - abs(_905)) - abs(_911), _911));
    float3 _1146;
    if (_921.y > 0.999000012874603271484375)
    {
        _1146 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1146 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _921));
    }
    float2 _936 = ((_1149 / _867) * 2.0) - float2(1.0);
    float _966 = _936.x;
    float _968 = _936.y;
    float _970 = (_966 + _968) * 0.5;
    float _976 = (_966 - _968) * 0.5;
    float3 _986 = fast::normalize(float3(_970, (1.0 - abs(_970)) - abs(_976), _976));
    float3 _1150;
    if (_986.y > 0.999000012874603271484375)
    {
        _1150 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1150 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _986));
    }
    float2 _1001 = ((_726 / _867) * 2.0) - float2(1.0);
    float _1031 = _1001.x;
    float _1033 = _1001.y;
    float _1035 = (_1031 + _1033) * 0.5;
    float _1041 = (_1031 - _1033) * 0.5;
    float3 _1051 = fast::normalize(float3(_1035, (1.0 - abs(_1035)) - abs(_1041), _1041));
    float3 _1151;
    if (_1051.y > 0.999000012874603271484375)
    {
        _1151 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _1151 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _1051));
    }
    out.gl_Position = _507._m1 * float4(_597 + _754, 1.0);
    out.gl_Position.y = -out.gl_Position.y;
    out.m_526 = (float2(dot(_781, _1146), dot(_781, cross(_921, _1146))) * 0.5) + float2(0.5);
    out.m_529 = float4((float2(dot(_781, _1150), dot(_781, cross(_986, _1150))) * 0.5) + float2(0.5), (float2(dot(_781, _1151), dot(_781, cross(_1051, _1151))) * 0.5) + float2(0.5));
    out.m_539 = float4(_1158, _636);
    out.m_548 = float4((_684.y * _636) + _684.x, (_1149.y * _636) + _1149.x, (_726.y * _636) + _726.x, 0.0);
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

