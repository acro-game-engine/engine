// Generated from mesh_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 93c2519b46c99bab
// glsl-fnv1a64: cdc6289118c22086

diagnostic(off, derivative_uniformity);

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
}

struct ContactShadowMask {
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
    let _e213 = (*previous)[3u];
    if (_e213 <= 0f) {
        return vec2<f32>(0f, 0f);
    }
    let _e215 = (*previous);
    let _e218 = (*previous)[3u];
    let _e221 = (*current);
    let _e224 = (*current)[3u];
    return (((_e215.xy / vec2(_e218)) - (_e221.xy / vec2(_e224))) * vec2<f32>(0.5f, -0.5f));
}

fn planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b(fallback: ptr<function, vec3<f32>>, n: ptr<function, vec3<f32>>, ng: ptr<function, vec3<f32>>, roughness: ptr<function, f32>) -> vec3<f32> {
    var pn: vec3<f32>;
    var tolerance: f32;
    var onPlane: f32;
    var facing: f32;
    var glossy: f32;
    var weight: f32;
    var p: vec3<f32>;
    var clip: vec4<f32>;
    var uv: vec2<f32>;
    var radius: f32;
    var sum: vec3<f32>;
    var coverage: f32;
    var i: i32;
    var r: f32;
    var a: f32;
    var tap: vec2<f32>;
    var inside: vec2<f32>;
    var edge: f32;
    var t: vec4<f32>;
    var planar: vec3<f32>;

    let _e235 = frame.reflectionPlane;
    pn = _e235.xyz;
    let _e239 = frame.reflectionExtra[0u];
    tolerance = _e239;
    let _e240 = tolerance;
    let _e242 = tolerance;
    let _e243 = pn;
    let _e244 = vWorldPos_1;
    let _e248 = frame.reflectionPlane[3u];
    onPlane = (1f - smoothstep((_e240 * 0.5f), _e242, abs((dot(_e243, _e244) - _e248))));
    let _e253 = (*ng);
    let _e254 = pn;
    facing = smoothstep(0.5f, 0.9f, dot(_e253, _e254));
    let _e259 = frame.reflectionParams[1u];
    let _e263 = frame.reflectionParams[1u];
    let _e264 = (*roughness);
    glossy = (1f - smoothstep((_e259 * 0.5f), _e263, _e264));
    let _e269 = frame.reflectionParams[0u];
    let _e270 = onPlane;
    let _e272 = facing;
    let _e274 = glossy;
    weight = (((_e269 * _e270) * _e272) * _e274);
    let _e276 = weight;
    if (_e276 <= 0f) {
        let _e278 = (*fallback);
        return _e278;
    }
    let _e279 = vWorldPos_1;
    let _e280 = (*n);
    let _e281 = pn;
    let _e282 = (*n);
    let _e283 = pn;
    let _e289 = frame.reflectionParams[3u];
    p = (_e279 + ((_e280 - (_e281 * dot(_e282, _e283))) * _e289));
    let _e293 = frame.reflectionViewProj;
    let _e294 = p;
    clip = (_e293 * vec4<f32>(_e294.x, _e294.y, _e294.z, 1f));
    let _e301 = clip[0u];
    let _e303 = clip[1u];
    let _e307 = clip[3u];
    uv = (((vec2<f32>(_e301, -(_e303)) / vec2(_e307)) * 0.5f) + vec2(0.5f));
    let _e315 = frame.reflectionParams[2u];
    let _e316 = (*roughness);
    radius = (_e315 * _e316);
    sum = vec3<f32>(0f, 0f, 0f);
    coverage = 0f;
    i = 0i;
    loop {
        let _e318 = i;
        if (_e318 < 12i) {
            let _e320 = i;
            let _e325 = radius;
            r = (sqrt(((f32(_e320) + 0.5f) / 12f)) * _e325);
            let _e327 = i;
            a = (f32(_e327) * 2.3999631f);
            let _e330 = uv;
            let _e331 = a;
            let _e335 = frame.reflectionExtra[1u];
            let _e337 = a;
            let _e340 = r;
            tap = (_e330 + (vec2<f32>((cos(_e331) * _e335), sin(_e337)) * _e340));
            let _e343 = tap;
            let _e344 = tap;
            inside = min(_e343, (vec2(1f) - _e344));
            let _e349 = inside[0u];
            let _e351 = inside[1u];
            edge = smoothstep(0f, 0.04f, min(_e349, _e351));
            let _e354 = tap;
            let _e358 = textureSampleLevel(occlusionMap, materialSampler, clamp(_e354, vec2(0f), vec2(1f)), 0f);
            t = _e358;
            let _e359 = t;
            let _e361 = t;
            let _e367 = edge;
            let _e369 = sum;
            sum = (_e369 + ((_e359.xyz / (vec3(1f) - min(_e361.xyz, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e367));
            let _e372 = t[3u];
            let _e373 = edge;
            let _e375 = coverage;
            coverage = (_e375 + (_e372 * _e373));
            continue;
        } else {
            break;
        }
        continuing {
            let _e377 = i;
            i = (_e377 + 1i);
        }
    }
    let _e379 = sum;
    let _e382 = (*fallback);
    let _e383 = coverage;
    planar = ((_e379 / vec3(12f)) + (_e382 * (1f - (_e383 / 12f))));
    let _e388 = (*fallback);
    let _e389 = planar;
    let _e390 = weight;
    return mix(_e388, _e389, vec3(_e390));
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_1: ptr<function, f32>) -> vec2<f32> {
    var r_1: vec4<f32>;
    var a004_: f32;

    let _e214 = (*roughness_1);
    r_1 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e214) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e218 = r_1[0u];
    let _e220 = r_1[0u];
    let _e222 = (*NoV);
    let _e227 = r_1[0u];
    let _e230 = r_1[1u];
    a004_ = ((min((_e218 * _e220), exp2((-9.28f * _e222))) * _e227) + _e230);
    let _e232 = a004_;
    let _e234 = r_1;
    return ((vec2<f32>(-1.04f, 1.04f) * _e232) + _e234.zw);
}

fn sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(image: texture_2d<f32>, s: sampler, region: ptr<function, vec4<i32>>, uv_1: ptr<function, vec2<f32>>) -> vec3<f32> {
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

    let _e226 = (*uv_1);
    let _e227 = (*region);
    p_1 = ((_e226 * vec2<f32>(_e227.zw)) - vec2(0.5f));
    let _e233 = p_1;
    f = floor(_e233);
    let _e235 = p_1;
    let _e236 = f;
    t_1 = (_e235 - _e236);
    let _e239 = f[0u];
    x0_ = i32(_e239);
    let _e242 = f[1u];
    y0_ = i32(_e242);
    let _e244 = x0_;
    if (_e244 < 0i) {
        let _e247 = (*region)[2u];
        let _e248 = x0_;
        x0_ = (_e248 + _e247);
    }
    let _e250 = x0_;
    let _e252 = (*region)[2u];
    if (_e250 >= _e252) {
        let _e255 = (*region)[2u];
        let _e256 = x0_;
        x0_ = (_e256 - _e255);
    }
    let _e258 = x0_;
    let _e261 = (*region)[2u];
    if ((_e258 + 1i) == _e261) {
        local = 0i;
    } else {
        let _e263 = x0_;
        local = (_e263 + 1i);
    }
    let _e265 = local;
    x1_ = _e265;
    let _e266 = y0_;
    let _e269 = (*region)[3u];
    y1_ = min((_e266 + 1i), (_e269 - 1i));
    let _e272 = y0_;
    y0_ = max(_e272, 0i);
    let _e274 = (*region);
    let _e276 = x0_;
    let _e277 = y0_;
    let _e280 = textureLoad(image, (_e274.xy + vec2<i32>(_e276, _e277)), 0i);
    a_1 = _e280.xyz;
    let _e282 = (*region);
    let _e284 = x1_;
    let _e285 = y0_;
    let _e288 = textureLoad(image, (_e282.xy + vec2<i32>(_e284, _e285)), 0i);
    b = _e288.xyz;
    let _e290 = (*region);
    let _e292 = x0_;
    let _e293 = y1_;
    let _e296 = textureLoad(image, (_e290.xy + vec2<i32>(_e292, _e293)), 0i);
    c = _e296.xyz;
    let _e298 = (*region);
    let _e300 = x1_;
    let _e301 = y1_;
    let _e304 = textureLoad(image, (_e298.xy + vec2<i32>(_e300, _e301)), 0i);
    d = _e304.xyz;
    let _e306 = a_1;
    let _e307 = b;
    let _e309 = t_1[0u];
    let _e312 = c;
    let _e313 = d;
    let _e315 = t_1[0u];
    let _e319 = t_1[1u];
    return mix(mix(_e306, _e307, vec3(_e309)), mix(_e312, _e313, vec3(_e315)), vec3(_e319));
}

fn equirectUV_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e212 = (*d_1)[0u];
    let _e214 = (*d_1)[2u];
    let _e220 = (*d_1)[1u];
    return vec2<f32>(((atan2(_e212, -(_e214)) * 0.15915494f) + 0.5f), (acos(clamp(_e220, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_2: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e213 = (*cs)[0u];
    let _e215 = (*d_2)[0u];
    let _e218 = (*cs)[1u];
    let _e220 = (*d_2)[2u];
    let _e224 = (*d_2)[1u];
    let _e226 = (*cs)[1u];
    let _e228 = (*d_2)[0u];
    let _e231 = (*cs)[0u];
    let _e233 = (*d_2)[2u];
    return vec3<f32>(((_e213 * _e215) - (_e218 * _e220)), _e224, ((_e226 * _e228) + (_e231 * _e233)));
}

fn environmentRadiance_u0028_vf3_u003b_f1_u003b(d_3: ptr<function, vec3<f32>>, roughness_2: ptr<function, f32>) -> vec3<f32> {
    var uv_2: vec2<f32>;
    var param: vec3<f32>;
    var param_1: vec2<f32>;
    var param_2: vec3<f32>;
    var level: f32;
    var i_1: i32;
    var a_2: vec3<f32>;
    var param_3: vec4<i32>;
    var indexable: array<vec4<i32>, 6>;
    var param_4: vec2<f32>;
    var b_1: vec3<f32>;
    var param_5: vec4<i32>;
    var indexable_1: array<vec4<i32>, 6>;
    var param_6: vec2<f32>;

    let _e226 = (*d_3);
    param = _e226;
    let _e228 = frame.environment;
    param_1 = _e228.zw;
    let _e230 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param), (&param_1));
    param_2 = _e230;
    let _e231 = equirectUV_u0028_vf3_u003b((&param_2));
    uv_2 = _e231;
    let _e232 = (*roughness_2);
    level = (_e232 * 5f);
    let _e234 = level;
    i_1 = min(i32(_e234), 4i);
    let _e237 = i_1;
    indexable = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e239 = indexable[_e237];
    param_3 = _e239;
    let _e240 = uv_2;
    param_4 = _e240;
    let _e241 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_3), (&param_4));
    a_2 = _e241;
    let _e242 = i_1;
    indexable_1 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e245 = indexable_1[(_e242 + 1i)];
    param_5 = _e245;
    let _e246 = uv_2;
    param_6 = _e246;
    let _e247 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_5), (&param_6));
    b_1 = _e247;
    let _e248 = a_2;
    let _e249 = b_1;
    let _e250 = level;
    let _e251 = i_1;
    let _e258 = frame.environment[1u];
    return (mix(_e248, _e249, vec3((_e250 - f32(_e251)))) * _e258);
}

