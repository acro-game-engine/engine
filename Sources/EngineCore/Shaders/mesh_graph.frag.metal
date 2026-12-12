// Generated from mesh_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: b6b0430aaa1423cf
// glsl-fnv1a64: cdc6289118c22086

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

struct ScreenSpaceLight
{
    float ao;
    float3 bent;
    float3 indirect;
    float fallback;
    float3 sharp;
    float3 blurred;
    float2 confidence;
};

struct MaterialGraphValues
{
    float4 values[1];
};

struct Frame
{
    float4x4 viewProj;
    float4x4 lightViewProj;
    float4x4 currentViewProj;
    float4x4 previousViewProj;
    float4 lightDir;
    float4 lightColor;
    float4 cameraPos;
    float4 fogColor;
    float4 skyColor;
    float4 groundColor;
    float4 shadowParams;
    float4 viewDepth;
    float4 clusterScale;
    float4 clusterGrid;
    float4x4 cascadeMatrices[4];
    float4x4 spotShadowMatrices[8];
    float4 cascadeSplits;
    float4 cascadeBlendStarts;
    float4 cascadeNormalOffsets;
    float4 cascadeBiases;
    float4 shadowDepthRow;
    float4 shadowInfo;
    float4 shadowAtlas;
    float4 shadowTiles;
    float4 shadowFaces;
    float4 shadowLocal;
    float4 spotShadowParams[8];
    float4 pointShadowPositions[4];
    float4 pointShadowParams[4];
    float4 environment;
    float4x4 reflectionViewProj;
    float4 reflectionPlane;
    float4 reflectionParams;
    float4 reflectionExtra;
    float4 probes;
    float4 screenSpace;
    float4 screenSpaceParams;
};

struct ContactShadowMask
{
    uint words[1];
};

struct ScreenSpaceRecord
{
    uint words[1];
};

struct LightPositions
{
    float4 data[1024];
};

struct LightColors
{
    float4 data[1024];
};

struct LightDirections
{
    float4 data[1024];
};

struct LightCells
{
    uint4 data[1024];
};

struct LightIndices
{
    uint4 data[1024];
};

struct MaterialGraphPush
{
    float4 params;
};

struct MaterialData
{
    float4 baseColor;
    float4 params;
    float4 uvRow0;
    float4 uvRow1;
    float4 surface;
    float4 emissive;
    float4 flags;
    float4 triplanar;
};

struct ProbeData
{
    uint4 words[1];
};

constant spvUnsafeArray<float3, 4> _952 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1269 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1278 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2436 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<int3, 6> _3903 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });

struct fragment_main_out
{
    float4 outColor [[color(0)]];
    float2 outMotion [[color(1)]];
};

struct fragment_main_in
{
    float3 vWorldPos [[user(locn0)]];
    float3 vNormal [[user(locn1)]];
    float2 vUV [[user(locn2)]];
    float4 vColor [[user(locn3)]];
    float4 vParams [[user(locn5)]];
    float4 vCurrentClip [[user(locn6)]];
    float4 vPreviousClip [[user(locn7)]];
    float4 vTangent [[user(locn8)]];
};

static inline __attribute__((always_inline))
void graphSurface(texture2d<float> baseColorMap, sampler materialSampler, thread float2& gUV, texture2d<float> metallicRoughnessMap, texture2d<float> normalMap, texture2d<float> occlusionMap, texture2d<float> emissiveMap, const device MaterialGraphValues& graphValues, thread float3& gBaseColor, thread float4& gVertexColor, thread float3& gPosition, thread float3& gNormal, thread float3& gView, thread float& gTime, thread float& gOpacity, thread float3& gNormalTS, thread float& gMetallic, thread float& gRoughness, thread float3& gEmissive, thread float& gOcclusion)
{
    float4 a = baseColorMap.sample(materialSampler, gUV);
    float4 b = metallicRoughnessMap.sample(materialSampler, gUV);
    float4 c = normalMap.sample(materialSampler, gUV);
    float4 d = occlusionMap.sample(materialSampler, gUV);
    float4 e = emissiveMap.sample(materialSampler, gUV);
    float4 v = graphValues.values[0];
    gBaseColor = ((a.xyz * gVertexColor.xyz) * v.xyz) + (((gPosition + gNormal) + gView) * gTime);
    gOpacity = a.w * v.w;
    gNormalTS = (c.xyz * 2.0) - float3(1.0);
    gMetallic = b.z;
    gRoughness = b.y;
    gEmissive = e.xyz;
    gOcclusion = d.x;
}

static inline __attribute__((always_inline))
float cascadeFilterRadius(thread const int& c, constant Frame& frame)
{
    if (frame.shadowLocal.z <= 0.0)
    {
        return frame.shadowAtlas.z;
    }
    float4x4 m0 = frame.cascadeMatrices[0];
    float4x4 m = frame.cascadeMatrices[c];
    float ratio = length(float3(m[0].x, m[1].x, m[2].x)) / length(float3(m0[0].x, m0[1].x, m0[2].x));
    return fast::max(frame.shadowLocal.w * ratio, fast::min(frame.shadowLocal.w, 1.0));
}

static inline __attribute__((always_inline))
float4 tileBounds(thread const float2& origin, thread const float2& size, constant Frame& frame)
{
    float2 halfTexel = frame.shadowAtlas.xy * 0.5;
    return float4(origin + halfTexel, (origin + size) - halfTexel);
}

