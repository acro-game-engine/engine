// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 1b54b179ed1fad2e
// glsl-fnv1a64: f3a42055fb35704b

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

constant float3 _24462 = {};
constant float2 _24500 = {};
constant float4 _24515 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1865 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3100 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5763 [[color(0)]];
    float2 m_5771 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4076 [[user(locn0)]];
    float3 m_3457 [[user(locn1)]];
    float2 m_4442 [[user(locn2)]];
    float4 m_4475 [[user(locn3)]];
    float3 m_3490 [[user(locn4)]];
    float4 m_4817 [[user(locn5)]];
    float4 m_5772 [[user(locn6)]];
    float4 m_5773 [[user(locn7)]];
    float4 m_3462 [[user(locn8)]];
    float4 m_4508 [[user(locn9)]];
    float4 m_5121 [[user(locn10)]];
    float3 m_3596 [[user(locn11)]];
    float3 m_3598 [[user(locn12)]];
    float3 m_3600 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3386& _3388 [[buffer(2)]], constant _4067& _4069 [[buffer(3)]], constant _4101& _4103 [[buffer(4)]], constant _4109& _4111 [[buffer(5)]], constant _4202& _4204 [[buffer(6)]], constant _4223& _4225 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1792& _1794 [[buffer(21)]], const device _1474& _1476 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4466 [[texture(1)]], texture2d<float> _4896 [[texture(2)]], texture2d<float> _3852 [[texture(3)]], texture2d<float> _4389 [[texture(4)]], texture2d<float> _5613 [[texture(5)]], texture2d<float> _3043 [[texture(6)]], texture2d<float> _3144 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3045 [[sampler(1)]], sampler _3146 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4456 = float2(dot(_3388._m2.xy, in.m_4442) + _3388._m2.z, dot(_3388._m3.xy, in.m_4442) + _3388._m3.z);
    bool _4460 = _3388._m7.x > 0.0;
    float4 _24431;
    float3 _24449;
    float3 _24469;
    float2 _24488;
    float4 _24507;
    float2 _24532;
    float4 _24552;
    float2 _24579;
    float4 _24601;
    if (_4460)
    {
        float3 _5888 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * fast::normalize(in.m_3457));
        float3 _5894 = fast::max(abs(_5888) - float3(0.5), float3(0.0));
        float3 _5897 = _5894 * _5894;
        float3 _5909 = _5897 / float3(fast::max((_5897.x + _5897.y) + _5897.z, 9.9999999392252902907785028219223e-09));
        float3 _5912 = in.m_3490 * _3388._m7.x;
        float3 _5914 = dfdx(in.m_3490);
        float3 _5916 = _5914 * _3388._m7.x;
        float3 _5918 = dfdy(in.m_3490);
        float3 _5920 = _5918 * _3388._m7.x;
        bool _5979 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float2 _24419;
        if (_5979)
        {
            _24419 = _5912.yz;
        }
        else
        {
            _24419 = float2(_5912.z, -_5912.y);
        }
        float2 _5928 = _24419 + _3388._m7.zw;
        bool _5996 = _3388._m7.y > 1.5;
        float2 _24420;
        if (_5996)
        {
            _24420 = _5912.zx;
        }
        else
        {
            _24420 = _5912.xz;
        }
        float2 _5933 = _24420 + _3388._m7.zw;
        float2 _24421;
        if (_5979)
        {
            _24421 = _5912.yx;
        }
        else
        {
            _24421 = float2(_5912.x, -_5912.y);
        }
        float2 _5938 = _24421 + _3388._m7.zw;
        float2 _24422;
        if (_5979)
        {
            _24422 = _5916.yz;
        }
        else
        {
            _24422 = float2(_5916.z, -_5916.y);
        }
        float2 _24423;
        if (_5979)
        {
            _24423 = _5920.yz;
        }
        else
        {
            _24423 = float2(_5920.z, -_5920.y);
        }
        float4 _5949 = float4(_24422, _24423);
        float2 _24424;
        if (_5996)
        {
            _24424 = _5916.zx;
        }
        else
        {
            _24424 = _5916.xz;
        }
        float2 _24425;
        if (_5996)
        {
            _24425 = _5920.zx;
        }
        else
        {
            _24425 = _5920.xz;
        }
        float4 _5960 = float4(_24424, _24425);
        float2 _24426;
        if (_5979)
        {
            _24426 = _5916.yx;
        }
        else
        {
            _24426 = float2(_5916.x, -_5916.y);
        }
        float2 _24427;
        if (_5979)
        {
            _24427 = _5920.yx;
        }
        else
        {
            _24427 = float2(_5920.x, -_5920.y);
        }
        float4 _5971 = float4(_24426, _24427);
        float _6135 = _5909.x;
        float4 _24428;
        if (_6135 > 0.0)
        {
            _24428 = _4466.sample(_3045, _5928, gradient2d(_5949.xy, _5949.zw)) * _6135;
        }
        else
        {
            _24428 = float4(0.0);
        }
        float _6154 = _5909.y;
        float4 _24429;
        if (_6154 > 0.0)
        {
            _24429 = _24428 + (_4466.sample(_3045, _5933, gradient2d(_5960.xy, _5960.zw)) * _6154);
        }
        else
        {
            _24429 = _24428;
        }
        float _6173 = _5909.z;
        float4 _24430;
        if (_6173 > 0.0)
        {
            _24430 = _24429 + (_4466.sample(_3045, _5938, gradient2d(_5971.xy, _5971.zw)) * _6173);
        }
        else
        {
            _24430 = _24429;
        }
        _24601 = _5971;
        _24579 = _5938;
        _24552 = _5960;
        _24532 = _5933;
        _24507 = _5949;
        _24488 = _5928;
        _24469 = _5909;
        _24449 = _5888;
        _24431 = _24430;
    }
    else
    {
        _24601 = _24515;
        _24579 = _24500;
        _24552 = _24515;
        _24532 = _24500;
        _24507 = _24515;
        _24488 = _24500;
        _24469 = _24462;
        _24449 = _24462;
        _24431 = _4466.sample(_3045, _4456);
    }
    if ((_3388._m0.w * _24431.w) < _3388._m6.x)
    {
        discard_fragment();
    }
    float3 _4512 = ((in.m_4475.xyz * _3388._m0.xyz) * _24431.xyz) * in.m_4508.xyz;
    float3 _24434;
    if (_3388._m1.x > 0.5)
    {
        float2 _4527 = floor(in.m_4076.xz * float2(0.5));
        _24434 = _4512 * ((mod(abs(_4527.x + _4527.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24434 = _4512;
    }
    float3 _24806;
    float _25395;
    float2 _25469;
    if (_3388._m3.w > 0.5)
    {
        float3 _6250;
        float2 _6257;
        float _24432;
        do
        {
            float3 _6221 = float4(_3388._m2.w, _3388._m3.w, 0.0, 0.0).xyy;
            float3 _6224 = floor(_6221 * float3(1.52587890625e-05));
            float3 _6229 = _6221 - (_6224 * 65536.0);
            float3 _6232 = floor(_6229 * float3(0.00390625));
            float3 _6240 = _6229 - (_6232 * 256.0);
            _6250 = (float3(_6240.x, _6232.x, _6224.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6257 = float2(_6240.y, _6232.y) * float2(0.0039215688593685626983642578125);
            float _6260 = _6224.y - 128.0;
            float _6266 = floor(_6260 * 0.03125) * 0.3333333432674407958984375;
            float3 _6272 = fast::normalize(in.m_3457);
            float _6276 = dot(_6272, in.m_3462.xyz);
            float _6288 = (_6276 / fast::max(length(in.m_3462.xyz - (_6272 * _6276)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6288) < (-2.0))
            {
                _24432 = 0.0;
                break;
            }
            float3 _6296 = in.m_3490 * (4.0 * exp2(mod(_6260, 32.0) * 0.3333333432674407958984375));
            float3 _6340 = floor(_6296);
            float3 _6343 = _6296 - _6340;
            float3 _6351 = (_6343 * _6343) * (float3(3.0) - (_6343 * 2.0));
            uint3 _6418 = uint3(int3(_6340));
            uint _6431 = (((_6418.x * 1597334677u) ^ (_6418.y * 3812015801u)) ^ (_6418.z * 2798796415u)) * 1597334677u;
            uint3 _6446 = uint3(int3(_6340 + float3(1.0, 0.0, 0.0)));
            uint _6459 = (((_6446.x * 1597334677u) ^ (_6446.y * 3812015801u)) ^ (_6446.z * 2798796415u)) * 1597334677u;
            float _6360 = _6351.x;
            uint3 _6474 = uint3(int3(_6340 + float3(0.0, 1.0, 0.0)));
            uint _6487 = (((_6474.x * 1597334677u) ^ (_6474.y * 3812015801u)) ^ (_6474.z * 2798796415u)) * 1597334677u;
            uint3 _6502 = uint3(int3(_6340 + float3(1.0, 1.0, 0.0)));
            uint _6515 = (((_6502.x * 1597334677u) ^ (_6502.y * 3812015801u)) ^ (_6502.z * 2798796415u)) * 1597334677u;
            float _6376 = _6351.y;
            uint3 _6530 = uint3(int3(_6340 + float3(0.0, 0.0, 1.0)));
            uint _6543 = (((_6530.x * 1597334677u) ^ (_6530.y * 3812015801u)) ^ (_6530.z * 2798796415u)) * 1597334677u;
            uint3 _6558 = uint3(int3(_6340 + float3(1.0, 0.0, 1.0)));
            uint _6571 = (((_6558.x * 1597334677u) ^ (_6558.y * 3812015801u)) ^ (_6558.z * 2798796415u)) * 1597334677u;
            uint3 _6586 = uint3(int3(_6340 + float3(0.0, 1.0, 1.0)));
            uint _6599 = (((_6586.x * 1597334677u) ^ (_6586.y * 3812015801u)) ^ (_6586.z * 2798796415u)) * 1597334677u;
            uint3 _6614 = uint3(int3(_6340 + float3(1.0)));
            uint _6627 = (((_6614.x * 1597334677u) ^ (_6614.y * 3812015801u)) ^ (_6614.z * 2798796415u)) * 1597334677u;
            float3 _6302 = (_6296 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6653 = floor(_6302);
            float3 _6656 = _6302 - _6653;
            float3 _6664 = (_6656 * _6656) * (float3(3.0) - (_6656 * 2.0));
            uint3 _6731 = uint3(int3(_6653));
            uint _6744 = (((_6731.x * 1597334677u) ^ (_6731.y * 3812015801u)) ^ (_6731.z * 2798796415u)) * 1597334677u;
            uint3 _6759 = uint3(int3(_6653 + float3(1.0, 0.0, 0.0)));
            uint _6772 = (((_6759.x * 1597334677u) ^ (_6759.y * 3812015801u)) ^ (_6759.z * 2798796415u)) * 1597334677u;
            float _6673 = _6664.x;
            uint3 _6787 = uint3(int3(_6653 + float3(0.0, 1.0, 0.0)));
            uint _6800 = (((_6787.x * 1597334677u) ^ (_6787.y * 3812015801u)) ^ (_6787.z * 2798796415u)) * 1597334677u;
            uint3 _6815 = uint3(int3(_6653 + float3(1.0, 1.0, 0.0)));
            uint _6828 = (((_6815.x * 1597334677u) ^ (_6815.y * 3812015801u)) ^ (_6815.z * 2798796415u)) * 1597334677u;
            float _6689 = _6664.y;
            uint3 _6843 = uint3(int3(_6653 + float3(0.0, 0.0, 1.0)));
            uint _6856 = (((_6843.x * 1597334677u) ^ (_6843.y * 3812015801u)) ^ (_6843.z * 2798796415u)) * 1597334677u;
            uint3 _6871 = uint3(int3(_6653 + float3(1.0, 0.0, 1.0)));
            uint _6884 = (((_6871.x * 1597334677u) ^ (_6871.y * 3812015801u)) ^ (_6871.z * 2798796415u)) * 1597334677u;
            uint3 _6899 = uint3(int3(_6653 + float3(0.0, 1.0, 1.0)));
            uint _6912 = (((_6899.x * 1597334677u) ^ (_6899.y * 3812015801u)) ^ (_6899.z * 2798796415u)) * 1597334677u;
            uint3 _6927 = uint3(int3(_6653 + float3(1.0)));
            uint _6940 = (((_6927.x * 1597334677u) ^ (_6927.y * 3812015801u)) ^ (_6927.z * 2798796415u)) * 1597334677u;
            float _6307 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6266);
            float _6311 = ((mix(mix(mix(float((_6431 ^ (_6431 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6459 ^ (_6459 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6360), mix(float((_6487 ^ (_6487 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6515 ^ (_6515 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6360), _6376), mix(mix(float((_6543 ^ (_6543 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6571 ^ (_6571 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6360), mix(float((_6599 ^ (_6599 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6627 ^ (_6627 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6360), _6376), _6351.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6744 ^ (_6744 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6772 ^ (_6772 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6673), mix(float((_6800 ^ (_6800 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6828 ^ (_6828 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6673), _6689), mix(mix(float((_6856 ^ (_6856 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6884 ^ (_6884 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6673), mix(float((_6912 ^ (_6912 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6940 ^ (_6940 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6673), _6689), _6664.z) * 0.3499999940395355224609375)) - 0.5;
            _24432 = smoothstep(-_6307, _6307, (_6288 + (-24.450000762939453125)) + (_6311 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6266)));
            break;
        } while(false);
        _25469 = _6257;
        _25395 = _24432;
        _24806 = mix(_24434, (in.m_4475.xyz * _6250) * mix(float3(1.0), _24431.xyz * 2.0, float3(0.5)), float3(_24432));
    }
    else
    {
        _25469 = float2(0.0);
        _25395 = 0.0;
        _24806 = _24434;
    }
    float3 _4569 = fast::normalize(in.m_3457);
    bool _4573 = _3388._m6.w < (-0.5);
    float3 _24438;
    float3 _24446;
    float4 _25278;
    if (_4573)
    {
        float4 _4583 = _4389.sample(_3045, in.m_4442);
        float3 _4593 = in.m_3462.xyz - (_4569 * dot(_4569, in.m_3462.xyz));
        float3 _24437;
        if (dot(_4593, _4593) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4601 = fast::normalize(_4593);
            _24437 = fast::normalize(((_4601 * ((_4583.x * 2.0) - 1.0)) + ((cross(_4569, _4601) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * ((_4583.y * 2.0) - 1.0))) + (_4569 * ((_4583.z * 2.0) - 1.0)));
        }
        else
        {
            _24437 = _4569;
        }
        float3 _24464;
        if (_4460)
        {
            _24464 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * _24437);
        }
        else
        {
            _24464 = _24449;
        }
        _25278 = _4583;
        _24446 = _24464;
        _24438 = _24437;
    }
    else
    {
        _25278 = float4(0.5, 0.5, 1.0, 1.0);
        _24446 = _24449;
        _24438 = _4569;
    }
    bool _4657 = _3388._m6.y > 0.5;
    float3 _24624;
    if (_4657 && _4460)
    {
        bool _6987 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float3 _6990 = sign(_24446 + float3(9.9999999747524270787835121154785e-07));
        float3 _24570;
        if (_24469.x > 0.0)
        {
            bool3 _6996 = bool3(_6987);
            float3 _6997 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6996);
            float3 _7000 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6996);
            float3 _7005 = float3(_6990.x, 0.0, 0.0);
            float4 _7118 = _3852.sample(_3045, _24488, gradient2d(_24507.xy, _24507.zw));
            float3 _24520;
            if (_3388._m6.z > 0.5)
            {
                float2 _24519;
                if (_3388._m6.z > 1.5)
                {
                    _24519 = _7118.xw;
                }
                else
                {
                    _24519 = _7118.xy;
                }
                float2 _7180 = (_24519 * 2.0) - float2(1.0);
                _24520 = float3(_7180, sqrt(fast::clamp(1.0 - dot(_7180, _7180), 0.0, 1.0)));
            }
            else
            {
                _24520 = (_7118.xyz * 2.0) - float3(1.0);
            }
            float2 _7202 = _24520.xy * _3388._m4.z;
            float3 _22963 = _24520;
            _22963.x = _7202.x;
            _22963.y = _7202.y;
            float3 _7130 = float3(dot(_24446, _6997), dot(_24446, _7000), dot(_24446, _7005)) + float3(0.0, 0.0, 1.0);
            float3 _7132 = _22963 * float3(-1.0, -1.0, 1.0);
            float3 _7143 = ((_7130 * dot(_7130, _7132)) / float3(_7130.z)) - _7132;
            _24570 = (((_6997 * _7143.x) + (_7000 * _7143.y)) + (_7005 * _7143.z)) * _24469.x;
        }
        else
        {
            _24570 = float3(0.0);
        }
        float3 _24619;
        if (_24469.y > 0.0)
        {
            bool3 _7021 = bool3(_3388._m7.y > 1.5);
            float3 _7022 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7021);
            float3 _7026 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7021);
            float3 _7031 = float3(0.0, _6990.y, 0.0);
            float4 _7223 = _3852.sample(_3045, _24532, gradient2d(_24552.xy, _24552.zw));
            float3 _24564;
            if (_3388._m6.z > 0.5)
            {
                float2 _24563;
                if (_3388._m6.z > 1.5)
                {
                    _24563 = _7223.xw;
                }
                else
                {
                    _24563 = _7223.xy;
                }
                float2 _7285 = (_24563 * 2.0) - float2(1.0);
                _24564 = float3(_7285, sqrt(fast::clamp(1.0 - dot(_7285, _7285), 0.0, 1.0)));
            }
            else
            {
                _24564 = (_7223.xyz * 2.0) - float3(1.0);
            }
            float2 _7307 = _24564.xy * _3388._m4.z;
            float3 _22974 = _24564;
            _22974.x = _7307.x;
            _22974.y = _7307.y;
            float3 _7235 = float3(dot(_24446, _7022), dot(_24446, _7026), dot(_24446, _7031)) + float3(0.0, 0.0, 1.0);
            float3 _7237 = _22974 * float3(-1.0, -1.0, 1.0);
            float3 _7248 = ((_7235 * dot(_7235, _7237)) / float3(_7235.z)) - _7237;
            _24619 = _24570 + ((((_7022 * _7248.x) + (_7026 * _7248.y)) + (_7031 * _7248.z)) * _24469.y);
        }
        else
        {
            _24619 = _24570;
        }
        float3 _24620;
        if (_24469.z > 0.0)
        {
            bool3 _7046 = bool3(_6987);
            float3 _7047 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7046);
            float3 _7050 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7046);
            float3 _7055 = float3(0.0, 0.0, _6990.z);
            float4 _7328 = _3852.sample(_3045, _24579, gradient2d(_24601.xy, _24601.zw));
            float3 _24613;
            if (_3388._m6.z > 0.5)
            {
                float2 _24612;
                if (_3388._m6.z > 1.5)
                {
                    _24612 = _7328.xw;
                }
                else
                {
                    _24612 = _7328.xy;
                }
                float2 _7390 = (_24612 * 2.0) - float2(1.0);
                _24613 = float3(_7390, sqrt(fast::clamp(1.0 - dot(_7390, _7390), 0.0, 1.0)));
            }
            else
            {
                _24613 = (_7328.xyz * 2.0) - float3(1.0);
            }
            float2 _7412 = _24613.xy * _3388._m4.z;
            float3 _22985 = _24613;
            _22985.x = _7412.x;
            _22985.y = _7412.y;
            float3 _7340 = float3(dot(_24446, _7047), dot(_24446, _7050), dot(_24446, _7055)) + float3(0.0, 0.0, 1.0);
            float3 _7342 = _22985 * float3(-1.0, -1.0, 1.0);
            float3 _7353 = ((_7340 * dot(_7340, _7342)) / float3(_7340.z)) - _7342;
            _24620 = _24619 + ((((_7047 * _7353.x) + (_7050 * _7353.y)) + (_7055 * _7353.z)) * _24469.z);
        }
        else
        {
            _24620 = _24619;
        }
        float3 _7076 = cross(in.m_3596, in.m_3598);
        _24624 = fast::normalize((float3x3(cross(in.m_3598, in.m_3600), cross(in.m_3600, in.m_3596), _7076) * _24620) * ((dot(_7076, in.m_3600) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24625;
        if (_4657)
        {
            float3 _4678 = in.m_3462.xyz - (_24438 * dot(_24438, in.m_3462.xyz));
            float3 _24626;
            if (dot(_4678, _4678) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4686 = fast::normalize(_4678);
                float4 _4701 = _3852.sample(_3045, _4456);
                float3 _24441;
                if (_3388._m6.z > 0.5)
                {
                    float2 _24440;
                    if (_3388._m6.z > 1.5)
                    {
                        _24440 = _4701.xw;
                    }
                    else
                    {
                        _24440 = _4701.xy;
                    }
                    float2 _4722 = (_24440 * 2.0) - float2(1.0);
                    _24441 = float3(_4722, sqrt(fast::clamp(1.0 - dot(_4722, _4722), 0.0, 1.0)));
                }
                else
                {
                    _24441 = (_4701.xyz * 2.0) - float3(1.0);
                }
                float2 _4744 = _24441.xy * _3388._m4.z;
                _24626 = fast::normalize(((_4686 * _4744.x) + ((cross(_24438, _4686) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * _4744.y)) + (_24438 * _24441.z));
            }
            else
            {
                _24626 = _24438;
            }
            _24625 = _24626;
        }
        else
        {
            _24625 = _24438;
        }
        _24624 = _24625;
    }
    bool _4767 = _3388._m5.w > 0.5;
    float _24621;
    if (_4767)
    {
        _24621 = fast::clamp(_3388._m1.z, 0.0, 1.0);
    }
    else
    {
        _24621 = 0.0;
    }
    bool _4785;
    if (_4767)
    {
        _4785 = !gl_FrontFacing;
    }
    else
    {
        _4785 = _4767;
    }
    float3 _24736;
    if (_4785 && (_24621 <= 0.0))
    {
        _24736 = -_24624;
    }
    else
    {
        _24736 = _24624;
    }
    float3 _4797 = fast::normalize(_351._m4.xyz);
    float3 _4803 = _351._m6.xyz - in.m_4076;
    float3 _4804 = fast::normalize(_4803);
    float3 _4809 = fast::normalize(_4797 + _4804);
    float3 _4815 = _4569 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4820 = in.m_4817.x > 0.5;
    float3 _25536;
    float _25588;
    if ((_351._m5.w > 0.5) && _4820)
    {
        float _7454;
        float _24704;
        float3 _24705;
        do
        {
            int _7446 = int(_351._m21.x);
            _7454 = dot(_351._m20.xyz, in.m_4076) + _351._m20.w;
            int _24627;
            _24627 = 0;
            for (;;)
            {
                bool _7460 = _24627 < (_7446 - 1);
                bool _7468;
                if (_7460)
                {
                    _7468 = _7454 > _351._m16[_24627];
                }
                else
                {
                    _7468 = _7460;
                }
                if (_7468)
                {
                    _24627++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7454 > _351._m16[_24627])
            {
                _24705 = float3(1.0);
                _24704 = 1.0;
                break;
            }
            float _7589;
            bool _7590;
            float _7486 = dot(_4815, _4797);
            float _7492 = sqrt(fast::max(1.0 - (_7486 * _7486), 0.0));
            float _24629;
            do
            {
                _7589 = _351._m25.z;
                _7590 = _7589 <= 0.0;
                if (_7590)
                {
                    _24629 = _351._m22.z;
                    break;
                }
                _24629 = fast::max(_351._m25.w * (length(float3(_351._m14[_24627][0].x, _351._m14[_24627][1].x, _351._m14[_24627][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24647;
            do
            {
                float4 _7647 = _351._m14[_24627] * float4(in.m_4076 + (_4815 * (_351._m18[_24627] * (1.0 + (_24629 * _7492)))), 1.0);
                float _7650 = _7647.x;
                bool _7651 = _7650 < 0.0;
                bool _7658;
                if (!_7651)
                {
                    _7658 = _7650 > 1.0;
                }
                else
                {
                    _7658 = _7651;
                }
                bool _7665;
                if (!_7658)
                {
                    _7665 = _7647.y < 0.0;
                }
                else
                {
                    _7665 = _7658;
                }
                bool _7672;
                if (!_7665)
                {
                    _7672 = _7647.y > 1.0;
                }
                else
                {
                    _7672 = _7665;
                }
                if (_7672)
                {
                    _24647 = 1.0;
                    break;
                }
                float2 _7685 = float2(float(_24627 & 1), float(_24627 >> 1)) * _351._m23.xy;
                float _7692 = fast::min(_7647.z, 1.0) - _351._m19[_24627];
                float2 _7715 = _7685 + (_7647.xy * _351._m23.xy);
                float2 _7728 = _351._m22.xy * 0.5;
                float4 _7741 = float4(_7685 + _7728, (_7685 + _351._m23.xy) - _7728);
                float _24645;
                do
                {
                    int _7758 = int(_7589);
                    if (_7758 > 0)
                    {
                        float2 _7792 = _351._m22.xy * _24629;
                        float _7794 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7802 = 1.0 / float(_7758);
                        float _24643;
                        float _24644;
                        float2 _24646;
                        _24646 = float2(cos(_7794), sin(_7794));
                        _24644 = 0.0;
                        _24643 = 0.0;
                        for (int _24642 = 0; _24642 < _7758; )
                        {
                            float _7813 = (float(_24642) + 0.5) * _7802;
                            float _7820 = 1.0 - (0.5 * _7813);
                            float2 _7830 = fast::clamp(_7715 + ((_24646 * sqrt(_7813)) * _7792), _7741.xy, _7741.zw);
                            _24646 = float2((_24646.x * (-0.7373688220977783203125)) - (_24646.y * 0.675490319728851318359375), (_24646.x * 0.675490319728851318359375) + (_24646.y * (-0.7373688220977783203125)));
                            _24644 += _7820;
                            _24643 += (_7820 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7830, _7692).xy, _7692));
                            _24642++;
                            continue;
                        }
                        _24645 = _24643 / _24644;
                        break;
                    }
                    float _24641;
                    do
                    {
                        int _7906 = int(_351._m22.z);
                        if (_7906 <= 0)
                        {
                            _24641 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7715, _7741.xy, _7741.zw), _7692).xy, _7692);
                            break;
                        }
                        float2 _7929 = (_7715 / _351._m22.xy) + float2(0.5);
                        float2 _7930 = floor(_7929);
                        float2 _7935 = _7929 - _7930;
                        float2 _7938 = _7930 - float2(0.5);
                        bool _7942 = _7906 == 1;
                        spvUnsafeArray<float2, 3> _7890;
                        spvUnsafeArray<float2, 3> _7891;
                        if (_7942)
                        {
                            float2 _7945 = _7935 * 2.0;
                            _7890[0] = float2(3.0) - _7945;
                            _7890[1] = float2(1.0) + _7945;
                            _7891[0] = ((float2(2.0) - _7935) / _7890[0]) - float2(1.0);
                            _7891[1] = (_7935 / _7890[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7972 = _7935 * 3.0;
                            _7890[0] = float2(4.0) - _7972;
                            _7890[1] = float2(7.0);
                            _7890[2] = float2(1.0) + _7972;
                            _7891[0] = ((float2(3.0) - (_7935 * 2.0)) / _7890[0]) - float2(2.0);
                            _7891[1] = (float2(3.0) + _7935) / _7890[1];
                            _7891[2] = (_7935 / _7890[2]) + float2(2.0);
                        }
                        int _26929 = _7942 ? 2 : 3;
                        int _24631;
                        float _24634;
                        _24634 = 0.0;
                        _24631 = 0;
                        float _24640;
                        for (; _24631 < _26929; _24634 = _24640, _24631++)
                        {
                            _24640 = _24634;
                            for (int _24637 = 0; _24637 < _26929; )
                            {
                                float2 _8034 = fast::clamp(_351._m22.xy * (_7938 + float2(_7891[_24637].x, _7891[_24631].y)), _7741.xy, _7741.zw);
                                _24640 += ((_7890[_24637].x * _7890[_24631].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8034, _7692).xy, _7692));
                                _24637++;
                                continue;
                            }
                        }
                        _24641 = _24634 * (_7942 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24645 = _24641;
                    break;
                } while(false);
                _24647 = _24645;
                break;
            } while(false);
            float3 _24699;
            float _24702;
            if (_7454 > _351._m17[_24627])
            {
                float _7528 = (_7454 - _351._m17[_24627]) / (_351._m16[_24627] - _351._m17[_24627]);
                int _7530 = _24627 + 1;
                float3 _24700;
                float _24703;
                if (_7530 < _7446)
                {
                    float _24658;
                    do
                    {
                        if (_7590)
                        {
                            _24658 = _351._m22.z;
                            break;
                        }
                        _24658 = fast::max(_351._m25.w * (length(float3(_351._m14[_7530][0].x, _351._m14[_7530][1].x, _351._m14[_7530][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24677;
                    do
                    {
                        float4 _8133 = _351._m14[_7530] * float4(in.m_4076 + (_4815 * (_351._m18[_7530] * (1.0 + (_24658 * _7492)))), 1.0);
                        float _8136 = _8133.x;
                        bool _8137 = _8136 < 0.0;
                        bool _8144;
                        if (!_8137)
                        {
                            _8144 = _8136 > 1.0;
                        }
                        else
                        {
                            _8144 = _8137;
                        }
                        bool _8151;
                        if (!_8144)
                        {
                            _8151 = _8133.y < 0.0;
                        }
                        else
                        {
                            _8151 = _8144;
                        }
                        bool _8158;
                        if (!_8151)
                        {
                            _8158 = _8133.y > 1.0;
                        }
                        else
                        {
                            _8158 = _8151;
                        }
                        if (_8158)
                        {
                            _24677 = 1.0;
                            break;
                        }
                        float2 _8171 = float2(float(_7530 & 1), float(_7530 >> 1)) * _351._m23.xy;
                        float _8178 = fast::min(_8133.z, 1.0) - _351._m19[_7530];
                        float2 _8201 = _8171 + (_8133.xy * _351._m23.xy);
                        float2 _8214 = _351._m22.xy * 0.5;
                        float4 _8227 = float4(_8171 + _8214, (_8171 + _351._m23.xy) - _8214);
                        float _24675;
                        do
                        {
                            int _8244 = int(_7589);
                            if (_8244 > 0)
                            {
                                float2 _8278 = _351._m22.xy * _24658;
                                float _8280 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8288 = 1.0 / float(_8244);
                                float _24673;
                                float _24674;
                                float2 _24676;
                                _24676 = float2(cos(_8280), sin(_8280));
                                _24674 = 0.0;
                                _24673 = 0.0;
                                for (int _24672 = 0; _24672 < _8244; )
                                {
                                    float _8299 = (float(_24672) + 0.5) * _8288;
                                    float _8306 = 1.0 - (0.5 * _8299);
                                    float2 _8316 = fast::clamp(_8201 + ((_24676 * sqrt(_8299)) * _8278), _8227.xy, _8227.zw);
                                    _24676 = float2((_24676.x * (-0.7373688220977783203125)) - (_24676.y * 0.675490319728851318359375), (_24676.x * 0.675490319728851318359375) + (_24676.y * (-0.7373688220977783203125)));
                                    _24674 += _8306;
                                    _24673 += (_8306 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8316, _8178).xy, _8178));
                                    _24672++;
                                    continue;
                                }
                                _24675 = _24673 / _24674;
                                break;
                            }
                            float _24671;
                            do
                            {
                                int _8392 = int(_351._m22.z);
                                if (_8392 <= 0)
                                {
                                    _24671 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8201, _8227.xy, _8227.zw), _8178).xy, _8178);
                                    break;
                                }
                                float2 _8415 = (_8201 / _351._m22.xy) + float2(0.5);
                                float2 _8416 = floor(_8415);
                                float2 _8421 = _8415 - _8416;
                                float2 _8424 = _8416 - float2(0.5);
                                bool _8428 = _8392 == 1;
                                spvUnsafeArray<float2, 3> _8376;
                                spvUnsafeArray<float2, 3> _8377;
                                if (_8428)
                                {
                                    float2 _8431 = _8421 * 2.0;
                                    _8376[0] = float2(3.0) - _8431;
                                    _8376[1] = float2(1.0) + _8431;
                                    _8377[0] = ((float2(2.0) - _8421) / _8376[0]) - float2(1.0);
                                    _8377[1] = (_8421 / _8376[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8458 = _8421 * 3.0;
                                    _8376[0] = float2(4.0) - _8458;
                                    _8376[1] = float2(7.0);
                                    _8376[2] = float2(1.0) + _8458;
                                    _8377[0] = ((float2(3.0) - (_8421 * 2.0)) / _8376[0]) - float2(2.0);
                                    _8377[1] = (float2(3.0) + _8421) / _8376[1];
                                    _8377[2] = (_8421 / _8376[2]) + float2(2.0);
                                }
                                int _26931 = _8428 ? 2 : 3;
                                int _24661;
                                float _24664;
                                _24664 = 0.0;
                                _24661 = 0;
                                float _24670;
                                for (; _24661 < _26931; _24664 = _24670, _24661++)
                                {
                                    _24670 = _24664;
                                    for (int _24667 = 0; _24667 < _26931; )
                                    {
                                        float2 _8520 = fast::clamp(_351._m22.xy * (_8424 + float2(_8377[_24667].x, _8377[_24661].y)), _8227.xy, _8227.zw);
                                        _24670 += ((_8376[_24667].x * _8376[_24661].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8520, _8178).xy, _8178));
                                        _24667++;
                                        continue;
                                    }
                                }
                                _24671 = _24664 * (_8428 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24675 = _24671;
                            break;
                        } while(false);
                        _24677 = _24675;
                        break;
                    } while(false);
                    _24703 = mix(_24647, _24677, _7528);
                    _24700 = mix(_955[_24627], _955[_7530], float3(_7528));
                }
                else
                {
                    _24703 = mix(_24647, 1.0, _7528);
                    _24700 = _955[_24627];
                }
                _24702 = _24703;
                _24699 = _24700;
            }
            else
            {
                _24702 = _24647;
                _24699 = _955[_24627];
            }
            _24705 = select(float3(1.0), _24699, bool3(_351._m22.w > 0.5));
            _24704 = _24702;
            break;
        } while(false);
        float _25589;
        if (_24704 > 0.0)
        {
            float _24785;
            do
            {
                float _8581 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24736, _4797));
                if ((_351._m21.y < 0.5) || (_8581 <= 0.0))
                {
                    _24785 = 1.0;
                    break;
                }
                int _8592 = int(_351._m24.w);
                int2 _8595 = int2(gl_FragCoord.xy);
                float2 _8602 = float2(_8595) / float2(float(1 << _8592));
                int2 _8606 = _8595 >> int2(_8592);
                int _8609 = int(_351._m21.y);
                float _8620 = (0.004999999888241291046142578125 * _7454) + 0.001000000047497451305389404296875;
                float _8622 = 0.100000001490116119384765625 * _7454;
                float _24763;
                float _24764;
                float _24765;
                _24765 = 0.0;
                _24764 = 255.0;
                _24763 = 0.0;
                float _24771;
                float _24776;
                float _24780;
                float _26743;
                int _24762 = -1;
                float _24772 = _8622;
                for (; _24762 <= 1; _24765 = _24776, _24764 = _26743, _24763 = _24780, _24762++, _24772 = _24771)
                {
                    _24780 = _24763;
                    _24776 = _24765;
                    _24771 = _24772;
                    _26743 = _24764;
                    float _26744;
                    float _26752;
                    float _26754;
                    float _26755;
                    for (int _24767 = -1; _24767 <= 1; _24780 = _26755, _24776 = _26754, _24771 = _26752, _24767++, _26743 = _26744)
                    {
                        int2 _8637 = _8606 + int2(_24767, _24762);
                        int _8639 = _8637.x;
                        bool _8640 = _8639 < 0;
                        bool _8647;
                        if (!_8640)
                        {
                            _8647 = _8637.y < 0;
                        }
                        else
                        {
                            _8647 = _8640;
                        }
                        bool _8655;
                        if (!_8647)
                        {
                            _8655 = _8639 >= _8609;
                        }
                        else
                        {
                            _8655 = _8647;
                        }
                        if (_8655)
                        {
                            _26755 = _24780;
                            _26754 = _24776;
                            _26752 = _24771;
                            _26744 = _26743;
                            continue;
                        }
                        float2 _8664 = fast::max(float2(1.5) - abs(_8602 - float2(_8637)), float2(0.0));
                        float _8669 = _8664.x * _8664.y;
                        int _8676 = (_8637.y * _8609) + _8639;
                        float _8684 = abs(as_type<float>(_1476._m0[_8676] & 4294967040u) - _7454);
                        bool _8687 = _8684 < _24771;
                        float _26747;
                        if (_8687)
                        {
                            _26747 = float(_1476._m0[_8676] & 255u);
                        }
                        else
                        {
                            _26747 = _26743;
                        }
                        float _26934 = _8687 ? _8684 : _24771;
                        if ((_8669 <= 0.0) || (_8684 > _8620))
                        {
                            _26755 = _24780;
                            _26754 = _24776;
                            _26752 = _26934;
                            _26744 = _26747;
                            continue;
                        }
                        _26755 = _24780 + _8669;
                        _26754 = _24776 + (_8669 * float(_1476._m0[_8676] & 255u));
                        _26752 = _26934;
                        _26744 = _26747;
                    }
                }
                float _24766;
                if (_24763 > 0.0)
                {
                    _24766 = _24765 / (255.0 * _24763);
                }
                else
                {
                    _24766 = _24764 * 0.0039215688593685626983642578125;
                }
                _24785 = mix(1.0, _24766, _8581);
                break;
            } while(false);
            _25589 = _24704 * _24785;
        }
        else
        {
            _25589 = _24704;
        }
        _25588 = _25589;
        _25536 = _24806 * _24705;
    }
    else
    {
        _25588 = 1.0;
        _25536 = _24806;
    }
    float3 _4859 = _351._m5.xyz * _351._m4.w;
    bool _4863 = _3388._m6.w > 0.5;
    float _25225;
    if (_4863)
    {
        _25225 = 1.0;
    }
    else
    {
        float4 _25224;
        if (_4460)
        {
            float4 _25118;
            if (_24469.x > 0.0)
            {
                _25118 = _4389.sample(_3045, _24488, gradient2d(_24507.xy, _24507.zw)) * _24469.x;
            }
            else
            {
                _25118 = float4(0.0);
            }
            float4 _25222;
            if (_24469.y > 0.0)
            {
                _25222 = _25118 + (_4389.sample(_3045, _24532, gradient2d(_24552.xy, _24552.zw)) * _24469.y);
            }
            else
            {
                _25222 = _25118;
            }
            float4 _25223;
            if (_24469.z > 0.0)
            {
                _25223 = _25222 + (_4389.sample(_3045, _24579, gradient2d(_24601.xy, _24601.zw)) * _24469.z);
            }
            else
            {
                _25223 = _25222;
            }
            _25224 = _25223;
        }
        else
        {
            _25224 = _4389.sample(_3045, _4456);
        }
        _25225 = 1.0 + (_3388._m4.w * (_25224.x - 1.0));
    }
    float _25332;
    if (_4573)
    {
        float4 _25264;
        if (_4460)
        {
            float4 _25250;
            if (_24469.x > 0.0)
            {
                _25250 = _4896.sample(_3045, _24488, gradient2d(_24507.xy, _24507.zw)) * _24469.x;
            }
            else
            {
                _25250 = float4(0.0);
            }
            float4 _25262;
            if (_24469.y > 0.0)
            {
                _25262 = _25250 + (_4896.sample(_3045, _24532, gradient2d(_24552.xy, _24552.zw)) * _24469.y);
            }
            else
            {
                _25262 = _25250;
            }
            float4 _25263;
            if (_24469.z > 0.0)
            {
                _25263 = _25262 + (_4896.sample(_3045, _24579, gradient2d(_24601.xy, _24601.zw)) * _24469.z);
            }
            else
            {
                _25263 = _25262;
            }
            _25264 = _25263;
        }
        else
        {
            _25264 = _4896.sample(_3045, _4456);
        }
        _25332 = (1.0 + (_3388._m4.w * (_25264.x - 1.0))) * _25278.w;
    }
    else
    {
        _25332 = _25225;
    }
    float _4915 = abs(in.m_3462.w);
    float _25691;
    if (_4915 > 0.0)
    {
        _25691 = _25332 * fast::min(_4915, 1.0);
    }
    else
    {
        _25691 = _25332;
    }
    float3 _26274;
    if (!_4767)
    {
        float _4931 = dot(_24736, _4797);
        bool _4956 = _351._m29.x > 0.5;
        float3 _26249;
        if (_4956)
        {
            float _8916 = (_351._m29.z * _24736.x) - (_351._m29.w * _24736.z);
            float _8929 = (_351._m29.w * _24736.x) + (_351._m29.z * _24736.z);
            float _8947 = 1.09254801273345947265625 * _8916;
            spvUnsafeArray<float, 9> _22862 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24736.y, 0.48860299587249755859375 * _8929, 0.48860299587249755859375 * _8916, _8947 * _24736.y, (1.09254801273345947265625 * _24736.y) * _8929, 0.3153919875621795654296875 * (((3.0 * _8929) * _8929) - 1.0), _8947 * _8929, 0.546274006366729736328125 * ((_8916 * _8916) - (_24736.y * _24736.y)) });
            spvUnsafeArray<float, 9> _8861 = _22862;
            float3 _26248;
            _26248 = float3(0.0);
            for (int _26247 = 0; _26247 < 9; )
            {
                _26248 += (_3043.read(uint2((int2(496, 256) + int2(_26247, 0))), 0).xyz * _8861[_26247]);
                _26247++;
                continue;
            }
            _26249 = fast::max(_26248, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26249 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24736.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4981 = (_25536 * ((_26249 * _25691) + ((_4859 * fast::max(_4931, 0.0)) * _25588))) + ((_4859 * ((powr(fast::max(dot(_24736, _4809), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _4931))) * _25588);
        float3 _26276;
        if (_351._m34.y > 0.5)
        {
            float3 _26260;
            if (_4956)
            {
                float _9062 = (_351._m29.z * _24736.x) - (_351._m29.w * _24736.z);
                float _9075 = (_351._m29.w * _24736.x) + (_351._m29.z * _24736.z);
                float _9093 = 1.09254801273345947265625 * _9062;
                spvUnsafeArray<float, 9> _22843 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24736.y, 0.48860299587249755859375 * _9075, 0.48860299587249755859375 * _9062, _9093 * _24736.y, (1.09254801273345947265625 * _24736.y) * _9075, 0.3153919875621795654296875 * (((3.0 * _9075) * _9075) - 1.0), _9093 * _9075, 0.546274006366729736328125 * ((_9062 * _9062) - (_24736.y * _24736.y)) });
                spvUnsafeArray<float, 9> _9007 = _22843;
                float3 _26259;
                _26259 = float3(0.0);
                for (int _26258 = 0; _26258 < 9; )
                {
                    _26259 += (_3043.read(uint2((int2(496, 256) + int2(_26258, 0))), 0).xyz * _9007[_26258]);
                    _26258++;
                    continue;
                }
                _26260 = fast::max(_26259, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26260 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24736.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9270 = int(_351._m34.y);
            int _9273 = int(_351._m34.x);
            float3 _26266;
            _26266 = _26260;
            float3 _26786;
            for (int _26265 = 0; _26265 < _9270; _26266 = _26786, _26265++)
            {
                int _9285 = 8 * (_9273 + _26265);
                float4 _9494 = as_type<float4>(_1794._m0[_9285 + 3]);
                float4 _9538 = as_type<float4>(_1794._m0[_9285]);
                float4 _9544 = as_type<float4>(_1794._m0[_9285 + 1]);
                float4 _9550 = as_type<float4>(_1794._m0[_9285 + 2]);
                float3 _9512 = _9538.xyz;
                float _9516 = _9538.w;
                float3 _9519 = _9544.xyz;
                float _9523 = _9544.w;
                float3 _9526 = _9550.xyz;
                float _9530 = _9550.w;
                float3 _9532 = float3(dot(_9512, in.m_4076) + _9516, dot(_9519, in.m_4076) + _9523, dot(_9526, in.m_4076) + _9530);
                float3 _9294 = _9494.xyz;
                float _9296 = _9494.w;
                float _26736;
                do
                {
                    float3 _9562 = _9294 - abs(_9532);
                    float _9570 = fast::min(_9562.x, fast::min(_9562.y, _9562.z));
                    if (_9570 <= 0.0)
                    {
                        _26736 = 0.0;
                        break;
                    }
                    if (_9296 <= 0.0)
                    {
                        _26736 = 1.0;
                        break;
                    }
                    float _9582 = fast::min(_9570 / _9296, 1.0);
                    _26736 = (_9582 * _9582) * (3.0 - (2.0 * _9582));
                    break;
                } while(false);
                if (_26736 <= 0.0)
                {
                    _26786 = _26266;
                    continue;
                }
                float3 _9305 = as_type<float4>(_1794._m0[_9285 + 4]).xyz;
                float4 _9603 = as_type<float4>(_1794._m0[_9285 + 5]);
                int _9609 = int(((device uint*)&_1794._m0[_9285 + 6])[0u]);
                float _9619 = dot(_9512, _24736);
                float _9625 = dot(_9519, _24736);
                float _9631 = dot(_9526, _24736);
                float3 _9632 = float3(_9619, _9625, _9631);
                float3 _9325 = (in.m_4076 + (_24736 * _9603.x)) + (_4804 * _9603.y);
                float3 _9344 = fast::clamp((((float3(dot(_9512, _9325) + _9516, dot(_9519, _9325) + _9523, dot(_9526, _9325) + _9530) + _9294) / fast::max(_9294 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9305) - float3(0.5), float3(0.0), _9305 - float3(1.0));
                int3 _9346 = int3(_9305);
                int3 _9353 = min(int3(_9344), max((_9346 - int3(2)), int3(0)));
                float3 _9357 = _9344 - float3(_9353);
                float _9712 = 0.48860299587249755859375 * _9625;
                float _9715 = 0.48860299587249755859375 * _9631;
                float _9718 = 0.48860299587249755859375 * _9619;
                float _9723 = 1.09254801273345947265625 * _9619;
                float _9726 = _9723 * _9625;
                float _9732 = (1.09254801273345947265625 * _9625) * _9631;
                float _9740 = 0.3153919875621795654296875 * (((3.0 * _9631) * _9631) - 1.0);
                float _9746 = _9723 * _9631;
                float _9760 = 0.546274006366729736328125 * ((_9619 * _9619) - (_9625 * _9625));
                int3 _9779 = _9346 - int3(1);
                int3 _9780 = min(_9353, _9779);
                int _9785 = _9346.x;
                int _9789 = _9346.y;
                int _9797 = _9609 + ((_9780.x + (_9785 * (_9780.y + (_9789 * _9780.z)))) * 4);
                float3 _9800 = float3(1.0) - _9357;
                float3 _9818 = (((((float3(_9780) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _9828 = dot(_9818 * rsqrt(fast::max(dot(_9818, _9818), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                float _9831 = _9800.x;
                float _9833 = _9800.y;
                float _9834 = _9831 * _9833;
                float _9836 = _9800.z;
                int _9860 = _9797 + 3;
                float _9846 = ((_9834 * _9836) * ((0.25 * (_9828 * _9828)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_9860])[1u])).y > 0.5);
                int _9890 = _9797 + 1;
                int _9894 = _9797 + 2;
                float2 _9906 = float2(as_type<half2>(_1794._m0[_9797].y));
                float2 _9915 = float2(as_type<half2>(_1794._m0[_9890].x));
                float2 _9924 = float2(as_type<half2>(_1794._m0[_9890].w));
                float2 _9933 = float2(as_type<half2>(_1794._m0[_9894].z));
                float3 _10021 = (((((((float3(float2(as_type<half2>(_1794._m0[_9797].x)), _9906.x) * 0.2820949852466583251953125) + (float3(_9906.y, float2(as_type<half2>(_1794._m0[_9797].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_9797].w)), _9915.x) * _9715)) + (float3(_9915.y, float2(as_type<half2>(_1794._m0[_9890].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_9890].z)), _9924.x) * _9726)) + (float3(_9924.y, float2(as_type<half2>(_1794._m0[_9894].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_9894].y)), _9933.x) * _9740)) + (float3(_9933.y, float2(as_type<half2>(_1794._m0[_9894].w))) * _9746);
                int3 _10049 = min((_9353 + int3(1, 0, 0)), _9779);
                int _10066 = _9609 + ((_10049.x + (_9785 * (_10049.y + (_9789 * _10049.z)))) * 4);
                float3 _10087 = (((((float3(_10049) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _10097 = dot(_10087 * rsqrt(fast::max(dot(_10087, _10087), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                float _10103 = _9357.x * _9833;
                int _10129 = _10066 + 3;
                float _10115 = ((_10103 * _9836) * ((0.25 * (_10097 * _10097)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10129])[1u])).y > 0.5);
                int _10159 = _10066 + 1;
                int _10163 = _10066 + 2;
                float2 _10175 = float2(as_type<half2>(_1794._m0[_10066].y));
                float2 _10184 = float2(as_type<half2>(_1794._m0[_10159].x));
                float2 _10193 = float2(as_type<half2>(_1794._m0[_10159].w));
                float2 _10202 = float2(as_type<half2>(_1794._m0[_10163].z));
                float3 _10290 = (((((((float3(float2(as_type<half2>(_1794._m0[_10066].x)), _10175.x) * 0.2820949852466583251953125) + (float3(_10175.y, float2(as_type<half2>(_1794._m0[_10066].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_10066].w)), _10184.x) * _9715)) + (float3(_10184.y, float2(as_type<half2>(_1794._m0[_10159].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_10159].z)), _10193.x) * _9726)) + (float3(_10193.y, float2(as_type<half2>(_1794._m0[_10163].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_10163].y)), _10202.x) * _9740)) + (float3(_10202.y, float2(as_type<half2>(_1794._m0[_10163].w))) * _9746);
                int3 _10318 = min((_9353 + int3(0, 1, 0)), _9779);
                int _10335 = _9609 + ((_10318.x + (_9785 * (_10318.y + (_9789 * _10318.z)))) * 4);
                float3 _10356 = (((((float3(_10318) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _10366 = dot(_10356 * rsqrt(fast::max(dot(_10356, _10356), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                float _10372 = _9831 * _9357.y;
                int _10398 = _10335 + 3;
                float _10384 = ((_10372 * _9836) * ((0.25 * (_10366 * _10366)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10398])[1u])).y > 0.5);
                int _10428 = _10335 + 1;
                int _10432 = _10335 + 2;
                float2 _10444 = float2(as_type<half2>(_1794._m0[_10335].y));
                float2 _10453 = float2(as_type<half2>(_1794._m0[_10428].x));
                float2 _10462 = float2(as_type<half2>(_1794._m0[_10428].w));
                float2 _10471 = float2(as_type<half2>(_1794._m0[_10432].z));
                float3 _10559 = (((((((float3(float2(as_type<half2>(_1794._m0[_10335].x)), _10444.x) * 0.2820949852466583251953125) + (float3(_10444.y, float2(as_type<half2>(_1794._m0[_10335].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_10335].w)), _10453.x) * _9715)) + (float3(_10453.y, float2(as_type<half2>(_1794._m0[_10428].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_10428].z)), _10462.x) * _9726)) + (float3(_10462.y, float2(as_type<half2>(_1794._m0[_10432].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_10432].y)), _10471.x) * _9740)) + (float3(_10471.y, float2(as_type<half2>(_1794._m0[_10432].w))) * _9746);
                int3 _10587 = min((_9353 + int3(1, 1, 0)), _9779);
                int _10604 = _9609 + ((_10587.x + (_9785 * (_10587.y + (_9789 * _10587.z)))) * 4);
                float3 _10625 = (((((float3(_10587) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _10635 = dot(_10625 * rsqrt(fast::max(dot(_10625, _10625), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                float _10641 = _9357.x * _9357.y;
                int _10667 = _10604 + 3;
                float _10653 = ((_10641 * _9836) * ((0.25 * (_10635 * _10635)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10667])[1u])).y > 0.5);
                int _10697 = _10604 + 1;
                int _10701 = _10604 + 2;
                float2 _10713 = float2(as_type<half2>(_1794._m0[_10604].y));
                float2 _10722 = float2(as_type<half2>(_1794._m0[_10697].x));
                float2 _10731 = float2(as_type<half2>(_1794._m0[_10697].w));
                float2 _10740 = float2(as_type<half2>(_1794._m0[_10701].z));
                float3 _10828 = (((((((float3(float2(as_type<half2>(_1794._m0[_10604].x)), _10713.x) * 0.2820949852466583251953125) + (float3(_10713.y, float2(as_type<half2>(_1794._m0[_10604].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_10604].w)), _10722.x) * _9715)) + (float3(_10722.y, float2(as_type<half2>(_1794._m0[_10697].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_10697].z)), _10731.x) * _9726)) + (float3(_10731.y, float2(as_type<half2>(_1794._m0[_10701].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_10701].y)), _10740.x) * _9740)) + (float3(_10740.y, float2(as_type<half2>(_1794._m0[_10701].w))) * _9746);
                int3 _10856 = min((_9353 + int3(0, 0, 1)), _9779);
                int _10873 = _9609 + ((_10856.x + (_9785 * (_10856.y + (_9789 * _10856.z)))) * 4);
                float3 _10894 = (((((float3(_10856) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _10904 = dot(_10894 * rsqrt(fast::max(dot(_10894, _10894), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                int _10936 = _10873 + 3;
                float _10922 = ((_9834 * _9357.z) * ((0.25 * (_10904 * _10904)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10936])[1u])).y > 0.5);
                int _10966 = _10873 + 1;
                int _10970 = _10873 + 2;
                float2 _10982 = float2(as_type<half2>(_1794._m0[_10873].y));
                float2 _10991 = float2(as_type<half2>(_1794._m0[_10966].x));
                float2 _11000 = float2(as_type<half2>(_1794._m0[_10966].w));
                float2 _11009 = float2(as_type<half2>(_1794._m0[_10970].z));
                float3 _11097 = (((((((float3(float2(as_type<half2>(_1794._m0[_10873].x)), _10982.x) * 0.2820949852466583251953125) + (float3(_10982.y, float2(as_type<half2>(_1794._m0[_10873].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_10873].w)), _10991.x) * _9715)) + (float3(_10991.y, float2(as_type<half2>(_1794._m0[_10966].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_10966].z)), _11000.x) * _9726)) + (float3(_11000.y, float2(as_type<half2>(_1794._m0[_10970].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_10970].y)), _11009.x) * _9740)) + (float3(_11009.y, float2(as_type<half2>(_1794._m0[_10970].w))) * _9746);
                float4 _9424 = (((float4((_10021 + (float3(float2(as_type<half2>(_1794._m0[_9860].x)), float2(as_type<half2>(_1794._m0[_9860].y)).x) * _9760)) * _9846, _9846) + float4((_10290 + (float3(float2(as_type<half2>(_1794._m0[_10129].x)), float2(as_type<half2>(_1794._m0[_10129].y)).x) * _9760)) * _10115, _10115)) + float4((_10559 + (float3(float2(as_type<half2>(_1794._m0[_10398].x)), float2(as_type<half2>(_1794._m0[_10398].y)).x) * _9760)) * _10384, _10384)) + float4((_10828 + (float3(float2(as_type<half2>(_1794._m0[_10667].x)), float2(as_type<half2>(_1794._m0[_10667].y)).x) * _9760)) * _10653, _10653)) + float4((_11097 + (float3(float2(as_type<half2>(_1794._m0[_10936].x)), float2(as_type<half2>(_1794._m0[_10936].y)).x) * _9760)) * _10922, _10922);
                int3 _11125 = min((_9353 + int3(1, 0, 1)), _9779);
                int _11142 = _9609 + ((_11125.x + (_9785 * (_11125.y + (_9789 * _11125.z)))) * 4);
                float3 _11163 = (((((float3(_11125) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _11173 = dot(_11163 * rsqrt(fast::max(dot(_11163, _11163), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                int _11205 = _11142 + 3;
                float _11191 = ((_10103 * _9357.z) * ((0.25 * (_11173 * _11173)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11205])[1u])).y > 0.5);
                int _11235 = _11142 + 1;
                int _11239 = _11142 + 2;
                float2 _11251 = float2(as_type<half2>(_1794._m0[_11142].y));
                float2 _11260 = float2(as_type<half2>(_1794._m0[_11235].x));
                float2 _11269 = float2(as_type<half2>(_1794._m0[_11235].w));
                float2 _11278 = float2(as_type<half2>(_1794._m0[_11239].z));
                float3 _11366 = (((((((float3(float2(as_type<half2>(_1794._m0[_11142].x)), _11251.x) * 0.2820949852466583251953125) + (float3(_11251.y, float2(as_type<half2>(_1794._m0[_11142].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_11142].w)), _11260.x) * _9715)) + (float3(_11260.y, float2(as_type<half2>(_1794._m0[_11235].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_11235].z)), _11269.x) * _9726)) + (float3(_11269.y, float2(as_type<half2>(_1794._m0[_11239].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_11239].y)), _11278.x) * _9740)) + (float3(_11278.y, float2(as_type<half2>(_1794._m0[_11239].w))) * _9746);
                int3 _11394 = min((_9353 + int3(0, 1, 1)), _9779);
                int _11411 = _9609 + ((_11394.x + (_9785 * (_11394.y + (_9789 * _11394.z)))) * 4);
                float3 _11432 = (((((float3(_11394) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _11442 = dot(_11432 * rsqrt(fast::max(dot(_11432, _11432), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                int _11474 = _11411 + 3;
                float _11460 = ((_10372 * _9357.z) * ((0.25 * (_11442 * _11442)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11474])[1u])).y > 0.5);
                int _11504 = _11411 + 1;
                int _11508 = _11411 + 2;
                float2 _11520 = float2(as_type<half2>(_1794._m0[_11411].y));
                float2 _11529 = float2(as_type<half2>(_1794._m0[_11504].x));
                float2 _11538 = float2(as_type<half2>(_1794._m0[_11504].w));
                float2 _11547 = float2(as_type<half2>(_1794._m0[_11508].z));
                float3 _11635 = (((((((float3(float2(as_type<half2>(_1794._m0[_11411].x)), _11520.x) * 0.2820949852466583251953125) + (float3(_11520.y, float2(as_type<half2>(_1794._m0[_11411].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_11411].w)), _11529.x) * _9715)) + (float3(_11529.y, float2(as_type<half2>(_1794._m0[_11504].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_11504].z)), _11538.x) * _9726)) + (float3(_11538.y, float2(as_type<half2>(_1794._m0[_11508].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_11508].y)), _11547.x) * _9740)) + (float3(_11547.y, float2(as_type<half2>(_1794._m0[_11508].w))) * _9746);
                int3 _11663 = min((_9353 + int3(1)), _9779);
                int _11680 = _9609 + ((_11663.x + (_9785 * (_11663.y + (_9789 * _11663.z)))) * 4);
                float3 _11701 = (((((float3(_11663) + float3(0.5)) / _9305) * _9294) * 2.0) - _9294) - _9532;
                float _11711 = dot(_11701 * rsqrt(fast::max(dot(_11701, _11701), 1.0000000133514319600180897396058e-10)), _9632) + 1.0;
                int _11743 = _11680 + 3;
                float _11729 = ((_10641 * _9357.z) * ((0.25 * (_11711 * _11711)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11743])[1u])).y > 0.5);
                int _11773 = _11680 + 1;
                int _11777 = _11680 + 2;
                float2 _11789 = float2(as_type<half2>(_1794._m0[_11680].y));
                float2 _11798 = float2(as_type<half2>(_1794._m0[_11773].x));
                float2 _11807 = float2(as_type<half2>(_1794._m0[_11773].w));
                float2 _11816 = float2(as_type<half2>(_1794._m0[_11777].z));
                float3 _11904 = (((((((float3(float2(as_type<half2>(_1794._m0[_11680].x)), _11789.x) * 0.2820949852466583251953125) + (float3(_11789.y, float2(as_type<half2>(_1794._m0[_11680].z))) * _9712)) + (float3(float2(as_type<half2>(_1794._m0[_11680].w)), _11798.x) * _9715)) + (float3(_11798.y, float2(as_type<half2>(_1794._m0[_11773].y))) * _9718)) + (float3(float2(as_type<half2>(_1794._m0[_11773].z)), _11807.x) * _9726)) + (float3(_11807.y, float2(as_type<half2>(_1794._m0[_11777].x))) * _9732)) + (float3(float2(as_type<half2>(_1794._m0[_11777].y)), _11816.x) * _9740)) + (float3(_11816.y, float2(as_type<half2>(_1794._m0[_11777].w))) * _9746);
                float4 _9463 = ((_9424 + float4((_11366 + (float3(float2(as_type<half2>(_1794._m0[_11205].x)), float2(as_type<half2>(_1794._m0[_11205].y)).x) * _9760)) * _11191, _11191)) + float4((_11635 + (float3(float2(as_type<half2>(_1794._m0[_11474].x)), float2(as_type<half2>(_1794._m0[_11474].y)).x) * _9760)) * _11460, _11460)) + float4((_11904 + (float3(float2(as_type<half2>(_1794._m0[_11743].x)), float2(as_type<half2>(_1794._m0[_11743].y)).x) * _9760)) * _11729, _11729);
                float _9467 = _9463.w;
                float3 _26787;
                if (_9467 > 9.9999997473787516355514526367188e-06)
                {
                    _26787 = mix(_26266, (fast::max(_9463.xyz, float3(0.0)) / float3(_9467)) * _9603.z, float3(_26736));
                }
                else
                {
                    _26787 = _26266;
                }
                _26786 = _26787;
            }
            _26276 = _4981 + ((_25536 * (_26266 - _26260)) * _25691);
        }
        else
        {
            _26276 = _4981;
        }
        float3 _26275;
        if (_351._m13.w > 0.5)
        {
            float2 _11942 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11970 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11942.y) * _351._m13.x) + _11942.x);
            uint _11972 = _11970 >> uint(2);
            uint _11974 = _11970 & 3u;
            uint _11978 = _4204._m0[_11972][_11974] & 65535u;
            uint _11980 = _4204._m0[_11972][_11974] >> uint(16);
            float3 _26277;
            _26277 = _26276;
            float3 _5098;
            spvUnsafeArray<float2, 3> _12544;
            spvUnsafeArray<float2, 3> _12545;
            spvUnsafeArray<float2, 3> _12907;
            spvUnsafeArray<float2, 3> _12908;
            for (uint _26273 = _11978; _26273 < (_11978 + _11980); _26277 = _5098, _26273++)
            {
                uint _11986 = _26273 / 3u;
                uint _11999 = (_4225._m0[_11986 >> uint(2)][_11986 & 3u] >> ((_26273 - (_11986 * 3u)) * 10u)) & 1023u;
                float3 _12016 = _4069._m0[_11999].xyz - in.m_4076;
                float _12019 = dot(_12016, _12016);
                float _12023 = _12019 * _4069._m0[_11999].w;
                float _12028 = fast::clamp(1.0 - (_12023 * _12023), 0.0, 1.0);
                float3 _12033 = _12016 * rsqrt(fast::max(_12019, 9.9999999392252902907785028219223e-09));
                float _12051 = fast::clamp((dot(-_12033, _4111._m0[_11999].xyz) * _4103._m0[_11999].w) + _4111._m0[_11999].w, 0.0, 1.0);
                float3 _12064 = _4103._m0[_11999].xyz * ((((_12028 * _12028) * _12051) * _12051) / fast::max(_12019, 9.9999997473787516355514526367188e-05));
                float3 _26693;
                if (_4820)
                {
                    float _26630;
                    do
                    {
                        uint _12102 = uint(_351._m21.z);
                        if (_11999 < _12102)
                        {
                            float _12124 = _351._m26[_11999].z * fast::max((_351._m15[_11999] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _12148 = _351._m15[_11999] * float4((in.m_4076 + (_4815 * (_12124 * _351._m25.x))) + (_12033 * (_12124 * _351._m25.y)), 1.0);
                            float _12150 = _12148.w;
                            if (_12150 <= 0.0)
                            {
                                _26630 = 1.0;
                                break;
                            }
                            float3 _12159 = _12148.xyz / float3(_12150);
                            float _12161 = _12159.x;
                            bool _12162 = _12161 < 0.0;
                            bool _12169;
                            if (!_12162)
                            {
                                _12169 = _12161 > 1.0;
                            }
                            else
                            {
                                _12169 = _12162;
                            }
                            bool _12176;
                            if (!_12169)
                            {
                                _12176 = _12159.y < 0.0;
                            }
                            else
                            {
                                _12176 = _12169;
                            }
                            bool _12183;
                            if (!_12176)
                            {
                                _12183 = _12159.y > 1.0;
                            }
                            else
                            {
                                _12183 = _12176;
                            }
                            bool _12190;
                            if (!_12183)
                            {
                                _12190 = _12159.z > 1.0;
                            }
                            else
                            {
                                _12190 = _12183;
                            }
                            if (_12190)
                            {
                                _26630 = 1.0;
                                break;
                            }
                            float _12196 = _12159.z;
                            float2 _12369 = _351._m26[_11999].xy + (_12159.xy * _351._m23.zw);
                            float2 _12382 = _351._m22.xy * 0.5;
                            float4 _12395 = float4(_351._m26[_11999].xy + _12382, (_351._m26[_11999].xy + _351._m23.zw) - _12382);
                            float _26628;
                            do
                            {
                                int _12412 = int(_351._m25.z);
                                if (_12412 > 0)
                                {
                                    float2 _12446 = _351._m22.xy * _351._m25.w;
                                    float _12448 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12456 = 1.0 / float(_12412);
                                    float _26626;
                                    float _26627;
                                    float2 _26629;
                                    _26629 = float2(cos(_12448), sin(_12448));
                                    _26627 = 0.0;
                                    _26626 = 0.0;
                                    for (int _26625 = 0; _26625 < _12412; )
                                    {
                                        float _12467 = (float(_26625) + 0.5) * _12456;
                                        float2 _12471 = _26629 * sqrt(_12467);
                                        float _12474 = 1.0 - (0.5 * _12467);
                                        _26629 = float2((_26629.x * (-0.7373688220977783203125)) - (_26629.y * 0.675490319728851318359375), (_26629.x * 0.675490319728851318359375) + (_26629.y * (-0.7373688220977783203125)));
                                        _26627 += _12474;
                                        _26626 += (_12474 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12369 + (_12471 * _12446), _12395.xy, _12395.zw), _12196).xy, _12196));
                                        _26625++;
                                        continue;
                                    }
                                    _26628 = _26626 / _26627;
                                    break;
                                }
                                float _26624;
                                do
                                {
                                    int _12560 = int(_351._m22.z);
                                    if (_12560 <= 0)
                                    {
                                        float2 _12570 = fast::clamp(_12369, _12395.xy, _12395.zw);
                                        _26624 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12570, _12196).xy, _12196);
                                        break;
                                    }
                                    float2 _12583 = (_12369 / _351._m22.xy) + float2(0.5);
                                    float2 _12584 = floor(_12583);
                                    float2 _12589 = _12583 - _12584;
                                    float2 _12592 = _12584 - float2(0.5);
                                    bool _12596 = _12560 == 1;
                                    if (_12596)
                                    {
                                        float2 _12599 = _12589 * 2.0;
                                        _12544[0] = float2(3.0) - _12599;
                                        _12544[1] = float2(1.0) + _12599;
                                        _12545[0] = ((float2(2.0) - _12589) / _12544[0]) - float2(1.0);
                                        _12545[1] = (_12589 / _12544[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12626 = _12589 * 3.0;
                                        _12544[0] = float2(4.0) - _12626;
                                        _12544[1] = float2(7.0);
                                        _12544[2] = float2(1.0) + _12626;
                                        _12545[0] = ((float2(3.0) - (_12589 * 2.0)) / _12544[0]) - float2(2.0);
                                        _12545[1] = (float2(3.0) + _12589) / _12544[1];
                                        _12545[2] = (_12589 / _12544[2]) + float2(2.0);
                                    }
                                    int _26936 = _12596 ? 2 : 3;
                                    int _26614;
                                    float _26617;
                                    _26617 = 0.0;
                                    _26614 = 0;
                                    float _26623;
                                    for (; _26614 < _26936; _26617 = _26623, _26614++)
                                    {
                                        _26623 = _26617;
                                        for (int _26620 = 0; _26620 < _26936; )
                                        {
                                            _26623 += ((_12544[_26620].x * _12544[_26614].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12592 + float2(_12545[_26620].x, _12545[_26614].y)), _12395.xy, _12395.zw), _12196).xy, _12196));
                                            _26620++;
                                            continue;
                                        }
                                    }
                                    _26624 = _26617 * (_12596 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26628 = _26624;
                                break;
                            } while(false);
                            _26630 = _26628;
                            break;
                        }
                        uint _12208 = _11999 - _12102;
                        if (_12208 >= uint(_351._m21.w))
                        {
                            _26630 = 1.0;
                            break;
                        }
                        float _12229 = _351._m27[_12208].w * length(in.m_4076 - _351._m27[_12208].xyz);
                        float3 _12247 = ((in.m_4076 + (_4815 * (_12229 * _351._m25.x))) + (_12033 * (_12229 * _351._m25.y))) - _351._m27[_12208].xyz;
                        float3 _12249 = abs(_12247);
                        float _12251 = _12249.x;
                        float _12253 = _12249.y;
                        bool _12254 = _12251 >= _12253;
                        bool _12262;
                        if (_12254)
                        {
                            _12262 = _12251 >= _12249.z;
                        }
                        else
                        {
                            _12262 = _12254;
                        }
                        float _26594;
                        int _26596;
                        if (_12262)
                        {
                            _26596 = (_12247.x > 0.0) ? 0 : 1;
                            _26594 = _12251;
                        }
                        else
                        {
                            float _12274 = _12249.z;
                            bool _12275 = _12253 >= _12274;
                            int _26597;
                            if (_12275)
                            {
                                _26597 = (_12247.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26597 = (_12247.z > 0.0) ? 4 : 5;
                            }
                            _26596 = _26597;
                            _26594 = _12275 ? _12253 : _12274;
                        }
                        if (_26594 <= 0.0)
                        {
                            _26630 = 1.0;
                            break;
                        }
                        float2 _12312 = float2(dot(_12247, _1272[_26596]), dot(_12247, _1281[_26596])) / float2(_26594 * _351._m24.z);
                        float _12319 = _351._m28[_12208].z + (_351._m28[_12208].w / _26594);
                        if (_12319 > 1.0)
                        {
                            _26630 = 1.0;
                            break;
                        }
                        float2 _12337 = _351._m28[_12208].xy + (float2(float(spvSMod(_26596, 3)), float(_26596 / 3)) * _351._m24.xy);
                        float2 _12732 = _12337 + (float2(0.5 + (0.5 * _12312.x), 0.5 - (0.5 * _12312.y)) * _351._m24.xy);
                        float2 _12745 = _351._m22.xy * 0.5;
                        float4 _12758 = float4(_12337 + _12745, (_12337 + _351._m24.xy) - _12745);
                        float _26612;
                        do
                        {
                            int _12775 = int(_351._m25.z);
                            if (_12775 > 0)
                            {
                                float2 _12809 = _351._m22.xy * _351._m25.w;
                                float _12811 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12819 = 1.0 / float(_12775);
                                float _26610;
                                float _26611;
                                float2 _26613;
                                _26613 = float2(cos(_12811), sin(_12811));
                                _26611 = 0.0;
                                _26610 = 0.0;
                                for (int _26609 = 0; _26609 < _12775; )
                                {
                                    float _12830 = (float(_26609) + 0.5) * _12819;
                                    float2 _12834 = _26613 * sqrt(_12830);
                                    float _12837 = 1.0 - (0.5 * _12830);
                                    _26613 = float2((_26613.x * (-0.7373688220977783203125)) - (_26613.y * 0.675490319728851318359375), (_26613.x * 0.675490319728851318359375) + (_26613.y * (-0.7373688220977783203125)));
                                    _26611 += _12837;
                                    _26610 += (_12837 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12732 + (_12834 * _12809), _12758.xy, _12758.zw), _12319).xy, _12319));
                                    _26609++;
                                    continue;
                                }
                                _26612 = _26610 / _26611;
                                break;
                            }
                            float _26608;
                            do
                            {
                                int _12923 = int(_351._m22.z);
                                if (_12923 <= 0)
                                {
                                    _26608 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12732, _12758.xy, _12758.zw), _12319).xy, _12319);
                                    break;
                                }
                                float2 _12946 = (_12732 / _351._m22.xy) + float2(0.5);
                                float2 _12947 = floor(_12946);
                                float2 _12952 = _12946 - _12947;
                                float2 _12955 = _12947 - float2(0.5);
                                bool _12959 = _12923 == 1;
                                if (_12959)
                                {
                                    float2 _12962 = _12952 * 2.0;
                                    _12907[0] = float2(3.0) - _12962;
                                    _12907[1] = float2(1.0) + _12962;
                                    _12908[0] = ((float2(2.0) - _12952) / _12907[0]) - float2(1.0);
                                    _12908[1] = (_12952 / _12907[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12989 = _12952 * 3.0;
                                    _12907[0] = float2(4.0) - _12989;
                                    _12907[1] = float2(7.0);
                                    _12907[2] = float2(1.0) + _12989;
                                    _12908[0] = ((float2(3.0) - (_12952 * 2.0)) / _12907[0]) - float2(2.0);
                                    _12908[1] = (float2(3.0) + _12952) / _12907[1];
                                    _12908[2] = (_12952 / _12907[2]) + float2(2.0);
                                }
                                int _26939 = _12959 ? 2 : 3;
                                int _26598;
                                float _26601;
                                _26601 = 0.0;
                                _26598 = 0;
                                float _26607;
                                for (; _26598 < _26939; _26601 = _26607, _26598++)
                                {
                                    _26607 = _26601;
                                    for (int _26604 = 0; _26604 < _26939; )
                                    {
                                        _26607 += ((_12907[_26604].x * _12907[_26598].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12955 + float2(_12908[_26604].x, _12908[_26598].y)), _12758.xy, _12758.zw), _12319).xy, _12319));
                                        _26604++;
                                        continue;
                                    }
                                }
                                _26608 = _26601 * (_12959 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26612 = _26608;
                            break;
                        } while(false);
                        _26630 = _26612;
                        break;
                    } while(false);
                    _26693 = _12064 * _26630;
                }
                else
                {
                    _26693 = _12064;
                }
                float _5069 = dot(_24736, _12033);
                _5098 = _26277 + (((_25536 * fast::max(_5069, 0.0)) * _26693) + (_26693 * ((powr(fast::max(dot(_24736, fast::normalize(_12033 + _4804)), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _5069))));
            }
            _26275 = _26277;
        }
        else
        {
            _26275 = _26276;
        }
        _26274 = _26275;
    }
    else
    {
        float4 _25378;
        if (_4460)
        {
            float4 _25362;
            if (_24469.x > 0.0)
            {
                _25362 = _4896.sample(_3045, _24488, gradient2d(_24507.xy, _24507.zw)) * _24469.x;
            }
            else
            {
                _25362 = float4(0.0);
            }
            float4 _25376;
            if (_24469.y > 0.0)
            {
                _25376 = _25362 + (_4896.sample(_3045, _24532, gradient2d(_24552.xy, _24552.zw)) * _24469.y);
            }
            else
            {
                _25376 = _25362;
            }
            float4 _25377;
            if (_24469.z > 0.0)
            {
                _25377 = _25376 + (_4896.sample(_3045, _24579, gradient2d(_24601.xy, _24601.zw)) * _24469.z);
            }
            else
            {
                _25377 = _25376;
            }
            _25378 = _25377;
        }
        else
        {
            _25378 = _4896.sample(_3045, _4456);
        }
        float _5125 = fast::clamp((_3388._m4.x * _25378.z) * in.m_5121.y, 0.0, 1.0);
        float _5136 = fast::clamp((_3388._m4.y * _25378.y) * in.m_5121.x, 0.04500000178813934326171875, 1.0);
        float _25527;
        float _25545;
        if (_25395 > 0.0)
        {
            _25545 = mix(_5125, _25469.y, _25395);
            _25527 = mix(_5136, fast::max(_25469.x, 0.04500000178813934326171875), _25395);
        }
        else
        {
            _25545 = _5125;
            _25527 = _5136;
        }
        float _5155 = _25527 * _25527;
        float3 _5160 = _25536 * (1.0 - _25545);
        float3 _5166 = mix(float3(0.039999999105930328369140625), _25536, float3(_25545));
        bool _5170 = _24621 > 0.0;
        float3 _25572;
        if (_5170)
        {
            float3 _5175 = dfdx(in.m_4076);
            float3 _5177 = dfdy(in.m_4076);
            float3 _5178 = cross(_5175, _5177);
            float3 _25573;
            if (dot(_5178, _5178) > 9.9999996826552253889678874634872e-21)
            {
                _25573 = fast::normalize((fast::normalize(_5178) * ((dot(_5178, _4804) < 0.0) ? (-1.0) : 1.0)) + (_24736 - _4569));
            }
            else
            {
                _25573 = _24736;
            }
            _25572 = _25573;
        }
        else
        {
            _25572 = _24736;
        }
        float _5204 = fast::max(dot(_25572, _4804), 9.9999997473787516355514526367188e-05);
        float _5213 = dot(_25572, _4797);
        float _5214 = fast::clamp(_5213, 0.0, 1.0);
        float _5219 = fast::clamp(dot(_25572, _4809), 0.0, 1.0);
        float _5224 = fast::clamp(dot(_4804, _4809), 0.0, 1.0);
        float _25576;
        float _25577;
        if (_5170)
        {
            _25577 = fast::max(_5204, 0.5);
            _25576 = fast::max(_5224, 0.5);
        }
        else
        {
            _25577 = _5204;
            _25576 = _5224;
        }
        float3 _13152 = float3(1.0) - _5166;
        float3 _13155 = _5166 + (_13152 * powr(1.0 - _25576, 5.0));
        float _13162 = _5155 * _5155;
        float _13167 = _13162 - 1.0;
        float _13169 = ((_5219 * _5219) * _13167) + 1.0;
        float _13189 = 1.0 - _13162;
        float _13193 = sqrt(((_25577 * _25577) * _13189) + _13162);
        float3 _5270 = (((((float3(1.0) - _13155) * _5160) * fast::clamp(dot(_24736, _4797), 0.0, 1.0)) + (((_13155 * ((_13162 / ((3.1415927410125732421875 * _13169) * _13169)) * (0.5 / fast::max((_5214 * _13193) + (_25577 * sqrt(((_5214 * _5214) * _13189) + _13162)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5214)) * _4859) * _25588;
        float3 _25705;
        if (_5170)
        {
            _25705 = _5270 + (((((_5160 * _4859) * _25588) * _24621) * fast::clamp(-_5213, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4804, _4797), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25705 = _5270;
        }
        bool _5305 = _351._m29.x > 0.5;
        float3 _25627;
        float2 _25651;
        float3 _25663;
        if (_5305)
        {
            float4 _13226 = _3144.sample(_3146, (((float2(_25577, _25527) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13285 = (_351._m29.z * _24736.x) - (_351._m29.w * _24736.z);
            float _13298 = (_351._m29.w * _24736.x) + (_351._m29.z * _24736.z);
            float _13316 = 1.09254801273345947265625 * _13285;
            spvUnsafeArray<float, 9> _22705 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24736.y, 0.48860299587249755859375 * _13298, 0.48860299587249755859375 * _13285, _13316 * _24736.y, (1.09254801273345947265625 * _24736.y) * _13298, 0.3153919875621795654296875 * (((3.0 * _13298) * _13298) - 1.0), _13316 * _13298, 0.546274006366729736328125 * ((_13285 * _13285) - (_24736.y * _24736.y)) });
            spvUnsafeArray<float, 9> _13230 = _22705;
            float3 _25609;
            _25609 = float3(0.0);
            for (int _25608 = 0; _25608 < 9; )
            {
                _25609 += (_3043.read(uint2((int2(496, 256) + int2(_25608, 0))), 0).xyz * _13230[_25608]);
                _25608++;
                continue;
            }
            float3 _5322 = reflect(-_4804, _25572);
            float _13411 = _5322.x;
            float _13416 = _5322.z;
            float2 _13448 = float2((precise::atan2((_351._m29.z * _13411) - (_351._m29.w * _13416), -((_351._m29.w * _13411) + (_351._m29.z * _13416))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5322.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13380 = _25527 * 5.0;
            int _13383 = min(int(_13380), 4);
            float2 _13469 = (_13448 * float2(_3100[_13383].zw)) - float2(0.5);
            float2 _13471 = floor(_13469);
            float2 _13474 = _13469 - _13471;
            int _13477 = int(_13471.x);
            int _13480 = int(_13471.y);
            int _25612;
            if (_13477 < 0)
            {
                _25612 = _13477 + _3100[_13383].z;
            }
            else
            {
                _25612 = _13477;
            }
            int _25613;
            if (_25612 >= _3100[_13383].z)
            {
                _25613 = _25612 - _3100[_13383].z;
            }
            else
            {
                _25613 = _25612;
            }
            int _13500 = _25613 + 1;
            int _26940 = (_13500 == _3100[_13383].z) ? 0 : _13500;
            int _13515 = min((_13480 + 1), (_3100[_13383].w - 1));
            int _13517 = max(_13480, 0);
            float3 _13570 = float3(_13474.x);
            int _13390 = _13383 + 1;
            float2 _13602 = (_13448 * float2(_3100[_13390].zw)) - float2(0.5);
            float2 _13604 = floor(_13602);
            float2 _13607 = _13602 - _13604;
            int _13610 = int(_13604.x);
            int _13613 = int(_13604.y);
            int _25619;
            if (_13610 < 0)
            {
                _25619 = _13610 + _3100[_13390].z;
            }
            else
            {
                _25619 = _13610;
            }
            int _25620;
            if (_25619 >= _3100[_13390].z)
            {
                _25620 = _25619 - _3100[_13390].z;
            }
            else
            {
                _25620 = _25619;
            }
            int _13633 = _25620 + 1;
            int _26941 = (_13633 == _3100[_13390].z) ? 0 : _13633;
            int _13648 = min((_13613 + 1), (_3100[_13390].w - 1));
            int _13650 = max(_13613, 0);
            float3 _13703 = float3(_13607.x);
            float3 _13405 = mix(mix(mix(_3043.read(uint2((_3100[_13383].xy + int2(_25613, _13517))), 0).xyz, _3043.read(uint2((_3100[_13383].xy + int2(_26940, _13517))), 0).xyz, _13570), mix(_3043.read(uint2((_3100[_13383].xy + int2(_25613, _13515))), 0).xyz, _3043.read(uint2((_3100[_13383].xy + int2(_26940, _13515))), 0).xyz, _13570), float3(_13474.y)), mix(mix(_3043.read(uint2((_3100[_13390].xy + int2(_25620, _13650))), 0).xyz, _3043.read(uint2((_3100[_13390].xy + int2(_26941, _13650))), 0).xyz, _13703), mix(_3043.read(uint2((_3100[_13390].xy + int2(_25620, _13648))), 0).xyz, _3043.read(uint2((_3100[_13390].xy + int2(_26941, _13648))), 0).xyz, _13703), float3(_13607.y)), float3(_13380 - float(_13383))) * _351._m29.y;
            _25663 = fast::max(_25609, float3(0.0)) * _351._m29.y;
            _25651 = _13226.xy;
            _25627 = _13405;
        }
        else
        {
            float4 _13721 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25527) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13723 = _13721.x;
            float3 _13758 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24736.y * 0.5) + 0.5)) * _351._m8.w;
            _25663 = _13758;
            _25651 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13723 * _13723, exp2((-9.27999973297119140625) * _25577)) * _13723) + _13721.y)) + _13721.zw;
            _25627 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4804, _25572).y * 0.5) + 0.5)) * _351._m8.w, _13758, float3(_25527));
        }
        bool _5354;
        if (_4863)
        {
            _5354 = _351._m33.z > 0.5;
        }
        else
        {
            _5354 = _4863;
        }
        float3 _25672;
        if (_5354)
        {
            float3 _25648;
            do
            {
                float _13837 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4815, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25527));
                if (_13837 <= 0.0)
                {
                    _25648 = _25627;
                    break;
                }
                float4 _13862 = _351._m30 * float4(in.m_4076 + ((_24736 - (_351._m31.xyz * dot(_24736, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13875 = ((float2(_13862.x, -_13862.y) / float2(_13862.w)) * 0.5) + float2(0.5);
                float _13879 = _351._m32.z * _25527;
                float3 _25646;
                float _25647;
                _25647 = 0.0;
                _25646 = float3(0.0);
                for (int _25645 = 0; _25645 < 12; )
                {
                    float _13886 = float(_25645);
                    float _13894 = _13886 * 2.3999631404876708984375;
                    float2 _13906 = _13875 + (float2(cos(_13894) * _351._m33.y, sin(_13894)) * (sqrt((_13886 + 0.5) * 0.083333335816860198974609375) * _13879));
                    float2 _13911 = fast::min(_13906, float2(1.0) - _13906);
                    float _13917 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13911.x, _13911.y));
                    float4 _13925 = _4389.sample(_3045, fast::clamp(_13906, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13927 = _13925.xyz;
                    _25647 += (_13925.w * _13917);
                    _25646 += ((_13927 / (float3(1.0) - fast::min(_13927, float3(0.99500000476837158203125)))) * _13917);
                    _25645++;
                    continue;
                }
                _25648 = mix(_25627, (_25646 * float3(0.083333335816860198974609375)) + (_25627 * (1.0 - (_25647 * 0.083333335816860198974609375))), float3(_13837));
                break;
            } while(false);
            _25672 = _25648;
        }
        else
        {
            _25672 = _25627;
        }
        float3 _5374 = (_5166 * _25651.x) + float3(_25651.y);
        float3 _5379 = (float3(1.0) - _5374) * _5160;
        float3 _5390 = _25705 + (((_5379 * _25663) + (_5374 * _25672)) * _25691);
        float3 _26200;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25713;
            if (_351._m34.y > 0.5)
            {
                int _14083 = int(_351._m34.y);
                int _14086 = int(_351._m34.x);
                float3 _25712;
                _25712 = _25663;
                float3 _26756;
                for (int _25711 = 0; _25711 < _14083; _25712 = _26756, _25711++)
                {
                    int _14098 = 8 * (_14086 + _25711);
                    float4 _14307 = as_type<float4>(_1794._m0[_14098 + 3]);
                    float4 _14351 = as_type<float4>(_1794._m0[_14098]);
                    float4 _14357 = as_type<float4>(_1794._m0[_14098 + 1]);
                    float4 _14363 = as_type<float4>(_1794._m0[_14098 + 2]);
                    float3 _14325 = _14351.xyz;
                    float _14329 = _14351.w;
                    float3 _14332 = _14357.xyz;
                    float _14336 = _14357.w;
                    float3 _14339 = _14363.xyz;
                    float _14343 = _14363.w;
                    float3 _14345 = float3(dot(_14325, in.m_4076) + _14329, dot(_14332, in.m_4076) + _14336, dot(_14339, in.m_4076) + _14343);
                    float3 _14107 = _14307.xyz;
                    float _14109 = _14307.w;
                    float _26242;
                    do
                    {
                        float3 _14375 = _14107 - abs(_14345);
                        float _14383 = fast::min(_14375.x, fast::min(_14375.y, _14375.z));
                        if (_14383 <= 0.0)
                        {
                            _26242 = 0.0;
                            break;
                        }
                        if (_14109 <= 0.0)
                        {
                            _26242 = 1.0;
                            break;
                        }
                        float _14395 = fast::min(_14383 / _14109, 1.0);
                        _26242 = (_14395 * _14395) * (3.0 - (2.0 * _14395));
                        break;
                    } while(false);
                    if (_26242 <= 0.0)
                    {
                        _26756 = _25712;
                        continue;
                    }
                    float3 _14118 = as_type<float4>(_1794._m0[_14098 + 4]).xyz;
                    float4 _14416 = as_type<float4>(_1794._m0[_14098 + 5]);
                    int _14422 = int(((device uint*)&_1794._m0[_14098 + 6])[0u]);
                    float _14432 = dot(_14325, _24736);
                    float _14438 = dot(_14332, _24736);
                    float _14444 = dot(_14339, _24736);
                    float3 _14445 = float3(_14432, _14438, _14444);
                    float3 _14138 = (in.m_4076 + (_24736 * _14416.x)) + (_4804 * _14416.y);
                    float3 _14157 = fast::clamp((((float3(dot(_14325, _14138) + _14329, dot(_14332, _14138) + _14336, dot(_14339, _14138) + _14343) + _14107) / fast::max(_14107 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14118) - float3(0.5), float3(0.0), _14118 - float3(1.0));
                    int3 _14159 = int3(_14118);
                    int3 _14166 = min(int3(_14157), max((_14159 - int3(2)), int3(0)));
                    float3 _14170 = _14157 - float3(_14166);
                    float _14525 = 0.48860299587249755859375 * _14438;
                    float _14528 = 0.48860299587249755859375 * _14444;
                    float _14531 = 0.48860299587249755859375 * _14432;
                    float _14536 = 1.09254801273345947265625 * _14432;
                    float _14539 = _14536 * _14438;
                    float _14545 = (1.09254801273345947265625 * _14438) * _14444;
                    float _14553 = 0.3153919875621795654296875 * (((3.0 * _14444) * _14444) - 1.0);
                    float _14559 = _14536 * _14444;
                    float _14573 = 0.546274006366729736328125 * ((_14432 * _14432) - (_14438 * _14438));
                    int3 _14592 = _14159 - int3(1);
                    int3 _14593 = min(_14166, _14592);
                    int _14598 = _14159.x;
                    int _14602 = _14159.y;
                    int _14610 = _14422 + ((_14593.x + (_14598 * (_14593.y + (_14602 * _14593.z)))) * 4);
                    float3 _14613 = float3(1.0) - _14170;
                    float3 _14631 = (((((float3(_14593) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _14641 = dot(_14631 * rsqrt(fast::max(dot(_14631, _14631), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    float _14644 = _14613.x;
                    float _14646 = _14613.y;
                    float _14647 = _14644 * _14646;
                    float _14649 = _14613.z;
                    int _14673 = _14610 + 3;
                    float _14659 = ((_14647 * _14649) * ((0.25 * (_14641 * _14641)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14673])[1u])).y > 0.5);
                    int _14703 = _14610 + 1;
                    int _14707 = _14610 + 2;
                    float2 _14719 = float2(as_type<half2>(_1794._m0[_14610].y));
                    float2 _14728 = float2(as_type<half2>(_1794._m0[_14703].x));
                    float2 _14737 = float2(as_type<half2>(_1794._m0[_14703].w));
                    float2 _14746 = float2(as_type<half2>(_1794._m0[_14707].z));
                    float3 _14834 = (((((((float3(float2(as_type<half2>(_1794._m0[_14610].x)), _14719.x) * 0.2820949852466583251953125) + (float3(_14719.y, float2(as_type<half2>(_1794._m0[_14610].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_14610].w)), _14728.x) * _14528)) + (float3(_14728.y, float2(as_type<half2>(_1794._m0[_14703].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_14703].z)), _14737.x) * _14539)) + (float3(_14737.y, float2(as_type<half2>(_1794._m0[_14707].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_14707].y)), _14746.x) * _14553)) + (float3(_14746.y, float2(as_type<half2>(_1794._m0[_14707].w))) * _14559);
                    int3 _14862 = min((_14166 + int3(1, 0, 0)), _14592);
                    int _14879 = _14422 + ((_14862.x + (_14598 * (_14862.y + (_14602 * _14862.z)))) * 4);
                    float3 _14900 = (((((float3(_14862) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _14910 = dot(_14900 * rsqrt(fast::max(dot(_14900, _14900), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    float _14916 = _14170.x * _14646;
                    int _14942 = _14879 + 3;
                    float _14928 = ((_14916 * _14649) * ((0.25 * (_14910 * _14910)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14942])[1u])).y > 0.5);
                    int _14972 = _14879 + 1;
                    int _14976 = _14879 + 2;
                    float2 _14988 = float2(as_type<half2>(_1794._m0[_14879].y));
                    float2 _14997 = float2(as_type<half2>(_1794._m0[_14972].x));
                    float2 _15006 = float2(as_type<half2>(_1794._m0[_14972].w));
                    float2 _15015 = float2(as_type<half2>(_1794._m0[_14976].z));
                    float3 _15103 = (((((((float3(float2(as_type<half2>(_1794._m0[_14879].x)), _14988.x) * 0.2820949852466583251953125) + (float3(_14988.y, float2(as_type<half2>(_1794._m0[_14879].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_14879].w)), _14997.x) * _14528)) + (float3(_14997.y, float2(as_type<half2>(_1794._m0[_14972].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_14972].z)), _15006.x) * _14539)) + (float3(_15006.y, float2(as_type<half2>(_1794._m0[_14976].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_14976].y)), _15015.x) * _14553)) + (float3(_15015.y, float2(as_type<half2>(_1794._m0[_14976].w))) * _14559);
                    int3 _15131 = min((_14166 + int3(0, 1, 0)), _14592);
                    int _15148 = _14422 + ((_15131.x + (_14598 * (_15131.y + (_14602 * _15131.z)))) * 4);
                    float3 _15169 = (((((float3(_15131) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _15179 = dot(_15169 * rsqrt(fast::max(dot(_15169, _15169), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    float _15185 = _14644 * _14170.y;
                    int _15211 = _15148 + 3;
                    float _15197 = ((_15185 * _14649) * ((0.25 * (_15179 * _15179)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15211])[1u])).y > 0.5);
                    int _15241 = _15148 + 1;
                    int _15245 = _15148 + 2;
                    float2 _15257 = float2(as_type<half2>(_1794._m0[_15148].y));
                    float2 _15266 = float2(as_type<half2>(_1794._m0[_15241].x));
                    float2 _15275 = float2(as_type<half2>(_1794._m0[_15241].w));
                    float2 _15284 = float2(as_type<half2>(_1794._m0[_15245].z));
                    float3 _15372 = (((((((float3(float2(as_type<half2>(_1794._m0[_15148].x)), _15257.x) * 0.2820949852466583251953125) + (float3(_15257.y, float2(as_type<half2>(_1794._m0[_15148].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_15148].w)), _15266.x) * _14528)) + (float3(_15266.y, float2(as_type<half2>(_1794._m0[_15241].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_15241].z)), _15275.x) * _14539)) + (float3(_15275.y, float2(as_type<half2>(_1794._m0[_15245].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_15245].y)), _15284.x) * _14553)) + (float3(_15284.y, float2(as_type<half2>(_1794._m0[_15245].w))) * _14559);
                    int3 _15400 = min((_14166 + int3(1, 1, 0)), _14592);
                    int _15417 = _14422 + ((_15400.x + (_14598 * (_15400.y + (_14602 * _15400.z)))) * 4);
                    float3 _15438 = (((((float3(_15400) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _15448 = dot(_15438 * rsqrt(fast::max(dot(_15438, _15438), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    float _15454 = _14170.x * _14170.y;
                    int _15480 = _15417 + 3;
                    float _15466 = ((_15454 * _14649) * ((0.25 * (_15448 * _15448)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15480])[1u])).y > 0.5);
                    int _15510 = _15417 + 1;
                    int _15514 = _15417 + 2;
                    float2 _15526 = float2(as_type<half2>(_1794._m0[_15417].y));
                    float2 _15535 = float2(as_type<half2>(_1794._m0[_15510].x));
                    float2 _15544 = float2(as_type<half2>(_1794._m0[_15510].w));
                    float2 _15553 = float2(as_type<half2>(_1794._m0[_15514].z));
                    float3 _15641 = (((((((float3(float2(as_type<half2>(_1794._m0[_15417].x)), _15526.x) * 0.2820949852466583251953125) + (float3(_15526.y, float2(as_type<half2>(_1794._m0[_15417].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_15417].w)), _15535.x) * _14528)) + (float3(_15535.y, float2(as_type<half2>(_1794._m0[_15510].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_15510].z)), _15544.x) * _14539)) + (float3(_15544.y, float2(as_type<half2>(_1794._m0[_15514].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_15514].y)), _15553.x) * _14553)) + (float3(_15553.y, float2(as_type<half2>(_1794._m0[_15514].w))) * _14559);
                    int3 _15669 = min((_14166 + int3(0, 0, 1)), _14592);
                    int _15686 = _14422 + ((_15669.x + (_14598 * (_15669.y + (_14602 * _15669.z)))) * 4);
                    float3 _15707 = (((((float3(_15669) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _15717 = dot(_15707 * rsqrt(fast::max(dot(_15707, _15707), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    int _15749 = _15686 + 3;
                    float _15735 = ((_14647 * _14170.z) * ((0.25 * (_15717 * _15717)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15749])[1u])).y > 0.5);
                    int _15779 = _15686 + 1;
                    int _15783 = _15686 + 2;
                    float2 _15795 = float2(as_type<half2>(_1794._m0[_15686].y));
                    float2 _15804 = float2(as_type<half2>(_1794._m0[_15779].x));
                    float2 _15813 = float2(as_type<half2>(_1794._m0[_15779].w));
                    float2 _15822 = float2(as_type<half2>(_1794._m0[_15783].z));
                    float3 _15910 = (((((((float3(float2(as_type<half2>(_1794._m0[_15686].x)), _15795.x) * 0.2820949852466583251953125) + (float3(_15795.y, float2(as_type<half2>(_1794._m0[_15686].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_15686].w)), _15804.x) * _14528)) + (float3(_15804.y, float2(as_type<half2>(_1794._m0[_15779].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_15779].z)), _15813.x) * _14539)) + (float3(_15813.y, float2(as_type<half2>(_1794._m0[_15783].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_15783].y)), _15822.x) * _14553)) + (float3(_15822.y, float2(as_type<half2>(_1794._m0[_15783].w))) * _14559);
                    float4 _14237 = (((float4((_14834 + (float3(float2(as_type<half2>(_1794._m0[_14673].x)), float2(as_type<half2>(_1794._m0[_14673].y)).x) * _14573)) * _14659, _14659) + float4((_15103 + (float3(float2(as_type<half2>(_1794._m0[_14942].x)), float2(as_type<half2>(_1794._m0[_14942].y)).x) * _14573)) * _14928, _14928)) + float4((_15372 + (float3(float2(as_type<half2>(_1794._m0[_15211].x)), float2(as_type<half2>(_1794._m0[_15211].y)).x) * _14573)) * _15197, _15197)) + float4((_15641 + (float3(float2(as_type<half2>(_1794._m0[_15480].x)), float2(as_type<half2>(_1794._m0[_15480].y)).x) * _14573)) * _15466, _15466)) + float4((_15910 + (float3(float2(as_type<half2>(_1794._m0[_15749].x)), float2(as_type<half2>(_1794._m0[_15749].y)).x) * _14573)) * _15735, _15735);
                    int3 _15938 = min((_14166 + int3(1, 0, 1)), _14592);
                    int _15955 = _14422 + ((_15938.x + (_14598 * (_15938.y + (_14602 * _15938.z)))) * 4);
                    float3 _15976 = (((((float3(_15938) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _15986 = dot(_15976 * rsqrt(fast::max(dot(_15976, _15976), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    int _16018 = _15955 + 3;
                    float _16004 = ((_14916 * _14170.z) * ((0.25 * (_15986 * _15986)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16018])[1u])).y > 0.5);
                    int _16048 = _15955 + 1;
                    int _16052 = _15955 + 2;
                    float2 _16064 = float2(as_type<half2>(_1794._m0[_15955].y));
                    float2 _16073 = float2(as_type<half2>(_1794._m0[_16048].x));
                    float2 _16082 = float2(as_type<half2>(_1794._m0[_16048].w));
                    float2 _16091 = float2(as_type<half2>(_1794._m0[_16052].z));
                    float3 _16179 = (((((((float3(float2(as_type<half2>(_1794._m0[_15955].x)), _16064.x) * 0.2820949852466583251953125) + (float3(_16064.y, float2(as_type<half2>(_1794._m0[_15955].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_15955].w)), _16073.x) * _14528)) + (float3(_16073.y, float2(as_type<half2>(_1794._m0[_16048].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_16048].z)), _16082.x) * _14539)) + (float3(_16082.y, float2(as_type<half2>(_1794._m0[_16052].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_16052].y)), _16091.x) * _14553)) + (float3(_16091.y, float2(as_type<half2>(_1794._m0[_16052].w))) * _14559);
                    int3 _16207 = min((_14166 + int3(0, 1, 1)), _14592);
                    int _16224 = _14422 + ((_16207.x + (_14598 * (_16207.y + (_14602 * _16207.z)))) * 4);
                    float3 _16245 = (((((float3(_16207) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _16255 = dot(_16245 * rsqrt(fast::max(dot(_16245, _16245), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    int _16287 = _16224 + 3;
                    float _16273 = ((_15185 * _14170.z) * ((0.25 * (_16255 * _16255)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16287])[1u])).y > 0.5);
                    int _16317 = _16224 + 1;
                    int _16321 = _16224 + 2;
                    float2 _16333 = float2(as_type<half2>(_1794._m0[_16224].y));
                    float2 _16342 = float2(as_type<half2>(_1794._m0[_16317].x));
                    float2 _16351 = float2(as_type<half2>(_1794._m0[_16317].w));
                    float2 _16360 = float2(as_type<half2>(_1794._m0[_16321].z));
                    float3 _16448 = (((((((float3(float2(as_type<half2>(_1794._m0[_16224].x)), _16333.x) * 0.2820949852466583251953125) + (float3(_16333.y, float2(as_type<half2>(_1794._m0[_16224].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_16224].w)), _16342.x) * _14528)) + (float3(_16342.y, float2(as_type<half2>(_1794._m0[_16317].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_16317].z)), _16351.x) * _14539)) + (float3(_16351.y, float2(as_type<half2>(_1794._m0[_16321].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_16321].y)), _16360.x) * _14553)) + (float3(_16360.y, float2(as_type<half2>(_1794._m0[_16321].w))) * _14559);
                    int3 _16476 = min((_14166 + int3(1)), _14592);
                    int _16493 = _14422 + ((_16476.x + (_14598 * (_16476.y + (_14602 * _16476.z)))) * 4);
                    float3 _16514 = (((((float3(_16476) + float3(0.5)) / _14118) * _14107) * 2.0) - _14107) - _14345;
                    float _16524 = dot(_16514 * rsqrt(fast::max(dot(_16514, _16514), 1.0000000133514319600180897396058e-10)), _14445) + 1.0;
                    int _16556 = _16493 + 3;
                    float _16542 = ((_15454 * _14170.z) * ((0.25 * (_16524 * _16524)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16556])[1u])).y > 0.5);
                    int _16586 = _16493 + 1;
                    int _16590 = _16493 + 2;
                    float2 _16602 = float2(as_type<half2>(_1794._m0[_16493].y));
                    float2 _16611 = float2(as_type<half2>(_1794._m0[_16586].x));
                    float2 _16620 = float2(as_type<half2>(_1794._m0[_16586].w));
                    float2 _16629 = float2(as_type<half2>(_1794._m0[_16590].z));
                    float3 _16717 = (((((((float3(float2(as_type<half2>(_1794._m0[_16493].x)), _16602.x) * 0.2820949852466583251953125) + (float3(_16602.y, float2(as_type<half2>(_1794._m0[_16493].z))) * _14525)) + (float3(float2(as_type<half2>(_1794._m0[_16493].w)), _16611.x) * _14528)) + (float3(_16611.y, float2(as_type<half2>(_1794._m0[_16586].y))) * _14531)) + (float3(float2(as_type<half2>(_1794._m0[_16586].z)), _16620.x) * _14539)) + (float3(_16620.y, float2(as_type<half2>(_1794._m0[_16590].x))) * _14545)) + (float3(float2(as_type<half2>(_1794._m0[_16590].y)), _16629.x) * _14553)) + (float3(_16629.y, float2(as_type<half2>(_1794._m0[_16590].w))) * _14559);
                    float4 _14276 = ((_14237 + float4((_16179 + (float3(float2(as_type<half2>(_1794._m0[_16018].x)), float2(as_type<half2>(_1794._m0[_16018].y)).x) * _14573)) * _16004, _16004)) + float4((_16448 + (float3(float2(as_type<half2>(_1794._m0[_16287].x)), float2(as_type<half2>(_1794._m0[_16287].y)).x) * _14573)) * _16273, _16273)) + float4((_16717 + (float3(float2(as_type<half2>(_1794._m0[_16556].x)), float2(as_type<half2>(_1794._m0[_16556].y)).x) * _14573)) * _16542, _16542);
                    float _14280 = _14276.w;
                    float3 _26757;
                    if (_14280 > 9.9999997473787516355514526367188e-06)
                    {
                        _26757 = mix(_25712, (fast::max(_14276.xyz, float3(0.0)) / float3(_14280)) * _14416.z, float3(_26242));
                    }
                    else
                    {
                        _26757 = _25712;
                    }
                    _26756 = _26757;
                }
                _25713 = _25712;
            }
            else
            {
                _25713 = _25663;
            }
            float3 _25941;
            if (_351._m34.x > 0.5)
            {
                float3 _25750;
                if (_5305)
                {
                    float3 _5435 = reflect(-_4804, _25572);
                    float _16782 = _5435.x;
                    float _16787 = _5435.z;
                    float2 _16819 = float2((precise::atan2((_351._m29.z * _16782) - (_351._m29.w * _16787), -((_351._m29.w * _16782) + (_351._m29.z * _16787))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5435.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16751 = _25527 * 5.0;
                    int _16754 = min(int(_16751), 4);
                    float2 _16840 = (_16819 * float2(_3100[_16754].zw)) - float2(0.5);
                    float2 _16842 = floor(_16840);
                    float2 _16845 = _16840 - _16842;
                    int _16848 = int(_16842.x);
                    int _16851 = int(_16842.y);
                    int _25736;
                    if (_16848 < 0)
                    {
                        _25736 = _16848 + _3100[_16754].z;
                    }
                    else
                    {
                        _25736 = _16848;
                    }
                    int _25737;
                    if (_25736 >= _3100[_16754].z)
                    {
                        _25737 = _25736 - _3100[_16754].z;
                    }
                    else
                    {
                        _25737 = _25736;
                    }
                    int _16871 = _25737 + 1;
                    int _26942 = (_16871 == _3100[_16754].z) ? 0 : _16871;
                    int _16886 = min((_16851 + 1), (_3100[_16754].w - 1));
                    int _16888 = max(_16851, 0);
                    float3 _16941 = float3(_16845.x);
                    int _16761 = _16754 + 1;
                    float2 _16973 = (_16819 * float2(_3100[_16761].zw)) - float2(0.5);
                    float2 _16975 = floor(_16973);
                    float2 _16978 = _16973 - _16975;
                    int _16981 = int(_16975.x);
                    int _16984 = int(_16975.y);
                    int _25743;
                    if (_16981 < 0)
                    {
                        _25743 = _16981 + _3100[_16761].z;
                    }
                    else
                    {
                        _25743 = _16981;
                    }
                    int _25744;
                    if (_25743 >= _3100[_16761].z)
                    {
                        _25744 = _25743 - _3100[_16761].z;
                    }
                    else
                    {
                        _25744 = _25743;
                    }
                    int _17004 = _25744 + 1;
                    int _26943 = (_17004 == _3100[_16761].z) ? 0 : _17004;
                    int _17019 = min((_16984 + 1), (_3100[_16761].w - 1));
                    int _17021 = max(_16984, 0);
                    float3 _17074 = float3(_16978.x);
                    float3 _16776 = mix(mix(mix(_3043.read(uint2((_3100[_16754].xy + int2(_25737, _16888))), 0).xyz, _3043.read(uint2((_3100[_16754].xy + int2(_26942, _16888))), 0).xyz, _16941), mix(_3043.read(uint2((_3100[_16754].xy + int2(_25737, _16886))), 0).xyz, _3043.read(uint2((_3100[_16754].xy + int2(_26942, _16886))), 0).xyz, _16941), float3(_16845.y)), mix(mix(_3043.read(uint2((_3100[_16761].xy + int2(_25744, _17021))), 0).xyz, _3043.read(uint2((_3100[_16761].xy + int2(_26943, _17021))), 0).xyz, _17074), mix(_3043.read(uint2((_3100[_16761].xy + int2(_25744, _17019))), 0).xyz, _3043.read(uint2((_3100[_16761].xy + int2(_26943, _17019))), 0).xyz, _17074), float3(_16978.y)), float3(_16751 - float(_16754))) * _351._m29.y;
                    _25750 = _16776;
                }
                else
                {
                    _25750 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4804, _25572).y * 0.5) + 0.5)) * _351._m8.w, _25663, float3(_25527));
                }
                float3 _5455 = reflect(-_4804, _25572);
                int _17140 = int(_351._m34.x);
                float _25766;
                float3 _25832;
                _25832 = float3(0.0);
                _25766 = 0.0;
                float _26770;
                float3 _26771;
                for (int _25765 = 0; _25765 < _17140; _25832 = _26771, _25766 = _26770, _25765++)
                {
                    if (_25766 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17152 = _25765 * 8;
                    float4 _17267 = as_type<float4>(_1794._m0[_17152]);
                    float4 _17273 = as_type<float4>(_1794._m0[_17152 + 1]);
                    float4 _17279 = as_type<float4>(_1794._m0[_17152 + 2]);
                    float3 _17241 = _17267.xyz;
                    float3 _17248 = _17273.xyz;
                    float3 _17255 = _17279.xyz;
                    float3 _17261 = float3(dot(_17241, in.m_4076) + _17267.w, dot(_17248, in.m_4076) + _17273.w, dot(_17255, in.m_4076) + _17279.w);
                    float4 _17285 = as_type<float4>(_1794._m0[_17152 + 3]);
                    float _17163 = _17285.w;
                    float _25767;
                    do
                    {
                        float3 _17297 = _17285.xyz - abs(_17261);
                        float _17305 = fast::min(_17297.x, fast::min(_17297.y, _17297.z));
                        if (_17305 <= 0.0)
                        {
                            _25767 = 0.0;
                            break;
                        }
                        if (_17163 <= 0.0)
                        {
                            _25767 = 1.0;
                            break;
                        }
                        float _17317 = fast::min(_17305 / _17163, 1.0);
                        _25767 = (_17317 * _17317) * (3.0 - (2.0 * _17317));
                        break;
                    } while(false);
                    if (_25767 <= 0.0)
                    {
                        _26771 = _25832;
                        _26770 = _25766;
                        continue;
                    }
                    float4 _17332 = as_type<float4>(_1794._m0[_17152 + 4]);
                    float4 _17338 = as_type<float4>(_1794._m0[_17152 + 5]);
                    float3 _17361 = float3(dot(_17241, _5455), dot(_17248, _5455), dot(_17255, _5455));
                    float3 _25769;
                    if (_17332.w > 0.5)
                    {
                        float3 _17185 = _17332.xyz;
                        float3 _17391 = -_17185;
                        float3 _17393 = fast::clamp(_17261, _17391, _17185);
                        float3 _17403 = step(float3(9.9999999747524270787835121154785e-07), abs(_17361));
                        float3 _17413 = mix(float3(1000000015047466219876688855040.0), (mix(_17391, _17185, step(float3(0.0), _17361)) - _17393) / mix(float3(9.9999999747524270787835121154785e-07), _17361, _17403), _17403);
                        float3 _17429 = (_17393 + (_17361 * fast::max(fast::min(_17413.x, fast::min(_17413.y, _17413.z)), 0.0))) - _17338.xyz;
                        float3 _25768;
                        if (dot(_17429, _17429) > 9.9999999600419720025001879548654e-13)
                        {
                            _25768 = fast::normalize(_17429);
                        }
                        else
                        {
                            _25768 = _17361;
                        }
                        _25769 = _25768;
                    }
                    else
                    {
                        _25769 = _17361;
                    }
                    int _17446 = int(((device uint*)&_1794._m0[_17152 + 6])[0u]);
                    float2 _17496 = float2((precise::atan2(_25769.x, -_25769.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25769.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17462 = _25527 * 5.0;
                    int _17465 = min(int(_17462), 4);
                    int _17536 = _17446 + _1865[_17465].x;
                    float2 _17543 = (_17496 * float2(_1865[_17465].yz)) - float2(0.5);
                    float2 _17545 = floor(_17543);
                    float2 _17548 = _17543 - _17545;
                    int _17551 = int(_17545.x);
                    int _17554 = int(_17545.y);
                    int _25770;
                    if (_17551 < 0)
                    {
                        _25770 = _17551 + _1865[_17465].y;
                    }
                    else
                    {
                        _25770 = _17551;
                    }
                    int _25771;
                    if (_25770 >= _1865[_17465].y)
                    {
                        _25771 = _25770 - _1865[_17465].y;
                    }
                    else
                    {
                        _25771 = _25770;
                    }
                    int _17574 = _25771 + 1;
                    int _26944 = (_17574 == _1865[_17465].y) ? 0 : _17574;
                    int _17642 = _17536 + (max(_17554, 0) * _1865[_17465].y);
                    int _17644 = _17642 + _25771;
                    int _17646 = _17644 >> 1;
                    uint2 _25777;
                    if ((_17644 & 1) == 0)
                    {
                        _25777 = _1794._m0[_17646].xy;
                    }
                    else
                    {
                        _25777 = _1794._m0[_17646].zw;
                    }
                    int _17682 = _17642 + _26944;
                    int _17684 = _17682 >> 1;
                    uint2 _25779;
                    if ((_17682 & 1) == 0)
                    {
                        _25779 = _1794._m0[_17684].xy;
                    }
                    else
                    {
                        _25779 = _1794._m0[_17684].zw;
                    }
                    int _17718 = _17536 + (min((_17554 + 1), (_1865[_17465].z - 1)) * _1865[_17465].y);
                    int _17720 = _17718 + _25771;
                    int _17722 = _17720 >> 1;
                    uint2 _25782;
                    if ((_17720 & 1) == 0)
                    {
                        _25782 = _1794._m0[_17722].xy;
                    }
                    else
                    {
                        _25782 = _1794._m0[_17722].zw;
                    }
                    int _17758 = _17718 + _26944;
                    int _17760 = _17758 >> 1;
                    uint2 _25783;
                    if ((_17758 & 1) == 0)
                    {
                        _25783 = _1794._m0[_17760].xy;
                    }
                    else
                    {
                        _25783 = _1794._m0[_17760].zw;
                    }
                    float3 _17620 = float3(_17548.x);
                    int _17471 = _17465 + 1;
                    int _17823 = _17446 + _1865[_17471].x;
                    float2 _17830 = (_17496 * float2(_1865[_17471].yz)) - float2(0.5);
                    float2 _17832 = floor(_17830);
                    float2 _17835 = _17830 - _17832;
                    int _17838 = int(_17832.x);
                    int _17841 = int(_17832.y);
                    int _25784;
                    if (_17838 < 0)
                    {
                        _25784 = _17838 + _1865[_17471].y;
                    }
                    else
                    {
                        _25784 = _17838;
                    }
                    int _25785;
                    if (_25784 >= _1865[_17471].y)
                    {
                        _25785 = _25784 - _1865[_17471].y;
                    }
                    else
                    {
                        _25785 = _25784;
                    }
                    int _17861 = _25785 + 1;
                    int _26945 = (_17861 == _1865[_17471].y) ? 0 : _17861;
                    int _17929 = _17823 + (max(_17841, 0) * _1865[_17471].y);
                    int _17931 = _17929 + _25785;
                    int _17933 = _17931 >> 1;
                    uint2 _25791;
                    if ((_17931 & 1) == 0)
                    {
                        _25791 = _1794._m0[_17933].xy;
                    }
                    else
                    {
                        _25791 = _1794._m0[_17933].zw;
                    }
                    int _17969 = _17929 + _26945;
                    int _17971 = _17969 >> 1;
                    uint2 _25793;
                    if ((_17969 & 1) == 0)
                    {
                        _25793 = _1794._m0[_17971].xy;
                    }
                    else
                    {
                        _25793 = _1794._m0[_17971].zw;
                    }
                    int _18005 = _17823 + (min((_17841 + 1), (_1865[_17471].z - 1)) * _1865[_17471].y);
                    int _18007 = _18005 + _25785;
                    int _18009 = _18007 >> 1;
                    uint2 _25796;
                    if ((_18007 & 1) == 0)
                    {
                        _25796 = _1794._m0[_18009].xy;
                    }
                    else
                    {
                        _25796 = _1794._m0[_18009].zw;
                    }
                    int _18045 = _18005 + _26945;
                    int _18047 = _18045 >> 1;
                    uint2 _25797;
                    if ((_18045 & 1) == 0)
                    {
                        _25797 = _1794._m0[_18047].xy;
                    }
                    else
                    {
                        _25797 = _1794._m0[_18047].zw;
                    }
                    float3 _17907 = float3(_17835.x);
                    float3 _17201 = mix(mix(mix(float3(float2(as_type<half2>(_25777.x)), float2(as_type<half2>(_25777.y)).x), float3(float2(as_type<half2>(_25779.x)), float2(as_type<half2>(_25779.y)).x), _17620), mix(float3(float2(as_type<half2>(_25782.x)), float2(as_type<half2>(_25782.y)).x), float3(float2(as_type<half2>(_25783.x)), float2(as_type<half2>(_25783.y)).x), _17620), float3(_17548.y)), mix(mix(float3(float2(as_type<half2>(_25791.x)), float2(as_type<half2>(_25791.y)).x), float3(float2(as_type<half2>(_25793.x)), float2(as_type<half2>(_25793.y)).x), _17907), mix(float3(float2(as_type<half2>(_25796.x)), float2(as_type<half2>(_25796.y)).x), float3(float2(as_type<half2>(_25797.x)), float2(as_type<half2>(_25797.y)).x), _17907), float3(_17835.y)), float3(_17462 - float(_17465))) * _17338.w;
                    float _17205 = _25767 * (1.0 - _25766);
                    _26771 = _25832 + (_17201 * _17205);
                    _26770 = _25766 + _17205;
                }
                float3 _17223 = _25832 + (_25750 * (1.0 - _25766));
                bool _5472;
                if (_4863)
                {
                    _5472 = _351._m33.z > 0.5;
                }
                else
                {
                    _5472 = _4863;
                }
                float3 _25942;
                if (_5472)
                {
                    float3 _25908;
                    do
                    {
                        float _18132 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4815, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25527));
                        if (_18132 <= 0.0)
                        {
                            _25908 = _17223;
                            break;
                        }
                        float4 _18157 = _351._m30 * float4(in.m_4076 + ((_24736 - (_351._m31.xyz * dot(_24736, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18170 = ((float2(_18157.x, -_18157.y) / float2(_18157.w)) * 0.5) + float2(0.5);
                        float _18174 = _351._m32.z * _25527;
                        float3 _25906;
                        float _25907;
                        _25907 = 0.0;
                        _25906 = float3(0.0);
                        for (int _25905 = 0; _25905 < 12; )
                        {
                            float _18181 = float(_25905);
                            float _18189 = _18181 * 2.3999631404876708984375;
                            float2 _18201 = _18170 + (float2(cos(_18189) * _351._m33.y, sin(_18189)) * (sqrt((_18181 + 0.5) * 0.083333335816860198974609375) * _18174));
                            float2 _18206 = fast::min(_18201, float2(1.0) - _18201);
                            float _18212 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18206.x, _18206.y));
                            float4 _18220 = _4389.sample(_3045, fast::clamp(_18201, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18222 = _18220.xyz;
                            _25907 += (_18220.w * _18212);
                            _25906 += ((_18222 / (float3(1.0) - fast::min(_18222, float3(0.99500000476837158203125)))) * _18212);
                            _25905++;
                            continue;
                        }
                        _25908 = mix(_17223, (_25906 * float3(0.083333335816860198974609375)) + (_17223 * (1.0 - (_25907 * 0.083333335816860198974609375))), float3(_18132));
                        break;
                    } while(false);
                    _25942 = _25908;
                }
                else
                {
                    _25942 = _17223;
                }
                _25941 = _25942;
            }
            else
            {
                _25941 = _25672;
            }
            _26200 = _5390 + (((_5379 * (_25713 - _25663)) + (_5374 * (_25941 - _25672))) * _25691);
        }
        else
        {
            _26200 = _5390;
        }
        float3 _26278;
        if (_351._m13.w > 0.5)
        {
            float2 _18286 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18314 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18286.y) * _351._m13.x) + _18286.x);
            uint _18316 = _18314 >> uint(2);
            uint _18318 = _18314 & 3u;
            uint _18322 = _4204._m0[_18316][_18318] & 65535u;
            uint _18324 = _4204._m0[_18316][_18318] >> uint(16);
            float3 _26199;
            _26199 = _26200;
            float3 _5601;
            spvUnsafeArray<float2, 3> _18888;
            spvUnsafeArray<float2, 3> _18889;
            spvUnsafeArray<float2, 3> _19251;
            spvUnsafeArray<float2, 3> _19252;
            for (uint _26043 = _18322; _26043 < (_18322 + _18324); _26199 = _5601, _26043++)
            {
                uint _18330 = _26043 / 3u;
                uint _18343 = (_4225._m0[_18330 >> uint(2)][_18330 & 3u] >> ((_26043 - (_18330 * 3u)) * 10u)) & 1023u;
                float3 _18360 = _4069._m0[_18343].xyz - in.m_4076;
                float _18363 = dot(_18360, _18360);
                float _18367 = _18363 * _4069._m0[_18343].w;
                float _18372 = fast::clamp(1.0 - (_18367 * _18367), 0.0, 1.0);
                float3 _18377 = _18360 * rsqrt(fast::max(_18363, 9.9999999392252902907785028219223e-09));
                float _18395 = fast::clamp((dot(-_18377, _4111._m0[_18343].xyz) * _4103._m0[_18343].w) + _4111._m0[_18343].w, 0.0, 1.0);
                float3 _18408 = _4103._m0[_18343].xyz * ((((_18372 * _18372) * _18395) * _18395) / fast::max(_18363, 9.9999997473787516355514526367188e-05));
                float3 _26197;
                if (_4820)
                {
                    float _26080;
                    do
                    {
                        uint _18446 = uint(_351._m21.z);
                        if (_18343 < _18446)
                        {
                            float _18468 = _351._m26[_18343].z * fast::max((_351._m15[_18343] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _18492 = _351._m15[_18343] * float4((in.m_4076 + (_4815 * (_18468 * _351._m25.x))) + (_18377 * (_18468 * _351._m25.y)), 1.0);
                            float _18494 = _18492.w;
                            if (_18494 <= 0.0)
                            {
                                _26080 = 1.0;
                                break;
                            }
                            float3 _18503 = _18492.xyz / float3(_18494);
                            float _18505 = _18503.x;
                            bool _18506 = _18505 < 0.0;
                            bool _18513;
                            if (!_18506)
                            {
                                _18513 = _18505 > 1.0;
                            }
                            else
                            {
                                _18513 = _18506;
                            }
                            bool _18520;
                            if (!_18513)
                            {
                                _18520 = _18503.y < 0.0;
                            }
                            else
                            {
                                _18520 = _18513;
                            }
                            bool _18527;
                            if (!_18520)
                            {
                                _18527 = _18503.y > 1.0;
                            }
                            else
                            {
                                _18527 = _18520;
                            }
                            bool _18534;
                            if (!_18527)
                            {
                                _18534 = _18503.z > 1.0;
                            }
                            else
                            {
                                _18534 = _18527;
                            }
                            if (_18534)
                            {
                                _26080 = 1.0;
                                break;
                            }
                            float _18540 = _18503.z;
                            float2 _18713 = _351._m26[_18343].xy + (_18503.xy * _351._m23.zw);
                            float2 _18726 = _351._m22.xy * 0.5;
                            float4 _18739 = float4(_351._m26[_18343].xy + _18726, (_351._m26[_18343].xy + _351._m23.zw) - _18726);
                            float _26078;
                            do
                            {
                                int _18756 = int(_351._m25.z);
                                if (_18756 > 0)
                                {
                                    float2 _18790 = _351._m22.xy * _351._m25.w;
                                    float _18792 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18800 = 1.0 / float(_18756);
                                    float _26076;
                                    float _26077;
                                    float2 _26079;
                                    _26079 = float2(cos(_18792), sin(_18792));
                                    _26077 = 0.0;
                                    _26076 = 0.0;
                                    for (int _26075 = 0; _26075 < _18756; )
                                    {
                                        float _18811 = (float(_26075) + 0.5) * _18800;
                                        float2 _18815 = _26079 * sqrt(_18811);
                                        float _18818 = 1.0 - (0.5 * _18811);
                                        _26079 = float2((_26079.x * (-0.7373688220977783203125)) - (_26079.y * 0.675490319728851318359375), (_26079.x * 0.675490319728851318359375) + (_26079.y * (-0.7373688220977783203125)));
                                        _26077 += _18818;
                                        _26076 += (_18818 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18713 + (_18815 * _18790), _18739.xy, _18739.zw), _18540).xy, _18540));
                                        _26075++;
                                        continue;
                                    }
                                    _26078 = _26076 / _26077;
                                    break;
                                }
                                float _26074;
                                do
                                {
                                    int _18904 = int(_351._m22.z);
                                    if (_18904 <= 0)
                                    {
                                        float2 _18914 = fast::clamp(_18713, _18739.xy, _18739.zw);
                                        _26074 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18914, _18540).xy, _18540);
                                        break;
                                    }
                                    float2 _18927 = (_18713 / _351._m22.xy) + float2(0.5);
                                    float2 _18928 = floor(_18927);
                                    float2 _18933 = _18927 - _18928;
                                    float2 _18936 = _18928 - float2(0.5);
                                    bool _18940 = _18904 == 1;
                                    if (_18940)
                                    {
                                        float2 _18943 = _18933 * 2.0;
                                        _18888[0] = float2(3.0) - _18943;
                                        _18888[1] = float2(1.0) + _18943;
                                        _18889[0] = ((float2(2.0) - _18933) / _18888[0]) - float2(1.0);
                                        _18889[1] = (_18933 / _18888[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18970 = _18933 * 3.0;
                                        _18888[0] = float2(4.0) - _18970;
                                        _18888[1] = float2(7.0);
                                        _18888[2] = float2(1.0) + _18970;
                                        _18889[0] = ((float2(3.0) - (_18933 * 2.0)) / _18888[0]) - float2(2.0);
                                        _18889[1] = (float2(3.0) + _18933) / _18888[1];
                                        _18889[2] = (_18933 / _18888[2]) + float2(2.0);
                                    }
                                    int _26947 = _18940 ? 2 : 3;
                                    int _26064;
                                    float _26067;
                                    _26067 = 0.0;
                                    _26064 = 0;
                                    float _26073;
                                    for (; _26064 < _26947; _26067 = _26073, _26064++)
                                    {
                                        _26073 = _26067;
                                        for (int _26070 = 0; _26070 < _26947; )
                                        {
                                            _26073 += ((_18888[_26070].x * _18888[_26064].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18936 + float2(_18889[_26070].x, _18889[_26064].y)), _18739.xy, _18739.zw), _18540).xy, _18540));
                                            _26070++;
                                            continue;
                                        }
                                    }
                                    _26074 = _26067 * (_18940 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26078 = _26074;
                                break;
                            } while(false);
                            _26080 = _26078;
                            break;
                        }
                        uint _18552 = _18343 - _18446;
                        if (_18552 >= uint(_351._m21.w))
                        {
                            _26080 = 1.0;
                            break;
                        }
                        float _18573 = _351._m27[_18552].w * length(in.m_4076 - _351._m27[_18552].xyz);
                        float3 _18591 = ((in.m_4076 + (_4815 * (_18573 * _351._m25.x))) + (_18377 * (_18573 * _351._m25.y))) - _351._m27[_18552].xyz;
                        float3 _18593 = abs(_18591);
                        float _18595 = _18593.x;
                        float _18597 = _18593.y;
                        bool _18598 = _18595 >= _18597;
                        bool _18606;
                        if (_18598)
                        {
                            _18606 = _18595 >= _18593.z;
                        }
                        else
                        {
                            _18606 = _18598;
                        }
                        float _26044;
                        int _26046;
                        if (_18606)
                        {
                            _26046 = (_18591.x > 0.0) ? 0 : 1;
                            _26044 = _18595;
                        }
                        else
                        {
                            float _18618 = _18593.z;
                            bool _18619 = _18597 >= _18618;
                            int _26047;
                            if (_18619)
                            {
                                _26047 = (_18591.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26047 = (_18591.z > 0.0) ? 4 : 5;
                            }
                            _26046 = _26047;
                            _26044 = _18619 ? _18597 : _18618;
                        }
                        if (_26044 <= 0.0)
                        {
                            _26080 = 1.0;
                            break;
                        }
                        float2 _18656 = float2(dot(_18591, _1272[_26046]), dot(_18591, _1281[_26046])) / float2(_26044 * _351._m24.z);
                        float _18663 = _351._m28[_18552].z + (_351._m28[_18552].w / _26044);
                        if (_18663 > 1.0)
                        {
                            _26080 = 1.0;
                            break;
                        }
                        float2 _18681 = _351._m28[_18552].xy + (float2(float(spvSMod(_26046, 3)), float(_26046 / 3)) * _351._m24.xy);
                        float2 _19076 = _18681 + (float2(0.5 + (0.5 * _18656.x), 0.5 - (0.5 * _18656.y)) * _351._m24.xy);
                        float2 _19089 = _351._m22.xy * 0.5;
                        float4 _19102 = float4(_18681 + _19089, (_18681 + _351._m24.xy) - _19089);
                        float _26062;
                        do
                        {
                            int _19119 = int(_351._m25.z);
                            if (_19119 > 0)
                            {
                                float2 _19153 = _351._m22.xy * _351._m25.w;
                                float _19155 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19163 = 1.0 / float(_19119);
                                float _26060;
                                float _26061;
                                float2 _26063;
                                _26063 = float2(cos(_19155), sin(_19155));
                                _26061 = 0.0;
                                _26060 = 0.0;
                                for (int _26059 = 0; _26059 < _19119; )
                                {
                                    float _19174 = (float(_26059) + 0.5) * _19163;
                                    float2 _19178 = _26063 * sqrt(_19174);
                                    float _19181 = 1.0 - (0.5 * _19174);
                                    _26063 = float2((_26063.x * (-0.7373688220977783203125)) - (_26063.y * 0.675490319728851318359375), (_26063.x * 0.675490319728851318359375) + (_26063.y * (-0.7373688220977783203125)));
                                    _26061 += _19181;
                                    _26060 += (_19181 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19076 + (_19178 * _19153), _19102.xy, _19102.zw), _18663).xy, _18663));
                                    _26059++;
                                    continue;
                                }
                                _26062 = _26060 / _26061;
                                break;
                            }
                            float _26058;
                            do
                            {
                                int _19267 = int(_351._m22.z);
                                if (_19267 <= 0)
                                {
                                    _26058 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19076, _19102.xy, _19102.zw), _18663).xy, _18663);
                                    break;
                                }
                                float2 _19290 = (_19076 / _351._m22.xy) + float2(0.5);
                                float2 _19291 = floor(_19290);
                                float2 _19296 = _19290 - _19291;
                                float2 _19299 = _19291 - float2(0.5);
                                bool _19303 = _19267 == 1;
                                if (_19303)
                                {
                                    float2 _19306 = _19296 * 2.0;
                                    _19251[0] = float2(3.0) - _19306;
                                    _19251[1] = float2(1.0) + _19306;
                                    _19252[0] = ((float2(2.0) - _19296) / _19251[0]) - float2(1.0);
                                    _19252[1] = (_19296 / _19251[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19333 = _19296 * 3.0;
                                    _19251[0] = float2(4.0) - _19333;
                                    _19251[1] = float2(7.0);
                                    _19251[2] = float2(1.0) + _19333;
                                    _19252[0] = ((float2(3.0) - (_19296 * 2.0)) / _19251[0]) - float2(2.0);
                                    _19252[1] = (float2(3.0) + _19296) / _19251[1];
                                    _19252[2] = (_19296 / _19251[2]) + float2(2.0);
                                }
                                int _26950 = _19303 ? 2 : 3;
                                int _26048;
                                float _26051;
                                _26051 = 0.0;
                                _26048 = 0;
                                float _26057;
                                for (; _26048 < _26950; _26051 = _26057, _26048++)
                                {
                                    _26057 = _26051;
                                    for (int _26054 = 0; _26054 < _26950; )
                                    {
                                        _26057 += ((_19251[_26054].x * _19251[_26048].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19299 + float2(_19252[_26054].x, _19252[_26048].y)), _19102.xy, _19102.zw), _18663).xy, _18663));
                                        _26054++;
                                        continue;
                                    }
                                }
                                _26058 = _26051 * (_19303 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26062 = _26058;
                            break;
                        } while(false);
                        _26080 = _26062;
                        break;
                    } while(false);
                    _26197 = _18408 * _26080;
                }
                else
                {
                    _26197 = _18408;
                }
                float3 _5553 = fast::normalize(_18377 + _4804);
                float _5558 = fast::clamp(dot(_24736, _18377), 0.0, 1.0);
                float _5563 = fast::clamp(dot(_24736, _5553), 0.0, 1.0);
                float3 _19438 = _5166 + (_13152 * powr(1.0 - fast::clamp(dot(_4804, _5553), 0.0, 1.0), 5.0));
                float _19452 = ((_5563 * _5563) * _13167) + 1.0;
                _5601 = _26199 + (((((float3(1.0) - _19438) * _5160) + ((_19438 * ((_13162 / ((3.1415927410125732421875 * _19452) * _19452)) * (0.5 / fast::max((_5558 * _13193) + (_25577 * sqrt(((_5558 * _5558) * _13189) + _13162)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5558) * _26197);
            }
            _26278 = _26199;
        }
        else
        {
            _26278 = _26200;
        }
        _26274 = _26278;
    }
    float4 _5618 = _5613.sample(_3045, _4456);
    float _5639 = -length(_4803);
    float _26364;
    if (_351._m9.w != 0.0)
    {
        float _5663 = _351._m9.w * (in.m_4076 - _351._m6.xyz).y;
        float _26361;
        if (abs(_5663) < 9.9999997473787516355514526367188e-05)
        {
            _26361 = 1.0 - (0.5 * _5663);
        }
        else
        {
            _26361 = (1.0 - exp(fast::min(-_5663, 60.0))) / _5663;
        }
        _26364 = 1.0 - exp((_5639 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26361);
    }
    else
    {
        _26364 = 1.0 - exp(_5639 * _351._m7.w);
    }
    float3 _26415;
    if (_351._m34.z > 0.5)
    {
        float3 _26375;
        if (_351._m29.x > 0.5)
        {
            float _19551 = (_351._m29.z * _24736.x) - (_351._m29.w * _24736.z);
            float _19564 = (_351._m29.w * _24736.x) + (_351._m29.z * _24736.z);
            float _19582 = 1.09254801273345947265625 * _19551;
            spvUnsafeArray<float, 9> _22567 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24736.y, 0.48860299587249755859375 * _19564, 0.48860299587249755859375 * _19551, _19582 * _24736.y, (1.09254801273345947265625 * _24736.y) * _19564, 0.3153919875621795654296875 * (((3.0 * _19564) * _19564) - 1.0), _19582 * _19564, 0.546274006366729736328125 * ((_19551 * _19551) - (_24736.y * _24736.y)) });
            spvUnsafeArray<float, 9> _19496 = _22567;
            float3 _26374;
            _26374 = float3(0.0);
            for (int _26373 = 0; _26373 < 9; )
            {
                _26374 += (_3043.read(uint2((int2(496, 256) + int2(_26373, 0))), 0).xyz * _19496[_26373]);
                _26373++;
                continue;
            }
            _26375 = fast::max(_26374, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26375 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24736.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26380;
        if (_351._m34.y > 0.5)
        {
            int _19759 = int(_351._m34.y);
            int _19762 = int(_351._m34.x);
            float3 _26379;
            _26379 = _26375;
            float3 _26800;
            for (int _26378 = 0; _26378 < _19759; _26379 = _26800, _26378++)
            {
                int _19774 = 8 * (_19762 + _26378);
                float4 _19983 = as_type<float4>(_1794._m0[_19774 + 3]);
                float4 _20027 = as_type<float4>(_1794._m0[_19774]);
                float4 _20033 = as_type<float4>(_1794._m0[_19774 + 1]);
                float4 _20039 = as_type<float4>(_1794._m0[_19774 + 2]);
                float3 _20001 = _20027.xyz;
                float _20005 = _20027.w;
                float3 _20008 = _20033.xyz;
                float _20012 = _20033.w;
                float3 _20015 = _20039.xyz;
                float _20019 = _20039.w;
                float3 _20021 = float3(dot(_20001, in.m_4076) + _20005, dot(_20008, in.m_4076) + _20012, dot(_20015, in.m_4076) + _20019);
                float3 _19783 = _19983.xyz;
                float _19785 = _19983.w;
                float _26589;
                do
                {
                    float3 _20051 = _19783 - abs(_20021);
                    float _20059 = fast::min(_20051.x, fast::min(_20051.y, _20051.z));
                    if (_20059 <= 0.0)
                    {
                        _26589 = 0.0;
                        break;
                    }
                    if (_19785 <= 0.0)
                    {
                        _26589 = 1.0;
                        break;
                    }
                    float _20071 = fast::min(_20059 / _19785, 1.0);
                    _26589 = (_20071 * _20071) * (3.0 - (2.0 * _20071));
                    break;
                } while(false);
                if (_26589 <= 0.0)
                {
                    _26800 = _26379;
                    continue;
                }
                float3 _19794 = as_type<float4>(_1794._m0[_19774 + 4]).xyz;
                float4 _20092 = as_type<float4>(_1794._m0[_19774 + 5]);
                int _20098 = int(((device uint*)&_1794._m0[_19774 + 6])[0u]);
                float _20108 = dot(_20001, _24736);
                float _20114 = dot(_20008, _24736);
                float _20120 = dot(_20015, _24736);
                float3 _20121 = float3(_20108, _20114, _20120);
                float3 _19814 = (in.m_4076 + (_24736 * _20092.x)) + (_4804 * _20092.y);
                float3 _19833 = fast::clamp((((float3(dot(_20001, _19814) + _20005, dot(_20008, _19814) + _20012, dot(_20015, _19814) + _20019) + _19783) / fast::max(_19783 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19794) - float3(0.5), float3(0.0), _19794 - float3(1.0));
                int3 _19835 = int3(_19794);
                int3 _19842 = min(int3(_19833), max((_19835 - int3(2)), int3(0)));
                float3 _19846 = _19833 - float3(_19842);
                float _20201 = 0.48860299587249755859375 * _20114;
                float _20204 = 0.48860299587249755859375 * _20120;
                float _20207 = 0.48860299587249755859375 * _20108;
                float _20212 = 1.09254801273345947265625 * _20108;
                float _20215 = _20212 * _20114;
                float _20221 = (1.09254801273345947265625 * _20114) * _20120;
                float _20229 = 0.3153919875621795654296875 * (((3.0 * _20120) * _20120) - 1.0);
                float _20235 = _20212 * _20120;
                float _20249 = 0.546274006366729736328125 * ((_20108 * _20108) - (_20114 * _20114));
                int3 _20268 = _19835 - int3(1);
                int3 _20269 = min(_19842, _20268);
                int _20274 = _19835.x;
                int _20278 = _19835.y;
                int _20286 = _20098 + ((_20269.x + (_20274 * (_20269.y + (_20278 * _20269.z)))) * 4);
                float3 _20289 = float3(1.0) - _19846;
                float3 _20307 = (((((float3(_20269) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _20317 = dot(_20307 * rsqrt(fast::max(dot(_20307, _20307), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                float _20320 = _20289.x;
                float _20322 = _20289.y;
                float _20323 = _20320 * _20322;
                float _20325 = _20289.z;
                int _20349 = _20286 + 3;
                float _20335 = ((_20323 * _20325) * ((0.25 * (_20317 * _20317)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20349])[1u])).y > 0.5);
                int _20379 = _20286 + 1;
                int _20383 = _20286 + 2;
                float2 _20395 = float2(as_type<half2>(_1794._m0[_20286].y));
                float2 _20404 = float2(as_type<half2>(_1794._m0[_20379].x));
                float2 _20413 = float2(as_type<half2>(_1794._m0[_20379].w));
                float2 _20422 = float2(as_type<half2>(_1794._m0[_20383].z));
                float3 _20510 = (((((((float3(float2(as_type<half2>(_1794._m0[_20286].x)), _20395.x) * 0.2820949852466583251953125) + (float3(_20395.y, float2(as_type<half2>(_1794._m0[_20286].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_20286].w)), _20404.x) * _20204)) + (float3(_20404.y, float2(as_type<half2>(_1794._m0[_20379].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_20379].z)), _20413.x) * _20215)) + (float3(_20413.y, float2(as_type<half2>(_1794._m0[_20383].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_20383].y)), _20422.x) * _20229)) + (float3(_20422.y, float2(as_type<half2>(_1794._m0[_20383].w))) * _20235);
                int3 _20538 = min((_19842 + int3(1, 0, 0)), _20268);
                int _20555 = _20098 + ((_20538.x + (_20274 * (_20538.y + (_20278 * _20538.z)))) * 4);
                float3 _20576 = (((((float3(_20538) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _20586 = dot(_20576 * rsqrt(fast::max(dot(_20576, _20576), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                float _20592 = _19846.x * _20322;
                int _20618 = _20555 + 3;
                float _20604 = ((_20592 * _20325) * ((0.25 * (_20586 * _20586)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20618])[1u])).y > 0.5);
                int _20648 = _20555 + 1;
                int _20652 = _20555 + 2;
                float2 _20664 = float2(as_type<half2>(_1794._m0[_20555].y));
                float2 _20673 = float2(as_type<half2>(_1794._m0[_20648].x));
                float2 _20682 = float2(as_type<half2>(_1794._m0[_20648].w));
                float2 _20691 = float2(as_type<half2>(_1794._m0[_20652].z));
                float3 _20779 = (((((((float3(float2(as_type<half2>(_1794._m0[_20555].x)), _20664.x) * 0.2820949852466583251953125) + (float3(_20664.y, float2(as_type<half2>(_1794._m0[_20555].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_20555].w)), _20673.x) * _20204)) + (float3(_20673.y, float2(as_type<half2>(_1794._m0[_20648].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_20648].z)), _20682.x) * _20215)) + (float3(_20682.y, float2(as_type<half2>(_1794._m0[_20652].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_20652].y)), _20691.x) * _20229)) + (float3(_20691.y, float2(as_type<half2>(_1794._m0[_20652].w))) * _20235);
                int3 _20807 = min((_19842 + int3(0, 1, 0)), _20268);
                int _20824 = _20098 + ((_20807.x + (_20274 * (_20807.y + (_20278 * _20807.z)))) * 4);
                float3 _20845 = (((((float3(_20807) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _20855 = dot(_20845 * rsqrt(fast::max(dot(_20845, _20845), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                float _20861 = _20320 * _19846.y;
                int _20887 = _20824 + 3;
                float _20873 = ((_20861 * _20325) * ((0.25 * (_20855 * _20855)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20887])[1u])).y > 0.5);
                int _20917 = _20824 + 1;
                int _20921 = _20824 + 2;
                float2 _20933 = float2(as_type<half2>(_1794._m0[_20824].y));
                float2 _20942 = float2(as_type<half2>(_1794._m0[_20917].x));
                float2 _20951 = float2(as_type<half2>(_1794._m0[_20917].w));
                float2 _20960 = float2(as_type<half2>(_1794._m0[_20921].z));
                float3 _21048 = (((((((float3(float2(as_type<half2>(_1794._m0[_20824].x)), _20933.x) * 0.2820949852466583251953125) + (float3(_20933.y, float2(as_type<half2>(_1794._m0[_20824].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_20824].w)), _20942.x) * _20204)) + (float3(_20942.y, float2(as_type<half2>(_1794._m0[_20917].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_20917].z)), _20951.x) * _20215)) + (float3(_20951.y, float2(as_type<half2>(_1794._m0[_20921].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_20921].y)), _20960.x) * _20229)) + (float3(_20960.y, float2(as_type<half2>(_1794._m0[_20921].w))) * _20235);
                int3 _21076 = min((_19842 + int3(1, 1, 0)), _20268);
                int _21093 = _20098 + ((_21076.x + (_20274 * (_21076.y + (_20278 * _21076.z)))) * 4);
                float3 _21114 = (((((float3(_21076) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _21124 = dot(_21114 * rsqrt(fast::max(dot(_21114, _21114), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                float _21130 = _19846.x * _19846.y;
                int _21156 = _21093 + 3;
                float _21142 = ((_21130 * _20325) * ((0.25 * (_21124 * _21124)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21156])[1u])).y > 0.5);
                int _21186 = _21093 + 1;
                int _21190 = _21093 + 2;
                float2 _21202 = float2(as_type<half2>(_1794._m0[_21093].y));
                float2 _21211 = float2(as_type<half2>(_1794._m0[_21186].x));
                float2 _21220 = float2(as_type<half2>(_1794._m0[_21186].w));
                float2 _21229 = float2(as_type<half2>(_1794._m0[_21190].z));
                float3 _21317 = (((((((float3(float2(as_type<half2>(_1794._m0[_21093].x)), _21202.x) * 0.2820949852466583251953125) + (float3(_21202.y, float2(as_type<half2>(_1794._m0[_21093].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_21093].w)), _21211.x) * _20204)) + (float3(_21211.y, float2(as_type<half2>(_1794._m0[_21186].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_21186].z)), _21220.x) * _20215)) + (float3(_21220.y, float2(as_type<half2>(_1794._m0[_21190].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_21190].y)), _21229.x) * _20229)) + (float3(_21229.y, float2(as_type<half2>(_1794._m0[_21190].w))) * _20235);
                int3 _21345 = min((_19842 + int3(0, 0, 1)), _20268);
                int _21362 = _20098 + ((_21345.x + (_20274 * (_21345.y + (_20278 * _21345.z)))) * 4);
                float3 _21383 = (((((float3(_21345) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _21393 = dot(_21383 * rsqrt(fast::max(dot(_21383, _21383), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                int _21425 = _21362 + 3;
                float _21411 = ((_20323 * _19846.z) * ((0.25 * (_21393 * _21393)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21425])[1u])).y > 0.5);
                int _21455 = _21362 + 1;
                int _21459 = _21362 + 2;
                float2 _21471 = float2(as_type<half2>(_1794._m0[_21362].y));
                float2 _21480 = float2(as_type<half2>(_1794._m0[_21455].x));
                float2 _21489 = float2(as_type<half2>(_1794._m0[_21455].w));
                float2 _21498 = float2(as_type<half2>(_1794._m0[_21459].z));
                float3 _21586 = (((((((float3(float2(as_type<half2>(_1794._m0[_21362].x)), _21471.x) * 0.2820949852466583251953125) + (float3(_21471.y, float2(as_type<half2>(_1794._m0[_21362].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_21362].w)), _21480.x) * _20204)) + (float3(_21480.y, float2(as_type<half2>(_1794._m0[_21455].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_21455].z)), _21489.x) * _20215)) + (float3(_21489.y, float2(as_type<half2>(_1794._m0[_21459].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_21459].y)), _21498.x) * _20229)) + (float3(_21498.y, float2(as_type<half2>(_1794._m0[_21459].w))) * _20235);
                float4 _19913 = (((float4((_20510 + (float3(float2(as_type<half2>(_1794._m0[_20349].x)), float2(as_type<half2>(_1794._m0[_20349].y)).x) * _20249)) * _20335, _20335) + float4((_20779 + (float3(float2(as_type<half2>(_1794._m0[_20618].x)), float2(as_type<half2>(_1794._m0[_20618].y)).x) * _20249)) * _20604, _20604)) + float4((_21048 + (float3(float2(as_type<half2>(_1794._m0[_20887].x)), float2(as_type<half2>(_1794._m0[_20887].y)).x) * _20249)) * _20873, _20873)) + float4((_21317 + (float3(float2(as_type<half2>(_1794._m0[_21156].x)), float2(as_type<half2>(_1794._m0[_21156].y)).x) * _20249)) * _21142, _21142)) + float4((_21586 + (float3(float2(as_type<half2>(_1794._m0[_21425].x)), float2(as_type<half2>(_1794._m0[_21425].y)).x) * _20249)) * _21411, _21411);
                int3 _21614 = min((_19842 + int3(1, 0, 1)), _20268);
                int _21631 = _20098 + ((_21614.x + (_20274 * (_21614.y + (_20278 * _21614.z)))) * 4);
                float3 _21652 = (((((float3(_21614) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _21662 = dot(_21652 * rsqrt(fast::max(dot(_21652, _21652), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                int _21694 = _21631 + 3;
                float _21680 = ((_20592 * _19846.z) * ((0.25 * (_21662 * _21662)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21694])[1u])).y > 0.5);
                int _21724 = _21631 + 1;
                int _21728 = _21631 + 2;
                float2 _21740 = float2(as_type<half2>(_1794._m0[_21631].y));
                float2 _21749 = float2(as_type<half2>(_1794._m0[_21724].x));
                float2 _21758 = float2(as_type<half2>(_1794._m0[_21724].w));
                float2 _21767 = float2(as_type<half2>(_1794._m0[_21728].z));
                float3 _21855 = (((((((float3(float2(as_type<half2>(_1794._m0[_21631].x)), _21740.x) * 0.2820949852466583251953125) + (float3(_21740.y, float2(as_type<half2>(_1794._m0[_21631].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_21631].w)), _21749.x) * _20204)) + (float3(_21749.y, float2(as_type<half2>(_1794._m0[_21724].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_21724].z)), _21758.x) * _20215)) + (float3(_21758.y, float2(as_type<half2>(_1794._m0[_21728].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_21728].y)), _21767.x) * _20229)) + (float3(_21767.y, float2(as_type<half2>(_1794._m0[_21728].w))) * _20235);
                int3 _21883 = min((_19842 + int3(0, 1, 1)), _20268);
                int _21900 = _20098 + ((_21883.x + (_20274 * (_21883.y + (_20278 * _21883.z)))) * 4);
                float3 _21921 = (((((float3(_21883) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _21931 = dot(_21921 * rsqrt(fast::max(dot(_21921, _21921), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                int _21963 = _21900 + 3;
                float _21949 = ((_20861 * _19846.z) * ((0.25 * (_21931 * _21931)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21963])[1u])).y > 0.5);
                int _21993 = _21900 + 1;
                int _21997 = _21900 + 2;
                float2 _22009 = float2(as_type<half2>(_1794._m0[_21900].y));
                float2 _22018 = float2(as_type<half2>(_1794._m0[_21993].x));
                float2 _22027 = float2(as_type<half2>(_1794._m0[_21993].w));
                float2 _22036 = float2(as_type<half2>(_1794._m0[_21997].z));
                float3 _22124 = (((((((float3(float2(as_type<half2>(_1794._m0[_21900].x)), _22009.x) * 0.2820949852466583251953125) + (float3(_22009.y, float2(as_type<half2>(_1794._m0[_21900].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_21900].w)), _22018.x) * _20204)) + (float3(_22018.y, float2(as_type<half2>(_1794._m0[_21993].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_21993].z)), _22027.x) * _20215)) + (float3(_22027.y, float2(as_type<half2>(_1794._m0[_21997].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_21997].y)), _22036.x) * _20229)) + (float3(_22036.y, float2(as_type<half2>(_1794._m0[_21997].w))) * _20235);
                int3 _22152 = min((_19842 + int3(1)), _20268);
                int _22169 = _20098 + ((_22152.x + (_20274 * (_22152.y + (_20278 * _22152.z)))) * 4);
                float3 _22190 = (((((float3(_22152) + float3(0.5)) / _19794) * _19783) * 2.0) - _19783) - _20021;
                float _22200 = dot(_22190 * rsqrt(fast::max(dot(_22190, _22190), 1.0000000133514319600180897396058e-10)), _20121) + 1.0;
                int _22232 = _22169 + 3;
                float _22218 = ((_21130 * _19846.z) * ((0.25 * (_22200 * _22200)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_22232])[1u])).y > 0.5);
                int _22262 = _22169 + 1;
                int _22266 = _22169 + 2;
                float2 _22278 = float2(as_type<half2>(_1794._m0[_22169].y));
                float2 _22287 = float2(as_type<half2>(_1794._m0[_22262].x));
                float2 _22296 = float2(as_type<half2>(_1794._m0[_22262].w));
                float2 _22305 = float2(as_type<half2>(_1794._m0[_22266].z));
                float3 _22393 = (((((((float3(float2(as_type<half2>(_1794._m0[_22169].x)), _22278.x) * 0.2820949852466583251953125) + (float3(_22278.y, float2(as_type<half2>(_1794._m0[_22169].z))) * _20201)) + (float3(float2(as_type<half2>(_1794._m0[_22169].w)), _22287.x) * _20204)) + (float3(_22287.y, float2(as_type<half2>(_1794._m0[_22262].y))) * _20207)) + (float3(float2(as_type<half2>(_1794._m0[_22262].z)), _22296.x) * _20215)) + (float3(_22296.y, float2(as_type<half2>(_1794._m0[_22266].x))) * _20221)) + (float3(float2(as_type<half2>(_1794._m0[_22266].y)), _22305.x) * _20229)) + (float3(_22305.y, float2(as_type<half2>(_1794._m0[_22266].w))) * _20235);
                float4 _19952 = ((_19913 + float4((_21855 + (float3(float2(as_type<half2>(_1794._m0[_21694].x)), float2(as_type<half2>(_1794._m0[_21694].y)).x) * _20249)) * _21680, _21680)) + float4((_22124 + (float3(float2(as_type<half2>(_1794._m0[_21963].x)), float2(as_type<half2>(_1794._m0[_21963].y)).x) * _20249)) * _21949, _21949)) + float4((_22393 + (float3(float2(as_type<half2>(_1794._m0[_22232].x)), float2(as_type<half2>(_1794._m0[_22232].y)).x) * _20249)) * _22218, _22218);
                float _19956 = _19952.w;
                float3 _26801;
                if (_19956 > 9.9999997473787516355514526367188e-06)
                {
                    _26801 = mix(_26379, (fast::max(_19952.xyz, float3(0.0)) / float3(_19956)) * _20092.z, float3(_26589));
                }
                else
                {
                    _26801 = _26379;
                }
                _26800 = _26801;
            }
            _26380 = _26379;
        }
        else
        {
            _26380 = _26375;
        }
        _26415 = _26380 * _25691;
    }
    else
    {
        _26415 = mix(mix(_26274, _25536, float3(_3388._m1.y)) + (((_3388._m5.xyz * _5618.xyz) * (float3(1.0) + in.m_4817.yzw)) * in.m_5121.z), _351._m7.xyz, float3(_26364));
    }
    float3 _26416;
    if (_351._m33.w > 0.5)
    {
        _26416 = _26415 / (float3(1.0) + _26415);
    }
    else
    {
        _26416 = _26415;
    }
    out.m_5763 = float4(_26416, in.m_4475.w * in.m_4508.w);
    float2 _26588;
    do
    {
        if (in.m_5773.w <= 0.0)
        {
            _26588 = float2(0.0);
            break;
        }
        _26588 = ((in.m_5773.xy / float2(in.m_5773.w)) - (in.m_5772.xy / float2(in.m_5772.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5771 = _26588;
    return out;
}

