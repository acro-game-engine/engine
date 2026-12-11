// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: a88bb8ed20de3120
// glsl-fnv1a64: cb0126831d9ecb2b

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

constant float3 _24429 = {};
constant float2 _24467 = {};
constant float4 _24482 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1865 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3100 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5731 [[color(0)]];
    float2 m_5739 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4076 [[user(locn0)]];
    float3 m_3457 [[user(locn1)]];
    float2 m_4442 [[user(locn2)]];
    float4 m_4475 [[user(locn3)]];
    float3 m_3490 [[user(locn4)]];
    float4 m_4795 [[user(locn5)]];
    float4 m_5740 [[user(locn6)]];
    float4 m_5741 [[user(locn7)]];
    float4 m_3462 [[user(locn8)]];
    float3 m_3596 [[user(locn11)]];
    float3 m_3598 [[user(locn12)]];
    float3 m_3600 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3386& _3388 [[buffer(2)]], constant _4067& _4069 [[buffer(3)]], constant _4101& _4103 [[buffer(4)]], constant _4109& _4111 [[buffer(5)]], constant _4202& _4204 [[buffer(6)]], constant _4223& _4225 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1792& _1794 [[buffer(21)]], const device _1474& _1476 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4466 [[texture(1)]], texture2d<float> _4874 [[texture(2)]], texture2d<float> _3852 [[texture(3)]], texture2d<float> _4389 [[texture(4)]], texture2d<float> _5584 [[texture(5)]], texture2d<float> _3043 [[texture(6)]], texture2d<float> _3144 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3045 [[sampler(1)]], sampler _3146 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4456 = float2(dot(_3388._m2.xy, in.m_4442) + _3388._m2.z, dot(_3388._m3.xy, in.m_4442) + _3388._m3.z);
    bool _4460 = _3388._m7.x > 0.0;
    float4 _24398;
    float3 _24416;
    float3 _24436;
    float2 _24455;
    float4 _24474;
    float2 _24499;
    float4 _24519;
    float2 _24546;
    float4 _24568;
    if (_4460)
    {
        float3 _5856 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * fast::normalize(in.m_3457));
        float3 _5862 = fast::max(abs(_5856) - float3(0.5), float3(0.0));
        float3 _5865 = _5862 * _5862;
        float3 _5877 = _5865 / float3(fast::max((_5865.x + _5865.y) + _5865.z, 9.9999999392252902907785028219223e-09));
        float3 _5880 = in.m_3490 * _3388._m7.x;
        float3 _5882 = dfdx(in.m_3490);
        float3 _5884 = _5882 * _3388._m7.x;
        float3 _5886 = dfdy(in.m_3490);
        float3 _5888 = _5886 * _3388._m7.x;
        bool _5947 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float2 _24386;
        if (_5947)
        {
            _24386 = _5880.yz;
        }
        else
        {
            _24386 = float2(_5880.z, -_5880.y);
        }
        float2 _5896 = _24386 + _3388._m7.zw;
        bool _5964 = _3388._m7.y > 1.5;
        float2 _24387;
        if (_5964)
        {
            _24387 = _5880.zx;
        }
        else
        {
            _24387 = _5880.xz;
        }
        float2 _5901 = _24387 + _3388._m7.zw;
        float2 _24388;
        if (_5947)
        {
            _24388 = _5880.yx;
        }
        else
        {
            _24388 = float2(_5880.x, -_5880.y);
        }
        float2 _5906 = _24388 + _3388._m7.zw;
        float2 _24389;
        if (_5947)
        {
            _24389 = _5884.yz;
        }
        else
        {
            _24389 = float2(_5884.z, -_5884.y);
        }
        float2 _24390;
        if (_5947)
        {
            _24390 = _5888.yz;
        }
        else
        {
            _24390 = float2(_5888.z, -_5888.y);
        }
        float4 _5917 = float4(_24389, _24390);
        float2 _24391;
        if (_5964)
        {
            _24391 = _5884.zx;
        }
        else
        {
            _24391 = _5884.xz;
        }
        float2 _24392;
        if (_5964)
        {
            _24392 = _5888.zx;
        }
        else
        {
            _24392 = _5888.xz;
        }
        float4 _5928 = float4(_24391, _24392);
        float2 _24393;
        if (_5947)
        {
            _24393 = _5884.yx;
        }
        else
        {
            _24393 = float2(_5884.x, -_5884.y);
        }
        float2 _24394;
        if (_5947)
        {
            _24394 = _5888.yx;
        }
        else
        {
            _24394 = float2(_5888.x, -_5888.y);
        }
        float4 _5939 = float4(_24393, _24394);
        float _6103 = _5877.x;
        float4 _24395;
        if (_6103 > 0.0)
        {
            _24395 = _4466.sample(_3045, _5896, gradient2d(_5917.xy, _5917.zw)) * _6103;
        }
        else
        {
            _24395 = float4(0.0);
        }
        float _6122 = _5877.y;
        float4 _24396;
        if (_6122 > 0.0)
        {
            _24396 = _24395 + (_4466.sample(_3045, _5901, gradient2d(_5928.xy, _5928.zw)) * _6122);
        }
        else
        {
            _24396 = _24395;
        }
        float _6141 = _5877.z;
        float4 _24397;
        if (_6141 > 0.0)
        {
            _24397 = _24396 + (_4466.sample(_3045, _5906, gradient2d(_5939.xy, _5939.zw)) * _6141);
        }
        else
        {
            _24397 = _24396;
        }
        _24568 = _5939;
        _24546 = _5906;
        _24519 = _5928;
        _24499 = _5901;
        _24474 = _5917;
        _24455 = _5896;
        _24436 = _5877;
        _24416 = _5856;
        _24398 = _24397;
    }
    else
    {
        _24568 = _24482;
        _24546 = _24467;
        _24519 = _24482;
        _24499 = _24467;
        _24474 = _24482;
        _24455 = _24467;
        _24436 = _24429;
        _24416 = _24429;
        _24398 = _4466.sample(_3045, _4456);
    }
    float3 _4484 = (in.m_4475.xyz * _3388._m0.xyz) * _24398.xyz;
    float3 _24401;
    if (_3388._m1.x > 0.5)
    {
        float2 _4505 = floor(in.m_4076.xz * float2(0.5));
        _24401 = _4484 * ((mod(abs(_4505.x + _4505.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24401 = _4484;
    }
    float3 _24773;
    float _25362;
    float2 _25436;
    if (_3388._m3.w > 0.5)
    {
        float3 _6218;
        float2 _6225;
        float _24399;
        do
        {
            float3 _6189 = float4(_3388._m2.w, _3388._m3.w, 0.0, 0.0).xyy;
            float3 _6192 = floor(_6189 * float3(1.52587890625e-05));
            float3 _6197 = _6189 - (_6192 * 65536.0);
            float3 _6200 = floor(_6197 * float3(0.00390625));
            float3 _6208 = _6197 - (_6200 * 256.0);
            _6218 = (float3(_6208.x, _6200.x, _6192.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6225 = float2(_6208.y, _6200.y) * float2(0.0039215688593685626983642578125);
            float _6228 = _6192.y - 128.0;
            float _6234 = floor(_6228 * 0.03125) * 0.3333333432674407958984375;
            float3 _6240 = fast::normalize(in.m_3457);
            float _6244 = dot(_6240, in.m_3462.xyz);
            float _6256 = (_6244 / fast::max(length(in.m_3462.xyz - (_6240 * _6244)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6256) < (-2.0))
            {
                _24399 = 0.0;
                break;
            }
            float3 _6264 = in.m_3490 * (4.0 * exp2(mod(_6228, 32.0) * 0.3333333432674407958984375));
            float3 _6308 = floor(_6264);
            float3 _6311 = _6264 - _6308;
            float3 _6319 = (_6311 * _6311) * (float3(3.0) - (_6311 * 2.0));
            uint3 _6386 = uint3(int3(_6308));
            uint _6399 = (((_6386.x * 1597334677u) ^ (_6386.y * 3812015801u)) ^ (_6386.z * 2798796415u)) * 1597334677u;
            uint3 _6414 = uint3(int3(_6308 + float3(1.0, 0.0, 0.0)));
            uint _6427 = (((_6414.x * 1597334677u) ^ (_6414.y * 3812015801u)) ^ (_6414.z * 2798796415u)) * 1597334677u;
            float _6328 = _6319.x;
            uint3 _6442 = uint3(int3(_6308 + float3(0.0, 1.0, 0.0)));
            uint _6455 = (((_6442.x * 1597334677u) ^ (_6442.y * 3812015801u)) ^ (_6442.z * 2798796415u)) * 1597334677u;
            uint3 _6470 = uint3(int3(_6308 + float3(1.0, 1.0, 0.0)));
            uint _6483 = (((_6470.x * 1597334677u) ^ (_6470.y * 3812015801u)) ^ (_6470.z * 2798796415u)) * 1597334677u;
            float _6344 = _6319.y;
            uint3 _6498 = uint3(int3(_6308 + float3(0.0, 0.0, 1.0)));
            uint _6511 = (((_6498.x * 1597334677u) ^ (_6498.y * 3812015801u)) ^ (_6498.z * 2798796415u)) * 1597334677u;
            uint3 _6526 = uint3(int3(_6308 + float3(1.0, 0.0, 1.0)));
            uint _6539 = (((_6526.x * 1597334677u) ^ (_6526.y * 3812015801u)) ^ (_6526.z * 2798796415u)) * 1597334677u;
            uint3 _6554 = uint3(int3(_6308 + float3(0.0, 1.0, 1.0)));
            uint _6567 = (((_6554.x * 1597334677u) ^ (_6554.y * 3812015801u)) ^ (_6554.z * 2798796415u)) * 1597334677u;
            uint3 _6582 = uint3(int3(_6308 + float3(1.0)));
            uint _6595 = (((_6582.x * 1597334677u) ^ (_6582.y * 3812015801u)) ^ (_6582.z * 2798796415u)) * 1597334677u;
            float3 _6270 = (_6264 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6621 = floor(_6270);
            float3 _6624 = _6270 - _6621;
            float3 _6632 = (_6624 * _6624) * (float3(3.0) - (_6624 * 2.0));
            uint3 _6699 = uint3(int3(_6621));
            uint _6712 = (((_6699.x * 1597334677u) ^ (_6699.y * 3812015801u)) ^ (_6699.z * 2798796415u)) * 1597334677u;
            uint3 _6727 = uint3(int3(_6621 + float3(1.0, 0.0, 0.0)));
            uint _6740 = (((_6727.x * 1597334677u) ^ (_6727.y * 3812015801u)) ^ (_6727.z * 2798796415u)) * 1597334677u;
            float _6641 = _6632.x;
            uint3 _6755 = uint3(int3(_6621 + float3(0.0, 1.0, 0.0)));
            uint _6768 = (((_6755.x * 1597334677u) ^ (_6755.y * 3812015801u)) ^ (_6755.z * 2798796415u)) * 1597334677u;
            uint3 _6783 = uint3(int3(_6621 + float3(1.0, 1.0, 0.0)));
            uint _6796 = (((_6783.x * 1597334677u) ^ (_6783.y * 3812015801u)) ^ (_6783.z * 2798796415u)) * 1597334677u;
            float _6657 = _6632.y;
            uint3 _6811 = uint3(int3(_6621 + float3(0.0, 0.0, 1.0)));
            uint _6824 = (((_6811.x * 1597334677u) ^ (_6811.y * 3812015801u)) ^ (_6811.z * 2798796415u)) * 1597334677u;
            uint3 _6839 = uint3(int3(_6621 + float3(1.0, 0.0, 1.0)));
            uint _6852 = (((_6839.x * 1597334677u) ^ (_6839.y * 3812015801u)) ^ (_6839.z * 2798796415u)) * 1597334677u;
            uint3 _6867 = uint3(int3(_6621 + float3(0.0, 1.0, 1.0)));
            uint _6880 = (((_6867.x * 1597334677u) ^ (_6867.y * 3812015801u)) ^ (_6867.z * 2798796415u)) * 1597334677u;
            uint3 _6895 = uint3(int3(_6621 + float3(1.0)));
            uint _6908 = (((_6895.x * 1597334677u) ^ (_6895.y * 3812015801u)) ^ (_6895.z * 2798796415u)) * 1597334677u;
            float _6275 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6234);
            float _6279 = ((mix(mix(mix(float((_6399 ^ (_6399 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6427 ^ (_6427 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6328), mix(float((_6455 ^ (_6455 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6483 ^ (_6483 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6328), _6344), mix(mix(float((_6511 ^ (_6511 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6539 ^ (_6539 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6328), mix(float((_6567 ^ (_6567 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6595 ^ (_6595 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6328), _6344), _6319.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6712 ^ (_6712 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6740 ^ (_6740 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6641), mix(float((_6768 ^ (_6768 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6796 ^ (_6796 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6641), _6657), mix(mix(float((_6824 ^ (_6824 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6852 ^ (_6852 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6641), mix(float((_6880 ^ (_6880 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6908 ^ (_6908 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6641), _6657), _6632.z) * 0.3499999940395355224609375)) - 0.5;
            _24399 = smoothstep(-_6275, _6275, (_6256 + (-24.450000762939453125)) + (_6279 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6234)));
            break;
        } while(false);
        _25436 = _6225;
        _25362 = _24399;
        _24773 = mix(_24401, (in.m_4475.xyz * _6218) * mix(float3(1.0), _24398.xyz * 2.0, float3(0.5)), float3(_24399));
    }
    else
    {
        _25436 = float2(0.0);
        _25362 = 0.0;
        _24773 = _24401;
    }
    float3 _4547 = fast::normalize(in.m_3457);
    bool _4551 = _3388._m6.w < (-0.5);
    float3 _24405;
    float3 _24413;
    float4 _25245;
    if (_4551)
    {
        float4 _4561 = _4389.sample(_3045, in.m_4442);
        float3 _4571 = in.m_3462.xyz - (_4547 * dot(_4547, in.m_3462.xyz));
        float3 _24404;
        if (dot(_4571, _4571) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4579 = fast::normalize(_4571);
            _24404 = fast::normalize(((_4579 * ((_4561.x * 2.0) - 1.0)) + ((cross(_4547, _4579) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * ((_4561.y * 2.0) - 1.0))) + (_4547 * ((_4561.z * 2.0) - 1.0)));
        }
        else
        {
            _24404 = _4547;
        }
        float3 _24431;
        if (_4460)
        {
            _24431 = fast::normalize(transpose(float3x3(in.m_3596, in.m_3598, in.m_3600)) * _24404);
        }
        else
        {
            _24431 = _24416;
        }
        _25245 = _4561;
        _24413 = _24431;
        _24405 = _24404;
    }
    else
    {
        _25245 = float4(0.5, 0.5, 1.0, 1.0);
        _24413 = _24416;
        _24405 = _4547;
    }
    bool _4635 = _3388._m6.y > 0.5;
    float3 _24591;
    if (_4635 && _4460)
    {
        bool _6955 = (_3388._m7.y > 0.5) && (_3388._m7.y < 1.5);
        float3 _6958 = sign(_24413 + float3(9.9999999747524270787835121154785e-07));
        float3 _24537;
        if (_24436.x > 0.0)
        {
            bool3 _6964 = bool3(_6955);
            float3 _6965 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6964);
            float3 _6968 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6964);
            float3 _6973 = float3(_6958.x, 0.0, 0.0);
            float4 _7086 = _3852.sample(_3045, _24455, gradient2d(_24474.xy, _24474.zw));
            float3 _24487;
            if (_3388._m6.z > 0.5)
            {
                float2 _24486;
                if (_3388._m6.z > 1.5)
                {
                    _24486 = _7086.xw;
                }
                else
                {
                    _24486 = _7086.xy;
                }
                float2 _7148 = (_24486 * 2.0) - float2(1.0);
                _24487 = float3(_7148, sqrt(fast::clamp(1.0 - dot(_7148, _7148), 0.0, 1.0)));
            }
            else
            {
                _24487 = (_7086.xyz * 2.0) - float3(1.0);
            }
            float2 _7170 = _24487.xy * _3388._m4.z;
            float3 _22930 = _24487;
            _22930.x = _7170.x;
            _22930.y = _7170.y;
            float3 _7098 = float3(dot(_24413, _6965), dot(_24413, _6968), dot(_24413, _6973)) + float3(0.0, 0.0, 1.0);
            float3 _7100 = _22930 * float3(-1.0, -1.0, 1.0);
            float3 _7111 = ((_7098 * dot(_7098, _7100)) / float3(_7098.z)) - _7100;
            _24537 = (((_6965 * _7111.x) + (_6968 * _7111.y)) + (_6973 * _7111.z)) * _24436.x;
        }
        else
        {
            _24537 = float3(0.0);
        }
        float3 _24586;
        if (_24436.y > 0.0)
        {
            bool3 _6989 = bool3(_3388._m7.y > 1.5);
            float3 _6990 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6989);
            float3 _6994 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6989);
            float3 _6999 = float3(0.0, _6958.y, 0.0);
            float4 _7191 = _3852.sample(_3045, _24499, gradient2d(_24519.xy, _24519.zw));
            float3 _24531;
            if (_3388._m6.z > 0.5)
            {
                float2 _24530;
                if (_3388._m6.z > 1.5)
                {
                    _24530 = _7191.xw;
                }
                else
                {
                    _24530 = _7191.xy;
                }
                float2 _7253 = (_24530 * 2.0) - float2(1.0);
                _24531 = float3(_7253, sqrt(fast::clamp(1.0 - dot(_7253, _7253), 0.0, 1.0)));
            }
            else
            {
                _24531 = (_7191.xyz * 2.0) - float3(1.0);
            }
            float2 _7275 = _24531.xy * _3388._m4.z;
            float3 _22941 = _24531;
            _22941.x = _7275.x;
            _22941.y = _7275.y;
            float3 _7203 = float3(dot(_24413, _6990), dot(_24413, _6994), dot(_24413, _6999)) + float3(0.0, 0.0, 1.0);
            float3 _7205 = _22941 * float3(-1.0, -1.0, 1.0);
            float3 _7216 = ((_7203 * dot(_7203, _7205)) / float3(_7203.z)) - _7205;
            _24586 = _24537 + ((((_6990 * _7216.x) + (_6994 * _7216.y)) + (_6999 * _7216.z)) * _24436.y);
        }
        else
        {
            _24586 = _24537;
        }
        float3 _24587;
        if (_24436.z > 0.0)
        {
            bool3 _7014 = bool3(_6955);
            float3 _7015 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7014);
            float3 _7018 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7014);
            float3 _7023 = float3(0.0, 0.0, _6958.z);
            float4 _7296 = _3852.sample(_3045, _24546, gradient2d(_24568.xy, _24568.zw));
            float3 _24580;
            if (_3388._m6.z > 0.5)
            {
                float2 _24579;
                if (_3388._m6.z > 1.5)
                {
                    _24579 = _7296.xw;
                }
                else
                {
                    _24579 = _7296.xy;
                }
                float2 _7358 = (_24579 * 2.0) - float2(1.0);
                _24580 = float3(_7358, sqrt(fast::clamp(1.0 - dot(_7358, _7358), 0.0, 1.0)));
            }
            else
            {
                _24580 = (_7296.xyz * 2.0) - float3(1.0);
            }
            float2 _7380 = _24580.xy * _3388._m4.z;
            float3 _22952 = _24580;
            _22952.x = _7380.x;
            _22952.y = _7380.y;
            float3 _7308 = float3(dot(_24413, _7015), dot(_24413, _7018), dot(_24413, _7023)) + float3(0.0, 0.0, 1.0);
            float3 _7310 = _22952 * float3(-1.0, -1.0, 1.0);
            float3 _7321 = ((_7308 * dot(_7308, _7310)) / float3(_7308.z)) - _7310;
            _24587 = _24586 + ((((_7015 * _7321.x) + (_7018 * _7321.y)) + (_7023 * _7321.z)) * _24436.z);
        }
        else
        {
            _24587 = _24586;
        }
        float3 _7044 = cross(in.m_3596, in.m_3598);
        _24591 = fast::normalize((float3x3(cross(in.m_3598, in.m_3600), cross(in.m_3600, in.m_3596), _7044) * _24587) * ((dot(_7044, in.m_3600) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24592;
        if (_4635)
        {
            float3 _4656 = in.m_3462.xyz - (_24405 * dot(_24405, in.m_3462.xyz));
            float3 _24593;
            if (dot(_4656, _4656) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4664 = fast::normalize(_4656);
                float4 _4679 = _3852.sample(_3045, _4456);
                float3 _24408;
                if (_3388._m6.z > 0.5)
                {
                    float2 _24407;
                    if (_3388._m6.z > 1.5)
                    {
                        _24407 = _4679.xw;
                    }
                    else
                    {
                        _24407 = _4679.xy;
                    }
                    float2 _4700 = (_24407 * 2.0) - float2(1.0);
                    _24408 = float3(_4700, sqrt(fast::clamp(1.0 - dot(_4700, _4700), 0.0, 1.0)));
                }
                else
                {
                    _24408 = (_4679.xyz * 2.0) - float3(1.0);
                }
                float2 _4722 = _24408.xy * _3388._m4.z;
                _24593 = fast::normalize(((_4664 * _4722.x) + ((cross(_24405, _4664) * ((in.m_3462.w < 0.0) ? (-1.0) : 1.0)) * _4722.y)) + (_24405 * _24408.z));
            }
            else
            {
                _24593 = _24405;
            }
            _24592 = _24593;
        }
        else
        {
            _24592 = _24405;
        }
        _24591 = _24592;
    }
    bool _4745 = _3388._m5.w > 0.5;
    float _24588;
    if (_4745)
    {
        _24588 = fast::clamp(_3388._m1.z, 0.0, 1.0);
    }
    else
    {
        _24588 = 0.0;
    }
    bool _4763;
    if (_4745)
    {
        _4763 = !gl_FrontFacing;
    }
    else
    {
        _4763 = _4745;
    }
    float3 _24703;
    if (_4763 && (_24588 <= 0.0))
    {
        _24703 = -_24591;
    }
    else
    {
        _24703 = _24591;
    }
    float3 _4775 = fast::normalize(_351._m4.xyz);
    float3 _4781 = _351._m6.xyz - in.m_4076;
    float3 _4782 = fast::normalize(_4781);
    float3 _4787 = fast::normalize(_4775 + _4782);
    float3 _4793 = _4547 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4798 = in.m_4795.x > 0.5;
    float3 _25503;
    float _25555;
    if ((_351._m5.w > 0.5) && _4798)
    {
        float _7422;
        float _24671;
        float3 _24672;
        do
        {
            int _7414 = int(_351._m21.x);
            _7422 = dot(_351._m20.xyz, in.m_4076) + _351._m20.w;
            int _24594;
            _24594 = 0;
            for (;;)
            {
                bool _7428 = _24594 < (_7414 - 1);
                bool _7436;
                if (_7428)
                {
                    _7436 = _7422 > _351._m16[_24594];
                }
                else
                {
                    _7436 = _7428;
                }
                if (_7436)
                {
                    _24594++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7422 > _351._m16[_24594])
            {
                _24672 = float3(1.0);
                _24671 = 1.0;
                break;
            }
            float _7557;
            bool _7558;
            float _7454 = dot(_4793, _4775);
            float _7460 = sqrt(fast::max(1.0 - (_7454 * _7454), 0.0));
            float _24596;
            do
            {
                _7557 = _351._m25.z;
                _7558 = _7557 <= 0.0;
                if (_7558)
                {
                    _24596 = _351._m22.z;
                    break;
                }
                _24596 = fast::max(_351._m25.w * (length(float3(_351._m14[_24594][0].x, _351._m14[_24594][1].x, _351._m14[_24594][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24614;
            do
            {
                float4 _7615 = _351._m14[_24594] * float4(in.m_4076 + (_4793 * (_351._m18[_24594] * (1.0 + (_24596 * _7460)))), 1.0);
                float _7618 = _7615.x;
                bool _7619 = _7618 < 0.0;
                bool _7626;
                if (!_7619)
                {
                    _7626 = _7618 > 1.0;
                }
                else
                {
                    _7626 = _7619;
                }
                bool _7633;
                if (!_7626)
                {
                    _7633 = _7615.y < 0.0;
                }
                else
                {
                    _7633 = _7626;
                }
                bool _7640;
                if (!_7633)
                {
                    _7640 = _7615.y > 1.0;
                }
                else
                {
                    _7640 = _7633;
                }
                if (_7640)
                {
                    _24614 = 1.0;
                    break;
                }
                float2 _7653 = float2(float(_24594 & 1), float(_24594 >> 1)) * _351._m23.xy;
                float _7660 = fast::min(_7615.z, 1.0) - _351._m19[_24594];
                float2 _7683 = _7653 + (_7615.xy * _351._m23.xy);
                float2 _7696 = _351._m22.xy * 0.5;
                float4 _7709 = float4(_7653 + _7696, (_7653 + _351._m23.xy) - _7696);
                float _24612;
                do
                {
                    int _7726 = int(_7557);
                    if (_7726 > 0)
                    {
                        float2 _7760 = _351._m22.xy * _24596;
                        float _7762 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7770 = 1.0 / float(_7726);
                        float _24610;
                        float _24611;
                        float2 _24613;
                        _24613 = float2(cos(_7762), sin(_7762));
                        _24611 = 0.0;
                        _24610 = 0.0;
                        for (int _24609 = 0; _24609 < _7726; )
                        {
                            float _7781 = (float(_24609) + 0.5) * _7770;
                            float _7788 = 1.0 - (0.5 * _7781);
                            float2 _7798 = fast::clamp(_7683 + ((_24613 * sqrt(_7781)) * _7760), _7709.xy, _7709.zw);
                            _24613 = float2((_24613.x * (-0.7373688220977783203125)) - (_24613.y * 0.675490319728851318359375), (_24613.x * 0.675490319728851318359375) + (_24613.y * (-0.7373688220977783203125)));
                            _24611 += _7788;
                            _24610 += (_7788 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7798, _7660).xy, _7660));
                            _24609++;
                            continue;
                        }
                        _24612 = _24610 / _24611;
                        break;
                    }
                    float _24608;
                    do
                    {
                        int _7874 = int(_351._m22.z);
                        if (_7874 <= 0)
                        {
                            _24608 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7683, _7709.xy, _7709.zw), _7660).xy, _7660);
                            break;
                        }
                        float2 _7897 = (_7683 / _351._m22.xy) + float2(0.5);
                        float2 _7898 = floor(_7897);
                        float2 _7903 = _7897 - _7898;
                        float2 _7906 = _7898 - float2(0.5);
                        bool _7910 = _7874 == 1;
                        spvUnsafeArray<float2, 3> _7858;
                        spvUnsafeArray<float2, 3> _7859;
                        if (_7910)
                        {
                            float2 _7913 = _7903 * 2.0;
                            _7858[0] = float2(3.0) - _7913;
                            _7858[1] = float2(1.0) + _7913;
                            _7859[0] = ((float2(2.0) - _7903) / _7858[0]) - float2(1.0);
                            _7859[1] = (_7903 / _7858[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7940 = _7903 * 3.0;
                            _7858[0] = float2(4.0) - _7940;
                            _7858[1] = float2(7.0);
                            _7858[2] = float2(1.0) + _7940;
                            _7859[0] = ((float2(3.0) - (_7903 * 2.0)) / _7858[0]) - float2(2.0);
                            _7859[1] = (float2(3.0) + _7903) / _7858[1];
                            _7859[2] = (_7903 / _7858[2]) + float2(2.0);
                        }
                        int _26698 = _7910 ? 2 : 3;
                        int _24598;
                        float _24601;
                        _24601 = 0.0;
                        _24598 = 0;
                        float _24607;
                        for (; _24598 < _26698; _24601 = _24607, _24598++)
                        {
                            _24607 = _24601;
                            for (int _24604 = 0; _24604 < _26698; )
                            {
                                float2 _8002 = fast::clamp(_351._m22.xy * (_7906 + float2(_7859[_24604].x, _7859[_24598].y)), _7709.xy, _7709.zw);
                                _24607 += ((_7858[_24604].x * _7858[_24598].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8002, _7660).xy, _7660));
                                _24604++;
                                continue;
                            }
                        }
                        _24608 = _24601 * (_7910 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24612 = _24608;
                    break;
                } while(false);
                _24614 = _24612;
                break;
            } while(false);
            float3 _24666;
            float _24669;
            if (_7422 > _351._m17[_24594])
            {
                float _7496 = (_7422 - _351._m17[_24594]) / (_351._m16[_24594] - _351._m17[_24594]);
                int _7498 = _24594 + 1;
                float3 _24667;
                float _24670;
                if (_7498 < _7414)
                {
                    float _24625;
                    do
                    {
                        if (_7558)
                        {
                            _24625 = _351._m22.z;
                            break;
                        }
                        _24625 = fast::max(_351._m25.w * (length(float3(_351._m14[_7498][0].x, _351._m14[_7498][1].x, _351._m14[_7498][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24644;
                    do
                    {
                        float4 _8101 = _351._m14[_7498] * float4(in.m_4076 + (_4793 * (_351._m18[_7498] * (1.0 + (_24625 * _7460)))), 1.0);
                        float _8104 = _8101.x;
                        bool _8105 = _8104 < 0.0;
                        bool _8112;
                        if (!_8105)
                        {
                            _8112 = _8104 > 1.0;
                        }
                        else
                        {
                            _8112 = _8105;
                        }
                        bool _8119;
                        if (!_8112)
                        {
                            _8119 = _8101.y < 0.0;
                        }
                        else
                        {
                            _8119 = _8112;
                        }
                        bool _8126;
                        if (!_8119)
                        {
                            _8126 = _8101.y > 1.0;
                        }
                        else
                        {
                            _8126 = _8119;
                        }
                        if (_8126)
                        {
                            _24644 = 1.0;
                            break;
                        }
                        float2 _8139 = float2(float(_7498 & 1), float(_7498 >> 1)) * _351._m23.xy;
                        float _8146 = fast::min(_8101.z, 1.0) - _351._m19[_7498];
                        float2 _8169 = _8139 + (_8101.xy * _351._m23.xy);
                        float2 _8182 = _351._m22.xy * 0.5;
                        float4 _8195 = float4(_8139 + _8182, (_8139 + _351._m23.xy) - _8182);
                        float _24642;
                        do
                        {
                            int _8212 = int(_7557);
                            if (_8212 > 0)
                            {
                                float2 _8246 = _351._m22.xy * _24625;
                                float _8248 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8256 = 1.0 / float(_8212);
                                float _24640;
                                float _24641;
                                float2 _24643;
                                _24643 = float2(cos(_8248), sin(_8248));
                                _24641 = 0.0;
                                _24640 = 0.0;
                                for (int _24639 = 0; _24639 < _8212; )
                                {
                                    float _8267 = (float(_24639) + 0.5) * _8256;
                                    float _8274 = 1.0 - (0.5 * _8267);
                                    float2 _8284 = fast::clamp(_8169 + ((_24643 * sqrt(_8267)) * _8246), _8195.xy, _8195.zw);
                                    _24643 = float2((_24643.x * (-0.7373688220977783203125)) - (_24643.y * 0.675490319728851318359375), (_24643.x * 0.675490319728851318359375) + (_24643.y * (-0.7373688220977783203125)));
                                    _24641 += _8274;
                                    _24640 += (_8274 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8284, _8146).xy, _8146));
                                    _24639++;
                                    continue;
                                }
                                _24642 = _24640 / _24641;
                                break;
                            }
                            float _24638;
                            do
                            {
                                int _8360 = int(_351._m22.z);
                                if (_8360 <= 0)
                                {
                                    _24638 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8169, _8195.xy, _8195.zw), _8146).xy, _8146);
                                    break;
                                }
                                float2 _8383 = (_8169 / _351._m22.xy) + float2(0.5);
                                float2 _8384 = floor(_8383);
                                float2 _8389 = _8383 - _8384;
                                float2 _8392 = _8384 - float2(0.5);
                                bool _8396 = _8360 == 1;
                                spvUnsafeArray<float2, 3> _8344;
                                spvUnsafeArray<float2, 3> _8345;
                                if (_8396)
                                {
                                    float2 _8399 = _8389 * 2.0;
                                    _8344[0] = float2(3.0) - _8399;
                                    _8344[1] = float2(1.0) + _8399;
                                    _8345[0] = ((float2(2.0) - _8389) / _8344[0]) - float2(1.0);
                                    _8345[1] = (_8389 / _8344[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8426 = _8389 * 3.0;
                                    _8344[0] = float2(4.0) - _8426;
                                    _8344[1] = float2(7.0);
                                    _8344[2] = float2(1.0) + _8426;
                                    _8345[0] = ((float2(3.0) - (_8389 * 2.0)) / _8344[0]) - float2(2.0);
                                    _8345[1] = (float2(3.0) + _8389) / _8344[1];
                                    _8345[2] = (_8389 / _8344[2]) + float2(2.0);
                                }
                                int _26700 = _8396 ? 2 : 3;
                                int _24628;
                                float _24631;
                                _24631 = 0.0;
                                _24628 = 0;
                                float _24637;
                                for (; _24628 < _26700; _24631 = _24637, _24628++)
                                {
                                    _24637 = _24631;
                                    for (int _24634 = 0; _24634 < _26700; )
                                    {
                                        float2 _8488 = fast::clamp(_351._m22.xy * (_8392 + float2(_8345[_24634].x, _8345[_24628].y)), _8195.xy, _8195.zw);
                                        _24637 += ((_8344[_24634].x * _8344[_24628].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8488, _8146).xy, _8146));
                                        _24634++;
                                        continue;
                                    }
                                }
                                _24638 = _24631 * (_8396 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24642 = _24638;
                            break;
                        } while(false);
                        _24644 = _24642;
                        break;
                    } while(false);
                    _24670 = mix(_24614, _24644, _7496);
                    _24667 = mix(_955[_24594], _955[_7498], float3(_7496));
                }
                else
                {
                    _24670 = mix(_24614, 1.0, _7496);
                    _24667 = _955[_24594];
                }
                _24669 = _24670;
                _24666 = _24667;
            }
            else
            {
                _24669 = _24614;
                _24666 = _955[_24594];
            }
            _24672 = select(float3(1.0), _24666, bool3(_351._m22.w > 0.5));
            _24671 = _24669;
            break;
        } while(false);
        float _25556;
        if (_24671 > 0.0)
        {
            float _24752;
            do
            {
                float _8549 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_24703, _4775));
                if ((_351._m21.y < 0.5) || (_8549 <= 0.0))
                {
                    _24752 = 1.0;
                    break;
                }
                int _8560 = int(_351._m24.w);
                int2 _8563 = int2(gl_FragCoord.xy);
                float2 _8570 = float2(_8563) / float2(float(1 << _8560));
                int2 _8574 = _8563 >> int2(_8560);
                int _8577 = int(_351._m21.y);
                float _8588 = (0.004999999888241291046142578125 * _7422) + 0.001000000047497451305389404296875;
                float _8590 = 0.100000001490116119384765625 * _7422;
                float _24730;
                float _24731;
                float _24732;
                _24732 = 0.0;
                _24731 = 255.0;
                _24730 = 0.0;
                float _24738;
                float _24743;
                float _24747;
                float _26539;
                int _24729 = -1;
                float _24739 = _8590;
                for (; _24729 <= 1; _24732 = _24743, _24731 = _26539, _24730 = _24747, _24729++, _24739 = _24738)
                {
                    _24747 = _24730;
                    _24743 = _24732;
                    _24738 = _24739;
                    _26539 = _24731;
                    float _26540;
                    float _26548;
                    float _26550;
                    float _26551;
                    for (int _24734 = -1; _24734 <= 1; _24747 = _26551, _24743 = _26550, _24738 = _26548, _24734++, _26539 = _26540)
                    {
                        int2 _8605 = _8574 + int2(_24734, _24729);
                        int _8607 = _8605.x;
                        bool _8608 = _8607 < 0;
                        bool _8615;
                        if (!_8608)
                        {
                            _8615 = _8605.y < 0;
                        }
                        else
                        {
                            _8615 = _8608;
                        }
                        bool _8623;
                        if (!_8615)
                        {
                            _8623 = _8607 >= _8577;
                        }
                        else
                        {
                            _8623 = _8615;
                        }
                        if (_8623)
                        {
                            _26551 = _24747;
                            _26550 = _24743;
                            _26548 = _24738;
                            _26540 = _26539;
                            continue;
                        }
                        float2 _8632 = fast::max(float2(1.5) - abs(_8570 - float2(_8605)), float2(0.0));
                        float _8637 = _8632.x * _8632.y;
                        int _8644 = (_8605.y * _8577) + _8607;
                        float _8652 = abs(as_type<float>(_1476._m0[_8644] & 4294967040u) - _7422);
                        bool _8655 = _8652 < _24738;
                        float _26543;
                        if (_8655)
                        {
                            _26543 = float(_1476._m0[_8644] & 255u);
                        }
                        else
                        {
                            _26543 = _26539;
                        }
                        float _26703 = _8655 ? _8652 : _24738;
                        if ((_8637 <= 0.0) || (_8652 > _8588))
                        {
                            _26551 = _24747;
                            _26550 = _24743;
                            _26548 = _26703;
                            _26540 = _26543;
                            continue;
                        }
                        _26551 = _24747 + _8637;
                        _26550 = _24743 + (_8637 * float(_1476._m0[_8644] & 255u));
                        _26548 = _26703;
                        _26540 = _26543;
                    }
                }
                float _24733;
                if (_24730 > 0.0)
                {
                    _24733 = _24732 / (255.0 * _24730);
                }
                else
                {
                    _24733 = _24731 * 0.0039215688593685626983642578125;
                }
                _24752 = mix(1.0, _24733, _8549);
                break;
            } while(false);
            _25556 = _24671 * _24752;
        }
        else
        {
            _25556 = _24671;
        }
        _25555 = _25556;
        _25503 = _24773 * _24672;
    }
    else
    {
        _25555 = 1.0;
        _25503 = _24773;
    }
    float3 _4837 = _351._m5.xyz * _351._m4.w;
    bool _4841 = _3388._m6.w > 0.5;
    float _25192;
    if (_4841)
    {
        _25192 = 1.0;
    }
    else
    {
        float4 _25191;
        if (_4460)
        {
            float4 _25085;
            if (_24436.x > 0.0)
            {
                _25085 = _4389.sample(_3045, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25085 = float4(0.0);
            }
            float4 _25189;
            if (_24436.y > 0.0)
            {
                _25189 = _25085 + (_4389.sample(_3045, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25189 = _25085;
            }
            float4 _25190;
            if (_24436.z > 0.0)
            {
                _25190 = _25189 + (_4389.sample(_3045, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25190 = _25189;
            }
            _25191 = _25190;
        }
        else
        {
            _25191 = _4389.sample(_3045, _4456);
        }
        _25192 = 1.0 + (_3388._m4.w * (_25191.x - 1.0));
    }
    float _25299;
    if (_4551)
    {
        float4 _25231;
        if (_4460)
        {
            float4 _25217;
            if (_24436.x > 0.0)
            {
                _25217 = _4874.sample(_3045, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25217 = float4(0.0);
            }
            float4 _25229;
            if (_24436.y > 0.0)
            {
                _25229 = _25217 + (_4874.sample(_3045, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25229 = _25217;
            }
            float4 _25230;
            if (_24436.z > 0.0)
            {
                _25230 = _25229 + (_4874.sample(_3045, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25230 = _25229;
            }
            _25231 = _25230;
        }
        else
        {
            _25231 = _4874.sample(_3045, _4456);
        }
        _25299 = (1.0 + (_3388._m4.w * (_25231.x - 1.0))) * _25245.w;
    }
    else
    {
        _25299 = _25192;
    }
    float _4893 = abs(in.m_3462.w);
    float _25658;
    if (_4893 > 0.0)
    {
        _25658 = _25299 * fast::min(_4893, 1.0);
    }
    else
    {
        _25658 = _25299;
    }
    float3 _26241;
    if (!_4745)
    {
        float _4909 = dot(_24703, _4775);
        bool _4934 = _351._m29.x > 0.5;
        float3 _26216;
        if (_4934)
        {
            float _8884 = (_351._m29.z * _24703.x) - (_351._m29.w * _24703.z);
            float _8897 = (_351._m29.w * _24703.x) + (_351._m29.z * _24703.z);
            float _8915 = 1.09254801273345947265625 * _8884;
            spvUnsafeArray<float, 9> _22830 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24703.y, 0.48860299587249755859375 * _8897, 0.48860299587249755859375 * _8884, _8915 * _24703.y, (1.09254801273345947265625 * _24703.y) * _8897, 0.3153919875621795654296875 * (((3.0 * _8897) * _8897) - 1.0), _8915 * _8897, 0.546274006366729736328125 * ((_8884 * _8884) - (_24703.y * _24703.y)) });
            spvUnsafeArray<float, 9> _8829 = _22830;
            float3 _26215;
            _26215 = float3(0.0);
            for (int _26214 = 0; _26214 < 9; )
            {
                _26215 += (_3043.read(uint2((int2(496, 256) + int2(_26214, 0))), 0).xyz * _8829[_26214]);
                _26214++;
                continue;
            }
            _26216 = fast::max(_26215, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26216 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24703.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4959 = (_25503 * ((_26216 * _25658) + ((_4837 * fast::max(_4909, 0.0)) * _25555))) + ((_4837 * ((powr(fast::max(dot(_24703, _4787), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _4909))) * _25555);
        float3 _26243;
        if (_351._m34.y > 0.5)
        {
            float3 _26227;
            if (_4934)
            {
                float _9030 = (_351._m29.z * _24703.x) - (_351._m29.w * _24703.z);
                float _9043 = (_351._m29.w * _24703.x) + (_351._m29.z * _24703.z);
                float _9061 = 1.09254801273345947265625 * _9030;
                spvUnsafeArray<float, 9> _22811 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24703.y, 0.48860299587249755859375 * _9043, 0.48860299587249755859375 * _9030, _9061 * _24703.y, (1.09254801273345947265625 * _24703.y) * _9043, 0.3153919875621795654296875 * (((3.0 * _9043) * _9043) - 1.0), _9061 * _9043, 0.546274006366729736328125 * ((_9030 * _9030) - (_24703.y * _24703.y)) });
                spvUnsafeArray<float, 9> _8975 = _22811;
                float3 _26226;
                _26226 = float3(0.0);
                for (int _26225 = 0; _26225 < 9; )
                {
                    _26226 += (_3043.read(uint2((int2(496, 256) + int2(_26225, 0))), 0).xyz * _8975[_26225]);
                    _26225++;
                    continue;
                }
                _26227 = fast::max(_26226, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26227 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24703.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9238 = int(_351._m34.y);
            int _9241 = int(_351._m34.x);
            float3 _26233;
            _26233 = _26227;
            float3 _26582;
            for (int _26232 = 0; _26232 < _9238; _26233 = _26582, _26232++)
            {
                int _9253 = 8 * (_9241 + _26232);
                float4 _9462 = as_type<float4>(_1794._m0[_9253 + 3]);
                float4 _9506 = as_type<float4>(_1794._m0[_9253]);
                float4 _9512 = as_type<float4>(_1794._m0[_9253 + 1]);
                float4 _9518 = as_type<float4>(_1794._m0[_9253 + 2]);
                float3 _9480 = _9506.xyz;
                float _9484 = _9506.w;
                float3 _9487 = _9512.xyz;
                float _9491 = _9512.w;
                float3 _9494 = _9518.xyz;
                float _9498 = _9518.w;
                float3 _9500 = float3(dot(_9480, in.m_4076) + _9484, dot(_9487, in.m_4076) + _9491, dot(_9494, in.m_4076) + _9498);
                float3 _9262 = _9462.xyz;
                float _9264 = _9462.w;
                float _26532;
                do
                {
                    float3 _9530 = _9262 - abs(_9500);
                    float _9538 = fast::min(_9530.x, fast::min(_9530.y, _9530.z));
                    if (_9538 <= 0.0)
                    {
                        _26532 = 0.0;
                        break;
                    }
                    if (_9264 <= 0.0)
                    {
                        _26532 = 1.0;
                        break;
                    }
                    float _9550 = fast::min(_9538 / _9264, 1.0);
                    _26532 = (_9550 * _9550) * (3.0 - (2.0 * _9550));
                    break;
                } while(false);
                if (_26532 <= 0.0)
                {
                    _26582 = _26233;
                    continue;
                }
                float3 _9273 = as_type<float4>(_1794._m0[_9253 + 4]).xyz;
                float4 _9571 = as_type<float4>(_1794._m0[_9253 + 5]);
                int _9577 = int(((device uint*)&_1794._m0[_9253 + 6])[0u]);
                float _9587 = dot(_9480, _24703);
                float _9593 = dot(_9487, _24703);
                float _9599 = dot(_9494, _24703);
                float3 _9600 = float3(_9587, _9593, _9599);
                float3 _9293 = (in.m_4076 + (_24703 * _9571.x)) + (_4782 * _9571.y);
                float3 _9312 = fast::clamp((((float3(dot(_9480, _9293) + _9484, dot(_9487, _9293) + _9491, dot(_9494, _9293) + _9498) + _9262) / fast::max(_9262 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9273) - float3(0.5), float3(0.0), _9273 - float3(1.0));
                int3 _9314 = int3(_9273);
                int3 _9321 = min(int3(_9312), max((_9314 - int3(2)), int3(0)));
                float3 _9325 = _9312 - float3(_9321);
                float _9680 = 0.48860299587249755859375 * _9593;
                float _9683 = 0.48860299587249755859375 * _9599;
                float _9686 = 0.48860299587249755859375 * _9587;
                float _9691 = 1.09254801273345947265625 * _9587;
                float _9694 = _9691 * _9593;
                float _9700 = (1.09254801273345947265625 * _9593) * _9599;
                float _9708 = 0.3153919875621795654296875 * (((3.0 * _9599) * _9599) - 1.0);
                float _9714 = _9691 * _9599;
                float _9728 = 0.546274006366729736328125 * ((_9587 * _9587) - (_9593 * _9593));
                int3 _9747 = _9314 - int3(1);
                int3 _9748 = min(_9321, _9747);
                int _9753 = _9314.x;
                int _9757 = _9314.y;
                int _9765 = _9577 + ((_9748.x + (_9753 * (_9748.y + (_9757 * _9748.z)))) * 4);
                float3 _9768 = float3(1.0) - _9325;
                float3 _9786 = (((((float3(_9748) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _9796 = dot(_9786 * rsqrt(fast::max(dot(_9786, _9786), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                float _9799 = _9768.x;
                float _9801 = _9768.y;
                float _9802 = _9799 * _9801;
                float _9804 = _9768.z;
                int _9828 = _9765 + 3;
                float _9814 = ((_9802 * _9804) * ((0.25 * (_9796 * _9796)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_9828])[1u])).y > 0.5);
                int _9858 = _9765 + 1;
                int _9862 = _9765 + 2;
                float2 _9874 = float2(as_type<half2>(_1794._m0[_9765].y));
                float2 _9883 = float2(as_type<half2>(_1794._m0[_9858].x));
                float2 _9892 = float2(as_type<half2>(_1794._m0[_9858].w));
                float2 _9901 = float2(as_type<half2>(_1794._m0[_9862].z));
                float3 _9989 = (((((((float3(float2(as_type<half2>(_1794._m0[_9765].x)), _9874.x) * 0.2820949852466583251953125) + (float3(_9874.y, float2(as_type<half2>(_1794._m0[_9765].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_9765].w)), _9883.x) * _9683)) + (float3(_9883.y, float2(as_type<half2>(_1794._m0[_9858].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_9858].z)), _9892.x) * _9694)) + (float3(_9892.y, float2(as_type<half2>(_1794._m0[_9862].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_9862].y)), _9901.x) * _9708)) + (float3(_9901.y, float2(as_type<half2>(_1794._m0[_9862].w))) * _9714);
                int3 _10017 = min((_9321 + int3(1, 0, 0)), _9747);
                int _10034 = _9577 + ((_10017.x + (_9753 * (_10017.y + (_9757 * _10017.z)))) * 4);
                float3 _10055 = (((((float3(_10017) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _10065 = dot(_10055 * rsqrt(fast::max(dot(_10055, _10055), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                float _10071 = _9325.x * _9801;
                int _10097 = _10034 + 3;
                float _10083 = ((_10071 * _9804) * ((0.25 * (_10065 * _10065)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10097])[1u])).y > 0.5);
                int _10127 = _10034 + 1;
                int _10131 = _10034 + 2;
                float2 _10143 = float2(as_type<half2>(_1794._m0[_10034].y));
                float2 _10152 = float2(as_type<half2>(_1794._m0[_10127].x));
                float2 _10161 = float2(as_type<half2>(_1794._m0[_10127].w));
                float2 _10170 = float2(as_type<half2>(_1794._m0[_10131].z));
                float3 _10258 = (((((((float3(float2(as_type<half2>(_1794._m0[_10034].x)), _10143.x) * 0.2820949852466583251953125) + (float3(_10143.y, float2(as_type<half2>(_1794._m0[_10034].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_10034].w)), _10152.x) * _9683)) + (float3(_10152.y, float2(as_type<half2>(_1794._m0[_10127].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_10127].z)), _10161.x) * _9694)) + (float3(_10161.y, float2(as_type<half2>(_1794._m0[_10131].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_10131].y)), _10170.x) * _9708)) + (float3(_10170.y, float2(as_type<half2>(_1794._m0[_10131].w))) * _9714);
                int3 _10286 = min((_9321 + int3(0, 1, 0)), _9747);
                int _10303 = _9577 + ((_10286.x + (_9753 * (_10286.y + (_9757 * _10286.z)))) * 4);
                float3 _10324 = (((((float3(_10286) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _10334 = dot(_10324 * rsqrt(fast::max(dot(_10324, _10324), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                float _10340 = _9799 * _9325.y;
                int _10366 = _10303 + 3;
                float _10352 = ((_10340 * _9804) * ((0.25 * (_10334 * _10334)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10366])[1u])).y > 0.5);
                int _10396 = _10303 + 1;
                int _10400 = _10303 + 2;
                float2 _10412 = float2(as_type<half2>(_1794._m0[_10303].y));
                float2 _10421 = float2(as_type<half2>(_1794._m0[_10396].x));
                float2 _10430 = float2(as_type<half2>(_1794._m0[_10396].w));
                float2 _10439 = float2(as_type<half2>(_1794._m0[_10400].z));
                float3 _10527 = (((((((float3(float2(as_type<half2>(_1794._m0[_10303].x)), _10412.x) * 0.2820949852466583251953125) + (float3(_10412.y, float2(as_type<half2>(_1794._m0[_10303].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_10303].w)), _10421.x) * _9683)) + (float3(_10421.y, float2(as_type<half2>(_1794._m0[_10396].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_10396].z)), _10430.x) * _9694)) + (float3(_10430.y, float2(as_type<half2>(_1794._m0[_10400].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_10400].y)), _10439.x) * _9708)) + (float3(_10439.y, float2(as_type<half2>(_1794._m0[_10400].w))) * _9714);
                int3 _10555 = min((_9321 + int3(1, 1, 0)), _9747);
                int _10572 = _9577 + ((_10555.x + (_9753 * (_10555.y + (_9757 * _10555.z)))) * 4);
                float3 _10593 = (((((float3(_10555) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _10603 = dot(_10593 * rsqrt(fast::max(dot(_10593, _10593), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                float _10609 = _9325.x * _9325.y;
                int _10635 = _10572 + 3;
                float _10621 = ((_10609 * _9804) * ((0.25 * (_10603 * _10603)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10635])[1u])).y > 0.5);
                int _10665 = _10572 + 1;
                int _10669 = _10572 + 2;
                float2 _10681 = float2(as_type<half2>(_1794._m0[_10572].y));
                float2 _10690 = float2(as_type<half2>(_1794._m0[_10665].x));
                float2 _10699 = float2(as_type<half2>(_1794._m0[_10665].w));
                float2 _10708 = float2(as_type<half2>(_1794._m0[_10669].z));
                float3 _10796 = (((((((float3(float2(as_type<half2>(_1794._m0[_10572].x)), _10681.x) * 0.2820949852466583251953125) + (float3(_10681.y, float2(as_type<half2>(_1794._m0[_10572].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_10572].w)), _10690.x) * _9683)) + (float3(_10690.y, float2(as_type<half2>(_1794._m0[_10665].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_10665].z)), _10699.x) * _9694)) + (float3(_10699.y, float2(as_type<half2>(_1794._m0[_10669].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_10669].y)), _10708.x) * _9708)) + (float3(_10708.y, float2(as_type<half2>(_1794._m0[_10669].w))) * _9714);
                int3 _10824 = min((_9321 + int3(0, 0, 1)), _9747);
                int _10841 = _9577 + ((_10824.x + (_9753 * (_10824.y + (_9757 * _10824.z)))) * 4);
                float3 _10862 = (((((float3(_10824) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _10872 = dot(_10862 * rsqrt(fast::max(dot(_10862, _10862), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                int _10904 = _10841 + 3;
                float _10890 = ((_9802 * _9325.z) * ((0.25 * (_10872 * _10872)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_10904])[1u])).y > 0.5);
                int _10934 = _10841 + 1;
                int _10938 = _10841 + 2;
                float2 _10950 = float2(as_type<half2>(_1794._m0[_10841].y));
                float2 _10959 = float2(as_type<half2>(_1794._m0[_10934].x));
                float2 _10968 = float2(as_type<half2>(_1794._m0[_10934].w));
                float2 _10977 = float2(as_type<half2>(_1794._m0[_10938].z));
                float3 _11065 = (((((((float3(float2(as_type<half2>(_1794._m0[_10841].x)), _10950.x) * 0.2820949852466583251953125) + (float3(_10950.y, float2(as_type<half2>(_1794._m0[_10841].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_10841].w)), _10959.x) * _9683)) + (float3(_10959.y, float2(as_type<half2>(_1794._m0[_10934].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_10934].z)), _10968.x) * _9694)) + (float3(_10968.y, float2(as_type<half2>(_1794._m0[_10938].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_10938].y)), _10977.x) * _9708)) + (float3(_10977.y, float2(as_type<half2>(_1794._m0[_10938].w))) * _9714);
                float4 _9392 = (((float4((_9989 + (float3(float2(as_type<half2>(_1794._m0[_9828].x)), float2(as_type<half2>(_1794._m0[_9828].y)).x) * _9728)) * _9814, _9814) + float4((_10258 + (float3(float2(as_type<half2>(_1794._m0[_10097].x)), float2(as_type<half2>(_1794._m0[_10097].y)).x) * _9728)) * _10083, _10083)) + float4((_10527 + (float3(float2(as_type<half2>(_1794._m0[_10366].x)), float2(as_type<half2>(_1794._m0[_10366].y)).x) * _9728)) * _10352, _10352)) + float4((_10796 + (float3(float2(as_type<half2>(_1794._m0[_10635].x)), float2(as_type<half2>(_1794._m0[_10635].y)).x) * _9728)) * _10621, _10621)) + float4((_11065 + (float3(float2(as_type<half2>(_1794._m0[_10904].x)), float2(as_type<half2>(_1794._m0[_10904].y)).x) * _9728)) * _10890, _10890);
                int3 _11093 = min((_9321 + int3(1, 0, 1)), _9747);
                int _11110 = _9577 + ((_11093.x + (_9753 * (_11093.y + (_9757 * _11093.z)))) * 4);
                float3 _11131 = (((((float3(_11093) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _11141 = dot(_11131 * rsqrt(fast::max(dot(_11131, _11131), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                int _11173 = _11110 + 3;
                float _11159 = ((_10071 * _9325.z) * ((0.25 * (_11141 * _11141)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11173])[1u])).y > 0.5);
                int _11203 = _11110 + 1;
                int _11207 = _11110 + 2;
                float2 _11219 = float2(as_type<half2>(_1794._m0[_11110].y));
                float2 _11228 = float2(as_type<half2>(_1794._m0[_11203].x));
                float2 _11237 = float2(as_type<half2>(_1794._m0[_11203].w));
                float2 _11246 = float2(as_type<half2>(_1794._m0[_11207].z));
                float3 _11334 = (((((((float3(float2(as_type<half2>(_1794._m0[_11110].x)), _11219.x) * 0.2820949852466583251953125) + (float3(_11219.y, float2(as_type<half2>(_1794._m0[_11110].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_11110].w)), _11228.x) * _9683)) + (float3(_11228.y, float2(as_type<half2>(_1794._m0[_11203].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_11203].z)), _11237.x) * _9694)) + (float3(_11237.y, float2(as_type<half2>(_1794._m0[_11207].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_11207].y)), _11246.x) * _9708)) + (float3(_11246.y, float2(as_type<half2>(_1794._m0[_11207].w))) * _9714);
                int3 _11362 = min((_9321 + int3(0, 1, 1)), _9747);
                int _11379 = _9577 + ((_11362.x + (_9753 * (_11362.y + (_9757 * _11362.z)))) * 4);
                float3 _11400 = (((((float3(_11362) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _11410 = dot(_11400 * rsqrt(fast::max(dot(_11400, _11400), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                int _11442 = _11379 + 3;
                float _11428 = ((_10340 * _9325.z) * ((0.25 * (_11410 * _11410)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11442])[1u])).y > 0.5);
                int _11472 = _11379 + 1;
                int _11476 = _11379 + 2;
                float2 _11488 = float2(as_type<half2>(_1794._m0[_11379].y));
                float2 _11497 = float2(as_type<half2>(_1794._m0[_11472].x));
                float2 _11506 = float2(as_type<half2>(_1794._m0[_11472].w));
                float2 _11515 = float2(as_type<half2>(_1794._m0[_11476].z));
                float3 _11603 = (((((((float3(float2(as_type<half2>(_1794._m0[_11379].x)), _11488.x) * 0.2820949852466583251953125) + (float3(_11488.y, float2(as_type<half2>(_1794._m0[_11379].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_11379].w)), _11497.x) * _9683)) + (float3(_11497.y, float2(as_type<half2>(_1794._m0[_11472].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_11472].z)), _11506.x) * _9694)) + (float3(_11506.y, float2(as_type<half2>(_1794._m0[_11476].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_11476].y)), _11515.x) * _9708)) + (float3(_11515.y, float2(as_type<half2>(_1794._m0[_11476].w))) * _9714);
                int3 _11631 = min((_9321 + int3(1)), _9747);
                int _11648 = _9577 + ((_11631.x + (_9753 * (_11631.y + (_9757 * _11631.z)))) * 4);
                float3 _11669 = (((((float3(_11631) + float3(0.5)) / _9273) * _9262) * 2.0) - _9262) - _9500;
                float _11679 = dot(_11669 * rsqrt(fast::max(dot(_11669, _11669), 1.0000000133514319600180897396058e-10)), _9600) + 1.0;
                int _11711 = _11648 + 3;
                float _11697 = ((_10609 * _9325.z) * ((0.25 * (_11679 * _11679)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_11711])[1u])).y > 0.5);
                int _11741 = _11648 + 1;
                int _11745 = _11648 + 2;
                float2 _11757 = float2(as_type<half2>(_1794._m0[_11648].y));
                float2 _11766 = float2(as_type<half2>(_1794._m0[_11741].x));
                float2 _11775 = float2(as_type<half2>(_1794._m0[_11741].w));
                float2 _11784 = float2(as_type<half2>(_1794._m0[_11745].z));
                float3 _11872 = (((((((float3(float2(as_type<half2>(_1794._m0[_11648].x)), _11757.x) * 0.2820949852466583251953125) + (float3(_11757.y, float2(as_type<half2>(_1794._m0[_11648].z))) * _9680)) + (float3(float2(as_type<half2>(_1794._m0[_11648].w)), _11766.x) * _9683)) + (float3(_11766.y, float2(as_type<half2>(_1794._m0[_11741].y))) * _9686)) + (float3(float2(as_type<half2>(_1794._m0[_11741].z)), _11775.x) * _9694)) + (float3(_11775.y, float2(as_type<half2>(_1794._m0[_11745].x))) * _9700)) + (float3(float2(as_type<half2>(_1794._m0[_11745].y)), _11784.x) * _9708)) + (float3(_11784.y, float2(as_type<half2>(_1794._m0[_11745].w))) * _9714);
                float4 _9431 = ((_9392 + float4((_11334 + (float3(float2(as_type<half2>(_1794._m0[_11173].x)), float2(as_type<half2>(_1794._m0[_11173].y)).x) * _9728)) * _11159, _11159)) + float4((_11603 + (float3(float2(as_type<half2>(_1794._m0[_11442].x)), float2(as_type<half2>(_1794._m0[_11442].y)).x) * _9728)) * _11428, _11428)) + float4((_11872 + (float3(float2(as_type<half2>(_1794._m0[_11711].x)), float2(as_type<half2>(_1794._m0[_11711].y)).x) * _9728)) * _11697, _11697);
                float _9435 = _9431.w;
                float3 _26583;
                if (_9435 > 9.9999997473787516355514526367188e-06)
                {
                    _26583 = mix(_26233, (fast::max(_9431.xyz, float3(0.0)) / float3(_9435)) * _9571.z, float3(_26532));
                }
                else
                {
                    _26583 = _26233;
                }
                _26582 = _26583;
            }
            _26243 = _4959 + ((_25503 * (_26233 - _26227)) * _25658);
        }
        else
        {
            _26243 = _4959;
        }
        float3 _26242;
        if (_351._m13.w > 0.5)
        {
            float2 _11910 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11938 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11910.y) * _351._m13.x) + _11910.x);
            uint _11940 = _11938 >> uint(2);
            uint _11942 = _11938 & 3u;
            uint _11946 = _4204._m0[_11940][_11942] & 65535u;
            uint _11948 = _4204._m0[_11940][_11942] >> uint(16);
            float3 _26244;
            _26244 = _26243;
            float3 _5076;
            spvUnsafeArray<float2, 3> _12512;
            spvUnsafeArray<float2, 3> _12513;
            spvUnsafeArray<float2, 3> _12875;
            spvUnsafeArray<float2, 3> _12876;
            for (uint _26240 = _11946; _26240 < (_11946 + _11948); _26244 = _5076, _26240++)
            {
                uint _11954 = _26240 / 3u;
                uint _11967 = (_4225._m0[_11954 >> uint(2)][_11954 & 3u] >> ((_26240 - (_11954 * 3u)) * 10u)) & 1023u;
                float3 _11984 = _4069._m0[_11967].xyz - in.m_4076;
                float _11987 = dot(_11984, _11984);
                float _11991 = _11987 * _4069._m0[_11967].w;
                float _11996 = fast::clamp(1.0 - (_11991 * _11991), 0.0, 1.0);
                float3 _12001 = _11984 * rsqrt(fast::max(_11987, 9.9999999392252902907785028219223e-09));
                float _12019 = fast::clamp((dot(-_12001, _4111._m0[_11967].xyz) * _4103._m0[_11967].w) + _4111._m0[_11967].w, 0.0, 1.0);
                float3 _12032 = _4103._m0[_11967].xyz * ((((_11996 * _11996) * _12019) * _12019) / fast::max(_11987, 9.9999997473787516355514526367188e-05));
                float3 _26489;
                if (_4798)
                {
                    float _26426;
                    do
                    {
                        uint _12070 = uint(_351._m21.z);
                        if (_11967 < _12070)
                        {
                            float _12092 = _351._m26[_11967].z * fast::max((_351._m15[_11967] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _12116 = _351._m15[_11967] * float4((in.m_4076 + (_4793 * (_12092 * _351._m25.x))) + (_12001 * (_12092 * _351._m25.y)), 1.0);
                            float _12118 = _12116.w;
                            if (_12118 <= 0.0)
                            {
                                _26426 = 1.0;
                                break;
                            }
                            float3 _12127 = _12116.xyz / float3(_12118);
                            float _12129 = _12127.x;
                            bool _12130 = _12129 < 0.0;
                            bool _12137;
                            if (!_12130)
                            {
                                _12137 = _12129 > 1.0;
                            }
                            else
                            {
                                _12137 = _12130;
                            }
                            bool _12144;
                            if (!_12137)
                            {
                                _12144 = _12127.y < 0.0;
                            }
                            else
                            {
                                _12144 = _12137;
                            }
                            bool _12151;
                            if (!_12144)
                            {
                                _12151 = _12127.y > 1.0;
                            }
                            else
                            {
                                _12151 = _12144;
                            }
                            bool _12158;
                            if (!_12151)
                            {
                                _12158 = _12127.z > 1.0;
                            }
                            else
                            {
                                _12158 = _12151;
                            }
                            if (_12158)
                            {
                                _26426 = 1.0;
                                break;
                            }
                            float _12164 = _12127.z;
                            float2 _12337 = _351._m26[_11967].xy + (_12127.xy * _351._m23.zw);
                            float2 _12350 = _351._m22.xy * 0.5;
                            float4 _12363 = float4(_351._m26[_11967].xy + _12350, (_351._m26[_11967].xy + _351._m23.zw) - _12350);
                            float _26424;
                            do
                            {
                                int _12380 = int(_351._m25.z);
                                if (_12380 > 0)
                                {
                                    float2 _12414 = _351._m22.xy * _351._m25.w;
                                    float _12416 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12424 = 1.0 / float(_12380);
                                    float _26422;
                                    float _26423;
                                    float2 _26425;
                                    _26425 = float2(cos(_12416), sin(_12416));
                                    _26423 = 0.0;
                                    _26422 = 0.0;
                                    for (int _26421 = 0; _26421 < _12380; )
                                    {
                                        float _12435 = (float(_26421) + 0.5) * _12424;
                                        float2 _12439 = _26425 * sqrt(_12435);
                                        float _12442 = 1.0 - (0.5 * _12435);
                                        _26425 = float2((_26425.x * (-0.7373688220977783203125)) - (_26425.y * 0.675490319728851318359375), (_26425.x * 0.675490319728851318359375) + (_26425.y * (-0.7373688220977783203125)));
                                        _26423 += _12442;
                                        _26422 += (_12442 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12337 + (_12439 * _12414), _12363.xy, _12363.zw), _12164).xy, _12164));
                                        _26421++;
                                        continue;
                                    }
                                    _26424 = _26422 / _26423;
                                    break;
                                }
                                float _26420;
                                do
                                {
                                    int _12528 = int(_351._m22.z);
                                    if (_12528 <= 0)
                                    {
                                        float2 _12538 = fast::clamp(_12337, _12363.xy, _12363.zw);
                                        _26420 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12538, _12164).xy, _12164);
                                        break;
                                    }
                                    float2 _12551 = (_12337 / _351._m22.xy) + float2(0.5);
                                    float2 _12552 = floor(_12551);
                                    float2 _12557 = _12551 - _12552;
                                    float2 _12560 = _12552 - float2(0.5);
                                    bool _12564 = _12528 == 1;
                                    if (_12564)
                                    {
                                        float2 _12567 = _12557 * 2.0;
                                        _12512[0] = float2(3.0) - _12567;
                                        _12512[1] = float2(1.0) + _12567;
                                        _12513[0] = ((float2(2.0) - _12557) / _12512[0]) - float2(1.0);
                                        _12513[1] = (_12557 / _12512[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12594 = _12557 * 3.0;
                                        _12512[0] = float2(4.0) - _12594;
                                        _12512[1] = float2(7.0);
                                        _12512[2] = float2(1.0) + _12594;
                                        _12513[0] = ((float2(3.0) - (_12557 * 2.0)) / _12512[0]) - float2(2.0);
                                        _12513[1] = (float2(3.0) + _12557) / _12512[1];
                                        _12513[2] = (_12557 / _12512[2]) + float2(2.0);
                                    }
                                    int _26705 = _12564 ? 2 : 3;
                                    int _26410;
                                    float _26413;
                                    _26413 = 0.0;
                                    _26410 = 0;
                                    float _26419;
                                    for (; _26410 < _26705; _26413 = _26419, _26410++)
                                    {
                                        _26419 = _26413;
                                        for (int _26416 = 0; _26416 < _26705; )
                                        {
                                            _26419 += ((_12512[_26416].x * _12512[_26410].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12560 + float2(_12513[_26416].x, _12513[_26410].y)), _12363.xy, _12363.zw), _12164).xy, _12164));
                                            _26416++;
                                            continue;
                                        }
                                    }
                                    _26420 = _26413 * (_12564 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26424 = _26420;
                                break;
                            } while(false);
                            _26426 = _26424;
                            break;
                        }
                        uint _12176 = _11967 - _12070;
                        if (_12176 >= uint(_351._m21.w))
                        {
                            _26426 = 1.0;
                            break;
                        }
                        float _12197 = _351._m27[_12176].w * length(in.m_4076 - _351._m27[_12176].xyz);
                        float3 _12215 = ((in.m_4076 + (_4793 * (_12197 * _351._m25.x))) + (_12001 * (_12197 * _351._m25.y))) - _351._m27[_12176].xyz;
                        float3 _12217 = abs(_12215);
                        float _12219 = _12217.x;
                        float _12221 = _12217.y;
                        bool _12222 = _12219 >= _12221;
                        bool _12230;
                        if (_12222)
                        {
                            _12230 = _12219 >= _12217.z;
                        }
                        else
                        {
                            _12230 = _12222;
                        }
                        float _26390;
                        int _26392;
                        if (_12230)
                        {
                            _26392 = (_12215.x > 0.0) ? 0 : 1;
                            _26390 = _12219;
                        }
                        else
                        {
                            float _12242 = _12217.z;
                            bool _12243 = _12221 >= _12242;
                            int _26393;
                            if (_12243)
                            {
                                _26393 = (_12215.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26393 = (_12215.z > 0.0) ? 4 : 5;
                            }
                            _26392 = _26393;
                            _26390 = _12243 ? _12221 : _12242;
                        }
                        if (_26390 <= 0.0)
                        {
                            _26426 = 1.0;
                            break;
                        }
                        float2 _12280 = float2(dot(_12215, _1272[_26392]), dot(_12215, _1281[_26392])) / float2(_26390 * _351._m24.z);
                        float _12287 = _351._m28[_12176].z + (_351._m28[_12176].w / _26390);
                        if (_12287 > 1.0)
                        {
                            _26426 = 1.0;
                            break;
                        }
                        float2 _12305 = _351._m28[_12176].xy + (float2(float(spvSMod(_26392, 3)), float(_26392 / 3)) * _351._m24.xy);
                        float2 _12700 = _12305 + (float2(0.5 + (0.5 * _12280.x), 0.5 - (0.5 * _12280.y)) * _351._m24.xy);
                        float2 _12713 = _351._m22.xy * 0.5;
                        float4 _12726 = float4(_12305 + _12713, (_12305 + _351._m24.xy) - _12713);
                        float _26408;
                        do
                        {
                            int _12743 = int(_351._m25.z);
                            if (_12743 > 0)
                            {
                                float2 _12777 = _351._m22.xy * _351._m25.w;
                                float _12779 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12787 = 1.0 / float(_12743);
                                float _26406;
                                float _26407;
                                float2 _26409;
                                _26409 = float2(cos(_12779), sin(_12779));
                                _26407 = 0.0;
                                _26406 = 0.0;
                                for (int _26405 = 0; _26405 < _12743; )
                                {
                                    float _12798 = (float(_26405) + 0.5) * _12787;
                                    float2 _12802 = _26409 * sqrt(_12798);
                                    float _12805 = 1.0 - (0.5 * _12798);
                                    _26409 = float2((_26409.x * (-0.7373688220977783203125)) - (_26409.y * 0.675490319728851318359375), (_26409.x * 0.675490319728851318359375) + (_26409.y * (-0.7373688220977783203125)));
                                    _26407 += _12805;
                                    _26406 += (_12805 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12700 + (_12802 * _12777), _12726.xy, _12726.zw), _12287).xy, _12287));
                                    _26405++;
                                    continue;
                                }
                                _26408 = _26406 / _26407;
                                break;
                            }
                            float _26404;
                            do
                            {
                                int _12891 = int(_351._m22.z);
                                if (_12891 <= 0)
                                {
                                    _26404 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12700, _12726.xy, _12726.zw), _12287).xy, _12287);
                                    break;
                                }
                                float2 _12914 = (_12700 / _351._m22.xy) + float2(0.5);
                                float2 _12915 = floor(_12914);
                                float2 _12920 = _12914 - _12915;
                                float2 _12923 = _12915 - float2(0.5);
                                bool _12927 = _12891 == 1;
                                if (_12927)
                                {
                                    float2 _12930 = _12920 * 2.0;
                                    _12875[0] = float2(3.0) - _12930;
                                    _12875[1] = float2(1.0) + _12930;
                                    _12876[0] = ((float2(2.0) - _12920) / _12875[0]) - float2(1.0);
                                    _12876[1] = (_12920 / _12875[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12957 = _12920 * 3.0;
                                    _12875[0] = float2(4.0) - _12957;
                                    _12875[1] = float2(7.0);
                                    _12875[2] = float2(1.0) + _12957;
                                    _12876[0] = ((float2(3.0) - (_12920 * 2.0)) / _12875[0]) - float2(2.0);
                                    _12876[1] = (float2(3.0) + _12920) / _12875[1];
                                    _12876[2] = (_12920 / _12875[2]) + float2(2.0);
                                }
                                int _26708 = _12927 ? 2 : 3;
                                int _26394;
                                float _26397;
                                _26397 = 0.0;
                                _26394 = 0;
                                float _26403;
                                for (; _26394 < _26708; _26397 = _26403, _26394++)
                                {
                                    _26403 = _26397;
                                    for (int _26400 = 0; _26400 < _26708; )
                                    {
                                        _26403 += ((_12875[_26400].x * _12875[_26394].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12923 + float2(_12876[_26400].x, _12876[_26394].y)), _12726.xy, _12726.zw), _12287).xy, _12287));
                                        _26400++;
                                        continue;
                                    }
                                }
                                _26404 = _26397 * (_12927 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26408 = _26404;
                            break;
                        } while(false);
                        _26426 = _26408;
                        break;
                    } while(false);
                    _26489 = _12032 * _26426;
                }
                else
                {
                    _26489 = _12032;
                }
                float _5047 = dot(_24703, _12001);
                _5076 = _26244 + (((_25503 * fast::max(_5047, 0.0)) * _26489) + (_26489 * ((powr(fast::max(dot(_24703, fast::normalize(_12001 + _4782)), 0.0), _3388._m1.w) * _3388._m1.z) * step(0.0, _5047))));
            }
            _26242 = _26244;
        }
        else
        {
            _26242 = _26243;
        }
        _26241 = _26242;
    }
    else
    {
        float4 _25345;
        if (_4460)
        {
            float4 _25329;
            if (_24436.x > 0.0)
            {
                _25329 = _4874.sample(_3045, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25329 = float4(0.0);
            }
            float4 _25343;
            if (_24436.y > 0.0)
            {
                _25343 = _25329 + (_4874.sample(_3045, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25343 = _25329;
            }
            float4 _25344;
            if (_24436.z > 0.0)
            {
                _25344 = _25343 + (_4874.sample(_3045, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25344 = _25343;
            }
            _25345 = _25344;
        }
        else
        {
            _25345 = _4874.sample(_3045, _4456);
        }
        float _5099 = fast::clamp(_3388._m4.x * _25345.z, 0.0, 1.0);
        float _5107 = fast::clamp(_3388._m4.y * _25345.y, 0.04500000178813934326171875, 1.0);
        float _25494;
        float _25512;
        if (_25362 > 0.0)
        {
            _25512 = mix(_5099, _25436.y, _25362);
            _25494 = mix(_5107, fast::max(_25436.x, 0.04500000178813934326171875), _25362);
        }
        else
        {
            _25512 = _5099;
            _25494 = _5107;
        }
        float _5126 = _25494 * _25494;
        float3 _5131 = _25503 * (1.0 - _25512);
        float3 _5137 = mix(float3(0.039999999105930328369140625), _25503, float3(_25512));
        bool _5141 = _24588 > 0.0;
        float3 _25539;
        if (_5141)
        {
            float3 _5146 = dfdx(in.m_4076);
            float3 _5148 = dfdy(in.m_4076);
            float3 _5149 = cross(_5146, _5148);
            float3 _25540;
            if (dot(_5149, _5149) > 9.9999996826552253889678874634872e-21)
            {
                _25540 = fast::normalize((fast::normalize(_5149) * ((dot(_5149, _4782) < 0.0) ? (-1.0) : 1.0)) + (_24703 - _4547));
            }
            else
            {
                _25540 = _24703;
            }
            _25539 = _25540;
        }
        else
        {
            _25539 = _24703;
        }
        float _5175 = fast::max(dot(_25539, _4782), 9.9999997473787516355514526367188e-05);
        float _5184 = dot(_25539, _4775);
        float _5185 = fast::clamp(_5184, 0.0, 1.0);
        float _5190 = fast::clamp(dot(_25539, _4787), 0.0, 1.0);
        float _5195 = fast::clamp(dot(_4782, _4787), 0.0, 1.0);
        float _25543;
        float _25544;
        if (_5141)
        {
            _25544 = fast::max(_5175, 0.5);
            _25543 = fast::max(_5195, 0.5);
        }
        else
        {
            _25544 = _5175;
            _25543 = _5195;
        }
        float3 _13120 = float3(1.0) - _5137;
        float3 _13123 = _5137 + (_13120 * powr(1.0 - _25543, 5.0));
        float _13130 = _5126 * _5126;
        float _13135 = _13130 - 1.0;
        float _13137 = ((_5190 * _5190) * _13135) + 1.0;
        float _13157 = 1.0 - _13130;
        float _13161 = sqrt(((_25544 * _25544) * _13157) + _13130);
        float3 _5241 = (((((float3(1.0) - _13123) * _5131) * fast::clamp(dot(_24703, _4775), 0.0, 1.0)) + (((_13123 * ((_13130 / ((3.1415927410125732421875 * _13137) * _13137)) * (0.5 / fast::max((_5185 * _13161) + (_25544 * sqrt(((_5185 * _5185) * _13157) + _13130)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5185)) * _4837) * _25555;
        float3 _25672;
        if (_5141)
        {
            _25672 = _5241 + (((((_5131 * _4837) * _25555) * _24588) * fast::clamp(-_5184, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4782, _4775), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25672 = _5241;
        }
        bool _5276 = _351._m29.x > 0.5;
        float3 _25594;
        float2 _25618;
        float3 _25630;
        if (_5276)
        {
            float4 _13194 = _3144.sample(_3146, (((float2(_25544, _25494) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13253 = (_351._m29.z * _24703.x) - (_351._m29.w * _24703.z);
            float _13266 = (_351._m29.w * _24703.x) + (_351._m29.z * _24703.z);
            float _13284 = 1.09254801273345947265625 * _13253;
            spvUnsafeArray<float, 9> _22673 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24703.y, 0.48860299587249755859375 * _13266, 0.48860299587249755859375 * _13253, _13284 * _24703.y, (1.09254801273345947265625 * _24703.y) * _13266, 0.3153919875621795654296875 * (((3.0 * _13266) * _13266) - 1.0), _13284 * _13266, 0.546274006366729736328125 * ((_13253 * _13253) - (_24703.y * _24703.y)) });
            spvUnsafeArray<float, 9> _13198 = _22673;
            float3 _25576;
            _25576 = float3(0.0);
            for (int _25575 = 0; _25575 < 9; )
            {
                _25576 += (_3043.read(uint2((int2(496, 256) + int2(_25575, 0))), 0).xyz * _13198[_25575]);
                _25575++;
                continue;
            }
            float3 _5293 = reflect(-_4782, _25539);
            float _13379 = _5293.x;
            float _13384 = _5293.z;
            float2 _13416 = float2((precise::atan2((_351._m29.z * _13379) - (_351._m29.w * _13384), -((_351._m29.w * _13379) + (_351._m29.z * _13384))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5293.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13348 = _25494 * 5.0;
            int _13351 = min(int(_13348), 4);
            float2 _13437 = (_13416 * float2(_3100[_13351].zw)) - float2(0.5);
            float2 _13439 = floor(_13437);
            float2 _13442 = _13437 - _13439;
            int _13445 = int(_13439.x);
            int _13448 = int(_13439.y);
            int _25579;
            if (_13445 < 0)
            {
                _25579 = _13445 + _3100[_13351].z;
            }
            else
            {
                _25579 = _13445;
            }
            int _25580;
            if (_25579 >= _3100[_13351].z)
            {
                _25580 = _25579 - _3100[_13351].z;
            }
            else
            {
                _25580 = _25579;
            }
            int _13468 = _25580 + 1;
            int _26709 = (_13468 == _3100[_13351].z) ? 0 : _13468;
            int _13483 = min((_13448 + 1), (_3100[_13351].w - 1));
            int _13485 = max(_13448, 0);
            float3 _13538 = float3(_13442.x);
            int _13358 = _13351 + 1;
            float2 _13570 = (_13416 * float2(_3100[_13358].zw)) - float2(0.5);
            float2 _13572 = floor(_13570);
            float2 _13575 = _13570 - _13572;
            int _13578 = int(_13572.x);
            int _13581 = int(_13572.y);
            int _25586;
            if (_13578 < 0)
            {
                _25586 = _13578 + _3100[_13358].z;
            }
            else
            {
                _25586 = _13578;
            }
            int _25587;
            if (_25586 >= _3100[_13358].z)
            {
                _25587 = _25586 - _3100[_13358].z;
            }
            else
            {
                _25587 = _25586;
            }
            int _13601 = _25587 + 1;
            int _26710 = (_13601 == _3100[_13358].z) ? 0 : _13601;
            int _13616 = min((_13581 + 1), (_3100[_13358].w - 1));
            int _13618 = max(_13581, 0);
            float3 _13671 = float3(_13575.x);
            float3 _13373 = mix(mix(mix(_3043.read(uint2((_3100[_13351].xy + int2(_25580, _13485))), 0).xyz, _3043.read(uint2((_3100[_13351].xy + int2(_26709, _13485))), 0).xyz, _13538), mix(_3043.read(uint2((_3100[_13351].xy + int2(_25580, _13483))), 0).xyz, _3043.read(uint2((_3100[_13351].xy + int2(_26709, _13483))), 0).xyz, _13538), float3(_13442.y)), mix(mix(_3043.read(uint2((_3100[_13358].xy + int2(_25587, _13618))), 0).xyz, _3043.read(uint2((_3100[_13358].xy + int2(_26710, _13618))), 0).xyz, _13671), mix(_3043.read(uint2((_3100[_13358].xy + int2(_25587, _13616))), 0).xyz, _3043.read(uint2((_3100[_13358].xy + int2(_26710, _13616))), 0).xyz, _13671), float3(_13575.y)), float3(_13348 - float(_13351))) * _351._m29.y;
            _25630 = fast::max(_25576, float3(0.0)) * _351._m29.y;
            _25618 = _13194.xy;
            _25594 = _13373;
        }
        else
        {
            float4 _13689 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25494) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13691 = _13689.x;
            float3 _13726 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24703.y * 0.5) + 0.5)) * _351._m8.w;
            _25630 = _13726;
            _25618 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13691 * _13691, exp2((-9.27999973297119140625) * _25544)) * _13691) + _13689.y)) + _13689.zw;
            _25594 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4782, _25539).y * 0.5) + 0.5)) * _351._m8.w, _13726, float3(_25494));
        }
        bool _5325;
        if (_4841)
        {
            _5325 = _351._m33.z > 0.5;
        }
        else
        {
            _5325 = _4841;
        }
        float3 _25639;
        if (_5325)
        {
            float3 _25615;
            do
            {
                float _13805 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4793, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25494));
                if (_13805 <= 0.0)
                {
                    _25615 = _25594;
                    break;
                }
                float4 _13830 = _351._m30 * float4(in.m_4076 + ((_24703 - (_351._m31.xyz * dot(_24703, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13843 = ((float2(_13830.x, -_13830.y) / float2(_13830.w)) * 0.5) + float2(0.5);
                float _13847 = _351._m32.z * _25494;
                float3 _25613;
                float _25614;
                _25614 = 0.0;
                _25613 = float3(0.0);
                for (int _25612 = 0; _25612 < 12; )
                {
                    float _13854 = float(_25612);
                    float _13862 = _13854 * 2.3999631404876708984375;
                    float2 _13874 = _13843 + (float2(cos(_13862) * _351._m33.y, sin(_13862)) * (sqrt((_13854 + 0.5) * 0.083333335816860198974609375) * _13847));
                    float2 _13879 = fast::min(_13874, float2(1.0) - _13874);
                    float _13885 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13879.x, _13879.y));
                    float4 _13893 = _4389.sample(_3045, fast::clamp(_13874, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13895 = _13893.xyz;
                    _25614 += (_13893.w * _13885);
                    _25613 += ((_13895 / (float3(1.0) - fast::min(_13895, float3(0.99500000476837158203125)))) * _13885);
                    _25612++;
                    continue;
                }
                _25615 = mix(_25594, (_25613 * float3(0.083333335816860198974609375)) + (_25594 * (1.0 - (_25614 * 0.083333335816860198974609375))), float3(_13805));
                break;
            } while(false);
            _25639 = _25615;
        }
        else
        {
            _25639 = _25594;
        }
        float3 _5345 = (_5137 * _25618.x) + float3(_25618.y);
        float3 _5350 = (float3(1.0) - _5345) * _5131;
        float3 _5361 = _25672 + (((_5350 * _25630) + (_5345 * _25639)) * _25658);
        float3 _26167;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25680;
            if (_351._m34.y > 0.5)
            {
                int _14051 = int(_351._m34.y);
                int _14054 = int(_351._m34.x);
                float3 _25679;
                _25679 = _25630;
                float3 _26552;
                for (int _25678 = 0; _25678 < _14051; _25679 = _26552, _25678++)
                {
                    int _14066 = 8 * (_14054 + _25678);
                    float4 _14275 = as_type<float4>(_1794._m0[_14066 + 3]);
                    float4 _14319 = as_type<float4>(_1794._m0[_14066]);
                    float4 _14325 = as_type<float4>(_1794._m0[_14066 + 1]);
                    float4 _14331 = as_type<float4>(_1794._m0[_14066 + 2]);
                    float3 _14293 = _14319.xyz;
                    float _14297 = _14319.w;
                    float3 _14300 = _14325.xyz;
                    float _14304 = _14325.w;
                    float3 _14307 = _14331.xyz;
                    float _14311 = _14331.w;
                    float3 _14313 = float3(dot(_14293, in.m_4076) + _14297, dot(_14300, in.m_4076) + _14304, dot(_14307, in.m_4076) + _14311);
                    float3 _14075 = _14275.xyz;
                    float _14077 = _14275.w;
                    float _26209;
                    do
                    {
                        float3 _14343 = _14075 - abs(_14313);
                        float _14351 = fast::min(_14343.x, fast::min(_14343.y, _14343.z));
                        if (_14351 <= 0.0)
                        {
                            _26209 = 0.0;
                            break;
                        }
                        if (_14077 <= 0.0)
                        {
                            _26209 = 1.0;
                            break;
                        }
                        float _14363 = fast::min(_14351 / _14077, 1.0);
                        _26209 = (_14363 * _14363) * (3.0 - (2.0 * _14363));
                        break;
                    } while(false);
                    if (_26209 <= 0.0)
                    {
                        _26552 = _25679;
                        continue;
                    }
                    float3 _14086 = as_type<float4>(_1794._m0[_14066 + 4]).xyz;
                    float4 _14384 = as_type<float4>(_1794._m0[_14066 + 5]);
                    int _14390 = int(((device uint*)&_1794._m0[_14066 + 6])[0u]);
                    float _14400 = dot(_14293, _24703);
                    float _14406 = dot(_14300, _24703);
                    float _14412 = dot(_14307, _24703);
                    float3 _14413 = float3(_14400, _14406, _14412);
                    float3 _14106 = (in.m_4076 + (_24703 * _14384.x)) + (_4782 * _14384.y);
                    float3 _14125 = fast::clamp((((float3(dot(_14293, _14106) + _14297, dot(_14300, _14106) + _14304, dot(_14307, _14106) + _14311) + _14075) / fast::max(_14075 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14086) - float3(0.5), float3(0.0), _14086 - float3(1.0));
                    int3 _14127 = int3(_14086);
                    int3 _14134 = min(int3(_14125), max((_14127 - int3(2)), int3(0)));
                    float3 _14138 = _14125 - float3(_14134);
                    float _14493 = 0.48860299587249755859375 * _14406;
                    float _14496 = 0.48860299587249755859375 * _14412;
                    float _14499 = 0.48860299587249755859375 * _14400;
                    float _14504 = 1.09254801273345947265625 * _14400;
                    float _14507 = _14504 * _14406;
                    float _14513 = (1.09254801273345947265625 * _14406) * _14412;
                    float _14521 = 0.3153919875621795654296875 * (((3.0 * _14412) * _14412) - 1.0);
                    float _14527 = _14504 * _14412;
                    float _14541 = 0.546274006366729736328125 * ((_14400 * _14400) - (_14406 * _14406));
                    int3 _14560 = _14127 - int3(1);
                    int3 _14561 = min(_14134, _14560);
                    int _14566 = _14127.x;
                    int _14570 = _14127.y;
                    int _14578 = _14390 + ((_14561.x + (_14566 * (_14561.y + (_14570 * _14561.z)))) * 4);
                    float3 _14581 = float3(1.0) - _14138;
                    float3 _14599 = (((((float3(_14561) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _14609 = dot(_14599 * rsqrt(fast::max(dot(_14599, _14599), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    float _14612 = _14581.x;
                    float _14614 = _14581.y;
                    float _14615 = _14612 * _14614;
                    float _14617 = _14581.z;
                    int _14641 = _14578 + 3;
                    float _14627 = ((_14615 * _14617) * ((0.25 * (_14609 * _14609)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14641])[1u])).y > 0.5);
                    int _14671 = _14578 + 1;
                    int _14675 = _14578 + 2;
                    float2 _14687 = float2(as_type<half2>(_1794._m0[_14578].y));
                    float2 _14696 = float2(as_type<half2>(_1794._m0[_14671].x));
                    float2 _14705 = float2(as_type<half2>(_1794._m0[_14671].w));
                    float2 _14714 = float2(as_type<half2>(_1794._m0[_14675].z));
                    float3 _14802 = (((((((float3(float2(as_type<half2>(_1794._m0[_14578].x)), _14687.x) * 0.2820949852466583251953125) + (float3(_14687.y, float2(as_type<half2>(_1794._m0[_14578].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_14578].w)), _14696.x) * _14496)) + (float3(_14696.y, float2(as_type<half2>(_1794._m0[_14671].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_14671].z)), _14705.x) * _14507)) + (float3(_14705.y, float2(as_type<half2>(_1794._m0[_14675].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_14675].y)), _14714.x) * _14521)) + (float3(_14714.y, float2(as_type<half2>(_1794._m0[_14675].w))) * _14527);
                    int3 _14830 = min((_14134 + int3(1, 0, 0)), _14560);
                    int _14847 = _14390 + ((_14830.x + (_14566 * (_14830.y + (_14570 * _14830.z)))) * 4);
                    float3 _14868 = (((((float3(_14830) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _14878 = dot(_14868 * rsqrt(fast::max(dot(_14868, _14868), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    float _14884 = _14138.x * _14614;
                    int _14910 = _14847 + 3;
                    float _14896 = ((_14884 * _14617) * ((0.25 * (_14878 * _14878)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_14910])[1u])).y > 0.5);
                    int _14940 = _14847 + 1;
                    int _14944 = _14847 + 2;
                    float2 _14956 = float2(as_type<half2>(_1794._m0[_14847].y));
                    float2 _14965 = float2(as_type<half2>(_1794._m0[_14940].x));
                    float2 _14974 = float2(as_type<half2>(_1794._m0[_14940].w));
                    float2 _14983 = float2(as_type<half2>(_1794._m0[_14944].z));
                    float3 _15071 = (((((((float3(float2(as_type<half2>(_1794._m0[_14847].x)), _14956.x) * 0.2820949852466583251953125) + (float3(_14956.y, float2(as_type<half2>(_1794._m0[_14847].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_14847].w)), _14965.x) * _14496)) + (float3(_14965.y, float2(as_type<half2>(_1794._m0[_14940].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_14940].z)), _14974.x) * _14507)) + (float3(_14974.y, float2(as_type<half2>(_1794._m0[_14944].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_14944].y)), _14983.x) * _14521)) + (float3(_14983.y, float2(as_type<half2>(_1794._m0[_14944].w))) * _14527);
                    int3 _15099 = min((_14134 + int3(0, 1, 0)), _14560);
                    int _15116 = _14390 + ((_15099.x + (_14566 * (_15099.y + (_14570 * _15099.z)))) * 4);
                    float3 _15137 = (((((float3(_15099) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _15147 = dot(_15137 * rsqrt(fast::max(dot(_15137, _15137), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    float _15153 = _14612 * _14138.y;
                    int _15179 = _15116 + 3;
                    float _15165 = ((_15153 * _14617) * ((0.25 * (_15147 * _15147)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15179])[1u])).y > 0.5);
                    int _15209 = _15116 + 1;
                    int _15213 = _15116 + 2;
                    float2 _15225 = float2(as_type<half2>(_1794._m0[_15116].y));
                    float2 _15234 = float2(as_type<half2>(_1794._m0[_15209].x));
                    float2 _15243 = float2(as_type<half2>(_1794._m0[_15209].w));
                    float2 _15252 = float2(as_type<half2>(_1794._m0[_15213].z));
                    float3 _15340 = (((((((float3(float2(as_type<half2>(_1794._m0[_15116].x)), _15225.x) * 0.2820949852466583251953125) + (float3(_15225.y, float2(as_type<half2>(_1794._m0[_15116].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_15116].w)), _15234.x) * _14496)) + (float3(_15234.y, float2(as_type<half2>(_1794._m0[_15209].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_15209].z)), _15243.x) * _14507)) + (float3(_15243.y, float2(as_type<half2>(_1794._m0[_15213].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_15213].y)), _15252.x) * _14521)) + (float3(_15252.y, float2(as_type<half2>(_1794._m0[_15213].w))) * _14527);
                    int3 _15368 = min((_14134 + int3(1, 1, 0)), _14560);
                    int _15385 = _14390 + ((_15368.x + (_14566 * (_15368.y + (_14570 * _15368.z)))) * 4);
                    float3 _15406 = (((((float3(_15368) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _15416 = dot(_15406 * rsqrt(fast::max(dot(_15406, _15406), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    float _15422 = _14138.x * _14138.y;
                    int _15448 = _15385 + 3;
                    float _15434 = ((_15422 * _14617) * ((0.25 * (_15416 * _15416)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15448])[1u])).y > 0.5);
                    int _15478 = _15385 + 1;
                    int _15482 = _15385 + 2;
                    float2 _15494 = float2(as_type<half2>(_1794._m0[_15385].y));
                    float2 _15503 = float2(as_type<half2>(_1794._m0[_15478].x));
                    float2 _15512 = float2(as_type<half2>(_1794._m0[_15478].w));
                    float2 _15521 = float2(as_type<half2>(_1794._m0[_15482].z));
                    float3 _15609 = (((((((float3(float2(as_type<half2>(_1794._m0[_15385].x)), _15494.x) * 0.2820949852466583251953125) + (float3(_15494.y, float2(as_type<half2>(_1794._m0[_15385].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_15385].w)), _15503.x) * _14496)) + (float3(_15503.y, float2(as_type<half2>(_1794._m0[_15478].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_15478].z)), _15512.x) * _14507)) + (float3(_15512.y, float2(as_type<half2>(_1794._m0[_15482].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_15482].y)), _15521.x) * _14521)) + (float3(_15521.y, float2(as_type<half2>(_1794._m0[_15482].w))) * _14527);
                    int3 _15637 = min((_14134 + int3(0, 0, 1)), _14560);
                    int _15654 = _14390 + ((_15637.x + (_14566 * (_15637.y + (_14570 * _15637.z)))) * 4);
                    float3 _15675 = (((((float3(_15637) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _15685 = dot(_15675 * rsqrt(fast::max(dot(_15675, _15675), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    int _15717 = _15654 + 3;
                    float _15703 = ((_14615 * _14138.z) * ((0.25 * (_15685 * _15685)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15717])[1u])).y > 0.5);
                    int _15747 = _15654 + 1;
                    int _15751 = _15654 + 2;
                    float2 _15763 = float2(as_type<half2>(_1794._m0[_15654].y));
                    float2 _15772 = float2(as_type<half2>(_1794._m0[_15747].x));
                    float2 _15781 = float2(as_type<half2>(_1794._m0[_15747].w));
                    float2 _15790 = float2(as_type<half2>(_1794._m0[_15751].z));
                    float3 _15878 = (((((((float3(float2(as_type<half2>(_1794._m0[_15654].x)), _15763.x) * 0.2820949852466583251953125) + (float3(_15763.y, float2(as_type<half2>(_1794._m0[_15654].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_15654].w)), _15772.x) * _14496)) + (float3(_15772.y, float2(as_type<half2>(_1794._m0[_15747].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_15747].z)), _15781.x) * _14507)) + (float3(_15781.y, float2(as_type<half2>(_1794._m0[_15751].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_15751].y)), _15790.x) * _14521)) + (float3(_15790.y, float2(as_type<half2>(_1794._m0[_15751].w))) * _14527);
                    float4 _14205 = (((float4((_14802 + (float3(float2(as_type<half2>(_1794._m0[_14641].x)), float2(as_type<half2>(_1794._m0[_14641].y)).x) * _14541)) * _14627, _14627) + float4((_15071 + (float3(float2(as_type<half2>(_1794._m0[_14910].x)), float2(as_type<half2>(_1794._m0[_14910].y)).x) * _14541)) * _14896, _14896)) + float4((_15340 + (float3(float2(as_type<half2>(_1794._m0[_15179].x)), float2(as_type<half2>(_1794._m0[_15179].y)).x) * _14541)) * _15165, _15165)) + float4((_15609 + (float3(float2(as_type<half2>(_1794._m0[_15448].x)), float2(as_type<half2>(_1794._m0[_15448].y)).x) * _14541)) * _15434, _15434)) + float4((_15878 + (float3(float2(as_type<half2>(_1794._m0[_15717].x)), float2(as_type<half2>(_1794._m0[_15717].y)).x) * _14541)) * _15703, _15703);
                    int3 _15906 = min((_14134 + int3(1, 0, 1)), _14560);
                    int _15923 = _14390 + ((_15906.x + (_14566 * (_15906.y + (_14570 * _15906.z)))) * 4);
                    float3 _15944 = (((((float3(_15906) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _15954 = dot(_15944 * rsqrt(fast::max(dot(_15944, _15944), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    int _15986 = _15923 + 3;
                    float _15972 = ((_14884 * _14138.z) * ((0.25 * (_15954 * _15954)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_15986])[1u])).y > 0.5);
                    int _16016 = _15923 + 1;
                    int _16020 = _15923 + 2;
                    float2 _16032 = float2(as_type<half2>(_1794._m0[_15923].y));
                    float2 _16041 = float2(as_type<half2>(_1794._m0[_16016].x));
                    float2 _16050 = float2(as_type<half2>(_1794._m0[_16016].w));
                    float2 _16059 = float2(as_type<half2>(_1794._m0[_16020].z));
                    float3 _16147 = (((((((float3(float2(as_type<half2>(_1794._m0[_15923].x)), _16032.x) * 0.2820949852466583251953125) + (float3(_16032.y, float2(as_type<half2>(_1794._m0[_15923].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_15923].w)), _16041.x) * _14496)) + (float3(_16041.y, float2(as_type<half2>(_1794._m0[_16016].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_16016].z)), _16050.x) * _14507)) + (float3(_16050.y, float2(as_type<half2>(_1794._m0[_16020].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_16020].y)), _16059.x) * _14521)) + (float3(_16059.y, float2(as_type<half2>(_1794._m0[_16020].w))) * _14527);
                    int3 _16175 = min((_14134 + int3(0, 1, 1)), _14560);
                    int _16192 = _14390 + ((_16175.x + (_14566 * (_16175.y + (_14570 * _16175.z)))) * 4);
                    float3 _16213 = (((((float3(_16175) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _16223 = dot(_16213 * rsqrt(fast::max(dot(_16213, _16213), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    int _16255 = _16192 + 3;
                    float _16241 = ((_15153 * _14138.z) * ((0.25 * (_16223 * _16223)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16255])[1u])).y > 0.5);
                    int _16285 = _16192 + 1;
                    int _16289 = _16192 + 2;
                    float2 _16301 = float2(as_type<half2>(_1794._m0[_16192].y));
                    float2 _16310 = float2(as_type<half2>(_1794._m0[_16285].x));
                    float2 _16319 = float2(as_type<half2>(_1794._m0[_16285].w));
                    float2 _16328 = float2(as_type<half2>(_1794._m0[_16289].z));
                    float3 _16416 = (((((((float3(float2(as_type<half2>(_1794._m0[_16192].x)), _16301.x) * 0.2820949852466583251953125) + (float3(_16301.y, float2(as_type<half2>(_1794._m0[_16192].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_16192].w)), _16310.x) * _14496)) + (float3(_16310.y, float2(as_type<half2>(_1794._m0[_16285].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_16285].z)), _16319.x) * _14507)) + (float3(_16319.y, float2(as_type<half2>(_1794._m0[_16289].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_16289].y)), _16328.x) * _14521)) + (float3(_16328.y, float2(as_type<half2>(_1794._m0[_16289].w))) * _14527);
                    int3 _16444 = min((_14134 + int3(1)), _14560);
                    int _16461 = _14390 + ((_16444.x + (_14566 * (_16444.y + (_14570 * _16444.z)))) * 4);
                    float3 _16482 = (((((float3(_16444) + float3(0.5)) / _14086) * _14075) * 2.0) - _14075) - _14313;
                    float _16492 = dot(_16482 * rsqrt(fast::max(dot(_16482, _16482), 1.0000000133514319600180897396058e-10)), _14413) + 1.0;
                    int _16524 = _16461 + 3;
                    float _16510 = ((_15422 * _14138.z) * ((0.25 * (_16492 * _16492)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_16524])[1u])).y > 0.5);
                    int _16554 = _16461 + 1;
                    int _16558 = _16461 + 2;
                    float2 _16570 = float2(as_type<half2>(_1794._m0[_16461].y));
                    float2 _16579 = float2(as_type<half2>(_1794._m0[_16554].x));
                    float2 _16588 = float2(as_type<half2>(_1794._m0[_16554].w));
                    float2 _16597 = float2(as_type<half2>(_1794._m0[_16558].z));
                    float3 _16685 = (((((((float3(float2(as_type<half2>(_1794._m0[_16461].x)), _16570.x) * 0.2820949852466583251953125) + (float3(_16570.y, float2(as_type<half2>(_1794._m0[_16461].z))) * _14493)) + (float3(float2(as_type<half2>(_1794._m0[_16461].w)), _16579.x) * _14496)) + (float3(_16579.y, float2(as_type<half2>(_1794._m0[_16554].y))) * _14499)) + (float3(float2(as_type<half2>(_1794._m0[_16554].z)), _16588.x) * _14507)) + (float3(_16588.y, float2(as_type<half2>(_1794._m0[_16558].x))) * _14513)) + (float3(float2(as_type<half2>(_1794._m0[_16558].y)), _16597.x) * _14521)) + (float3(_16597.y, float2(as_type<half2>(_1794._m0[_16558].w))) * _14527);
                    float4 _14244 = ((_14205 + float4((_16147 + (float3(float2(as_type<half2>(_1794._m0[_15986].x)), float2(as_type<half2>(_1794._m0[_15986].y)).x) * _14541)) * _15972, _15972)) + float4((_16416 + (float3(float2(as_type<half2>(_1794._m0[_16255].x)), float2(as_type<half2>(_1794._m0[_16255].y)).x) * _14541)) * _16241, _16241)) + float4((_16685 + (float3(float2(as_type<half2>(_1794._m0[_16524].x)), float2(as_type<half2>(_1794._m0[_16524].y)).x) * _14541)) * _16510, _16510);
                    float _14248 = _14244.w;
                    float3 _26553;
                    if (_14248 > 9.9999997473787516355514526367188e-06)
                    {
                        _26553 = mix(_25679, (fast::max(_14244.xyz, float3(0.0)) / float3(_14248)) * _14384.z, float3(_26209));
                    }
                    else
                    {
                        _26553 = _25679;
                    }
                    _26552 = _26553;
                }
                _25680 = _25679;
            }
            else
            {
                _25680 = _25630;
            }
            float3 _25908;
            if (_351._m34.x > 0.5)
            {
                float3 _25717;
                if (_5276)
                {
                    float3 _5406 = reflect(-_4782, _25539);
                    float _16750 = _5406.x;
                    float _16755 = _5406.z;
                    float2 _16787 = float2((precise::atan2((_351._m29.z * _16750) - (_351._m29.w * _16755), -((_351._m29.w * _16750) + (_351._m29.z * _16755))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5406.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16719 = _25494 * 5.0;
                    int _16722 = min(int(_16719), 4);
                    float2 _16808 = (_16787 * float2(_3100[_16722].zw)) - float2(0.5);
                    float2 _16810 = floor(_16808);
                    float2 _16813 = _16808 - _16810;
                    int _16816 = int(_16810.x);
                    int _16819 = int(_16810.y);
                    int _25703;
                    if (_16816 < 0)
                    {
                        _25703 = _16816 + _3100[_16722].z;
                    }
                    else
                    {
                        _25703 = _16816;
                    }
                    int _25704;
                    if (_25703 >= _3100[_16722].z)
                    {
                        _25704 = _25703 - _3100[_16722].z;
                    }
                    else
                    {
                        _25704 = _25703;
                    }
                    int _16839 = _25704 + 1;
                    int _26711 = (_16839 == _3100[_16722].z) ? 0 : _16839;
                    int _16854 = min((_16819 + 1), (_3100[_16722].w - 1));
                    int _16856 = max(_16819, 0);
                    float3 _16909 = float3(_16813.x);
                    int _16729 = _16722 + 1;
                    float2 _16941 = (_16787 * float2(_3100[_16729].zw)) - float2(0.5);
                    float2 _16943 = floor(_16941);
                    float2 _16946 = _16941 - _16943;
                    int _16949 = int(_16943.x);
                    int _16952 = int(_16943.y);
                    int _25710;
                    if (_16949 < 0)
                    {
                        _25710 = _16949 + _3100[_16729].z;
                    }
                    else
                    {
                        _25710 = _16949;
                    }
                    int _25711;
                    if (_25710 >= _3100[_16729].z)
                    {
                        _25711 = _25710 - _3100[_16729].z;
                    }
                    else
                    {
                        _25711 = _25710;
                    }
                    int _16972 = _25711 + 1;
                    int _26712 = (_16972 == _3100[_16729].z) ? 0 : _16972;
                    int _16987 = min((_16952 + 1), (_3100[_16729].w - 1));
                    int _16989 = max(_16952, 0);
                    float3 _17042 = float3(_16946.x);
                    float3 _16744 = mix(mix(mix(_3043.read(uint2((_3100[_16722].xy + int2(_25704, _16856))), 0).xyz, _3043.read(uint2((_3100[_16722].xy + int2(_26711, _16856))), 0).xyz, _16909), mix(_3043.read(uint2((_3100[_16722].xy + int2(_25704, _16854))), 0).xyz, _3043.read(uint2((_3100[_16722].xy + int2(_26711, _16854))), 0).xyz, _16909), float3(_16813.y)), mix(mix(_3043.read(uint2((_3100[_16729].xy + int2(_25711, _16989))), 0).xyz, _3043.read(uint2((_3100[_16729].xy + int2(_26712, _16989))), 0).xyz, _17042), mix(_3043.read(uint2((_3100[_16729].xy + int2(_25711, _16987))), 0).xyz, _3043.read(uint2((_3100[_16729].xy + int2(_26712, _16987))), 0).xyz, _17042), float3(_16946.y)), float3(_16719 - float(_16722))) * _351._m29.y;
                    _25717 = _16744;
                }
                else
                {
                    _25717 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4782, _25539).y * 0.5) + 0.5)) * _351._m8.w, _25630, float3(_25494));
                }
                float3 _5426 = reflect(-_4782, _25539);
                int _17108 = int(_351._m34.x);
                float _25733;
                float3 _25799;
                _25799 = float3(0.0);
                _25733 = 0.0;
                float _26566;
                float3 _26567;
                for (int _25732 = 0; _25732 < _17108; _25799 = _26567, _25733 = _26566, _25732++)
                {
                    if (_25733 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17120 = _25732 * 8;
                    float4 _17235 = as_type<float4>(_1794._m0[_17120]);
                    float4 _17241 = as_type<float4>(_1794._m0[_17120 + 1]);
                    float4 _17247 = as_type<float4>(_1794._m0[_17120 + 2]);
                    float3 _17209 = _17235.xyz;
                    float3 _17216 = _17241.xyz;
                    float3 _17223 = _17247.xyz;
                    float3 _17229 = float3(dot(_17209, in.m_4076) + _17235.w, dot(_17216, in.m_4076) + _17241.w, dot(_17223, in.m_4076) + _17247.w);
                    float4 _17253 = as_type<float4>(_1794._m0[_17120 + 3]);
                    float _17131 = _17253.w;
                    float _25734;
                    do
                    {
                        float3 _17265 = _17253.xyz - abs(_17229);
                        float _17273 = fast::min(_17265.x, fast::min(_17265.y, _17265.z));
                        if (_17273 <= 0.0)
                        {
                            _25734 = 0.0;
                            break;
                        }
                        if (_17131 <= 0.0)
                        {
                            _25734 = 1.0;
                            break;
                        }
                        float _17285 = fast::min(_17273 / _17131, 1.0);
                        _25734 = (_17285 * _17285) * (3.0 - (2.0 * _17285));
                        break;
                    } while(false);
                    if (_25734 <= 0.0)
                    {
                        _26567 = _25799;
                        _26566 = _25733;
                        continue;
                    }
                    float4 _17300 = as_type<float4>(_1794._m0[_17120 + 4]);
                    float4 _17306 = as_type<float4>(_1794._m0[_17120 + 5]);
                    float3 _17329 = float3(dot(_17209, _5426), dot(_17216, _5426), dot(_17223, _5426));
                    float3 _25736;
                    if (_17300.w > 0.5)
                    {
                        float3 _17153 = _17300.xyz;
                        float3 _17359 = -_17153;
                        float3 _17361 = fast::clamp(_17229, _17359, _17153);
                        float3 _17371 = step(float3(9.9999999747524270787835121154785e-07), abs(_17329));
                        float3 _17381 = mix(float3(1000000015047466219876688855040.0), (mix(_17359, _17153, step(float3(0.0), _17329)) - _17361) / mix(float3(9.9999999747524270787835121154785e-07), _17329, _17371), _17371);
                        float3 _17397 = (_17361 + (_17329 * fast::max(fast::min(_17381.x, fast::min(_17381.y, _17381.z)), 0.0))) - _17306.xyz;
                        float3 _25735;
                        if (dot(_17397, _17397) > 9.9999999600419720025001879548654e-13)
                        {
                            _25735 = fast::normalize(_17397);
                        }
                        else
                        {
                            _25735 = _17329;
                        }
                        _25736 = _25735;
                    }
                    else
                    {
                        _25736 = _17329;
                    }
                    int _17414 = int(((device uint*)&_1794._m0[_17120 + 6])[0u]);
                    float2 _17464 = float2((precise::atan2(_25736.x, -_25736.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25736.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17430 = _25494 * 5.0;
                    int _17433 = min(int(_17430), 4);
                    int _17504 = _17414 + _1865[_17433].x;
                    float2 _17511 = (_17464 * float2(_1865[_17433].yz)) - float2(0.5);
                    float2 _17513 = floor(_17511);
                    float2 _17516 = _17511 - _17513;
                    int _17519 = int(_17513.x);
                    int _17522 = int(_17513.y);
                    int _25737;
                    if (_17519 < 0)
                    {
                        _25737 = _17519 + _1865[_17433].y;
                    }
                    else
                    {
                        _25737 = _17519;
                    }
                    int _25738;
                    if (_25737 >= _1865[_17433].y)
                    {
                        _25738 = _25737 - _1865[_17433].y;
                    }
                    else
                    {
                        _25738 = _25737;
                    }
                    int _17542 = _25738 + 1;
                    int _26713 = (_17542 == _1865[_17433].y) ? 0 : _17542;
                    int _17610 = _17504 + (max(_17522, 0) * _1865[_17433].y);
                    int _17612 = _17610 + _25738;
                    int _17614 = _17612 >> 1;
                    uint2 _25744;
                    if ((_17612 & 1) == 0)
                    {
                        _25744 = _1794._m0[_17614].xy;
                    }
                    else
                    {
                        _25744 = _1794._m0[_17614].zw;
                    }
                    int _17650 = _17610 + _26713;
                    int _17652 = _17650 >> 1;
                    uint2 _25746;
                    if ((_17650 & 1) == 0)
                    {
                        _25746 = _1794._m0[_17652].xy;
                    }
                    else
                    {
                        _25746 = _1794._m0[_17652].zw;
                    }
                    int _17686 = _17504 + (min((_17522 + 1), (_1865[_17433].z - 1)) * _1865[_17433].y);
                    int _17688 = _17686 + _25738;
                    int _17690 = _17688 >> 1;
                    uint2 _25749;
                    if ((_17688 & 1) == 0)
                    {
                        _25749 = _1794._m0[_17690].xy;
                    }
                    else
                    {
                        _25749 = _1794._m0[_17690].zw;
                    }
                    int _17726 = _17686 + _26713;
                    int _17728 = _17726 >> 1;
                    uint2 _25750;
                    if ((_17726 & 1) == 0)
                    {
                        _25750 = _1794._m0[_17728].xy;
                    }
                    else
                    {
                        _25750 = _1794._m0[_17728].zw;
                    }
                    float3 _17588 = float3(_17516.x);
                    int _17439 = _17433 + 1;
                    int _17791 = _17414 + _1865[_17439].x;
                    float2 _17798 = (_17464 * float2(_1865[_17439].yz)) - float2(0.5);
                    float2 _17800 = floor(_17798);
                    float2 _17803 = _17798 - _17800;
                    int _17806 = int(_17800.x);
                    int _17809 = int(_17800.y);
                    int _25751;
                    if (_17806 < 0)
                    {
                        _25751 = _17806 + _1865[_17439].y;
                    }
                    else
                    {
                        _25751 = _17806;
                    }
                    int _25752;
                    if (_25751 >= _1865[_17439].y)
                    {
                        _25752 = _25751 - _1865[_17439].y;
                    }
                    else
                    {
                        _25752 = _25751;
                    }
                    int _17829 = _25752 + 1;
                    int _26714 = (_17829 == _1865[_17439].y) ? 0 : _17829;
                    int _17897 = _17791 + (max(_17809, 0) * _1865[_17439].y);
                    int _17899 = _17897 + _25752;
                    int _17901 = _17899 >> 1;
                    uint2 _25758;
                    if ((_17899 & 1) == 0)
                    {
                        _25758 = _1794._m0[_17901].xy;
                    }
                    else
                    {
                        _25758 = _1794._m0[_17901].zw;
                    }
                    int _17937 = _17897 + _26714;
                    int _17939 = _17937 >> 1;
                    uint2 _25760;
                    if ((_17937 & 1) == 0)
                    {
                        _25760 = _1794._m0[_17939].xy;
                    }
                    else
                    {
                        _25760 = _1794._m0[_17939].zw;
                    }
                    int _17973 = _17791 + (min((_17809 + 1), (_1865[_17439].z - 1)) * _1865[_17439].y);
                    int _17975 = _17973 + _25752;
                    int _17977 = _17975 >> 1;
                    uint2 _25763;
                    if ((_17975 & 1) == 0)
                    {
                        _25763 = _1794._m0[_17977].xy;
                    }
                    else
                    {
                        _25763 = _1794._m0[_17977].zw;
                    }
                    int _18013 = _17973 + _26714;
                    int _18015 = _18013 >> 1;
                    uint2 _25764;
                    if ((_18013 & 1) == 0)
                    {
                        _25764 = _1794._m0[_18015].xy;
                    }
                    else
                    {
                        _25764 = _1794._m0[_18015].zw;
                    }
                    float3 _17875 = float3(_17803.x);
                    float3 _17169 = mix(mix(mix(float3(float2(as_type<half2>(_25744.x)), float2(as_type<half2>(_25744.y)).x), float3(float2(as_type<half2>(_25746.x)), float2(as_type<half2>(_25746.y)).x), _17588), mix(float3(float2(as_type<half2>(_25749.x)), float2(as_type<half2>(_25749.y)).x), float3(float2(as_type<half2>(_25750.x)), float2(as_type<half2>(_25750.y)).x), _17588), float3(_17516.y)), mix(mix(float3(float2(as_type<half2>(_25758.x)), float2(as_type<half2>(_25758.y)).x), float3(float2(as_type<half2>(_25760.x)), float2(as_type<half2>(_25760.y)).x), _17875), mix(float3(float2(as_type<half2>(_25763.x)), float2(as_type<half2>(_25763.y)).x), float3(float2(as_type<half2>(_25764.x)), float2(as_type<half2>(_25764.y)).x), _17875), float3(_17803.y)), float3(_17430 - float(_17433))) * _17306.w;
                    float _17173 = _25734 * (1.0 - _25733);
                    _26567 = _25799 + (_17169 * _17173);
                    _26566 = _25733 + _17173;
                }
                float3 _17191 = _25799 + (_25717 * (1.0 - _25733));
                bool _5443;
                if (_4841)
                {
                    _5443 = _351._m33.z > 0.5;
                }
                else
                {
                    _5443 = _4841;
                }
                float3 _25909;
                if (_5443)
                {
                    float3 _25875;
                    do
                    {
                        float _18100 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4076) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4793, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25494));
                        if (_18100 <= 0.0)
                        {
                            _25875 = _17191;
                            break;
                        }
                        float4 _18125 = _351._m30 * float4(in.m_4076 + ((_24703 - (_351._m31.xyz * dot(_24703, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18138 = ((float2(_18125.x, -_18125.y) / float2(_18125.w)) * 0.5) + float2(0.5);
                        float _18142 = _351._m32.z * _25494;
                        float3 _25873;
                        float _25874;
                        _25874 = 0.0;
                        _25873 = float3(0.0);
                        for (int _25872 = 0; _25872 < 12; )
                        {
                            float _18149 = float(_25872);
                            float _18157 = _18149 * 2.3999631404876708984375;
                            float2 _18169 = _18138 + (float2(cos(_18157) * _351._m33.y, sin(_18157)) * (sqrt((_18149 + 0.5) * 0.083333335816860198974609375) * _18142));
                            float2 _18174 = fast::min(_18169, float2(1.0) - _18169);
                            float _18180 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18174.x, _18174.y));
                            float4 _18188 = _4389.sample(_3045, fast::clamp(_18169, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18190 = _18188.xyz;
                            _25874 += (_18188.w * _18180);
                            _25873 += ((_18190 / (float3(1.0) - fast::min(_18190, float3(0.99500000476837158203125)))) * _18180);
                            _25872++;
                            continue;
                        }
                        _25875 = mix(_17191, (_25873 * float3(0.083333335816860198974609375)) + (_17191 * (1.0 - (_25874 * 0.083333335816860198974609375))), float3(_18100));
                        break;
                    } while(false);
                    _25909 = _25875;
                }
                else
                {
                    _25909 = _17191;
                }
                _25908 = _25909;
            }
            else
            {
                _25908 = _25639;
            }
            _26167 = _5361 + (((_5350 * (_25680 - _25630)) + (_5345 * (_25908 - _25639))) * _25658);
        }
        else
        {
            _26167 = _5361;
        }
        float3 _26245;
        if (_351._m13.w > 0.5)
        {
            float2 _18254 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18282 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4076) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18254.y) * _351._m13.x) + _18254.x);
            uint _18284 = _18282 >> uint(2);
            uint _18286 = _18282 & 3u;
            uint _18290 = _4204._m0[_18284][_18286] & 65535u;
            uint _18292 = _4204._m0[_18284][_18286] >> uint(16);
            float3 _26166;
            _26166 = _26167;
            float3 _5572;
            spvUnsafeArray<float2, 3> _18856;
            spvUnsafeArray<float2, 3> _18857;
            spvUnsafeArray<float2, 3> _19219;
            spvUnsafeArray<float2, 3> _19220;
            for (uint _26010 = _18290; _26010 < (_18290 + _18292); _26166 = _5572, _26010++)
            {
                uint _18298 = _26010 / 3u;
                uint _18311 = (_4225._m0[_18298 >> uint(2)][_18298 & 3u] >> ((_26010 - (_18298 * 3u)) * 10u)) & 1023u;
                float3 _18328 = _4069._m0[_18311].xyz - in.m_4076;
                float _18331 = dot(_18328, _18328);
                float _18335 = _18331 * _4069._m0[_18311].w;
                float _18340 = fast::clamp(1.0 - (_18335 * _18335), 0.0, 1.0);
                float3 _18345 = _18328 * rsqrt(fast::max(_18331, 9.9999999392252902907785028219223e-09));
                float _18363 = fast::clamp((dot(-_18345, _4111._m0[_18311].xyz) * _4103._m0[_18311].w) + _4111._m0[_18311].w, 0.0, 1.0);
                float3 _18376 = _4103._m0[_18311].xyz * ((((_18340 * _18340) * _18363) * _18363) / fast::max(_18331, 9.9999997473787516355514526367188e-05));
                float3 _26164;
                if (_4798)
                {
                    float _26047;
                    do
                    {
                        uint _18414 = uint(_351._m21.z);
                        if (_18311 < _18414)
                        {
                            float _18436 = _351._m26[_18311].z * fast::max((_351._m15[_18311] * float4(in.m_4076, 1.0)).w, 0.0);
                            float4 _18460 = _351._m15[_18311] * float4((in.m_4076 + (_4793 * (_18436 * _351._m25.x))) + (_18345 * (_18436 * _351._m25.y)), 1.0);
                            float _18462 = _18460.w;
                            if (_18462 <= 0.0)
                            {
                                _26047 = 1.0;
                                break;
                            }
                            float3 _18471 = _18460.xyz / float3(_18462);
                            float _18473 = _18471.x;
                            bool _18474 = _18473 < 0.0;
                            bool _18481;
                            if (!_18474)
                            {
                                _18481 = _18473 > 1.0;
                            }
                            else
                            {
                                _18481 = _18474;
                            }
                            bool _18488;
                            if (!_18481)
                            {
                                _18488 = _18471.y < 0.0;
                            }
                            else
                            {
                                _18488 = _18481;
                            }
                            bool _18495;
                            if (!_18488)
                            {
                                _18495 = _18471.y > 1.0;
                            }
                            else
                            {
                                _18495 = _18488;
                            }
                            bool _18502;
                            if (!_18495)
                            {
                                _18502 = _18471.z > 1.0;
                            }
                            else
                            {
                                _18502 = _18495;
                            }
                            if (_18502)
                            {
                                _26047 = 1.0;
                                break;
                            }
                            float _18508 = _18471.z;
                            float2 _18681 = _351._m26[_18311].xy + (_18471.xy * _351._m23.zw);
                            float2 _18694 = _351._m22.xy * 0.5;
                            float4 _18707 = float4(_351._m26[_18311].xy + _18694, (_351._m26[_18311].xy + _351._m23.zw) - _18694);
                            float _26045;
                            do
                            {
                                int _18724 = int(_351._m25.z);
                                if (_18724 > 0)
                                {
                                    float2 _18758 = _351._m22.xy * _351._m25.w;
                                    float _18760 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18768 = 1.0 / float(_18724);
                                    float _26043;
                                    float _26044;
                                    float2 _26046;
                                    _26046 = float2(cos(_18760), sin(_18760));
                                    _26044 = 0.0;
                                    _26043 = 0.0;
                                    for (int _26042 = 0; _26042 < _18724; )
                                    {
                                        float _18779 = (float(_26042) + 0.5) * _18768;
                                        float2 _18783 = _26046 * sqrt(_18779);
                                        float _18786 = 1.0 - (0.5 * _18779);
                                        _26046 = float2((_26046.x * (-0.7373688220977783203125)) - (_26046.y * 0.675490319728851318359375), (_26046.x * 0.675490319728851318359375) + (_26046.y * (-0.7373688220977783203125)));
                                        _26044 += _18786;
                                        _26043 += (_18786 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18681 + (_18783 * _18758), _18707.xy, _18707.zw), _18508).xy, _18508));
                                        _26042++;
                                        continue;
                                    }
                                    _26045 = _26043 / _26044;
                                    break;
                                }
                                float _26041;
                                do
                                {
                                    int _18872 = int(_351._m22.z);
                                    if (_18872 <= 0)
                                    {
                                        float2 _18882 = fast::clamp(_18681, _18707.xy, _18707.zw);
                                        _26041 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18882, _18508).xy, _18508);
                                        break;
                                    }
                                    float2 _18895 = (_18681 / _351._m22.xy) + float2(0.5);
                                    float2 _18896 = floor(_18895);
                                    float2 _18901 = _18895 - _18896;
                                    float2 _18904 = _18896 - float2(0.5);
                                    bool _18908 = _18872 == 1;
                                    if (_18908)
                                    {
                                        float2 _18911 = _18901 * 2.0;
                                        _18856[0] = float2(3.0) - _18911;
                                        _18856[1] = float2(1.0) + _18911;
                                        _18857[0] = ((float2(2.0) - _18901) / _18856[0]) - float2(1.0);
                                        _18857[1] = (_18901 / _18856[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18938 = _18901 * 3.0;
                                        _18856[0] = float2(4.0) - _18938;
                                        _18856[1] = float2(7.0);
                                        _18856[2] = float2(1.0) + _18938;
                                        _18857[0] = ((float2(3.0) - (_18901 * 2.0)) / _18856[0]) - float2(2.0);
                                        _18857[1] = (float2(3.0) + _18901) / _18856[1];
                                        _18857[2] = (_18901 / _18856[2]) + float2(2.0);
                                    }
                                    int _26716 = _18908 ? 2 : 3;
                                    int _26031;
                                    float _26034;
                                    _26034 = 0.0;
                                    _26031 = 0;
                                    float _26040;
                                    for (; _26031 < _26716; _26034 = _26040, _26031++)
                                    {
                                        _26040 = _26034;
                                        for (int _26037 = 0; _26037 < _26716; )
                                        {
                                            _26040 += ((_18856[_26037].x * _18856[_26031].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18904 + float2(_18857[_26037].x, _18857[_26031].y)), _18707.xy, _18707.zw), _18508).xy, _18508));
                                            _26037++;
                                            continue;
                                        }
                                    }
                                    _26041 = _26034 * (_18908 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26045 = _26041;
                                break;
                            } while(false);
                            _26047 = _26045;
                            break;
                        }
                        uint _18520 = _18311 - _18414;
                        if (_18520 >= uint(_351._m21.w))
                        {
                            _26047 = 1.0;
                            break;
                        }
                        float _18541 = _351._m27[_18520].w * length(in.m_4076 - _351._m27[_18520].xyz);
                        float3 _18559 = ((in.m_4076 + (_4793 * (_18541 * _351._m25.x))) + (_18345 * (_18541 * _351._m25.y))) - _351._m27[_18520].xyz;
                        float3 _18561 = abs(_18559);
                        float _18563 = _18561.x;
                        float _18565 = _18561.y;
                        bool _18566 = _18563 >= _18565;
                        bool _18574;
                        if (_18566)
                        {
                            _18574 = _18563 >= _18561.z;
                        }
                        else
                        {
                            _18574 = _18566;
                        }
                        float _26011;
                        int _26013;
                        if (_18574)
                        {
                            _26013 = (_18559.x > 0.0) ? 0 : 1;
                            _26011 = _18563;
                        }
                        else
                        {
                            float _18586 = _18561.z;
                            bool _18587 = _18565 >= _18586;
                            int _26014;
                            if (_18587)
                            {
                                _26014 = (_18559.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26014 = (_18559.z > 0.0) ? 4 : 5;
                            }
                            _26013 = _26014;
                            _26011 = _18587 ? _18565 : _18586;
                        }
                        if (_26011 <= 0.0)
                        {
                            _26047 = 1.0;
                            break;
                        }
                        float2 _18624 = float2(dot(_18559, _1272[_26013]), dot(_18559, _1281[_26013])) / float2(_26011 * _351._m24.z);
                        float _18631 = _351._m28[_18520].z + (_351._m28[_18520].w / _26011);
                        if (_18631 > 1.0)
                        {
                            _26047 = 1.0;
                            break;
                        }
                        float2 _18649 = _351._m28[_18520].xy + (float2(float(spvSMod(_26013, 3)), float(_26013 / 3)) * _351._m24.xy);
                        float2 _19044 = _18649 + (float2(0.5 + (0.5 * _18624.x), 0.5 - (0.5 * _18624.y)) * _351._m24.xy);
                        float2 _19057 = _351._m22.xy * 0.5;
                        float4 _19070 = float4(_18649 + _19057, (_18649 + _351._m24.xy) - _19057);
                        float _26029;
                        do
                        {
                            int _19087 = int(_351._m25.z);
                            if (_19087 > 0)
                            {
                                float2 _19121 = _351._m22.xy * _351._m25.w;
                                float _19123 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19131 = 1.0 / float(_19087);
                                float _26027;
                                float _26028;
                                float2 _26030;
                                _26030 = float2(cos(_19123), sin(_19123));
                                _26028 = 0.0;
                                _26027 = 0.0;
                                for (int _26026 = 0; _26026 < _19087; )
                                {
                                    float _19142 = (float(_26026) + 0.5) * _19131;
                                    float2 _19146 = _26030 * sqrt(_19142);
                                    float _19149 = 1.0 - (0.5 * _19142);
                                    _26030 = float2((_26030.x * (-0.7373688220977783203125)) - (_26030.y * 0.675490319728851318359375), (_26030.x * 0.675490319728851318359375) + (_26030.y * (-0.7373688220977783203125)));
                                    _26028 += _19149;
                                    _26027 += (_19149 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19044 + (_19146 * _19121), _19070.xy, _19070.zw), _18631).xy, _18631));
                                    _26026++;
                                    continue;
                                }
                                _26029 = _26027 / _26028;
                                break;
                            }
                            float _26025;
                            do
                            {
                                int _19235 = int(_351._m22.z);
                                if (_19235 <= 0)
                                {
                                    _26025 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19044, _19070.xy, _19070.zw), _18631).xy, _18631);
                                    break;
                                }
                                float2 _19258 = (_19044 / _351._m22.xy) + float2(0.5);
                                float2 _19259 = floor(_19258);
                                float2 _19264 = _19258 - _19259;
                                float2 _19267 = _19259 - float2(0.5);
                                bool _19271 = _19235 == 1;
                                if (_19271)
                                {
                                    float2 _19274 = _19264 * 2.0;
                                    _19219[0] = float2(3.0) - _19274;
                                    _19219[1] = float2(1.0) + _19274;
                                    _19220[0] = ((float2(2.0) - _19264) / _19219[0]) - float2(1.0);
                                    _19220[1] = (_19264 / _19219[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19301 = _19264 * 3.0;
                                    _19219[0] = float2(4.0) - _19301;
                                    _19219[1] = float2(7.0);
                                    _19219[2] = float2(1.0) + _19301;
                                    _19220[0] = ((float2(3.0) - (_19264 * 2.0)) / _19219[0]) - float2(2.0);
                                    _19220[1] = (float2(3.0) + _19264) / _19219[1];
                                    _19220[2] = (_19264 / _19219[2]) + float2(2.0);
                                }
                                int _26719 = _19271 ? 2 : 3;
                                int _26015;
                                float _26018;
                                _26018 = 0.0;
                                _26015 = 0;
                                float _26024;
                                for (; _26015 < _26719; _26018 = _26024, _26015++)
                                {
                                    _26024 = _26018;
                                    for (int _26021 = 0; _26021 < _26719; )
                                    {
                                        _26024 += ((_19219[_26021].x * _19219[_26015].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19267 + float2(_19220[_26021].x, _19220[_26015].y)), _19070.xy, _19070.zw), _18631).xy, _18631));
                                        _26021++;
                                        continue;
                                    }
                                }
                                _26025 = _26018 * (_19271 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26029 = _26025;
                            break;
                        } while(false);
                        _26047 = _26029;
                        break;
                    } while(false);
                    _26164 = _18376 * _26047;
                }
                else
                {
                    _26164 = _18376;
                }
                float3 _5524 = fast::normalize(_18345 + _4782);
                float _5529 = fast::clamp(dot(_24703, _18345), 0.0, 1.0);
                float _5534 = fast::clamp(dot(_24703, _5524), 0.0, 1.0);
                float3 _19406 = _5137 + (_13120 * powr(1.0 - fast::clamp(dot(_4782, _5524), 0.0, 1.0), 5.0));
                float _19420 = ((_5534 * _5534) * _13135) + 1.0;
                _5572 = _26166 + (((((float3(1.0) - _19406) * _5131) + ((_19406 * ((_13130 / ((3.1415927410125732421875 * _19420) * _19420)) * (0.5 / fast::max((_5529 * _13161) + (_25544 * sqrt(((_5529 * _5529) * _13157) + _13130)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5529) * _26164);
            }
            _26245 = _26166;
        }
        else
        {
            _26245 = _26167;
        }
        _26241 = _26245;
    }
    float4 _5589 = _5584.sample(_3045, _4456);
    float _5607 = -length(_4781);
    float _26331;
    if (_351._m9.w != 0.0)
    {
        float _5631 = _351._m9.w * (in.m_4076 - _351._m6.xyz).y;
        float _26328;
        if (abs(_5631) < 9.9999997473787516355514526367188e-05)
        {
            _26328 = 1.0 - (0.5 * _5631);
        }
        else
        {
            _26328 = (1.0 - exp(fast::min(-_5631, 60.0))) / _5631;
        }
        _26331 = 1.0 - exp((_5607 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26328);
    }
    else
    {
        _26331 = 1.0 - exp(_5607 * _351._m7.w);
    }
    float3 _26382;
    if (_351._m34.z > 0.5)
    {
        float3 _26342;
        if (_351._m29.x > 0.5)
        {
            float _19519 = (_351._m29.z * _24703.x) - (_351._m29.w * _24703.z);
            float _19532 = (_351._m29.w * _24703.x) + (_351._m29.z * _24703.z);
            float _19550 = 1.09254801273345947265625 * _19519;
            spvUnsafeArray<float, 9> _22535 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24703.y, 0.48860299587249755859375 * _19532, 0.48860299587249755859375 * _19519, _19550 * _24703.y, (1.09254801273345947265625 * _24703.y) * _19532, 0.3153919875621795654296875 * (((3.0 * _19532) * _19532) - 1.0), _19550 * _19532, 0.546274006366729736328125 * ((_19519 * _19519) - (_24703.y * _24703.y)) });
            spvUnsafeArray<float, 9> _19464 = _22535;
            float3 _26341;
            _26341 = float3(0.0);
            for (int _26340 = 0; _26340 < 9; )
            {
                _26341 += (_3043.read(uint2((int2(496, 256) + int2(_26340, 0))), 0).xyz * _19464[_26340]);
                _26340++;
                continue;
            }
            _26342 = fast::max(_26341, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26342 = mix(_351._m9.xyz, _351._m8.xyz, float3((_24703.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26347;
        if (_351._m34.y > 0.5)
        {
            int _19727 = int(_351._m34.y);
            int _19730 = int(_351._m34.x);
            float3 _26346;
            _26346 = _26342;
            float3 _26596;
            for (int _26345 = 0; _26345 < _19727; _26346 = _26596, _26345++)
            {
                int _19742 = 8 * (_19730 + _26345);
                float4 _19951 = as_type<float4>(_1794._m0[_19742 + 3]);
                float4 _19995 = as_type<float4>(_1794._m0[_19742]);
                float4 _20001 = as_type<float4>(_1794._m0[_19742 + 1]);
                float4 _20007 = as_type<float4>(_1794._m0[_19742 + 2]);
                float3 _19969 = _19995.xyz;
                float _19973 = _19995.w;
                float3 _19976 = _20001.xyz;
                float _19980 = _20001.w;
                float3 _19983 = _20007.xyz;
                float _19987 = _20007.w;
                float3 _19989 = float3(dot(_19969, in.m_4076) + _19973, dot(_19976, in.m_4076) + _19980, dot(_19983, in.m_4076) + _19987);
                float3 _19751 = _19951.xyz;
                float _19753 = _19951.w;
                float _26385;
                do
                {
                    float3 _20019 = _19751 - abs(_19989);
                    float _20027 = fast::min(_20019.x, fast::min(_20019.y, _20019.z));
                    if (_20027 <= 0.0)
                    {
                        _26385 = 0.0;
                        break;
                    }
                    if (_19753 <= 0.0)
                    {
                        _26385 = 1.0;
                        break;
                    }
                    float _20039 = fast::min(_20027 / _19753, 1.0);
                    _26385 = (_20039 * _20039) * (3.0 - (2.0 * _20039));
                    break;
                } while(false);
                if (_26385 <= 0.0)
                {
                    _26596 = _26346;
                    continue;
                }
                float3 _19762 = as_type<float4>(_1794._m0[_19742 + 4]).xyz;
                float4 _20060 = as_type<float4>(_1794._m0[_19742 + 5]);
                int _20066 = int(((device uint*)&_1794._m0[_19742 + 6])[0u]);
                float _20076 = dot(_19969, _24703);
                float _20082 = dot(_19976, _24703);
                float _20088 = dot(_19983, _24703);
                float3 _20089 = float3(_20076, _20082, _20088);
                float3 _19782 = (in.m_4076 + (_24703 * _20060.x)) + (_4782 * _20060.y);
                float3 _19801 = fast::clamp((((float3(dot(_19969, _19782) + _19973, dot(_19976, _19782) + _19980, dot(_19983, _19782) + _19987) + _19751) / fast::max(_19751 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19762) - float3(0.5), float3(0.0), _19762 - float3(1.0));
                int3 _19803 = int3(_19762);
                int3 _19810 = min(int3(_19801), max((_19803 - int3(2)), int3(0)));
                float3 _19814 = _19801 - float3(_19810);
                float _20169 = 0.48860299587249755859375 * _20082;
                float _20172 = 0.48860299587249755859375 * _20088;
                float _20175 = 0.48860299587249755859375 * _20076;
                float _20180 = 1.09254801273345947265625 * _20076;
                float _20183 = _20180 * _20082;
                float _20189 = (1.09254801273345947265625 * _20082) * _20088;
                float _20197 = 0.3153919875621795654296875 * (((3.0 * _20088) * _20088) - 1.0);
                float _20203 = _20180 * _20088;
                float _20217 = 0.546274006366729736328125 * ((_20076 * _20076) - (_20082 * _20082));
                int3 _20236 = _19803 - int3(1);
                int3 _20237 = min(_19810, _20236);
                int _20242 = _19803.x;
                int _20246 = _19803.y;
                int _20254 = _20066 + ((_20237.x + (_20242 * (_20237.y + (_20246 * _20237.z)))) * 4);
                float3 _20257 = float3(1.0) - _19814;
                float3 _20275 = (((((float3(_20237) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _20285 = dot(_20275 * rsqrt(fast::max(dot(_20275, _20275), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                float _20288 = _20257.x;
                float _20290 = _20257.y;
                float _20291 = _20288 * _20290;
                float _20293 = _20257.z;
                int _20317 = _20254 + 3;
                float _20303 = ((_20291 * _20293) * ((0.25 * (_20285 * _20285)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20317])[1u])).y > 0.5);
                int _20347 = _20254 + 1;
                int _20351 = _20254 + 2;
                float2 _20363 = float2(as_type<half2>(_1794._m0[_20254].y));
                float2 _20372 = float2(as_type<half2>(_1794._m0[_20347].x));
                float2 _20381 = float2(as_type<half2>(_1794._m0[_20347].w));
                float2 _20390 = float2(as_type<half2>(_1794._m0[_20351].z));
                float3 _20478 = (((((((float3(float2(as_type<half2>(_1794._m0[_20254].x)), _20363.x) * 0.2820949852466583251953125) + (float3(_20363.y, float2(as_type<half2>(_1794._m0[_20254].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_20254].w)), _20372.x) * _20172)) + (float3(_20372.y, float2(as_type<half2>(_1794._m0[_20347].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_20347].z)), _20381.x) * _20183)) + (float3(_20381.y, float2(as_type<half2>(_1794._m0[_20351].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_20351].y)), _20390.x) * _20197)) + (float3(_20390.y, float2(as_type<half2>(_1794._m0[_20351].w))) * _20203);
                int3 _20506 = min((_19810 + int3(1, 0, 0)), _20236);
                int _20523 = _20066 + ((_20506.x + (_20242 * (_20506.y + (_20246 * _20506.z)))) * 4);
                float3 _20544 = (((((float3(_20506) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _20554 = dot(_20544 * rsqrt(fast::max(dot(_20544, _20544), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                float _20560 = _19814.x * _20290;
                int _20586 = _20523 + 3;
                float _20572 = ((_20560 * _20293) * ((0.25 * (_20554 * _20554)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20586])[1u])).y > 0.5);
                int _20616 = _20523 + 1;
                int _20620 = _20523 + 2;
                float2 _20632 = float2(as_type<half2>(_1794._m0[_20523].y));
                float2 _20641 = float2(as_type<half2>(_1794._m0[_20616].x));
                float2 _20650 = float2(as_type<half2>(_1794._m0[_20616].w));
                float2 _20659 = float2(as_type<half2>(_1794._m0[_20620].z));
                float3 _20747 = (((((((float3(float2(as_type<half2>(_1794._m0[_20523].x)), _20632.x) * 0.2820949852466583251953125) + (float3(_20632.y, float2(as_type<half2>(_1794._m0[_20523].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_20523].w)), _20641.x) * _20172)) + (float3(_20641.y, float2(as_type<half2>(_1794._m0[_20616].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_20616].z)), _20650.x) * _20183)) + (float3(_20650.y, float2(as_type<half2>(_1794._m0[_20620].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_20620].y)), _20659.x) * _20197)) + (float3(_20659.y, float2(as_type<half2>(_1794._m0[_20620].w))) * _20203);
                int3 _20775 = min((_19810 + int3(0, 1, 0)), _20236);
                int _20792 = _20066 + ((_20775.x + (_20242 * (_20775.y + (_20246 * _20775.z)))) * 4);
                float3 _20813 = (((((float3(_20775) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _20823 = dot(_20813 * rsqrt(fast::max(dot(_20813, _20813), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                float _20829 = _20288 * _19814.y;
                int _20855 = _20792 + 3;
                float _20841 = ((_20829 * _20293) * ((0.25 * (_20823 * _20823)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_20855])[1u])).y > 0.5);
                int _20885 = _20792 + 1;
                int _20889 = _20792 + 2;
                float2 _20901 = float2(as_type<half2>(_1794._m0[_20792].y));
                float2 _20910 = float2(as_type<half2>(_1794._m0[_20885].x));
                float2 _20919 = float2(as_type<half2>(_1794._m0[_20885].w));
                float2 _20928 = float2(as_type<half2>(_1794._m0[_20889].z));
                float3 _21016 = (((((((float3(float2(as_type<half2>(_1794._m0[_20792].x)), _20901.x) * 0.2820949852466583251953125) + (float3(_20901.y, float2(as_type<half2>(_1794._m0[_20792].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_20792].w)), _20910.x) * _20172)) + (float3(_20910.y, float2(as_type<half2>(_1794._m0[_20885].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_20885].z)), _20919.x) * _20183)) + (float3(_20919.y, float2(as_type<half2>(_1794._m0[_20889].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_20889].y)), _20928.x) * _20197)) + (float3(_20928.y, float2(as_type<half2>(_1794._m0[_20889].w))) * _20203);
                int3 _21044 = min((_19810 + int3(1, 1, 0)), _20236);
                int _21061 = _20066 + ((_21044.x + (_20242 * (_21044.y + (_20246 * _21044.z)))) * 4);
                float3 _21082 = (((((float3(_21044) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _21092 = dot(_21082 * rsqrt(fast::max(dot(_21082, _21082), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                float _21098 = _19814.x * _19814.y;
                int _21124 = _21061 + 3;
                float _21110 = ((_21098 * _20293) * ((0.25 * (_21092 * _21092)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21124])[1u])).y > 0.5);
                int _21154 = _21061 + 1;
                int _21158 = _21061 + 2;
                float2 _21170 = float2(as_type<half2>(_1794._m0[_21061].y));
                float2 _21179 = float2(as_type<half2>(_1794._m0[_21154].x));
                float2 _21188 = float2(as_type<half2>(_1794._m0[_21154].w));
                float2 _21197 = float2(as_type<half2>(_1794._m0[_21158].z));
                float3 _21285 = (((((((float3(float2(as_type<half2>(_1794._m0[_21061].x)), _21170.x) * 0.2820949852466583251953125) + (float3(_21170.y, float2(as_type<half2>(_1794._m0[_21061].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_21061].w)), _21179.x) * _20172)) + (float3(_21179.y, float2(as_type<half2>(_1794._m0[_21154].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_21154].z)), _21188.x) * _20183)) + (float3(_21188.y, float2(as_type<half2>(_1794._m0[_21158].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_21158].y)), _21197.x) * _20197)) + (float3(_21197.y, float2(as_type<half2>(_1794._m0[_21158].w))) * _20203);
                int3 _21313 = min((_19810 + int3(0, 0, 1)), _20236);
                int _21330 = _20066 + ((_21313.x + (_20242 * (_21313.y + (_20246 * _21313.z)))) * 4);
                float3 _21351 = (((((float3(_21313) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _21361 = dot(_21351 * rsqrt(fast::max(dot(_21351, _21351), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                int _21393 = _21330 + 3;
                float _21379 = ((_20291 * _19814.z) * ((0.25 * (_21361 * _21361)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21393])[1u])).y > 0.5);
                int _21423 = _21330 + 1;
                int _21427 = _21330 + 2;
                float2 _21439 = float2(as_type<half2>(_1794._m0[_21330].y));
                float2 _21448 = float2(as_type<half2>(_1794._m0[_21423].x));
                float2 _21457 = float2(as_type<half2>(_1794._m0[_21423].w));
                float2 _21466 = float2(as_type<half2>(_1794._m0[_21427].z));
                float3 _21554 = (((((((float3(float2(as_type<half2>(_1794._m0[_21330].x)), _21439.x) * 0.2820949852466583251953125) + (float3(_21439.y, float2(as_type<half2>(_1794._m0[_21330].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_21330].w)), _21448.x) * _20172)) + (float3(_21448.y, float2(as_type<half2>(_1794._m0[_21423].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_21423].z)), _21457.x) * _20183)) + (float3(_21457.y, float2(as_type<half2>(_1794._m0[_21427].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_21427].y)), _21466.x) * _20197)) + (float3(_21466.y, float2(as_type<half2>(_1794._m0[_21427].w))) * _20203);
                float4 _19881 = (((float4((_20478 + (float3(float2(as_type<half2>(_1794._m0[_20317].x)), float2(as_type<half2>(_1794._m0[_20317].y)).x) * _20217)) * _20303, _20303) + float4((_20747 + (float3(float2(as_type<half2>(_1794._m0[_20586].x)), float2(as_type<half2>(_1794._m0[_20586].y)).x) * _20217)) * _20572, _20572)) + float4((_21016 + (float3(float2(as_type<half2>(_1794._m0[_20855].x)), float2(as_type<half2>(_1794._m0[_20855].y)).x) * _20217)) * _20841, _20841)) + float4((_21285 + (float3(float2(as_type<half2>(_1794._m0[_21124].x)), float2(as_type<half2>(_1794._m0[_21124].y)).x) * _20217)) * _21110, _21110)) + float4((_21554 + (float3(float2(as_type<half2>(_1794._m0[_21393].x)), float2(as_type<half2>(_1794._m0[_21393].y)).x) * _20217)) * _21379, _21379);
                int3 _21582 = min((_19810 + int3(1, 0, 1)), _20236);
                int _21599 = _20066 + ((_21582.x + (_20242 * (_21582.y + (_20246 * _21582.z)))) * 4);
                float3 _21620 = (((((float3(_21582) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _21630 = dot(_21620 * rsqrt(fast::max(dot(_21620, _21620), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                int _21662 = _21599 + 3;
                float _21648 = ((_20560 * _19814.z) * ((0.25 * (_21630 * _21630)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21662])[1u])).y > 0.5);
                int _21692 = _21599 + 1;
                int _21696 = _21599 + 2;
                float2 _21708 = float2(as_type<half2>(_1794._m0[_21599].y));
                float2 _21717 = float2(as_type<half2>(_1794._m0[_21692].x));
                float2 _21726 = float2(as_type<half2>(_1794._m0[_21692].w));
                float2 _21735 = float2(as_type<half2>(_1794._m0[_21696].z));
                float3 _21823 = (((((((float3(float2(as_type<half2>(_1794._m0[_21599].x)), _21708.x) * 0.2820949852466583251953125) + (float3(_21708.y, float2(as_type<half2>(_1794._m0[_21599].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_21599].w)), _21717.x) * _20172)) + (float3(_21717.y, float2(as_type<half2>(_1794._m0[_21692].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_21692].z)), _21726.x) * _20183)) + (float3(_21726.y, float2(as_type<half2>(_1794._m0[_21696].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_21696].y)), _21735.x) * _20197)) + (float3(_21735.y, float2(as_type<half2>(_1794._m0[_21696].w))) * _20203);
                int3 _21851 = min((_19810 + int3(0, 1, 1)), _20236);
                int _21868 = _20066 + ((_21851.x + (_20242 * (_21851.y + (_20246 * _21851.z)))) * 4);
                float3 _21889 = (((((float3(_21851) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _21899 = dot(_21889 * rsqrt(fast::max(dot(_21889, _21889), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                int _21931 = _21868 + 3;
                float _21917 = ((_20829 * _19814.z) * ((0.25 * (_21899 * _21899)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_21931])[1u])).y > 0.5);
                int _21961 = _21868 + 1;
                int _21965 = _21868 + 2;
                float2 _21977 = float2(as_type<half2>(_1794._m0[_21868].y));
                float2 _21986 = float2(as_type<half2>(_1794._m0[_21961].x));
                float2 _21995 = float2(as_type<half2>(_1794._m0[_21961].w));
                float2 _22004 = float2(as_type<half2>(_1794._m0[_21965].z));
                float3 _22092 = (((((((float3(float2(as_type<half2>(_1794._m0[_21868].x)), _21977.x) * 0.2820949852466583251953125) + (float3(_21977.y, float2(as_type<half2>(_1794._m0[_21868].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_21868].w)), _21986.x) * _20172)) + (float3(_21986.y, float2(as_type<half2>(_1794._m0[_21961].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_21961].z)), _21995.x) * _20183)) + (float3(_21995.y, float2(as_type<half2>(_1794._m0[_21965].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_21965].y)), _22004.x) * _20197)) + (float3(_22004.y, float2(as_type<half2>(_1794._m0[_21965].w))) * _20203);
                int3 _22120 = min((_19810 + int3(1)), _20236);
                int _22137 = _20066 + ((_22120.x + (_20242 * (_22120.y + (_20246 * _22120.z)))) * 4);
                float3 _22158 = (((((float3(_22120) + float3(0.5)) / _19762) * _19751) * 2.0) - _19751) - _19989;
                float _22168 = dot(_22158 * rsqrt(fast::max(dot(_22158, _22158), 1.0000000133514319600180897396058e-10)), _20089) + 1.0;
                int _22200 = _22137 + 3;
                float _22186 = ((_21098 * _19814.z) * ((0.25 * (_22168 * _22168)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1794._m0[_22200])[1u])).y > 0.5);
                int _22230 = _22137 + 1;
                int _22234 = _22137 + 2;
                float2 _22246 = float2(as_type<half2>(_1794._m0[_22137].y));
                float2 _22255 = float2(as_type<half2>(_1794._m0[_22230].x));
                float2 _22264 = float2(as_type<half2>(_1794._m0[_22230].w));
                float2 _22273 = float2(as_type<half2>(_1794._m0[_22234].z));
                float3 _22361 = (((((((float3(float2(as_type<half2>(_1794._m0[_22137].x)), _22246.x) * 0.2820949852466583251953125) + (float3(_22246.y, float2(as_type<half2>(_1794._m0[_22137].z))) * _20169)) + (float3(float2(as_type<half2>(_1794._m0[_22137].w)), _22255.x) * _20172)) + (float3(_22255.y, float2(as_type<half2>(_1794._m0[_22230].y))) * _20175)) + (float3(float2(as_type<half2>(_1794._m0[_22230].z)), _22264.x) * _20183)) + (float3(_22264.y, float2(as_type<half2>(_1794._m0[_22234].x))) * _20189)) + (float3(float2(as_type<half2>(_1794._m0[_22234].y)), _22273.x) * _20197)) + (float3(_22273.y, float2(as_type<half2>(_1794._m0[_22234].w))) * _20203);
                float4 _19920 = ((_19881 + float4((_21823 + (float3(float2(as_type<half2>(_1794._m0[_21662].x)), float2(as_type<half2>(_1794._m0[_21662].y)).x) * _20217)) * _21648, _21648)) + float4((_22092 + (float3(float2(as_type<half2>(_1794._m0[_21931].x)), float2(as_type<half2>(_1794._m0[_21931].y)).x) * _20217)) * _21917, _21917)) + float4((_22361 + (float3(float2(as_type<half2>(_1794._m0[_22200].x)), float2(as_type<half2>(_1794._m0[_22200].y)).x) * _20217)) * _22186, _22186);
                float _19924 = _19920.w;
                float3 _26597;
                if (_19924 > 9.9999997473787516355514526367188e-06)
                {
                    _26597 = mix(_26346, (fast::max(_19920.xyz, float3(0.0)) / float3(_19924)) * _20060.z, float3(_26385));
                }
                else
                {
                    _26597 = _26346;
                }
                _26596 = _26597;
            }
            _26347 = _26346;
        }
        else
        {
            _26347 = _26342;
        }
        _26382 = _26347 * _25658;
    }
    else
    {
        _26382 = mix(mix(_26241, _25503, float3(_3388._m1.y)) + ((_3388._m5.xyz * _5589.xyz) * (float3(1.0) + in.m_4795.yzw)), _351._m7.xyz, float3(_26331));
    }
    float3 _26383;
    if (_351._m33.w > 0.5)
    {
        _26383 = _26382 / (float3(1.0) + _26382);
    }
    else
    {
        _26383 = _26382;
    }
    out.m_5731 = float4(_26383, (in.m_4475.w * _3388._m0.w) * _24398.w);
    float2 _26384;
    do
    {
        if (in.m_5741.w <= 0.0)
        {
            _26384 = float2(0.0);
            break;
        }
        _26384 = ((in.m_5741.xy / float2(in.m_5741.w)) - (in.m_5740.xy / float2(in.m_5740.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5739 = _26384;
    return out;
}

