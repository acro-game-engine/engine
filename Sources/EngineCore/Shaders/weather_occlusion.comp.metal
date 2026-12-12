// Generated from weather_occlusion.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: be9c3c8741c7b01f
// glsl-fnv1a64: 50b0590aae96b94b

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _21
{
    int4 _m0;
};

struct _69
{
    float4x4 _m0;
    float4 _m1;
    float4 _m2;
    float4x4 _m3[16];
    float4 _m4[16];
};

struct _291
{
    float _m0[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(8u, 8u, 1u);

kernel void compute_main(constant _69& _71 [[buffer(2)]], constant _21& _23 [[buffer(16)]], device _291& _293 [[buffer(20)]], texture2d<float> _51 [[texture(1)]], sampler _55 [[sampler(1)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    do
    {
        int2 _17 = int2(gl_GlobalInvocationID.xy);
        int _31 = _17.x;
        bool _33 = _31 >= _23._m0.x;
        bool _42;
        if (!_33)
        {
            _42 = _17.y >= _23._m0.x;
        }
        else
        {
            _42 = _33;
        }
        if (_42)
        {
            break;
        }
        float4 _62 = _51.read(uint2(_17), 0);
        float _63 = _62.x;
        int _78 = int(_71._m2.x + 0.5);
        float _320;
        if (_78 > 0)
        {
            float4 _104 = _71._m0 * float4((float2(_17) + float2(0.5)) / float2(float(_23._m0.x)), 0.5, 1.0);
            float3 _114 = _104.xyz / float3(_104.w);
            float _321;
            _321 = _63;
            float _341;
            for (int _319 = 0; _319 < _78; _321 = _341, _319++)
            {
                float _133 = _114.x;
                float _137 = _114.z;
                float3 _140 = (_71._m3[_319] * float4(_133, 0.0, _137, 1.0)).xyz;
                float3 _130 = _140;
                float3 _141 = _71._m3[_319][1].xyz;
                float _326;
                if (_71._m4[_319].x < 0.5)
                {
                    bool _323;
                    float _324;
                    float _325;
                    _325 = 1000000015047466219876688855040.0;
                    _324 = -1000000015047466219876688855040.0;
                    _323 = true;
                    bool _342;
                    float _344;
                    float _346;
                    for (int _322 = 0; _322 < 3; _325 = _346, _324 = _344, _323 = _342, _322++)
                    {
                        if (abs(_141[_322]) < 9.9999999392252902907785028219223e-09)
                        {
                            _346 = _325;
                            _344 = _324;
                            _342 = (abs(_130[_322]) > 1.0) ? false : _323;
                        }
                        else
                        {
                            float _195 = ((-1.0) - _130[_322]) / _141[_322];
                            float _204 = (1.0 - _130[_322]) / _141[_322];
                            _346 = fast::min(_325, fast::max(_195, _204));
                            _344 = fast::max(_324, fast::min(_195, _204));
                            _342 = _323;
                        }
                    }
                    _326 = (_323 && (_324 <= _325)) ? _325 : (-1000000015047466219876688855040.0);
                }
                else
                {
                    float _229 = dot(_71._m3[_319][1].xyz, _71._m3[_319][1].xyz);
                    float _234 = dot(_140, _71._m3[_319][1].xyz);
                    float _250 = (4.0 * (_234 * _234)) - ((4.0 * _229) * (dot(_140, _140) - 1.0));
                    float _329;
                    if ((_229 > 9.9999999600419720025001879548654e-13) && (_250 >= 0.0))
                    {
                        _329 = ((_234 * (-2.0)) + sqrt(_250)) / (2.0 * _229);
                    }
                    else
                    {
                        _329 = -1000000015047466219876688855040.0;
                    }
                    _326 = _329;
                }
                if (_326 > (-100000001504746621987668885504.0))
                {
                    _341 = fast::min(_321, dot(_71._m1.xyz, float3(_133, _326, _137)) + _71._m1.w);
                }
                else
                {
                    _341 = _321;
                }
            }
            _320 = _321;
        }
        else
        {
            _320 = _63;
        }
        _293._m0[(_17.y * _23._m0.x) + _31] = _320;
        break;
    } while(false);
}