static inline __attribute__((always_inline))
float shadowNoise(constant Frame& frame, thread float4& gl_FragCoord)
{
    float2 p = gl_FragCoord.xy + float2(5.588237762451171875 * frame.shadowParams.w);
    return fract(52.98291778564453125 * fract(dot(p, float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
}

static inline __attribute__((always_inline))
float shadowDisk(thread const float2& uv, thread const float& ref, thread const float4& bounds, thread const float& radius, thread const int& taps, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    float2 scale = frame.shadowAtlas.xy * radius;
    float angle = shadowNoise(frame, gl_FragCoord) * 6.283185482025146484375;
    float2 rot = float2(cos(angle), sin(angle));
    float inv = 1.0 / float(taps);
    float sum = 0.0;
    float total = 0.0;
    for (int i = 0; i < taps; i++)
    {
        float r2 = (float(i) + 0.5) * inv;
        float2 o = rot * sqrt(r2);
        float w = 1.0 - (0.5 * r2);
        float2 tap = fast::clamp(uv + (o * scale), bounds.xy, bounds.zw);
        float3 _637 = float3(tap, ref);
        sum += (w * spvDepthCast(shadowMap).sample_compare(shadowMapSmplr, _637.xy, _637.z));
        total += w;
        rot = float2((rot.x * (-0.7373688220977783203125)) - (rot.y * 0.675490319728851318359375), (rot.x * 0.675490319728851318359375) + (rot.y * (-0.7373688220977783203125)));
    }
    return sum / total;
}

static inline __attribute__((always_inline))
float shadowPCF(thread const float2& uv, thread const float& ref, thread const float4& bounds, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr)
{
    float2 texel = frame.shadowAtlas.xy;
    int radius = int(frame.shadowAtlas.z);
    if (radius <= 0)
    {
        float3 _383 = float3(fast::clamp(uv, bounds.xy, bounds.zw), ref);
        return spvDepthCast(shadowMap).sample_compare(shadowMapSmplr, _383.xy, _383.z);
    }
    float2 p = uv / texel;
    float2 base = floor(p + float2(0.5));
    float2 st = (p + float2(0.5)) - base;
    base = (base - float2(0.5)) * texel;
    spvUnsafeArray<float2, 3> w;
    spvUnsafeArray<float2, 3> o;
    int n;
    float norm;
    if (radius == 1)
    {
        w[0] = float2(3.0) - (st * 2.0);
        w[1] = float2(1.0) + (st * 2.0);
        o[0] = ((float2(2.0) - st) / w[0]) - float2(1.0);
        o[1] = (st / w[1]) + float2(1.0);
        n = 2;
        norm = 0.0625;
    }
    else
    {
        w[0] = float2(4.0) - (st * 3.0);
        w[1] = float2(7.0);
        w[2] = float2(1.0) + (st * 3.0);
        o[0] = ((float2(3.0) - (st * 2.0)) / w[0]) - float2(2.0);
        o[1] = (float2(3.0) + st) / w[1];
        o[2] = (st / w[2]) + float2(2.0);
        n = 3;
        norm = 0.0069444444961845874786376953125;
    }
    float sum = 0.0;
    for (int j = 0; j < n; j++)
    {
        for (int i = 0; i < n; i++)
        {
            float2 tap = fast::clamp(base + (float2(o[i].x, o[j].y) * texel), bounds.xy, bounds.zw);
            float3 _536 = float3(tap, ref);
            sum += ((w[i].x * w[j].y) * spvDepthCast(shadowMap).sample_compare(shadowMapSmplr, _536.xy, _536.z));
        }
    }
    return sum * norm;
}

static inline __attribute__((always_inline))
float shadowFilter(thread const float2& uv, thread const float& ref, thread const float4& bounds, thread const float& radius, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    int taps = int(frame.shadowLocal.z);
    if (taps > 0)
    {
        float2 param = uv;
        float param_1 = ref;
        float4 param_2 = bounds;
        float param_3 = radius;
        int param_4 = taps;
        return shadowDisk(param, param_1, param_2, param_3, param_4, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
    }
    float2 param_5 = uv;
    float param_6 = ref;
    float4 param_7 = bounds;
    return shadowPCF(param_5, param_6, param_7, frame, shadowMap, shadowMapSmplr);
}

static inline __attribute__((always_inline))
float tileShadowSoft(thread const float2& local, thread const float& ref, thread const float2& origin, thread const float2& size, thread const float& radius, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    float2 param = origin;
    float2 param_1 = size;
    float2 param_2 = origin + (local * size);
    float param_3 = ref;
    float4 param_4 = tileBounds(param, param_1, frame);
    float param_5 = radius;
    return shadowFilter(param_2, param_3, param_4, param_5, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
}

static inline __attribute__((always_inline))
float cascadeShadowSoft(thread const int& c, thread const float3& p, thread const float& radius, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    float3 local = (frame.cascadeMatrices[c] * float4(p, 1.0)).xyz;
    bool _798 = local.x < 0.0;
    bool _805;
    if (!_798)
    {
        _805 = local.x > 1.0;
    }
    else
    {
        _805 = _798;
    }
    bool _812;
    if (!_805)
    {
        _812 = local.y < 0.0;
    }
    else
    {
        _812 = _805;
    }
    bool _819;
    if (!_812)
    {
        _819 = local.y > 1.0;
    }
    else
    {
        _819 = _812;
    }
    if (_819)
    {
        return 1.0;
    }
    float2 origin = float2(float(c & 1), float(c >> 1)) * frame.shadowTiles.xy;
    float2 param = local.xy;
    float param_1 = fast::min(local.z, 1.0) - frame.cascadeBiases[c];
    float2 param_2 = origin;
    float2 param_3 = frame.shadowTiles.xy;
    float param_4 = radius;
    return tileShadowSoft(param, param_1, param_2, param_3, param_4, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
}

static inline __attribute__((always_inline))
float directionalShadow(thread const float3& p, thread const float3& ng, thread float3& tint, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    tint = float3(1.0);
    int count = int(frame.shadowInfo.x);
    float depth = dot(frame.shadowDepthRow.xyz, p) + frame.shadowDepthRow.w;
    int c = 0;
    for (;;)
    {
        bool _884 = c < (count - 1);
        bool _893;
        if (_884)
        {
            _893 = depth > frame.cascadeSplits[c];
        }
        else
        {
            _893 = _884;
        }
        if (_893)
        {
            c++;
            continue;
        }
        else
        {
            break;
        }
    }
    if (depth > frame.cascadeSplits[c])
    {
        return 1.0;
    }
    float nl = dot(ng, fast::normalize(frame.lightDir.xyz));
    float grazing = sqrt(fast::max(1.0 - (nl * nl), 0.0));
    int param = c;
    float r = cascadeFilterRadius(param, frame);
    int param_1 = c;
    float3 param_2 = p + (ng * (frame.cascadeNormalOffsets[c] * (1.0 + (r * grazing))));
    float param_3 = r;
    float s = cascadeShadowSoft(param_1, param_2, param_3, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
    float3 t = _952[c];
    float start = frame.cascadeBlendStarts[c];
    if (depth > start)
    {
        float f = (depth - start) / (frame.cascadeSplits[c] - start);
        if ((c + 1) < count)
        {
            int param_4 = c + 1;
            float r1 = cascadeFilterRadius(param_4, frame);
            int param_5 = c + 1;
            float3 param_6 = p + (ng * (frame.cascadeNormalOffsets[c + 1] * (1.0 + (r1 * grazing))));
            float param_7 = r1;
            s = mix(s, cascadeShadowSoft(param_5, param_6, param_7, frame, shadowMap, shadowMapSmplr, gl_FragCoord), f);
            t = mix(t, _952[c + 1], float3(f));
        }
        else
        {
            s = mix(s, 1.0, f);
        }
    }
    if (frame.shadowAtlas.w > 0.5)
    {
        tint = t;
    }
    return s;
}

static inline __attribute__((always_inline))
float contactShadow(thread const float3& p, thread const float3& n, thread const float3& l, constant Frame& frame, thread float4& gl_FragCoord, const device ContactShadowMask& contactMask)
{
    float facing = smoothstep(0.0, 0.0500000007450580596923828125, dot(n, l));
    if ((frame.shadowInfo.y < 0.5) || (facing <= 0.0))
    {
        return 1.0;
    }
    int shift = int(frame.shadowFaces.w);
    int2 pixel = int2(gl_FragCoord.xy);
    float2 at = float2(pixel) / float2(float(1 << shift));
    int2 base = pixel >> int2(shift);
    int width = int(frame.shadowInfo.y);
    float depth = dot(frame.shadowDepthRow.xyz, p) + frame.shadowDepthRow.w;
    float tolerance = (0.004999999888241291046142578125 * depth) + 0.001000000047497451305389404296875;
    float sum = 0.0;
    float total = 0.0;
    float nearest = 0.100000001490116119384765625 * depth;
    float nearestValue = 255.0;
    for (int y = -1; y <= 1; y++)
    {
        for (int x = -1; x <= 1; x++)
        {
            int2 q = base + int2(x, y);
            bool _1434 = q.x < 0;
            bool _1441;
            if (!_1434)
            {
                _1441 = q.y < 0;
            }
            else
            {
                _1441 = _1434;
            }
            bool _1449;
            if (!_1441)
            {
                _1449 = q.x >= width;
            }
            else
            {
                _1449 = _1441;
            }
            if (_1449)
            {
                continue;
            }
            float2 d = fast::max(float2(1.5) - abs(at - float2(q)), float2(0.0));
            float weight = d.x * d.y;
            uint word = contactMask.words[(q.y * width) + q.x];
            float difference = abs(as_type<float>(word & 4294967040u) - depth);
            if (difference < nearest)
            {
                nearest = difference;
                nearestValue = float(word & 255u);
            }
            if ((weight <= 0.0) || (difference > tolerance))
            {
                continue;
            }
            sum += (weight * float(word & 255u));
            total += weight;
        }
    }
    float _1528;
    if (total > 0.0)
    {
        _1528 = sum / (255.0 * total);
    }
    else
    {
        _1528 = nearestValue / 255.0;
    }
    float visibility = _1528;
    return mix(1.0, visibility, facing);
}

static inline __attribute__((always_inline))
float3 environmentDirection(thread const float3& d, thread const float2& cs)
{
    return float3((cs.x * d.x) - (cs.y * d.z), d.y, (cs.y * d.x) + (cs.x * d.z));
}

static inline __attribute__((always_inline))
void shBasis(thread const float3& d, thread spvUnsafeArray<float, 9>& y)
{
    y[0] = 0.2820949852466583251953125;
    y[1] = 0.48860299587249755859375 * d.y;
    y[2] = 0.48860299587249755859375 * d.z;
    y[3] = 0.48860299587249755859375 * d.x;
    y[4] = (1.09254801273345947265625 * d.x) * d.y;
    y[5] = (1.09254801273345947265625 * d.y) * d.z;
    y[6] = 0.3153919875621795654296875 * (((3.0 * d.z) * d.z) - 1.0);
    y[7] = (1.09254801273345947265625 * d.x) * d.z;
    y[8] = 0.546274006366729736328125 * ((d.x * d.x) - (d.y * d.y));
}

static inline __attribute__((always_inline))
float3 environmentIrradiance(thread const float3& n, sampler materialSampler, constant Frame& frame, texture2d<float> environmentAtlas)
{
    float3 param = n;
    float2 param_1 = frame.environment.zw;
    float3 param_2 = environmentDirection(param, param_1);
    spvUnsafeArray<float, 9> param_3;
    shBasis(param_2, param_3);
    spvUnsafeArray<float, 9> y = param_3;
    float3 sum = float3(0.0);
    for (int i = 0; i < 9; i++)
    {
        sum += (environmentAtlas.read(uint2((int2(496, 256) + int2(i, 0))), 0).xyz * y[i]);
    }
    return fast::max(sum, float3(0.0)) * frame.environment.y;
}

static inline __attribute__((always_inline))
float3 hemisphere(thread const float3& d, constant Frame& frame)
{
    return mix(frame.groundColor.xyz, frame.skyColor.xyz, float3((d.y * 0.5) + 0.5)) * frame.skyColor.w;
}

static inline __attribute__((always_inline))
int screenSpaceEffects(constant Frame& frame)
{
    return int(frame.screenSpace.w + 0.5);
}

static inline __attribute__((always_inline))
float3 screenSpaceOctDecode(thread const float2& p)
{
    float3 n = float3(p, (1.0 - abs(p.x)) - abs(p.y));
    if (n.z < 0.0)
    {
        float3 _1562 = n;
        float _1568 = n.x;
        float _1572 = n.y;
        float2 _1576 = (float2(1.0) - abs(_1562.yx)) * float2((_1568 >= 0.0) ? 1.0 : (-1.0), (_1572 >= 0.0) ? 1.0 : (-1.0));
        n.x = _1576.x;
        n.y = _1576.y;
    }
    return fast::normalize(n);
}

static inline __attribute__((always_inline))
float3 screenSpaceRGB9E5(thread const uint& v)
{
    float scale = exp2(float((int(v >> uint(27)) - 15) - 9));
    return float3(float(v & 511u), float((v >> uint(9)) & 511u), float((v >> uint(18)) & 511u)) * scale;
}

static inline __attribute__((always_inline))
bool screenSpaceLight(thread const float3& p, thread ScreenSpaceLight& s, constant Frame& frame, thread float4& gl_FragCoord, const device ScreenSpaceRecord& screenSpaceRecord)
{
    s.ao = 1.0;
    s.bent = float3(0.0, 1.0, 0.0);
    s.indirect = float3(0.0);
    s.fallback = 1.0;
    s.sharp = float3(0.0);
    s.blurred = float3(0.0);
    s.confidence = float2(0.0);
    if (frame.screenSpace.x < 0.5)
    {
        return false;
    }
    int width = int(frame.screenSpace.x);
    int height = int(frame.screenSpace.y);
    int count = width * height;
    int effects = screenSpaceEffects(frame);
    float2 at = float2(int2(gl_FragCoord.xy)) / float2(float(1 << int(frame.screenSpace.z)));
    int2 base = int2(floor(at));
    float2 f = at - float2(base);
    float _distance = length(frame.cameraPos.xyz - p);
    float tolerance = ((0.00999999977648258209228515625 * _distance) + 0.00999999977648258209228515625) + ((1.5 * fwidth(_distance)) * float(1 << int(frame.screenSpace.z)));
    float total = 0.0;
    float ao = 0.0;
    float fallback = 0.0;
    float3 bent = float3(0.0);
    float3 indirect = float3(0.0);
    float3 sharp = float3(0.0);
    float3 blurred = float3(0.0);
    float2 confidence = float2(0.0);
    for (int i = 0; i < 4; i++)
    {
        int2 corner = int2(i & 1, i >> 1);
        int2 q = min((base + corner), int2(width - 1, height - 1));
        int qi = (q.y * width) + q.x;
        uint word = screenSpaceRecord.words[qi];
        if (abs(as_type<float>(word & 4294967040u) - _distance) > tolerance)
        {
            continue;
        }
        float2 axis = mix(float2(1.0) - f, f, float2(corner));
        float w = fast::max(axis.x * axis.y, 0.00999999977648258209228515625);
        total += w;
        ao += (w * float(word & 255u));
        if ((effects & 1) != 0)
        {
            float2 param = unpack_snorm2x16_to_float(screenSpaceRecord.words[count + qi]);
            bent += (screenSpaceOctDecode(param) * w);
        }
        if ((effects & 2) != 0)
        {
            uint param_1 = screenSpaceRecord.words[(2 * count) + qi];
            indirect += (screenSpaceRGB9E5(param_1) * w);
            fallback += (w * as_type<float>(screenSpaceRecord.words[(3 * count) + qi]));
        }
        if ((effects & 4) != 0)
        {
            float2 c = float2(as_type<half2>(screenSpaceRecord.words[(5 * count) + qi]));
            uint param_2 = screenSpaceRecord.words[(4 * count) + qi];
            sharp += (screenSpaceRGB9E5(param_2) * (w * c.x));
            uint param_3 = screenSpaceRecord.words[(6 * count) + qi];
            blurred += (screenSpaceRGB9E5(param_3) * (w * c.y));
            confidence += (c * w);
        }
    }
    if (total < 9.9999997473787516355514526367188e-05)
    {
        return false;
    }
    s.ao = ao / (255.0 * total);
    if (dot(bent, bent) > 9.9999999392252902907785028219223e-09)
    {
        s.bent = fast::normalize(bent);
    }
    s.indirect = indirect / float3(total);
    s.fallback = fallback / total;
    float3 _1904;
    if (confidence.x > 9.9999997473787516355514526367188e-06)
    {
        _1904 = sharp / float3(confidence.x);
    }
    else
    {
        _1904 = float3(0.0);
    }
    s.sharp = _1904;
    float3 _1918;
    if (confidence.y > 9.9999997473787516355514526367188e-06)
    {
        _1918 = blurred / float3(confidence.y);
    }
    else
    {
        _1918 = float3(0.0);
    }
    s.blurred = _1918;
    s.confidence = confidence / float2(total);
    return true;
}

static inline __attribute__((always_inline))
float3 screenSpaceMultiBounce(thread const float& ao, thread const float3& albedo)
{
    float3 a = (albedo * 2.040400028228759765625) - float3(0.3323999941349029541015625);
    float3 b = (albedo * (-4.79510021209716796875)) + float3(0.6417000293731689453125);
    float3 c = (albedo * 2.755199909210205078125) + float3(0.69029998779296875);
    return fast::max(float3(ao), ((((a * ao) + b) * ao) + c) * ao);
}

static inline __attribute__((always_inline))
float3 screenSpaceIrradiance(thread const ScreenSpaceLight& s, thread const float3& ambient, thread const float3& albedo, constant Frame& frame)
{
    int effects = screenSpaceEffects(frame);
    float3 _1980;
    if ((effects & 1) != 0)
    {
        float param = s.ao;
        float3 param_1 = albedo;
        _1980 = screenSpaceMultiBounce(param, param_1);
    }
    else
    {
        _1980 = float3(1.0);
    }
    float3 occlusion = _1980;
    float3 occluded = ambient * occlusion;
    if ((effects & 2) == 0)
    {
        return occluded;
    }
    return mix(occluded, s.indirect + (occluded * s.fallback), float3(frame.screenSpaceParams.y));
}

static inline __attribute__((always_inline))
uint2 clusterLights(constant Frame& frame, thread float4& gl_FragCoord, thread float3& vWorldPos, constant LightCells& lightCells)
{
    float depth = dot(frame.viewDepth.xyz, vWorldPos) + frame.viewDepth.w;
    float2 tile = fast::clamp(floor(gl_FragCoord.xy * frame.clusterScale.xy), float2(0.0), frame.clusterGrid.xy - float2(1.0));
    float slice = fast::clamp(floor((log2(fast::max(depth, 9.9999999747524270787835121154785e-07)) * frame.clusterScale.z) + frame.clusterScale.w), 0.0, frame.clusterGrid.z - 1.0);
    uint cluster = uint((((slice * frame.clusterGrid.y) + tile.y) * frame.clusterGrid.x) + tile.x);
    uint cell = lightCells.data[cluster >> uint(2)][cluster & 3u];
    return uint2(cell & 65535u, cell >> uint(16));
}

static inline __attribute__((always_inline))
uint lightIndex(thread const uint& i, constant LightIndices& lightIndices)
{
    uint word = i / 3u;
    return (lightIndices.data[word >> uint(2)][word & 3u] >> ((i - (word * 3u)) * 10u)) & 1023u;
}

static inline __attribute__((always_inline))
float3 punctualRadiance(thread const uint& i, thread float3& l, constant LightPositions& lightPositions, thread float3& vWorldPos, constant LightColors& lightColors, constant LightDirections& lightDirections)
{
    float4 position = lightPositions.data[i];
    float3 toLight = position.xyz - vWorldPos;
    float d2 = dot(toLight, toLight);
    float x = d2 * position.w;
    float window = fast::clamp(1.0 - (x * x), 0.0, 1.0);
    l = toLight * rsqrt(fast::max(d2, 9.9999999392252902907785028219223e-09));
    float4 color = lightColors.data[i];
    float4 direction = lightDirections.data[i];
    float cone = fast::clamp((dot(-l, direction.xyz) * color.w) + direction.w, 0.0, 1.0);
    return color.xyz * ((((window * window) * cone) * cone) / fast::max(d2, 9.9999997473787516355514526367188e-05));
}

static inline __attribute__((always_inline))
float localShadow(thread const uint& index, thread const float3& p, thread const float3& ng, thread const float3& l, constant Frame& frame, texture2d<float> shadowMap, sampler shadowMapSmplr, thread float4& gl_FragCoord)
{
    uint spots = uint(frame.shadowInfo.z);
    if (index < spots)
    {
        float4 params = frame.spotShadowParams[index];
        float4 clip0 = frame.spotShadowMatrices[index] * float4(p, 1.0);
        float texel = params.z * fast::max(clip0.w, 0.0);
        float3 q = (p + (ng * (texel * frame.shadowLocal.x))) + (l * (texel * frame.shadowLocal.y));
        float4 clip = frame.spotShadowMatrices[index] * float4(q, 1.0);
        if (clip.w <= 0.0)
        {
            return 1.0;
        }
        float3 local = clip.xyz / float3(clip.w);
        bool _1107 = local.x < 0.0;
        bool _1114;
        if (!_1107)
        {
            _1114 = local.x > 1.0;
        }
        else
        {
            _1114 = _1107;
        }
        bool _1121;
        if (!_1114)
        {
            _1121 = local.y < 0.0;
        }
        else
        {
            _1121 = _1114;
        }
        bool _1128;
        if (!_1121)
        {
            _1128 = local.y > 1.0;
        }
        else
        {
            _1128 = _1121;
        }
        bool _1135;
        if (!_1128)
        {
            _1135 = local.z > 1.0;
        }
        else
        {
            _1135 = _1128;
        }
        if (_1135)
        {
            return 1.0;
        }
        float2 param = local.xy;
        float param_1 = local.z;
        float2 param_2 = params.xy;
        float2 param_3 = frame.shadowTiles.zw;
        float param_4 = frame.shadowLocal.w;
        return tileShadowSoft(param, param_1, param_2, param_3, param_4, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
    }
    uint point = index - spots;
    if (point >= uint(frame.shadowInfo.w))
    {
        return 1.0;
    }
    float4 position = frame.pointShadowPositions[point];
    float4 params_1 = frame.pointShadowParams[point];
    float texel_1 = position.w * length(p - position.xyz);
    float3 d = ((p + (ng * (texel_1 * frame.shadowLocal.x))) + (l * (texel_1 * frame.shadowLocal.y))) - position.xyz;
    float3 a = abs(d);
    bool _1214 = a.x >= a.y;
    bool _1222;
    if (_1214)
    {
        _1222 = a.x >= a.z;
    }
    else
    {
        _1222 = _1214;
    }
    int face;
    float m;
    if (_1222)
    {
        face = (d.x > 0.0) ? 0 : 1;
        m = a.x;
    }
    else
    {
        if (a.y >= a.z)
        {
            face = (d.y > 0.0) ? 2 : 3;
            m = a.y;
        }
        else
        {
            face = (d.z > 0.0) ? 4 : 5;
            m = a.z;
        }
    }
    if (m <= 0.0)
    {
        return 1.0;
    }
    float2 st = float2(dot(d, _1269[face]), dot(d, _1278[face])) / float2(m * frame.shadowFaces.z);
    float ref = params_1.z + (params_1.w / m);
    if (ref > 1.0)
    {
        return 1.0;
    }
    float2 origin = params_1.xy + (float2(float(spvSMod(face, 3)), float(face / 3)) * frame.shadowFaces.xy);
    float2 param_5 = float2(0.5 + (0.5 * st.x), 0.5 - (0.5 * st.y));
    float param_6 = ref;
    float2 param_7 = origin;
    float2 param_8 = frame.shadowFaces.xy;
    float param_9 = frame.shadowLocal.w;
    return tileShadowSoft(param_5, param_6, param_7, param_8, param_9, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
}

static inline __attribute__((always_inline))
float3 fresnelSchlick(thread const float3& f0, thread const float& VoH)
{
    float f = powr(1.0 - VoH, 5.0);
    return f0 + ((float3(1.0) - f0) * f);
}

static inline __attribute__((always_inline))
float distributionGGX(thread const float& NoH, thread const float& a)
{
    float a2 = a * a;
    float d = ((NoH * NoH) * (a2 - 1.0)) + 1.0;
    return a2 / ((3.1415927410125732421875 * d) * d);
}

static inline __attribute__((always_inline))
float visibilitySmithGGXCorrelated(thread const float& NoV, thread const float& NoL, thread const float& a)
{
    float a2 = a * a;
    float ggxV = NoL * sqrt(((NoV * NoV) * (1.0 - a2)) + a2);
    float ggxL = NoV * sqrt(((NoL * NoL) * (1.0 - a2)) + a2);
    return 0.5 / fast::max(ggxV + ggxL, 9.9999997473787516355514526367188e-06);
}

static inline __attribute__((always_inline))
float2 environmentBRDFTable(thread const float& NoV, thread const float& roughness, texture2d<float> brdfTable, sampler brdfSampler)
{
    float2 uv = ((float2(NoV, roughness) * 31.0) + float2(0.5)) / float2(32.0);
    return brdfTable.sample(brdfSampler, uv).xy;
}

static inline __attribute__((always_inline))
float2 equirectUV(thread const float3& d)
{
    return float2((precise::atan2(d.x, -d.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(d.y, -1.0, 1.0)) * 0.3183098733425140380859375);
}

static inline __attribute__((always_inline))
float3 sampleEquirect(texture2d<float> image, sampler s, thread const int4& region, thread const float2& uv)
{
    float2 p = (uv * float2(region.zw)) - float2(0.5);
    float2 f = floor(p);
    float2 t = p - f;
    int x0 = int(f.x);
    int y0 = int(f.y);
    if (x0 < 0)
    {
        x0 += region.z;
    }
    if (x0 >= region.z)
    {
        x0 -= region.z;
    }
    int _2187;
    if ((x0 + 1) == region.z)
    {
        _2187 = 0;
    }
    else
    {
        _2187 = x0 + 1;
    }
    int x1 = _2187;
    int y1 = min((y0 + 1), (region.w - 1));
    y0 = max(y0, 0);
    float3 a = image.read(uint2((region.xy + int2(x0, y0))), 0).xyz;
    float3 b = image.read(uint2((region.xy + int2(x1, y0))), 0).xyz;
    float3 c = image.read(uint2((region.xy + int2(x0, y1))), 0).xyz;
    float3 d = image.read(uint2((region.xy + int2(x1, y1))), 0).xyz;
    return mix(mix(a, b, float3(t.x)), mix(c, d, float3(t.x)), float3(t.y));
}

static inline __attribute__((always_inline))
float3 environmentRadiance(thread const float3& d, thread const float& roughness, sampler materialSampler, constant Frame& frame, texture2d<float> environmentAtlas)
{
    float3 param = d;
    float2 param_1 = frame.environment.zw;
    float3 param_2 = environmentDirection(param, param_1);
    float2 uv = equirectUV(param_2);
    float level0 = roughness * 5.0;
    int i = min(int(level0), 4);
    int4 param_3 = _2436[i];
    float2 param_4 = uv;
    float3 a = sampleEquirect(environmentAtlas, materialSampler, param_3, param_4);
    int4 param_5 = _2436[i + 1];
    float2 param_6 = uv;
    float3 b = sampleEquirect(environmentAtlas, materialSampler, param_5, param_6);
    return mix(a, b, float3(level0 - float(i))) * frame.environment.y;
}

static inline __attribute__((always_inline))
float2 environmentBRDF(thread const float& NoV, thread const float& roughness)
{
    float4 r = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * roughness) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
    float a004 = (fast::min(r.x * r.x, exp2((-9.27999973297119140625) * NoV)) * r.x) + r.y;
    return (float2(-1.03999996185302734375, 1.03999996185302734375) * a004) + r.zw;
}

static inline __attribute__((always_inline))
float3 planarReflected(thread const float3& fallback, thread const float3& n, thread const float3& ng, thread const float& roughness, sampler materialSampler, texture2d<float> occlusionMap, constant Frame& frame, thread float3& vWorldPos)
{
    float3 pn = frame.reflectionPlane.xyz;
    float tolerance = frame.reflectionExtra.x;
    float onPlane = 1.0 - smoothstep(tolerance * 0.5, tolerance, abs(dot(pn, vWorldPos) - frame.reflectionPlane.w));
    float facing = smoothstep(0.5, 0.89999997615814208984375, dot(ng, pn));
    float glossy = 1.0 - smoothstep(frame.reflectionParams.y * 0.5, frame.reflectionParams.y, roughness);
    float weight = ((frame.reflectionParams.x * onPlane) * facing) * glossy;
    if (weight <= 0.0)
    {
        return fallback;
    }
    float3 p = vWorldPos + ((n - (pn * dot(n, pn))) * frame.reflectionParams.w);
    float4 clip = frame.reflectionViewProj * float4(p, 1.0);
    float2 uv = ((float2(clip.x, -clip.y) / float2(clip.w)) * 0.5) + float2(0.5);
    float radius = frame.reflectionParams.z * roughness;
    float3 sum = float3(0.0);
    float coverage = 0.0;
    for (int i = 0; i < 12; i++)
    {
        float r = sqrt((float(i) + 0.5) / 12.0) * radius;
        float a = float(i) * 2.3999631404876708984375;
        float2 tap = uv + (float2(cos(a) * frame.reflectionExtra.y, sin(a)) * r);
        float2 inside = fast::min(tap, float2(1.0) - tap);
        float edge = smoothstep(0.0, 0.039999999105930328369140625, fast::min(inside.x, inside.y));
        float4 t = occlusionMap.sample(materialSampler, fast::clamp(tap, float2(0.0), float2(1.0)), level(0.0));
        sum += ((t.xyz / (float3(1.0) - fast::min(t.xyz, float3(0.99500000476837158203125)))) * edge);
        coverage += (t.w * edge);
    }
    float3 planar = (sum / float3(12.0)) + (fallback * (1.0 - (coverage / 12.0)));
    return mix(fallback, planar, float3(weight));
}

static inline __attribute__((always_inline))
float3 screenSpaceReflection(thread const ScreenSpaceLight& s, thread const float3& ambient, thread const float3& r, thread const float& roughness, constant Frame& frame)
{
    int effects = screenSpaceEffects(frame);
    float3 fallback = ambient;
    if ((effects & 1) != 0)
    {
        float coneCos = sqrt(fast::clamp(1.0 - s.ao, 0.0, 1.0));
        fallback *= smoothstep((coneCos - 0.20000000298023223876953125) - roughness, coneCos, dot(s.bent, r));
    }
    if ((effects & 4) == 0)
    {
        return fallback;
    }
    float maxRoughness = fast::max(frame.screenSpaceParams.w, 0.00999999977648258209228515625);
    float level0 = fast::clamp(roughness / (0.5 * maxRoughness), 0.0, 1.0);
    float3 traced = mix(s.sharp, s.blurred, float3(level0));
    float weight = mix(s.confidence.x, s.confidence.y, level0) * (1.0 - smoothstep(0.60000002384185791015625 * maxRoughness, maxRoughness, roughness));
    return mix(fallback, traced, float3(fast::clamp(weight * frame.screenSpaceParams.z, 0.0, 1.0)));
}

static inline __attribute__((always_inline))
float2 motionVector(thread const float4& current, thread const float4& previous)
{
    if (previous.w <= 0.0)
    {
        return float2(0.0);
    }
    return ((previous.xy / float2(previous.w)) - (current.xy / float2(current.w))) * float2(0.5, -0.5);
}

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant MaterialData& material [[buffer(2)]], constant LightPositions& lightPositions [[buffer(3)]], constant LightColors& lightColors [[buffer(4)]], constant LightDirections& lightDirections [[buffer(5)]], constant LightCells& lightCells [[buffer(6)]], constant LightIndices& lightIndices [[buffer(7)]], constant Frame& frame [[buffer(15)]], constant MaterialGraphPush& graphPush [[buffer(16)]], const device MaterialGraphValues& graphValues [[buffer(20)]], const device ContactShadowMask& contactMask [[buffer(22)]], const device ScreenSpaceRecord& screenSpaceRecord [[buffer(24)]], texture2d<float> shadowMap [[texture(0)]], texture2d<float> baseColorMap [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(2)]], texture2d<float> normalMap [[texture(3)]], texture2d<float> occlusionMap [[texture(4)]], texture2d<float> emissiveMap [[texture(5)]], texture2d<float> environmentAtlas [[texture(6)]], texture2d<float> brdfTable [[texture(7)]], sampler shadowMapSmplr [[sampler(0)]], sampler materialSampler [[sampler(1)]], sampler brdfSampler [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 gUV = in.vUV;
    float3 gPosition = in.vWorldPos;
    float3 gNormal = fast::normalize(in.vNormal);
    float3 gView = fast::normalize(frame.cameraPos.xyz - in.vWorldPos);
    float4 gVertexColor = in.vColor;
    float gTime = graphPush.params.x;
    float3 gBaseColor;
    float gOpacity;
    float3 gNormalTS;
    float gMetallic;
    float gRoughness;
    float3 gEmissive;
    float gOcclusion;
    graphSurface(baseColorMap, materialSampler, gUV, metallicRoughnessMap, normalMap, occlusionMap, emissiveMap, graphValues, gBaseColor, gVertexColor, gPosition, gNormal, gView, gTime, gOpacity, gNormalTS, gMetallic, gRoughness, gEmissive, gOcclusion);
    float3 albedo = in.vColor.xyz * fast::max(gBaseColor, float3(0.0));
    float opacity = in.vColor.w * fast::clamp(gOpacity, 0.0, 1.0);
    if (graphPush.params.y > 0.5)
    {
        if (gOpacity < graphPush.params.z)
        {
            discard_fragment();
        }
        opacity = in.vColor.w;
    }
    float3 n = fast::normalize(in.vNormal);
    float3 gt = in.vTangent.xyz - (n * dot(n, in.vTangent.xyz));
    bool _3038 = dot(gt, gt) > 9.9999999600419720025001879548654e-13;
    bool _3045;
    if (_3038)
    {
        _3045 = dot(gNormalTS, gNormalTS) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _3045 = _3038;
    }
    if (_3045)
    {
        gt = fast::normalize(gt);
        float3 gb = cross(n, gt) * ((in.vTangent.w < 0.0) ? (-1.0) : 1.0);
        float3 m = fast::normalize(gNormalTS);
        n = fast::normalize(((gt * m.x) + (gb * m.y)) + (n * m.z));
    }
    bool pbr = material.emissive.w > 0.5;
    float _3087;
    if (pbr)
    {
        _3087 = fast::clamp(material.params.z, 0.0, 1.0);
    }
    else
    {
        _3087 = 0.0;
    }
    float translucency = _3087;
    bool _3102;
    if (pbr)
    {
        _3102 = !gl_FrontFacing;
    }
    else
    {
        _3102 = pbr;
    }
    if (_3102 && (translucency <= 0.0))
    {
        n = -n;
    }
    float3 l = fast::normalize(frame.lightDir.xyz);
    float3 v = fast::normalize(frame.cameraPos.xyz - in.vWorldPos);
    float3 h = fast::normalize(l + v);
    float3 ng = fast::normalize(in.vNormal) * (gl_FrontFacing ? 1.0 : (-1.0));
    bool receivesShadows = in.vParams.x > 0.5;
    float shadow = 1.0;
    if ((frame.lightColor.w > 0.5) && receivesShadows)
    {
        float3 param = in.vWorldPos;
        float3 param_1 = ng;
        float3 param_2;
        float _3152 = directionalShadow(param, param_1, param_2, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
        float3 cascadeTint = param_2;
        shadow = _3152;
        if (shadow > 0.0)
        {
            float3 param_3 = in.vWorldPos;
            float3 param_4 = n;
            float3 param_5 = l;
            shadow *= contactShadow(param_3, param_4, param_5, frame, gl_FragCoord, contactMask);
        }
        albedo *= cascadeTint;
    }
    float3 light = frame.lightColor.xyz * frame.lightDir.w;
    float ao = fast::clamp(gOcclusion, 0.0, 1.0);
    float vertexAO = abs(in.vTangent.w);
    if (vertexAO > 0.0)
    {
        ao *= fast::min(vertexAO, 1.0);
    }
    float3 color;
    if (!pbr)
    {
        float ndotl = dot(n, l);
        float3 diffuse = light * fast::max(ndotl, 0.0);
        float3 specular = light * ((powr(fast::max(dot(n, h), 0.0), material.params.w) * material.params.z) * step(0.0, ndotl));
        float3 _3225;
        if (frame.environment.x > 0.5)
        {
            float3 param_6 = n;
            _3225 = environmentIrradiance(param_6, materialSampler, frame, environmentAtlas);
        }
        else
        {
            float3 param_7 = n;
            _3225 = hemisphere(param_7, frame);
        }
        float3 skyIrradiance = _3225;
        color = (albedo * ((skyIrradiance * ao) + (diffuse * shadow))) + (specular * shadow);
        float3 ambientIrradiance = skyIrradiance;
        float3 param_8 = in.vWorldPos;
        ScreenSpaceLight param_9;
        bool _3256 = screenSpaceLight(param_8, param_9, frame, gl_FragCoord, screenSpaceRecord);
        ScreenSpaceLight screenSpace = param_9;
        if (_3256)
        {
            ScreenSpaceLight param_10 = screenSpace;
            float3 param_11 = ambientIrradiance;
            float3 param_12 = albedo;
            color += ((albedo * (screenSpaceIrradiance(param_10, param_11, param_12, frame) - ambientIrradiance)) * ao);
        }
        if (frame.clusterGrid.w > 0.5)
        {
            uint2 cell = clusterLights(frame, gl_FragCoord, in.vWorldPos, lightCells);
            float3 param_15;
            for (uint i = cell.x; i < (cell.x + cell.y); i++)
            {
                uint param_13 = i;
                uint li = lightIndex(param_13, lightIndices);
                uint param_14 = li;
                float3 _3307 = punctualRadiance(param_14, param_15, lightPositions, in.vWorldPos, lightColors, lightDirections);
                float3 pl = param_15;
                float3 radiance = _3307;
                if (receivesShadows)
                {
                    uint param_16 = li;
                    float3 param_17 = in.vWorldPos;
                    float3 param_18 = ng;
                    float3 param_19 = pl;
                    radiance *= localShadow(param_16, param_17, param_18, param_19, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
                }
                float pndotl = dot(n, pl);
                float3 ph = fast::normalize(pl + v);
                color += (((albedo * fast::max(pndotl, 0.0)) * radiance) + (radiance * ((powr(fast::max(dot(n, ph), 0.0), material.params.w) * material.params.z) * step(0.0, pndotl))));
            }
        }
    }
    else
    {
        float metallic = fast::clamp(gMetallic, 0.0, 1.0);
        float roughness = fast::clamp(gRoughness, 0.04500000178813934326171875, 1.0);
        float a = roughness * roughness;
        float3 diffuseColor = albedo * (1.0 - metallic);
        float3 f0 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
        float3 sn = n;
        if (translucency > 0.0)
        {
            float3 face = cross(dfdx(in.vWorldPos), dfdy(in.vWorldPos));
            if (dot(face, face) > 9.9999996826552253889678874634872e-21)
            {
                sn = fast::normalize((fast::normalize(face) * ((dot(face, v) < 0.0) ? (-1.0) : 1.0)) + (n - fast::normalize(in.vNormal)));
            }
        }
        float NoV = fast::max(dot(sn, v), 9.9999997473787516355514526367188e-05);
        float NoL = fast::clamp(dot(n, l), 0.0, 1.0);
        float sNoL = fast::clamp(dot(sn, l), 0.0, 1.0);
        float NoH = fast::clamp(dot(sn, h), 0.0, 1.0);
        float VoH = fast::clamp(dot(v, h), 0.0, 1.0);
        if (translucency > 0.0)
        {
            NoV = fast::max(NoV, 0.5);
            VoH = fast::max(VoH, 0.5);
        }
        float3 param_20 = f0;
        float param_21 = VoH;
        float3 F = fresnelSchlick(param_20, param_21);
        float param_22 = NoH;
        float param_23 = a;
        float param_24 = NoV;
        float param_25 = sNoL;
        float param_26 = a;
        float3 specular_1 = (F * (distributionGGX(param_22, param_23) * visibilitySmithGGXCorrelated(param_24, param_25, param_26))) * 3.1415927410125732421875;
        float3 direct = (((((float3(1.0) - F) * diffuseColor) * NoL) + (specular_1 * sNoL)) * light) * shadow;
        if (translucency > 0.0)
        {
            float through = fast::clamp(-dot(sn, l), 0.0, 1.0);
            float toward = powr(fast::clamp(dot(-v, l), 0.0, 1.0), 3.0);
            direct += (((((diffuseColor * light) * shadow) * translucency) * through) * (0.3499999940395355224609375 + (0.64999997615814208984375 * toward)));
        }
        float2 dfg;
        float3 irradiance;
        float3 reflected;
        if (frame.environment.x > 0.5)
        {
            float param_27 = NoV;
            float param_28 = roughness;
            dfg = environmentBRDFTable(param_27, param_28, brdfTable, brdfSampler);
            float3 param_29 = n;
            irradiance = environmentIrradiance(param_29, materialSampler, frame, environmentAtlas);
            float3 param_30 = reflect(-v, sn);
            float param_31 = roughness;
            reflected = environmentRadiance(param_30, param_31, materialSampler, frame, environmentAtlas);
        }
        else
        {
            float param_32 = NoV;
            float param_33 = roughness;
            dfg = environmentBRDF(param_32, param_33);
            float3 param_34 = n;
            irradiance = hemisphere(param_34, frame);
            float3 param_35 = reflect(-v, sn);
            reflected = mix(hemisphere(param_35, frame), irradiance, float3(roughness));
        }
        bool _3564 = material.flags.w > 0.5;
        bool _3570;
        if (_3564)
        {
            _3570 = frame.reflectionExtra.z > 0.5;
        }
        else
        {
            _3570 = _3564;
        }
        if (_3570)
        {
            float3 param_36 = reflected;
            float3 param_37 = n;
            float3 param_38 = ng;
            float param_39 = roughness;
            reflected = planarReflected(param_36, param_37, param_38, param_39, materialSampler, occlusionMap, frame, in.vWorldPos);
        }
        float3 specularAmbient = (f0 * dfg.x) + float3(dfg.y);
        float3 ambient = ((((float3(1.0) - specularAmbient) * diffuseColor) * irradiance) + (specularAmbient * reflected)) * ao;
        color = direct + ambient;
        float3 ambientIrradiance_1 = irradiance;
        float3 ambientReflected = reflected;
        float3 param_40 = in.vWorldPos;
        ScreenSpaceLight param_41;
        bool _3615 = screenSpaceLight(param_40, param_41, frame, gl_FragCoord, screenSpaceRecord);
        ScreenSpaceLight screenSpace_1 = param_41;
        if (_3615)
        {
            ScreenSpaceLight param_42 = screenSpace_1;
            float3 param_43 = ambientIrradiance_1;
            float3 param_44 = diffuseColor;
            float3 ssIrradiance = screenSpaceIrradiance(param_42, param_43, param_44, frame);
            ScreenSpaceLight param_45 = screenSpace_1;
            float3 param_46 = ambientReflected;
            float3 param_47 = reflect(-v, sn);
            float param_48 = roughness;
            float3 ssReflected = screenSpaceReflection(param_45, param_46, param_47, param_48, frame);
            color += (((((float3(1.0) - specularAmbient) * diffuseColor) * (ssIrradiance - ambientIrradiance_1)) + (specularAmbient * (ssReflected - ambientReflected))) * ao);
        }
        if (frame.clusterGrid.w > 0.5)
        {
            uint2 cell_1 = clusterLights(frame, gl_FragCoord, in.vWorldPos, lightCells);
            float3 param_51;
            for (uint i_1 = cell_1.x; i_1 < (cell_1.x + cell_1.y); i_1++)
            {
                uint param_49 = i_1;
                uint li_1 = lightIndex(param_49, lightIndices);
                uint param_50 = li_1;
                float3 _3689 = punctualRadiance(param_50, param_51, lightPositions, in.vWorldPos, lightColors, lightDirections);
                float3 pl_1 = param_51;
                float3 radiance_1 = _3689;
                if (receivesShadows)
                {
                    uint param_52 = li_1;
                    float3 param_53 = in.vWorldPos;
                    float3 param_54 = ng;
                    float3 param_55 = pl_1;
                    radiance_1 *= localShadow(param_52, param_53, param_54, param_55, frame, shadowMap, shadowMapSmplr, gl_FragCoord);
                }
                float3 ph_1 = fast::normalize(pl_1 + v);
                float pNoL = fast::clamp(dot(n, pl_1), 0.0, 1.0);
                float pNoH = fast::clamp(dot(n, ph_1), 0.0, 1.0);
                float3 param_56 = f0;
                float param_57 = fast::clamp(dot(v, ph_1), 0.0, 1.0);
                float3 pF = fresnelSchlick(param_56, param_57);
                float param_58 = pNoH;
                float param_59 = a;
                float param_60 = NoV;
                float param_61 = pNoL;
                float param_62 = a;
                float3 pSpecular = (pF * (distributionGGX(param_58, param_59) * visibilitySmithGGXCorrelated(param_60, param_61, param_62))) * 3.1415927410125732421875;
                color += (((((float3(1.0) - pF) * diffuseColor) + pSpecular) * pNoL) * radiance_1);
            }
        }
    }
    color = mix(color, albedo, float3(material.params.y));
    color += (fast::max(gEmissive, float3(0.0)) * (float3(1.0) + in.vParams.yzw));
    float dist = length(frame.cameraPos.xyz - in.vWorldPos);
    float fog = 1.0 - exp((-dist) * frame.fogColor.w);
    if (frame.groundColor.w != 0.0)
    {
        float k = frame.groundColor.w;
        float3 toEye = in.vWorldPos - frame.cameraPos.xyz;
        float x = k * toEye.y;
        float _3812;
        if (abs(x) < 9.9999997473787516355514526367188e-05)
        {
            _3812 = 1.0 - (0.5 * x);
        }
        else
        {
            _3812 = (1.0 - exp(fast::min(-x, 60.0))) / x;
        }
        float span = _3812;
        float atEye = frame.fogColor.w * exp(fast::min((-k) * (frame.cameraPos.y - frame.cameraPos.w), 30.0));
        fog = 1.0 - exp(((-dist) * atEye) * span);
    }
    float3 rgb = mix(color, frame.fogColor.xyz, float3(fog));
    if (frame.reflectionExtra.w > 0.5)
    {
        rgb /= (float3(1.0) + rgb);
    }
    out.outColor = float4(rgb, opacity);
    float4 param_63 = in.vCurrentClip;
    float4 param_64 = in.vPreviousClip;
    out.outMotion = motionVector(param_63, param_64);
    return out;
}