fn environmentBRDFTable_u0028_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, roughness_3: ptr<function, f32>) -> vec2<f32> {
    var uv_3: vec2<f32>;

    let _e213 = (*NoV_1);
    let _e214 = (*roughness_3);
    uv_3 = (((vec2<f32>(_e213, _e214) * 31f) + vec2(0.5f)) / vec2(32f));
    let _e221 = uv_3;
    let _e222 = textureSample(brdfTable, brdfSampler, _e221);
    return _e222.xy;
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_2: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e216 = (*a_3);
    let _e217 = (*a_3);
    a2_ = (_e216 * _e217);
    let _e219 = (*NoL);
    let _e220 = (*NoV_2);
    let _e221 = (*NoV_2);
    let _e223 = a2_;
    let _e226 = a2_;
    ggxV = (_e219 * sqrt((((_e220 * _e221) * (1f - _e223)) + _e226)));
    let _e230 = (*NoV_2);
    let _e231 = (*NoL);
    let _e232 = (*NoL);
    let _e234 = a2_;
    let _e237 = a2_;
    ggxL = (_e230 * sqrt((((_e231 * _e232) * (1f - _e234)) + _e237)));
    let _e241 = ggxV;
    let _e242 = ggxL;
    return (0.5f / max((_e241 + _e242), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_4: f32;

    let _e214 = (*a_4);
    let _e215 = (*a_4);
    a2_1 = (_e214 * _e215);
    let _e217 = (*NoH);
    let _e218 = (*NoH);
    let _e220 = a2_1;
    d_4 = (((_e217 * _e218) * (_e220 - 1f)) + 1f);
    let _e224 = a2_1;
    let _e225 = d_4;
    let _e227 = d_4;
    return (_e224 / ((3.1415927f * _e225) * _e227));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e213 = (*VoH);
    f_1 = pow((1f - _e213), 5f);
    let _e216 = (*f0_);
    let _e217 = (*f0_);
    let _e219 = f_1;
    return (_e216 + ((vec3<f32>(1f, 1f, 1f) - _e217) * _e219));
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

    let _e227 = frame.shadowAtlas;
    texel = _e227.xy;
    let _e231 = frame.shadowAtlas[2u];
    radius_1 = i32(_e231);
    let _e233 = radius_1;
    if (_e233 <= 0i) {
        let _e235 = (*uv_4);
        let _e236 = (*bounds);
        let _e238 = (*bounds);
        let _e240 = clamp(_e235, _e236.xy, _e238.zw);
        let _e241 = (*ref_);
        let _e244 = vec3<f32>(_e240.x, _e240.y, _e241);
        let _e247 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e244.xy, _e244.z);
        return _e247;
    }
    let _e248 = (*uv_4);
    let _e249 = texel;
    p_2 = (_e248 / _e249);
    let _e251 = p_2;
    base = floor((_e251 + vec2(0.5f)));
    let _e255 = p_2;
    let _e258 = base;
    st = ((_e255 + vec2(0.5f)) - _e258);
    let _e260 = base;
    let _e263 = texel;
    base = ((_e260 - vec2(0.5f)) * _e263);
    let _e265 = radius_1;
    if (_e265 == 1i) {
        let _e267 = st;
        w[0i] = (vec2(3f) - (_e267 * 2f));
        let _e272 = st;
        w[1i] = (vec2(1f) + (_e272 * 2f));
        let _e277 = st;
        let _e281 = w[0i];
        o[0i] = (((vec2(2f) - _e277) / _e281) - vec2(1f));
        let _e286 = st;
        let _e288 = w[1i];
        o[1i] = ((_e286 / _e288) + vec2(1f));
        n_1 = 2i;
        norm = 0.0625f;
    } else {
        let _e293 = st;
        w[0i] = (vec2(4f) - (_e293 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e299 = st;
        w[2i] = (vec2(1f) + (_e299 * 3f));
        let _e304 = st;
        let _e309 = w[0i];
        o[0i] = (((vec2(3f) - (_e304 * 2f)) / _e309) - vec2(2f));
        let _e314 = st;
        let _e318 = w[1i];
        o[1i] = ((vec2(3f) + _e314) / _e318);
        let _e321 = st;
        let _e323 = w[2i];
        o[2i] = ((_e321 / _e323) + vec2(2f));
        n_1 = 3i;
        norm = 0.0069444445f;
    }
    sum_1 = 0f;
    j = 0i;
    loop {
        let _e328 = j;
        let _e329 = n_1;
        if (_e328 < _e329) {
            i_2 = 0i;
            loop {
                let _e331 = i_2;
                let _e332 = n_1;
                if (_e331 < _e332) {
                    let _e334 = base;
                    let _e335 = i_2;
                    let _e338 = o[_e335][0u];
                    let _e339 = j;
                    let _e342 = o[_e339][1u];
                    let _e344 = texel;
                    let _e347 = (*bounds);
                    let _e349 = (*bounds);
                    tap_1 = clamp((_e334 + (vec2<f32>(_e338, _e342) * _e344)), _e347.xy, _e349.zw);
                    let _e352 = i_2;
                    let _e355 = w[_e352][0u];
                    let _e356 = j;
                    let _e359 = w[_e356][1u];
                    let _e361 = tap_1;
                    let _e362 = (*ref_);
                    let _e365 = vec3<f32>(_e361.x, _e361.y, _e362);
                    let _e368 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e365.xy, _e365.z);
                    let _e370 = sum_1;
                    sum_1 = (_e370 + ((_e355 * _e359) * _e368));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e372 = i_2;
                    i_2 = (_e372 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e374 = j;
            j = (_e374 + 1i);
        }
    }
    let _e376 = sum_1;
    let _e377 = norm;
    return (_e376 * _e377);
}

fn shadowNoise_u0028_() -> f32 {
    var p_3: vec2<f32>;

    let _e211 = gl_FragCoord_1;
    let _e215 = frame.shadowParams[3u];
    p_3 = (_e211.xy + vec2((5.588238f * _e215)));
    let _e219 = p_3;
    return fract((52.982918f * fract(dot(_e219, vec2<f32>(0.06711056f, 0.00583715f)))));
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

    let _e227 = frame.shadowAtlas;
    let _e229 = (*radius_2);
    scale = (_e227.xy * _e229);
    let _e231 = shadowNoise_u0028_();
    angle = (_e231 * 6.2831855f);
    let _e233 = angle;
    let _e235 = angle;
    rot = vec2<f32>(cos(_e233), sin(_e235));
    let _e238 = (*taps);
    inv = (1f / f32(_e238));
    sum_2 = 0f;
    total = 0f;
    i_3 = 0i;
    loop {
        let _e241 = i_3;
        let _e242 = (*taps);
        if (_e241 < _e242) {
            let _e244 = i_3;
            let _e247 = inv;
            r2_ = ((f32(_e244) + 0.5f) * _e247);
            let _e249 = rot;
            let _e250 = r2_;
            o_1 = (_e249 * sqrt(_e250));
            let _e253 = r2_;
            w_1 = (1f - (0.5f * _e253));
            let _e256 = (*uv_5);
            let _e257 = o_1;
            let _e258 = scale;
            let _e261 = (*bounds_1);
            let _e263 = (*bounds_1);
            tap_2 = clamp((_e256 + (_e257 * _e258)), _e261.xy, _e263.zw);
            let _e266 = w_1;
            let _e267 = tap_2;
            let _e268 = (*ref_1);
            let _e271 = vec3<f32>(_e267.x, _e267.y, _e268);
            let _e274 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e271.xy, _e271.z);
            let _e276 = sum_2;
            sum_2 = (_e276 + (_e266 * _e274));
            let _e278 = w_1;
            let _e279 = total;
            total = (_e279 + _e278);
            let _e282 = rot[0u];
            let _e285 = rot[1u];
            let _e289 = rot[0u];
            let _e292 = rot[1u];
            rot = vec2<f32>(((_e282 * -0.7373688f) - (_e285 * 0.6754903f)), ((_e289 * 0.6754903f) + (_e292 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e296 = i_3;
            i_3 = (_e296 + 1i);
        }
    }
    let _e298 = sum_2;
    let _e299 = total;
    return (_e298 / _e299);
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

    let _e225 = frame.shadowLocal[2u];
    taps_1 = i32(_e225);
    let _e227 = taps_1;
    if (_e227 > 0i) {
        let _e229 = (*uv_6);
        param_7 = _e229;
        let _e230 = (*ref_2);
        param_8 = _e230;
        let _e231 = (*bounds_2);
        param_9 = _e231;
        let _e232 = (*radius_3);
        param_10 = _e232;
        let _e233 = taps_1;
        param_11 = _e233;
        let _e234 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param_7), (&param_8), (&param_9), (&param_10), (&param_11));
        return _e234;
    }
    let _e235 = (*uv_6);
    param_12 = _e235;
    let _e236 = (*ref_2);
    param_13 = _e236;
    let _e237 = (*bounds_2);
    param_14 = _e237;
    let _e238 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_12), (&param_13), (&param_14));
    return _e238;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e214 = frame.shadowAtlas;
    halfTexel = (_e214.xy * 0.5f);
    let _e217 = (*origin);
    let _e218 = halfTexel;
    let _e219 = (_e217 + _e218);
    let _e220 = (*origin);
    let _e221 = (*size);
    let _e223 = halfTexel;
    let _e224 = ((_e220 + _e221) - _e223);
    return vec4<f32>(_e219.x, _e219.y, _e224.x, _e224.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local_1: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var param_15: vec2<f32>;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var param_19: vec4<f32>;
    var param_20: f32;

    let _e221 = (*origin_1);
    let _e222 = (*local_1);
    let _e223 = (*size_1);
    let _e226 = (*origin_1);
    param_15 = _e226;
    let _e227 = (*size_1);
    param_16 = _e227;
    let _e228 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_15), (&param_16));
    param_17 = (_e221 + (_e222 * _e223));
    let _e229 = (*ref_3);
    param_18 = _e229;
    param_19 = _e228;
    let _e230 = (*radius_4);
    param_20 = _e230;
    let _e231 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_17), (&param_18), (&param_19), (&param_20));
    return _e231;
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
    var phi_1078_: bool;
    var phi_1085_: bool;
    var phi_1092_: bool;
    var phi_1099_: bool;
    var phi_1186_: bool;

    let _e246 = frame.shadowInfo[2u];
    spots = u32(_e246);
    let _e248 = (*index);
    let _e249 = spots;
    if (_e248 < _e249) {
        let _e251 = (*index);
        let _e254 = frame.spotShadowParams[_e251];
        params = _e254;
        let _e255 = (*index);
        let _e258 = frame.spotShadowMatrices[_e255];
        let _e259 = (*p_4);
        clip0_ = (_e258 * vec4<f32>(_e259.x, _e259.y, _e259.z, 1f));
        let _e266 = params[2u];
        let _e268 = clip0_[3u];
        texel_1 = (_e266 * max(_e268, 0f));
        let _e271 = (*p_4);
        let _e272 = (*ng_1);
        let _e273 = texel_1;
        let _e276 = frame.shadowLocal[0u];
        let _e280 = (*l);
        let _e281 = texel_1;
        let _e284 = frame.shadowLocal[1u];
        q = ((_e271 + (_e272 * (_e273 * _e276))) + (_e280 * (_e281 * _e284)));
        let _e288 = (*index);
        let _e291 = frame.spotShadowMatrices[_e288];
        let _e292 = q;
        clip_1 = (_e291 * vec4<f32>(_e292.x, _e292.y, _e292.z, 1f));
        let _e299 = clip_1[3u];
        if (_e299 <= 0f) {
            return 1f;
        }
        let _e301 = clip_1;
        let _e304 = clip_1[3u];
        local_2 = (_e301.xyz / vec3(_e304));
        let _e308 = local_2[0u];
        let _e309 = (_e308 < 0f);
        phi_1078_ = _e309;
        if !(_e309) {
            let _e312 = local_2[0u];
            phi_1078_ = (_e312 > 1f);
        }
        let _e315 = phi_1078_;
        phi_1085_ = _e315;
        if !(_e315) {
            let _e318 = local_2[1u];
            phi_1085_ = (_e318 < 0f);
        }
        let _e321 = phi_1085_;
        phi_1092_ = _e321;
        if !(_e321) {
            let _e324 = local_2[1u];
            phi_1092_ = (_e324 > 1f);
        }
        let _e327 = phi_1092_;
        phi_1099_ = _e327;
        if !(_e327) {
            let _e330 = local_2[2u];
            phi_1099_ = (_e330 > 1f);
        }
        let _e333 = phi_1099_;
        if _e333 {
            return 1f;
        }
        let _e334 = local_2;
        param_21 = _e334.xy;
        let _e337 = local_2[2u];
        param_22 = _e337;
        let _e338 = params;
        param_23 = _e338.xy;
        let _e341 = frame.shadowTiles;
        param_24 = _e341.zw;
        let _e345 = frame.shadowLocal[3u];
        param_25 = _e345;
        let _e346 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_21), (&param_22), (&param_23), (&param_24), (&param_25));
        return _e346;
    }
    let _e347 = (*index);
    let _e348 = spots;
    point = (_e347 - _e348);
    let _e350 = point;
    let _e353 = frame.shadowInfo[3u];
    if (_e350 >= u32(_e353)) {
        return 1f;
    }
    let _e356 = point;
    let _e359 = frame.pointShadowPositions[_e356];
    position = _e359;
    let _e360 = point;
    let _e363 = frame.pointShadowParams[_e360];
    params_1 = _e363;
    let _e365 = position[3u];
    let _e366 = (*p_4);
    let _e367 = position;
    texel_2 = (_e365 * length((_e366 - _e367.xyz)));
    let _e372 = (*p_4);
    let _e373 = (*ng_1);
    let _e374 = texel_2;
    let _e377 = frame.shadowLocal[0u];
    let _e381 = (*l);
    let _e382 = texel_2;
    let _e385 = frame.shadowLocal[1u];
    let _e389 = position;
    d_5 = (((_e372 + (_e373 * (_e374 * _e377))) + (_e381 * (_e382 * _e385))) - _e389.xyz);
    let _e392 = d_5;
    a_5 = abs(_e392);
    let _e395 = a_5[0u];
    let _e397 = a_5[1u];
    let _e398 = (_e395 >= _e397);
    phi_1186_ = _e398;
    if _e398 {
        let _e400 = a_5[0u];
        let _e402 = a_5[2u];
        phi_1186_ = (_e400 >= _e402);
    }
    let _e405 = phi_1186_;
    if _e405 {
        let _e407 = d_5[0u];
        face = select(1i, 0i, (_e407 > 0f));
        let _e411 = a_5[0u];
        m = _e411;
    } else {
        let _e413 = a_5[1u];
        let _e415 = a_5[2u];
        if (_e413 >= _e415) {
            let _e418 = d_5[1u];
            face = select(3i, 2i, (_e418 > 0f));
            let _e422 = a_5[1u];
            m = _e422;
        } else {
            let _e424 = d_5[2u];
            face = select(5i, 4i, (_e424 > 0f));
            let _e428 = a_5[2u];
            m = _e428;
        }
    }
    let _e429 = m;
    if (_e429 <= 0f) {
        return 1f;
    }
    let _e431 = d_5;
    let _e432 = face;
    indexable_2 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e434 = indexable_2[_e432];
    let _e436 = d_5;
    let _e437 = face;
    indexable_3 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e439 = indexable_3[_e437];
    let _e442 = m;
    let _e445 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e431, _e434), dot(_e436, _e439)) / vec2((_e442 * _e445)));
    let _e450 = params_1[2u];
    let _e452 = params_1[3u];
    let _e453 = m;
    ref_4 = (_e450 + (_e452 / _e453));
    let _e456 = ref_4;
    if (_e456 > 1f) {
        return 1f;
    }
    let _e458 = params_1;
    let _e460 = face;
    let _e469 = face;
    let _e474 = frame.shadowFaces;
    origin_2 = (_e458.xy + (vec2<f32>(f32((_e460 - (i32(floor((f32(_e460) / f32(3i)))) * 3i))), f32((_e469 / 3i))) * _e474.xy));
    let _e479 = st_1[0u];
    let _e483 = st_1[1u];
    param_26 = vec2<f32>((0.5f + (0.5f * _e479)), (0.5f - (0.5f * _e483)));
    let _e487 = ref_4;
    param_27 = _e487;
    let _e488 = origin_2;
    param_28 = _e488;
    let _e490 = frame.shadowFaces;
    param_29 = _e490.xy;
    let _e494 = frame.shadowLocal[3u];
    param_30 = _e494;
    let _e495 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_26), (&param_27), (&param_28), (&param_29), (&param_30));
    return _e495;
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

    let _e220 = (*i_4);
    let _e223 = lightPositions.data[_e220];
    position_1 = _e223;
    let _e224 = position_1;
    let _e226 = vWorldPos_1;
    toLight = (_e224.xyz - _e226);
    let _e228 = toLight;
    let _e229 = toLight;
    d2_ = dot(_e228, _e229);
    let _e231 = d2_;
    let _e233 = position_1[3u];
    x = (_e231 * _e233);
    let _e235 = x;
    let _e236 = x;
    window = clamp((1f - (_e235 * _e236)), 0f, 1f);
    let _e240 = toLight;
    let _e241 = d2_;
    (*l_1) = (_e240 * inverseSqrt(max(_e241, 0.00000001f)));
    let _e245 = (*i_4);
    let _e248 = lightColors.data[_e245];
    color = _e248;
    let _e249 = (*i_4);
    let _e252 = lightDirections.data[_e249];
    direction = _e252;
    let _e253 = (*l_1);
    let _e255 = direction;
    let _e259 = color[3u];
    let _e262 = direction[3u];
    cone = clamp(((dot(-(_e253), _e255.xyz) * _e259) + _e262), 0f, 1f);
    let _e265 = color;
    let _e267 = window;
    let _e268 = window;
    let _e270 = cone;
    let _e272 = cone;
    let _e274 = d2_;
    return (_e265.xyz * ((((_e267 * _e268) * _e270) * _e272) / max(_e274, 0.0001f)));
}

