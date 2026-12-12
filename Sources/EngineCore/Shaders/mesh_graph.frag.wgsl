// Generated from mesh_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b6b0430aaa1423cf
// glsl-fnv1a64: cdc6289118c22086

diagnostic(off, derivative_uniformity);

struct ScreenSpaceLight {
    ao: f32,
    bent: vec3<f32>,
    indirect: vec3<f32>,
    fallback: f32,
    sharp: vec3<f32>,
    blurred: vec3<f32>,
    confidence: vec2<f32>,
}

struct MaterialGraphValues {
    values: array<vec4<f32>>,
}

struct Frame {
    viewProj: mat4x4<f32>,
    lightViewProj: mat4x4<f32>,
    currentViewProj: mat4x4<f32>,
    previousViewProj: mat4x4<f32>,
    lightDir: vec4<f32>,
    lightColor: vec4<f32>,
    cameraPos: vec4<f32>,
    fogColor: vec4<f32>,
    skyColor: vec4<f32>,
    groundColor: vec4<f32>,
    shadowParams: vec4<f32>,
    viewDepth: vec4<f32>,
    clusterScale: vec4<f32>,
    clusterGrid: vec4<f32>,
    cascadeMatrices: array<mat4x4<f32>, 4>,
    spotShadowMatrices: array<mat4x4<f32>, 8>,
    cascadeSplits: vec4<f32>,
    cascadeBlendStarts: vec4<f32>,
    cascadeNormalOffsets: vec4<f32>,
    cascadeBiases: vec4<f32>,
    shadowDepthRow: vec4<f32>,
    shadowInfo: vec4<f32>,
    shadowAtlas: vec4<f32>,
    shadowTiles: vec4<f32>,
    shadowFaces: vec4<f32>,
    shadowLocal: vec4<f32>,
    spotShadowParams: array<vec4<f32>, 8>,
    pointShadowPositions: array<vec4<f32>, 4>,
    pointShadowParams: array<vec4<f32>, 4>,
    environment: vec4<f32>,
    reflectionViewProj: mat4x4<f32>,
    reflectionPlane: vec4<f32>,
    reflectionParams: vec4<f32>,
    reflectionExtra: vec4<f32>,
    probes: vec4<f32>,
    screenSpace: vec4<f32>,
    screenSpaceParams: vec4<f32>,
}

struct ContactShadowMask {
    words: array<u32>,
}

struct ScreenSpaceRecord {
    words: array<u32>,
}

struct LightPositions {
    data: array<vec4<f32>, 1024>,
}

struct LightColors {
    data: array<vec4<f32>, 1024>,
}

struct LightDirections {
    data: array<vec4<f32>, 1024>,
}

struct LightCells {
    data: array<vec4<u32>, 1024>,
}

struct LightIndices {
    data: array<vec4<u32>, 1024>,
}

struct MaterialGraphPush {
    params: vec4<f32>,
}

struct MaterialData {
    baseColor: vec4<f32>,
    params: vec4<f32>,
    uvRow0_: vec4<f32>,
    uvRow1_: vec4<f32>,
    surface: vec4<f32>,
    emissive: vec4<f32>,
    flags: vec4<f32>,
    triplanar: vec4<f32>,
}

struct ProbeData {
    words: array<vec4<u32>>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(9) 
var baseColorMap: texture_2d<f32>;
@group(2) @binding(17) 
var materialSampler: sampler;
var<private> gUV: vec2<f32>;
@group(2) @binding(10) 
var metallicRoughnessMap: texture_2d<f32>;
@group(2) @binding(11) 
var normalMap: texture_2d<f32>;
@group(2) @binding(12) 
var occlusionMap: texture_2d<f32>;
@group(2) @binding(13) 
var emissiveMap: texture_2d<f32>;
@group(2) @binding(24) 
var<storage> graphValues: MaterialGraphValues;
var<private> gBaseColor: vec3<f32>;
var<private> gVertexColor: vec4<f32>;
var<private> gPosition: vec3<f32>;
var<private> gNormal: vec3<f32>;
var<private> gView: vec3<f32>;
var<private> gTime: f32;
var<private> gOpacity: f32;
var<private> gNormalTS: vec3<f32>;
var<private> gMetallic: f32;
var<private> gRoughness: f32;
var<private> gEmissive: vec3<f32>;
var<private> gOcclusion: f32;
@group(0) @binding(0) 
var<uniform> frame: Frame;
@group(1) @binding(1) 
var shadowMap_sampler: sampler_comparison;
@group(1) @binding(0) 
var shadowMap_image: texture_depth_2d;
var<private> gl_FragCoord_1: vec4<f32>;
@group(2) @binding(26) 
var<storage> contactMask: ContactShadowMask;
@group(2) @binding(28) 
var<storage> screenSpaceRecord: ScreenSpaceRecord;
@group(2) @binding(14) 
var environmentAtlas: texture_2d<f32>;
@group(2) @binding(15) 
var brdfTable: texture_2d<f32>;
@group(2) @binding(23) 
var brdfSampler: sampler;
@group(2) @binding(3) 
var<uniform> lightPositions: LightPositions;
var<private> vWorldPos_1: vec3<f32>;
@group(2) @binding(4) 
var<uniform> lightColors: LightColors;
@group(2) @binding(5) 
var<uniform> lightDirections: LightDirections;
@group(2) @binding(6) 
var<uniform> lightCells: LightCells;
@group(2) @binding(7) 
var<uniform> lightIndices: LightIndices;
var<private> vUV_1: vec2<f32>;
var<private> vNormal_1: vec3<f32>;
var<private> vColor_1: vec4<f32>;
@group(3) @binding(0) 
var<uniform> graphPush: MaterialGraphPush;
var<private> vTangent_1: vec4<f32>;
@group(2) @binding(2) 
var<uniform> material: MaterialData;
var<private> gl_FrontFacing_1: bool;
var<private> vParams_1: vec4<f32>;
var<private> outColor: vec4<f32>;
var<private> outMotion: vec2<f32>;
var<private> vCurrentClip_1: vec4<f32>;
var<private> vPreviousClip_1: vec4<f32>;
@group(2) @binding(25) 
var<storage> probeData: ProbeData;

fn motionVector_u0028_vf4_u003b_vf4_u003b(current: ptr<function, vec4<f32>>, previous: ptr<function, vec4<f32>>) -> vec2<f32> {
    let _e228 = (*previous)[3u];
    if (_e228 <= 0f) {
        return vec2<f32>(0f, 0f);
    }
    let _e230 = (*previous);
    let _e233 = (*previous)[3u];
    let _e236 = (*current);
    let _e239 = (*current)[3u];
    return (((_e230.xy / vec2(_e233)) - (_e236.xy / vec2(_e239))) * vec2<f32>(0.5f, -0.5f));
}

fn screenSpaceEffects_u0028_() -> i32 {
    let _e227 = frame.screenSpace[3u];
    return i32((_e227 + 0.5f));
}

fn screenSpaceReflection_u0028_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b_vf3_u003b_vf3_u003b_f1_u003b(s: ptr<function, ScreenSpaceLight>, ambient: ptr<function, vec3<f32>>, r: ptr<function, vec3<f32>>, roughness: ptr<function, f32>) -> vec3<f32> {
    var effects: i32;
    var fallback: vec3<f32>;
    var coneCos: f32;
    var maxRoughness: f32;
    var level: f32;
    var traced: vec3<f32>;
    var weight: f32;

    let _e236 = screenSpaceEffects_u0028_();
    effects = _e236;
    let _e237 = (*ambient);
    fallback = _e237;
    let _e238 = effects;
    if ((_e238 & 1i) != 0i) {
        let _e242 = (*s).ao;
        coneCos = sqrt(clamp((1f - _e242), 0f, 1f));
        let _e246 = coneCos;
        let _e248 = (*roughness);
        let _e250 = coneCos;
        let _e252 = (*s).bent;
        let _e253 = (*r);
        let _e256 = fallback;
        fallback = (_e256 * smoothstep(((_e246 - 0.2f) - _e248), _e250, dot(_e252, _e253)));
    }
    let _e258 = effects;
    if ((_e258 & 4i) == 0i) {
        let _e261 = fallback;
        return _e261;
    }
    let _e264 = frame.screenSpaceParams[3u];
    maxRoughness = max(_e264, 0.01f);
    let _e266 = (*roughness);
    let _e267 = maxRoughness;
    level = clamp((_e266 / (0.5f * _e267)), 0f, 1f);
    let _e272 = (*s).sharp;
    let _e274 = (*s).blurred;
    let _e275 = level;
    traced = mix(_e272, _e274, vec3(_e275));
    let _e280 = (*s).confidence[0u];
    let _e283 = (*s).confidence[1u];
    let _e284 = level;
    let _e286 = maxRoughness;
    let _e288 = maxRoughness;
    let _e289 = (*roughness);
    weight = (mix(_e280, _e283, _e284) * (1f - smoothstep((0.6f * _e286), _e288, _e289)));
    let _e293 = fallback;
    let _e294 = traced;
    let _e295 = weight;
    let _e298 = frame.screenSpaceParams[2u];
    return mix(_e293, _e294, vec3(clamp((_e295 * _e298), 0f, 1f)));
}

fn planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b(fallback_1: ptr<function, vec3<f32>>, n: ptr<function, vec3<f32>>, ng: ptr<function, vec3<f32>>, roughness_1: ptr<function, f32>) -> vec3<f32> {
    var pn: vec3<f32>;
    var tolerance: f32;
    var onPlane: f32;
    var facing: f32;
    var glossy: f32;
    var weight_1: f32;
    var p: vec3<f32>;
    var clip: vec4<f32>;
    var uv: vec2<f32>;
    var radius: f32;
    var sum: vec3<f32>;
    var coverage: f32;
    var i: i32;
    var r_1: f32;
    var a: f32;
    var tap: vec2<f32>;
    var inside: vec2<f32>;
    var edge: f32;
    var t: vec4<f32>;
    var planar: vec3<f32>;

    let _e250 = frame.reflectionPlane;
    pn = _e250.xyz;
    let _e254 = frame.reflectionExtra[0u];
    tolerance = _e254;
    let _e255 = tolerance;
    let _e257 = tolerance;
    let _e258 = pn;
    let _e259 = vWorldPos_1;
    let _e263 = frame.reflectionPlane[3u];
    onPlane = (1f - smoothstep((_e255 * 0.5f), _e257, abs((dot(_e258, _e259) - _e263))));
    let _e268 = (*ng);
    let _e269 = pn;
    facing = smoothstep(0.5f, 0.9f, dot(_e268, _e269));
    let _e274 = frame.reflectionParams[1u];
    let _e278 = frame.reflectionParams[1u];
    let _e279 = (*roughness_1);
    glossy = (1f - smoothstep((_e274 * 0.5f), _e278, _e279));
    let _e284 = frame.reflectionParams[0u];
    let _e285 = onPlane;
    let _e287 = facing;
    let _e289 = glossy;
    weight_1 = (((_e284 * _e285) * _e287) * _e289);
    let _e291 = weight_1;
    if (_e291 <= 0f) {
        let _e293 = (*fallback_1);
        return _e293;
    }
    let _e294 = vWorldPos_1;
    let _e295 = (*n);
    let _e296 = pn;
    let _e297 = (*n);
    let _e298 = pn;
    let _e304 = frame.reflectionParams[3u];
    p = (_e294 + ((_e295 - (_e296 * dot(_e297, _e298))) * _e304));
    let _e308 = frame.reflectionViewProj;
    let _e309 = p;
    clip = (_e308 * vec4<f32>(_e309.x, _e309.y, _e309.z, 1f));
    let _e316 = clip[0u];
    let _e318 = clip[1u];
    let _e322 = clip[3u];
    uv = (((vec2<f32>(_e316, -(_e318)) / vec2(_e322)) * 0.5f) + vec2(0.5f));
    let _e330 = frame.reflectionParams[2u];
    let _e331 = (*roughness_1);
    radius = (_e330 * _e331);
    sum = vec3<f32>(0f, 0f, 0f);
    coverage = 0f;
    i = 0i;
    loop {
        let _e333 = i;
        if (_e333 < 12i) {
            let _e335 = i;
            let _e340 = radius;
            r_1 = (sqrt(((f32(_e335) + 0.5f) / 12f)) * _e340);
            let _e342 = i;
            a = (f32(_e342) * 2.3999631f);
            let _e345 = uv;
            let _e346 = a;
            let _e350 = frame.reflectionExtra[1u];
            let _e352 = a;
            let _e355 = r_1;
            tap = (_e345 + (vec2<f32>((cos(_e346) * _e350), sin(_e352)) * _e355));
            let _e358 = tap;
            let _e359 = tap;
            inside = min(_e358, (vec2(1f) - _e359));
            let _e364 = inside[0u];
            let _e366 = inside[1u];
            edge = smoothstep(0f, 0.04f, min(_e364, _e366));
            let _e369 = tap;
            let _e373 = textureSampleLevel(occlusionMap, materialSampler, clamp(_e369, vec2(0f), vec2(1f)), 0f);
            t = _e373;
            let _e374 = t;
            let _e376 = t;
            let _e382 = edge;
            let _e384 = sum;
            sum = (_e384 + ((_e374.xyz / (vec3(1f) - min(_e376.xyz, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e382));
            let _e387 = t[3u];
            let _e388 = edge;
            let _e390 = coverage;
            coverage = (_e390 + (_e387 * _e388));
            continue;
        } else {
            break;
        }
        continuing {
            let _e392 = i;
            i = (_e392 + 1i);
        }
    }
    let _e394 = sum;
    let _e397 = (*fallback_1);
    let _e398 = coverage;
    planar = ((_e394 / vec3(12f)) + (_e397 * (1f - (_e398 / 12f))));
    let _e403 = (*fallback_1);
    let _e404 = planar;
    let _e405 = weight_1;
    return mix(_e403, _e404, vec3(_e405));
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_2: ptr<function, f32>) -> vec2<f32> {
    var r_2: vec4<f32>;
    var a004_: f32;

    let _e229 = (*roughness_2);
    r_2 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e229) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e233 = r_2[0u];
    let _e235 = r_2[0u];
    let _e237 = (*NoV);
    let _e242 = r_2[0u];
    let _e245 = r_2[1u];
    a004_ = ((min((_e233 * _e235), exp2((-9.28f * _e237))) * _e242) + _e245);
    let _e247 = a004_;
    let _e249 = r_2;
    return ((vec2<f32>(-1.04f, 1.04f) * _e247) + _e249.zw);
}

fn sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(image: texture_2d<f32>, s_1: sampler, region: ptr<function, vec4<i32>>, uv_1: ptr<function, vec2<f32>>) -> vec3<f32> {
    var p_1: vec2<f32>;
    var f: vec2<f32>;
    var t_1: vec2<f32>;
    var x0_: i32;
    var y0_: i32;
    var x1_: i32;
    var local: i32;
    var y1_: i32;
    var a_1: vec3<f32>;
    var b: vec3<f32>;
    var c: vec3<f32>;
    var d: vec3<f32>;

    let _e241 = (*uv_1);
    let _e242 = (*region);
    p_1 = ((_e241 * vec2<f32>(_e242.zw)) - vec2(0.5f));
    let _e248 = p_1;
    f = floor(_e248);
    let _e250 = p_1;
    let _e251 = f;
    t_1 = (_e250 - _e251);
    let _e254 = f[0u];
    x0_ = i32(_e254);
    let _e257 = f[1u];
    y0_ = i32(_e257);
    let _e259 = x0_;
    if (_e259 < 0i) {
        let _e262 = (*region)[2u];
        let _e263 = x0_;
        x0_ = (_e263 + _e262);
    }
    let _e265 = x0_;
    let _e267 = (*region)[2u];
    if (_e265 >= _e267) {
        let _e270 = (*region)[2u];
        let _e271 = x0_;
        x0_ = (_e271 - _e270);
    }
    let _e273 = x0_;
    let _e276 = (*region)[2u];
    if ((_e273 + 1i) == _e276) {
        local = 0i;
    } else {
        let _e278 = x0_;
        local = (_e278 + 1i);
    }
    let _e280 = local;
    x1_ = _e280;
    let _e281 = y0_;
    let _e284 = (*region)[3u];
    y1_ = min((_e281 + 1i), (_e284 - 1i));
    let _e287 = y0_;
    y0_ = max(_e287, 0i);
    let _e289 = (*region);
    let _e291 = x0_;
    let _e292 = y0_;
    let _e295 = textureLoad(image, (_e289.xy + vec2<i32>(_e291, _e292)), 0i);
    a_1 = _e295.xyz;
    let _e297 = (*region);
    let _e299 = x1_;
    let _e300 = y0_;
    let _e303 = textureLoad(image, (_e297.xy + vec2<i32>(_e299, _e300)), 0i);
    b = _e303.xyz;
    let _e305 = (*region);
    let _e307 = x0_;
    let _e308 = y1_;
    let _e311 = textureLoad(image, (_e305.xy + vec2<i32>(_e307, _e308)), 0i);
    c = _e311.xyz;
    let _e313 = (*region);
    let _e315 = x1_;
    let _e316 = y1_;
    let _e319 = textureLoad(image, (_e313.xy + vec2<i32>(_e315, _e316)), 0i);
    d = _e319.xyz;
    let _e321 = a_1;
    let _e322 = b;
    let _e324 = t_1[0u];
    let _e327 = c;
    let _e328 = d;
    let _e330 = t_1[0u];
    let _e334 = t_1[1u];
    return mix(mix(_e321, _e322, vec3(_e324)), mix(_e327, _e328, vec3(_e330)), vec3(_e334));
}

fn equirectUV_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e227 = (*d_1)[0u];
    let _e229 = (*d_1)[2u];
    let _e235 = (*d_1)[1u];
    return vec2<f32>(((atan2(_e227, -(_e229)) * 0.15915494f) + 0.5f), (acos(clamp(_e235, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_2: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e228 = (*cs)[0u];
    let _e230 = (*d_2)[0u];
    let _e233 = (*cs)[1u];
    let _e235 = (*d_2)[2u];
    let _e239 = (*d_2)[1u];
    let _e241 = (*cs)[1u];
    let _e243 = (*d_2)[0u];
    let _e246 = (*cs)[0u];
    let _e248 = (*d_2)[2u];
    return vec3<f32>(((_e228 * _e230) - (_e233 * _e235)), _e239, ((_e241 * _e243) + (_e246 * _e248)));
}

fn environmentRadiance_u0028_vf3_u003b_f1_u003b(d_3: ptr<function, vec3<f32>>, roughness_3: ptr<function, f32>) -> vec3<f32> {
    var uv_2: vec2<f32>;
    var param: vec3<f32>;
    var param_1: vec2<f32>;
    var param_2: vec3<f32>;
    var level_1: f32;
    var i_1: i32;
    var a_2: vec3<f32>;
    var param_3: vec4<i32>;
    var indexable: array<vec4<i32>, 6>;
    var param_4: vec2<f32>;
    var b_1: vec3<f32>;
    var param_5: vec4<i32>;
    var indexable_1: array<vec4<i32>, 6>;
    var param_6: vec2<f32>;

    let _e241 = (*d_3);
    param = _e241;
    let _e243 = frame.environment;
    param_1 = _e243.zw;
    let _e245 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param), (&param_1));
    param_2 = _e245;
    let _e246 = equirectUV_u0028_vf3_u003b((&param_2));
    uv_2 = _e246;
    let _e247 = (*roughness_3);
    level_1 = (_e247 * 5f);
    let _e249 = level_1;
    i_1 = min(i32(_e249), 4i);
    let _e252 = i_1;
    indexable = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e254 = indexable[_e252];
    param_3 = _e254;
    let _e255 = uv_2;
    param_4 = _e255;
    let _e256 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_3), (&param_4));
    a_2 = _e256;
    let _e257 = i_1;
    indexable_1 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e260 = indexable_1[(_e257 + 1i)];
    param_5 = _e260;
    let _e261 = uv_2;
    param_6 = _e261;
    let _e262 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_5), (&param_6));
    b_1 = _e262;
    let _e263 = a_2;
    let _e264 = b_1;
    let _e265 = level_1;
    let _e266 = i_1;
    let _e273 = frame.environment[1u];
    return (mix(_e263, _e264, vec3((_e265 - f32(_e266)))) * _e273);
}

