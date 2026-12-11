// Generated from gpu_cull.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 0140e9dc78460d7d
// glsl-fnv1a64: bcb0dee739650769

#pragma clang diagnostic ignored "-Wunused-variable"
#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>
#include <metal_atomic>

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

struct Params
{
    float4x4 viewProj;
    float4 planes[6];
    float4 screen;
    float4 options;
    int4 levels[16];
};

struct Pyramid
{
    float depth[1];
};

struct Batch
{
    uint4 info;
    float4 center;
    float4 extent;
};

struct Batch_1
{
    uint4 info;
    float4 center;
    float4 extent;
};

struct Batches
{
    Batch_1 batches[1];
};

struct InstancesIn
{
    float data[1];
};

struct InstancesOut
{
    float data[1];
};

struct Stats
{
    uint counters[1];
};

struct Arguments
{
    uint args[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(64u, 1u, 1u);

static inline __attribute__((always_inline))
bool insideFrustum(thread const float3& c, thread const float3& e, constant Params& params)
{
    bool inside = true;
    for (int k = 0; k < 6; k++)
    {
        float4 p = params.planes[k];
        bool _71;
        if (inside)
        {
            _71 = (dot(p.xyz, c) + p.w) >= (-dot(abs(p.xyz), e));
        }
        else
        {
            _71 = inside;
        }
        inside = _71;
    }
    return inside;
}

static inline __attribute__((always_inline))
bool occluded(thread const float3& c, thread const float3& e, constant Params& params, device Pyramid& pyramid)
{
    float2 lo = float2(1000000015047466219876688855040.0);
    float2 hi = float2(-1000000015047466219876688855040.0);
    bool reversed = params.screen.w > 0.5;
    float nearest = reversed ? (-1000000015047466219876688855040.0) : 1000000015047466219876688855040.0;
    bool crossesNear = false;
    float _173;
    for (int k = 0; k < 8; k++)
    {
        float3 corner = c + (e * float3(((k & 1) != 0) ? 1.0 : (-1.0), ((k & 2) != 0) ? 1.0 : (-1.0), ((k & 4) != 0) ? 1.0 : (-1.0)));
        float4 clip = params.viewProj * float4(corner, 1.0);
        bool _145;
        if (!crossesNear)
        {
            _145 = clip.w <= 9.9999997473787516355514526367188e-05;
        }
        else
        {
            _145 = crossesNear;
        }
        crossesNear = _145;
        float3 ndc = clip.xyz / float3(fast::max(clip.w, 9.9999997473787516355514526367188e-05));
        float2 uv = float2((ndc.x * 0.5) + 0.5, 0.5 - (ndc.y * 0.5));
        lo = fast::min(lo, uv);
        hi = fast::max(hi, uv);
        if (reversed)
        {
            _173 = fast::max(nearest, ndc.z);
        }
        else
        {
            _173 = fast::min(nearest, ndc.z);
        }
        nearest = _173;
    }
    float2 size = params.screen.xy;
    lo = fast::clamp(lo, float2(0.0), float2(1.0)) * size;
    hi = fast::clamp(hi, float2(0.0), float2(1.0)) * size;
    float span = fast::max(fast::max(hi.x - lo.x, hi.y - lo.y), 1.0);
    int levelCount = int(params.screen.z);
    int level0 = clamp(int(ceil(log2(span))) - 1, 0, levelCount - 1);
    int4 info = params.levels[level0];
    float texel = float(1 << (level0 + 1));
    int2 a = clamp(int2(floor(lo / float2(texel))), int2(0), info.xy - int2(1));
    int2 b = clamp(int2(floor(hi / float2(texel))), int2(0), info.xy - int2(1));
    bool _275 = (b.x - a.x) <= 3;
    bool _284;
    if (_275)
    {
        _284 = (b.y - a.y) <= 3;
    }
    else
    {
        _284 = _275;
    }
    bool small = _284;
    b = min(b, (a + int2(3)));
    float farthest = reversed ? 1000000015047466219876688855040.0 : (-1000000015047466219876688855040.0);
    float _335;
    for (int y = a.y; y <= b.y; y++)
    {
        for (int x = a.x; x <= b.x; x++)
        {
            float d = pyramid.depth[(info.z + (y * info.x)) + x];
            if (reversed)
            {
                _335 = fast::min(farthest, d);
            }
            else
            {
                _335 = fast::max(farthest, d);
            }
            farthest = _335;
        }
    }
    float epsilon = params.options.y;
    bool _355;
    if (reversed)
    {
        _355 = nearest < (farthest - epsilon);
    }
    else
    {
        _355 = nearest > (farthest + epsilon);
    }
    bool hidden = _355;
    return ((!crossesNear) && small) && hidden;
}

kernel void compute_main(constant Params& params [[buffer(2)]], device InstancesIn& instancesIn [[buffer(20)]], device Batches& _391 [[buffer(21)]], device InstancesOut& instancesOut [[buffer(22)]], device Arguments& _754 [[buffer(23)]], device Stats& stats [[buffer(24)]], device Pyramid& pyramid [[buffer(25)]], uint gl_LocalInvocationIndex [[thread_index_in_threadgroup]], uint3 gl_WorkGroupID [[threadgroup_position_in_grid]])
{
    threadgroup spvUnsafeArray<uint, 64> sums;
    uint local = gl_LocalInvocationIndex;
    Batch batch;
    batch.info = _391.batches[gl_WorkGroupID.x].info;
    batch.center = _391.batches[gl_WorkGroupID.x].center;
    batch.extent = _391.batches[gl_WorkGroupID.x].extent;
    uint first = batch.info.x;
    uint count = batch.info.y;
    uint written = 0u;
    uint frustumCulled = 0u;
    uint occludedCount = 0u;
    uint largest = uint(params.options.z);
    uint _657;
    for (uint start = 0u; start < largest; start += 64u)
    {
        uint i = start + local;
        uint visible = 0u;
        if (i < count)
        {
            uint base = (first + i) * 40u;
            float4x4 model = float4x4(float4(float4(instancesIn.data[base + 0u], instancesIn.data[base + 1u], instancesIn.data[base + 2u], instancesIn.data[base + 3u])), float4(float4(instancesIn.data[base + 4u], instancesIn.data[base + 5u], instancesIn.data[base + 6u], instancesIn.data[base + 7u])), float4(float4(instancesIn.data[base + 8u], instancesIn.data[base + 9u], instancesIn.data[base + 10u], instancesIn.data[base + 11u])), float4(float4(instancesIn.data[base + 12u], instancesIn.data[base + 13u], instancesIn.data[base + 14u], instancesIn.data[base + 15u])));
            float3 localExtent = batch.extent.xyz + float3(batch.extent.w);
            float3 c = (model * float4(batch.center.xyz, 1.0)).xyz;
            float3x3 m = float3x3(model[0].xyz, model[1].xyz, model[2].xyz);
            float3 e = ((abs(m[0]) * localExtent.x) + (abs(m[1]) * localExtent.y)) + (abs(m[2]) * localExtent.z);
            float3 param = c;
            float3 param_1 = e;
            bool inside = insideFrustum(param, param_1, params);
            bool hidden = false;
            bool _615;
            if (inside)
            {
                _615 = params.options.x > 0.5;
            }
            else
            {
                _615 = inside;
            }
            if (_615)
            {
                float3 param_2 = c;
                float3 param_3 = e;
                hidden = occluded(param_2, param_3, params, pyramid);
            }
            frustumCulled += (inside ? 0u : 1u);
            occludedCount += uint(hidden);
            visible = uint(inside && (!hidden));
        }
        sums[local] = visible;
        threadgroup_barrier(mem_flags::mem_threadgroup);
        for (uint stride = 1u; stride < 64u; stride = stride << uint(1))
        {
            if (local >= stride)
            {
                _657 = sums[local - stride];
            }
            else
            {
                _657 = 0u;
            }
            uint add = _657;
            threadgroup_barrier(mem_flags::mem_threadgroup);
            sums[local] += add;
            threadgroup_barrier(mem_flags::mem_threadgroup);
        }
        if (visible == 1u)
        {
            uint src = (first + i) * 40u;
            uint dst = (((first + written) + sums[local]) - 1u) * 40u;
            for (uint k = 0u; k < 40u; k++)
            {
                instancesOut.data[dst + k] = instancesIn.data[src + k];
            }
        }
        written += sums[63];
        threadgroup_barrier(mem_flags::mem_threadgroup);
    }
    if (frustumCulled > 0u)
    {
        uint _735 = atomic_fetch_add_explicit((device atomic_uint*)&stats.counters[1], frustumCulled, memory_order_relaxed);
    }
    if (occludedCount > 0u)
    {
        uint _742 = atomic_fetch_add_explicit((device atomic_uint*)&stats.counters[2], occludedCount, memory_order_relaxed);
    }
    if (local == 0u)
    {
        uint a = gl_WorkGroupID.x * 5u;
        _754.args[a] = batch.info.z;
        _754.args[a + 1u] = written;
        _754.args[a + 2u] = 0u;
        _754.args[a + 3u] = 0u;
        _754.args[a + 4u] = 0u;
        uint _774 = atomic_fetch_add_explicit((device atomic_uint*)&stats.counters[0], written, memory_order_relaxed);
    }
}