fn lightIndex_u0028_u1_u003b(i_5: ptr<function, u32>) -> u32 {
    var word: u32;

    let _e212 = (*i_5);
    word = (_e212 / 3u);
    let _e214 = word;
    let _e217 = word;
    let _e222 = lightIndices.data[(_e214 >> bitcast<u32>(2i))][(_e217 & 3u)];
    let _e223 = (*i_5);
    let _e224 = word;
    return ((_e222 >> bitcast<u32>(((_e223 - (_e224 * 3u)) * 10u))) & 1023u);
}

fn clusterLights_u0028_() -> vec2<u32> {
    var depth: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;

    let _e216 = frame.viewDepth;
    let _e218 = vWorldPos_1;
    let _e222 = frame.viewDepth[3u];
    depth = (dot(_e216.xyz, _e218) + _e222);
    let _e224 = gl_FragCoord_1;
    let _e227 = frame.clusterScale;
    let _e232 = frame.clusterGrid;
    tile = clamp(floor((_e224.xy * _e227.xy)), vec2<f32>(0f, 0f), (_e232.xy - vec2(1f)));
    let _e237 = depth;
    let _e242 = frame.clusterScale[2u];
    let _e246 = frame.clusterScale[3u];
    let _e251 = frame.clusterGrid[2u];
    slice = clamp(floor(((log2(max(_e237, 0.000001f)) * _e242) + _e246)), 0f, (_e251 - 1f));
    let _e254 = slice;
    let _e257 = frame.clusterGrid[1u];
    let _e260 = tile[1u];
    let _e264 = frame.clusterGrid[0u];
    let _e267 = tile[0u];
    cluster = u32(((((_e254 * _e257) + _e260) * _e264) + _e267));
    let _e270 = cluster;
    let _e273 = cluster;
    let _e278 = lightCells.data[(_e270 >> bitcast<u32>(2i))][(_e273 & 3u)];
    cell = _e278;
    let _e279 = cell;
    let _e281 = cell;
    return vec2<u32>((_e279 & 65535u), (_e281 >> bitcast<u32>(16i)));
}