fn environmentBRDFTable_u0028_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, roughness_4: ptr<function, f32>) -> vec2<f32> {
    var uv_3: vec2<f32>;

    let _e228 = (*NoV_1);
    let _e229 = (*roughness_4);
    uv_3 = (((vec2<f32>(_e228, _e229) * 31f) + vec2(0.5f)) / vec2(32f));
    let _e236 = uv_3;
    let _e237 = textureSample(brdfTable, brdfSampler, _e236);
    return _e237.xy;
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_2: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e231 = (*a_3);
    let _e232 = (*a_3);
    a2_ = (_e231 * _e232);
    let _e234 = (*NoL);
    let _e235 = (*NoV_2);
    let _e236 = (*NoV_2);
    let _e238 = a2_;
    let _e241 = a2_;
    ggxV = (_e234 * sqrt((((_e235 * _e236) * (1f - _e238)) + _e241)));
    let _e245 = (*NoV_2);
    let _e246 = (*NoL);
    let _e247 = (*NoL);
    let _e249 = a2_;
    let _e252 = a2_;
    ggxL = (_e245 * sqrt((((_e246 * _e247) * (1f - _e249)) + _e252)));
    let _e256 = ggxV;
    let _e257 = ggxL;
    return (0.5f / max((_e256 + _e257), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_4: f32;

    let _e229 = (*a_4);
    let _e230 = (*a_4);
    a2_1 = (_e229 * _e230);
    let _e232 = (*NoH);
    let _e233 = (*NoH);
    let _e235 = a2_1;
    d_4 = (((_e232 * _e233) * (_e235 - 1f)) + 1f);
    let _e239 = a2_1;
    let _e240 = d_4;
    let _e242 = d_4;
    return (_e239 / ((3.1415927f * _e240) * _e242));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e228 = (*VoH);
    f_1 = pow((1f - _e228), 5f);
    let _e231 = (*f0_);
    let _e232 = (*f0_);
    let _e234 = f_1;
    return (_e231 + ((vec3<f32>(1f, 1f, 1f) - _e232) * _e234));
}

fn shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b(uv_4: ptr<function, vec2<f32>>, ref_: ptr<function, f32>, bounds: ptr<function, vec4<f32>>) -> f32 {
    var texel: vec2<f32>;
    var radius_1: i32;
    var p_2: vec2<f32>;
    var base: vec2<f32>;
    var st: vec2<f32>;
    var w: array<vec2<f32>, 3>;
    var o: array<vec2<f32>, 3>;
    var n_1: i32;
    var norm: f32;
    var sum_1: f32;
    var j: i32;
    var i_2: i32;
    var tap_1: vec2<f32>;

    let _e242 = frame.shadowAtlas;
    texel = _e242.xy;
    let _e246 = frame.shadowAtlas[2u];
    radius_1 = i32(_e246);
    let _e248 = radius_1;
    if (_e248 <= 0i) {
        let _e250 = (*uv_4);
        let _e251 = (*bounds);
        let _e253 = (*bounds);
        let _e255 = clamp(_e250, _e251.xy, _e253.zw);
        let _e256 = (*ref_);
        let _e259 = vec3<f32>(_e255.x, _e255.y, _e256);
        let _e262 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e259.xy, _e259.z);
        return _e262;
    }
    let _e263 = (*uv_4);
    let _e264 = texel;
    p_2 = (_e263 / _e264);
    let _e266 = p_2;
    base = floor((_e266 + vec2(0.5f)));
    let _e270 = p_2;
    let _e273 = base;
    st = ((_e270 + vec2(0.5f)) - _e273);
    let _e275 = base;
    let _e278 = texel;
    base = ((_e275 - vec2(0.5f)) * _e278);
    let _e280 = radius_1;
    if (_e280 == 1i) {
        let _e282 = st;
        w[0i] = (vec2(3f) - (_e282 * 2f));
        let _e287 = st;
        w[1i] = (vec2(1f) + (_e287 * 2f));
        let _e292 = st;
        let _e296 = w[0i];
        o[0i] = (((vec2(2f) - _e292) / _e296) - vec2(1f));
        let _e301 = st;
        let _e303 = w[1i];
        o[1i] = ((_e301 / _e303) + vec2(1f));
        n_1 = 2i;
        norm = 0.0625f;
    } else {
        let _e308 = st;
        w[0i] = (vec2(4f) - (_e308 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e314 = st;
        w[2i] = (vec2(1f) + (_e314 * 3f));
        let _e319 = st;
        let _e324 = w[0i];
        o[0i] = (((vec2(3f) - (_e319 * 2f)) / _e324) - vec2(2f));
        let _e329 = st;
        let _e333 = w[1i];
        o[1i] = ((vec2(3f) + _e329) / _e333);
        let _e336 = st;
        let _e338 = w[2i];
        o[2i] = ((_e336 / _e338) + vec2(2f));
        n_1 = 3i;
        norm = 0.0069444445f;
    }
    sum_1 = 0f;
    j = 0i;
    loop {
        let _e343 = j;
        let _e344 = n_1;
        if (_e343 < _e344) {
            i_2 = 0i;
            loop {
                let _e346 = i_2;
                let _e347 = n_1;
                if (_e346 < _e347) {
                    let _e349 = base;
                    let _e350 = i_2;
                    let _e353 = o[_e350][0u];
                    let _e354 = j;
                    let _e357 = o[_e354][1u];
                    let _e359 = texel;
                    let _e362 = (*bounds);
                    let _e364 = (*bounds);
                    tap_1 = clamp((_e349 + (vec2<f32>(_e353, _e357) * _e359)), _e362.xy, _e364.zw);
                    let _e367 = i_2;
                    let _e370 = w[_e367][0u];
                    let _e371 = j;
                    let _e374 = w[_e371][1u];
                    let _e376 = tap_1;
                    let _e377 = (*ref_);
                    let _e380 = vec3<f32>(_e376.x, _e376.y, _e377);
                    let _e383 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e380.xy, _e380.z);
                    let _e385 = sum_1;
                    sum_1 = (_e385 + ((_e370 * _e374) * _e383));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e387 = i_2;
                    i_2 = (_e387 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e389 = j;
            j = (_e389 + 1i);
        }
    }
    let _e391 = sum_1;
    let _e392 = norm;
    return (_e391 * _e392);
}

fn shadowNoise_u0028_() -> f32 {
    var p_3: vec2<f32>;

    let _e226 = gl_FragCoord_1;
    let _e230 = frame.shadowParams[3u];
    p_3 = (_e226.xy + vec2((5.588238f * _e230)));
    let _e234 = p_3;
    return fract((52.982918f * fract(dot(_e234, vec2<f32>(0.06711056f, 0.00583715f)))));
}

fn shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b(uv_5: ptr<function, vec2<f32>>, ref_1: ptr<function, f32>, bounds_1: ptr<function, vec4<f32>>, radius_2: ptr<function, f32>, taps: ptr<function, i32>) -> f32 {
    var scale: vec2<f32>;
    var angle: f32;
    var rot: vec2<f32>;
    var inv: f32;
    var sum_2: f32;
    var total: f32;
    var i_3: i32;
    var r2_: f32;
    var o_1: vec2<f32>;
    var w_1: f32;
    var tap_2: vec2<f32>;

    let _e242 = frame.shadowAtlas;
    let _e244 = (*radius_2);
    scale = (_e242.xy * _e244);
    let _e246 = shadowNoise_u0028_();
    angle = (_e246 * 6.2831855f);
    let _e248 = angle;
    let _e250 = angle;
    rot = vec2<f32>(cos(_e248), sin(_e250));
    let _e253 = (*taps);
    inv = (1f / f32(_e253));
    sum_2 = 0f;
    total = 0f;
    i_3 = 0i;
    loop {
        let _e256 = i_3;
        let _e257 = (*taps);
        if (_e256 < _e257) {
            let _e259 = i_3;
            let _e262 = inv;
            r2_ = ((f32(_e259) + 0.5f) * _e262);
            let _e264 = rot;
            let _e265 = r2_;
            o_1 = (_e264 * sqrt(_e265));
            let _e268 = r2_;
            w_1 = (1f - (0.5f * _e268));
            let _e271 = (*uv_5);
            let _e272 = o_1;
            let _e273 = scale;
            let _e276 = (*bounds_1);
            let _e278 = (*bounds_1);
            tap_2 = clamp((_e271 + (_e272 * _e273)), _e276.xy, _e278.zw);
            let _e281 = w_1;
            let _e282 = tap_2;
            let _e283 = (*ref_1);
            let _e286 = vec3<f32>(_e282.x, _e282.y, _e283);
            let _e289 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e286.xy, _e286.z);
            let _e291 = sum_2;
            sum_2 = (_e291 + (_e281 * _e289));
            let _e293 = w_1;
            let _e294 = total;
            total = (_e294 + _e293);
            let _e297 = rot[0u];
            let _e300 = rot[1u];
            let _e304 = rot[0u];
            let _e307 = rot[1u];
            rot = vec2<f32>(((_e297 * -0.7373688f) - (_e300 * 0.6754903f)), ((_e304 * 0.6754903f) + (_e307 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e311 = i_3;
            i_3 = (_e311 + 1i);
        }
    }
    let _e313 = sum_2;
    let _e314 = total;
    return (_e313 / _e314);
}

fn shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b(uv_6: ptr<function, vec2<f32>>, ref_2: ptr<function, f32>, bounds_2: ptr<function, vec4<f32>>, radius_3: ptr<function, f32>) -> f32 {
    var taps_1: i32;
    var param_7: vec2<f32>;
    var param_8: f32;
    var param_9: vec4<f32>;
    var param_10: f32;
    var param_11: i32;
    var param_12: vec2<f32>;
    var param_13: f32;
    var param_14: vec4<f32>;

    let _e240 = frame.shadowLocal[2u];
    taps_1 = i32(_e240);
    let _e242 = taps_1;
    if (_e242 > 0i) {
        let _e244 = (*uv_6);
        param_7 = _e244;
        let _e245 = (*ref_2);
        param_8 = _e245;
        let _e246 = (*bounds_2);
        param_9 = _e246;
        let _e247 = (*radius_3);
        param_10 = _e247;
        let _e248 = taps_1;
        param_11 = _e248;
        let _e249 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param_7), (&param_8), (&param_9), (&param_10), (&param_11));
        return _e249;
    }
    let _e250 = (*uv_6);
    param_12 = _e250;
    let _e251 = (*ref_2);
    param_13 = _e251;
    let _e252 = (*bounds_2);
    param_14 = _e252;
    let _e253 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_12), (&param_13), (&param_14));
    return _e253;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e229 = frame.shadowAtlas;
    halfTexel = (_e229.xy * 0.5f);
    let _e232 = (*origin);
    let _e233 = halfTexel;
    let _e234 = (_e232 + _e233);
    let _e235 = (*origin);
    let _e236 = (*size);
    let _e238 = halfTexel;
    let _e239 = ((_e235 + _e236) - _e238);
    return vec4<f32>(_e234.x, _e234.y, _e239.x, _e239.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local_1: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var param_15: vec2<f32>;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var param_19: vec4<f32>;
    var param_20: f32;

    let _e236 = (*origin_1);
    let _e237 = (*local_1);
    let _e238 = (*size_1);
    let _e241 = (*origin_1);
    param_15 = _e241;
    let _e242 = (*size_1);
    param_16 = _e242;
    let _e243 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_15), (&param_16));
    param_17 = (_e236 + (_e237 * _e238));
    let _e244 = (*ref_3);
    param_18 = _e244;
    param_19 = _e243;
    let _e245 = (*radius_4);
    param_20 = _e245;
    let _e246 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_17), (&param_18), (&param_19), (&param_20));
    return _e246;
}

