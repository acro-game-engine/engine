// Generated from contact_shadows_blur.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: f1fbde7a0098b124
// glsl-fnv1a64: 410b60a74e986858

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _20
{
    int4 _m0;
};

struct _61
{
    uint _m0[1];
};

struct _81
{
    uint _m0[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(8u, 8u, 1u);

kernel void compute_main(constant _20& _22 [[buffer(16)]], device _61& _63 [[buffer(20)]], device _81& _83 [[buffer(21)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    do
    {
        int2 _17 = int2(gl_GlobalInvocationID.xy);
        int _32 = _17.x;
        bool _35 = _32 >= _22._m0.x;
        bool _45;
        if (!_35)
        {
            _45 = _17.y >= _22._m0.y;
        }
        else
        {
            _45 = _35;
        }
        if (_45)
        {
            break;
        }
        int _57 = (_17.y * _22._m0.x) + _32;
        uint _67 = _63._m0[_57];
        uint _73 = _67 & 4294967040u;
        float _74 = as_type<float>(_73);
        if (_74 > 1000000015047466219876688855040.0)
        {
            _83._m0[_57] = _67;
            break;
        }
        float _93 = (0.004999999888241291046142578125 * _74) + 0.001000000047497451305389404296875;
        float _104 = fast::max(float(_22._m0.z) * 0.5, 0.5);
        int2 _115 = select(int2(0, 1), int2(1, 0), bool2(_22._m0.w == 0));
        int _121 = -_22._m0.z;
        float _256;
        float _257;
        _257 = 0.0;
        _256 = 0.0;
        float _268;
        float _269;
        for (int _255 = _121; _255 <= _22._m0.z; _257 = _269, _256 = _268, _255++)
        {
            int2 _136 = _17 + (_115 * int2(_255));
            int _138 = _136.x;
            bool _139 = _138 < 0;
            bool _146;
            if (!_139)
            {
                _146 = _136.y < 0;
            }
            else
            {
                _146 = _139;
            }
            bool _155;
            if (!_146)
            {
                _155 = _138 >= _22._m0.x;
            }
            else
            {
                _155 = _146;
            }
            bool _164;
            if (!_155)
            {
                _164 = _136.y >= _22._m0.y;
            }
            else
            {
                _164 = _155;
            }
            if (_164)
            {
                _269 = _257;
                _268 = _256;
                continue;
            }
            int _176 = (_136.y * _22._m0.x) + _138;
            if (abs(as_type<float>(_63._m0[_176] & 4294967040u) - _74) > _93)
            {
                _269 = _257;
                _268 = _256;
                continue;
            }
            float _201 = exp(((-0.5) * float(_255 * _255)) / (_104 * _104));
            _269 = _257 + _201;
            _268 = _256 + (_201 * float(_63._m0[_176] & 255u));
        }
        _83._m0[_57] = _73 | uint(fast::clamp(_256 / fast::max(_257, 9.9999999747524270787835121154785e-07), 0.0, 255.0) + 0.5);
        break;
    } while(false);
}