fn hemisphere_u0028_vf3_u003b(d_6: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e212 = frame.groundColor;
    let _e215 = frame.skyColor;
    let _e218 = (*d_6)[1u];
    let _e225 = frame.skyColor[3u];
    return (mix(_e212.xyz, _e215.xyz, vec3(((_e218 * 0.5f) + 0.5f))) * _e225);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_7: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e214 = (*d_7)[1u];
    (*y)[1i] = (0.488603f * _e214);
    let _e218 = (*d_7)[2u];
    (*y)[2i] = (0.488603f * _e218);
    let _e222 = (*d_7)[0u];
    (*y)[3i] = (0.488603f * _e222);
    let _e226 = (*d_7)[0u];
    let _e229 = (*d_7)[1u];
    (*y)[4i] = ((1.092548f * _e226) * _e229);
    let _e233 = (*d_7)[1u];
    let _e236 = (*d_7)[2u];
    (*y)[5i] = ((1.092548f * _e233) * _e236);
    let _e240 = (*d_7)[2u];
    let _e243 = (*d_7)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e240) * _e243) - 1f));
    let _e249 = (*d_7)[0u];
    let _e252 = (*d_7)[2u];
    (*y)[7i] = ((1.092548f * _e249) * _e252);
    let _e256 = (*d_7)[0u];
    let _e258 = (*d_7)[0u];
    let _e261 = (*d_7)[1u];
    let _e263 = (*d_7)[1u];
    (*y)[8i] = (0.546274f * ((_e256 * _e258) - (_e261 * _e263)));
    return;
}

fn environmentIrradiance_u0028_vf3_u003b(n_2: ptr<function, vec3<f32>>) -> vec3<f32> {
    var param_31: vec3<f32>;
    var param_32: vec2<f32>;
    var y_1: array<f32, 9>;
    var param_33: vec3<f32>;
    var param_34: array<f32, 9>;
    var sum_3: vec3<f32>;
    var i_6: i32;

    let _e218 = (*n_2);
    param_31 = _e218;
    let _e220 = frame.environment;
    param_32 = _e220.zw;
    let _e222 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_31), (&param_32));
    param_33 = _e222;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_33), (&param_34));
    let _e223 = param_34;
    y_1 = _e223;
    sum_3 = vec3<f32>(0f, 0f, 0f);
    i_6 = 0i;
    loop {
        let _e224 = i_6;
        if (_e224 < 9i) {
            let _e226 = i_6;
            let _e229 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e226, 0i)), 0i);
            let _e231 = i_6;
            let _e233 = y_1[_e231];
            let _e235 = sum_3;
            sum_3 = (_e235 + (_e229.xyz * _e233));
            continue;
        } else {
            break;
        }
        continuing {
            let _e237 = i_6;
            i_6 = (_e237 + 1i);
        }
    }
    let _e239 = sum_3;
    let _e243 = frame.environment[1u];
    return (max(_e239, vec3<f32>(0f, 0f, 0f)) * _e243);
}