fn localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b(index: ptr<function, u32>, p_4: ptr<function, vec3<f32>>, ng_1: ptr<function, vec3<f32>>, l: ptr<function, vec3<f32>>) -> f32 {
    var spots: u32;
    var params: vec4<f32>;
    var clip0_: vec4<f32>;
    var texel_1: f32;
    var q: vec3<f32>;
    var clip_1: vec4<f32>;
    var local_2: vec3<f32>;
    var param_21: vec2<f32>;
    var param_22: f32;
    var param_23: vec2<f32>;
    var param_24: vec2<f32>;
    var param_25: f32;
    var point: u32;
    var position: vec4<f32>;
    var params_1: vec4<f32>;
    var texel_2: f32;
    var d_5: vec3<f32>;
    var a_5: vec3<f32>;
    var face: i32;
    var m: f32;
    var st_1: vec2<f32>;
    var indexable_2: array<vec3<f32>, 6>;
    var indexable_3: array<vec3<f32>, 6>;
    var ref_4: f32;
    var origin_2: vec2<f32>;
    var param_26: vec2<f32>;
    var param_27: f32;
    var param_28: vec2<f32>;
    var param_29: vec2<f32>;
    var param_30: f32;
    var phi_1114_: bool;
    var phi_1121_: bool;
    var phi_1128_: bool;
    var phi_1135_: bool;
    var phi_1222_: bool;

    let _e261 = frame.shadowInfo[2u];
    spots = u32(_e261);
    let _e263 = (*index);
    let _e264 = spots;
    if (_e263 < _e264) {
        let _e266 = (*index);
        let _e269 = frame.spotShadowParams[_e266];
        params = _e269;
        let _e270 = (*index);
        let _e273 = frame.spotShadowMatrices[_e270];
        let _e274 = (*p_4);
        clip0_ = (_e273 * vec4<f32>(_e274.x, _e274.y, _e274.z, 1f));
        let _e281 = params[2u];
        let _e283 = clip0_[3u];
        texel_1 = (_e281 * max(_e283, 0f));
        let _e286 = (*p_4);
        let _e287 = (*ng_1);
        let _e288 = texel_1;
        let _e291 = frame.shadowLocal[0u];
        let _e295 = (*l);
        let _e296 = texel_1;
        let _e299 = frame.shadowLocal[1u];
        q = ((_e286 + (_e287 * (_e288 * _e291))) + (_e295 * (_e296 * _e299)));
        let _e303 = (*index);
        let _e306 = frame.spotShadowMatrices[_e303];
        let _e307 = q;
        clip_1 = (_e306 * vec4<f32>(_e307.x, _e307.y, _e307.z, 1f));
        let _e314 = clip_1[3u];
        if (_e314 <= 0f) {
            return 1f;
        }
        let _e316 = clip_1;
        let _e319 = clip_1[3u];
        local_2 = (_e316.xyz / vec3(_e319));
        let _e323 = local_2[0u];
        let _e324 = (_e323 < 0f);
        phi_1114_ = _e324;
        if !(_e324) {
            let _e327 = local_2[0u];
            phi_1114_ = (_e327 > 1f);
        }
        let _e330 = phi_1114_;
        phi_1121_ = _e330;
        if !(_e330) {
            let _e333 = local_2[1u];
            phi_1121_ = (_e333 < 0f);
        }
        let _e336 = phi_1121_;
        phi_1128_ = _e336;
        if !(_e336) {
            let _e339 = local_2[1u];
            phi_1128_ = (_e339 > 1f);
        }
        let _e342 = phi_1128_;
        phi_1135_ = _e342;
        if !(_e342) {
            let _e345 = local_2[2u];
            phi_1135_ = (_e345 > 1f);
        }
        let _e348 = phi_1135_;
        if _e348 {
            return 1f;
        }
        let _e349 = local_2;
        param_21 = _e349.xy;
        let _e352 = local_2[2u];
        param_22 = _e352;
        let _e353 = params;
        param_23 = _e353.xy;
        let _e356 = frame.shadowTiles;
        param_24 = _e356.zw;
        let _e360 = frame.shadowLocal[3u];
        param_25 = _e360;
        let _e361 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_21), (&param_22), (&param_23), (&param_24), (&param_25));
        return _e361;
    }
    let _e362 = (*index);
    let _e363 = spots;
    point = (_e362 - _e363);
    let _e365 = point;
    let _e368 = frame.shadowInfo[3u];
    if (_e365 >= u32(_e368)) {
        return 1f;
    }
    let _e371 = point;
    let _e374 = frame.pointShadowPositions[_e371];
    position = _e374;
    let _e375 = point;
    let _e378 = frame.pointShadowParams[_e375];
    params_1 = _e378;
    let _e380 = position[3u];
    let _e381 = (*p_4);
    let _e382 = position;
    texel_2 = (_e380 * length((_e381 - _e382.xyz)));
    let _e387 = (*p_4);
    let _e388 = (*ng_1);
    let _e389 = texel_2;
    let _e392 = frame.shadowLocal[0u];
    let _e396 = (*l);
    let _e397 = texel_2;
    let _e400 = frame.shadowLocal[1u];
    let _e404 = position;
    d_5 = (((_e387 + (_e388 * (_e389 * _e392))) + (_e396 * (_e397 * _e400))) - _e404.xyz);
    let _e407 = d_5;
    a_5 = abs(_e407);
    let _e410 = a_5[0u];
    let _e412 = a_5[1u];
    let _e413 = (_e410 >= _e412);
    phi_1222_ = _e413;
    if _e413 {
        let _e415 = a_5[0u];
        let _e417 = a_5[2u];
        phi_1222_ = (_e415 >= _e417);
    }
    let _e420 = phi_1222_;
    if _e420 {
        let _e422 = d_5[0u];
        face = select(1i, 0i, (_e422 > 0f));
        let _e426 = a_5[0u];
        m = _e426;
    } else {
        let _e428 = a_5[1u];
        let _e430 = a_5[2u];
        if (_e428 >= _e430) {
            let _e433 = d_5[1u];
            face = select(3i, 2i, (_e433 > 0f));
            let _e437 = a_5[1u];
            m = _e437;
        } else {
            let _e439 = d_5[2u];
            face = select(5i, 4i, (_e439 > 0f));
            let _e443 = a_5[2u];
            m = _e443;
        }
    }
    let _e444 = m;
    if (_e444 <= 0f) {
        return 1f;
    }
    let _e446 = d_5;
    let _e447 = face;
    indexable_2 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e449 = indexable_2[_e447];
    let _e451 = d_5;
    let _e452 = face;
    indexable_3 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e454 = indexable_3[_e452];
    let _e457 = m;
    let _e460 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e446, _e449), dot(_e451, _e454)) / vec2((_e457 * _e460)));
    let _e465 = params_1[2u];
    let _e467 = params_1[3u];
    let _e468 = m;
    ref_4 = (_e465 + (_e467 / _e468));
    let _e471 = ref_4;
    if (_e471 > 1f) {
        return 1f;
    }
    let _e473 = params_1;
    let _e475 = face;
    let _e484 = face;
    let _e489 = frame.shadowFaces;
    origin_2 = (_e473.xy + (vec2<f32>(f32((_e475 - (i32(floor((f32(_e475) / f32(3i)))) * 3i))), f32((_e484 / 3i))) * _e489.xy));
    let _e494 = st_1[0u];
    let _e498 = st_1[1u];
    param_26 = vec2<f32>((0.5f + (0.5f * _e494)), (0.5f - (0.5f * _e498)));
    let _e502 = ref_4;
    param_27 = _e502;
    let _e503 = origin_2;
    param_28 = _e503;
    let _e505 = frame.shadowFaces;
    param_29 = _e505.xy;
    let _e509 = frame.shadowLocal[3u];
    param_30 = _e509;
    let _e510 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_26), (&param_27), (&param_28), (&param_29), (&param_30));
    return _e510;
}

