// Generated from water.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 114739a3fcf72615
// glsl-fnv1a64: bfe1ca5fcf63be14

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _26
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

struct _32
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float4 _m3;
    _26 _m4[4];
    float4 _m5[64];
};

struct _131
{
    float4x4 _m0;
    float4 _m1;
};

struct vertex_main_out
{
    float3 m_168 [[user(locn0)]];
    float4 m_171 [[user(locn1)]];
    int m_184 [[user(locn2)]];
    float4 gl_Position [[position]];
};

struct vertex_main_in
{
    float3 m_143 [[attribute(0)]];
    float4 m_175 [[attribute(1)]];
};

vertex vertex_main_out vertex_main(vertex_main_in in [[stage_in]], constant _32& _34 [[buffer(2)]], constant _131& _133 [[buffer(16)]])
{
    vertex_main_out out = {};
    int _137 = int(_133._m1.x);
    float4 _150 = _133._m0 * float4(in.m_143, 1.0);
    float2 _157 = _150.xz;
    int _220 = int(_34._m4[_137]._m0.y);
    int _224 = int(_34._m4[_137]._m0.z);
    float3 _303;
    _303 = float3(0.0);
    for (int _302 = 0; _302 < _224; )
    {
        int _234 = (_220 + _302) * 2;
        int _241 = _234 + 1;
        float _258 = ((_34._m5[_234].z * dot(_34._m5[_234].xy, _157)) - (_34._m5[_234].w * _34._m3.x)) + _34._m5[_241].z;
        float2 _272 = _303.xz + ((_34._m5[_234].xy * _34._m5[_241].y) * cos(_258));
        _303 = float3(_272.x, _303.y + (_34._m5[_241].x * sin(_258)), _272.y);
        _302++;
        continue;
    }
    float3 _166 = _150.xyz + _303;
    out.m_168 = _166;
    out.m_171 = float4(_150.xz, in.m_175.xy);
    out.m_184 = _137;
    out.gl_Position = _34._m0 * float4(_166, 1.0);
    out.gl_Position.y = -out.gl_Position.y;
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