fn contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_5: ptr<function, vec3<f32>>, n_3: ptr<function, vec3<f32>>, l_2: ptr<function, vec3<f32>>) -> f32 {
    var facing_1: f32;
    var shift: i32;
    var pixel: vec2<i32>;
    var at: vec2<f32>;
    var base_1: vec2<i32>;
    var width: i32;
    var depth_1: f32;
    var tolerance_1: f32;
    var sum_4: f32;
    var total_1: f32;
    var nearest: f32;
    var nearestValue: f32;
    var y_2: i32;
    var x_1: i32;
    var q_1: vec2<i32>;
    var d_8: vec2<f32>;
    var weight_1: f32;
    var word_1: u32;
    var difference: f32;
    var visibility: f32;
    var local_3: f32;
    var phi_1405_: bool;
    var phi_1413_: bool;

    let _e234 = (*n_3);
    let _e235 = (*l_2);
    facing_1 = smoothstep(0f, 0.05f, dot(_e234, _e235));
    let _e240 = frame.shadowInfo[1u];
    let _e242 = facing_1;
    if ((_e240 < 0.5f) || (_e242 <= 0f)) {
        return 1f;
    }
    let _e247 = frame.shadowFaces[3u];
    shift = i32(_e247);
    let _e249 = gl_FragCoord_1;
    pixel = vec2<i32>(_e249.xy);
    let _e252 = pixel;
    let _e254 = shift;
    at = (vec2<f32>(_e252) / vec2(f32((1i << bitcast<u32>(_e254)))));
    let _e260 = pixel;
    let _e261 = shift;
    base_1 = (_e260 >> bitcast<vec2<u32>>(vec2(_e261)));
    let _e267 = frame.shadowInfo[1u];
    width = i32(_e267);
    let _e270 = frame.shadowDepthRow;
    let _e272 = (*p_5);
    let _e276 = frame.shadowDepthRow[3u];
    depth_1 = (dot(_e270.xyz, _e272) + _e276);
    let _e278 = depth_1;
    tolerance_1 = ((0.005f * _e278) + 0.001f);
    sum_4 = 0f;
    total_1 = 0f;
    let _e281 = depth_1;
    nearest = (0.1f * _e281);
    nearestValue = 255f;
    y_2 = -1i;
    loop {
        let _e283 = y_2;
        if (_e283 <= 1i) {
            x_1 = -1i;
            loop {
                let _e285 = x_1;
                if (_e285 <= 1i) {
                    let _e287 = base_1;
                    let _e288 = x_1;
                    let _e289 = y_2;
                    q_1 = (_e287 + vec2<i32>(_e288, _e289));
                    let _e293 = q_1[0u];
                    let _e294 = (_e293 < 0i);
                    phi_1405_ = _e294;
                    if !(_e294) {
                        let _e297 = q_1[1u];
                        phi_1405_ = (_e297 < 0i);
                    }
                    let _e300 = phi_1405_;
                    phi_1413_ = _e300;
                    if !(_e300) {
                        let _e303 = q_1[0u];
                        let _e304 = width;
                        phi_1413_ = (_e303 >= _e304);
                    }
                    let _e307 = phi_1413_;
                    if _e307 {
                        continue;
                    }
                    let _e308 = at;
                    let _e309 = q_1;
                    d_8 = max((vec2<f32>(1.5f, 1.5f) - abs((_e308 - vec2<f32>(_e309)))), vec2<f32>(0f, 0f));
                    let _e316 = d_8[0u];
                    let _e318 = d_8[1u];
                    weight_1 = (_e316 * _e318);
                    let _e321 = q_1[1u];
                    let _e322 = width;
                    let _e325 = q_1[0u];
                    let _e329 = contactMask.words[((_e321 * _e322) + _e325)];
                    word_1 = _e329;
                    let _e330 = word_1;
                    let _e333 = depth_1;
                    difference = abs((bitcast<f32>((_e330 & 4294967040u)) - _e333));
                    let _e336 = difference;
                    let _e337 = nearest;
                    if (_e336 < _e337) {
                        let _e339 = difference;
                        nearest = _e339;
                        let _e340 = word_1;
                        nearestValue = f32((_e340 & 255u));
                    }
                    let _e343 = weight_1;
                    let _e345 = difference;
                    let _e346 = tolerance_1;
                    if ((_e343 <= 0f) || (_e345 > _e346)) {
                        continue;
                    }
                    let _e349 = weight_1;
                    let _e350 = word_1;
                    let _e354 = sum_4;
                    sum_4 = (_e354 + (_e349 * f32((_e350 & 255u))));
                    let _e356 = weight_1;
                    let _e357 = total_1;
                    total_1 = (_e357 + _e356);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e359 = x_1;
                    x_1 = (_e359 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e361 = y_2;
            y_2 = (_e361 + 1i);
        }
    }
    let _e363 = total_1;
    if (_e363 > 0f) {
        let _e365 = sum_4;
        let _e366 = total_1;
        local_3 = (_e365 / (255f * _e366));
    } else {
        let _e369 = nearestValue;
        local_3 = (_e369 / 255f);
    }
    let _e371 = local_3;
    visibility = _e371;
    let _e372 = visibility;
    let _e373 = facing_1;
    return mix(1f, _e372, _e373);
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_1: ptr<function, i32>, p_6: ptr<function, vec3<f32>>, radius_5: ptr<function, f32>) -> f32 {
    var local_4: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_35: vec2<f32>;
    var param_36: f32;
    var param_37: vec2<f32>;
    var param_38: vec2<f32>;
    var param_39: f32;
    var phi_769_: bool;
    var phi_776_: bool;
    var phi_783_: bool;

    let _e220 = (*c_1);
    let _e223 = frame.cascadeMatrices[_e220];
    let _e224 = (*p_6);
    local_4 = (_e223 * vec4<f32>(_e224.x, _e224.y, _e224.z, 1f)).xyz;
    let _e232 = local_4[0u];
    let _e233 = (_e232 < 0f);
    phi_769_ = _e233;
    if !(_e233) {
        let _e236 = local_4[0u];
        phi_769_ = (_e236 > 1f);
    }
    let _e239 = phi_769_;
    phi_776_ = _e239;
    if !(_e239) {
        let _e242 = local_4[1u];
        phi_776_ = (_e242 < 0f);
    }
    let _e245 = phi_776_;
    phi_783_ = _e245;
    if !(_e245) {
        let _e248 = local_4[1u];
        phi_783_ = (_e248 > 1f);
    }
    let _e251 = phi_783_;
    if _e251 {
        return 1f;
    }
    let _e252 = (*c_1);
    let _e255 = (*c_1);
    let _e261 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e252 & 1i)), f32((_e255 >> bitcast<u32>(1i)))) * _e261.xy);
    let _e265 = local_4[2u];
    let _e267 = (*c_1);
    let _e270 = frame.cascadeBiases[_e267];
    let _e272 = local_4;
    param_35 = _e272.xy;
    param_36 = (min(_e265, 1f) - _e270);
    let _e274 = origin_3;
    param_37 = _e274;
    let _e276 = frame.shadowTiles;
    param_38 = _e276.xy;
    let _e278 = (*radius_5);
    param_39 = _e278;
    let _e279 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_35), (&param_36), (&param_37), (&param_38), (&param_39));
    return _e279;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_2: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e216 = frame.shadowLocal[2u];
    if (_e216 <= 0f) {
        let _e220 = frame.shadowAtlas[2u];
        return _e220;
    }
    let _e223 = frame.cascadeMatrices[0i];
    m0_ = _e223;
    let _e224 = (*c_2);
    let _e227 = frame.cascadeMatrices[_e224];
    m_1 = _e227;
    let _e230 = m_1[0][0u];
    let _e233 = m_1[1][0u];
    let _e236 = m_1[2][0u];
    let _e241 = m0_[0][0u];
    let _e244 = m0_[1][0u];
    let _e247 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e230, _e233, _e236)) / length(vec3<f32>(_e241, _e244, _e247)));
    let _e253 = frame.shadowLocal[3u];
    let _e254 = ratio;
    let _e258 = frame.shadowLocal[3u];
    return max((_e253 * _e254), min(_e258, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_7: ptr<function, vec3<f32>>, ng_2: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count: i32;
    var depth_2: f32;
    var c_3: i32;
    var nl: f32;
    var grazing: f32;
    var r_2: f32;
    var param_40: i32;
    var s_1: f32;
    var param_41: i32;
    var param_42: vec3<f32>;
    var param_43: f32;
    var t_2: vec3<f32>;
    var indexable_4: array<vec3<f32>, 4>;
    var start: f32;
    var f_2: f32;
    var r1_: f32;
    var param_44: i32;
    var param_45: i32;
    var param_46: vec3<f32>;
    var param_47: f32;
    var indexable_5: array<vec3<f32>, 4>;
    var phi_857_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e236 = frame.shadowInfo[0u];
    count = i32(_e236);
    let _e239 = frame.shadowDepthRow;
    let _e241 = (*p_7);
    let _e245 = frame.shadowDepthRow[3u];
    depth_2 = (dot(_e239.xyz, _e241) + _e245);
    c_3 = 0i;
    loop {
        let _e247 = c_3;
        let _e248 = count;
        let _e250 = (_e247 < (_e248 - 1i));
        phi_857_ = _e250;
        if _e250 {
            let _e251 = depth_2;
            let _e252 = c_3;
            let _e255 = frame.cascadeSplits[_e252];
            phi_857_ = (_e251 > _e255);
        }
        let _e258 = phi_857_;
        if _e258 {
            let _e259 = c_3;
            c_3 = (_e259 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e261 = depth_2;
    let _e262 = c_3;
    let _e265 = frame.cascadeSplits[_e262];
    if (_e261 > _e265) {
        return 1f;
    }
    let _e267 = (*ng_2);
    let _e269 = frame.lightDir;
    nl = dot(_e267, normalize(_e269.xyz));
    let _e273 = nl;
    let _e274 = nl;
    grazing = sqrt(max((1f - (_e273 * _e274)), 0f));
    let _e279 = c_3;
    param_40 = _e279;
    let _e280 = cascadeFilterRadius_u0028_i1_u003b((&param_40));
    r_2 = _e280;
    let _e281 = (*p_7);
    let _e282 = (*ng_2);
    let _e283 = c_3;
    let _e286 = frame.cascadeNormalOffsets[_e283];
    let _e287 = r_2;
    let _e288 = grazing;
    let _e294 = c_3;
    param_41 = _e294;
    param_42 = (_e281 + (_e282 * (_e286 * (1f + (_e287 * _e288)))));
    let _e295 = r_2;
    param_43 = _e295;
    let _e296 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_41), (&param_42), (&param_43));
    s_1 = _e296;
    let _e297 = c_3;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e299 = indexable_4[_e297];
    t_2 = _e299;
    let _e300 = c_3;
    let _e303 = frame.cascadeBlendStarts[_e300];
    start = _e303;
    let _e304 = depth_2;
    let _e305 = start;
    if (_e304 > _e305) {
        let _e307 = depth_2;
        let _e308 = start;
        let _e310 = c_3;
        let _e313 = frame.cascadeSplits[_e310];
        let _e314 = start;
        f_2 = ((_e307 - _e308) / (_e313 - _e314));
        let _e317 = c_3;
        let _e319 = count;
        if ((_e317 + 1i) < _e319) {
            let _e321 = c_3;
            param_44 = (_e321 + 1i);
            let _e323 = cascadeFilterRadius_u0028_i1_u003b((&param_44));
            r1_ = _e323;
            let _e324 = s_1;
            let _e325 = c_3;
            let _e327 = (*p_7);
            let _e328 = (*ng_2);
            let _e329 = c_3;
            let _e333 = frame.cascadeNormalOffsets[(_e329 + 1i)];
            let _e334 = r1_;
            let _e335 = grazing;
            param_45 = (_e325 + 1i);
            param_46 = (_e327 + (_e328 * (_e333 * (1f + (_e334 * _e335)))));
            let _e341 = r1_;
            param_47 = _e341;
            let _e342 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_45), (&param_46), (&param_47));
            let _e343 = f_2;
            s_1 = mix(_e324, _e342, _e343);
            let _e345 = t_2;
            let _e346 = c_3;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e349 = indexable_5[(_e346 + 1i)];
            let _e350 = f_2;
            t_2 = mix(_e345, _e349, vec3(_e350));
        } else {
            let _e353 = s_1;
            let _e354 = f_2;
            s_1 = mix(_e353, 1f, _e354);
        }
    }
    let _e358 = frame.shadowAtlas[3u];
    if (_e358 > 0.5f) {
        let _e360 = t_2;
        (*tint) = _e360;
    }
    let _e361 = s_1;
    return _e361;
}