fn punctualRadiance_u0028_u1_u003b_vf3_u003b(i_4: ptr<function, u32>, l_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    var position_1: vec4<f32>;
    var toLight: vec3<f32>;
    var d2_: f32;
    var x: f32;
    var window: f32;
    var color: vec4<f32>;
    var direction: vec4<f32>;
    var cone: f32;

    let _e235 = (*i_4);
    let _e238 = lightPositions.data[_e235];
    position_1 = _e238;
    let _e239 = position_1;
    let _e241 = vWorldPos_1;
    toLight = (_e239.xyz - _e241);
    let _e243 = toLight;
    let _e244 = toLight;
    d2_ = dot(_e243, _e244);
    let _e246 = d2_;
    let _e248 = position_1[3u];
    x = (_e246 * _e248);
    let _e250 = x;
    let _e251 = x;
    window = clamp((1f - (_e250 * _e251)), 0f, 1f);
    let _e255 = toLight;
    let _e256 = d2_;
    (*l_1) = (_e255 * inverseSqrt(max(_e256, 0.00000001f)));
    let _e260 = (*i_4);
    let _e263 = lightColors.data[_e260];
    color = _e263;
    let _e264 = (*i_4);
    let _e267 = lightDirections.data[_e264];
    direction = _e267;
    let _e268 = (*l_1);
    let _e270 = direction;
    let _e274 = color[3u];
    let _e277 = direction[3u];
    cone = clamp(((dot(-(_e268), _e270.xyz) * _e274) + _e277), 0f, 1f);
    let _e280 = color;
    let _e282 = window;
    let _e283 = window;
    let _e285 = cone;
    let _e287 = cone;
    let _e289 = d2_;
    return (_e280.xyz * ((((_e282 * _e283) * _e285) * _e287) / max(_e289, 0.0001f)));
}

fn lightIndex_u0028_u1_u003b(i_5: ptr<function, u32>) -> u32 {
    var word: u32;

    let _e227 = (*i_5);
    word = (_e227 / 3u);
    let _e229 = word;
    let _e232 = word;
    let _e237 = lightIndices.data[(_e229 >> bitcast<u32>(2i))][(_e232 & 3u)];
    let _e238 = (*i_5);
    let _e239 = word;
    return ((_e237 >> bitcast<u32>(((_e238 - (_e239 * 3u)) * 10u))) & 1023u);
}

fn clusterLights_u0028_() -> vec2<u32> {
    var depth: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;

    let _e231 = frame.viewDepth;
    let _e233 = vWorldPos_1;
    let _e237 = frame.viewDepth[3u];
    depth = (dot(_e231.xyz, _e233) + _e237);
    let _e239 = gl_FragCoord_1;
    let _e242 = frame.clusterScale;
    let _e247 = frame.clusterGrid;
    tile = clamp(floor((_e239.xy * _e242.xy)), vec2<f32>(0f, 0f), (_e247.xy - vec2(1f)));
    let _e252 = depth;
    let _e257 = frame.clusterScale[2u];
    let _e261 = frame.clusterScale[3u];
    let _e266 = frame.clusterGrid[2u];
    slice = clamp(floor(((log2(max(_e252, 0.000001f)) * _e257) + _e261)), 0f, (_e266 - 1f));
    let _e269 = slice;
    let _e272 = frame.clusterGrid[1u];
    let _e275 = tile[1u];
    let _e279 = frame.clusterGrid[0u];
    let _e282 = tile[0u];
    cluster = u32(((((_e269 * _e272) + _e275) * _e279) + _e282));
    let _e285 = cluster;
    let _e288 = cluster;
    let _e293 = lightCells.data[(_e285 >> bitcast<u32>(2i))][(_e288 & 3u)];
    cell = _e293;
    let _e294 = cell;
    let _e296 = cell;
    return vec2<u32>((_e294 & 65535u), (_e296 >> bitcast<u32>(16i)));
}

fn screenSpaceMultiBounce_u0028_f1_u003b_vf3_u003b(ao: ptr<function, f32>, albedo: ptr<function, vec3<f32>>) -> vec3<f32> {
    var a_6: vec3<f32>;
    var b_2: vec3<f32>;
    var c_1: vec3<f32>;

    let _e230 = (*albedo);
    a_6 = ((_e230 * 2.0404f) - vec3(0.3324f));
    let _e234 = (*albedo);
    b_2 = ((_e234 * -4.7951f) + vec3(0.6417f));
    let _e238 = (*albedo);
    c_1 = ((_e238 * 2.7552f) + vec3(0.6903f));
    let _e242 = (*ao);
    let _e244 = (*ao);
    let _e245 = a_6;
    let _e247 = b_2;
    let _e249 = (*ao);
    let _e251 = c_1;
    let _e253 = (*ao);
    return max(vec3(_e242), (((((_e245 * _e244) + _e247) * _e249) + _e251) * _e253));
}

fn screenSpaceIrradiance_u0028_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b_vf3_u003b_vf3_u003b(s_2: ptr<function, ScreenSpaceLight>, ambient_1: ptr<function, vec3<f32>>, albedo_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    var effects_1: i32;
    var occlusion: vec3<f32>;
    var local_3: vec3<f32>;
    var param_31: f32;
    var param_32: vec3<f32>;
    var occluded: vec3<f32>;

    let _e234 = screenSpaceEffects_u0028_();
    effects_1 = _e234;
    let _e235 = effects_1;
    if ((_e235 & 1i) != 0i) {
        let _e239 = (*s_2).ao;
        param_31 = _e239;
        let _e240 = (*albedo_1);
        param_32 = _e240;
        let _e241 = screenSpaceMultiBounce_u0028_f1_u003b_vf3_u003b((&param_31), (&param_32));
        local_3 = _e241;
    } else {
        local_3 = vec3<f32>(1f, 1f, 1f);
    }
    let _e242 = local_3;
    occlusion = _e242;
    let _e243 = (*ambient_1);
    let _e244 = occlusion;
    occluded = (_e243 * _e244);
    let _e246 = effects_1;
    if ((_e246 & 2i) == 0i) {
        let _e249 = occluded;
        return _e249;
    }
    let _e250 = occluded;
    let _e252 = (*s_2).indirect;
    let _e254 = (*s_2).fallback;
    let _e255 = occluded;
    let _e260 = frame.screenSpaceParams[1u];
    return mix(_e250, (_e252 + (_e255 * _e254)), vec3(_e260));
}

fn screenSpaceRGB9E5_u0028_u1_u003b(v: ptr<function, u32>) -> vec3<f32> {
    var scale_1: f32;

    let _e227 = (*v);
    scale_1 = exp2(f32(((bitcast<i32>((_e227 >> bitcast<u32>(27i))) - 15i) - 9i)));
    let _e235 = (*v);
    let _e238 = (*v);
    let _e243 = (*v);
    let _e249 = scale_1;
    return (vec3<f32>(f32((_e235 & 511u)), f32(((_e238 >> bitcast<u32>(9i)) & 511u)), f32(((_e243 >> bitcast<u32>(18i)) & 511u))) * _e249);
}

fn screenSpaceOctDecode_u0028_vf2_u003b(p_5: ptr<function, vec2<f32>>) -> vec3<f32> {
    var n_2: vec3<f32>;

    let _e227 = (*p_5);
    let _e229 = (*p_5)[0u];
    let _e233 = (*p_5)[1u];
    n_2 = vec3<f32>(_e227.x, _e227.y, ((1f - abs(_e229)) - abs(_e233)));
    let _e240 = n_2[2u];
    if (_e240 < 0f) {
        let _e242 = n_2;
        let _e248 = n_2[0u];
        let _e252 = n_2[1u];
        let _e256 = ((vec2(1f) - abs(_e242.yx)) * vec2<f32>(select(-1f, 1f, (_e248 >= 0f)), select(-1f, 1f, (_e252 >= 0f))));
        n_2[0u] = _e256.x;
        n_2[1u] = _e256.y;
    }
    let _e261 = n_2;
    return normalize(_e261);
}

