// Generated from weather_occlusion.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 4e072a6332d58fab
// glsl-fnv1a64: c9fb9623e63bbec1

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _21
{
    int4 _m0;
};

struct _48
{
    float _m0[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(8u, 8u, 1u);

kernel void compute_main(constant _21& _23 [[buffer(16)]], device _48& _50 [[buffer(20)]], texture2d<float> _60 [[texture(1)]], sampler _64 [[sampler(1)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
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
        _50._m0[(_17.y * _23._m0.x) + _31] = _60.read(uint2(_17), 0).x;
        break;
    } while(false);
}

