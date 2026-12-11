// Generated from weather_precip.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: a898bd8c015bc570
// glsl-fnv1a64: 832c22ebc2da5ccf

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct fragment_main_out
{
    float4 m_51 [[color(0)]];
};

struct fragment_main_in
{
    float2 m_26 [[user(locn0)]];
    float4 m_53 [[user(locn1)]];
    float m_11 [[user(locn2)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]])
{
    fragment_main_out out = {};
    do
    {
        int _15 = int(in.m_11 + 0.5);
        if (_15 == 5)
        {
            float _35 = (-in.m_26.x) * in.m_26.x;
            out.m_51 = float4(in.m_53.xyz * (exp(_35 * 9.0) + (0.3499999940395355224609375 * exp(_35 * 1.5))), 0.0);
            break;
        }
        float _159;
        if ((_15 == 0) || (_15 == 2))
        {
            _159 = ((1.0 - (in.m_26.x * in.m_26.x)) * smoothstep(0.0, 0.25, in.m_26.y)) * smoothstep(1.0, 0.60000002384185791015625, in.m_26.y);
        }
        else
        {
            float _160;
            if (_15 == 4)
            {
                _160 = exp(-powr((length(in.m_26) - 0.699999988079071044921875) * 7.142857074737548828125, 2.0));
            }
            else
            {
                _160 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, length(in.m_26));
            }
            _159 = _160;
        }
        float _123 = _159 * in.m_53.w;
        if (_123 <= 0.00200000009499490261077880859375)
        {
            discard_fragment();
        }
        if (_15 == 6)
        {
            out.m_51 = float4(in.m_53.xyz * _123, 0.0);
            break;
        }
        out.m_51 = float4(in.m_53.xyz * _123, _123);
        break;
    } while(false);
    return out;
}