fn screenSpaceLight_u0028_vf3_u003b_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b(p_6: ptr<function, vec3<f32>>, s_3: ptr<function, ScreenSpaceLight>) -> bool {
    var width: i32;
    var height: i32;
    var count: i32;
    var effects_2: i32;
    var at: vec2<f32>;
    var base_1: vec2<i32>;
    var f_2: vec2<f32>;
    var distance_: f32;
    var tolerance_1: f32;
    var total_1: f32;
    var ao_1: f32;
    var fallback_2: f32;
    var bent: vec3<f32>;
    var indirect: vec3<f32>;
    var sharp: vec3<f32>;
    var blurred: vec3<f32>;
    var confidence: vec2<f32>;
    var i_6: i32;
    var corner: vec2<i32>;
    var q_1: vec2<i32>;
    var qi: i32;
    var word_1: u32;
    var axis: vec2<f32>;
    var w_2: f32;
    var param_33: vec2<f32>;
    var param_34: u32;
    var c_2: vec2<f32>;
    var param_35: u32;
    var param_36: u32;
    var local_4: vec3<f32>;
    var local_5: vec3<f32>;

    (*s_3).ao = 1f;
    (*s_3).bent = vec3<f32>(0f, 1f, 0f);
    (*s_3).indirect = vec3<f32>(0f, 0f, 0f);
    (*s_3).fallback = 1f;
    (*s_3).sharp = vec3<f32>(0f, 0f, 0f);
    (*s_3).blurred = vec3<f32>(0f, 0f, 0f);
    (*s_3).confidence = vec2<f32>(0f, 0f);
    let _e267 = frame.screenSpace[0u];
    if (_e267 < 0.5f) {
        return false;
    }
    let _e271 = frame.screenSpace[0u];
    width = i32(_e271);
    let _e275 = frame.screenSpace[1u];
    height = i32(_e275);
    let _e277 = width;
    let _e278 = height;
    count = (_e277 * _e278);
    let _e280 = screenSpaceEffects_u0028_();
    effects_2 = _e280;
    let _e281 = gl_FragCoord_1;
    let _e287 = frame.screenSpace[2u];
    at = (vec2<f32>(vec2<i32>(_e281.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e287))))));
    let _e294 = at;
    base_1 = vec2<i32>(floor(_e294));
    let _e297 = at;
    let _e298 = base_1;
    f_2 = (_e297 - vec2<f32>(_e298));
    let _e302 = frame.cameraPos;
    let _e304 = (*p_6);
    distance_ = length((_e302.xyz - _e304));
    let _e307 = distance_;
    let _e310 = distance_;
    let _e311 = fwidth(_e310);
    let _e315 = frame.screenSpace[2u];
    tolerance_1 = (((0.01f * _e307) + 0.01f) + ((1.5f * _e311) * f32((1i << bitcast<u32>(i32(_e315))))));
    total_1 = 0f;
    ao_1 = 0f;
    fallback_2 = 0f;
    bent = vec3<f32>(0f, 0f, 0f);
    indirect = vec3<f32>(0f, 0f, 0f);
    sharp = vec3<f32>(0f, 0f, 0f);
    blurred = vec3<f32>(0f, 0f, 0f);
    confidence = vec2<f32>(0f, 0f);
    i_6 = 0i;
    loop {
        let _e322 = i_6;
        if (_e322 < 4i) {
            let _e324 = i_6;
            let _e326 = i_6;
            corner = vec2<i32>((_e324 & 1i), (_e326 >> bitcast<u32>(1i)));
            let _e330 = base_1;
            let _e331 = corner;
            let _e333 = width;
            let _e335 = height;
            q_1 = min((_e330 + _e331), vec2<i32>((_e333 - 1i), (_e335 - 1i)));
            let _e340 = q_1[1u];
            let _e341 = width;
            let _e344 = q_1[0u];
            qi = ((_e340 * _e341) + _e344);
            let _e346 = qi;
            let _e349 = screenSpaceRecord.words[_e346];
            word_1 = _e349;
            let _e350 = word_1;
            let _e353 = distance_;
            let _e356 = tolerance_1;
            if (abs((bitcast<f32>((_e350 & 4294967040u)) - _e353)) > _e356) {
                continue;
            }
            let _e358 = f_2;
            let _e360 = f_2;
            let _e361 = corner;
            axis = mix((vec2<f32>(1f, 1f) - _e358), _e360, vec2<f32>(_e361));
            let _e365 = axis[0u];
            let _e367 = axis[1u];
            w_2 = max((_e365 * _e367), 0.01f);
            let _e370 = w_2;
            let _e371 = total_1;
            total_1 = (_e371 + _e370);
            let _e373 = w_2;
            let _e374 = word_1;
            let _e378 = ao_1;
            ao_1 = (_e378 + (_e373 * f32((_e374 & 255u))));
            let _e380 = effects_2;
            if ((_e380 & 1i) != 0i) {
                let _e383 = w_2;
                let _e384 = count;
                let _e385 = qi;
                let _e389 = screenSpaceRecord.words[(_e384 + _e385)];
                param_33 = unpack2x16snorm(_e389);
                let _e391 = screenSpaceOctDecode_u0028_vf2_u003b((&param_33));
                let _e393 = bent;
                bent = (_e393 + (_e391 * _e383));
            }
            let _e395 = effects_2;
            if ((_e395 & 2i) != 0i) {
                let _e398 = w_2;
                let _e399 = count;
                let _e401 = qi;
                let _e405 = screenSpaceRecord.words[((2i * _e399) + _e401)];
                param_34 = _e405;
                let _e406 = screenSpaceRGB9E5_u0028_u1_u003b((&param_34));
                let _e408 = indirect;
                indirect = (_e408 + (_e406 * _e398));
                let _e410 = w_2;
                let _e411 = count;
                let _e413 = qi;
                let _e417 = screenSpaceRecord.words[((3i * _e411) + _e413)];
                let _e420 = fallback_2;
                fallback_2 = (_e420 + (_e410 * bitcast<f32>(_e417)));
            }
            let _e422 = effects_2;
            if ((_e422 & 4i) != 0i) {
                let _e425 = count;
                let _e427 = qi;
                let _e431 = screenSpaceRecord.words[((5i * _e425) + _e427)];
                c_2 = unpack2x16float(_e431);
                let _e433 = w_2;
                let _e435 = c_2[0u];
                let _e437 = count;
                let _e439 = qi;
                let _e443 = screenSpaceRecord.words[((4i * _e437) + _e439)];
                param_35 = _e443;
                let _e444 = screenSpaceRGB9E5_u0028_u1_u003b((&param_35));
                let _e446 = sharp;
                sharp = (_e446 + (_e444 * (_e433 * _e435)));
                let _e448 = w_2;
                let _e450 = c_2[1u];
                let _e452 = count;
                let _e454 = qi;
                let _e458 = screenSpaceRecord.words[((6i * _e452) + _e454)];
                param_36 = _e458;
                let _e459 = screenSpaceRGB9E5_u0028_u1_u003b((&param_36));
                let _e461 = blurred;
                blurred = (_e461 + (_e459 * (_e448 * _e450)));
                let _e463 = w_2;
                let _e464 = c_2;
                let _e466 = confidence;
                confidence = (_e466 + (_e464 * _e463));
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e468 = i_6;
            i_6 = (_e468 + 1i);
        }
    }
    let _e470 = total_1;
    if (_e470 < 0.0001f) {
        return false;
    }
    let _e472 = ao_1;
    let _e473 = total_1;
    (*s_3).ao = (_e472 / (255f * _e473));
    let _e477 = bent;
    let _e478 = bent;
    if (dot(_e477, _e478) > 0.00000001f) {
        let _e481 = bent;
        (*s_3).bent = normalize(_e481);
    }
    let _e484 = indirect;
    let _e485 = total_1;
    (*s_3).indirect = (_e484 / vec3(_e485));
    let _e489 = fallback_2;
    let _e490 = total_1;
    (*s_3).fallback = (_e489 / _e490);
    let _e494 = confidence[0u];
    if (_e494 > 0.00001f) {
        let _e496 = sharp;
        let _e498 = confidence[0u];
        local_4 = (_e496 / vec3(_e498));
    } else {
        local_4 = vec3<f32>(0f, 0f, 0f);
    }
    let _e501 = local_4;
    (*s_3).sharp = _e501;
    let _e504 = confidence[1u];
    if (_e504 > 0.00001f) {
        let _e506 = blurred;
        let _e508 = confidence[1u];
        local_5 = (_e506 / vec3(_e508));
    } else {
        local_5 = vec3<f32>(0f, 0f, 0f);
    }
    let _e511 = local_5;
    (*s_3).blurred = _e511;
    let _e513 = confidence;
    let _e514 = total_1;
    (*s_3).confidence = (_e513 / vec2(_e514));
    return true;
}

fn hemisphere_u0028_vf3_u003b(d_6: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e227 = frame.groundColor;
    let _e230 = frame.skyColor;
    let _e233 = (*d_6)[1u];
    let _e240 = frame.skyColor[3u];
    return (mix(_e227.xyz, _e230.xyz, vec3(((_e233 * 0.5f) + 0.5f))) * _e240);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_7: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e229 = (*d_7)[1u];
    (*y)[1i] = (0.488603f * _e229);
    let _e233 = (*d_7)[2u];
    (*y)[2i] = (0.488603f * _e233);
    let _e237 = (*d_7)[0u];
    (*y)[3i] = (0.488603f * _e237);
    let _e241 = (*d_7)[0u];
    let _e244 = (*d_7)[1u];
    (*y)[4i] = ((1.092548f * _e241) * _e244);
    let _e248 = (*d_7)[1u];
    let _e251 = (*d_7)[2u];
    (*y)[5i] = ((1.092548f * _e248) * _e251);
    let _e255 = (*d_7)[2u];
    let _e258 = (*d_7)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e255) * _e258) - 1f));
    let _e264 = (*d_7)[0u];
    let _e267 = (*d_7)[2u];
    (*y)[7i] = ((1.092548f * _e264) * _e267);
    let _e271 = (*d_7)[0u];
    let _e273 = (*d_7)[0u];
    let _e276 = (*d_7)[1u];
    let _e278 = (*d_7)[1u];
    (*y)[8i] = (0.546274f * ((_e271 * _e273) - (_e276 * _e278)));
    return;
}

fn environmentIrradiance_u0028_vf3_u003b(n_3: ptr<function, vec3<f32>>) -> vec3<f32> {
    var param_37: vec3<f32>;
    var param_38: vec2<f32>;
    var y_1: array<f32, 9>;
    var param_39: vec3<f32>;
    var param_40: array<f32, 9>;
    var sum_3: vec3<f32>;
    var i_7: i32;

    let _e233 = (*n_3);
    param_37 = _e233;
    let _e235 = frame.environment;
    param_38 = _e235.zw;
    let _e237 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_37), (&param_38));
    param_39 = _e237;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_39), (&param_40));
    let _e238 = param_40;
    y_1 = _e238;
    sum_3 = vec3<f32>(0f, 0f, 0f);
    i_7 = 0i;
    loop {
        let _e239 = i_7;
        if (_e239 < 9i) {
            let _e241 = i_7;
            let _e244 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e241, 0i)), 0i);
            let _e246 = i_7;
            let _e248 = y_1[_e246];
            let _e250 = sum_3;
            sum_3 = (_e250 + (_e244.xyz * _e248));
            continue;
        } else {
            break;
        }
        continuing {
            let _e252 = i_7;
            i_7 = (_e252 + 1i);
        }
    }
    let _e254 = sum_3;
    let _e258 = frame.environment[1u];
    return (max(_e254, vec3<f32>(0f, 0f, 0f)) * _e258);
}