fn graphSurface_u0028_() {
    var a_6: vec4<f32>;
    var b_2: vec4<f32>;
    var c_4: vec4<f32>;
    var d_9: vec4<f32>;
    var e: vec4<f32>;
    var v: vec4<f32>;

    let _e216 = gUV;
    let _e217 = textureSample(baseColorMap, materialSampler, _e216);
    a_6 = _e217;
    let _e218 = gUV;
    let _e219 = textureSample(metallicRoughnessMap, materialSampler, _e218);
    b_2 = _e219;
    let _e220 = gUV;
    let _e221 = textureSample(normalMap, materialSampler, _e220);
    c_4 = _e221;
    let _e222 = gUV;
    let _e223 = textureSample(occlusionMap, materialSampler, _e222);
    d_9 = _e223;
    let _e224 = gUV;
    let _e225 = textureSample(emissiveMap, materialSampler, _e224);
    e = _e225;
    let _e228 = graphValues.values[0i];
    v = _e228;
    let _e229 = a_6;
    let _e231 = gVertexColor;
    let _e234 = v;
    let _e237 = gPosition;
    let _e238 = gNormal;
    let _e240 = gView;
    let _e242 = gTime;
    gBaseColor = (((_e229.xyz * _e231.xyz) * _e234.xyz) + (((_e237 + _e238) + _e240) * _e242));
    let _e246 = a_6[3u];
    let _e248 = v[3u];
    gOpacity = (_e246 * _e248);
    let _e250 = c_4;
    gNormalTS = ((_e250.xyz * 2f) - vec3(1f));
    let _e256 = b_2[2u];
    gMetallic = _e256;
    let _e258 = b_2[1u];
    gRoughness = _e258;
    let _e259 = e;
    gEmissive = _e259.xyz;
    let _e262 = d_9[0u];
    gOcclusion = _e262;
    return;
}

