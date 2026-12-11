// Generated from gpu_cull_hiz.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 87aa03ccae20c338
// glsl-fnv1a64: b1937141241007f1

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _16
{
    int4 _m0;
    int4 _m1;
};

struct _55
{
    float _m0[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(8u, 8u, 1u);

kernel void compute_main(constant _16& _18 [[buffer(16)]], device _55& _57 [[buffer(20)]], texture2d<float> _39 [[texture(1)]], sampler _43 [[sampler(1)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    do
    {
        int2 _84 = int2(gl_GlobalInvocationID.xy);
        int _86 = _84.x;
        bool _89 = _86 >= _18._m1.x;
        bool _98;
        if (!_89)
        {
            _98 = _84.y >= _18._m1.y;
        }
        else
        {
            _98 = _89;
        }
        if (_98)
        {
            break;
        }
        int2 _189;
        bool _193;
        int2 _106 = _84 * int2(2);
        float _347;
        do
        {
            _189 = _18._m0.xy - int2(1);
            int2 _190 = min(_106, _189);
            _193 = _18._m0.w == 1;
            if (_193)
            {
                _347 = _39.read(uint2(_190), 0).x;
                break;
            }
            _347 = _57._m0[(_18._m0.z + (_190.y * _18._m0.x)) + _190.x];
            break;
        } while(false);
        float _348;
        do
        {
            int2 _229 = min((_106 + int2(1, 0)), _189);
            if (_193)
            {
                _348 = _39.read(uint2(_229), 0).x;
                break;
            }
            _348 = _57._m0[(_18._m0.z + (_229.y * _18._m0.x)) + _229.x];
            break;
        } while(false);
        float _349;
        do
        {
            int2 _268 = min((_106 + int2(0, 1)), _189);
            if (_193)
            {
                _349 = _39.read(uint2(_268), 0).x;
                break;
            }
            _349 = _57._m0[(_18._m0.z + (_268.y * _18._m0.x)) + _268.x];
            break;
        } while(false);
        float _350;
        do
        {
            int2 _307 = min((_106 + int2(1)), _189);
            if (_193)
            {
                _350 = _39.read(uint2(_307), 0).x;
                break;
            }
            _350 = _57._m0[(_18._m0.z + (_307.y * _18._m0.x)) + _307.x];
            break;
        } while(false);
        float _351;
        if (_18._m1.w == 1)
        {
            _351 = fast::min(fast::min(_347, _348), fast::min(_349, _350));
        }
        else
        {
            _351 = fast::max(fast::max(_347, _348), fast::max(_349, _350));
        }
        _57._m0[(_18._m1.z + (_84.y * _18._m1.x)) + _86] = _351;
        break;
    } while(false);
}