fn contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_7: ptr<function, vec3<f32>>, n_4: ptr<function, vec3<f32>>, l_2: ptr<function, vec3<f32>>) -> f32 {
    var facing_1: f32;
    var shift: i32;
    var pixel: vec2<i32>;
    var at_1: vec2<f32>;
    var base_2: vec2<i32>;
    var width_1: i32;
    var depth_1: f32;
    var tolerance_2: f32;
    var sum_4: f32;
    var total_2: f32;
    var nearest: f32;
    var nearestValue: f32;
    var y_2: i32;
    var x_1: i32;
    var q_2: vec2<i32>;
    var d_8: vec2<f32>;
    var weight_2: f32;
    var word_2: u32;
    var difference: f32;
    var visibility: f32;
    var local_6: f32;
    var phi_1441_: bool;
    var phi_1449_: bool;

    let _e249 = (*n_4);
    let _e250 = (*l_2);
    facing_1 = smoothstep(0f, 0.05f, dot(_e249, _e250));
    let _e255 = frame.shadowInfo[1u];
    let _e257 = facing_1;
    if ((_e255 < 0.5f) || (_e257 <= 0f)) {
        return 1f;
    }
    let _e262 = frame.shadowFaces[3u];
    shift = i32(_e262);
    let _e264 = gl_FragCoord_1;
    pixel = vec2<i32>(_e264.xy);
    let _e267 = pixel;
    let _e269 = shift;
    at_1 = (vec2<f32>(_e267) / vec2(f32((1i << bitcast<u32>(_e269)))));
    let _e275 = pixel;
    let _e276 = shift;
    base_2 = (_e275 >> bitcast<vec2<u32>>(vec2(_e276)));
    let _e282 = frame.shadowInfo[1u];
    width_1 = i32(_e282);
    let _e285 = frame.shadowDepthRow;
    let _e287 = (*p_7);
    let _e291 = frame.shadowDepthRow[3u];
    depth_1 = (dot(_e285.xyz, _e287) + _e291);
    let _e293 = depth_1;
    tolerance_2 = ((0.005f * _e293) + 0.001f);
    sum_4 = 0f;
    total_2 = 0f;
    let _e296 = depth_1;
    nearest = (0.1f * _e296);
    nearestValue = 255f;
    y_2 = -1i;
    loop {
        let _e298 = y_2;
        if (_e298 <= 1i) {
            x_1 = -1i;
            loop {
                let _e300 = x_1;
                if (_e300 <= 1i) {
                    let _e302 = base_2;
                    let _e303 = x_1;
                    let _e304 = y_2;
                    q_2 = (_e302 + vec2<i32>(_e303, _e304));
                    let _e308 = q_2[0u];
                    let _e309 = (_e308 < 0i);
                    phi_1441_ = _e309;
                    if !(_e309) {
                        let _e312 = q_2[1u];
                        phi_1441_ = (_e312 < 0i);
                    }
                    let _e315 = phi_1441_;
                    phi_1449_ = _e315;
                    if !(_e315) {
                        let _e318 = q_2[0u];
                        let _e319 = width_1;
                        phi_1449_ = (_e318 >= _e319);
                    }
                    let _e322 = phi_1449_;
                    if _e322 {
                        continue;
                    }
                    let _e323 = at_1;
                    let _e324 = q_2;
                    d_8 = max((vec2<f32>(1.5f, 1.5f) - abs((_e323 - vec2<f32>(_e324)))), vec2<f32>(0f, 0f));
                    let _e331 = d_8[0u];
                    let _e333 = d_8[1u];
                    weight_2 = (_e331 * _e333);
                    let _e336 = q_2[1u];
                    let _e337 = width_1;
                    let _e340 = q_2[0u];
                    let _e344 = contactMask.words[((_e336 * _e337) + _e340)];
                    word_2 = _e344;
                    let _e345 = word_2;
                    let _e348 = depth_1;
                    difference = abs((bitcast<f32>((_e345 & 4294967040u)) - _e348));
                    let _e351 = difference;
                    let _e352 = nearest;
                    if (_e351 < _e352) {
                        let _e354 = difference;
                        nearest = _e354;
                        let _e355 = word_2;
                        nearestValue = f32((_e355 & 255u));
                    }
                    let _e358 = weight_2;
                    let _e360 = difference;
                    let _e361 = tolerance_2;
                    if ((_e358 <= 0f) || (_e360 > _e361)) {
                        continue;
                    }
                    let _e364 = weight_2;
                    let _e365 = word_2;
                    let _e369 = sum_4;
                    sum_4 = (_e369 + (_e364 * f32((_e365 & 255u))));
                    let _e371 = weight_2;
                    let _e372 = total_2;
                    total_2 = (_e372 + _e371);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e374 = x_1;
                    x_1 = (_e374 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e376 = y_2;
            y_2 = (_e376 + 1i);
        }
    }
    let _e378 = total_2;
    if (_e378 > 0f) {
        let _e380 = sum_4;
        let _e381 = total_2;
        local_6 = (_e380 / (255f * _e381));
    } else {
        let _e384 = nearestValue;
        local_6 = (_e384 / 255f);
    }
    let _e386 = local_6;
    visibility = _e386;
    let _e387 = visibility;
    let _e388 = facing_1;
    return mix(1f, _e387, _e388);
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_3: ptr<function, i32>, p_8: ptr<function, vec3<f32>>, radius_5: ptr<function, f32>) -> f32 {
    var local_7: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_41: vec2<f32>;
    var param_42: f32;
    var param_43: vec2<f32>;
    var param_44: vec2<f32>;
    var param_45: f32;
    var phi_805_: bool;
    var phi_812_: bool;
    var phi_819_: bool;

    let _e235 = (*c_3);
    let _e238 = frame.cascadeMatrices[_e235];
    let _e239 = (*p_8);
    local_7 = (_e238 * vec4<f32>(_e239.x, _e239.y, _e239.z, 1f)).xyz;
    let _e247 = local_7[0u];
    let _e248 = (_e247 < 0f);
    phi_805_ = _e248;
    if !(_e248) {
        let _e251 = local_7[0u];
        phi_805_ = (_e251 > 1f);
    }
    let _e254 = phi_805_;
    phi_812_ = _e254;
    if !(_e254) {
        let _e257 = local_7[1u];
        phi_812_ = (_e257 < 0f);
    }
    let _e260 = phi_812_;
    phi_819_ = _e260;
    if !(_e260) {
        let _e263 = local_7[1u];
        phi_819_ = (_e263 > 1f);
    }
    let _e266 = phi_819_;
    if _e266 {
        return 1f;
    }
    let _e267 = (*c_3);
    let _e270 = (*c_3);
    let _e276 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e267 & 1i)), f32((_e270 >> bitcast<u32>(1i)))) * _e276.xy);
    let _e280 = local_7[2u];
    let _e282 = (*c_3);
    let _e285 = frame.cascadeBiases[_e282];
    let _e287 = local_7;
    param_41 = _e287.xy;
    param_42 = (min(_e280, 1f) - _e285);
    let _e289 = origin_3;
    param_43 = _e289;
    let _e291 = frame.shadowTiles;
    param_44 = _e291.xy;
    let _e293 = (*radius_5);
    param_45 = _e293;
    let _e294 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_41), (&param_42), (&param_43), (&param_44), (&param_45));
    return _e294;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_4: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e231 = frame.shadowLocal[2u];
    if (_e231 <= 0f) {
        let _e235 = frame.shadowAtlas[2u];
        return _e235;
    }
    let _e238 = frame.cascadeMatrices[0i];
    m0_ = _e238;
    let _e239 = (*c_4);
    let _e242 = frame.cascadeMatrices[_e239];
    m_1 = _e242;
    let _e245 = m_1[0][0u];
    let _e248 = m_1[1][0u];
    let _e251 = m_1[2][0u];
    let _e256 = m0_[0][0u];
    let _e259 = m0_[1][0u];
    let _e262 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e245, _e248, _e251)) / length(vec3<f32>(_e256, _e259, _e262)));
    let _e268 = frame.shadowLocal[3u];
    let _e269 = ratio;
    let _e273 = frame.shadowLocal[3u];
    return max((_e268 * _e269), min(_e273, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_9: ptr<function, vec3<f32>>, ng_2: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count_1: i32;
    var depth_2: f32;
    var c_5: i32;
    var nl: f32;
    var grazing: f32;
    var r_3: f32;
    var param_46: i32;
    var s_4: f32;
    var param_47: i32;
    var param_48: vec3<f32>;
    var param_49: f32;
    var t_2: vec3<f32>;
    var indexable_4: array<vec3<f32>, 4>;
    var start: f32;
    var f_3: f32;
    var r1_: f32;
    var param_50: i32;
    var param_51: i32;
    var param_52: vec3<f32>;
    var param_53: f32;
    var indexable_5: array<vec3<f32>, 4>;
    var phi_893_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e251 = frame.shadowInfo[0u];
    count_1 = i32(_e251);
    let _e254 = frame.shadowDepthRow;
    let _e256 = (*p_9);
    let _e260 = frame.shadowDepthRow[3u];
    depth_2 = (dot(_e254.xyz, _e256) + _e260);
    c_5 = 0i;
    loop {
        let _e262 = c_5;
        let _e263 = count_1;
        let _e265 = (_e262 < (_e263 - 1i));
        phi_893_ = _e265;
        if _e265 {
            let _e266 = depth_2;
            let _e267 = c_5;
            let _e270 = frame.cascadeSplits[_e267];
            phi_893_ = (_e266 > _e270);
        }
        let _e273 = phi_893_;
        if _e273 {
            let _e274 = c_5;
            c_5 = (_e274 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e276 = depth_2;
    let _e277 = c_5;
    let _e280 = frame.cascadeSplits[_e277];
    if (_e276 > _e280) {
        return 1f;
    }
    let _e282 = (*ng_2);
    let _e284 = frame.lightDir;
    nl = dot(_e282, normalize(_e284.xyz));
    let _e288 = nl;
    let _e289 = nl;
    grazing = sqrt(max((1f - (_e288 * _e289)), 0f));
    let _e294 = c_5;
    param_46 = _e294;
    let _e295 = cascadeFilterRadius_u0028_i1_u003b((&param_46));
    r_3 = _e295;
    let _e296 = (*p_9);
    let _e297 = (*ng_2);
    let _e298 = c_5;
    let _e301 = frame.cascadeNormalOffsets[_e298];
    let _e302 = r_3;
    let _e303 = grazing;
    let _e309 = c_5;
    param_47 = _e309;
    param_48 = (_e296 + (_e297 * (_e301 * (1f + (_e302 * _e303)))));
    let _e310 = r_3;
    param_49 = _e310;
    let _e311 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_47), (&param_48), (&param_49));
    s_4 = _e311;
    let _e312 = c_5;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e314 = indexable_4[_e312];
    t_2 = _e314;
    let _e315 = c_5;
    let _e318 = frame.cascadeBlendStarts[_e315];
    start = _e318;
    let _e319 = depth_2;
    let _e320 = start;
    if (_e319 > _e320) {
        let _e322 = depth_2;
        let _e323 = start;
        let _e325 = c_5;
        let _e328 = frame.cascadeSplits[_e325];
        let _e329 = start;
        f_3 = ((_e322 - _e323) / (_e328 - _e329));
        let _e332 = c_5;
        let _e334 = count_1;
        if ((_e332 + 1i) < _e334) {
            let _e336 = c_5;
            param_50 = (_e336 + 1i);
            let _e338 = cascadeFilterRadius_u0028_i1_u003b((&param_50));
            r1_ = _e338;
            let _e339 = s_4;
            let _e340 = c_5;
            let _e342 = (*p_9);
            let _e343 = (*ng_2);
            let _e344 = c_5;
            let _e348 = frame.cascadeNormalOffsets[(_e344 + 1i)];
            let _e349 = r1_;
            let _e350 = grazing;
            param_51 = (_e340 + 1i);
            param_52 = (_e342 + (_e343 * (_e348 * (1f + (_e349 * _e350)))));
            let _e356 = r1_;
            param_53 = _e356;
            let _e357 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_51), (&param_52), (&param_53));
            let _e358 = f_3;
            s_4 = mix(_e339, _e357, _e358);
            let _e360 = t_2;
            let _e361 = c_5;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e364 = indexable_5[(_e361 + 1i)];
            let _e365 = f_3;
            t_2 = mix(_e360, _e364, vec3(_e365));
        } else {
            let _e368 = s_4;
            let _e369 = f_3;
            s_4 = mix(_e368, 1f, _e369);
        }
    }
    let _e373 = frame.shadowAtlas[3u];
    if (_e373 > 0.5f) {
        let _e375 = t_2;
        (*tint) = _e375;
    }
    let _e376 = s_4;
    return _e376;
}

fn graphSurface_u0028_() {
    var a_7: vec4<f32>;
    var b_3: vec4<f32>;
    var c_6: vec4<f32>;
    var d_9: vec4<f32>;
    var e: vec4<f32>;
    var v_1: vec4<f32>;

    let _e231 = gUV;
    let _e232 = textureSample(baseColorMap, materialSampler, _e231);
    a_7 = _e232;
    let _e233 = gUV;
    let _e234 = textureSample(metallicRoughnessMap, materialSampler, _e233);
    b_3 = _e234;
    let _e235 = gUV;
    let _e236 = textureSample(normalMap, materialSampler, _e235);
    c_6 = _e236;
    let _e237 = gUV;
    let _e238 = textureSample(occlusionMap, materialSampler, _e237);
    d_9 = _e238;
    let _e239 = gUV;
    let _e240 = textureSample(emissiveMap, materialSampler, _e239);
    e = _e240;
    let _e243 = graphValues.values[0i];
    v_1 = _e243;
    let _e244 = a_7;
    let _e246 = gVertexColor;
    let _e249 = v_1;
    let _e252 = gPosition;
    let _e253 = gNormal;
    let _e255 = gView;
    let _e257 = gTime;
    gBaseColor = (((_e244.xyz * _e246.xyz) * _e249.xyz) + (((_e252 + _e253) + _e255) * _e257));
    let _e261 = a_7[3u];
    let _e263 = v_1[3u];
    gOpacity = (_e261 * _e263);
    let _e265 = c_6;
    gNormalTS = ((_e265.xyz * 2f) - vec3(1f));
    let _e271 = b_3[2u];
    gMetallic = _e271;
    let _e273 = b_3[1u];
    gRoughness = _e273;
    let _e274 = e;
    gEmissive = _e274.xyz;
    let _e277 = d_9[0u];
    gOcclusion = _e277;
    return;
}