fn main_1() {
    var albedo: vec3<f32>;
    var opacity: f32;
    var n_4: vec3<f32>;
    var gt: vec3<f32>;
    var gb: vec3<f32>;
    var m_2: vec3<f32>;
    var pbr: bool;
    var translucency: f32;
    var local_5: f32;
    var l_3: vec3<f32>;
    var v_1: vec3<f32>;
    var h: vec3<f32>;
    var ng_3: vec3<f32>;
    var receivesShadows: bool;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_48: vec3<f32>;
    var param_49: vec3<f32>;
    var param_50: vec3<f32>;
    var param_51: vec3<f32>;
    var param_52: vec3<f32>;
    var param_53: vec3<f32>;
    var light: vec3<f32>;
    var ao: f32;
    var vertexAO: f32;
    var ndotl: f32;
    var diffuse: vec3<f32>;
    var specular: vec3<f32>;
    var ambient: vec3<f32>;
    var local_6: vec3<f32>;
    var param_54: vec3<f32>;
    var param_55: vec3<f32>;
    var color_1: vec3<f32>;
    var cell_1: vec2<u32>;
    var i_7: u32;
    var li: u32;
    var param_56: u32;
    var radiance: vec3<f32>;
    var pl: vec3<f32>;
    var param_57: u32;
    var param_58: vec3<f32>;
    var param_59: u32;
    var param_60: vec3<f32>;
    var param_61: vec3<f32>;
    var param_62: vec3<f32>;
    var pndotl: f32;
    var ph: vec3<f32>;
    var metallic: f32;
    var roughness_4: f32;
    var a_7: f32;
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
    var param_63: vec3<f32>;
    var param_64: f32;
    var specular_1: vec3<f32>;
    var param_65: f32;
    var param_66: f32;
    var param_67: f32;
    var param_68: f32;
    var param_69: f32;
    var direct: vec3<f32>;
    var through: f32;
    var toward: f32;
    var dfg: vec2<f32>;
    var param_70: f32;
    var param_71: f32;
    var irradiance: vec3<f32>;
    var param_72: vec3<f32>;
    var reflected: vec3<f32>;
    var param_73: vec3<f32>;
    var param_74: f32;
    var param_75: f32;
    var param_76: f32;
    var param_77: vec3<f32>;
    var param_78: vec3<f32>;
    var param_79: vec3<f32>;
    var param_80: vec3<f32>;
    var param_81: vec3<f32>;
    var param_82: f32;
    var specularAmbient: vec3<f32>;
    var ambient_1: vec3<f32>;
    var cell_2: vec2<u32>;
    var i_8: u32;
    var li_1: u32;
    var param_83: u32;
    var radiance_1: vec3<f32>;
    var pl_1: vec3<f32>;
    var param_84: u32;
    var param_85: vec3<f32>;
    var param_86: u32;
    var param_87: vec3<f32>;
    var param_88: vec3<f32>;
    var param_89: vec3<f32>;
    var ph_1: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_90: vec3<f32>;
    var param_91: f32;
    var pSpecular: vec3<f32>;
    var param_92: f32;
    var param_93: f32;
    var param_94: f32;
    var param_95: f32;
    var param_96: f32;
    var dist: f32;
    var fog: f32;
    var k: f32;
    var toEye: vec3<f32>;
    var x_2: f32;
    var span: f32;
    var local_7: f32;
    var atEye: f32;
    var rgb: vec3<f32>;
    var param_97: vec4<f32>;
    var param_98: vec4<f32>;
    var phi_2464_: bool;
    var phi_2521_: bool;
    var phi_2964_: bool;

    let _e334 = vUV_1;
    gUV = _e334;
    let _e335 = vWorldPos_1;
    gPosition = _e335;
    let _e336 = vNormal_1;
    gNormal = normalize(_e336);
    let _e339 = frame.cameraPos;
    let _e341 = vWorldPos_1;
    gView = normalize((_e339.xyz - _e341));
    let _e344 = vColor_1;
    gVertexColor = _e344;
    let _e347 = graphPush.params[0u];
    gTime = _e347;
    graphSurface_u0028_();
    let _e348 = vColor_1;
    let _e350 = gBaseColor;
    albedo = (_e348.xyz * max(_e350, vec3<f32>(0f, 0f, 0f)));
    let _e354 = vColor_1[3u];
    let _e355 = gOpacity;
    opacity = (_e354 * clamp(_e355, 0f, 1f));
    let _e360 = graphPush.params[1u];
    if (_e360 > 0.5f) {
        let _e362 = gOpacity;
        let _e365 = graphPush.params[2u];
        if (_e362 < _e365) {
            discard;
        }
        let _e368 = vColor_1[3u];
        opacity = _e368;
    }
    let _e369 = vNormal_1;
    n_4 = normalize(_e369);
    let _e371 = vTangent_1;
    let _e373 = n_4;
    let _e374 = n_4;
    let _e375 = vTangent_1;
    gt = (_e371.xyz - (_e373 * dot(_e374, _e375.xyz)));
    let _e380 = gt;
    let _e381 = gt;
    let _e383 = (dot(_e380, _e381) > 0.000000000001f);
    phi_2464_ = _e383;
    if _e383 {
        let _e384 = gNormalTS;
        let _e385 = gNormalTS;
        phi_2464_ = (dot(_e384, _e385) > 0.000000000001f);
    }
    let _e389 = phi_2464_;
    if _e389 {
        let _e390 = gt;
        gt = normalize(_e390);
        let _e392 = n_4;
        let _e393 = gt;
        let _e396 = vTangent_1[3u];
        gb = (cross(_e392, _e393) * select(1f, -1f, (_e396 < 0f)));
        let _e400 = gNormalTS;
        m_2 = normalize(_e400);
        let _e402 = gt;
        let _e404 = m_2[0u];
        let _e406 = gb;
        let _e408 = m_2[1u];
        let _e411 = n_4;
        let _e413 = m_2[2u];
        n_4 = normalize((((_e402 * _e404) + (_e406 * _e408)) + (_e411 * _e413)));
    }
    let _e419 = material.emissive[3u];
    pbr = (_e419 > 0.5f);
    let _e421 = pbr;
    if _e421 {
        let _e424 = material.params[2u];
        local_5 = clamp(_e424, 0f, 1f);
    } else {
        local_5 = 0f;
    }
    let _e426 = local_5;
    translucency = _e426;
    let _e427 = pbr;
    phi_2521_ = _e427;
    if _e427 {
        let _e428 = gl_FrontFacing_1;
        phi_2521_ = !(_e428);
    }
    let _e431 = phi_2521_;
    let _e432 = translucency;
    if (_e431 && (_e432 <= 0f)) {
        let _e435 = n_4;
        n_4 = -(_e435);
    }
    let _e438 = frame.lightDir;
    l_3 = normalize(_e438.xyz);
    let _e442 = frame.cameraPos;
    let _e444 = vWorldPos_1;
    v_1 = normalize((_e442.xyz - _e444));
    let _e447 = l_3;
    let _e448 = v_1;
    h = normalize((_e447 + _e448));
    let _e451 = vNormal_1;
    let _e453 = gl_FrontFacing_1;
    ng_3 = (normalize(_e451) * select(-1f, 1f, _e453));
    let _e457 = vParams_1[0u];
    receivesShadows = (_e457 > 0.5f);
    shadow = 1f;
    let _e461 = frame.lightColor[3u];
    let _e463 = receivesShadows;
    if ((_e461 > 0.5f) && _e463) {
        let _e465 = vWorldPos_1;
        param_48 = _e465;
        let _e466 = ng_3;
        param_49 = _e466;
        let _e467 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_48), (&param_49), (&param_50));
        let _e468 = param_50;
        cascadeTint = _e468;
        shadow = _e467;
        let _e469 = shadow;
        if (_e469 > 0f) {
            let _e471 = vWorldPos_1;
            param_51 = _e471;
            let _e472 = n_4;
            param_52 = _e472;
            let _e473 = l_3;
            param_53 = _e473;
            let _e474 = contactShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_51), (&param_52), (&param_53));
            let _e475 = shadow;
            shadow = (_e475 * _e474);
        }
        let _e477 = cascadeTint;
        let _e478 = albedo;
        albedo = (_e478 * _e477);
    }
    let _e481 = frame.lightColor;
    let _e485 = frame.lightDir[3u];
    light = (_e481.xyz * _e485);
    let _e487 = gOcclusion;
    ao = clamp(_e487, 0f, 1f);
    let _e490 = vTangent_1[3u];
    vertexAO = abs(_e490);
    let _e492 = vertexAO;
    if (_e492 > 0f) {
        let _e494 = vertexAO;
        let _e496 = ao;
        ao = (_e496 * min(_e494, 1f));
    }
    let _e498 = pbr;
    if !(_e498) {
        let _e500 = n_4;
        let _e501 = l_3;
        ndotl = dot(_e500, _e501);
        let _e503 = ndotl;
        let _e505 = light;
        diffuse = (_e505 * max(_e503, 0f));
        let _e507 = n_4;
        let _e508 = h;
        let _e513 = material.params[3u];
        let _e517 = material.params[2u];
        let _e519 = ndotl;
        let _e522 = light;
        specular = (_e522 * ((pow(max(dot(_e507, _e508), 0f), _e513) * _e517) * step(0f, _e519)));
        let _e526 = frame.environment[0u];
        if (_e526 > 0.5f) {
            let _e528 = n_4;
            param_54 = _e528;
            let _e529 = environmentIrradiance_u0028_vf3_u003b((&param_54));
            local_6 = _e529;
        } else {
            let _e530 = n_4;
            param_55 = _e530;
            let _e531 = hemisphere_u0028_vf3_u003b((&param_55));
            local_6 = _e531;
        }
        let _e532 = local_6;
        let _e533 = ao;
        ambient = (_e532 * _e533);
        let _e535 = albedo;
        let _e536 = ambient;
        let _e537 = diffuse;
        let _e538 = shadow;
        let _e542 = specular;
        let _e543 = shadow;
        color_1 = ((_e535 * (_e536 + (_e537 * _e538))) + (_e542 * _e543));
        let _e548 = frame.clusterGrid[3u];
        if (_e548 > 0.5f) {
            let _e550 = clusterLights_u0028_();
            cell_1 = _e550;
            let _e552 = cell_1[0u];
            i_7 = _e552;
            loop {
                let _e553 = i_7;
                let _e555 = cell_1[0u];
                let _e557 = cell_1[1u];
                if (_e553 < (_e555 + _e557)) {
                    let _e560 = i_7;
                    param_56 = _e560;
                    let _e561 = lightIndex_u0028_u1_u003b((&param_56));
                    li = _e561;
                    let _e562 = li;
                    param_57 = _e562;
                    let _e563 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_57), (&param_58));
                    let _e564 = param_58;
                    pl = _e564;
                    radiance = _e563;
                    let _e565 = receivesShadows;
                    if _e565 {
                        let _e566 = li;
                        param_59 = _e566;
                        let _e567 = vWorldPos_1;
                        param_60 = _e567;
                        let _e568 = ng_3;
                        param_61 = _e568;
                        let _e569 = pl;
                        param_62 = _e569;
                        let _e570 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_59), (&param_60), (&param_61), (&param_62));
                        let _e571 = radiance;
                        radiance = (_e571 * _e570);
                    }
                    let _e573 = n_4;
                    let _e574 = pl;
                    pndotl = dot(_e573, _e574);
                    let _e576 = pl;
                    let _e577 = v_1;
                    ph = normalize((_e576 + _e577));
                    let _e580 = albedo;
                    let _e581 = pndotl;
                    let _e584 = radiance;
                    let _e586 = n_4;
                    let _e587 = ph;
                    let _e592 = material.params[3u];
                    let _e596 = material.params[2u];
                    let _e598 = pndotl;
                    let _e601 = radiance;
                    let _e604 = color_1;
                    color_1 = (_e604 + (((_e580 * max(_e581, 0f)) * _e584) + (_e601 * ((pow(max(dot(_e586, _e587), 0f), _e592) * _e596) * step(0f, _e598)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e606 = i_7;
                    i_7 = (_e606 + bitcast<u32>(1i));
                }
            }
        }
    } else {
        let _e609 = gMetallic;
        metallic = clamp(_e609, 0f, 1f);
        let _e611 = gRoughness;
        roughness_4 = clamp(_e611, 0.045f, 1f);
        let _e613 = roughness_4;
        let _e614 = roughness_4;
        a_7 = (_e613 * _e614);
        let _e616 = albedo;
        let _e617 = metallic;
        diffuseColor = (_e616 * (1f - _e617));
        let _e620 = albedo;
        let _e621 = metallic;
        f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e620, vec3(_e621));
        let _e624 = n_4;
        sn = _e624;
        let _e625 = translucency;
        if (_e625 > 0f) {
            let _e627 = vWorldPos_1;
            let _e628 = dpdx(_e627);
            let _e629 = vWorldPos_1;
            let _e630 = dpdy(_e629);
            face_1 = cross(_e628, _e630);
            let _e632 = face_1;
            let _e633 = face_1;
            if (dot(_e632, _e633) > 0.00000000000000000001f) {
                let _e636 = face_1;
                let _e638 = face_1;
                let _e639 = v_1;
                let _e644 = n_4;
                let _e645 = vNormal_1;
                sn = normalize(((normalize(_e636) * select(1f, -1f, (dot(_e638, _e639) < 0f))) + (_e644 - normalize(_e645))));
            }
        }
        let _e650 = sn;
        let _e651 = v_1;
        NoV_3 = max(dot(_e650, _e651), 0.0001f);
        let _e654 = n_4;
        let _e655 = l_3;
        NoL_1 = clamp(dot(_e654, _e655), 0f, 1f);
        let _e658 = sn;
        let _e659 = l_3;
        sNoL = clamp(dot(_e658, _e659), 0f, 1f);
        let _e662 = sn;
        let _e663 = h;
        NoH_1 = clamp(dot(_e662, _e663), 0f, 1f);
        let _e666 = v_1;
        let _e667 = h;
        VoH_1 = clamp(dot(_e666, _e667), 0f, 1f);
        let _e670 = translucency;
        if (_e670 > 0f) {
            let _e672 = NoV_3;
            NoV_3 = max(_e672, 0.5f);
            let _e674 = VoH_1;
            VoH_1 = max(_e674, 0.5f);
        }
        let _e676 = f0_1;
        param_63 = _e676;
        let _e677 = VoH_1;
        param_64 = _e677;
        let _e678 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_63), (&param_64));
        F = _e678;
        let _e679 = NoH_1;
        param_65 = _e679;
        let _e680 = a_7;
        param_66 = _e680;
        let _e681 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_65), (&param_66));
        let _e682 = NoV_3;
        param_67 = _e682;
        let _e683 = sNoL;
        param_68 = _e683;
        let _e684 = a_7;
        param_69 = _e684;
        let _e685 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_67), (&param_68), (&param_69));
        let _e687 = F;
        specular_1 = ((_e687 * (_e681 * _e685)) * 3.1415927f);
        let _e690 = F;
        let _e692 = diffuseColor;
        let _e694 = NoL_1;
        let _e696 = specular_1;
        let _e697 = sNoL;
        let _e700 = light;
        let _e702 = shadow;
        direct = ((((((vec3<f32>(1f, 1f, 1f) - _e690) * _e692) * _e694) + (_e696 * _e697)) * _e700) * _e702);
        let _e704 = translucency;
        if (_e704 > 0f) {
            let _e706 = sn;
            let _e707 = l_3;
            through = clamp(-(dot(_e706, _e707)), 0f, 1f);
            let _e711 = v_1;
            let _e713 = l_3;
            toward = pow(clamp(dot(-(_e711), _e713), 0f, 1f), 3f);
            let _e717 = diffuseColor;
            let _e718 = light;
            let _e720 = shadow;
            let _e722 = translucency;
            let _e724 = through;
            let _e726 = toward;
            let _e730 = direct;
            direct = (_e730 + (((((_e717 * _e718) * _e720) * _e722) * _e724) * (0.35f + (0.65f * _e726))));
        }
        let _e734 = frame.environment[0u];
        if (_e734 > 0.5f) {
            let _e736 = NoV_3;
            param_70 = _e736;
            let _e737 = roughness_4;
            param_71 = _e737;
            let _e738 = environmentBRDFTable_u0028_f1_u003b_f1_u003b((&param_70), (&param_71));
            dfg = _e738;
            let _e739 = n_4;
            param_72 = _e739;
            let _e740 = environmentIrradiance_u0028_vf3_u003b((&param_72));
            irradiance = _e740;
            let _e741 = v_1;
            let _e743 = sn;
            param_73 = reflect(-(_e741), _e743);
            let _e745 = roughness_4;
            param_74 = _e745;
            let _e746 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_73), (&param_74));
            reflected = _e746;
        } else {
            let _e747 = NoV_3;
            param_75 = _e747;
            let _e748 = roughness_4;
            param_76 = _e748;
            let _e749 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_75), (&param_76));
            dfg = _e749;
            let _e750 = n_4;
            param_77 = _e750;
            let _e751 = hemisphere_u0028_vf3_u003b((&param_77));
            irradiance = _e751;
            let _e752 = v_1;
            let _e754 = sn;
            param_78 = reflect(-(_e752), _e754);
            let _e756 = hemisphere_u0028_vf3_u003b((&param_78));
            let _e757 = irradiance;
            let _e758 = roughness_4;
            reflected = mix(_e756, _e757, vec3(_e758));
        }
        let _e763 = material.flags[3u];
        let _e764 = (_e763 > 0.5f);
        phi_2964_ = _e764;
        if _e764 {
            let _e767 = frame.reflectionExtra[2u];
            phi_2964_ = (_e767 > 0.5f);
        }
        let _e770 = phi_2964_;
        if _e770 {
            let _e771 = reflected;
            param_79 = _e771;
            let _e772 = n_4;
            param_80 = _e772;
            let _e773 = ng_3;
            param_81 = _e773;
            let _e774 = roughness_4;
            param_82 = _e774;
            let _e775 = planarReflected_u0028_vf3_u003b_vf3_u003b_vf3_u003b_f1_u003b((&param_79), (&param_80), (&param_81), (&param_82));
            reflected = _e775;
        }
        let _e776 = f0_1;
        let _e778 = dfg[0u];
        let _e781 = dfg[1u];
        specularAmbient = ((_e776 * _e778) + vec3(_e781));
        let _e784 = specularAmbient;
        let _e786 = diffuseColor;
        let _e788 = irradiance;
        let _e790 = specularAmbient;
        let _e791 = reflected;
        let _e794 = ao;
        ambient_1 = (((((vec3<f32>(1f, 1f, 1f) - _e784) * _e786) * _e788) + (_e790 * _e791)) * _e794);
        let _e796 = direct;
        let _e797 = ambient_1;
        color_1 = (_e796 + _e797);
        let _e801 = frame.clusterGrid[3u];
        if (_e801 > 0.5f) {
            let _e803 = clusterLights_u0028_();
            cell_2 = _e803;
            let _e805 = cell_2[0u];
            i_8 = _e805;
            loop {
                let _e806 = i_8;
                let _e808 = cell_2[0u];
                let _e810 = cell_2[1u];
                if (_e806 < (_e808 + _e810)) {
                    let _e813 = i_8;
                    param_83 = _e813;
                    let _e814 = lightIndex_u0028_u1_u003b((&param_83));
                    li_1 = _e814;
                    let _e815 = li_1;
                    param_84 = _e815;
                    let _e816 = punctualRadiance_u0028_u1_u003b_vf3_u003b((&param_84), (&param_85));
                    let _e817 = param_85;
                    pl_1 = _e817;
                    radiance_1 = _e816;
                    let _e818 = receivesShadows;
                    if _e818 {
                        let _e819 = li_1;
                        param_86 = _e819;
                        let _e820 = vWorldPos_1;
                        param_87 = _e820;
                        let _e821 = ng_3;
                        param_88 = _e821;
                        let _e822 = pl_1;
                        param_89 = _e822;
                        let _e823 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_86), (&param_87), (&param_88), (&param_89));
                        let _e824 = radiance_1;
                        radiance_1 = (_e824 * _e823);
                    }
                    let _e826 = pl_1;
                    let _e827 = v_1;
                    ph_1 = normalize((_e826 + _e827));
                    let _e830 = n_4;
                    let _e831 = pl_1;
                    pNoL = clamp(dot(_e830, _e831), 0f, 1f);
                    let _e834 = n_4;
                    let _e835 = ph_1;
                    pNoH = clamp(dot(_e834, _e835), 0f, 1f);
                    let _e838 = v_1;
                    let _e839 = ph_1;
                    let _e842 = f0_1;
                    param_90 = _e842;
                    param_91 = clamp(dot(_e838, _e839), 0f, 1f);
                    let _e843 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_90), (&param_91));
                    pF = _e843;
                    let _e844 = pNoH;
                    param_92 = _e844;
                    let _e845 = a_7;
                    param_93 = _e845;
                    let _e846 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_92), (&param_93));
                    let _e847 = NoV_3;
                    param_94 = _e847;
                    let _e848 = pNoL;
                    param_95 = _e848;
                    let _e849 = a_7;
                    param_96 = _e849;
                    let _e850 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_94), (&param_95), (&param_96));
                    let _e852 = pF;
                    pSpecular = ((_e852 * (_e846 * _e850)) * 3.1415927f);
                    let _e855 = pF;
                    let _e857 = diffuseColor;
                    let _e859 = pSpecular;
                    let _e861 = pNoL;
                    let _e863 = radiance_1;
                    let _e865 = color_1;
                    color_1 = (_e865 + (((((vec3<f32>(1f, 1f, 1f) - _e855) * _e857) + _e859) * _e861) * _e863));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e867 = i_8;
                    i_8 = (_e867 + bitcast<u32>(1i));
                }
            }
        }
    }
    let _e870 = color_1;
    let _e871 = albedo;
    let _e874 = material.params[1u];
    color_1 = mix(_e870, _e871, vec3(_e874));
    let _e877 = gEmissive;
    let _e879 = vParams_1;
    let _e883 = color_1;
    color_1 = (_e883 + (max(_e877, vec3<f32>(0f, 0f, 0f)) * (vec3<f32>(1f, 1f, 1f) + _e879.yzw)));
    let _e886 = frame.cameraPos;
    let _e888 = vWorldPos_1;
    dist = length((_e886.xyz - _e888));
    let _e891 = dist;
    let _e895 = frame.fogColor[3u];
    fog = (1f - exp((-(_e891) * _e895)));
    let _e901 = frame.groundColor[3u];
    if (_e901 != 0f) {
        let _e905 = frame.groundColor[3u];
        k = _e905;
        let _e906 = vWorldPos_1;
        let _e908 = frame.cameraPos;
        toEye = (_e906 - _e908.xyz);
        let _e911 = k;
        let _e913 = toEye[1u];
        x_2 = (_e911 * _e913);
        let _e915 = x_2;
        if (abs(_e915) < 0.0001f) {
            let _e918 = x_2;
            local_7 = (1f - (0.5f * _e918));
        } else {
            let _e921 = x_2;
            let _e926 = x_2;
            local_7 = ((1f - exp(min(-(_e921), 60f))) / _e926);
        }
        let _e928 = local_7;
        span = _e928;
        let _e931 = frame.fogColor[3u];
        let _e932 = k;
        let _e936 = frame.cameraPos[1u];
        let _e939 = frame.cameraPos[3u];
        atEye = (_e931 * exp(min((-(_e932) * (_e936 - _e939)), 30f)));
        let _e945 = dist;
        let _e947 = atEye;
        let _e949 = span;
        fog = (1f - exp(((-(_e945) * _e947) * _e949)));
    }
    let _e953 = color_1;
    let _e955 = frame.fogColor;
    let _e957 = fog;
    rgb = mix(_e953, _e955.xyz, vec3(_e957));
    let _e962 = frame.reflectionExtra[3u];
    if (_e962 > 0.5f) {
        let _e964 = rgb;
        let _e967 = rgb;
        rgb = (_e967 / (vec3(1f) + _e964));
    }
    let _e969 = rgb;
    let _e970 = opacity;
    outColor = vec4<f32>(_e969.x, _e969.y, _e969.z, _e970);
    let _e975 = vCurrentClip_1;
    param_97 = _e975;
    let _e976 = vPreviousClip_1;
    param_98 = _e976;
    let _e977 = motionVector_u0028_vf4_u003b_vf4_u003b((&param_97), (&param_98));
    outMotion = _e977;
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
