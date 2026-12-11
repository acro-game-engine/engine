// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7a5d5df68356b7d3
// glsl-fnv1a64: 3f9e411b55f032e3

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

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _349
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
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
    float4x4 _m14[4];
    float4x4 _m15[8];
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
    float4 _m26[8];
    float4 _m27[4];
    float4 _m28[4];
    float4 _m29;
    float4x4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float4 _m34;
};

struct _1474
{
    uint _m0[1];
};

struct _1792
{
    uint4 _m0[1];
};

struct _3386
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

struct _4067
{
    float4 _m0[1024];
};

struct _4101
{
    float4 _m0[1024];
};

struct _4109
{
    float4 _m0[1024];
};

struct _4202
{
    uint4 _m0[1024];
};

struct _4223
{
    uint4 _m0[1024];
};

constant float3 _24443 = {};
constant float2 _24481 = {};
constant float4 _24496 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1865 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3100 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5744 [[color(0)]];
    float2 m_5752 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4076 [[user(locn0)]];
    float3 m_3457 [[user(locn1)]];
    float2 m_4442 [[user(locn2)]];
    float4 m_4475 [[user(locn3)]];
    float3 m_3490 [[user(locn4)]];
    float4 m_4808 [[user(locn5)]];
    float4 m_5753 [[user(locn6)]];
    float4 m_5754 [[user(locn7)]];
    float4 m_3462 [[user(locn8)]];
    float3 m_3596 [[user(locn11)]];
    float3 m_3598 [[user(locn12)]];
    float3 m_3600 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3386& _3388 [[buffer(2)]], constant _4067& _4069 [[buffer(3)]], constant _4101& _4103 [[buffer(4)]], constant _4109& _4111 [[buffer(5)]], constant _4202& _4204 [[buffer(6)]], constant _4223& _4225 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1792& _1794 [[buffer(21)]], const device _1474& _1476 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4466 [[texture(1)]], texture2d<float> _4887 [[texture(2)]], texture2d<float> _3852 [[texture(3)]], texture2d<float> _4389 [[texture(4)]], texture2d<float> _5597 [[texture(5)]], texture2d<float> _3043 [[texture(6)]], texture2d<float> _3144 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3045 [[sampler(1)]], sampler _3146 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4456 = float2(dot(_3388._m2.xy, in.m_4442) + _3388._m2.z, dot(_3388._m3.xy, in.m_4442) + _3388._m3.z);
    bool _4460 = _3388._m7.x > 0.0;
    float4 _24412;
    float3 _24430;
    float3 _24450;
    float2 _24469;
    float4 _24488;
    float2 _24513;
    float4 _24533;
    float2 _24560;
    float4 _24582;
    if (_4460)
    {
        float3 _5869 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * fast::normalize(in.m_3457));
        float3 _5875 = fast::max(abs(_5869) - float3(0.5), float3(0.0));
        float3 _5878 = _5875 * _5875;
        float3 _5890 = _5878 / float3(fast::max((_5878.x + _5878.y) + _5878.z, 9.9999999392252902907785028219223e-09));
        float3 _5893 = in.m_3490 * _3388._m7.x;
        float3 _5895 = dfdx(in.m_3490);
        float3 _5897 = _5895 * _3388._m7.x;
        float3 _5899 = dfdy(in.m_3490);
        float3 _5901 = _5899 * _3388._m7.x;
        bool _5960 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float2 _24400;
        if (_5960)
        {
            _24400 = _5893.yz;
        }
        else
        {
            _24400 = float2(_5893.z, -_5893.y);
        }
        float2 _5909 = _24400 + _3388._m7.zw;
        bool _5977 = _3388._m7.y > 1.5;
        float2 _24401;
        if (_5977)
        {
            _24401 = _5893.zx;
        }
        else
        {
            _24401 = _5893.xz;
        }
        float2 _5914 = _24401 + _3388._m7.zw;
        float2 _24402;
        if (_5960)
        {
            _24402 = _5893.yx;
        }
        else
        {
            _24402 = float2(_5893.x, -_5893.y);
        }
        float2 _5919 = _24402 + _3388._m7.zw;
        float2 _24403;
        if (_5960)
        {
            _24403 = _5897.yz;
        }
        else
        {
            _24403 = float2(_5897.z, -_5897.y);
        }
        float2 _24404;
        if (_5960)
        {
            _24404 = _5901.yz;
        }
        else
        {
            _24404 = float2(_5901.z, -_5901.y);
        }
        float4 _5930 = float4(_24403, _24404);
        float2 _24405;
        if (_5977)
        {
            _24405 = _5897.zx;
        }
        else
        {
            _24405 = _5897.xz;
        }
        float2 _24406;
        if (_5977)
        {
            _24406 = _5901.zx;
        }
        else
        {
            _24406 = _5901.xz;
        }
        float4 _5941 = float4(_24405, _24406);
        float2 _24407;
        if (_5960)
        {
            _24407 = _5897.yx;
        }
        else
        {
            _24407 = float2(_5897.x, -_5897.y);
        }
        float2 _24408;
        if (_5960)
        {
            _24408 = _5901.yx;
        }
        else
        {
            _24408 = float2(_5901.x, -_5901.y);
        }
        float4 _5952 = float4(_24407, _24408);
        float _6116 = _5890.x;
        float4 _24409;
        if (_6116 > 0.0)
        {
            _24409 = _4466.sample(_3045, _5909, gradient2d(_5930.xy, _5930.zw)) * _6116;
        }
        else
        {
            _24409 = float4(0.0);
        }
        float _6135 = _5890.y;
        float4 _24410;
        if (_6135 > 0.0)
        {
            _24410 = _24409 + (_4466.sample(_3045, _5914, gradient2d(_5941.xy, _5941.zw)) * _6135);
        }
        else
        {
            _24410 = _24409;
        }
        float _6154 = _5890.z;
        float4 _24411;
        if (_6154 > 0.0)
        {
            _24411 = _24410 + (_4466.sample(_3045, _5919, gradient2d(_5952.xy, _5952.zw)) * _6154);
        }
        else
        {
            _24411 = _24410;
        }
        _24582 = _5952;
        _24560 = _5919;
        _24533 = _5941;
        _24513 = _5914;
        _24488 = _5930;
        _24469 = _5909;
        _24450 = _5890;
        _24430 = _5869;
        _24412 = _24411;
    }
    else
    {
        _24582 = _24496;
        _24560 = _24481;
        _24533 = _24496;
        _24513 = _24481;
        _24488 = _24496;
        _24469 = _24481;
        _24450 = _24443;
        _24430 = _24443;
        _24412 = _4466.sample(_3045, _4456);
    }
    float3 _4484 = (in.m_4475.xyz * _3388._m0.xyz) * _24412.xyz;
    if ((_3388._m0.w * _24412.w) < _3388._m6.x)
    {
        discard_fragment();
    }
    float3 _24415;
    if (_3388._m1.x > 0.5)
    {
        float2 _4518 = floor(in.m_4076.xz * float2(0.5));
        _24415 = _4484 * ((mod(abs(_4518.x + _4518.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24415 = _4484;
    }
    float3 _24787;
    float _25376;
    float2 _25450;
    if (_3388._m3.w > 0.5)
    {
        float3 _6231;
        float2 _6238;
        float _24413;
        do
        {
            float3 _6202 = float4(_3388._m2.w, _3388._m3.w, 0.0, 0.0).xyy;
            float3 _6205 = floor(_6202 * float3(1.52587890625e-05));
            float3 _6210 = _6202 - (_6205 * 65536.0);
            float3 _6213 = floor(_6210 * float3(0.00390625));
            float3 _6221 = _6210 - (_6213 * 256.0);
            _6231 = (float3(_6221.x, _6213.x, _6205.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6238 = float2(_6221.y, _6213.y) * float2(0.0039215688593685626983642578125);
            float _6241 = _6205.y - 128.0;
            float _6247 = floor(_6241 * 0.03125) * 0.3333333432674407958984375;
            float3 _6253 = fast::normalize(in.m_3457);
            float _6257 = dot(_6253, in.m_3462.xyz);
            float _6269 = (_6257 / fast::max(length(in.m_3462.xyz - (_6253 * _6257)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6269) < (-2.0))
            {
                _24413 = 0.0;
                break;
            }
            float3 _6277 = in.m_3490 * (4.0 * exp2(mod(_6241, 32.0) * 0.3333333432674407958984375));
            float3 _6321 = floor(_6277);
            float3 _6324 = _6277 - _6321;
            float3 _6332 = (_6324 * _6324) * (float3(3.0) - (_6324 * 2.0));
            uint3 _6399 = uint3(int3(_6321));
            uint _6412 = (((_6399.x * 1597334677u) ^ (_6399.y * 3812015801u)) ^ (_6399.z * 2798796415u)) * 1597334677u;
            uint3 _6427 = uint3(int3(_6321 + float3(1.0, 0.0, 0.0)));
            uint _6440 = (((_6427.x * 1597334677u) ^ (_6427.y * 3812015801u)) ^ (_6427.z * 2798796415u)) * 1597334677u;
            float _6341 = _6332.x;
            uint3 _6455 = uint3(int3(_6321 + float3(0.0, 1.0, 0.0)));
            uint _6468 = (((_6455.x * 1597334677u) ^ (_6455.y * 3812015801u)) ^ (_6455.z * 2798796415u)) * 1597334677u;
            uint3 _6483 = uint3(int3(_6321 + float3(1.0, 1.0, 0.0)));
            uint _6496 = (((_6483.x * 1597334677u) ^ (_6483.y * 3812015801u)) ^ (_6483.z * 2798796415u)) * 1597334677u;
            float _6357 = _6332.y;
            uint3 _6511 = uint3(int3(_6321 + float3(0.0, 0.0, 1.0)));
            uint _6524 = (((_6511.x * 1597334677u) ^ (_6511.y * 3812015801u)) ^ (_6511.z * 2798796415u)) * 1597334677u;
            uint3 _6539 = uint3(int3(_6321 + float3(1.0, 0.0, 1.0)));
            uint _6552 = (((_6539.x * 1597334677u) ^ (_6539.y * 3812015801u)) ^ (_6539.z * 2798796415u)) * 1597334677u;
            uint3 _6567 = uint3(int3(_6321 + float3(0.0, 1.0, 1.0)));
            uint _6580 = (((_6567.x * 1597334677u) ^ (_6567.y * 3812015801u)) ^ (_6567.z * 2798796415u)) * 1597334677u;
            uint3 _6595 = uint3(int3(_6321 + float3(1.0)));
            uint _6608 = (((_6595.x * 1597334677u) ^ (_6595.y * 3812015801u)) ^ (_6595.z * 2798796415u)) * 1597334677u;
            float3 _6283 = (_6277 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6634 = floor(_6283);
            float3 _6637 = _6283 - _6634;
            float3 _6645 = (_6637 * _6637) * (float3(3.0) - (_6637 * 2.0));
            uint3 _6712 = uint3(int3(_6634));
            uint _6725 = (((_6712.x * 1597334677u) ^ (_6712.y * 3812015801u)) ^ (_6712.z * 2798796415u)) * 1597334677u;
            uint3 _6740 = uint3(int3(_6634 + float3(1.0, 0.0, 0.0)));
            uint _6753 = (((_6740.x * 1597334677u) ^ (_6740.y * 3812015801u)) ^ (_6740.z * 2798796415u)) * 1597334677u;
            float _6654 = _6645.x;
            uint3 _6768 = uint3(int3(_6634 + float3(0.0, 1.0, 0.0)));
            uint _6781 = (((_6768.x * 1597334677u) ^ (_6768.y * 3812015801u)) ^ (_6768.z * 2798796415u)) * 1597334677u;
            uint3 _6796 = uint3(int3(_6634 + float3(1.0, 1.0, 0.0)));
            uint _6809 = (((_6796.x * 1597334677u) ^ (_6796.y * 3812015801u)) ^ (_6796.z * 2798796415u)) * 1597334677u;
            float _6670 = _6645.y;
            uint3 _6824 = uint3(int3(_6634 + float3(0.0, 0.0, 1.0)));
            uint _6837 = (((_6824.x * 1597334677u) ^ (_6824.y * 3812015801u)) ^ (_6824.z * 2798796415u)) * 1597334677u;
            uint3 _6852 = uint3(int3(_6634 + float3(1.0, 0.0, 1.0)));
            uint _6865 = (((_6852.x * 1597334677u) ^ (_6852.y * 3812015801u)) ^ (_6852.z * 2798796415u)) * 1597334677u;
            uint3 _6880 = uint3(int3(_6634 + float3(0.0, 1.0, 1.0)));
            uint _6893 = (((_6880.x * 1597334677u) ^ (_6880.y * 3812015801u)) ^ (_6880.z * 2798796415u)) * 1597334677u;
            uint3 _6908 = uint3(int3(_6634 + float3(1.0)));
            uint _6921 = (((_6908.x * 1597334677u) ^ (_6908.y * 3812015801u)) ^ (_6908.z * 2798796415u)) * 1597334677u;
            float _6288 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6247);
            float _6292 = ((mix(mix(mix(float((_6412 ^ (_6412 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6440 ^ (_6440 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6341), mix(float((_6468 ^ (_6468 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6496 ^ (_6496 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6341), _6357), mix(mix(float((_6524 ^ (_6524 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6552 ^ (_6552 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6341), mix(float((_6580 ^ (_6580 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6608 ^ (_6608 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6341), _6357), _6332.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6725 ^ (_6725 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6753 ^ (_6753 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6654), mix(float((_6781 ^ (_6781 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6809 ^ (_6809 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6654), _6670), mix(mix(float((_6837 ^ (_6837 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6865 ^ (_6865 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6654), mix(float((_6893 ^ (_6893 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6921 ^ (_6921 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6654), _6670), _6645.z) * 0.3499999940395355224609375)) - 0.5;
            _24413 = smoothstep(-_6288, _6288, (_6269 + (-24.450000762939453125)) + (_6292 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6247)));
            break;
        } while(false);
        _25450 = _6238;
        _25376 = _24413;
        _24787 = mix(_24415, (in.m_4475.xyz * _6231) * mix(float3(1.0), _24412.xyz * 2.0, float3(0.5)), float3(_24413));
    }
    else
    {
        _25450 = float2(0.0);
        _25376 = 0.0;
        _24787 = _24415;
    }
    float3 _4560 = fast::normalize(in.m_3457);
    bool _4564 = _3388._m6.w < (-0.5);
    float3 _24419;
    float3 _24427;
    float4 _25259;
    if (_4564)
    {
        float4 _4574 = _4389.sample(_3045, in.m_4442);
        float3 _4584 = in.m_3462.xyz - (_4560 * dot(_4560, in.m_3462.xyz));
        float3 _24418;
        if (dot(_4584, _4584) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4592 = fast::normalize(_4584);
            _24418 = fast::normalize(((_4592 * ((_4574.x * 2.0) - 1.0)) + ((cross(_4560, _4592) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * ((_4574.y * 2.0) - 1.0))) + (_4560 * ((_4574.z * 2.0) - 1.0)));
        }
        else
        {
            _24418 = _4560;
        }
        float3 _24445;
        if (_4460)
        {
            _24445 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * _24418);
        }
        else
        {
            _24445 = _24430;
        }
        _25259 = _4574;
        _24427 = _24445;
        _24419 = _24418;
    }
    else
    {
        _25259 = float4(0.5, 0.5, 1.0, 1.0);
        _24427 = _24430;
        _24419 = _4560;
    }
    bool _4648 = _3388._m6.y > 0.5;
    float3 _24605;
    if (_4648 && _4460)
    {
        bool _6968 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float3 _6971 = sign(_24427 + float3(9.9999999747524270787835121154785e-07));
        float3 _24551;
        if (_24450.x > 0.0)
        {
            bool3 _6977 = bool3(_6968);
            float3 _6978 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6977);
            float3 _6981 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6977);
            float3 _6986 = float3(_6971.x, 0.0, 0.0);
            float4 _7099 = _3852.sample(_3045, _24469, gradient2d(_24488.xy, _24488.zw));
            float3 _24501;
            if (_3388._m6.z > 0.5)
            {
                float2 _24500;
                if (_3388._m6.z > 1.5)
                {
                    _24500 = _7099.xw;
                }
                else
                {
                    _24500 = _7099.xy;
                }
                float2 _7161 = (_24500 * 2.0) - float2(1.0);
                _24501 = float3(_7161, sqrt(fast::clamp(1.0 - dot(_7161, _7161), 0.0, 1.0)));
            }
            else
            {
                _24501 = (_7099.xyz * 2.0) - float3(1.0);
            }
            float2 _7183 = _24501.xy * _3388._m4.z;
            float3 _22944 = _24501;
            _22944.x = _7183.x;
            _22944.y = _7183.y;
            float3 _7111 = float3(dot(_24427, _6978), dot(_24427, _6981), dot(_24427, _6986)) + float3(0.0, 0.0, 1.0);
            float3 _7113 = _22944 * float3(-1.0, -1.0, 1.0);
            float3 _7124 = ((_7111 * dot(_7111, _7113)) / float3(_7111.z)) - _7113;
            _24551 = (((_6978 * _7124.x) + (_6981 * _7124.y)) + (_6986 * _7124.z)) * _24450.x;
        }
        else
        {
            _24551 = float3(0.0);
        }
        float3 _24600;
        if (_24450.y > 0.0)
        {
            bool3 _7002 = bool3(_3388._m7.y > 1.5);
            float3 _7003 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7002);
            float3 _7007 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7002);
            float3 _7012 = float3(0.0, _6971.y, 0.0);
            float4 _7204 = _3852.sample(_3045, _24513, gradient2d(_24533.xy, _24533.zw));
            float3 _24545;
            if (_3388._m6.z > 0.5)
            {
                float2 _24544;
                if (_3388._m6.z > 1.5)
                {
                    _24544 = _7204.xw;
                }
                else
                {
                    _24544 = _7204.xy;
                }
                float2 _7266 = (_24544 * 2.0) - float2(1.0);
                _24545 = float3(_7266, sqrt(fast::clamp(1.0 - dot(_7266, _7266), 0.0, 1.0)));
            }
            else
            {
                _24545 = (_7204.xyz * 2.0) - float3(1.0);
            }
            float2 _7288 = _24545.xy * _3388._m4.z;
            float3 _22955 = _24545;
            _22955.x = _7288.x;
            _22955.y = _7288.y;
            float3 _7216 = float3(dot(_24427, _7003), dot(_24427, _7007), dot(_24427, _7012)) + float3(0.0, 0.0, 1.0);
            float3 _7218 = _22955 * float3(-1.0, -1.0, 1.0);
            float3 _7229 = ((_7216 * dot(_7216, _7218)) / float3(_7216.z)) - _7218;
            _24600 = _24551 + ((((_7003 * _7229.x) + (_7007 * _7229.y)) + (_7012 * _7229.z)) * _24450.y);
        }
        else
        {
            _24600 = _24551;
        }
        float3 _24601;
        if (_24450.z > 0.0)
        {
            bool3 _7027 = bool3(_6968);
            float3 _7028 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7027);
            float3 _7031 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7027);
            float3 _7036 = float3(0.0, 0.0, _6971.z);
            float4 _7309 = _3852.sample(_3045, _24560, gradient2d(_24582.xy, _24582.zw));
            float3 _24594;
            if (_3388._m6.z > 0.5)
            {
                float2 _24593;
                if (_3388._m6.z > 1.5)
                {
                    _24593 = _7309.xw;
                }
                else
                {
                    _24593 = _7309.xy;
                }
                float2 _7371 = (_24593 * 2.0) - float2(1.0);
                _24594 = float3(_7371, sqrt(fast::clamp(1.0 - dot(_7371, _7371), 0.0, 1.0)));
            }
            else
            {
                _24594 = (_7309.xyz * 2.0) - float3(1.0);
            }
            float2 _7393 = _24594.xy * _3388._m4.z;
            float3 _22966 = _24594;
            _22966.x = _7393.x;
            _22966.y = _7393.y;
            float3 _7321 = float3(dot(_24427, _7028), dot(_24427, _7031), dot(_24427, _7036)) + float3(0.0, 0.0, 1.0);
            float3 _7323 = _22966 * float3(-1.0, -1.0, 1.0);
            float3 _7334 = ((_7321 * dot(_7321, _7323)) / float3(_7321.z)) - _7323;
            _24601 = _24600 + ((((_7028 * _7334.x) + (_7031 * _7334.y)) + (_7036 * _7334.z)) * _24450.z);
        }
        else
        {
            _24601 = _24600;
        }
        float3 _7057 = cross(in.m_3596, in.m_3598);
        _24605 = fast::normalize((float3x3(cross(in.m_3598, in.m_3600), cross(in.m_3600, in.m_3596), _7057) * _24601) * ((dot(_7057, in.m_3600) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24606;
        if (_4648)
        {
            float3 _4669 = in.m_3462.xyz - (_24419 * dot(_24419, in.m_3462.xyz));
            float3 _24607;
            if (dot(_4669, _4669) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4677 = fast::normalize(_4669);
                float4 _4692 = _3852.sample(_3045, _4456);
                float3 _24422;
                if (_3388._m6.z > 0.5)
                {
                    float2 _24421;
                    if (_3388._m6.z > 1.5)
                    {
                        _24421 = _4692.xw;
                    }
                    else
                    {
                        _24421 = _4692.xy;
                    }
                    float2 _4713 = (_24421 * 2.0) - float2(1.0);
                    _24422 = float3(_4713, sqrt(fast::clamp(1.0 - dot(_4713, _4713), 0.0, 1.0)));
                }
                else
                {
                    _24422 = (_4692.xyz * 2.0) - float3(1.0);
                }
                float2 _4735 = _24422.xy * _3388._m4.z;
                _24607 = fast::normalize(((_4677 * _4735.x) + ((cross(_24419, _4677) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * _4735.y)) + (_24419 * _24422.z));
            }
            else
            {
                _24607 = _24419;
            }
            _24606 = _24607;
        }
        else
        {
            _24606 = _24419;
        }
        _24605 = _24606;
    }
    bool _4758 = _3388._m5.w > 0.5;
    float _24602;
    if (_4758)
    {
        _24602 = fast::clamp(_3388._m1.z, 0.0, 1.0);
    }
    else
    {
        _24602 = 0.0;
    }
    bool _4776;
    if (_4758)
    {
        _4776 = !gl_FrontFacing;
    }
    else
    {
        _4776 = _4758;
    }
    float3 _24717;
    if (_4776 && (_24602 <= 0.0))
    {
        _24717 = -_24605;
    }
    else
    {
        _24717 = _24605;
    }
    float3 _4788 = fast::normalize(_351._m4.xyz);
    float3 _4794 = _351._m6.xyz - in.m_4076;
    float3 _4795 = fast::normalize(_4794);
    float3 _4800 = fast::normalize(_4788 + _4795);
    float3 _4806 = _4560 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4811 = in.m_4808.x > 0.5;
    float3 _25517;
    float _25569;
    if ((_351._m5.w > 0.5) && _4811)
    {
        float _7435;
        float _24685;
        float3 _24686;
        do
        {
            int _7427 = int(_351._m21.x);
            _7435 = dot(_351._m20.xyz, in.m_4076) + _351._m20.w;
            int _24608;
            _24608 = 0;
            for (;;)
            {
                bool _7441 = _24608 < (_7427 - 1);
                bool _7449;
                if (_7441)
                {
                    _7449 = _7435 > _351._m16[_24608];
                }
                else
                {
                    _7449 = _7441;
                }
                if (_7449)
                {
                    _24608++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7435 > _351._m16[_24608])
            {
                _24686 = float3(1.0);
                _24685 = 1.0;
                break;
            }
            float _7570;
            bool _7571;
            float _7467 = dot(_4806, _4788);
            float _7473 = sqrt(fast::max(1.0 - (_7467 * _7467), 0.0));
            float _24610;
            do
            {
                _7570 = _351._m25.z;
                _7571 = _7570 <= 0.0;
                if (_7571)
                {
                    _24610 = _351._m22.z;
                    break;
                }
                _24610 = fast::max(_351._m25.w * (length(float3(_351._m14[_24608][0].x, _351._m14[_24608][1].x, _351._m14[_24608][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24628;
            do
            {
                float4 _7628 = _351._m14[_24608] * float4(in.m_4076 + (_4806 * (_351._m18[_24608] * (1.0 + (_24610 * _7473)))), 1.0);
                float _7631 = _7628.x;
                bool _7632 = _7631 < 0.0;
                bool _7639;
                if (!_7632)
                {
                    _7639 = _7631 > 1.0;
                }
                else
                {
                    _7639 = _7632;
                }
                bool _7646;
                if (!_7639)
                {
                    _7646 = _7628.y < 0.0;
                }
                else
                {
                    _7646 = _7639;
                }
                bool _7653;
                if (!_7646)
                {
                    _7653 = _7628.y > 1.0;
                }
                else
                {
                    _7653 = _7646;
                }
                if (_7653)
                {
                    _24628 = 1.0;
                    break;
                }
                float2 _7666 = float2(float(_24608 & 1), float(_24608 >> 1)) * _351._m23.xy;
                float _7673 = fast::min(_7628.z, 1.0) - _351._m19[_24608];
                float2 _7696 = _7666 + (_7628.xy * _351._m23.xy);
                float2 _7709 = _351._m22.xy * 0.5;
                float4 _7722 = float4(_7666 + _7709, (_7666 + _351._m23.xy) - _7709);
                float _24626;
                do
                {
                    int _7739 = int(_7570);
                    if (_7739 > 0)
                    {
                        float2 _7773 = _351._m22.xy * _24610;
                        float _7775 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7783 = 1.0 / float(_7739);
                        float _24624;
                        float _24625;
                        float2 _24627;
                        _24627 = float2(cos(_7775), sin(_7775));
                        _24625 = 0.0;
                        _24624 = 0.0;
                        for (int _24623 = 0; _24623 < _7739; )
                        {
                            float _7794 = (float(_24623) + 0.5) * _7783;
                            float _7801 = 1.0 - (0.5 * _7794);
                            float2 _7811 = fast::clamp(_7696 + ((_24627 * sqrt(_7794)) * _7773), _7722.xy, _7722.zw);
                            _24627 = float2((_24627.x * (-0.7373688220977783203125)) - (_24627.y * 0.675490319728851318359375), (_24627.x * 0.675490319728851318359375) + (_24627.y * (-0.7373688220977783203125)));
                            _24625 += _7801;
                            _24624 += (_7801 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7811, _7673).xy, _7673));
                            _24623++;
                            continue;
                        }
                        _24626 = _24624 / _24625;
                        break;
                    }
                    float _24622;
                    do
                    {
                        int _7887 = int(_351._m22.z);
                        if (_7887 <= 0)
                        {
                            _24622 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7696, _7722.xy, _7722.zw), _7673).xy, _7673);
                            break;
                        }
                        float2 _7910 = (_7696 / _351._m22.xy) + float2(0.5);
                        float2 _7911 = floor(_7910);
                        float2 _7916 = _7910 - _7911;
                        float2 _7919 = _7911 - float2(0.5);
                        bool _7923 = _7887 == 1;
                        spvUnsafeArray<float2, 3> _7871;
                        spvUnsafeArray<float2, 3> _7872;
                        if (_7923)
                        {
                            float2 _7926 = _7916 * 2.0;
                            _7871[0] = float2(3.0) - _7926;
                            _7871[1] = float2(1.0) + _7926;
                            _7872[0] = ((float2(2.0) - _7916) / _7871[0]) - float2(1.0);
                            _7872[1] = (_7916 / _7871[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7953 = _7916 * 3.0;
                            _7871[0] = float2(4.0) - _7953;
                            _7871[1] = float2(7.0);
                            _7871[2] = float2(1.0) + _7953;
                            _7872[0] = ((float2(3.0) - (_7916 * 2.0)) / _7871[0]) - float2(2.0);
                            _7872[1] = (float2(3.0) + _7916) / _7871[1];
                            _7872[2] = (_7916 / _7871[2]) + float2(2.0);
                        }
                        int _26910 = _7923 ? 2 : 3;
                        int _24612;
                        float _24615;
                        _24615 = 0.0;
                        _24612 = 0;
                        float _24621;
                        for (; _24612 < _26910; _24615 = _24621, _24612++)
                        {
                            _24621 = _24615;
                            for (int _24618 = 0; _24618 < _26910; )
                            {
                                float2 _8015 = fast::clamp(_351._m22.xy * (_7919 + float2(_7872[_24618].x, _7872[_24612].y)), _7722.xy, _7722.zw);
                                _24621 += ((_7871[_24618].x * _7871[_24612].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8015, _7673).xy, _7673));
                                _24618++;
                                continue;
                            }
                        }
                        _24622 = _24615 * (_7923 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24626 = _24622;
                    break;
                } while(false);
                _24628 = _24626;
                break;
            } while(false);
            float3 _24680;
            float _24683;
            if (_7435 > _351._m17[_24608])
            {
                float _7509 = (_7435 - _351._m17[_24608]) / (_351._m16[_24608] - _351._m17[_24608]);
                int _7511 = _24608 + 1;
                float3 _24681;
                float _24684;
                if (_7511 < _7427)
                {
                    float _24639;
                    do
                    {
                        if (_7571)
                        {
                            _24639 = _351._m22.z;
                            break;
                        }
                        _24639 = fast::max(_351._m25.w * (length(float3(_351._m14[_7511][0].x, _351._m14[_7511][1].x, _351._m14[_7511][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24658;
                    do
                    {
                        float4 _8114 = _351._m14[_7511] * float4(in.m_4076 + (_4806 * (_351._m18[_7511] * (1.0 + (_24639 * _7473)))), 1.0);
                        float _8117 = _8114.x;
                        bool _8118 = _8117 < 0.0;
                        bool _8125;
                        if (!_8118)
                        {
                            _8125 = _8117 > 1.0;
                        }
                        else
                        {
                            _8125 = _8118;
                        }
                        bool _8132;
                        if (!_8125)
                        {
                            _8132 = _8114.y < 0.0;
                        }
                        else
                        {
                            _8132 = _8125;
                        }
                        bool _8139;
                        if (!_8132)
                        {
                            _8139 = _8114.y > 1.0;
                        }
                        else
                        {
                            _8139 = _8132;
                        }
                        if (_8139)
                        {
                            _24658 = 1.0;
                            break;
                        }
                        float2 _8152 = float2(float(_7511 & 1), float(_7511 >> 1)) * _351._m23.xy;
                        float _8159 = fast::min(_8114.z, 1.0) - _351._m19[_7511];
                        float2 _8182 = _8152 + (_8114.xy * _351._m23.xy);
                        float2 _8195 = _351._m22.xy * 0.5;
                        float4 _8208 = float4(_8152 + _8195, (_8152 + _351._m23.xy) - _8195);
                        float _24656;
                        do
                        {
                            int _8225 = int(_7570);
                            if (_8225 > 0)
                            {
                                float2 _8259 = _351._m22.xy * _24639;
                                float _8261 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8269 = 1.0 / float(_8225);
                                float _24654;
                                float _24655;
                                float2 _24657;
                                _24657 = float2(cos(_8261), sin(_8261));
                                _24655 = 0.0;
                                _24654 = 0.0;
                                for (int _24653 = 0; _24653 < _8225; )
                                {
                                    float _8280 = (float(_24653) + 0.5) * _8269;
                                    float _8287 = 1.0 - (0.5 * _8280);
                                    float2 _8297 = fast::clamp(_8182 + ((_24657 * sqrt(_8280)) * _8259), _8208.xy, _8208.zw);
                                    _24657 = float2((_24657.x * (-0.7373688220977783203125)) - (_24657.y * 0.675490319728851318359375), (_24657.x * 0.675490319728851318359375) + (_24657.y * (-0.7373688220977783203125)));
                                    _24655 += _8287;
                                    _24654 += (_8287 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8297, _8159).xy, _8159));
                                    _24653++;
                                    continue;
                                }
                                _24656 = _24654 / _24655;
                                break;
                            }
                            float _24652;
                            do
                            {
                                int _8373 = int(_351._m22.z);
                                if (_8373 <= 0)
                                {
                                    _24652 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8182, _8208.xy, _8208.zw), _8159).xy, _8159);
                                    break;
                                }
                                float2 _8396 = (_8182 / _351._m22.xy) + float2(0.5);
                                float2 _8397 = floor(_8396);
                                float2 _8402 = _8396 - _8397;
                                float2 _8405 = _8397 - float2(0.5);
                                bool _8409 = _8373 == 1;
                                spvUnsafeArray<float2, 3> _8357;
                                spvUnsafeArray<float2, 3> _8358;
                                if (_8409)
                                {
                                    float2 _8412 = _8402 * 2.0;
                                    _8357[0] = float2(3.0) - _8412;
                                    _8357[1] = float2(1.0) + _8412;
                                    _8358[0] = ((float2(2.0) - _8402) / _8357[0]) - float2(1.0);
                                    _8358[1] = (_8402 / _8357[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8439 = _8402 * 3.0;
                                    _8357[0] = float2(4.0) - _8439;
                                    _8357[1] = float2(7.0);
                                    _8357[2] = float2(1.0) + _8439;
                                    _8358[0] = ((float2(3.0) - (_8402 * 2.0)) / _8357[0]) - float2(2.0);
                                    _8358[1] = (float2(3.0) + _8402) / _8357[1];
                                    _8358[2] = (_8402 / _8357[2]) + float2(2.0);
                                }
                                int _26912 = _8409 ? 2 : 3;
                                int _24642;
                                float _24645;
                                _24645 = 0.0;
                                _24642 = 0;
                                float _24651;
                                for (; _24642 < _26912; _24645 = _24651, _24642++)
                                {
                                    _24651 = _24645;
                                    for (int _24648 = 0; _24648 < _26912; )
                                    {
                                        float2 _8501 = fast::clamp(_351._m22.xy * (_8405 + float2(_8358[_24648].x, _8358[_24642].y)), _8208.xy, _8208.zw);
                                        _24651 += ((_8357[_24648].x * _8357[_24642].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8501, _8159).xy, _8159));
                                        _24648++;
                                        continue;
                                    }
                                }
                                _24652 = _24645 * (_8409 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24656 = _24652;
                            break;
                        } while(false);
                        _24658 = _24656;
                        break;
                    } while(false);
                    _24684 = mix(_24628, _24658, _7509);
                    _24681 = mix(_955[_24608], _955[_7511], float3(_7509));
                }
                else
                {
                    _24684 = mix(_24628, 1.0, _7509);
                    _24681 = _955[_24608];
                }
                _24683 = _24684;
                _24680 = _24681;
            }
            else
            {
                _24683 = _24628;
                _24680 = _955[_24608];
            }
            _24686 = select(float3(1.0), _24680, bool3(_351._m22.w > 0.5));
            _24685 = _24683;
            break;
        } while(false);
        float _25570;
        if (_24685 > 0.0)
        {
            float _24766;
            do
            {
                float _8562 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24717, _4788));
                if ((_351._m21.y < 0.5) || (_8562 <= 0.0))
                {
                    _24766 = 1.0;
                    break;
                }
                int _8573 = int(_351._m24.w);
                int2 _8576 = int2(gl_FragCoord.xy);
                float2 _8583 = float2(_8576) / float2(float(1 << _8573));
                int2 _8587 = _8576 >> int2(_8573);
                int _8590 = int(_351._m21.y);
                float _8601 = (0.004999999888241291046142578125 * _7435) + 0.001000000047497451305389404296875;
                float _8603 = 0.100000001490116119384765625 * _7435;
                float _24744;
                float _24745;
                float _24746;
                _24746 = 0.0;
                _24745 = 255.0;
                _24744 = 0.0;
                float _24752;
                float _24757;
                float _24761;
                float _26724;
                int _24743 = -1;
                float _24753 = _8603;
                for (; _24743 <= 1; _24746 = _24757, _24745 = _26724, _24744 = _24761, _24743++, _24753 = _24752)
                {
                    _24761 = _24744;
                    _24757 = _24746;
                    _24752 = _24753;
                    _26724 = _24745;
                    float _26725;
                    float _26733;
                    float _26735;
                    float _26736;
                    for (int _24748 = -1; _24748 <= 1; _24761 = _26736, _24757 = _26735, _24752 = _26733, _24748++, _26724 = _26725)
                    {
                        int2 _8618 = _8587 + int2(_24748, _24743);
                        int _8620 = _8618.x;
                        bool _8621 = _8620 < 0;
                        bool _8628;
                        if (!_8621)
                        {
                            _8628 = _8618.y < 0;
                        }
                        else
                        {
                            _8628 = _8621;
                        }
                        bool _8636;
                        if (!_8628)
                        {
                            _8636 = _8620 >= _8590;
                        }
                        else
                        {
                            _8636 = _8628;
                        }
                        if (_8636)
                        {
                            _26736 = _24761;
                            _26735 = _24757;
                            _26733 = _24752;
                            _26725 = _26724;
                            continue;
                        }
                        float2 _8645 = fast::max(float2(1.5) - abs(_8583 - float2(_8618)), float2(0.0));
                        float _8650 = _8645.x * _8645.y;
                        int _8657 = (_8618.y * _8590) + _8620;
                        float _8665 = abs(as_type<float>(_1476._m0[_8657] & 4294967040u) - _7435);
                        bool _8668 = _8665 < _24752;
                        float _26728;
                        if (_8668)
                        {
                            _26728 = float(_1476._m0[_8657] & 255u);
                        }
                        else
                        {
                            _26728 = _26724;
                        }
                        float _26915 = _8668 ? _8665 : _24752;
                        if ((_8650 <= 0.0) || (_8665 > _8601))
                        {
                            _26736 = _24761;
                            _26735 = _24757;
                            _26733 = _26915;
                            _26725 = _26728;
                            continue;
                        }
                        _26736 = _24761 + _8650;
                        _26735 = _24757 + (_8650 * float(_1476._m0[_8657] & 255u));
                        _26733 = _26915;
                        _26725 = _26728;
                    }
                }
                float _24747;
                if (_24744 > 0.0)
                {
                    _24747 = _24746 / (255.0 * _24744);
                }
                else
                {
                    _24747 = _24745 * 0.0039215688593685626983642578125;
                }
                _24766 = mix(1.0, _24747, _8562);
                break;
            } while(false);
            _25570 = _24685 * _24766;
        }
        else
        {
            _25570 = _24685;
        }
        _25569 = _25570;
        _25517 = _24787 * _24686;
    }
    else
    {
        _25569 = 1.0;
        _25517 = _24787;
    }
    float3 _4850 = _351._m5.xyz * _351._m4.w;
    bool _4854 = _3388._m6.w > 0.5;
    float _25206;
    if (_4854)
    {
        _25206 = 1.0;
    }
    else
    {
        float4 _25205;
        if (_4460)
        {
            float4 _25099;
            if (_24450.x > 0.0)
            {
                _25099 = _4389.sample(_3045, _24469, gradient2d(_24488.xy, _24488.zw)) * _24450.x;
            }
            else
            {
                _25099 = float4(0.0);
            }
            float4 _25203;
            if (_24450.y > 0.0)
            {
                _25203 = _25099 + (_4389.sample(_3045, _24513, gradient2d(_24533.xy, _24533.zw)) * _24450.y);
            }
            else
            {
                _25203 = _25099;
            }
            float4 _25204;
            if (_24450.z > 0.0)
            {
                _25204 = _25203 + (_4389.sample(_3045, _24560, gradient2d(_24582.xy, _24582.zw)) * _24450.z);
            }
            else
            {
                _25204 = _25203;
            }
            _25205 = _25204;
        }
        else
        {
            _25205 = _4389.sample(_3045, _4456);
        }
        _25206 = 1.0 + (_3388._m4.w * (_25205.x - 1.0));
    }
    float _25313;
    if (_4564)
    {
        float4 _25245;
        if (_4460)
        {
            float4 _25231;
            if (_24450.x > 0.0)
            {
                _25231 = _4887.sample(_3045, _24469, gradient2d(_24488.xy, _24488.zw)) * _24450.x;
            }
            else
            {
                _25231 = float4(0.0);
            }
            float4 _25243;
            if (_24450.y > 0.0)
            {
                _25243 = _25231 + (_4887.sample(_3045, _24513, gradient2d(_24533.xy, _24533.zw)) * _24450.y);
            }
            else
            {
                _25243 = _25231;
            }
            float4 _25244;
            if (_24450.z > 0.0)
            {
                _25244 = _25243 + (_4887.sample(_3045, _24560, gradient2d(_24582.xy, _24582.zw)) * _24450.z);
            }
            else
            {
                _25244 = _25243;
            }
            _25245 = _25244;
        }
        else
        {
            _25245 = _4887.sample(_3045, _4456);
        }
        _25313 = (1.0 + (_3388._m4.w * (_25245.x - 1.0))) * _25259.w;
    }
    else
    {
        _25313 = _25206;
    }
    float _4906 = abs(in.m_3462.w);
    float _25672;
    if (_4906 > 0.0)
    {
        _25672 = _25313 * fast::min(_4906, 1.0);
    }
    else
    {
        _25672 = _25313;
    }
    float3 _26255;
    if (!_4758)
    {
        float _4922 = dot(_24717, _4788);
        bool _4947 = _351._m29.x > 0.5;
        float3 _26230;
        if (_4947)
        {
            float _8897 = (_351._m29.z * _24717.x) - (_351._m29.w * _24717.z);
            float _8910 = (_351._m29.w * _24717.x) + (_351._m29.z * _24717.z);
            float _8928 = 1.09254801273345947265625 * _8897;
            spvUnsafeArray<float, 9> _22843 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24717.y, 0.48860299587249755859375 * _8910, 0.48860299587249755859375 * _8897, _8928 * _24717.y, (1.09254801273345947265625 * _24717.y) * _8910, 0.3153919875621795654296875 * (((3.0 * _8910) * _8910) - 1.0), _8928 * _8910, 0.546274006366729736328125 * ((_8897 * _8897) - (_24717.y * _24717.y)) });
            spvUnsafeArray<float, 9> _8842 = _22843;
            float3 _26229;
            _26229 = float3(0.0);
            for (int _26228 = 0; _26228 < 9; )
            {
                _26229 += (_3043.read(uint2((int2(496, 256) + int2(_26228, 0))), 0).xyz * _8842[_26228]);
                _26228++;
                continue;
            }
            _26230 = fast::max(_26229, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26230 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24717.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4972 = (_25517 * ((_26230 * _25672) + ((_4850 * fast::max(_4922, 0.0)) * _25569))) + ((_4850 * ((powr(fast::max(dot(_24717, _4800), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _4922))) * _25569);
        float3 _26257;
        if (_351._m34.y > 0.5)
        {
            float3 _26241;
            if (_4947)
            {
                float _9043 = (_351._m29.z * _24717.x) - (_351._m29.w * _24717.z);
                float _9056 = (_351._m29.w * _24717.x) + (_351._m29.z * _24717.z);
                float _9074 = 1.09254801273345947265625 * _9043;
                spvUnsafeArray<float, 9> _22824 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24717.y, 0.48860299587249755859375 * _9056, 0.48860299587249755859375 * _9043, _9074 * _24717.y, (1.09254801273345947265625 * _24717.y) * _9056, 0.3153919875621795654296875 * (((3.0 * _9056) * _9056) - 1.0), _9074 * _9056, 0.546274006366729736328125 * ((_9043 * _9043) - (_24717.y * _24717.y)) });
                spvUnsafeArray<float, 9> _8988 = _22824;
                float3 _26240;
                _26240 = float3(0.0);
                for (int _26239 = 0; _26239 < 9; )
                {
                    _26240 += (_3043.read(uint2((int2(496, 256) + int2(_26239, 0))), 0).xyz * _8988[_26239]);
                    _26239++;
                    continue;
                }
                _26241 = fast::max(_26240, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26241 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24717.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9251 = int(_351._m34.y);
            int _9254 = int(_351._m34.x);
            float3 _26247;
            _26247 = _26241;
            float3 _26767;
            for (int _26246 = 0; _26246 < _9251; _26247 = _26767, _26246++)
            {
                int _9266 = 8 * (_9254 + _26246);
                float4 _9475 = as_type<float4>(_1794._m0[_9266 + 3]);
                float4 _9519 = as_type<float4>(_1794._m0[_9266]);
                float4 _9525 = as_type<float4>(_1794._m0[_9266 + 1]);
                float4 _9531 = as_type<float4>(_1794._m0[_9266 + 2]);
                float3 _9493 = _9519.xyz;
                float _9497 = _9519.w;
                float3 _9500 = _9525.xyz;
                float _9504 = _9525.w;
                float3 _9507 = _9531.xyz;
                float _9511 = _9531.w;
                float3 _9513 = float3(dot(_9493, in.m_4076) + _9497, dot(_9500, in.m_4076) + _9504, dot(_9507, in.m_4076) + _9511);
                float3 _9275 = _9475.xyz;
                float _9277 = _9475.w;
                float _26717;
                do
                {
                    float3 _9543 = _9275 - abs(_9513);
                    float _9551 = fast::min(_9543.x, fast::min(_9543.y, _9543.z));
                    if (_9551 <= 0.0)
                    {
                        _26717 = 0.0;
                        break;
                    }
                    if (_9277 <= 0.0)
                    {
                        _26717 = 1.0;
                        break;
                    }
                    float _9563 = fast::min(_9551 / _9277, 1.0);
                    _26717 = (_9563 * _9563) * (3.0 - (2.0 * _9563));
                    break;
                } while(false);
                if (_26717 <= 0.0)
                {
                    _26767 = _26247;
                    continue;
                }
                float3 _9286 = as_type<float4>(_1794._m0[_9266 + 4]).xyz;
                float4 _9584 = as_type<float4>(_1794._m0[_9266 + 5]);
                int _9590 = int(((device uint*)&_1794._m0[_9266 + 6])[0u]);
                float _9600 = dot(_9493, _24717);
                float _9606 = dot(_9500, _24717);
                float _9612 = dot(_9507, _24717);
                float3 _9613 = float3(_9600, _9606, _9612);
                float3 _9306 = (in.m_4076 + (_24717 * _9584.x)) + (_4795 * _9584.y);
                float3 _9325 = fast::clamp((((float3(dot(_9493, _9306) + _9497, dot(_9500, _9306) + _9504, dot(_9507, _9306) + _9511) + _9275) / fast::max(_9275 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9286) - float3(0.5), float3(0.0), _9286 - float3(1.0));
                int3 _9327 = int3(_9286);
                int3 _9334 = min(int3(_9325), max((_9327 - int3(2)), int3(0)));
                float3 _9338 = _9325 - float3(_9334);
                float _9693 = 0.48860299587249755859375 * _9606;
                float _9696 = 0.48860299587249755859375 * _9612;
                float _9699 = 0.48860299587249755859375 * _9600;
                float _9704 = 1.09254801273345947265625 * _9600;
                float _9707 = _9704 * _9606;
                float _9713 = (1.09254801273345947265625 * _9606) * _9612;
                float _9721 = 0.3153919875621795654296875 * (((3.0 * _9612) * _9612) - 1.0);
                float _9727 = _9704 * _9612;
                float _9741 = 0.546274006366729736328125 * ((_9600 * _9600) - (_9606 * _9606));
                int3 _9760 = _9327 - int3(1);
                int3 _9761 = min(_9334, _9760);
                int _9766 = _9327.x;
                int _9770 = _9327.y;
                int _9778 = _9590 + ((_9761.x + (_9766 * (_9761.y + (_9770 * _9761.z)))) * 4);
                float3 _9781 = float3(1.0) - _9338;
                float3 _9799 = (((((float3(_9761) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _9809 = dot(_9799 * rsqrt(fast::max(dot(_9799, _9799), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                float _9812 = _9781.x;
                float _9814 = _9781.y;
                float _9815 = _9812 * _9814;
                float _9817 = _9781.z;
                int _9841 = _9778 + 3;
                float _9827 = ((_9815 * _9817) * ((0.25 * (_9809 * _9809)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_9841])[1u])).y > 0.5);
                int _9871 = _9778 + 1;
                int _9875 = _9778 + 2;
                float2 _9887 = float2(as_type<half2>(_1794._m0[_9778].y));
                float2 _9896 = float2(as_type<half2>(_1794._m0[_9871].x));
                float2 _9905 = float2(as_type<half2>(_1794._m0[_9871].w));
                float2 _9914 = float2(as_type<half2>(_1794._m0[_9875].z));
                float3 _10002 = (((((((float3(float2(as_type<half2>(_1794._m0[_9778].x)), _9887.x) * 0.2820949852466583251953125) + (float3(_9887.y, float2(as_type<half2>(_1794._m0[_9778].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_9778].w)), _9896.x) * _9696)) + (float3(_9896.y, float2(as_type<half2>(_1794._m0[_9871].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_9871].z)), _9905.x) * _9707)) + (float3(_9905.y, float2(as_type<half2>(_1794._m0[_9875].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_9875].y)), _9914.x) * _9721)) + (float3(_9914.y, float2(as_type<half2>(_1794._m0[_9875].w))) * _9727);
                int3 _10030 = min((_9334 + int3(1, 0, 0)), _9760);
                int _10047 = _9590 + ((_10030.x + (_9766 * (_10030.y + (_9770 * _10030.z)))) * 4);
                float3 _10068 = (((((float3(_10030) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _10078 = dot(_10068 * rsqrt(fast::max(dot(_10068, _10068), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                float _10084 = _9338.x * _9814;
                int _10110 = _10047 + 3;
                float _10096 = ((_10084 * _9817) * ((0.25 * (_10078 * _10078)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10110])[1u])).y > 0.5);
                int _10140 = _10047 + 1;
                int _10144 = _10047 + 2;
                float2 _10156 = float2(as_type<half2>(_1794._m0[_10047].y));
                float2 _10165 = float2(as_type<half2>(_1794._m0[_10140].x));
                float2 _10174 = float2(as_type<half2>(_1794._m0[_10140].w));
                float2 _10183 = float2(as_type<half2>(_1794._m0[_10144].z));
                float3 _10271 = (((((((float3(float2(as_type<half2>(_1794._m0[_10047].x)), _10156.x) * 0.2820949852466583251953125) + (float3(_10156.y, float2(as_type<half2>(_1794._m0[_10047].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_10047].w)), _10165.x) * _9696)) + (float3(_10165.y, float2(as_type<half2>(_1794._m0[_10140].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10140].z)), _10174.x) * _9707)) + (float3(_10174.y, float2(as_type<half2>(_1794._m0[_10144].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_10144].y)), _10183.x) * _9721)) + (float3(_10183.y, float2(as_type<half2>(_1794._m0[_10144].w))) * _9727);
                int3 _10299 = min((_9334 + int3(0, 1, 0)), _9760);
                int _10316 = _9590 + ((_10299.x + (_9766 * (_10299.y + (_9770 * _10299.z)))) * 4);
                float3 _10337 = (((((float3(_10299) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _10347 = dot(_10337 * rsqrt(fast::max(dot(_10337, _10337), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                float _10353 = _9812 * _9338.y;
                int _10379 = _10316 + 3;
                float _10365 = ((_10353 * _9817) * ((0.25 * (_10347 * _10347)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10379])[1u])).y > 0.5);
                int _10409 = _10316 + 1;
                int _10413 = _10316 + 2;
                float2 _10425 = float2(as_type<half2>(_1794._m0[_10316].y));
                float2 _10434 = float2(as_type<half2>(_1794._m0[_10409].x));
                float2 _10443 = float2(as_type<half2>(_1794._m0[_10409].w));
                float2 _10452 = float2(as_type<half2>(_1794._m0[_10413].z));
                float3 _10540 = (((((((float3(float2(as_type<half2>(_1794._m0[_10316].x)), _10425.x) * 0.2820949852466583251953125) + (float3(_10425.y, float2(as_type<half2>(_1794._m0[_10316].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_10316].w)), _10434.x) * _9696)) + (float3(_10434.y, float2(as_type<half2>(_1794._m0[_10409].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10409].z)), _10443.x) * _9707)) + (float3(_10443.y, float2(as_type<half2>(_1794._m0[_10413].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_10413].y)), _10452.x) * _9721)) + (float3(_10452.y, float2(as_type<half2>(_1794._m0[_10413].w))) * _9727);
                int3 _10568 = min((_9334 + int3(1, 1, 0)), _9760);
                int _10585 = _9590 + ((_10568.x + (_9766 * (_10568.y + (_9770 * _10568.z)))) * 4);
                float3 _10606 = (((((float3(_10568) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _10616 = dot(_10606 * rsqrt(fast::max(dot(_10606, _10606), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                float _10622 = _9338.x * _9338.y;
                int _10648 = _10585 + 3;
                float _10634 = ((_10622 * _9817) * ((0.25 * (_10616 * _10616)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10648])[1u])).y > 0.5);
                int _10678 = _10585 + 1;
                int _10682 = _10585 + 2;
                float2 _10694 = float2(as_type<half2>(_1794._m0[_10585].y));
                float2 _10703 = float2(as_type<half2>(_1794._m0[_10678].x));
                float2 _10712 = float2(as_type<half2>(_1794._m0[_10678].w));
                float2 _10721 = float2(as_type<half2>(_1794._m0[_10682].z));
                float3 _10809 = (((((((float3(float2(as_type<half2>(_1794._m0[_10585].x)), _10694.x) * 0.2820949852466583251953125) + (float3(_10694.y, float2(as_type<half2>(_1794._m0[_10585].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_10585].w)), _10703.x) * _9696)) + (float3(_10703.y, float2(as_type<half2>(_1794._m0[_10678].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10678].z)), _10712.x) * _9707)) + (float3(_10712.y, float2(as_type<half2>(_1794._m0[_10682].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_10682].y)), _10721.x) * _9721)) + (float3(_10721.y, float2(as_type<half2>(_1794._m0[_10682].w))) * _9727);
                int3 _10837 = min((_9334 + int3(0, 0, 1)), _9760);
                int _10854 = _9590 + ((_10837.x + (_9766 * (_10837.y + (_9770 * _10837.z)))) * 4);
                float3 _10875 = (((((float3(_10837) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _10885 = dot(_10875 * rsqrt(fast::max(dot(_10875, _10875), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                int _10917 = _10854 + 3;
                float _10903 = ((_9815 * _9338.z) * ((0.25 * (_10885 * _10885)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10917])[1u])).y > 0.5);
                int _10947 = _10854 + 1;
                int _10951 = _10854 + 2;
                float2 _10963 = float2(as_type<half2>(_1794._m0[_10854].y));
                float2 _10972 = float2(as_type<half2>(_1794._m0[_10947].x));
                float2 _10981 = float2(as_type<half2>(_1794._m0[_10947].w));
                float2 _10990 = float2(as_type<half2>(_1794._m0[_10951].z));
                float3 _11078 = (((((((float3(float2(as_type<half2>(_1794._m0[_10854].x)), _10963.x) * 0.2820949852466583251953125) + (float3(_10963.y, float2(as_type<half2>(_1794._m0[_10854].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_10854].w)), _10972.x) * _9696)) + (float3(_10972.y, float2(as_type<half2>(_1794._m0[_10947].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_10947].z)), _10981.x) * _9707)) + (float3(_10981.y, float2(as_type<half2>(_1794._m0[_10951].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_10951].y)), _10990.x) * _9721)) + (float3(_10990.y, float2(as_type<half2>(_1794._m0[_10951].w))) * _9727);
                float4 _9405 = (((float4((_10002 + (float3(float2(as_type<half2>(_1794._m0[_9841].x)), float2(as_type<half2>(_1794._m0[_9841].y)).x) * _9741)) * _9827, _9827) + float4((_10271 + (float3(float2(as_type<half2>(_1794._m0[_10110].x)), float2(as_type<half2>(_1794._m0[_10110].y)).x) * _9741)) * _10096, _10096)) + float4((_10540 + (float3(float2(as_type<half2>(_1794._m0[_10379].x)), float2(as_type<half2>(_1794._m0[_10379].y)).x) * _9741)) * _10365, _10365)) + float4((_10809 + (float3(float2(as_type<half2>(_1794._m0[_10648].x)), float2(as_type<half2>(_1794._m0[_10648].y)).x) * _9741)) * _10634, _10634)) + float4((_11078 + (float3(float2(as_type<half2>(_1794._m0[_10917].x)), float2(as_type<half2>(_1794._m0[_10917].y)).x) * _9741)) * _10903, _10903);
                int3 _11106 = min((_9334 + int3(1, 0, 1)), _9760);
                int _11123 = _9590 + ((_11106.x + (_9766 * (_11106.y + (_9770 * _11106.z)))) * 4);
                float3 _11144 = (((((float3(_11106) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _11154 = dot(_11144 * rsqrt(fast::max(dot(_11144, _11144), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                int _11186 = _11123 + 3;
                float _11172 = ((_10084 * _9338.z) * ((0.25 * (_11154 * _11154)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11186])[1u])).y > 0.5);
                int _11216 = _11123 + 1;
                int _11220 = _11123 + 2;
                float2 _11232 = float2(as_type<half2>(_1794._m0[_11123].y));
                float2 _11241 = float2(as_type<half2>(_1794._m0[_11216].x));
                float2 _11250 = float2(as_type<half2>(_1794._m0[_11216].w));
                float2 _11259 = float2(as_type<half2>(_1794._m0[_11220].z));
                float3 _11347 = (((((((float3(float2(as_type<half2>(_1794._m0[_11123].x)), _11232.x) * 0.2820949852466583251953125) + (float3(_11232.y, float2(as_type<half2>(_1794._m0[_11123].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_11123].w)), _11241.x) * _9696)) + (float3(_11241.y, float2(as_type<half2>(_1794._m0[_11216].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11216].z)), _11250.x) * _9707)) + (float3(_11250.y, float2(as_type<half2>(_1794._m0[_11220].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_11220].y)), _11259.x) * _9721)) + (float3(_11259.y, float2(as_type<half2>(_1794._m0[_11220].w))) * _9727);
                int3 _11375 = min((_9334 + int3(0, 1, 1)), _9760);
                int _11392 = _9590 + ((_11375.x + (_9766 * (_11375.y + (_9770 * _11375.z)))) * 4);
                float3 _11413 = (((((float3(_11375) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _11423 = dot(_11413 * rsqrt(fast::max(dot(_11413, _11413), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                int _11455 = _11392 + 3;
                float _11441 = ((_10353 * _9338.z) * ((0.25 * (_11423 * _11423)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11455])[1u])).y > 0.5);
                int _11485 = _11392 + 1;
                int _11489 = _11392 + 2;
                float2 _11501 = float2(as_type<half2>(_1794._m0[_11392].y));
                float2 _11510 = float2(as_type<half2>(_1794._m0[_11485].x));
                float2 _11519 = float2(as_type<half2>(_1794._m0[_11485].w));
                float2 _11528 = float2(as_type<half2>(_1794._m0[_11489].z));
                float3 _11616 = (((((((float3(float2(as_type<half2>(_1794._m0[_11392].x)), _11501.x) * 0.2820949852466583251953125) + (float3(_11501.y, float2(as_type<half2>(_1794._m0[_11392].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_11392].w)), _11510.x) * _9696)) + (float3(_11510.y, float2(as_type<half2>(_1794._m0[_11485].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11485].z)), _11519.x) * _9707)) + (float3(_11519.y, float2(as_type<half2>(_1794._m0[_11489].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_11489].y)), _11528.x) * _9721)) + (float3(_11528.y, float2(as_type<half2>(_1794._m0[_11489].w))) * _9727);
                int3 _11644 = min((_9334 + int3(1)), _9760);
                int _11661 = _9590 + ((_11644.x + (_9766 * (_11644.y + (_9770 * _11644.z)))) * 4);
                float3 _11682 = (((((float3(_11644) + float3(0.5)) / _9286) * _9275) * 2.0) - _9275) - _9513;
                float _11692 = dot(_11682 * rsqrt(fast::max(dot(_11682, _11682), 1.0000000133514319600180897396058e-10)), _9613) + 1.0;
                int _11724 = _11661 + 3;
                float _11710 = ((_10622 * _9338.z) * ((0.25 * (_11692 * _11692)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11724])[1u])).y > 0.5);
                int _11754 = _11661 + 1;
                int _11758 = _11661 + 2;
                float2 _11770 = float2(as_type<half2>(_1794._m0[_11661].y));
                float2 _11779 = float2(as_type<half2>(_1794._m0[_11754].x));
                float2 _11788 = float2(as_type<half2>(_1794._m0[_11754].w));
                float2 _11797 = float2(as_type<half2>(_1794._m0[_11758].z));
                float3 _11885 = (((((((float3(float2(as_type<half2>(_1794._m0[_11661].x)), _11770.x) * 0.2820949852466583251953125) + (float3(_11770.y, float2(as_type<half2>(_1794._m0[_11661].z))) * _9693)) + (float3(float2(as_type<half2>(_1794._m0[_11661].w)), _11779.x) * _9696)) + (float3(_11779.y, float2(as_type<half2>(_1794._m0[_11754].y))) * _9699)) + (float3(float2(as_type<half2>(_1794._m0[_11754].z)), _11788.x) * _9707)) + (float3(_11788.y, float2(as_type<half2>(_1794._m0[_11758].x))) * _9713)) + (float3(float2(as_type<half2>(_1794._m0[_11758].y)), _11797.x) * _9721)) + (float3(_11797.y, float2(as_type<half2>(_1794._m0[_11758].w))) * _9727);
                float4 _9444 = ((_9405 + float4((_11347 + (float3(float2(as_type<half2>(_1794._m0[_11186].x)), float2(as_type<half2>(_1794._m0[_11186].y)).x) * _9741)) * _11172, _11172)) + float4((_11616 + (float3(float2(as_type<half2>(_1794._m0[_11455].x)), float2(as_type<half2>(_1794._m0[_11455].y)).x) * _9741)) * _11441, _11441)) + float4((_11885 + (float3(float2(as_type<half2>(_1794._m0[_11724].x)), float2(as_type<half2>(_1794._m0[_11724].y)).x) * _9741)) * _11710, _11710);
                float _9448 = _9444.w;
                float3 _26768;
                if (_9448 > 9.9999997473787516355514526367188e-06)
                {
                    _26768 = mix(_26247, (fast::max(_9444.xyz, float3(0.0)) / float3(_9448)) * _9584.z, float3(_26717));
                }
                else
                {
                    _26768 = _26247;
                }
                _26767 = _26768;
            }
            _26257 = _4972 + ((_25517 * (_26247 - _26241)) * _25672);
        }
        else
        {
            _26257 = _4972;
        }
        float3 _26256;
        if (_351._m13.w > 0.5)
        {
            float2 _11923 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11951 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11923.y) * _351._m13.x) + _11923.x);
            uint _11953 = _11951 >> uint(2);
            uint _11955 = _11951 & 3u;
            uint _11959 = _4204._m0[_11953][_11955] & 65535u;
            uint _11961 = _4204._m0[_11953][_11955] >> uint(16);
            float3 _26258;
            _26258 = _26257;
            float3 _5089;
            spvUnsafeArray<float2, 3> _12525;
            spvUnsafeArray<float2, 3> _12526;
            spvUnsafeArray<float2, 3> _12888;
            spvUnsafeArray<float2, 3> _12889;
            for (uint _26254 = _11959; _26254 < (_11959 + _11961); _26258 = _5089, _26254++)
            {
                uint _11967 = _26254 / 3u;
                uint _11980 = (_4225._m0[_11967 >> uint(2)][_11967 & 3u] >> ((_26254 - (_11967 * 3u)) * 10u)) & 1023u;
                float3 _11997 = _4069._m0[_11980].xyz - in.m_4076;
                float _12000 = dot(_11997, _11997);
                float _12004 = _12000 * _4069._m0[_11980].w;
                float _12009 = fast::clamp(1.0 - (_12004 * _12004), 0.0, 1.0);
                float3 _12014 = _11997 * rsqrt(fast::max(_12000, 9.9999999392252902907785028219223e-09));
                float _12032 = fast::clamp((dot(-_12014, _4111._m0[_11980].xyz) * _4103._m0[_11980].w) + _4111._m0[_11980].w, 0.0, 1.0);
                float3 _12045 = _4103._m0[_11980].xyz * ((((_12009 * _12009) * _12032) * _12032) / fast::max(_12000, 9.9999997473787516355514526367188e-05));
                float3 _26674;
                if (_4811)
                {
                    float _26611;
                    do
                    {
                        uint _12083 = uint(_351._m21.z);
                        if (_11980 < _12083)
                        {
                            float _12105 = _351._m26[_11980].z * fast::max((_351._m15[_11980] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _12129 = _351._m15[_11980] * float4((in.m_4076 + (_4806 * (_12105 * _351._m25.x))) + (_12014 * (_12105 * _351._m25.y)), 1.0);
                            float _12131 = _12129.w;
                            if (_12131 <= 0.0)
                            {
                                _26611 = 1.0;
                                break;
                            }
                            float3 _12140 = _12129.xyz / float3(_12131);
                            float _12142 = _12140.x;
                            bool _12143 = _12142 < 0.0;
                            bool _12150;
                            if (!_12143)
                            {
                                _12150 = _12142 > 1.0;
                            }
                            else
                            {
                                _12150 = _12143;
                            }
                            bool _12157;
                            if (!_12150)
                            {
                                _12157 = _12140.y < 0.0;
                            }
                            else
                            {
                                _12157 = _12150;
                            }
                            bool _12164;
                            if (!_12157)
                            {
                                _12164 = _12140.y > 1.0;
                            }
                            else
                            {
                                _12164 = _12157;
                            }
                            bool _12171;
                            if (!_12164)
                            {
                                _12171 = _12140.z > 1.0;
                            }
                            else
                            {
                                _12171 = _12164;
                            }
                            if (_12171)
                            {
                                _26611 = 1.0;
                                break;
                            }
                            float _12177 = _12140.z;
                            float2 _12350 = _351._m26[_11980].xy + (_12140.xy * _351._m23.zw);
                            float2 _12363 = _351._m22.xy * 0.5;
                            float4 _12376 = float4(_351._m26[_11980].xy + _12363, (_351._m26[_11980].xy + _351._m23.zw) - _12363);
                            float _26609;
                            do
                            {
                                int _12393 = int(_351._m25.z);
                                if (_12393 > 0)
                                {
                                    float2 _12427 = _351._m22.xy * _351._m25.w;
                                    float _12429 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12437 = 1.0 / float(_12393);
                                    float _26607;
                                    float _26608;
                                    float2 _26610;
                                    _26610 = float2(cos(_12429), sin(_12429));
                                    _26608 = 0.0;
                                    _26607 = 0.0;
                                    for (int _26606 = 0; _26606 < _12393; )
                                    {
                                        float _12448 = (float(_26606) + 0.5) * _12437;
                                        float2 _12452 = _26610 * sqrt(_12448);
                                        float _12455 = 1.0 - (0.5 * _12448);
                                        _26610 = float2((_26610.x * (-0.7373688220977783203125)) - (_26610.y * 0.675490319728851318359375), (_26610.x * 0.675490319728851318359375) + (_26610.y * (-0.7373688220977783203125)));
                                        _26608 += _12455;
                                        _26607 += (_12455 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12350 + (_12452 * _12427), _12376.xy, _12376.zw), _12177).xy, _12177));
                                        _26606++;
                                        continue;
                                    }
                                    _26609 = _26607 / _26608;
                                    break;
                                }
                                float _26605;
                                do
                                {
                                    int _12541 = int(_351._m22.z);
                                    if (_12541 <= 0)
                                    {
                                        float2 _12551 = fast::clamp(_12350, _12376.xy, _12376.zw);
                                        _26605 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12551, _12177).xy, _12177);
                                        break;
                                    }
                                    float2 _12564 = (_12350 / _351._m22.xy) + float2(0.5);
                                    float2 _12565 = floor(_12564);
                                    float2 _12570 = _12564 - _12565;
                                    float2 _12573 = _12565 - float2(0.5);
                                    bool _12577 = _12541 == 1;
                                    if (_12577)
                                    {
                                        float2 _12580 = _12570 * 2.0;
                                        _12525[0] = float2(3.0) - _12580;
                                        _12525[1] = float2(1.0) + _12580;
                                        _12526[0] = ((float2(2.0) - _12570) / _12525[0]) - float2(1.0);
                                        _12526[1] = (_12570 / _12525[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12607 = _12570 * 3.0;
                                        _12525[0] = float2(4.0) - _12607;
                                        _12525[1] = float2(7.0);
                                        _12525[2] = float2(1.0) + _12607;
                                        _12526[0] = ((float2(3.0) - (_12570 * 2.0)) / _12525[0]) - float2(2.0);
                                        _12526[1] = (float2(3.0) + _12570) / _12525[1];
                                        _12526[2] = (_12570 / _12525[2]) + float2(2.0);
                                    }
                                    int _26917 = _12577 ? 2 : 3;
                                    int _26595;
                                    float _26598;
                                    _26598 = 0.0;
                                    _26595 = 0;
                                    float _26604;
                                    for (; _26595 < _26917; _26598 = _26604, _26595++)
                                    {
                                        _26604 = _26598;
                                        for (int _26601 = 0; _26601 < _26917; )
                                        {
                                            _26604 += ((_12525[_26601].x * _12525[_26595].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12573 + float2(_12526[_26601].x, _12526[_26595].y)), _12376.xy, _12376.zw), _12177).xy, _12177));
                                            _26601++;
                                            continue;
                                        }
                                    }
                                    _26605 = _26598 * (_12577 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26609 = _26605;
                                break;
                            } while(false);
                            _26611 = _26609;
                            break;
                        }
                        uint _12189 = _11980 - _12083;
                        if (_12189 >= uint(_351._m21.w))
                        {
                            _26611 = 1.0;
                            break;
                        }
                        float _12210 = _351._m27[_12189].w * length(in.m_4076 - _351._m27[_12189].xyz);
                        float3 _12228 = ((in.m_4076 + (_4806 * (_12210 * _351._m25.x))) + (_12014 * (_12210 * _351._m25.y))) - _351._m27[_12189].xyz;
                        float3 _12230 = abs(_12228);
                        float _12232 = _12230.x;
                        float _12234 = _12230.y;
                        bool _12235 = _12232 >= _12234;
                        bool _12243;
                        if (_12235)
                        {
                            _12243 = _12232 >= _12230.z;
                        }
                        else
                        {
                            _12243 = _12235;
                        }
                        float _26575;
                        int _26577;
                        if (_12243)
                        {
                            _26577 = (_12228.x > 0.0) ? 0 : 1;
                            _26575 = _12232;
                        }
                        else
                        {
                            float _12255 = _12230.z;
                            bool _12256 = _12234 >= _12255;
                            int _26578;
                            if (_12256)
                            {
                                _26578 = (_12228.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26578 = (_12228.z > 0.0) ? 4 : 5;
                            }
                            _26577 = _26578;
                            _26575 = _12256 ? _12234 : _12255;
                        }
                        if (_26575 <= 0.0)
                        {
                            _26611 = 1.0;
                            break;
                        }
                        float2 _12293 = float2(dot(_12228, _1272[_26577]), dot(_12228, _1281[_26577])) / float2(_26575 * _351._m24.z);
                        float _12300 = _351._m28[_12189].z + (_351._m28[_12189].w / _26575);
                        if (_12300 > 1.0)
                        {
                            _26611 = 1.0;
                            break;
                        }
                        float2 _12318 = _351._m28[_12189].xy + (float2(float(spvSMod(_26577, 3)), float(_26577 / 3)) * _351._m24.xy);
                        float2 _12713 = _12318 + (float2(0.5 + (0.5 * _12293.x), 0.5 - (0.5 * _12293.y)) * _351._m24.xy);
                        float2 _12726 = _351._m22.xy * 0.5;
                        float4 _12739 = float4(_12318 + _12726, (_12318 + _351._m24.xy) - _12726);
                        float _26593;
                        do
                        {
                            int _12756 = int(_351._m25.z);
                            if (_12756 > 0)
                            {
                                float2 _12790 = _351._m22.xy * _351._m25.w;
                                float _12792 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12800 = 1.0 / float(_12756);
                                float _26591;
                                float _26592;
                                float2 _26594;
                                _26594 = float2(cos(_12792), sin(_12792));
                                _26592 = 0.0;
                                _26591 = 0.0;
                                for (int _26590 = 0; _26590 < _12756; )
                                {
                                    float _12811 = (float(_26590) + 0.5) * _12800;
                                    float2 _12815 = _26594 * sqrt(_12811);
                                    float _12818 = 1.0 - (0.5 * _12811);
                                    _26594 = float2((_26594.x * (-0.7373688220977783203125)) - (_26594.y * 0.675490319728851318359375), (_26594.x * 0.675490319728851318359375) + (_26594.y * (-0.7373688220977783203125)));
                                    _26592 += _12818;
                                    _26591 += (_12818 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12713 + (_12815 * _12790), _12739.xy, _12739.zw), _12300).xy, _12300));
                                    _26590++;
                                    continue;
                                }
                                _26593 = _26591 / _26592;
                                break;
                            }
                            float _26589;
                            do
                            {
                                int _12904 = int(_351._m22.z);
                                if (_12904 <= 0)
                                {
                                    _26589 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12713, _12739.xy, _12739.zw), _12300).xy, _12300);
                                    break;
                                }
                                float2 _12927 = (_12713 / _351._m22.xy) + float2(0.5);
                                float2 _12928 = floor(_12927);
                                float2 _12933 = _12927 - _12928;
                                float2 _12936 = _12928 - float2(0.5);
                                bool _12940 = _12904 == 1;
                                if (_12940)
                                {
                                    float2 _12943 = _12933 * 2.0;
                                    _12888[0] = float2(3.0) - _12943;
                                    _12888[1] = float2(1.0) + _12943;
                                    _12889[0] = ((float2(2.0) - _12933) / _12888[0]) - float2(1.0);
                                    _12889[1] = (_12933 / _12888[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12970 = _12933 * 3.0;
                                    _12888[0] = float2(4.0) - _12970;
                                    _12888[1] = float2(7.0);
                                    _12888[2] = float2(1.0) + _12970;
                                    _12889[0] = ((float2(3.0) - (_12933 * 2.0)) / _12888[0]) - float2(2.0);
                                    _12889[1] = (float2(3.0) + _12933) / _12888[1];
                                    _12889[2] = (_12933 / _12888[2]) + float2(2.0);
                                }
                                int _26920 = _12940 ? 2 : 3;
                                int _26579;
                                float _26582;
                                _26582 = 0.0;
                                _26579 = 0;
                                float _26588;
                                for (; _26579 < _26920; _26582 = _26588, _26579++)
                                {
                                    _26588 = _26582;
                                    for (int _26585 = 0; _26585 < _26920; )
                                    {
                                        _26588 += ((_12888[_26585].x * _12888[_26579].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12936 + float2(_12889[_26585].x, _12889[_26579].y)), _12739.xy, _12739.zw), _12300).xy, _12300));
                                        _26585++;
                                        continue;
                                    }
                                }
                                _26589 = _26582 * (_12940 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26593 = _26589;
                            break;
                        } while(false);
                        _26611 = _26593;
                        break;
                    } while(false);
                    _26674 = _12045 * _26611;
                }
                else
                {
                    _26674 = _12045;
                }
                float _5060 = dot(_24717, _12014);
                _5089 = _26258 + (((_25517 * fast::max(_5060, 0.0)) * _26674) + (_26674 * ((powr(fast::max(dot(_24717, fast::normalize(_12014 + _4795)), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _5060))));
            }
            _26256 = _26258;
        }
        else
        {
            _26256 = _26257;
        }
        _26255 = _26256;
    }
    else
    {
        float4 _25359;
        if (_4460)
        {
            float4 _25343;
            if (_24450.x > 0.0)
            {
                _25343 = _4887.sample(_3045, _24469, gradient2d(_24488.xy, _24488.zw)) * _24450.x;
            }
            else
            {
                _25343 = float4(0.0);
            }
            float4 _25357;
            if (_24450.y > 0.0)
            {
                _25357 = _25343 + (_4887.sample(_3045, _24513, gradient2d(_24533.xy, _24533.zw)) * _24450.y);
            }
            else
            {
                _25357 = _25343;
            }
            float4 _25358;
            if (_24450.z > 0.0)
            {
                _25358 = _25357 + (_4887.sample(_3045, _24560, gradient2d(_24582.xy, _24582.zw)) * _24450.z);
            }
            else
            {
                _25358 = _25357;
            }
            _25359 = _25358;
        }
        else
        {
            _25359 = _4887.sample(_3045, _4456);
        }
        float _5112 = fast::clamp(_3388._m4.x * _25359.z, 0.0, 1.0);
        float _5120 = fast::clamp(_3388._m4.y * _25359.y, 0.04500000178813934326171875, 1.0);
        float _25508;
        float _25526;
        if (_25376 > 0.0)
        {
            _25526 = mix(_5112, _25450.y, _25376);
            _25508 = mix(_5120, fast::max(_25450.x, 0.04500000178813934326171875), _25376);
        }
        else
        {
            _25526 = _5112;
            _25508 = _5120;
        }
        float _5139 = _25508 * _25508;
        float3 _5144 = _25517 * (1.0 - _25526);
        float3 _5150 = mix(float3(0.039999999105930328369140625), _25517, float3(_25526));
        bool _5154 = _24602 > 0.0;
        float3 _25553;
        if (_5154)
        {
            float3 _5159 = dfdx(in.m_4076);
            float3 _5161 = dfdy(in.m_4076);
            float3 _5162 = cross(_5159, _5161);
            float3 _25554;
            if (dot(_5162, _5162) > 9.9999996826552253889678874634872e-21)
            {
                _25554 = fast::normalize((fast::normalize(_5162) * ((dot(_5162, _4795) < 0.0) ? (-1.0) : 1.0)) + (_24717 - _4560));
            }
            else
            {
                _25554 = _24717;
            }
            _25553 = _25554;
        }
        else
        {
            _25553 = _24717;
        }
        float _5188 = fast::max(dot(_25553, _4795), 9.9999997473787516355514526367188e-05);
        float _5197 = dot(_25553, _4788);
        float _5198 = fast::clamp(_5197, 0.0, 1.0);
        float _5203 = fast::clamp(dot(_25553, _4800), 0.0, 1.0);
        float _5208 = fast::clamp(dot(_4795, _4800), 0.0, 1.0);
        float _25557;
        float _25558;
        if (_5154)
        {
            _25558 = fast::max(_5188, 0.5);
            _25557 = fast::max(_5208, 0.5);
        }
        else
        {
            _25558 = _5188;
            _25557 = _5208;
        }
        float3 _13133 = float3(1.0) - _5150;
        float3 _13136 = _5150 + (_13133 * powr(1.0 - _25557, 5.0));
        float _13143 = _5139 * _5139;
        float _13148 = _13143 - 1.0;
        float _13150 = ((_5203 * _5203) * _13148) + 1.0;
        float _13170 = 1.0 - _13143;
        float _13174 = sqrt(((_25558 * _25558) * _13170) + _13143);
        float3 _5254 = (((((float3(1.0) - _13136) * _5144) * fast::clamp(dot(_24717, _4788), 0.0, 1.0)) + (((_13136 * ((_13143 / ((3.1415927410125732421875 * _13150) * _13150)) * (0.5 / fast::max((_5198 * _13174) + (_25558 * sqrt(((_5198 * _5198) * _13170) + _13143)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5198)) * _4850) * _25569;
        float3 _25686;
        if (_5154)
        {
            _25686 = _5254 + (((((_5144 * _4850) * _25569) * _24602) * fast::clamp(-_5197, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4795, _4788), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25686 = _5254;
        }
        bool _5289 = _351._m29.x > 0.5;
        float3 _25608;
        float2 _25632;
        float3 _25644;
        if (_5289)
        {
            float4 _13207 = _3144.sample(_3146, (((float2(_25558, _25508) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13266 = (_351._m29.z * _24717.x) - (_351._m29.w * _24717.z);
            float _13279 = (_351._m29.w * _24717.x) + (_351._m29.z * _24717.z);
            float _13297 = 1.09254801273345947265625 * _13266;
            spvUnsafeArray<float, 9> _22686 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24717.y, 0.48860299587249755859375 * _13279, 0.48860299587249755859375 * _13266, _13297 * _24717.y, (1.09254801273345947265625 * _24717.y) * _13279, 0.3153919875621795654296875 * (((3.0 * _13279) * _13279) - 1.0), _13297 * _13279, 0.546274006366729736328125 * ((_13266 * _13266) - (_24717.y * _24717.y)) });
            spvUnsafeArray<float, 9> _13211 = _22686;
            float3 _25590;
            _25590 = float3(0.0);
            for (int _25589 = 0; _25589 < 9; )
            {
                _25590 += (_3043.read(uint2((int2(496, 256) + int2(_25589, 0))), 0).xyz * _13211[_25589]);
                _25589++;
                continue;
            }
            float3 _5306 = reflect(-_4795, _25553);
            float _13392 = _5306.x;
            float _13397 = _5306.z;
            float2 _13429 = float2((precise::atan2((_351._m29.z * _13392) - (_351._m29.w * _13397), -((_351._m29.w * _13392) + (_351._m29.z * _13397))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5306.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13361 = _25508 * 5.0;
            int _13364 = min(int(_13361), 4);
            float2 _13450 = (_13429 * float2(_3100[_13364].zw)) - float2(0.5);
            float2 _13452 = floor(_13450);
            float2 _13455 = _13450 - _13452;
            int _13458 = int(_13452.x);
            int _13461 = int(_13452.y);
            int _25593;
            if (_13458 < 0)
            {
                _25593 = _13458 + _3100[_13364].z;
            }
            else
            {
                _25593 = _13458;
            }
            int _25594;
            if (_25593 >= _3100[_13364].z)
            {
                _25594 = _25593 - _3100[_13364].z;
            }
            else
            {
                _25594 = _25593;
            }
            int _13481 = _25594 + 1;
            int _26921 = (_13481 == _3100[_13364].z) ? 0 : _13481;
            int _13496 = min((_13461 + 1), (_3100[_13364].w - 1));
            int _13498 = max(_13461, 0);
            float3 _13551 = float3(_13455.x);
            int _13371 = _13364 + 1;
            float2 _13583 = (_13429 * float2(_3100[_13371].zw)) - float2(0.5);
            float2 _13585 = floor(_13583);
            float2 _13588 = _13583 - _13585;
            int _13591 = int(_13585.x);
            int _13594 = int(_13585.y);
            int _25600;
            if (_13591 < 0)
            {
                _25600 = _13591 + _3100[_13371].z;
            }
            else
            {
                _25600 = _13591;
            }
            int _25601;
            if (_25600 >= _3100[_13371].z)
            {
                _25601 = _25600 - _3100[_13371].z;
            }
            else
            {
                _25601 = _25600;
            }
            int _13614 = _25601 + 1;
            int _26922 = (_13614 == _3100[_13371].z) ? 0 : _13614;
            int _13629 = min((_13594 + 1), (_3100[_13371].w - 1));
            int _13631 = max(_13594, 0);
            float3 _13684 = float3(_13588.x);
            float3 _13386 = mix(mix(mix(_3043.read(uint2((_3100[_13364].xy + int2(_25594, _13498))), 0).xyz, _3043.read(uint2((_3100[_13364].xy + int2(_26921, _13498))), 0).xyz, _13551), mix(_3043.read(uint2((_3100[_13364].xy + int2(_25594, _13496))), 0).xyz, _3043.read(uint2((_3100[_13364].xy + int2(_26921, _13496))), 0).xyz, _13551), float3(_13455.y)), mix(mix(_3043.read(uint2((_3100[_13371].xy + int2(_25601, _13631))), 0).xyz, _3043.read(uint2((_3100[_13371].xy + int2(_26922, _13631))), 0).xyz, _13684), mix(_3043.read(uint2((_3100[_13371].xy + int2(_25601, _13629))), 0).xyz, _3043.read(uint2((_3100[_13371].xy + int2(_26922, _13629))), 0).xyz, _13684), float3(_13588.y)), float3(_13361 - float(_13364))) * _351._m29.y;
            _25644 = fast::max(_25590, float3(0.0)) * _351._m29.y;
            _25632 = _13207.xy;
            _25608 = _13386;
        }
        else
        {
            float4 _13702 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25508) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13704 = _13702.x;
            float3 _13739 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24717.y * 0.5) + 0.5)) * _351._m8.w;
            _25644 = _13739;
            _25632 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13704 * _13704, exp2((-9.27999973297119140625) * _25558)) * _13704) + _13702.y)) + _13702.zw;
            _25608 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4795, _25553).y * 0.5) + 0.5)) * _351._m8.w, _13739, float3(_25508));
        }
        bool _5338;
        if (_4854)
        {
            _5338 = _351._m33.z > 0.5;
        }
        else
        {
            _5338 = _4854;
        }
        float3 _25653;
        if (_5338)
        {
            float3 _25629;
            do
            {
                float _13818 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4806, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25508));
                if (_13818 <= 0.0)
                {
                    _25629 = _25608;
                    break;
                }
                float4 _13843 = _351._m30 * float4(in.m_4076 + ((_24717 - (_351._m31.xyz * dot(_24717, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13856 = ((float2(_13843.x, -_13843.y) / float2(_13843.w)) * 0.5) + float2(0.5);
                float _13860 = _351._m32.z * _25508;
                float3 _25627;
                float _25628;
                _25628 = 0.0;
                _25627 = float3(0.0);
                for (int _25626 = 0; _25626 < 12; )
                {
                    float _13867 = float(_25626);
                    float _13875 = _13867 * 2.3999631404876708984375;
                    float2 _13887 = _13856 + (float2(cos(_13875) * _351._m33.y, sin(_13875)) * (sqrt((_13867 + 0.5) * 0.083333335816860198974609375) * _13860));
                    float2 _13892 = fast::min(_13887, float2(1.0) - _13887);
                    float _13898 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13892.x, _13892.y));
                    float4 _13906 = _4389.sample(_3045, fast::clamp(_13887, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13908 = _13906.xyz;
                    _25628 += (_13906.w * _13898);
                    _25627 += ((_13908 / (float3(1.0) - fast::min(_13908, float3(0.99500000476837158203125)))) * _13898);
                    _25626++;
                    continue;
                }
                _25629 = mix(_25608, (_25627 * float3(0.083333335816860198974609375)) + (_25608 * (1.0 - (_25628 * 0.083333335816860198974609375))), float3(_13818));
                break;
            } while(false);
            _25653 = _25629;
        }
        else
        {
            _25653 = _25608;
        }
        float3 _5358 = (_5150 * _25632.x) + float3(_25632.y);
        float3 _5363 = (float3(1.0) - _5358) * _5144;
        float3 _5374 = _25686 + (((_5363 * _25644) + (_5358 * _25653)) * _25672);
        float3 _26181;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25694;
            if (_351._m34.y > 0.5)
            {
                int _14064 = int(_351._m34.y);
                int _14067 = int(_351._m34.x);
                float3 _25693;
                _25693 = _25644;
                float3 _26737;
                for (int _25692 = 0; _25692 < _14064; _25693 = _26737, _25692++)
                {
                    int _14079 = 8 * (_14067 + _25692);
                    float4 _14288 = as_type<float4>(_1794._m0[_14079 + 3]);
                    float4 _14332 = as_type<float4>(_1794._m0[_14079]);
                    float4 _14338 = as_type<float4>(_1794._m0[_14079 + 1]);
                    float4 _14344 = as_type<float4>(_1794._m0[_14079 + 2]);
                    float3 _14306 = _14332.xyz;
                    float _14310 = _14332.w;
                    float3 _14313 = _14338.xyz;
                    float _14317 = _14338.w;
                    float3 _14320 = _14344.xyz;
                    float _14324 = _14344.w;
                    float3 _14326 = float3(dot(_14306, in.m_4076) + _14310, dot(_14313, in.m_4076) + _14317, dot(_14320, in.m_4076) + _14324);
                    float3 _14088 = _14288.xyz;
                    float _14090 = _14288.w;
                    float _26223;
                    do
                    {
                        float3 _14356 = _14088 - abs(_14326);
                        float _14364 = fast::min(_14356.x, fast::min(_14356.y, _14356.z));
                        if (_14364 <= 0.0)
                        {
                            _26223 = 0.0;
                            break;
                        }
                        if (_14090 <= 0.0)
                        {
                            _26223 = 1.0;
                            break;
                        }
                        float _14376 = fast::min(_14364 / _14090, 1.0);
                        _26223 = (_14376 * _14376) * (3.0 - (2.0 * _14376));
                        break;
                    } while(false);
                    if (_26223 <= 0.0)
                    {
                        _26737 = _25693;
                        continue;
                    }
                    float3 _14099 = as_type<float4>(_1794._m0[_14079 + 4]).xyz;
                    float4 _14397 = as_type<float4>(_1794._m0[_14079 + 5]);
                    int _14403 = int(((device uint*)&_1794._m0[_14079 + 6])[0u]);
                    float _14413 = dot(_14306, _24717);
                    float _14419 = dot(_14313, _24717);
                    float _14425 = dot(_14320, _24717);
                    float3 _14426 = float3(_14413, _14419, _14425);
                    float3 _14119 = (in.m_4076 + (_24717 * _14397.x)) + (_4795 * _14397.y);
                    float3 _14138 = fast::clamp((((float3(dot(_14306, _14119) + _14310, dot(_14313, _14119) + _14317, dot(_14320, _14119) + _14324) + _14088) / fast::max(_14088 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14099) - float3(0.5), float3(0.0), _14099 - float3(1.0));
                    int3 _14140 = int3(_14099);
                    int3 _14147 = min(int3(_14138), max((_14140 - int3(2)), int3(0)));
                    float3 _14151 = _14138 - float3(_14147);
                    float _14506 = 0.48860299587249755859375 * _14419;
                    float _14509 = 0.48860299587249755859375 * _14425;
                    float _14512 = 0.48860299587249755859375 * _14413;
                    float _14517 = 1.09254801273345947265625 * _14413;
                    float _14520 = _14517 * _14419;
                    float _14526 = (1.09254801273345947265625 * _14419) * _14425;
                    float _14534 = 0.3153919875621795654296875 * (((3.0 * _14425) * _14425) - 1.0);
                    float _14540 = _14517 * _14425;
                    float _14554 = 0.546274006366729736328125 * ((_14413 * _14413) - (_14419 * _14419));
                    int3 _14573 = _14140 - int3(1);
                    int3 _14574 = min(_14147, _14573);
                    int _14579 = _14140.x;
                    int _14583 = _14140.y;
                    int _14591 = _14403 + ((_14574.x + (_14579 * (_14574.y + (_14583 * _14574.z)))) * 4);
                    float3 _14594 = float3(1.0) - _14151;
                    float3 _14612 = (((((float3(_14574) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _14622 = dot(_14612 * rsqrt(fast::max(dot(_14612, _14612), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    float _14625 = _14594.x;
                    float _14627 = _14594.y;
                    float _14628 = _14625 * _14627;
                    float _14630 = _14594.z;
                    int _14654 = _14591 + 3;
                    float _14640 = ((_14628 * _14630) * ((0.25 * (_14622 * _14622)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14654])[1u])).y > 0.5);
                    int _14684 = _14591 + 1;
                    int _14688 = _14591 + 2;
                    float2 _14700 = float2(as_type<half2>(_1794._m0[_14591].y));
                    float2 _14709 = float2(as_type<half2>(_1794._m0[_14684].x));
                    float2 _14718 = float2(as_type<half2>(_1794._m0[_14684].w));
                    float2 _14727 = float2(as_type<half2>(_1794._m0[_14688].z));
                    float3 _14815 = (((((((float3(float2(as_type<half2>(_1794._m0[_14591].x)), _14700.x) * 0.2820949852466583251953125) + (float3(_14700.y, float2(as_type<half2>(_1794._m0[_14591].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_14591].w)), _14709.x) * _14509)) + (float3(_14709.y, float2(as_type<half2>(_1794._m0[_14684].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_14684].z)), _14718.x) * _14520)) + (float3(_14718.y, float2(as_type<half2>(_1794._m0[_14688].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_14688].y)), _14727.x) * _14534)) + (float3(_14727.y, float2(as_type<half2>(_1794._m0[_14688].w))) * _14540);
                    int3 _14843 = min((_14147 + int3(1, 0, 0)), _14573);
                    int _14860 = _14403 + ((_14843.x + (_14579 * (_14843.y + (_14583 * _14843.z)))) * 4);
                    float3 _14881 = (((((float3(_14843) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _14891 = dot(_14881 * rsqrt(fast::max(dot(_14881, _14881), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    float _14897 = _14151.x * _14627;
                    int _14923 = _14860 + 3;
                    float _14909 = ((_14897 * _14630) * ((0.25 * (_14891 * _14891)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14923])[1u])).y > 0.5);
                    int _14953 = _14860 + 1;
                    int _14957 = _14860 + 2;
                    float2 _14969 = float2(as_type<half2>(_1794._m0[_14860].y));
                    float2 _14978 = float2(as_type<half2>(_1794._m0[_14953].x));
                    float2 _14987 = float2(as_type<half2>(_1794._m0[_14953].w));
                    float2 _14996 = float2(as_type<half2>(_1794._m0[_14957].z));
                    float3 _15084 = (((((((float3(float2(as_type<half2>(_1794._m0[_14860].x)), _14969.x) * 0.2820949852466583251953125) + (float3(_14969.y, float2(as_type<half2>(_1794._m0[_14860].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_14860].w)), _14978.x) * _14509)) + (float3(_14978.y, float2(as_type<half2>(_1794._m0[_14953].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_14953].z)), _14987.x) * _14520)) + (float3(_14987.y, float2(as_type<half2>(_1794._m0[_14957].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_14957].y)), _14996.x) * _14534)) + (float3(_14996.y, float2(as_type<half2>(_1794._m0[_14957].w))) * _14540);
                    int3 _15112 = min((_14147 + int3(0, 1, 0)), _14573);
                    int _15129 = _14403 + ((_15112.x + (_14579 * (_15112.y + (_14583 * _15112.z)))) * 4);
                    float3 _15150 = (((((float3(_15112) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _15160 = dot(_15150 * rsqrt(fast::max(dot(_15150, _15150), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    float _15166 = _14625 * _14151.y;
                    int _15192 = _15129 + 3;
                    float _15178 = ((_15166 * _14630) * ((0.25 * (_15160 * _15160)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15192])[1u])).y > 0.5);
                    int _15222 = _15129 + 1;
                    int _15226 = _15129 + 2;
                    float2 _15238 = float2(as_type<half2>(_1794._m0[_15129].y));
                    float2 _15247 = float2(as_type<half2>(_1794._m0[_15222].x));
                    float2 _15256 = float2(as_type<half2>(_1794._m0[_15222].w));
                    float2 _15265 = float2(as_type<half2>(_1794._m0[_15226].z));
                    float3 _15353 = (((((((float3(float2(as_type<half2>(_1794._m0[_15129].x)), _15238.x) * 0.2820949852466583251953125) + (float3(_15238.y, float2(as_type<half2>(_1794._m0[_15129].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_15129].w)), _15247.x) * _14509)) + (float3(_15247.y, float2(as_type<half2>(_1794._m0[_15222].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15222].z)), _15256.x) * _14520)) + (float3(_15256.y, float2(as_type<half2>(_1794._m0[_15226].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_15226].y)), _15265.x) * _14534)) + (float3(_15265.y, float2(as_type<half2>(_1794._m0[_15226].w))) * _14540);
                    int3 _15381 = min((_14147 + int3(1, 1, 0)), _14573);
                    int _15398 = _14403 + ((_15381.x + (_14579 * (_15381.y + (_14583 * _15381.z)))) * 4);
                    float3 _15419 = (((((float3(_15381) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _15429 = dot(_15419 * rsqrt(fast::max(dot(_15419, _15419), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    float _15435 = _14151.x * _14151.y;
                    int _15461 = _15398 + 3;
                    float _15447 = ((_15435 * _14630) * ((0.25 * (_15429 * _15429)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15461])[1u])).y > 0.5);
                    int _15491 = _15398 + 1;
                    int _15495 = _15398 + 2;
                    float2 _15507 = float2(as_type<half2>(_1794._m0[_15398].y));
                    float2 _15516 = float2(as_type<half2>(_1794._m0[_15491].x));
                    float2 _15525 = float2(as_type<half2>(_1794._m0[_15491].w));
                    float2 _15534 = float2(as_type<half2>(_1794._m0[_15495].z));
                    float3 _15622 = (((((((float3(float2(as_type<half2>(_1794._m0[_15398].x)), _15507.x) * 0.2820949852466583251953125) + (float3(_15507.y, float2(as_type<half2>(_1794._m0[_15398].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_15398].w)), _15516.x) * _14509)) + (float3(_15516.y, float2(as_type<half2>(_1794._m0[_15491].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15491].z)), _15525.x) * _14520)) + (float3(_15525.y, float2(as_type<half2>(_1794._m0[_15495].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_15495].y)), _15534.x) * _14534)) + (float3(_15534.y, float2(as_type<half2>(_1794._m0[_15495].w))) * _14540);
                    int3 _15650 = min((_14147 + int3(0, 0, 1)), _14573);
                    int _15667 = _14403 + ((_15650.x + (_14579 * (_15650.y + (_14583 * _15650.z)))) * 4);
                    float3 _15688 = (((((float3(_15650) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _15698 = dot(_15688 * rsqrt(fast::max(dot(_15688, _15688), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    int _15730 = _15667 + 3;
                    float _15716 = ((_14628 * _14151.z) * ((0.25 * (_15698 * _15698)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15730])[1u])).y > 0.5);
                    int _15760 = _15667 + 1;
                    int _15764 = _15667 + 2;
                    float2 _15776 = float2(as_type<half2>(_1794._m0[_15667].y));
                    float2 _15785 = float2(as_type<half2>(_1794._m0[_15760].x));
                    float2 _15794 = float2(as_type<half2>(_1794._m0[_15760].w));
                    float2 _15803 = float2(as_type<half2>(_1794._m0[_15764].z));
                    float3 _15891 = (((((((float3(float2(as_type<half2>(_1794._m0[_15667].x)), _15776.x) * 0.2820949852466583251953125) + (float3(_15776.y, float2(as_type<half2>(_1794._m0[_15667].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_15667].w)), _15785.x) * _14509)) + (float3(_15785.y, float2(as_type<half2>(_1794._m0[_15760].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_15760].z)), _15794.x) * _14520)) + (float3(_15794.y, float2(as_type<half2>(_1794._m0[_15764].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_15764].y)), _15803.x) * _14534)) + (float3(_15803.y, float2(as_type<half2>(_1794._m0[_15764].w))) * _14540);
                    float4 _14218 = (((float4((_14815 + (float3(float2(as_type<half2>(_1794._m0[_14654].x)), float2(as_type<half2>(_1794._m0[_14654].y)).x) * _14554)) * _14640, _14640) + float4((_15084 + (float3(float2(as_type<half2>(_1794._m0[_14923].x)), float2(as_type<half2>(_1794._m0[_14923].y)).x) * _14554)) * _14909, _14909)) + float4((_15353 + (float3(float2(as_type<half2>(_1794._m0[_15192].x)), float2(as_type<half2>(_1794._m0[_15192].y)).x) * _14554)) * _15178, _15178)) + float4((_15622 + (float3(float2(as_type<half2>(_1794._m0[_15461].x)), float2(as_type<half2>(_1794._m0[_15461].y)).x) * _14554)) * _15447, _15447)) + float4((_15891 + (float3(float2(as_type<half2>(_1794._m0[_15730].x)), float2(as_type<half2>(_1794._m0[_15730].y)).x) * _14554)) * _15716, _15716);
                    int3 _15919 = min((_14147 + int3(1, 0, 1)), _14573);
                    int _15936 = _14403 + ((_15919.x + (_14579 * (_15919.y + (_14583 * _15919.z)))) * 4);
                    float3 _15957 = (((((float3(_15919) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _15967 = dot(_15957 * rsqrt(fast::max(dot(_15957, _15957), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    int _15999 = _15936 + 3;
                    float _15985 = ((_14897 * _14151.z) * ((0.25 * (_15967 * _15967)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15999])[1u])).y > 0.5);
                    int _16029 = _15936 + 1;
                    int _16033 = _15936 + 2;
                    float2 _16045 = float2(as_type<half2>(_1794._m0[_15936].y));
                    float2 _16054 = float2(as_type<half2>(_1794._m0[_16029].x));
                    float2 _16063 = float2(as_type<half2>(_1794._m0[_16029].w));
                    float2 _16072 = float2(as_type<half2>(_1794._m0[_16033].z));
                    float3 _16160 = (((((((float3(float2(as_type<half2>(_1794._m0[_15936].x)), _16045.x) * 0.2820949852466583251953125) + (float3(_16045.y, float2(as_type<half2>(_1794._m0[_15936].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_15936].w)), _16054.x) * _14509)) + (float3(_16054.y, float2(as_type<half2>(_1794._m0[_16029].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_16029].z)), _16063.x) * _14520)) + (float3(_16063.y, float2(as_type<half2>(_1794._m0[_16033].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_16033].y)), _16072.x) * _14534)) + (float3(_16072.y, float2(as_type<half2>(_1794._m0[_16033].w))) * _14540);
                    int3 _16188 = min((_14147 + int3(0, 1, 1)), _14573);
                    int _16205 = _14403 + ((_16188.x + (_14579 * (_16188.y + (_14583 * _16188.z)))) * 4);
                    float3 _16226 = (((((float3(_16188) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _16236 = dot(_16226 * rsqrt(fast::max(dot(_16226, _16226), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    int _16268 = _16205 + 3;
                    float _16254 = ((_15166 * _14151.z) * ((0.25 * (_16236 * _16236)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16268])[1u])).y > 0.5);
                    int _16298 = _16205 + 1;
                    int _16302 = _16205 + 2;
                    float2 _16314 = float2(as_type<half2>(_1794._m0[_16205].y));
                    float2 _16323 = float2(as_type<half2>(_1794._m0[_16298].x));
                    float2 _16332 = float2(as_type<half2>(_1794._m0[_16298].w));
                    float2 _16341 = float2(as_type<half2>(_1794._m0[_16302].z));
                    float3 _16429 = (((((((float3(float2(as_type<half2>(_1794._m0[_16205].x)), _16314.x) * 0.2820949852466583251953125) + (float3(_16314.y, float2(as_type<half2>(_1794._m0[_16205].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_16205].w)), _16323.x) * _14509)) + (float3(_16323.y, float2(as_type<half2>(_1794._m0[_16298].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_16298].z)), _16332.x) * _14520)) + (float3(_16332.y, float2(as_type<half2>(_1794._m0[_16302].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_16302].y)), _16341.x) * _14534)) + (float3(_16341.y, float2(as_type<half2>(_1794._m0[_16302].w))) * _14540);
                    int3 _16457 = min((_14147 + int3(1)), _14573);
                    int _16474 = _14403 + ((_16457.x + (_14579 * (_16457.y + (_14583 * _16457.z)))) * 4);
                    float3 _16495 = (((((float3(_16457) + float3(0.5)) / _14099) * _14088) * 2.0) - _14088) - _14326;
                    float _16505 = dot(_16495 * rsqrt(fast::max(dot(_16495, _16495), 1.0000000133514319600180897396058e-10)), _14426) + 1.0;
                    int _16537 = _16474 + 3;
                    float _16523 = ((_15435 * _14151.z) * ((0.25 * (_16505 * _16505)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16537])[1u])).y > 0.5);
                    int _16567 = _16474 + 1;
                    int _16571 = _16474 + 2;
                    float2 _16583 = float2(as_type<half2>(_1794._m0[_16474].y));
                    float2 _16592 = float2(as_type<half2>(_1794._m0[_16567].x));
                    float2 _16601 = float2(as_type<half2>(_1794._m0[_16567].w));
                    float2 _16610 = float2(as_type<half2>(_1794._m0[_16571].z));
                    float3 _16698 = (((((((float3(float2(as_type<half2>(_1794._m0[_16474].x)), _16583.x) * 0.2820949852466583251953125) + (float3(_16583.y, float2(as_type<half2>(_1794._m0[_16474].z))) * _14506)) + (float3(float2(as_type<half2>(_1794._m0[_16474].w)), _16592.x) * _14509)) + (float3(_16592.y, float2(as_type<half2>(_1794._m0[_16567].y))) * _14512)) + (float3(float2(as_type<half2>(_1794._m0[_16567].z)), _16601.x) * _14520)) + (float3(_16601.y, float2(as_type<half2>(_1794._m0[_16571].x))) * _14526)) + (float3(float2(as_type<half2>(_1794._m0[_16571].y)), _16610.x) * _14534)) + (float3(_16610.y, float2(as_type<half2>(_1794._m0[_16571].w))) * _14540);
                    float4 _14257 = ((_14218 + float4((_16160 + (float3(float2(as_type<half2>(_1794._m0[_15999].x)), float2(as_type<half2>(_1794._m0[_15999].y)).x) * _14554)) * _15985, _15985)) + float4((_16429 + (float3(float2(as_type<half2>(_1794._m0[_16268].x)), float2(as_type<half2>(_1794._m0[_16268].y)).x) * _14554)) * _16254, _16254)) + float4((_16698 + (float3(float2(as_type<half2>(_1794._m0[_16537].x)), float2(as_type<half2>(_1794._m0[_16537].y)).x) * _14554)) * _16523, _16523);
                    float _14261 = _14257.w;
                    float3 _26738;
                    if (_14261 > 9.9999997473787516355514526367188e-06)
                    {
                        _26738 = mix(_25693, (fast::max(_14257.xyz, float3(0.0)) / float3(_14261)) * _14397.z, float3(_26223));
                    }
                    else
                    {
                        _26738 = _25693;
                    }
                    _26737 = _26738;
                }
                _25694 = _25693;
            }
            else
            {
                _25694 = _25644;
            }
            float3 _25922;
            if (_351._m34.x > 0.5)
            {
                float3 _25731;
                if (_5289)
                {
                    float3 _5419 = reflect(-_4795, _25553);
                    float _16763 = _5419.x;
                    float _16768 = _5419.z;
                    float2 _16800 = float2((precise::atan2((_351._m29.z * _16763) - (_351._m29.w * _16768), -((_351._m29.w * _16763) + (_351._m29.z * _16768))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5419.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16732 = _25508 * 5.0;
                    int _16735 = min(int(_16732), 4);
                    float2 _16821 = (_16800 * float2(_3100[_16735].zw)) - float2(0.5);
                    float2 _16823 = floor(_16821);
                    float2 _16826 = _16821 - _16823;
                    int _16829 = int(_16823.x);
                    int _16832 = int(_16823.y);
                    int _25717;
                    if (_16829 < 0)
                    {
                        _25717 = _16829 + _3100[_16735].z;
                    }
                    else
                    {
                        _25717 = _16829;
                    }
                    int _25718;
                    if (_25717 >= _3100[_16735].z)
                    {
                        _25718 = _25717 - _3100[_16735].z;
                    }
                    else
                    {
                        _25718 = _25717;
                    }
                    int _16852 = _25718 + 1;
                    int _26923 = (_16852 == _3100[_16735].z) ? 0 : _16852;
                    int _16867 = min((_16832 + 1), (_3100[_16735].w - 1));
                    int _16869 = max(_16832, 0);
                    float3 _16922 = float3(_16826.x);
                    int _16742 = _16735 + 1;
                    float2 _16954 = (_16800 * float2(_3100[_16742].zw)) - float2(0.5);
                    float2 _16956 = floor(_16954);
                    float2 _16959 = _16954 - _16956;
                    int _16962 = int(_16956.x);
                    int _16965 = int(_16956.y);
                    int _25724;
                    if (_16962 < 0)
                    {
                        _25724 = _16962 + _3100[_16742].z;
                    }
                    else
                    {
                        _25724 = _16962;
                    }
                    int _25725;
                    if (_25724 >= _3100[_16742].z)
                    {
                        _25725 = _25724 - _3100[_16742].z;
                    }
                    else
                    {
                        _25725 = _25724;
                    }
                    int _16985 = _25725 + 1;
                    int _26924 = (_16985 == _3100[_16742].z) ? 0 : _16985;
                    int _17000 = min((_16965 + 1), (_3100[_16742].w - 1));
                    int _17002 = max(_16965, 0);
                    float3 _17055 = float3(_16959.x);
                    float3 _16757 = mix(mix(mix(_3043.read(uint2((_3100[_16735].xy + int2(_25718, _16869))), 0).xyz, _3043.read(uint2((_3100[_16735].xy + int2(_26923, _16869))), 0).xyz, _16922), mix(_3043.read(uint2((_3100[_16735].xy + int2(_25718, _16867))), 0).xyz, _3043.read(uint2((_3100[_16735].xy + int2(_26923, _16867))), 0).xyz, _16922), float3(_16826.y)), mix(mix(_3043.read(uint2((_3100[_16742].xy + int2(_25725, _17002))), 0).xyz, _3043.read(uint2((_3100[_16742].xy + int2(_26924, _17002))), 0).xyz, _17055), mix(_3043.read(uint2((_3100[_16742].xy + int2(_25725, _17000))), 0).xyz, _3043.read(uint2((_3100[_16742].xy + int2(_26924, _17000))), 0).xyz, _17055), float3(_16959.y)), float3(_16732 - float(_16735))) * _351._m29.y;
                    _25731 = _16757;
                }
                else
                {
                    _25731 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4795, _25553).y * 0.5) + 0.5)) * _351._m8.w, _25644, float3(_25508));
                }
                float3 _5439 = reflect(-_4795, _25553);
                int _17121 = int(_351._m34.x);
                float _25747;
                float3 _25813;
                _25813 = float3(0.0);
                _25747 = 0.0;
                float _26751;
                float3 _26752;
                for (int _25746 = 0; _25746 < _17121; _25813 = _26752, _25747 = _26751, _25746++)
                {
                    if (_25747 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17133 = _25746 * 8;
                    float4 _17248 = as_type<float4>(_1794._m0[_17133]);
                    float4 _17254 = as_type<float4>(_1794._m0[_17133 + 1]);
                    float4 _17260 = as_type<float4>(_1794._m0[_17133 + 2]);
                    float3 _17222 = _17248.xyz;
                    float3 _17229 = _17254.xyz;
                    float3 _17236 = _17260.xyz;
                    float3 _17242 = float3(dot(_17222, in.m_4076) + _17248.w, dot(_17229, in.m_4076) + _17254.w, dot(_17236, in.m_4076) + _17260.w);
                    float4 _17266 = as_type<float4>(_1794._m0[_17133 + 3]);
                    float _17144 = _17266.w;
                    float _25748;
                    do
                    {
                        float3 _17278 = _17266.xyz - abs(_17242);
                        float _17286 = fast::min(_17278.x, fast::min(_17278.y, _17278.z));
                        if (_17286 <= 0.0)
                        {
                            _25748 = 0.0;
                            break;
                        }
                        if (_17144 <= 0.0)
                        {
                            _25748 = 1.0;
                            break;
                        }
                        float _17298 = fast::min(_17286 / _17144, 1.0);
                        _25748 = (_17298 * _17298) * (3.0 - (2.0 * _17298));
                        break;
                    } while(false);
                    if (_25748 <= 0.0)
                    {
                        _26752 = _25813;
                        _26751 = _25747;
                        continue;
                    }
                    float4 _17313 = as_type<float4>(_1794._m0[_17133 + 4]);
                    float4 _17319 = as_type<float4>(_1794._m0[_17133 + 5]);
                    float3 _17342 = float3(dot(_17222, _5439), dot(_17229, _5439), dot(_17236, _5439));
                    float3 _25750;
                    if (_17313.w > 0.5)
                    {
                        float3 _17166 = _17313.xyz;
                        float3 _17372 = -_17166;
                        float3 _17374 = fast::clamp(_17242, _17372, _17166);
                        float3 _17384 = step(float3(9.9999999747524270787835121154785e-07), abs(_17342));
                        float3 _17394 = mix(float3(1000000015047466219876688855040.0), (mix(_17372, _17166, step(float3(0.0), _17342)) - _17374) / mix(float3(9.9999999747524270787835121154785e-07), _17342, _17384), _17384);
                        float3 _17410 = (_17374 + (_17342 * fast::max(fast::min(_17394.x, fast::min(_17394.y, _17394.z)), 0.0))) - _17319.xyz;
                        float3 _25749;
                        if (dot(_17410, _17410) > 9.9999999600419720025001879548654e-13)
                        {
                            _25749 = fast::normalize(_17410);
                        }
                        else
                        {
                            _25749 = _17342;
                        }
                        _25750 = _25749;
                    }
                    else
                    {
                        _25750 = _17342;
                    }
                    int _17427 = int(((device uint*)&_1794._m0[_17133 + 6])[0u]);
                    float2 _17477 = float2((precise::atan2(_25750.x, -_25750.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25750.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17443 = _25508 * 5.0;
                    int _17446 = min(int(_17443), 4);
                    int _17517 = _17427 + _1865[_17446].x;
                    float2 _17524 = (_17477 * float2(_1865[_17446].yz)) - float2(0.5);
                    float2 _17526 = floor(_17524);
                    float2 _17529 = _17524 - _17526;
                    int _17532 = int(_17526.x);
                    int _17535 = int(_17526.y);
                    int _25751;
                    if (_17532 < 0)
                    {
                        _25751 = _17532 + _1865[_17446].y;
                    }
                    else
                    {
                        _25751 = _17532;
                    }
                    int _25752;
                    if (_25751 >= _1865[_17446].y)
                    {
                        _25752 = _25751 - _1865[_17446].y;
                    }
                    else
                    {
                        _25752 = _25751;
                    }
                    int _17555 = _25752 + 1;
                    int _26925 = (_17555 == _1865[_17446].y) ? 0 : _17555;
                    int _17623 = _17517 + (max(_17535, 0) * _1865[_17446].y);
                    int _17625 = _17623 + _25752;
                    int _17627 = _17625 >> 1;
                    uint2 _25758;
                    if ((_17625 & 1) == 0)
                    {
                        _25758 = _1794._m0[_17627].xy;
                    }
                    else
                    {
                        _25758 = _1794._m0[_17627].zw;
                    }
                    int _17663 = _17623 + _26925;
                    int _17665 = _17663 >> 1;
                    uint2 _25760;
                    if ((_17663 & 1) == 0)
                    {
                        _25760 = _1794._m0[_17665].xy;
                    }
                    else
                    {
                        _25760 = _1794._m0[_17665].zw;
                    }
                    int _17699 = _17517 + (min((_17535 + 1), (_1865[_17446].z - 1)) * _1865[_17446].y);
                    int _17701 = _17699 + _25752;
                    int _17703 = _17701 >> 1;
                    uint2 _25763;
                    if ((_17701 & 1) == 0)
                    {
                        _25763 = _1794._m0[_17703].xy;
                    }
                    else
                    {
                        _25763 = _1794._m0[_17703].zw;
                    }
                    int _17739 = _17699 + _26925;
                    int _17741 = _17739 >> 1;
                    uint2 _25764;
                    if ((_17739 & 1) == 0)
                    {
                        _25764 = _1794._m0[_17741].xy;
                    }
                    else
                    {
                        _25764 = _1794._m0[_17741].zw;
                    }
                    float3 _17601 = float3(_17529.x);
                    int _17452 = _17446 + 1;
                    int _17804 = _17427 + _1865[_17452].x;
                    float2 _17811 = (_17477 * float2(_1865[_17452].yz)) - float2(0.5);
                    float2 _17813 = floor(_17811);
                    float2 _17816 = _17811 - _17813;
                    int _17819 = int(_17813.x);
                    int _17822 = int(_17813.y);
                    int _25765;
                    if (_17819 < 0)
                    {
                        _25765 = _17819 + _1865[_17452].y;
                    }
                    else
                    {
                        _25765 = _17819;
                    }
                    int _25766;
                    if (_25765 >= _1865[_17452].y)
                    {
                        _25766 = _25765 - _1865[_17452].y;
                    }
                    else
                    {
                        _25766 = _25765;
                    }
                    int _17842 = _25766 + 1;
                    int _26926 = (_17842 == _1865[_17452].y) ? 0 : _17842;
                    int _17910 = _17804 + (max(_17822, 0) * _1865[_17452].y);
                    int _17912 = _17910 + _25766;
                    int _17914 = _17912 >> 1;
                    uint2 _25772;
                    if ((_17912 & 1) == 0)
                    {
                        _25772 = _1794._m0[_17914].xy;
                    }
                    else
                    {
                        _25772 = _1794._m0[_17914].zw;
                    }
                    int _17950 = _17910 + _26926;
                    int _17952 = _17950 >> 1;
                    uint2 _25774;
                    if ((_17950 & 1) == 0)
                    {
                        _25774 = _1794._m0[_17952].xy;
                    }
                    else
                    {
                        _25774 = _1794._m0[_17952].zw;
                    }
                    int _17986 = _17804 + (min((_17822 + 1), (_1865[_17452].z - 1)) * _1865[_17452].y);
                    int _17988 = _17986 + _25766;
                    int _17990 = _17988 >> 1;
                    uint2 _25777;
                    if ((_17988 & 1) == 0)
                    {
                        _25777 = _1794._m0[_17990].xy;
                    }
                    else
                    {
                        _25777 = _1794._m0[_17990].zw;
                    }
                    int _18026 = _17986 + _26926;
                    int _18028 = _18026 >> 1;
                    uint2 _25778;
                    if ((_18026 & 1) == 0)
                    {
                        _25778 = _1794._m0[_18028].xy;
                    }
                    else
                    {
                        _25778 = _1794._m0[_18028].zw;
                    }
                    float3 _17888 = float3(_17816.x);
                    float3 _17182 = mix(mix(mix(float3(float2(as_type<half2>(_25758.x)), float2(as_type<half2>(_25758.y)).x), float3(float2(as_type<half2>(_25760.x)), float2(as_type<half2>(_25760.y)).x), _17601), mix(float3(float2(as_type<half2>(_25763.x)), float2(as_type<half2>(_25763.y)).x), float3(float2(as_type<half2>(_25764.x)), float2(as_type<half2>(_25764.y)).x), _17601), float3(_17529.y)), mix(mix(float3(float2(as_type<half2>(_25772.x)), float2(as_type<half2>(_25772.y)).x), float3(float2(as_type<half2>(_25774.x)), float2(as_type<half2>(_25774.y)).x), _17888), mix(float3(float2(as_type<half2>(_25777.x)), float2(as_type<half2>(_25777.y)).x), float3(float2(as_type<half2>(_25778.x)), float2(as_type<half2>(_25778.y)).x), _17888), float3(_17816.y)), float3(_17443 - float(_17446))) * _17319.w;
                    float _17186 = _25748 * (1.0 - _25747);
                    _26752 = _25813 + (_17182 * _17186);
                    _26751 = _25747 + _17186;
                }
                float3 _17204 = _25813 + (_25731 * (1.0 - _25747));
                bool _5456;
                if (_4854)
                {
                    _5456 = _351._m33.z > 0.5;
                }
                else
                {
                    _5456 = _4854;
                }
                float3 _25923;
                if (_5456)
                {
                    float3 _25889;
                    do
                    {
                        float _18113 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4806, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25508));
                        if (_18113 <= 0.0)
                        {
                            _25889 = _17204;
                            break;
                        }
                        float4 _18138 = _351._m30 * float4(in.m_4076 + ((_24717 - (_351._m31.xyz * dot(_24717, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18151 = ((float2(_18138.x, -_18138.y) / float2(_18138.w)) * 0.5) + float2(0.5);
                        float _18155 = _351._m32.z * _25508;
                        float3 _25887;
                        float _25888;
                        _25888 = 0.0;
                        _25887 = float3(0.0);
                        for (int _25886 = 0; _25886 < 12; )
                        {
                            float _18162 = float(_25886);
                            float _18170 = _18162 * 2.3999631404876708984375;
                            float2 _18182 = _18151 + (float2(cos(_18170) * _351._m33.y, sin(_18170)) * (sqrt((_18162 + 0.5) * 0.083333335816860198974609375) * _18155));
                            float2 _18187 = fast::min(_18182, float2(1.0) - _18182);
                            float _18193 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18187.x, _18187.y));
                            float4 _18201 = _4389.sample(_3045, fast::clamp(_18182, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18203 = _18201.xyz;
                            _25888 += (_18201.w * _18193);
                            _25887 += ((_18203 / (float3(1.0) - fast::min(_18203, float3(0.99500000476837158203125)))) * _18193);
                            _25886++;
                            continue;
                        }
                        _25889 = mix(_17204, (_25887 * float3(0.083333335816860198974609375)) + (_17204 * (1.0 - (_25888 * 0.083333335816860198974609375))), float3(_18113));
                        break;
                    } while(false);
                    _25923 = _25889;
                }
                else
                {
                    _25923 = _17204;
                }
                _25922 = _25923;
            }
            else
            {
                _25922 = _25653;
            }
            _26181 = _5374 + (((_5363 * (_25694 - _25644)) + (_5358 * (_25922 - _25653))) * _25672);
        }
        else
        {
            _26181 = _5374;
        }
        float3 _26259;
        if (_351._m13.w > 0.5)
        {
            float2 _18267 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18295 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18267.y) * _351._m13.x) + _18267.x);
            uint _18297 = _18295 >> uint(2);
            uint _18299 = _18295 & 3u;
            uint _18303 = _4204._m0[_18297][_18299] & 65535u;
            uint _18305 = _4204._m0[_18297][_18299] >> uint(16);
            float3 _26180;
            _26180 = _26181;
            float3 _5585;
            spvUnsafeArray<float2, 3> _18869;
            spvUnsafeArray<float2, 3> _18870;
            spvUnsafeArray<float2, 3> _19232;
            spvUnsafeArray<float2, 3> _19233;
            for (uint _26024 = _18303; _26024 < (_18303 + _18305); _26180 = _5585, _26024++)
            {
                uint _18311 = _26024 / 3u;
                uint _18324 = (_4225._m0[_18311 >> uint(2)][_18311 & 3u] >> ((_26024 - (_18311 * 3u)) * 10u)) & 1023u;
                float3 _18341 = _4069._m0[_18324].xyz - in.m_4076;
                float _18344 = dot(_18341, _18341);
                float _18348 = _18344 * _4069._m0[_18324].w;
                float _18353 = fast::clamp(1.0 - (_18348 * _18348), 0.0, 1.0);
                float3 _18358 = _18341 * rsqrt(fast::max(_18344, 9.9999999392252902907785028219223e-09));
                float _18376 = fast::clamp((dot(-_18358, _4111._m0[_18324].xyz) * _4103._m0[_18324].w) + _4111._m0[_18324].w, 0.0, 1.0);
                float3 _18389 = _4103._m0[_18324].xyz * ((((_18353 * _18353) * _18376) * _18376) / fast::max(_18344, 9.9999997473787516355514526367188e-05));
                float3 _26178;
                if (_4811)
                {
                    float _26061;
                    do
                    {
                        uint _18427 = uint(_351._m21.z);
                        if (_18324 < _18427)
                        {
                            float _18449 = _351._m26[_18324].z * fast::max((_351._m15[_18324] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _18473 = _351._m15[_18324] * float4((in.m_4076 + (_4806 * (_18449 * _351._m25.x))) + (_18358 * (_18449 * _351._m25.y)), 1.0);
                            float _18475 = _18473.w;
                            if (_18475 <= 0.0)
                            {
                                _26061 = 1.0;
                                break;
                            }
                            float3 _18484 = _18473.xyz / float3(_18475);
                            float _18486 = _18484.x;
                            bool _18487 = _18486 < 0.0;
                            bool _18494;
                            if (!_18487)
                            {
                                _18494 = _18486 > 1.0;
                            }
                            else
                            {
                                _18494 = _18487;
                            }
                            bool _18501;
                            if (!_18494)
                            {
                                _18501 = _18484.y < 0.0;
                            }
                            else
                            {
                                _18501 = _18494;
                            }
                            bool _18508;
                            if (!_18501)
                            {
                                _18508 = _18484.y > 1.0;
                            }
                            else
                            {
                                _18508 = _18501;
                            }
                            bool _18515;
                            if (!_18508)
                            {
                                _18515 = _18484.z > 1.0;
                            }
                            else
                            {
                                _18515 = _18508;
                            }
                            if (_18515)
                            {
                                _26061 = 1.0;
                                break;
                            }
                            float _18521 = _18484.z;
                            float2 _18694 = _351._m26[_18324].xy + (_18484.xy * _351._m23.zw);
                            float2 _18707 = _351._m22.xy * 0.5;
                            float4 _18720 = float4(_351._m26[_18324].xy + _18707, (_351._m26[_18324].xy + _351._m23.zw) - _18707);
                            float _26059;
                            do
                            {
                                int _18737 = int(_351._m25.z);
                                if (_18737 > 0)
                                {
                                    float2 _18771 = _351._m22.xy * _351._m25.w;
                                    float _18773 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18781 = 1.0 / float(_18737);
                                    float _26057;
                                    float _26058;
                                    float2 _26060;
                                    _26060 = float2(cos(_18773), sin(_18773));
                                    _26058 = 0.0;
                                    _26057 = 0.0;
                                    for (int _26056 = 0; _26056 < _18737; )
                                    {
                                        float _18792 = (float(_26056) + 0.5) * _18781;
                                        float2 _18796 = _26060 * sqrt(_18792);
                                        float _18799 = 1.0 - (0.5 * _18792);
                                        _26060 = float2((_26060.x * (-0.7373688220977783203125)) - (_26060.y * 0.675490319728851318359375), (_26060.x * 0.675490319728851318359375) + (_26060.y * (-0.7373688220977783203125)));
                                        _26058 += _18799;
                                        _26057 += (_18799 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18694 + (_18796 * _18771), _18720.xy, _18720.zw), _18521).xy, _18521));
                                        _26056++;
                                        continue;
                                    }
                                    _26059 = _26057 / _26058;
                                    break;
                                }
                                float _26055;
                                do
                                {
                                    int _18885 = int(_351._m22.z);
                                    if (_18885 <= 0)
                                    {
                                        float2 _18895 = fast::clamp(_18694, _18720.xy, _18720.zw);
                                        _26055 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18895, _18521).xy, _18521);
                                        break;
                                    }
                                    float2 _18908 = (_18694 / _351._m22.xy) + float2(0.5);
                                    float2 _18909 = floor(_18908);
                                    float2 _18914 = _18908 - _18909;
                                    float2 _18917 = _18909 - float2(0.5);
                                    bool _18921 = _18885 == 1;
                                    if (_18921)
                                    {
                                        float2 _18924 = _18914 * 2.0;
                                        _18869[0] = float2(3.0) - _18924;
                                        _18869[1] = float2(1.0) + _18924;
                                        _18870[0] = ((float2(2.0) - _18914) / _18869[0]) - float2(1.0);
                                        _18870[1] = (_18914 / _18869[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18951 = _18914 * 3.0;
                                        _18869[0] = float2(4.0) - _18951;
                                        _18869[1] = float2(7.0);
                                        _18869[2] = float2(1.0) + _18951;
                                        _18870[0] = ((float2(3.0) - (_18914 * 2.0)) / _18869[0]) - float2(2.0);
                                        _18870[1] = (float2(3.0) + _18914) / _18869[1];
                                        _18870[2] = (_18914 / _18869[2]) + float2(2.0);
                                    }
                                    int _26928 = _18921 ? 2 : 3;
                                    int _26045;
                                    float _26048;
                                    _26048 = 0.0;
                                    _26045 = 0;
                                    float _26054;
                                    for (; _26045 < _26928; _26048 = _26054, _26045++)
                                    {
                                        _26054 = _26048;
                                        for (int _26051 = 0; _26051 < _26928; )
                                        {
                                            _26054 += ((_18869[_26051].x * _18869[_26045].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18917 + float2(_18870[_26051].x, _18870[_26045].y)), _18720.xy, _18720.zw), _18521).xy, _18521));
                                            _26051++;
                                            continue;
                                        }
                                    }
                                    _26055 = _26048 * (_18921 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26059 = _26055;
                                break;
                            } while(false);
                            _26061 = _26059;
                            break;
                        }
                        uint _18533 = _18324 - _18427;
                        if (_18533 >= uint(_351._m21.w))
                        {
                            _26061 = 1.0;
                            break;
                        }
                        float _18554 = _351._m27[_18533].w * length(in.m_4076 - _351._m27[_18533].xyz);
                        float3 _18572 = ((in.m_4076 + (_4806 * (_18554 * _351._m25.x))) + (_18358 * (_18554 * _351._m25.y))) - _351._m27[_18533].xyz;
                        float3 _18574 = abs(_18572);
                        float _18576 = _18574.x;
                        float _18578 = _18574.y;
                        bool _18579 = _18576 >= _18578;
                        bool _18587;
                        if (_18579)
                        {
                            _18587 = _18576 >= _18574.z;
                        }
                        else
                        {
                            _18587 = _18579;
                        }
                        float _26025;
                        int _26027;
                        if (_18587)
                        {
                            _26027 = (_18572.x > 0.0) ? 0 : 1;
                            _26025 = _18576;
                        }
                        else
                        {
                            float _18599 = _18574.z;
                            bool _18600 = _18578 >= _18599;
                            int _26028;
                            if (_18600)
                            {
                                _26028 = (_18572.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26028 = (_18572.z > 0.0) ? 4 : 5;
                            }
                            _26027 = _26028;
                            _26025 = _18600 ? _18578 : _18599;
                        }
                        if (_26025 <= 0.0)
                        {
                            _26061 = 1.0;
                            break;
                        }
                        float2 _18637 = float2(dot(_18572, _1272[_26027]), dot(_18572, _1281[_26027])) / float2(_26025 * _351._m24.z);
                        float _18644 = _351._m28[_18533].z + (_351._m28[_18533].w / _26025);
                        if (_18644 > 1.0)
                        {
                            _26061 = 1.0;
                            break;
                        }
                        float2 _18662 = _351._m28[_18533].xy + (float2(float(spvSMod(_26027, 3)), float(_26027 / 3)) * _351._m24.xy);
                        float2 _19057 = _18662 + (float2(0.5 + (0.5 * _18637.x), 0.5 - (0.5 * _18637.y)) * _351._m24.xy);
                        float2 _19070 = _351._m22.xy * 0.5;
                        float4 _19083 = float4(_18662 + _19070, (_18662 + _351._m24.xy) - _19070);
                        float _26043;
                        do
                        {
                            int _19100 = int(_351._m25.z);
                            if (_19100 > 0)
                            {
                                float2 _19134 = _351._m22.xy * _351._m25.w;
                                float _19136 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19144 = 1.0 / float(_19100);
                                float _26041;
                                float _26042;
                                float2 _26044;
                                _26044 = float2(cos(_19136), sin(_19136));
                                _26042 = 0.0;
                                _26041 = 0.0;
                                for (int _26040 = 0; _26040 < _19100; )
                                {
                                    float _19155 = (float(_26040) + 0.5) * _19144;
                                    float2 _19159 = _26044 * sqrt(_19155);
                                    float _19162 = 1.0 - (0.5 * _19155);
                                    _26044 = float2((_26044.x * (-0.7373688220977783203125)) - (_26044.y * 0.675490319728851318359375), (_26044.x * 0.675490319728851318359375) + (_26044.y * (-0.7373688220977783203125)));
                                    _26042 += _19162;
                                    _26041 += (_19162 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19057 + (_19159 * _19134), _19083.xy, _19083.zw), _18644).xy, _18644));
                                    _26040++;
                                    continue;
                                }
                                _26043 = _26041 / _26042;
                                break;
                            }
                            float _26039;
                            do
                            {
                                int _19248 = int(_351._m22.z);
                                if (_19248 <= 0)
                                {
                                    _26039 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19057, _19083.xy, _19083.zw), _18644).xy, _18644);
                                    break;
                                }
                                float2 _19271 = (_19057 / _351._m22.xy) + float2(0.5);
                                float2 _19272 = floor(_19271);
                                float2 _19277 = _19271 - _19272;
                                float2 _19280 = _19272 - float2(0.5);
                                bool _19284 = _19248 == 1;
                                if (_19284)
                                {
                                    float2 _19287 = _19277 * 2.0;
                                    _19232[0] = float2(3.0) - _19287;
                                    _19232[1] = float2(1.0) + _19287;
                                    _19233[0] = ((float2(2.0) - _19277) / _19232[0]) - float2(1.0);
                                    _19233[1] = (_19277 / _19232[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19314 = _19277 * 3.0;
                                    _19232[0] = float2(4.0) - _19314;
                                    _19232[1] = float2(7.0);
                                    _19232[2] = float2(1.0) + _19314;
                                    _19233[0] = ((float2(3.0) - (_19277 * 2.0)) / _19232[0]) - float2(2.0);
                                    _19233[1] = (float2(3.0) + _19277) / _19232[1];
                                    _19233[2] = (_19277 / _19232[2]) + float2(2.0);
                                }
                                int _26931 = _19284 ? 2 : 3;
                                int _26029;
                                float _26032;
                                _26032 = 0.0;
                                _26029 = 0;
                                float _26038;
                                for (; _26029 < _26931; _26032 = _26038, _26029++)
                                {
                                    _26038 = _26032;
                                    for (int _26035 = 0; _26035 < _26931; )
                                    {
                                        _26038 += ((_19232[_26035].x * _19232[_26029].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19280 + float2(_19233[_26035].x, _19233[_26029].y)), _19083.xy, _19083.zw), _18644).xy, _18644));
                                        _26035++;
                                        continue;
                                    }
                                }
                                _26039 = _26032 * (_19284 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26043 = _26039;
                            break;
                        } while(false);
                        _26061 = _26043;
                        break;
                    } while(false);
                    _26178 = _18389 * _26061;
                }
                else
                {
                    _26178 = _18389;
                }
                float3 _5537 = fast::normalize(_18358 + _4795);
                float _5542 = fast::clamp(dot(_24717, _18358), 0.0, 1.0);
                float _5547 = fast::clamp(dot(_24717, _5537), 0.0, 1.0);
                float3 _19419 = _5150 + (_13133 * powr(1.0 - fast::clamp(dot(_4795, _5537), 0.0, 1.0), 5.0));
                float _19433 = ((_5547 * _5547) * _13148) + 1.0;
                _5585 = _26180 + (((((float3(1.0) - _19419) * _5144) + ((_19419 * ((_13143 / ((3.1415927410125732421875 * _19433) * _19433)) * (0.5 / fast::max((_5542 * _13174) + (_25558 * sqrt(((_5542 * _5542) * _13170) + _13143)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5542) * _26178);
            }
            _26259 = _26180;
        }
        else
        {
            _26259 = _26181;
        }
        _26255 = _26259;
    }
    float4 _5602 = _5597.sample(_3045, _4456);
    float _5620 = -length(_4794);
    float _26345;
    if (_351._m9.w != 0.0)
    {
        float _5644 = _351._m9.w * (in.m_4076 - _351._m6.xyz).y;
        float _26342;
        if (abs(_5644) < 9.9999997473787516355514526367188e-05)
        {
            _26342 = 1.0 - (0.5 * _5644);
        }
        else
        {
            _26342 = (1.0 - exp(fast::min(-_5644, 60.0))) / _5644;
        }
        _26345 = 1.0 - exp((_5620 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26342);
    }
    else
    {
        _26345 = 1.0 - exp(_5620 * _351._m7.w);
    }
    float3 _26396;
    if (_351._m34.z > 0.5)
    {
        float3 _26356;
        if (_351._m29.x > 0.5)
        {
            float _19532 = (_351._m29.z * _24717.x) - (_351._m29.w * _24717.z);
            float _19545 = (_351._m29.w * _24717.x) + (_351._m29.z * _24717.z);
            float _19563 = 1.09254801273345947265625 * _19532;
            spvUnsafeArray<float, 9> _22548 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24717.y, 0.48860299587249755859375 * _19545, 0.48860299587249755859375 * _19532, _19563 * _24717.y, (1.09254801273345947265625 * _24717.y) * _19545, 0.3153919875621795654296875 * (((3.0 * _19545) * _19545) - 1.0), _19563 * _19545, 0.546274006366729736328125 * ((_19532 * _19532) - (_24717.y * _24717.y)) });
            spvUnsafeArray<float, 9> _19477 = _22548;
            float3 _26355;
            _26355 = float3(0.0);
            for (int _26354 = 0; _26354 < 9; )
            {
                _26355 += (_3043.read(uint2((int2(496, 256) + int2(_26354, 0))), 0).xyz * _19477[_26354]);
                _26354++;
                continue;
            }
            _26356 = fast::max(_26355, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26356 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24717.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26361;
        if (_351._m34.y > 0.5)
        {
            int _19740 = int(_351._m34.y);
            int _19743 = int(_351._m34.x);
            float3 _26360;
            _26360 = _26356;
            float3 _26781;
            for (int _26359 = 0; _26359 < _19740; _26360 = _26781, _26359++)
            {
                int _19755 = 8 * (_19743 + _26359);
                float4 _19964 = as_type<float4>(_1794._m0[_19755 + 3]);
                float4 _20008 = as_type<float4>(_1794._m0[_19755]);
                float4 _20014 = as_type<float4>(_1794._m0[_19755 + 1]);
                float4 _20020 = as_type<float4>(_1794._m0[_19755 + 2]);
                float3 _19982 = _20008.xyz;
                float _19986 = _20008.w;
                float3 _19989 = _20014.xyz;
                float _19993 = _20014.w;
                float3 _19996 = _20020.xyz;
                float _20000 = _20020.w;
                float3 _20002 = float3(dot(_19982, in.m_4076) + _19986, dot(_19989, in.m_4076) + _19993, dot(_19996, in.m_4076) + _20000);
                float3 _19764 = _19964.xyz;
                float _19766 = _19964.w;
                float _26570;
                do
                {
                    float3 _20032 = _19764 - abs(_20002);
                    float _20040 = fast::min(_20032.x, fast::min(_20032.y, _20032.z));
                    if (_20040 <= 0.0)
                    {
                        _26570 = 0.0;
                        break;
                    }
                    if (_19766 <= 0.0)
                    {
                        _26570 = 1.0;
                        break;
                    }
                    float _20052 = fast::min(_20040 / _19766, 1.0);
                    _26570 = (_20052 * _20052) * (3.0 - (2.0 * _20052));
                    break;
                } while(false);
                if (_26570 <= 0.0)
                {
                    _26781 = _26360;
                    continue;
                }
                float3 _19775 = as_type<float4>(_1794._m0[_19755 + 4]).xyz;
                float4 _20073 = as_type<float4>(_1794._m0[_19755 + 5]);
                int _20079 = int(((device uint*)&_1794._m0[_19755 + 6])[0u]);
                float _20089 = dot(_19982, _24717);
                float _20095 = dot(_19989, _24717);
                float _20101 = dot(_19996, _24717);
                float3 _20102 = float3(_20089, _20095, _20101);
                float3 _19795 = (in.m_4076 + (_24717 * _20073.x)) + (_4795 * _20073.y);
                float3 _19814 = fast::clamp((((float3(dot(_19982, _19795) + _19986, dot(_19989, _19795) + _19993, dot(_19996, _19795) + _20000) + _19764) / fast::max(_19764 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19775) - float3(0.5), float3(0.0), _19775 - float3(1.0));
                int3 _19816 = int3(_19775);
                int3 _19823 = min(int3(_19814), max((_19816 - int3(2)), int3(0)));
                float3 _19827 = _19814 - float3(_19823);
                float _20182 = 0.48860299587249755859375 * _20095;
                float _20185 = 0.48860299587249755859375 * _20101;
                float _20188 = 0.48860299587249755859375 * _20089;
                float _20193 = 1.09254801273345947265625 * _20089;
                float _20196 = _20193 * _20095;
                float _20202 = (1.09254801273345947265625 * _20095) * _20101;
                float _20210 = 0.3153919875621795654296875 * (((3.0 * _20101) * _20101) - 1.0);
                float _20216 = _20193 * _20101;
                float _20230 = 0.546274006366729736328125 * ((_20089 * _20089) - (_20095 * _20095));
                int3 _20249 = _19816 - int3(1);
                int3 _20250 = min(_19823, _20249);
                int _20255 = _19816.x;
                int _20259 = _19816.y;
                int _20267 = _20079 + ((_20250.x + (_20255 * (_20250.y + (_20259 * _20250.z)))) * 4);
                float3 _20270 = float3(1.0) - _19827;
                float3 _20288 = (((((float3(_20250) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _20298 = dot(_20288 * rsqrt(fast::max(dot(_20288, _20288), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                float _20301 = _20270.x;
                float _20303 = _20270.y;
                float _20304 = _20301 * _20303;
                float _20306 = _20270.z;
                int _20330 = _20267 + 3;
                float _20316 = ((_20304 * _20306) * ((0.25 * (_20298 * _20298)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20330])[1u])).y > 0.5);
                int _20360 = _20267 + 1;
                int _20364 = _20267 + 2;
                float2 _20376 = float2(as_type<half2>(_1794._m0[_20267].y));
                float2 _20385 = float2(as_type<half2>(_1794._m0[_20360].x));
                float2 _20394 = float2(as_type<half2>(_1794._m0[_20360].w));
                float2 _20403 = float2(as_type<half2>(_1794._m0[_20364].z));
                float3 _20491 = (((((((float3(float2(as_type<half2>(_1794._m0[_20267].x)), _20376.x) * 0.2820949852466583251953125) + (float3(_20376.y, float2(as_type<half2>(_1794._m0[_20267].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_20267].w)), _20385.x) * _20185)) + (float3(_20385.y, float2(as_type<half2>(_1794._m0[_20360].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20360].z)), _20394.x) * _20196)) + (float3(_20394.y, float2(as_type<half2>(_1794._m0[_20364].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_20364].y)), _20403.x) * _20210)) + (float3(_20403.y, float2(as_type<half2>(_1794._m0[_20364].w))) * _20216);
                int3 _20519 = min((_19823 + int3(1, 0, 0)), _20249);
                int _20536 = _20079 + ((_20519.x + (_20255 * (_20519.y + (_20259 * _20519.z)))) * 4);
                float3 _20557 = (((((float3(_20519) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _20567 = dot(_20557 * rsqrt(fast::max(dot(_20557, _20557), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                float _20573 = _19827.x * _20303;
                int _20599 = _20536 + 3;
                float _20585 = ((_20573 * _20306) * ((0.25 * (_20567 * _20567)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20599])[1u])).y > 0.5);
                int _20629 = _20536 + 1;
                int _20633 = _20536 + 2;
                float2 _20645 = float2(as_type<half2>(_1794._m0[_20536].y));
                float2 _20654 = float2(as_type<half2>(_1794._m0[_20629].x));
                float2 _20663 = float2(as_type<half2>(_1794._m0[_20629].w));
                float2 _20672 = float2(as_type<half2>(_1794._m0[_20633].z));
                float3 _20760 = (((((((float3(float2(as_type<half2>(_1794._m0[_20536].x)), _20645.x) * 0.2820949852466583251953125) + (float3(_20645.y, float2(as_type<half2>(_1794._m0[_20536].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_20536].w)), _20654.x) * _20185)) + (float3(_20654.y, float2(as_type<half2>(_1794._m0[_20629].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20629].z)), _20663.x) * _20196)) + (float3(_20663.y, float2(as_type<half2>(_1794._m0[_20633].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_20633].y)), _20672.x) * _20210)) + (float3(_20672.y, float2(as_type<half2>(_1794._m0[_20633].w))) * _20216);
                int3 _20788 = min((_19823 + int3(0, 1, 0)), _20249);
                int _20805 = _20079 + ((_20788.x + (_20255 * (_20788.y + (_20259 * _20788.z)))) * 4);
                float3 _20826 = (((((float3(_20788) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _20836 = dot(_20826 * rsqrt(fast::max(dot(_20826, _20826), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                float _20842 = _20301 * _19827.y;
                int _20868 = _20805 + 3;
                float _20854 = ((_20842 * _20306) * ((0.25 * (_20836 * _20836)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20868])[1u])).y > 0.5);
                int _20898 = _20805 + 1;
                int _20902 = _20805 + 2;
                float2 _20914 = float2(as_type<half2>(_1794._m0[_20805].y));
                float2 _20923 = float2(as_type<half2>(_1794._m0[_20898].x));
                float2 _20932 = float2(as_type<half2>(_1794._m0[_20898].w));
                float2 _20941 = float2(as_type<half2>(_1794._m0[_20902].z));
                float3 _21029 = (((((((float3(float2(as_type<half2>(_1794._m0[_20805].x)), _20914.x) * 0.2820949852466583251953125) + (float3(_20914.y, float2(as_type<half2>(_1794._m0[_20805].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_20805].w)), _20923.x) * _20185)) + (float3(_20923.y, float2(as_type<half2>(_1794._m0[_20898].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_20898].z)), _20932.x) * _20196)) + (float3(_20932.y, float2(as_type<half2>(_1794._m0[_20902].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_20902].y)), _20941.x) * _20210)) + (float3(_20941.y, float2(as_type<half2>(_1794._m0[_20902].w))) * _20216);
                int3 _21057 = min((_19823 + int3(1, 1, 0)), _20249);
                int _21074 = _20079 + ((_21057.x + (_20255 * (_21057.y + (_20259 * _21057.z)))) * 4);
                float3 _21095 = (((((float3(_21057) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _21105 = dot(_21095 * rsqrt(fast::max(dot(_21095, _21095), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                float _21111 = _19827.x * _19827.y;
                int _21137 = _21074 + 3;
                float _21123 = ((_21111 * _20306) * ((0.25 * (_21105 * _21105)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21137])[1u])).y > 0.5);
                int _21167 = _21074 + 1;
                int _21171 = _21074 + 2;
                float2 _21183 = float2(as_type<half2>(_1794._m0[_21074].y));
                float2 _21192 = float2(as_type<half2>(_1794._m0[_21167].x));
                float2 _21201 = float2(as_type<half2>(_1794._m0[_21167].w));
                float2 _21210 = float2(as_type<half2>(_1794._m0[_21171].z));
                float3 _21298 = (((((((float3(float2(as_type<half2>(_1794._m0[_21074].x)), _21183.x) * 0.2820949852466583251953125) + (float3(_21183.y, float2(as_type<half2>(_1794._m0[_21074].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_21074].w)), _21192.x) * _20185)) + (float3(_21192.y, float2(as_type<half2>(_1794._m0[_21167].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21167].z)), _21201.x) * _20196)) + (float3(_21201.y, float2(as_type<half2>(_1794._m0[_21171].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_21171].y)), _21210.x) * _20210)) + (float3(_21210.y, float2(as_type<half2>(_1794._m0[_21171].w))) * _20216);
                int3 _21326 = min((_19823 + int3(0, 0, 1)), _20249);
                int _21343 = _20079 + ((_21326.x + (_20255 * (_21326.y + (_20259 * _21326.z)))) * 4);
                float3 _21364 = (((((float3(_21326) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _21374 = dot(_21364 * rsqrt(fast::max(dot(_21364, _21364), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                int _21406 = _21343 + 3;
                float _21392 = ((_20304 * _19827.z) * ((0.25 * (_21374 * _21374)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21406])[1u])).y > 0.5);
                int _21436 = _21343 + 1;
                int _21440 = _21343 + 2;
                float2 _21452 = float2(as_type<half2>(_1794._m0[_21343].y));
                float2 _21461 = float2(as_type<half2>(_1794._m0[_21436].x));
                float2 _21470 = float2(as_type<half2>(_1794._m0[_21436].w));
                float2 _21479 = float2(as_type<half2>(_1794._m0[_21440].z));
                float3 _21567 = (((((((float3(float2(as_type<half2>(_1794._m0[_21343].x)), _21452.x) * 0.2820949852466583251953125) + (float3(_21452.y, float2(as_type<half2>(_1794._m0[_21343].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_21343].w)), _21461.x) * _20185)) + (float3(_21461.y, float2(as_type<half2>(_1794._m0[_21436].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21436].z)), _21470.x) * _20196)) + (float3(_21470.y, float2(as_type<half2>(_1794._m0[_21440].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_21440].y)), _21479.x) * _20210)) + (float3(_21479.y, float2(as_type<half2>(_1794._m0[_21440].w))) * _20216);
                float4 _19894 = (((float4((_20491 + (float3(float2(as_type<half2>(_1794._m0[_20330].x)), float2(as_type<half2>(_1794._m0[_20330].y)).x) * _20230)) * _20316, _20316) + float4((_20760 + (float3(float2(as_type<half2>(_1794._m0[_20599].x)), float2(as_type<half2>(_1794._m0[_20599].y)).x) * _20230)) * _20585, _20585)) + float4((_21029 + (float3(float2(as_type<half2>(_1794._m0[_20868].x)), float2(as_type<half2>(_1794._m0[_20868].y)).x) * _20230)) * _20854, _20854)) + float4((_21298 + (float3(float2(as_type<half2>(_1794._m0[_21137].x)), float2(as_type<half2>(_1794._m0[_21137].y)).x) * _20230)) * _21123, _21123)) + float4((_21567 + (float3(float2(as_type<half2>(_1794._m0[_21406].x)), float2(as_type<half2>(_1794._m0[_21406].y)).x) * _20230)) * _21392, _21392);
                int3 _21595 = min((_19823 + int3(1, 0, 1)), _20249);
                int _21612 = _20079 + ((_21595.x + (_20255 * (_21595.y + (_20259 * _21595.z)))) * 4);
                float3 _21633 = (((((float3(_21595) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _21643 = dot(_21633 * rsqrt(fast::max(dot(_21633, _21633), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                int _21675 = _21612 + 3;
                float _21661 = ((_20573 * _19827.z) * ((0.25 * (_21643 * _21643)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21675])[1u])).y > 0.5);
                int _21705 = _21612 + 1;
                int _21709 = _21612 + 2;
                float2 _21721 = float2(as_type<half2>(_1794._m0[_21612].y));
                float2 _21730 = float2(as_type<half2>(_1794._m0[_21705].x));
                float2 _21739 = float2(as_type<half2>(_1794._m0[_21705].w));
                float2 _21748 = float2(as_type<half2>(_1794._m0[_21709].z));
                float3 _21836 = (((((((float3(float2(as_type<half2>(_1794._m0[_21612].x)), _21721.x) * 0.2820949852466583251953125) + (float3(_21721.y, float2(as_type<half2>(_1794._m0[_21612].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_21612].w)), _21730.x) * _20185)) + (float3(_21730.y, float2(as_type<half2>(_1794._m0[_21705].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21705].z)), _21739.x) * _20196)) + (float3(_21739.y, float2(as_type<half2>(_1794._m0[_21709].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_21709].y)), _21748.x) * _20210)) + (float3(_21748.y, float2(as_type<half2>(_1794._m0[_21709].w))) * _20216);
                int3 _21864 = min((_19823 + int3(0, 1, 1)), _20249);
                int _21881 = _20079 + ((_21864.x + (_20255 * (_21864.y + (_20259 * _21864.z)))) * 4);
                float3 _21902 = (((((float3(_21864) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _21912 = dot(_21902 * rsqrt(fast::max(dot(_21902, _21902), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                int _21944 = _21881 + 3;
                float _21930 = ((_20842 * _19827.z) * ((0.25 * (_21912 * _21912)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21944])[1u])).y > 0.5);
                int _21974 = _21881 + 1;
                int _21978 = _21881 + 2;
                float2 _21990 = float2(as_type<half2>(_1794._m0[_21881].y));
                float2 _21999 = float2(as_type<half2>(_1794._m0[_21974].x));
                float2 _22008 = float2(as_type<half2>(_1794._m0[_21974].w));
                float2 _22017 = float2(as_type<half2>(_1794._m0[_21978].z));
                float3 _22105 = (((((((float3(float2(as_type<half2>(_1794._m0[_21881].x)), _21990.x) * 0.2820949852466583251953125) + (float3(_21990.y, float2(as_type<half2>(_1794._m0[_21881].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_21881].w)), _21999.x) * _20185)) + (float3(_21999.y, float2(as_type<half2>(_1794._m0[_21974].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_21974].z)), _22008.x) * _20196)) + (float3(_22008.y, float2(as_type<half2>(_1794._m0[_21978].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_21978].y)), _22017.x) * _20210)) + (float3(_22017.y, float2(as_type<half2>(_1794._m0[_21978].w))) * _20216);
                int3 _22133 = min((_19823 + int3(1)), _20249);
                int _22150 = _20079 + ((_22133.x + (_20255 * (_22133.y + (_20259 * _22133.z)))) * 4);
                float3 _22171 = (((((float3(_22133) + float3(0.5)) / _19775) * _19764) * 2.0) - _19764) - _20002;
                float _22181 = dot(_22171 * rsqrt(fast::max(dot(_22171, _22171), 1.0000000133514319600180897396058e-10)), _20102) + 1.0;
                int _22213 = _22150 + 3;
                float _22199 = ((_21111 * _19827.z) * ((0.25 * (_22181 * _22181)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_22213])[1u])).y > 0.5);
                int _22243 = _22150 + 1;
                int _22247 = _22150 + 2;
                float2 _22259 = float2(as_type<half2>(_1794._m0[_22150].y));
                float2 _22268 = float2(as_type<half2>(_1794._m0[_22243].x));
                float2 _22277 = float2(as_type<half2>(_1794._m0[_22243].w));
                float2 _22286 = float2(as_type<half2>(_1794._m0[_22247].z));
                float3 _22374 = (((((((float3(float2(as_type<half2>(_1794._m0[_22150].x)), _22259.x) * 0.2820949852466583251953125) + (float3(_22259.y, float2(as_type<half2>(_1794._m0[_22150].z))) * _20182)) + (float3(float2(as_type<half2>(_1794._m0[_22150].w)), _22268.x) * _20185)) + (float3(_22268.y, float2(as_type<half2>(_1794._m0[_22243].y))) * _20188)) + (float3(float2(as_type<half2>(_1794._m0[_22243].z)), _22277.x) * _20196)) + (float3(_22277.y, float2(as_type<half2>(_1794._m0[_22247].x))) * _20202)) + (float3(float2(as_type<half2>(_1794._m0[_22247].y)), _22286.x) * _20210)) + (float3(_22286.y, float2(as_type<half2>(_1794._m0[_22247].w))) * _20216);
                float4 _19933 = ((_19894 + float4((_21836 + (float3(float2(as_type<half2>(_1794._m0[_21675].x)), float2(as_type<half2>(_1794._m0[_21675].y)).x) * _20230)) * _21661, _21661)) + float4((_22105 + (float3(float2(as_type<half2>(_1794._m0[_21944].x)), float2(as_type<half2>(_1794._m0[_21944].y)).x) * _20230)) * _21930, _21930)) + float4((_22374 + (float3(float2(as_type<half2>(_1794._m0[_22213].x)), float2(as_type<half2>(_1794._m0[_22213].y)).x) * _20230)) * _22199, _22199);
                float _19937 = _19933.w;
                float3 _26782;
                if (_19937 > 9.9999997473787516355514526367188e-06)
                {
                    _26782 = mix(_26360, (fast::max(_19933.xyz, float3(0.0)) / float3(_19937)) * _20073.z, float3(_26570));
                }
                else
                {
                    _26782 = _26360;
                }
                _26781 = _26782;
            }
            _26361 = _26360;
        }
        else
        {
            _26361 = _26356;
        }
        _26396 = _26361 * _25672;
    }
    else
    {
        _26396 = mix(mix(_26255, _25517, float3(_3388._m1.y)) + ((_3388._m5.xyz * _5602.xyz) * (float3(1.0) + in.m_4808.yzw)), _351._m7.xyz, float3(_26345));
    }
    float3 _26397;
    if (_351._m33.w > 0.5)
    {
        _26397 = _26396 / (float3(1.0) + _26396);
    }
    else
    {
        _26397 = _26396;
    }
    out.m_5744 = float4(_26397, in.m_4475.w);
    float2 _26569;
    do
    {
        if (in.m_5754.w <= 0.0)
        {
            _26569 = float2(0.0);
            break;
        }
        _26569 = ((in.m_5754.xy / float2(in.m_5754.w)) - (in.m_5753.xy / float2(in.m_5753.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5752 = _26569;
    return out;
}