fn main_1() {
    var albedo_2: vec3<f32>;
    var opacity: f32;
    var n_5: vec3<f32>;
    var gt: vec3<f32>;
    var gb: vec3<f32>;
    var m_2: vec3<f32>;
    var pbr: bool;
    var translucency: f32;
    var local_8: f32;
    var l_3: vec3<f32>;
    var v_2: vec3<f32>;
    var h: vec3<f32>;
    var ng_3: vec3<f32>;
    var receivesShadows: bool;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_54: vec3<f32>;
    var param_55: vec3<f32>;
    var param_56: vec3<f32>;
    var param_57: vec3<f32>;
    var param_58: vec3<f32>;
    var param_59: vec3<f32>;
    var light: vec3<f32>;
    var ao_2: f32;
    var vertexAO: f32;
    var ndotl: f32;
    var diffuse: vec3<f32>;
    var specular: vec3<f32>;
    var skyIrradiance: vec3<f32>;
    var local_9: vec3<f32>;
    var param_60: vec3<f32>;
    var param_61: vec3<f32>;
    var color_1: vec3<f32>;
    var ambientIrradiance: vec3<f32>;
    var screenSpace: ScreenSpaceLight;
    var param_62: vec3<f32>;
    var param_63: ScreenSpaceLight;
    var param_64: ScreenSpaceLight;
    var param_65: vec3<f32>;
    var param_66: vec3<f32>;
    var cell_1: vec2<u32>;
    var i_8: u32;
    var li: u32;
    var param_67: u32;
    var radiance: vec3<f32>;
    var pl: vec3<f32>;
    var param_68: u32;
    var param_69: vec3<f32>;
    var param_70: u32;
    var param_71: vec3<f32>;
    var param_72: vec3<f32>;
    var param_73: vec3<f32>;
    var pndotl: f32;
    var ph: vec3<f32>;
    var metallic: f32;
    var roughness_5: f32;
    var a_8: f32;
    var diffuseColor: vec3<f32>;
    var f0_1: vec3<f32>;
    var sn: vec3<f32>;
    var face_1: vec3<f32>;
    var NoV_3: f32;
    var NoL_1: f32;
    var sNoL: f32;
    var NoH_1: f32;
    var VoH_1: f32;
    var F: vec3<f32>;
    var param_74: vec3<f32>;
    var param_75: f32;
    var specular_1: vec3<f32>;
    var param_76: f32;
    var param_77: f32;
    var param_78: f32;
    var param_79: f32;
    var param_80: f32;
    var direct: vec3<f32>;
    var through: f32;
    var toward: f32;
    var dfg: vec2<f32>;
    var param_81: f32;
    var param_82: f32;
    var irradiance: vec3<f32>;
    var param_83: vec3<f32>;
    var reflected: vec3<f32>;
    var param_84: vec3<f32>;
    var param_85: f32;
    var param_86: f32;
    var param_87: f32;
    var param_88: vec3<f32>;
    var param_89: vec3<f32>;
    var param_90: vec3<f32>;
    var param_91: vec3<f32>;
    var param_92: vec3<f32>;
    var param_93: f32;
    var specularAmbient: vec3<f32>;
    var ambient_2: vec3<f32>;
    var ambientIrradiance_1: vec3<f32>;
    var ambientReflected: vec3<f32>;
    var screenSpace_1: ScreenSpaceLight;
    var param_94: vec3<f32>;
    var param_95: ScreenSpaceLight;
    var ssIrradiance: vec3<f32>;
    var param_96: ScreenSpaceLight;
    var param_97: vec3<f32>;
    var param_98: vec3<f32>;
    var ssReflected: vec3<f32>;
    var param_99: ScreenSpaceLight;
    var param_100: vec3<f32>;
    var param_101: vec3<f32>;
    var param_102: f32;
    var cell_2: vec2<u32>;
    var i_9: u32;
    var li_1: u32;
    var param_103: u32;
    var radiance_1: vec3<f32>;
    var pl_1: vec3<f32>;
    var param_104: u32;
    var param_105: vec3<f32>;
    var param_106: u32;
    var param_107: vec3<f32>;
    var param_108: vec3<f32>;
    var param_109: vec3<f32>;
    var ph_1: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_110: vec3<f32>;
    var param_111: f32;
    var pSpecular: vec3<f32>;
    var param_112: f32;
    var param_113: f32;
    var param_114: f32;
    var param_115: f32;
    var param_116: f32;
    var dist: f32;
    var fog: f32;
    var k: f32;
    var toEye: vec3<f32>;
    var x_2: f32;
    var span: f32;
    var local_10: f32;
    var atEye: f32;
    var rgb: vec3<f32>;
    var param_117: vec4<f32>;
    var param_118: vec4<f32>;
    var phi_3045_: bool;
    var phi_3102_: bool;
    var phi_3570_: bool;

    let _e370 = vUV_1;
    gUV = _e370;
    let _e371 = vWorldPos_1;
    gPosition = _e371;
    let _e372 = vNormal_1;
    gNormal = normalize(_e372);
    let _e375 = frame.cameraPos;
    let _e377 = vWorldPos_1;
    gView = normalize((_e375.xyz - _e377));
    let _e380 = vColor_1;
    gVertexColor = _e380;
    let _e383 = graphPush.params[0u];
    gTime = _e383;
    graphSurface_u0028_();
    let _e384 = vColor_1;
    let _e386 = gBaseColor;
    albedo_2 = (_e384.xyz * max(_e386, vec3<f32>(0f, 0f, 0f)));
    let _e390 = vColor_1[3u];
    let _e391 = gOpacity;
    opacity = (_e390 * clamp(_e391, 0f, 1f));
    let _e396 = graphPush.params[1u];
    if (_e396 > 0.5f) {
        let _e398 = gOpacity;
        let _e401 = graphPush.params[2u];
        if (_e398 < _e401) {
            discard;
        }
        let _e404 = vColor_1[3u];
        opacity = _e404;
    }
    let _e405 = vNormal_1;
    n_5 = normalize(_e405);
    let _e407 = vTangent_1;
    let _e409 = n_5;
    let _e410 = n_5;
    let _e411 = vTangent_1;
    gt = (_e407.xyz - (_e409 * dot(_e410, _e411.xyz)));
    let _e416 = gt;
    let _e417 = gt;
    let _e419 = (dot(_e416, _e417) > 0.000000000001f);
    phi_3045_ = _e419;
    if _e419 {
        let _e420 = gNormalTS;
        let _e421 = gNormalTS;
        phi_3045_ = (dot(_e420, _e421) > 0.000000000001f);
    }
    let _e425 = phi_3045_;
    if _e425 {
        let _e426 = gt;
        gt = normalize(_e426);
        let _e428 = n_5;
        let _e429 = gt;
        let _e432 = vTangent_1[3u];
        gb = (cross(_e428, _e429) * select(1f, -1f, (_e432 < 0f)));
        let _e436 = gNormalTS;
        m_2 = normalize(_e436);
        let _e438 = gt;
        let _e440 = m_2[0u];
        let _e442 = gb;
        let _e444 = m_2[1u];
        let _e447 = n_5;
        let _e449 = m_2[2u];
        n_5 = normalize((((_e438 * _e440) + (_e442 * _e444)) + (_e447 * _e449)));
    }
    let _e455 = material.emissive[3u];
    pbr = (_e455 > 0.5f);
    let _e457 = pbr;
    if _e457 {
        let _e460 = material.params[2u];
        local_8 = clamp(_e460, 0f, 1f);
    } else {
        local_8 = 0f;
    }
    let _e462 = local_8;
    translucency = _e462;
    let _e463 = pbr;
    phi_3102_ = _e463;
    if _e463 {
        let _e464 = gl_FrontFacing_1;
        phi_3102_ = !(_e464);
    }
    let _e467 = phi_3102_;
    let _e468 = translucency;
    if (_e467 && (_e468 <= 0f)) {
        let _e471 = n_5;
        n_5 = -(_e471);
    }
    let _e474 = frame.lightDir;
    l_3 = normalize(_e474.xyz);
    let _e478 = frame.cameraPos;
    let _e480 = vWorldPos_1;
    v_2 = normalize((_e478.xyz - _e480));
    let _e483 = l_3;
    let _e484 = v_2;
    h = normalize((_e483 + _e484));
    let _e487 = vNormal_1;
    let _e489 = gl_FrontFacing_1;
    ng_3 = (normalize(_e487) * select(-1f, 1f, _e489));
    let _e493 = vParams_1[0u];
    receivesShadows = (_e493 > 0.5f);
    shadow = 1f;
    let _e497 = frame.lightColor[3u];
    let _e499 = receivesShadows;
    if ((_e497 > 0.5f) && _e499) {
        let _e501 = vWorldPos_1;
        param_54 = _e501;
        let _e502 = ng_3;
        param_55 = _e502;
        let _e503 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_54), (&param_55), (&param_56));
        let _e504 = param_56;
        cascadeTint = _e504;
        shadow = _e503;
        let _e505 = shadow;
        if (_e505 > 0f) {
            let _e507 = vWorldPos_1;
            param_57 = _e507;
            let _e508 = n_5;
            param_58 = _e508;
            let _e509 = l_3;
            param_59 = _e509;
            let _e510 = contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_57), (&param_58), (&param_59));
            let _e511 = shadow;
            shadow = (_e511 * _e510);
        }
        let _e513 = cascadeTint;
        let _e514 = albedo_2;
        albedo_2 = (_e514 * _e513);
    }
    let _e517 = frame.lightColor;
    let _e521 = frame.lightDir[3u];
    light = (_e517.xyz * _e521);
    let _e523 = gOcclusion;
    ao_2 = clamp(_e523, 0f, 1f);
    let _e526 = vTangent_1[3u];
    vertexAO = abs(_e526);
    let _e528 = vertexAO;
    if (_e528 > 0f) {
        let _e530 = vertexAO;
        let _e532 = ao_2;
        ao_2 = (_e532 * min(_e530, 1f));
    }
    let _e534 = pbr;
    if !(_e534) {
        let _e536 = n_5;
        let _e537 = l_3;
        ndotl = dot(_e536, _e537);
        let _e539 = ndotl;
        let _e541 = light;
        diffuse = (_e541 * max(_e539, 0f));
        let _e543 = n_5;
        let _e544 = h;
        let _e549 = material.params[3u];
        let _e553 = material.params[2u];
        let _e555 = ndotl;
        let _e558 = light;
        specular = (_e558 * ((pow(max(dot(_e543, _e544), 0f), _e549) * _e553) * step(0f, _e555)));
        let _e562 = frame.environment[0u];
        if (_e562 > 0.5f) {
            let _e564 = n_5;
            param_60 = _e564;
            let _e565 = environmentIrradiance_u0028_vf3_u003b((&param_60));
            local_9 = _e565;
        } else {
            let _e566 = n_5;
            param_61 = _e566;
            let _e567 = hemisphere_u0028_vf3_u003b((&param_61));
            local_9 = _e567;
        }
        let _e568 = local_9;
        skyIrradiance = _e568;
        let _e569 = albedo_2;
        let _e570 = skyIrradiance;
        let _e571 = ao_2;
        let _e573 = diffuse;
        let _e574 = shadow;
        let _e578 = specular;
        let _e579 = shadow;
        color_1 = ((_e569 * ((_e570 * _e571) + (_e573 * _e574))) + (_e578 * _e579));
        let _e582 = skyIrradiance;
        ambientIrradiance = _e582;
        let _e583 = vWorldPos_1;
        param_62 = _e583;
        let _e584 = screenSpaceLight_u0028_vf3_u003b_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b((&param_62), (&param_63));
        let _e585 = param_63;
        screenSpace = _e585;
        if _e584 {
            let _e586 = albedo_2;
            let _e587 = screenSpace;
            param_64 = _e587;
            let _e588 = ambientIrradiance;
            param_65 = _e588;
            let _e589 = albedo_2;
            param_66 = _e589;
            let _e590 = screenSpaceIrradiance_u0028_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b_vf3_u003b_vf3_u003b((&param_64), (&param_65), (&param_66));
            let _e591 = ambientIrradiance;
            let _e594 = ao_2;
            let _e596 = color_1;
            color_1 = (_e596 + ((_e586 * (_e590 - _e591)) * _e594));
        }
        let _e600 = frame.clusterGrid[3u];
        if (_e600 > 0.5f) {
            let _e602 = clusterLights_u0028_();
            cell_1 = _e602;
            let _e604 = cell_1[0u];
            i_8 = _e604;
            loop {
                let _e605 = i_8;
                let _e607 = cell_1[0u];
                let _e609 = cell_1[1u];
                if (_e605 < (_e607 + _e609)) {
                    let _e612 = i_8;
                    param_67 = _e612;
                    let _e613 = lightIndex_u0028_u1_u003b((&param_67));
                    li = _e613;
                    let _e614 = li;
                    param_68 = _e614;
                    let _e615 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_68), (&param_69));
                    let _e616 = param_69;
                    pl = _e616;
                    radiance = _e615;
                    let _e617 = receivesShadows;
                    if _e617 {
                        let _e618 = li;
                        param_70 = _e618;
                        let _e619 = vWorldPos_1;
                        param_71 = _e619;
                        let _e620 = ng_3;
                        param_72 = _e620;
                        let _e621 = pl;
                        param_73 = _e621;
                        let _e622 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_70), (&param_71), (&param_72), (&param_73));
                        let _e623 = radiance;
                        radiance = (_e623 * _e622);
                    }
                    let _e625 = n_5;
                    let _e626 = pl;
                    pndotl = dot(_e625, _e626);
                    let _e628 = pl;
                    let _e629 = v_2;
                    ph = normalize((_e628 + _e629));
                    let _e632 = albedo_2;
                    let _e633 = pndotl;
                    let _e636 = radiance;
                    let _e638 = n_5;
                    let _e639 = ph;
                    let _e644 = material.params[3u];
                    let _e648 = material.params[2u];
                    let _e650 = pndotl;
                    let _e653 = radiance;
                    let _e656 = color_1;
                    color_1 = (_e656 + (((_e632 * max(_e633, 0f)) * _e636) + (_e653 * ((pow(max(dot(_e638, _e639), 0f), _e644) * _e648) * step(0f, _e650)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e658 = i_8;
                    i_8 = (_e658 + bitcast<u32>(1i));
                }
            }
        }
    } else {
        let _e661 = gMetallic;
        metallic = clamp(_e661, 0f, 1f);
        let _e663 = gRoughness;
        roughness_5 = clamp(_e663, 0.045f, 1f);
        let _e665 = roughness_5;
        let _e666 = roughness_5;
        a_8 = (_e665 * _e666);
        let _e668 = albedo_2;
        let _e669 = metallic;
        diffuseColor = (_e668 * (1f - _e669));
        let _e672 = albedo_2;
        let _e673 = metallic;
        f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e672, vec3(_e673));
        let _e676 = n_5;
        sn = _e676;
        let _e677 = translucency;
        if (_e677 > 0f) {
            let _e679 = vWorldPos_1;
            let _e680 = dpdx(_e679);
            let _e681 = vWorldPos_1;
            let _e682 = dpdy(_e681);
            face_1 = cross(_e680, _e682);
            let _e684 = face_1;
            let _e685 = face_1;
            if (dot(_e684, _e685) > 0.00000000000000000001f) {
                let _e688 = face_1;
                let _e690 = face_1;
                let _e691 = v_2;
                let _e696 = n_5;
                let _e697 = vNormal_1;
                sn = normalize(((normalize(_e688) * select(1f, -1f, (dot(_e690, _e691) < 0f))) + (_e696 - normalize(_e697))));
            }
        }
        let _e702 = sn;
        let _e703 = v_2;
        NoV_3 = max(dot(_e702, _e703), 0.0001f);
        let _e706 = n_5;
        let _e707 = l_3;
        NoL_1 = clamp(dot(_e706, _e707), 0f, 1f);
        let _e710 = sn;
        let _e711 = l_3;
        sNoL = clamp(dot(_e710, _e711), 0f, 1f);
        let _e714 = sn;
        let _e715 = h;
        NoH_1 = clamp(dot(_e714, _e715), 0f, 1f);
        let _e718 = v_2;
        let _e719 = h;
        VoH_1 = clamp(dot(_e718, _e719), 0f, 1f);
        let _e722 = translucency;
        if (_e722 > 0f) {
            let _e724 = NoV_3;
            NoV_3 = max(_e724, 0.5f);
            let _e726 = VoH_1;
            VoH_1 = max(_e726, 0.5f);
        }
        let _e728 = f0_1;
        param_74 = _e728;
        let _e729 = VoH_1;
        param_75 = _e729;
        let _e730 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_74), (&param_75));
        F = _e730;
        let _e731 = NoH_1;
        param_76 = _e731;
        let _e732 = a_8;
        param_77 = _e732;
        let _e733 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_76), (&param_77));
        let _e734 = NoV_3;
        param_78 = _e734;
        let _e735 = sNoL;
        param_79 = _e735;
        let _e736 = a_8;
        param_80 = _e736;
        let _e737 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_78), (&param_79), (&param_80));
        let _e739 = F;
        specular_1 = ((_e739 * (_e733 * _e737)) * 3.1415927f);
        let _e742 = F;
        let _e744 = diffuseColor;
        let _e746 = NoL_1;
        let _e748 = specular_1;
        let _e749 = sNoL;
        let _e752 = light;
        let _e754 = shadow;
        direct = ((((((vec3<f32>(1f, 1f, 1f) - _e742) * _e744) * _e746) + (_e748 * _e749)) * _e752) * _e754);
        let _e756 = translucency;
        if (_e756 > 0f) {
            let _e758 = sn;
            let _e759 = l_3;
            through = clamp(-(dot(_e758, _e759)), 0f, 1f);
            let _e763 = v_2;
            let _e765 = l_3;
            toward = pow(clamp(dot(-(_e763), _e765), 0f, 1f), 3f);
            let _e769 = diffuseColor;
            let _e770 = light;
            let _e772 = shadow;
            let _e774 = translucency;
            let _e776 = through;
            let _e778 = toward;
            let _e782 = direct;
            direct = (_e782 + (((((_e769 * _e770) * _e772) * _e774) * _e776) * (0.35f + (0.65f * _e778))));
        }
        let _e786 = frame.environment[0u];
        if (_e786 > 0.5f) {
            let _e788 = NoV_3;
            param_81 = _e788;
            let _e789 = roughness_5;
            param_82 = _e789;
            let _e790 = environmentBRDFTable_u0028_f1_u003b_f1_u003b((&param_81), (&param_82));
            dfg = _e790;
            let _e791 = n_5;
            param_83 = _e791;
            let _e792 = environmentIrradiance_u0028_vf3_u003b((&param_83));
            irradiance = _e792;
            let _e793 = v_2;
            let _e795 = sn;
            param_84 = reflect(-(_e793), _e795);
            let _e797 = roughness_5;
            param_85 = _e797;
            let _e798 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_84), (&param_85));
            reflected = _e798;
        } else {
            let _e799 = NoV_3;
            param_86 = _e799;
            let _e800 = roughness_5;
            param_87 = _e800;
            let _e801 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_86), (&param_87));
            dfg = _e801;
            let _e802 = n_5;
            param_88 = _e802;
            let _e803 = hemisphere_u0028_vf3_u003b((&param_88));
            irradiance = _e803;
            let _e804 = v_2;
            let _e806 = sn;
            param_89 = reflect(-(_e804), _e806);
            let _e808 = hemisphere_u0028_vf3_u003b((&param_89));
            let _e809 = irradiance;
            let _e810 = roughness_5;
            reflected = mix(_e808, _e809, vec3(_e810));
        }
        let _e815 = material.flags[3u];
        let _e816 = (_e815 > 0.5f);
        phi_3570_ = _e816;
        if _e816 {
            let _e819 = frame.reflectionExtra[2u];
            phi_3570_ = (_e819 > 0.5f);
        }
        let _e822 = phi_3570_;
        if _e822 {
            let _e823 = reflected;
            param_90 = _e823;
            let _e824 = n_5;
            param_91 = _e824;
            let _e825 = ng_3;
            param_92 = _e825;
            let _e826 = roughness_5;
            param_93 = _e826;
            let _e827 = planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b((&param_90), (&param_91), (&param_92), (&param_93));
            reflected = _e827;
        }
        let _e828 = f0_1;
        let _e830 = dfg[0u];
        let _e833 = dfg[1u];
        specularAmbient = ((_e828 * _e830) + vec3(_e833));
        let _e836 = specularAmbient;
        let _e838 = diffuseColor;
        let _e840 = irradiance;
        let _e842 = specularAmbient;
        let _e843 = reflected;
        let _e846 = ao_2;
        ambient_2 = (((((vec3<f32>(1f, 1f, 1f) - _e836) * _e838) * _e840) + (_e842 * _e843)) * _e846);
        let _e848 = direct;
        let _e849 = ambient_2;
        color_1 = (_e848 + _e849);
        let _e851 = irradiance;
        ambientIrradiance_1 = _e851;
        let _e852 = reflected;
        ambientReflected = _e852;
        let _e853 = vWorldPos_1;
        param_94 = _e853;
        let _e854 = screenSpaceLight_u0028_vf3_u003b_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b((&param_94), (&param_95));
        let _e855 = param_95;
        screenSpace_1 = _e855;
        if _e854 {
            let _e856 = screenSpace_1;
            param_96 = _e856;
            let _e857 = ambientIrradiance_1;
            param_97 = _e857;
            let _e858 = diffuseColor;
            param_98 = _e858;
            let _e859 = screenSpaceIrradiance_u0028_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b_vf3_u003b_vf3_u003b((&param_96), (&param_97), (&param_98));
            ssIrradiance = _e859;
            let _e860 = v_2;
            let _e862 = sn;
            let _e864 = screenSpace_1;
            param_99 = _e864;
            let _e865 = ambientReflected;
            param_100 = _e865;
            param_101 = reflect(-(_e860), _e862);
            let _e866 = roughness_5;
            param_102 = _e866;
            let _e867 = screenSpaceReflection_u0028_struct_u002d_ScreenSpaceLight_u002d_f1_u002d_vf3_u002d_vf3_u002d_f1_u002d_vf3_u002d_vf3_u002d_vf21_u003b_vf3_u003b_vf3_u003b_f1_u003b((&param_99), (&param_100), (&param_101), (&param_102));
            ssReflected = _e867;
            let _e868 = specularAmbient;
            let _e870 = diffuseColor;
            let _e872 = ssIrradiance;
            let _e873 = ambientIrradiance_1;
            let _e876 = specularAmbient;
            let _e877 = ssReflected;
            let _e878 = ambientReflected;
            let _e882 = ao_2;
            let _e884 = color_1;
            color_1 = (_e884 + (((((vec3<f32>(1f, 1f, 1f) - _e868) * _e870) * (_e872 - _e873)) + (_e876 * (_e877 - _e878))) * _e882));
        }
        let _e888 = frame.clusterGrid[3u];
        if (_e888 > 0.5f) {
            let _e890 = clusterLights_u0028_();
            cell_2 = _e890;
            let _e892 = cell_2[0u];
            i_9 = _e892;
            loop {
                let _e893 = i_9;
                let _e895 = cell_2[0u];
                let _e897 = cell_2[1u];
                if (_e893 < (_e895 + _e897)) {
                    let _e900 = i_9;
                    param_103 = _e900;
                    let _e901 = lightIndex_u0028_u1_u003b((&param_103));
                    li_1 = _e901;
                    let _e902 = li_1;
                    param_104 = _e902;
                    let _e903 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_104), (&param_105));
                    let _e904 = param_105;
                    pl_1 = _e904;
                    radiance_1 = _e903;
                    let _e905 = receivesShadows;
                    if _e905 {
                        let _e906 = li_1;
                        param_106 = _e906;
                        let _e907 = vWorldPos_1;
                        param_107 = _e907;
                        let _e908 = ng_3;
                        param_108 = _e908;
                        let _e909 = pl_1;
                        param_109 = _e909;
                        let _e910 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_106), (&param_107), (&param_108), (&param_109));
                        let _e911 = radiance_1;
                        radiance_1 = (_e911 * _e910);
                    }
                    let _e913 = pl_1;
                    let _e914 = v_2;
                    ph_1 = normalize((_e913 + _e914));
                    let _e917 = n_5;
                    let _e918 = pl_1;
                    pNoL = clamp(dot(_e917, _e918), 0f, 1f);
                    let _e921 = n_5;
                    let _e922 = ph_1;
                    pNoH = clamp(dot(_e921, _e922), 0f, 1f);
                    let _e925 = v_2;
                    let _e926 = ph_1;
                    let _e929 = f0_1;
                    param_110 = _e929;
                    param_111 = clamp(dot(_e925, _e926), 0f, 1f);
                    let _e930 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_110), (&param_111));
                    pF = _e930;
                    let _e931 = pNoH;
                    param_112 = _e931;
                    let _e932 = a_8;
                    param_113 = _e932;
                    let _e933 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_112), (&param_113));
                    let _e934 = NoV_3;
                    param_114 = _e934;
                    let _e935 = pNoL;
                    param_115 = _e935;
                    let _e936 = a_8;
                    param_116 = _e936;
                    let _e937 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_114), (&param_115), (&param_116));
                    let _e939 = pF;
                    pSpecular = ((_e939 * (_e933 * _e937)) * 3.1415927f);
                    let _e942 = pF;
                    let _e944 = diffuseColor;
                    let _e946 = pSpecular;
                    let _e948 = pNoL;
                    let _e950 = radiance_1;
                    let _e952 = color_1;
                    color_1 = (_e952 + (((((vec3<f32>(1f, 1f, 1f) - _e942) * _e944) + _e946) * _e948) * _e950));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e954 = i_9;
                    i_9 = (_e954 + bitcast<u32>(1i));
                }
            }
        }
    }
    let _e957 = color_1;
    let _e958 = albedo_2;
    let _e961 = material.params[1u];
    color_1 = mix(_e957, _e958, vec3(_e961));
    let _e964 = gEmissive;
    let _e966 = vParams_1;
    let _e970 = color_1;
    color_1 = (_e970 + (max(_e964, vec3<f32>(0f, 0f, 0f)) * (vec3<f32>(1f, 1f, 1f) + _e966.yzw)));
    let _e973 = frame.cameraPos;
    let _e975 = vWorldPos_1;
    dist = length((_e973.xyz - _e975));
    let _e978 = dist;
    let _e982 = frame.fogColor[3u];
    fog = (1f - exp((-(_e978) * _e982)));
    let _e988 = frame.groundColor[3u];
    if (_e988 != 0f) {
        let _e992 = frame.groundColor[3u];
        k = _e992;
        let _e993 = vWorldPos_1;
        let _e995 = frame.cameraPos;
        toEye = (_e993 - _e995.xyz);
        let _e998 = k;
        let _e1000 = toEye[1u];
        x_2 = (_e998 * _e1000);
        let _e1002 = x_2;
        if (abs(_e1002) < 0.0001f) {
            let _e1005 = x_2;
            local_10 = (1f - (0.5f * _e1005));
        } else {
            let _e1008 = x_2;
            let _e1013 = x_2;
            local_10 = ((1f - exp(min(-(_e1008), 60f))) / _e1013);
        }
        let _e1015 = local_10;
        span = _e1015;
        let _e1018 = frame.fogColor[3u];
        let _e1019 = k;
        let _e1023 = frame.cameraPos[1u];
        let _e1026 = frame.cameraPos[3u];
        atEye = (_e1018 * exp(min((-(_e1019) * (_e1023 - _e1026)), 30f)));
        let _e1032 = dist;
        let _e1034 = atEye;
        let _e1036 = span;
        fog = (1f - exp(((-(_e1032) * _e1034) * _e1036)));
    }
    let _e1040 = color_1;
    let _e1042 = frame.fogColor;
    let _e1044 = fog;
    rgb = mix(_e1040, _e1042.xyz, vec3(_e1044));
    let _e1049 = frame.reflectionExtra[3u];
    if (_e1049 > 0.5f) {
        let _e1051 = rgb;
        let _e1054 = rgb;
        rgb = (_e1054 / (vec3(1f) + _e1051));
    }
    let _e1056 = rgb;
    let _e1057 = opacity;
    outColor = vec4<f32>(_e1056.x, _e1056.y, _e1056.z, _e1057);
    let _e1062 = vCurrentClip_1;
    param_117 = _e1062;
    let _e1063 = vPreviousClip_1;
    param_118 = _e1063;
    let _e1064 = motionVector_u0028_vf4_u003b_vf4_u003b((&param_117), (&param_118));
    outMotion = _e1064;
    return;
}

@fragment 
fn main(@builtin(position) gl_FragCoord: vec4<f32>, @location(0) vWorldPos: vec3<f32>, @location(2) vUV: vec2<f32>, @location(1) vNormal: vec3<f32>, @location(3) vColor: vec4<f32>, @location(8) vTangent: vec4<f32>, @builtin(front_facing) gl_FrontFacing: bool, @location(5) vParams: vec4<f32>, @location(6) vCurrentClip: vec4<f32>, @location(7) vPreviousClip: vec4<f32>) -> FragmentOutput {
    gl_FragCoord_1 = gl_FragCoord;
    vWorldPos_1 = vWorldPos;
    vUV_1 = vUV;
    vNormal_1 = vNormal;
    vColor_1 = vColor;
    vTangent_1 = vTangent;
    gl_FrontFacing_1 = gl_FrontFacing;
    vParams_1 = vParams;
    vCurrentClip_1 = vCurrentClip;
    vPreviousClip_1 = vPreviousClip;
    main_1();
    let _e22 = outColor;
    let _e23 = outMotion;
    return FragmentOutput(_e22, _e23);
}
