// Generated from weather_precip.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 5eeef102529b96a2
// glsl-fnv1a64: 08c7cf86d2f3ebd3

#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

struct _78
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float4 _m9;
    float4 _m10[24];
};

constant spvUnsafeArray<float2, 6> _205 = spvUnsafeArray<float2, 6>({ float2(-1.0, 0.0), float2(1.0, 0.0), float2(1.0), float2(-1.0, 0.0), float2(1.0), float2(-1.0, 1.0) });

struct vertex_main_out
{
    float2 m_185 [[user(locn0)]];
    float4 m_182 [[user(locn1)]];
    float m_194 [[user(locn2)]];
    float4 gl_Position [[position]];
};

vertex vertex_main_out vertex_main(constant _78& _80 [[buffer(2)]], texture2d<float> _160 [[texture(1)]], sampler _164 [[sampler(1)]], uint gl_VertexIndex [[vertex_id]], uint gl_InstanceIndex [[instance_id]])
{
    vertex_main_out out = {};
    do
    {
        int _192 = int(_80._m3.w + 0.5);
        out.m_194 = float(_192);
        int _209 = spvSMod(int(gl_VertexIndex), 6);
        uint _217 = uint(int(gl_InstanceIndex));
        if (_192 == 5)
        {
            int _233 = int(gl_InstanceIndex) + 1;
            if (_233 >= int(_80._m8.w))
            {
                out.gl_Position = float4(0.0, 0.0, -2.0, 1.0);
                out.m_182 = float4(0.0);
                out.m_185 = float2(0.0);
                break;
            }
            float3 _268 = mix(_80._m10[int(gl_InstanceIndex)].xyz, _80._m10[_233].xyz, float3(_205[_209].y));
            out.m_185 = _205[_209];
            out.m_182 = float4(_80._m6.xyz, 1.0);
            out.gl_Position = _80._m0 * float4(_268 + ((fast::normalize(cross(_80._m10[_233].xyz - _80._m10[int(gl_InstanceIndex)].xyz, _268 - _80._m2.xyz)) * _205[_209].x) * mix(_80._m10[int(gl_InstanceIndex)].w, _80._m10[_233].w, _205[_209].y)), 1.0);
            out.gl_Position.y = -out.gl_Position.y;
            break;
        }
        uint4 _905 = (uint4(_217) * uint4(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + uint4(0u, 7u, 13u, 23u);
        uint4 _912 = (_905 ^ (_905 >> uint4(int4(16)))) * uint4(2246822519u);
        uint4 _919 = (_912 ^ (_912 >> uint4(int4(13)))) * uint4(3266489917u);
        float4 _930 = float4((_919 ^ (_919 >> uint4(int4(16)))) & uint4(65535u)) * float4(1.525902189314365386962890625e-05);
        uint4 _937 = (uint4(_217 ^ 2654435769u) * uint4(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + uint4(0u, 7u, 13u, 23u);
        uint4 _944 = (_937 ^ (_937 >> uint4(int4(16)))) * uint4(2246822519u);
        uint4 _951 = (_944 ^ (_944 >> uint4(int4(13)))) * uint4(3266489917u);
        float4 _962 = float4((_951 ^ (_951 >> uint4(int4(16)))) & uint4(65535u)) * float4(1.525902189314365386962890625e-05);
        if (_192 == 4)
        {
            float _342 = (_80._m2.w * (2.2000000476837158203125 + (_930.w * 1.39999997615814208984375))) + _930.z;
            float _345 = floor(_342);
            float _349 = _342 - _345;
            uint4 _969 = (uint4((_217 * 7919u) + uint(int(_345) & 16777215)) * uint4(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + uint4(0u, 7u, 13u, 23u);
            uint4 _976 = (_969 ^ (_969 >> uint4(int4(16)))) * uint4(2246822519u);
            uint4 _983 = (_976 ^ (_976 >> uint4(int4(13)))) * uint4(3266489917u);
            float4 _994 = float4((_983 ^ (_983 >> uint4(int4(16)))) & uint4(65535u)) * float4(1.525902189314365386962890625e-05);
            float2 _374 = _80._m2.xz + (((_994.xy * 2.0) - float2(1.0)) * _80._m8.z);
            float _377 = _374.x;
            float _381 = _374.y;
            float _1217;
            do
            {
                float4 _1009 = _80._m1 * float4(_377, _80._m2.y, _381, 1.0);
                bool _1013 = _80._m6.w < 0.5;
                bool _1020;
                if (!_1013)
                {
                    _1020 = _1009.x <= 0.0;
                }
                else
                {
                    _1020 = _1013;
                }
                bool _1027;
                if (!_1020)
                {
                    _1027 = _1009.y <= 0.0;
                }
                else
                {
                    _1027 = _1020;
                }
                bool _1034;
                if (!_1027)
                {
                    _1034 = _1009.x >= 1.0;
                }
                else
                {
                    _1034 = _1027;
                }
                bool _1041;
                if (!_1034)
                {
                    _1041 = _1009.y >= 1.0;
                }
                else
                {
                    _1041 = _1034;
                }
                if (_1041)
                {
                    _1217 = -1.0;
                    break;
                }
                _1217 = _160.read(uint2(clamp(int2(_1009.xy * _80._m7.x), int2(0), int2(int(_80._m7.x) - 1))), 0).x;
                break;
            } while(false);
            if ((_1217 < 0.0) || (_1217 >= 1.0))
            {
                out.gl_Position = float4(0.0, 0.0, -2.0, 1.0);
                out.m_182 = float4(0.0);
                out.m_185 = float2(0.0);
                break;
            }
            float3 _413 = float3(_377, ((_1217 - _80._m7.w) / _80._m7.z) + 0.00999999977648258209228515625, _381);
            float3 _417 = _80._m2.xyz - _413;
            float _432 = (_80._m5.y * (0.4000000059604644775390625 + (_349 * 1.39999997615814208984375))) * (0.699999988079071044921875 + (_994.z * 0.60000002384185791015625));
            out.m_185 = float2(_205[_209].x, (_205[_209].y * 2.0) - 1.0);
            out.m_182 = float4(_80._m6.xyz * _80._m9.xyz, _80._m5.w * ((1.0 - _349) * (1.0 - smoothstep(_80._m8.z * 0.60000002384185791015625, _80._m8.z, length(_417)))));
            out.gl_Position = _80._m0 * float4((_413 + ((fast::normalize(cross(float3(0.0, 1.0, 0.0), _417)) * _205[_209].x) * _432)) + (((float3(0.0, 1.0, 0.0) * (_205[_209].y - 0.1500000059604644775390625)) * _432) * 0.449999988079071044921875), 1.0);
            out.gl_Position.y = -out.gl_Position.y;
            break;
        }
        float4 _1082;
        float3 _521 = _80._m4.xyz * (1.0 + ((_930.w - 0.5) * _80._m8.x));
        float _526 = _962.x;
        float _530 = _962.y;
        float _538 = _962.z;
        float _542 = _962.w;
        float3 _558 = _80._m2.xyz - (_80._m3.xyz * 0.5);
        float3 _575 = _558 + mod((((_930.xyz * _80._m3.xyz) + (_521 * _80._m2.w)) + (float3(sin((_80._m2.w * (1.10000002384185791015625 + _526)) + (_530 * 6.28299999237060546875)), 0.0, cos((_80._m2.w * (0.89999997615814208984375 + _538)) + (_542 * 6.28299999237060546875))) * _80._m5.z)) - _558, _80._m3.xyz);
        float3 _578 = _80._m2.xyz - _575;
        float _581 = length(_578);
        float _615 = ((1.0 - smoothstep(0.64999997615814208984375, 1.0, length(_578.xz) / (fast::min(_80._m3.x, _80._m3.z) * 0.5))) * (1.0 - smoothstep(0.699999988079071044921875, 1.0, abs(_578.y) / (_80._m3.y * 0.5)))) * smoothstep(_80._m9.w * 0.5, _80._m9.w, _581);
        float _1197;
        do
        {
            _1082 = _80._m1 * float4(_575, 1.0);
            bool _1086 = _80._m6.w < 0.5;
            bool _1093;
            if (!_1086)
            {
                _1093 = _1082.x <= 0.0;
            }
            else
            {
                _1093 = _1086;
            }
            bool _1100;
            if (!_1093)
            {
                _1100 = _1082.y <= 0.0;
            }
            else
            {
                _1100 = _1093;
            }
            bool _1107;
            if (!_1100)
            {
                _1107 = _1082.x >= 1.0;
            }
            else
            {
                _1107 = _1100;
            }
            bool _1114;
            if (!_1107)
            {
                _1114 = _1082.y >= 1.0;
            }
            else
            {
                _1114 = _1107;
            }
            if (_1114)
            {
                _1197 = -1.0;
                break;
            }
            _1197 = _160.read(uint2(clamp(int2(_1082.xy * _80._m7.x), int2(0), int2(int(_80._m7.x) - 1))), 0).x;
            break;
        } while(false);
        bool _624 = _1197 >= 0.0;
        bool _634;
        if (_624)
        {
            _634 = _1082.z > (_1197 + _80._m7.y);
        }
        else
        {
            _634 = _624;
        }
        if (_634)
        {
            out.gl_Position = float4(0.0, 0.0, -2.0, 1.0);
            out.m_182 = float4(0.0);
            out.m_185 = float2(0.0);
            break;
        }
        if (_615 <= 0.0)
        {
            out.gl_Position = float4(0.0, 0.0, -2.0, 1.0);
            out.m_182 = float4(0.0);
            out.m_185 = float2(0.0);
            break;
        }
        float3 _652 = _80._m6.xyz * _80._m9.xyz;
        float _657 = _80._m5.w * _615;
        float3 _1208;
        float _1212;
        float3 _1214;
        if ((_192 == 0) || (_192 == 2))
        {
            float3 _669 = _521 * _80._m4.w;
            float _690 = _80._m5.x * (0.800000011920928955078125 + (_526 * 0.4000000059604644775390625));
            float _694 = _581 * 0.00120000005699694156646728515625;
            out.m_185 = _205[_209];
            _1214 = (_575 - (_669 * _205[_209].y)) + ((fast::normalize(cross(_669, _578)) * _205[_209].x) * fast::max(_690, _694));
            _1212 = _657 * fast::min(_690 / _694, 1.0);
            _1208 = _652;
        }
        else
        {
            float3 _719 = _578 / float3(fast::max(_581, 9.9999997473787516355514526367188e-05));
            float3 _723 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _719));
            float _736 = _80._m5.y * (0.550000011920928955078125 + (_526 * 0.89999997615814208984375));
            float _747 = (_80._m2.w * (1.0 + (_530 * 2.0))) + (_538 * 6.28299999237060546875);
            float _754 = (_205[_209].y * 2.0) - 1.0;
            float _760 = cos(_747);
            float _765 = sin(_747);
            bool _781 = _192 == 3;
            float _1204;
            if (_781)
            {
                _1204 = 0.550000011920928955078125 + (0.449999988079071044921875 * abs(sin(_747 * 0.699999988079071044921875)));
            }
            else
            {
                _1204 = 1.0;
            }
            float _812 = _581 * 0.00120000005699694156646728515625;
            float _818 = _657 * fast::min(_736 / _812, 1.0);
            out.m_185 = float2(_205[_209].x, _754);
            bool _844;
            if (_781)
            {
                _844 = _542 < _80._m8.y;
            }
            else
            {
                _844 = _781;
            }
            float3 _1209;
            float _1213;
            if (_844)
            {
                out.m_194 = 6.0;
                _1213 = fast::max(_818, 0.89999997615814208984375 * _615);
                _1209 = float3(4.0, 1.2000000476837158203125, 0.25) * (0.60000002384185791015625 + (0.4000000059604644775390625 * sin((_80._m2.w * 6.0) + (_930.x * 40.0))));
            }
            else
            {
                _1213 = _818;
                _1209 = _652;
            }
            _1214 = _575 + (((_723 * ((_205[_209].x * _760) - (_754 * _765))) + (cross(_719, _723) * (((_205[_209].x * _765) + (_754 * _760)) * _1204))) * fast::max(_736, _812));
            _1212 = _1213;
            _1208 = _1209;
        }
        out.m_182 = float4(_1208, _1212);
        out.gl_Position = _80._m0 * float4(_1214, 1.0);
        out.gl_Position.y = -out.gl_Position.y;
        break;
    } while(false);
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

