// Generated from decal_graph.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c792f51772eebc3e
// glsl-fnv1a64: 8aa7d4326f83b219

diagnostic(off, derivative_uniformity);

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
}

struct MaterialGraphValues {
    values: array<vec4<f32>>,
}

struct DecalData {
    model: mat4x4<f32>,
    inverseModel: mat4x4<f32>,
    inverseViewProj: mat4x4<f32>,
    color: vec4<f32>,
    params: vec4<f32>,
    axis: vec4<f32>,
}

struct MaterialGraphPush {
    params: vec4<f32>,
    eye: vec4<f32>,
}

struct LightCells {
    data: array<vec4<u32>, 1024>,
}

struct LightIndices {
    data: array<vec4<u32>, 1024>,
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

@group(0) @binding(0) 
var<uniform> frame: Frame;
@group(1) @binding(1) 
var shadowMap_sampler: sampler_comparison;
@group(1) @binding(0) 
var shadowMap_image: texture_depth_2d;
var<private> gl_FragCoord_1: vec4<f32>;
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
@group(2) @binding(14) 
var environmentAtlas: texture_2d<f32>;
@group(2) @binding(15) 
var sceneDepth: texture_2d<f32>;
@group(2) @binding(2) 
var<uniform> decal: DecalData;
@group(3) @binding(0) 
var<uniform> graphPush: MaterialGraphPush;
@group(2) @binding(6) 
var<uniform> lightCells: LightCells;
@group(2) @binding(7) 
var<uniform> lightIndices: LightIndices;
@group(2) @binding(3) 
var<uniform> lightPositions: LightPositions;
@group(2) @binding(4) 
var<uniform> lightColors: LightColors;
@group(2) @binding(5) 
var<uniform> lightDirections: LightDirections;
var<private> outColor: vec4<f32>;

fn shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b(uv: ptr<function, vec2<f32>>, ref_: ptr<function, f32>, bounds: ptr<function, vec4<f32>>) -> f32 {
    var texel: vec2<f32>;
    var radius: i32;
    var p: vec2<f32>;
    var base: vec2<f32>;
    var st: vec2<f32>;
    var w: array<vec2<f32>, 3>;
    var o: array<vec2<f32>, 3>;
    var n: i32;
    var norm: f32;
    var sum: f32;
    var j: i32;
    var i: i32;
    var tap: vec2<f32>;

    let _e183 = frame.shadowAtlas;
    texel = _e183.xy;
    let _e187 = frame.shadowAtlas[2u];
    radius = i32(_e187);
    let _e189 = radius;
    if (_e189 <= 0i) {
        let _e191 = (*uv);
        let _e192 = (*bounds);
        let _e194 = (*bounds);
        let _e196 = clamp(_e191, _e192.xy, _e194.zw);
        let _e197 = (*ref_);
        let _e200 = vec3<f32>(_e196.x, _e196.y, _e197);
        let _e203 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e200.xy, _e200.z);
        return _e203;
    }
    let _e204 = (*uv);
    let _e205 = texel;
    p = (_e204 / _e205);
    let _e207 = p;
    base = floor((_e207 + vec2(0.5f)));
    let _e211 = p;
    let _e214 = base;
    st = ((_e211 + vec2(0.5f)) - _e214);
    let _e216 = base;
    let _e219 = texel;
    base = ((_e216 - vec2(0.5f)) * _e219);
    let _e221 = radius;
    if (_e221 == 1i) {
        let _e223 = st;
        w[0i] = (vec2(3f) - (_e223 * 2f));
        let _e228 = st;
        w[1i] = (vec2(1f) + (_e228 * 2f));
        let _e233 = st;
        let _e237 = w[0i];
        o[0i] = (((vec2(2f) - _e233) / _e237) - vec2(1f));
        let _e242 = st;
        let _e244 = w[1i];
        o[1i] = ((_e242 / _e244) + vec2(1f));
        n = 2i;
        norm = 0.0625f;
    } else {
        let _e249 = st;
        w[0i] = (vec2(4f) - (_e249 * 3f));
        w[1i] = vec2<f32>(7f, 7f);
        let _e255 = st;
        w[2i] = (vec2(1f) + (_e255 * 3f));
        let _e260 = st;
        let _e265 = w[0i];
        o[0i] = (((vec2(3f) - (_e260 * 2f)) / _e265) - vec2(2f));
        let _e270 = st;
        let _e274 = w[1i];
        o[1i] = ((vec2(3f) + _e270) / _e274);
        let _e277 = st;
        let _e279 = w[2i];
        o[2i] = ((_e277 / _e279) + vec2(2f));
        n = 3i;
        norm = 0.0069444445f;
    }
    sum = 0f;
    j = 0i;
    loop {
        let _e284 = j;
        let _e285 = n;
        if (_e284 < _e285) {
            i = 0i;
            loop {
                let _e287 = i;
                let _e288 = n;
                if (_e287 < _e288) {
                    let _e290 = base;
                    let _e291 = i;
                    let _e294 = o[_e291][0u];
                    let _e295 = j;
                    let _e298 = o[_e295][1u];
                    let _e300 = texel;
                    let _e303 = (*bounds);
                    let _e305 = (*bounds);
                    tap = clamp((_e290 + (vec2<f32>(_e294, _e298) * _e300)), _e303.xy, _e305.zw);
                    let _e308 = i;
                    let _e311 = w[_e308][0u];
                    let _e312 = j;
                    let _e315 = w[_e312][1u];
                    let _e317 = tap;
                    let _e318 = (*ref_);
                    let _e321 = vec3<f32>(_e317.x, _e317.y, _e318);
                    let _e324 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e321.xy, _e321.z);
                    let _e326 = sum;
                    sum = (_e326 + ((_e311 * _e315) * _e324));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e328 = i;
                    i = (_e328 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e330 = j;
            j = (_e330 + 1i);
        }
    }
    let _e332 = sum;
    let _e333 = norm;
    return (_e332 * _e333);
}

fn shadowNoise_u0028_() -> f32 {
    var p_1: vec2<f32>;

    let _e167 = gl_FragCoord_1;
    let _e171 = frame.shadowParams[3u];
    p_1 = (_e167.xy + vec2((5.588238f * _e171)));
    let _e175 = p_1;
    return fract((52.982918f * fract(dot(_e175, vec2<f32>(0.06711056f, 0.00583715f)))));
}

fn shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b(uv_1: ptr<function, vec2<f32>>, ref_1: ptr<function, f32>, bounds_1: ptr<function, vec4<f32>>, radius_1: ptr<function, f32>, taps: ptr<function, i32>) -> f32 {
    var scale: vec2<f32>;
    var angle: f32;
    var rot: vec2<f32>;
    var inv: f32;
    var sum_1: f32;
    var total: f32;
    var i_1: i32;
    var r2_: f32;
    var o_1: vec2<f32>;
    var w_1: f32;
    var tap_1: vec2<f32>;

    let _e183 = frame.shadowAtlas;
    let _e185 = (*radius_1);
    scale = (_e183.xy * _e185);
    let _e187 = shadowNoise_u0028_();
    angle = (_e187 * 6.2831855f);
    let _e189 = angle;
    let _e191 = angle;
    rot = vec2<f32>(cos(_e189), sin(_e191));
    let _e194 = (*taps);
    inv = (1f / f32(_e194));
    sum_1 = 0f;
    total = 0f;
    i_1 = 0i;
    loop {
        let _e197 = i_1;
        let _e198 = (*taps);
        if (_e197 < _e198) {
            let _e200 = i_1;
            let _e203 = inv;
            r2_ = ((f32(_e200) + 0.5f) * _e203);
            let _e205 = rot;
            let _e206 = r2_;
            o_1 = (_e205 * sqrt(_e206));
            let _e209 = r2_;
            w_1 = (1f - (0.5f * _e209));
            let _e212 = (*uv_1);
            let _e213 = o_1;
            let _e214 = scale;
            let _e217 = (*bounds_1);
            let _e219 = (*bounds_1);
            tap_1 = clamp((_e212 + (_e213 * _e214)), _e217.xy, _e219.zw);
            let _e222 = w_1;
            let _e223 = tap_1;
            let _e224 = (*ref_1);
            let _e227 = vec3<f32>(_e223.x, _e223.y, _e224);
            let _e230 = textureSampleCompare(shadowMap_image, shadowMap_sampler, _e227.xy, _e227.z);
            let _e232 = sum_1;
            sum_1 = (_e232 + (_e222 * _e230));
            let _e234 = w_1;
            let _e235 = total;
            total = (_e235 + _e234);
            let _e238 = rot[0u];
            let _e241 = rot[1u];
            let _e245 = rot[0u];
            let _e248 = rot[1u];
            rot = vec2<f32>(((_e238 * -0.7373688f) - (_e241 * 0.6754903f)), ((_e245 * 0.6754903f) + (_e248 * -0.7373688f)));
            continue;
        } else {
            break;
        }
        continuing {
            let _e252 = i_1;
            i_1 = (_e252 + 1i);
        }
    }
    let _e254 = sum_1;
    let _e255 = total;
    return (_e254 / _e255);
}

fn shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b(uv_2: ptr<function, vec2<f32>>, ref_2: ptr<function, f32>, bounds_2: ptr<function, vec4<f32>>, radius_2: ptr<function, f32>) -> f32 {
    var taps_1: i32;
    var param: vec2<f32>;
    var param_1: f32;
    var param_2: vec4<f32>;
    var param_3: f32;
    var param_4: i32;
    var param_5: vec2<f32>;
    var param_6: f32;
    var param_7: vec4<f32>;

    let _e181 = frame.shadowLocal[2u];
    taps_1 = i32(_e181);
    let _e183 = taps_1;
    if (_e183 > 0i) {
        let _e185 = (*uv_2);
        param = _e185;
        let _e186 = (*ref_2);
        param_1 = _e186;
        let _e187 = (*bounds_2);
        param_2 = _e187;
        let _e188 = (*radius_2);
        param_3 = _e188;
        let _e189 = taps_1;
        param_4 = _e189;
        let _e190 = shadowDisk_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b_i1_u003b((&param), (&param_1), (&param_2), (&param_3), (&param_4));
        return _e190;
    }
    let _e191 = (*uv_2);
    param_5 = _e191;
    let _e192 = (*ref_2);
    param_6 = _e192;
    let _e193 = (*bounds_2);
    param_7 = _e193;
    let _e194 = shadowPCF_u0028_vf2_u003b_f1_u003b_vf4_u003b((&param_5), (&param_6), (&param_7));
    return _e194;
}

fn tileBounds_u0028_vf2_u003b_vf2_u003b(origin: ptr<function, vec2<f32>>, size: ptr<function, vec2<f32>>) -> vec4<f32> {
    var halfTexel: vec2<f32>;

    let _e170 = frame.shadowAtlas;
    halfTexel = (_e170.xy * 0.5f);
    let _e173 = (*origin);
    let _e174 = halfTexel;
    let _e175 = (_e173 + _e174);
    let _e176 = (*origin);
    let _e177 = (*size);
    let _e179 = halfTexel;
    let _e180 = ((_e176 + _e177) - _e179);
    return vec4<f32>(_e175.x, _e175.y, _e180.x, _e180.y);
}

fn tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b(local: ptr<function, vec2<f32>>, ref_3: ptr<function, f32>, origin_1: ptr<function, vec2<f32>>, size_1: ptr<function, vec2<f32>>, radius_3: ptr<function, f32>) -> f32 {
    var param_8: vec2<f32>;
    var param_9: vec2<f32>;
    var param_10: vec2<f32>;
    var param_11: f32;
    var param_12: vec4<f32>;
    var param_13: f32;

    let _e177 = (*origin_1);
    let _e178 = (*local);
    let _e179 = (*size_1);
    let _e182 = (*origin_1);
    param_8 = _e182;
    let _e183 = (*size_1);
    param_9 = _e183;
    let _e184 = tileBounds_u0028_vf2_u003b_vf2_u003b((&param_8), (&param_9));
    param_10 = (_e177 + (_e178 * _e179));
    let _e185 = (*ref_3);
    param_11 = _e185;
    param_12 = _e184;
    let _e186 = (*radius_3);
    param_13 = _e186;
    let _e187 = shadowFilter_u0028_vf2_u003b_f1_u003b_vf4_u003b_f1_u003b((&param_10), (&param_11), (&param_12), (&param_13));
    return _e187;
}

fn localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b(index: ptr<function, u32>, p_2: ptr<function, vec3<f32>>, ng: ptr<function, vec3<f32>>, l: ptr<function, vec3<f32>>) -> f32 {
    var spots: u32;
    var params: vec4<f32>;
    var clip0_: vec4<f32>;
    var texel_1: f32;
    var q: vec3<f32>;
    var clip: vec4<f32>;
    var local_1: vec3<f32>;
    var param_14: vec2<f32>;
    var param_15: f32;
    var param_16: vec2<f32>;
    var param_17: vec2<f32>;
    var param_18: f32;
    var point: u32;
    var position: vec4<f32>;
    var params_1: vec4<f32>;
    var texel_2: f32;
    var d: vec3<f32>;
    var a: vec3<f32>;
    var face: i32;
    var m: f32;
    var st_1: vec2<f32>;
    var indexable: array<vec3<f32>, 6>;
    var indexable_1: array<vec3<f32>, 6>;
    var ref_4: f32;
    var origin_2: vec2<f32>;
    var param_19: vec2<f32>;
    var param_20: f32;
    var param_21: vec2<f32>;
    var param_22: vec2<f32>;
    var param_23: f32;
    var phi_933_: bool;
    var phi_940_: bool;
    var phi_947_: bool;
    var phi_954_: bool;
    var phi_1041_: bool;

    let _e202 = frame.shadowInfo[2u];
    spots = u32(_e202);
    let _e204 = (*index);
    let _e205 = spots;
    if (_e204 < _e205) {
        let _e207 = (*index);
        let _e210 = frame.spotShadowParams[_e207];
        params = _e210;
        let _e211 = (*index);
        let _e214 = frame.spotShadowMatrices[_e211];
        let _e215 = (*p_2);
        clip0_ = (_e214 * vec4<f32>(_e215.x, _e215.y, _e215.z, 1f));
        let _e222 = params[2u];
        let _e224 = clip0_[3u];
        texel_1 = (_e222 * max(_e224, 0f));
        let _e227 = (*p_2);
        let _e228 = (*ng);
        let _e229 = texel_1;
        let _e232 = frame.shadowLocal[0u];
        let _e236 = (*l);
        let _e237 = texel_1;
        let _e240 = frame.shadowLocal[1u];
        q = ((_e227 + (_e228 * (_e229 * _e232))) + (_e236 * (_e237 * _e240)));
        let _e244 = (*index);
        let _e247 = frame.spotShadowMatrices[_e244];
        let _e248 = q;
        clip = (_e247 * vec4<f32>(_e248.x, _e248.y, _e248.z, 1f));
        let _e255 = clip[3u];
        if (_e255 <= 0f) {
            return 1f;
        }
        let _e257 = clip;
        let _e260 = clip[3u];
        local_1 = (_e257.xyz / vec3(_e260));
        let _e264 = local_1[0u];
        let _e265 = (_e264 < 0f);
        phi_933_ = _e265;
        if !(_e265) {
            let _e268 = local_1[0u];
            phi_933_ = (_e268 > 1f);
        }
        let _e271 = phi_933_;
        phi_940_ = _e271;
        if !(_e271) {
            let _e274 = local_1[1u];
            phi_940_ = (_e274 < 0f);
        }
        let _e277 = phi_940_;
        phi_947_ = _e277;
        if !(_e277) {
            let _e280 = local_1[1u];
            phi_947_ = (_e280 > 1f);
        }
        let _e283 = phi_947_;
        phi_954_ = _e283;
        if !(_e283) {
            let _e286 = local_1[2u];
            phi_954_ = (_e286 > 1f);
        }
        let _e289 = phi_954_;
        if _e289 {
            return 1f;
        }
        let _e290 = local_1;
        param_14 = _e290.xy;
        let _e293 = local_1[2u];
        param_15 = _e293;
        let _e294 = params;
        param_16 = _e294.xy;
        let _e297 = frame.shadowTiles;
        param_17 = _e297.zw;
        let _e301 = frame.shadowLocal[3u];
        param_18 = _e301;
        let _e302 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_14), (&param_15), (&param_16), (&param_17), (&param_18));
        return _e302;
    }
    let _e303 = (*index);
    let _e304 = spots;
    point = (_e303 - _e304);
    let _e306 = point;
    let _e309 = frame.shadowInfo[3u];
    if (_e306 >= u32(_e309)) {
        return 1f;
    }
    let _e312 = point;
    let _e315 = frame.pointShadowPositions[_e312];
    position = _e315;
    let _e316 = point;
    let _e319 = frame.pointShadowParams[_e316];
    params_1 = _e319;
    let _e321 = position[3u];
    let _e322 = (*p_2);
    let _e323 = position;
    texel_2 = (_e321 * length((_e322 - _e323.xyz)));
    let _e328 = (*p_2);
    let _e329 = (*ng);
    let _e330 = texel_2;
    let _e333 = frame.shadowLocal[0u];
    let _e337 = (*l);
    let _e338 = texel_2;
    let _e341 = frame.shadowLocal[1u];
    let _e345 = position;
    d = (((_e328 + (_e329 * (_e330 * _e333))) + (_e337 * (_e338 * _e341))) - _e345.xyz);
    let _e348 = d;
    a = abs(_e348);
    let _e351 = a[0u];
    let _e353 = a[1u];
    let _e354 = (_e351 >= _e353);
    phi_1041_ = _e354;
    if _e354 {
        let _e356 = a[0u];
        let _e358 = a[2u];
        phi_1041_ = (_e356 >= _e358);
    }
    let _e361 = phi_1041_;
    if _e361 {
        let _e363 = d[0u];
        face = select(1i, 0i, (_e363 > 0f));
        let _e367 = a[0u];
        m = _e367;
    } else {
        let _e369 = a[1u];
        let _e371 = a[2u];
        if (_e369 >= _e371) {
            let _e374 = d[1u];
            face = select(3i, 2i, (_e374 > 0f));
            let _e378 = a[1u];
            m = _e378;
        } else {
            let _e380 = d[2u];
            face = select(5i, 4i, (_e380 > 0f));
            let _e384 = a[2u];
            m = _e384;
        }
    }
    let _e385 = m;
    if (_e385 <= 0f) {
        return 1f;
    }
    let _e387 = d;
    let _e388 = face;
    indexable = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
    let _e390 = indexable[_e388];
    let _e392 = d;
    let _e393 = face;
    indexable_1 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
    let _e395 = indexable_1[_e393];
    let _e398 = m;
    let _e401 = frame.shadowFaces[2u];
    st_1 = (vec2<f32>(dot(_e387, _e390), dot(_e392, _e395)) / vec2((_e398 * _e401)));
    let _e406 = params_1[2u];
    let _e408 = params_1[3u];
    let _e409 = m;
    ref_4 = (_e406 + (_e408 / _e409));
    let _e412 = ref_4;
    if (_e412 > 1f) {
        return 1f;
    }
    let _e414 = params_1;
    let _e416 = face;
    let _e425 = face;
    let _e430 = frame.shadowFaces;
    origin_2 = (_e414.xy + (vec2<f32>(f32((_e416 - (i32(floor((f32(_e416) / f32(3i)))) * 3i))), f32((_e425 / 3i))) * _e430.xy));
    let _e435 = st_1[0u];
    let _e439 = st_1[1u];
    param_19 = vec2<f32>((0.5f + (0.5f * _e435)), (0.5f - (0.5f * _e439)));
    let _e443 = ref_4;
    param_20 = _e443;
    let _e444 = origin_2;
    param_21 = _e444;
    let _e446 = frame.shadowFaces;
    param_22 = _e446.xy;
    let _e450 = frame.shadowLocal[3u];
    param_23 = _e450;
    let _e451 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_19), (&param_20), (&param_21), (&param_22), (&param_23));
    return _e451;
}

fn hemisphere_u0028_vf3_u003b(d_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e168 = frame.groundColor;
    let _e171 = frame.skyColor;
    let _e174 = (*d_1)[1u];
    let _e181 = frame.skyColor[3u];
    return (mix(_e168.xyz, _e171.xyz, vec3(((_e174 * 0.5f) + 0.5f))) * _e181);
}

fn sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(image: texture_2d<f32>, s: sampler, region: ptr<function, vec4<i32>>, uv_3: ptr<function, vec2<f32>>) -> vec3<f32> {
    var p_3: vec2<f32>;
    var f: vec2<f32>;
    var t: vec2<f32>;
    var x0_: i32;
    var y0_: i32;
    var x1_: i32;
    var local_2: i32;
    var y1_: i32;
    var a_1: vec3<f32>;
    var b: vec3<f32>;
    var c: vec3<f32>;
    var d_2: vec3<f32>;

    let _e182 = (*uv_3);
    let _e183 = (*region);
    p_3 = ((_e182 * vec2<f32>(_e183.zw)) - vec2(0.5f));
    let _e189 = p_3;
    f = floor(_e189);
    let _e191 = p_3;
    let _e192 = f;
    t = (_e191 - _e192);
    let _e195 = f[0u];
    x0_ = i32(_e195);
    let _e198 = f[1u];
    y0_ = i32(_e198);
    let _e200 = x0_;
    if (_e200 < 0i) {
        let _e203 = (*region)[2u];
        let _e204 = x0_;
        x0_ = (_e204 + _e203);
    }
    let _e206 = x0_;
    let _e208 = (*region)[2u];
    if (_e206 >= _e208) {
        let _e211 = (*region)[2u];
        let _e212 = x0_;
        x0_ = (_e212 - _e211);
    }
    let _e214 = x0_;
    let _e217 = (*region)[2u];
    if ((_e214 + 1i) == _e217) {
        local_2 = 0i;
    } else {
        let _e219 = x0_;
        local_2 = (_e219 + 1i);
    }
    let _e221 = local_2;
    x1_ = _e221;
    let _e222 = y0_;
    let _e225 = (*region)[3u];
    y1_ = min((_e222 + 1i), (_e225 - 1i));
    let _e228 = y0_;
    y0_ = max(_e228, 0i);
    let _e230 = (*region);
    let _e232 = x0_;
    let _e233 = y0_;
    let _e236 = textureLoad(image, (_e230.xy + vec2<i32>(_e232, _e233)), 0i);
    a_1 = _e236.xyz;
    let _e238 = (*region);
    let _e240 = x1_;
    let _e241 = y0_;
    let _e244 = textureLoad(image, (_e238.xy + vec2<i32>(_e240, _e241)), 0i);
    b = _e244.xyz;
    let _e246 = (*region);
    let _e248 = x0_;
    let _e249 = y1_;
    let _e252 = textureLoad(image, (_e246.xy + vec2<i32>(_e248, _e249)), 0i);
    c = _e252.xyz;
    let _e254 = (*region);
    let _e256 = x1_;
    let _e257 = y1_;
    let _e260 = textureLoad(image, (_e254.xy + vec2<i32>(_e256, _e257)), 0i);
    d_2 = _e260.xyz;
    let _e262 = a_1;
    let _e263 = b;
    let _e265 = t[0u];
    let _e268 = c;
    let _e269 = d_2;
    let _e271 = t[0u];
    let _e275 = t[1u];
    return mix(mix(_e262, _e263, vec3(_e265)), mix(_e268, _e269, vec3(_e271)), vec3(_e275));
}

fn equirectUV_u0028_vf3_u003b(d_3: ptr<function, vec3<f32>>) -> vec2<f32> {
    let _e168 = (*d_3)[0u];
    let _e170 = (*d_3)[2u];
    let _e176 = (*d_3)[1u];
    return vec2<f32>(((atan2(_e168, -(_e170)) * 0.15915494f) + 0.5f), (acos(clamp(_e176, -1f, 1f)) * 0.31830987f));
}

fn environmentDirection_u0028_vf3_u003b_vf2_u003b(d_4: ptr<function, vec3<f32>>, cs: ptr<function, vec2<f32>>) -> vec3<f32> {
    let _e169 = (*cs)[0u];
    let _e171 = (*d_4)[0u];
    let _e174 = (*cs)[1u];
    let _e176 = (*d_4)[2u];
    let _e180 = (*d_4)[1u];
    let _e182 = (*cs)[1u];
    let _e184 = (*d_4)[0u];
    let _e187 = (*cs)[0u];
    let _e189 = (*d_4)[2u];
    return vec3<f32>(((_e169 * _e171) - (_e174 * _e176)), _e180, ((_e182 * _e184) + (_e187 * _e189)));
}

fn environmentRadiance_u0028_vf3_u003b_f1_u003b(d_5: ptr<function, vec3<f32>>, roughness: ptr<function, f32>) -> vec3<f32> {
    var uv_4: vec2<f32>;
    var param_24: vec3<f32>;
    var param_25: vec2<f32>;
    var param_26: vec3<f32>;
    var level: f32;
    var i_2: i32;
    var a_2: vec3<f32>;
    var param_27: vec4<i32>;
    var indexable_2: array<vec4<i32>, 6>;
    var param_28: vec2<f32>;
    var b_1: vec3<f32>;
    var param_29: vec4<i32>;
    var indexable_3: array<vec4<i32>, 6>;
    var param_30: vec2<f32>;

    let _e182 = (*d_5);
    param_24 = _e182;
    let _e184 = frame.environment;
    param_25 = _e184.zw;
    let _e186 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_24), (&param_25));
    param_26 = _e186;
    let _e187 = equirectUV_u0028_vf3_u003b((&param_26));
    uv_4 = _e187;
    let _e188 = (*roughness);
    level = (_e188 * 5f);
    let _e190 = level;
    i_2 = min(i32(_e190), 4i);
    let _e193 = i_2;
    indexable_2 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e195 = indexable_2[_e193];
    param_27 = _e195;
    let _e196 = uv_4;
    param_28 = _e196;
    let _e197 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_27), (&param_28));
    a_2 = _e197;
    let _e198 = i_2;
    indexable_3 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
    let _e201 = indexable_3[(_e198 + 1i)];
    param_29 = _e201;
    let _e202 = uv_4;
    param_30 = _e202;
    let _e203 = sampleEquirect_u0028_t21_u003b_p1_u003b_vi4_u003b_vf2_u003b(environmentAtlas, materialSampler, (&param_29), (&param_30));
    b_1 = _e203;
    let _e204 = a_2;
    let _e205 = b_1;
    let _e206 = level;
    let _e207 = i_2;
    let _e214 = frame.environment[1u];
    return (mix(_e204, _e205, vec3((_e206 - f32(_e207)))) * _e214);
}

fn shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b(d_6: ptr<function, vec3<f32>>, y: ptr<function, array<f32, 9>>) {
    (*y)[0i] = 0.282095f;
    let _e170 = (*d_6)[1u];
    (*y)[1i] = (0.488603f * _e170);
    let _e174 = (*d_6)[2u];
    (*y)[2i] = (0.488603f * _e174);
    let _e178 = (*d_6)[0u];
    (*y)[3i] = (0.488603f * _e178);
    let _e182 = (*d_6)[0u];
    let _e185 = (*d_6)[1u];
    (*y)[4i] = ((1.092548f * _e182) * _e185);
    let _e189 = (*d_6)[1u];
    let _e192 = (*d_6)[2u];
    (*y)[5i] = ((1.092548f * _e189) * _e192);
    let _e196 = (*d_6)[2u];
    let _e199 = (*d_6)[2u];
    (*y)[6i] = (0.315392f * (((3f * _e196) * _e199) - 1f));
    let _e205 = (*d_6)[0u];
    let _e208 = (*d_6)[2u];
    (*y)[7i] = ((1.092548f * _e205) * _e208);
    let _e212 = (*d_6)[0u];
    let _e214 = (*d_6)[0u];
    let _e217 = (*d_6)[1u];
    let _e219 = (*d_6)[1u];
    (*y)[8i] = (0.546274f * ((_e212 * _e214) - (_e217 * _e219)));
    return;
}

fn environmentIrradiance_u0028_vf3_u003b(n_1: ptr<function, vec3<f32>>) -> vec3<f32> {
    var param_31: vec3<f32>;
    var param_32: vec2<f32>;
    var y_1: array<f32, 9>;
    var param_33: vec3<f32>;
    var param_34: array<f32, 9>;
    var sum_2: vec3<f32>;
    var i_3: i32;

    let _e174 = (*n_1);
    param_31 = _e174;
    let _e176 = frame.environment;
    param_32 = _e176.zw;
    let _e178 = environmentDirection_u0028_vf3_u003b_vf2_u003b((&param_31), (&param_32));
    param_33 = _e178;
    shBasis_u0028_vf3_u003b_f1_u005b_9_u005d_u003b((&param_33), (&param_34));
    let _e179 = param_34;
    y_1 = _e179;
    sum_2 = vec3<f32>(0f, 0f, 0f);
    i_3 = 0i;
    loop {
        let _e180 = i_3;
        if (_e180 < 9i) {
            let _e182 = i_3;
            let _e185 = textureLoad(environmentAtlas, (vec2<i32>(496i, 256i) + vec2<i32>(_e182, 0i)), 0i);
            let _e187 = i_3;
            let _e189 = y_1[_e187];
            let _e191 = sum_2;
            sum_2 = (_e191 + (_e185.xyz * _e189));
            continue;
        } else {
            break;
        }
        continuing {
            let _e193 = i_3;
            i_3 = (_e193 + 1i);
        }
    }
    let _e195 = sum_2;
    let _e199 = frame.environment[1u];
    return (max(_e195, vec3<f32>(0f, 0f, 0f)) * _e199);
}

fn environmentBRDF_u0028_f1_u003b_f1_u003b(NoV: ptr<function, f32>, roughness_1: ptr<function, f32>) -> vec2<f32> {
    var r: vec4<f32>;
    var a004_: f32;

    let _e170 = (*roughness_1);
    r = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e170) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
    let _e174 = r[0u];
    let _e176 = r[0u];
    let _e178 = (*NoV);
    let _e183 = r[0u];
    let _e186 = r[1u];
    a004_ = ((min((_e174 * _e176), exp2((-9.28f * _e178))) * _e183) + _e186);
    let _e188 = a004_;
    let _e190 = r;
    return ((vec2<f32>(-1.04f, 1.04f) * _e188) + _e190.zw);
}

fn visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b(NoV_1: ptr<function, f32>, NoL: ptr<function, f32>, a_3: ptr<function, f32>) -> f32 {
    var a2_: f32;
    var ggxV: f32;
    var ggxL: f32;

    let _e172 = (*a_3);
    let _e173 = (*a_3);
    a2_ = (_e172 * _e173);
    let _e175 = (*NoL);
    let _e176 = (*NoV_1);
    let _e177 = (*NoV_1);
    let _e179 = a2_;
    let _e182 = a2_;
    ggxV = (_e175 * sqrt((((_e176 * _e177) * (1f - _e179)) + _e182)));
    let _e186 = (*NoV_1);
    let _e187 = (*NoL);
    let _e188 = (*NoL);
    let _e190 = a2_;
    let _e193 = a2_;
    ggxL = (_e186 * sqrt((((_e187 * _e188) * (1f - _e190)) + _e193)));
    let _e197 = ggxV;
    let _e198 = ggxL;
    return (0.5f / max((_e197 + _e198), 0.00001f));
}

fn distributionGGX_u0028_f1_u003b_f1_u003b(NoH: ptr<function, f32>, a_4: ptr<function, f32>) -> f32 {
    var a2_1: f32;
    var d_7: f32;

    let _e170 = (*a_4);
    let _e171 = (*a_4);
    a2_1 = (_e170 * _e171);
    let _e173 = (*NoH);
    let _e174 = (*NoH);
    let _e176 = a2_1;
    d_7 = (((_e173 * _e174) * (_e176 - 1f)) + 1f);
    let _e180 = a2_1;
    let _e181 = d_7;
    let _e183 = d_7;
    return (_e180 / ((3.1415927f * _e181) * _e183));
}

fn fresnelSchlick_u0028_vf3_u003b_f1_u003b(f0_: ptr<function, vec3<f32>>, VoH: ptr<function, f32>) -> vec3<f32> {
    var f_1: f32;

    let _e169 = (*VoH);
    f_1 = pow((1f - _e169), 5f);
    let _e172 = (*f0_);
    let _e173 = (*f0_);
    let _e175 = f_1;
    return (_e172 + ((vec3<f32>(1f, 1f, 1f) - _e173) * _e175));
}

fn cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b(c_1: ptr<function, i32>, p_4: ptr<function, vec3<f32>>, radius_4: ptr<function, f32>) -> f32 {
    var local_3: vec3<f32>;
    var origin_3: vec2<f32>;
    var param_35: vec2<f32>;
    var param_36: f32;
    var param_37: vec2<f32>;
    var param_38: vec2<f32>;
    var param_39: f32;
    var phi_624_: bool;
    var phi_631_: bool;
    var phi_638_: bool;

    let _e176 = (*c_1);
    let _e179 = frame.cascadeMatrices[_e176];
    let _e180 = (*p_4);
    local_3 = (_e179 * vec4<f32>(_e180.x, _e180.y, _e180.z, 1f)).xyz;
    let _e188 = local_3[0u];
    let _e189 = (_e188 < 0f);
    phi_624_ = _e189;
    if !(_e189) {
        let _e192 = local_3[0u];
        phi_624_ = (_e192 > 1f);
    }
    let _e195 = phi_624_;
    phi_631_ = _e195;
    if !(_e195) {
        let _e198 = local_3[1u];
        phi_631_ = (_e198 < 0f);
    }
    let _e201 = phi_631_;
    phi_638_ = _e201;
    if !(_e201) {
        let _e204 = local_3[1u];
        phi_638_ = (_e204 > 1f);
    }
    let _e207 = phi_638_;
    if _e207 {
        return 1f;
    }
    let _e208 = (*c_1);
    let _e211 = (*c_1);
    let _e217 = frame.shadowTiles;
    origin_3 = (vec2<f32>(f32((_e208 & 1i)), f32((_e211 >> bitcast<u32>(1i)))) * _e217.xy);
    let _e221 = local_3[2u];
    let _e223 = (*c_1);
    let _e226 = frame.cascadeBiases[_e223];
    let _e228 = local_3;
    param_35 = _e228.xy;
    param_36 = (min(_e221, 1f) - _e226);
    let _e230 = origin_3;
    param_37 = _e230;
    let _e232 = frame.shadowTiles;
    param_38 = _e232.xy;
    let _e234 = (*radius_4);
    param_39 = _e234;
    let _e235 = tileShadowSoft_u0028_vf2_u003b_f1_u003b_vf2_u003b_vf2_u003b_f1_u003b((&param_35), (&param_36), (&param_37), (&param_38), (&param_39));
    return _e235;
}

fn cascadeFilterRadius_u0028_i1_u003b(c_2: ptr<function, i32>) -> f32 {
    var m0_: mat4x4<f32>;
    var m_1: mat4x4<f32>;
    var ratio: f32;

    let _e172 = frame.shadowLocal[2u];
    if (_e172 <= 0f) {
        let _e176 = frame.shadowAtlas[2u];
        return _e176;
    }
    let _e179 = frame.cascadeMatrices[0i];
    m0_ = _e179;
    let _e180 = (*c_2);
    let _e183 = frame.cascadeMatrices[_e180];
    m_1 = _e183;
    let _e186 = m_1[0][0u];
    let _e189 = m_1[1][0u];
    let _e192 = m_1[2][0u];
    let _e197 = m0_[0][0u];
    let _e200 = m0_[1][0u];
    let _e203 = m0_[2][0u];
    ratio = (length(vec3<f32>(_e186, _e189, _e192)) / length(vec3<f32>(_e197, _e200, _e203)));
    let _e209 = frame.shadowLocal[3u];
    let _e210 = ratio;
    let _e214 = frame.shadowLocal[3u];
    return max((_e209 * _e210), min(_e214, 1f));
}

fn directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b(p_5: ptr<function, vec3<f32>>, ng_1: ptr<function, vec3<f32>>, tint: ptr<function, vec3<f32>>) -> f32 {
    var count: i32;
    var depth: f32;
    var c_3: i32;
    var nl: f32;
    var grazing: f32;
    var r_1: f32;
    var param_40: i32;
    var s_1: f32;
    var param_41: i32;
    var param_42: vec3<f32>;
    var param_43: f32;
    var t_1: vec3<f32>;
    var indexable_4: array<vec3<f32>, 4>;
    var start: f32;
    var f_2: f32;
    var r1_: f32;
    var param_44: i32;
    var param_45: i32;
    var param_46: vec3<f32>;
    var param_47: f32;
    var indexable_5: array<vec3<f32>, 4>;
    var phi_712_: bool;

    (*tint) = vec3<f32>(1f, 1f, 1f);
    let _e192 = frame.shadowInfo[0u];
    count = i32(_e192);
    let _e195 = frame.shadowDepthRow;
    let _e197 = (*p_5);
    let _e201 = frame.shadowDepthRow[3u];
    depth = (dot(_e195.xyz, _e197) + _e201);
    c_3 = 0i;
    loop {
        let _e203 = c_3;
        let _e204 = count;
        let _e206 = (_e203 < (_e204 - 1i));
        phi_712_ = _e206;
        if _e206 {
            let _e207 = depth;
            let _e208 = c_3;
            let _e211 = frame.cascadeSplits[_e208];
            phi_712_ = (_e207 > _e211);
        }
        let _e214 = phi_712_;
        if _e214 {
            let _e215 = c_3;
            c_3 = (_e215 + 1i);
            continue;
        } else {
            break;
        }
    }
    let _e217 = depth;
    let _e218 = c_3;
    let _e221 = frame.cascadeSplits[_e218];
    if (_e217 > _e221) {
        return 1f;
    }
    let _e223 = (*ng_1);
    let _e225 = frame.lightDir;
    nl = dot(_e223, normalize(_e225.xyz));
    let _e229 = nl;
    let _e230 = nl;
    grazing = sqrt(max((1f - (_e229 * _e230)), 0f));
    let _e235 = c_3;
    param_40 = _e235;
    let _e236 = cascadeFilterRadius_u0028_i1_u003b((&param_40));
    r_1 = _e236;
    let _e237 = (*p_5);
    let _e238 = (*ng_1);
    let _e239 = c_3;
    let _e242 = frame.cascadeNormalOffsets[_e239];
    let _e243 = r_1;
    let _e244 = grazing;
    let _e250 = c_3;
    param_41 = _e250;
    param_42 = (_e237 + (_e238 * (_e242 * (1f + (_e243 * _e244)))));
    let _e251 = r_1;
    param_43 = _e251;
    let _e252 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_41), (&param_42), (&param_43));
    s_1 = _e252;
    let _e253 = c_3;
    indexable_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
    let _e255 = indexable_4[_e253];
    t_1 = _e255;
    let _e256 = c_3;
    let _e259 = frame.cascadeBlendStarts[_e256];
    start = _e259;
    let _e260 = depth;
    let _e261 = start;
    if (_e260 > _e261) {
        let _e263 = depth;
        let _e264 = start;
        let _e266 = c_3;
        let _e269 = frame.cascadeSplits[_e266];
        let _e270 = start;
        f_2 = ((_e263 - _e264) / (_e269 - _e270));
        let _e273 = c_3;
        let _e275 = count;
        if ((_e273 + 1i) < _e275) {
            let _e277 = c_3;
            param_44 = (_e277 + 1i);
            let _e279 = cascadeFilterRadius_u0028_i1_u003b((&param_44));
            r1_ = _e279;
            let _e280 = s_1;
            let _e281 = c_3;
            let _e283 = (*p_5);
            let _e284 = (*ng_1);
            let _e285 = c_3;
            let _e289 = frame.cascadeNormalOffsets[(_e285 + 1i)];
            let _e290 = r1_;
            let _e291 = grazing;
            param_45 = (_e281 + 1i);
            param_46 = (_e283 + (_e284 * (_e289 * (1f + (_e290 * _e291)))));
            let _e297 = r1_;
            param_47 = _e297;
            let _e298 = cascadeShadowSoft_u0028_i1_u003b_vf3_u003b_f1_u003b((&param_45), (&param_46), (&param_47));
            let _e299 = f_2;
            s_1 = mix(_e280, _e298, _e299);
            let _e301 = t_1;
            let _e302 = c_3;
            indexable_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
            let _e305 = indexable_5[(_e302 + 1i)];
            let _e306 = f_2;
            t_1 = mix(_e301, _e305, vec3(_e306));
        } else {
            let _e309 = s_1;
            let _e310 = f_2;
            s_1 = mix(_e309, 1f, _e310);
        }
    }
    let _e314 = frame.shadowAtlas[3u];
    if (_e314 > 0.5f) {
        let _e316 = t_1;
        (*tint) = _e316;
    }
    let _e317 = s_1;
    return _e317;
}

fn graphSurface_u0028_() {
    var a_5: vec4<f32>;
    var b_2: vec4<f32>;
    var c_4: vec4<f32>;
    var d_8: vec4<f32>;
    var e: vec4<f32>;
    var v: vec4<f32>;

    let _e172 = gUV;
    let _e173 = textureSample(baseColorMap, materialSampler, _e172);
    a_5 = _e173;
    let _e174 = gUV;
    let _e175 = textureSample(metallicRoughnessMap, materialSampler, _e174);
    b_2 = _e175;
    let _e176 = gUV;
    let _e177 = textureSample(normalMap, materialSampler, _e176);
    c_4 = _e177;
    let _e178 = gUV;
    let _e179 = textureSample(occlusionMap, materialSampler, _e178);
    d_8 = _e179;
    let _e180 = gUV;
    let _e181 = textureSample(emissiveMap, materialSampler, _e180);
    e = _e181;
    let _e184 = graphValues.values[0i];
    v = _e184;
    let _e185 = a_5;
    let _e187 = gVertexColor;
    let _e190 = v;
    let _e193 = gPosition;
    let _e194 = gNormal;
    let _e196 = gView;
    let _e198 = gTime;
    gBaseColor = (((_e185.xyz * _e187.xyz) * _e190.xyz) + (((_e193 + _e194) + _e196) * _e198));
    let _e202 = a_5[3u];
    let _e204 = v[3u];
    gOpacity = (_e202 * _e204);
    let _e206 = c_4;
    gNormalTS = ((_e206.xyz * 2f) - vec3(1f));
    let _e212 = b_2[2u];
    gMetallic = _e212;
    let _e214 = b_2[1u];
    gRoughness = _e214;
    let _e215 = e;
    gEmissive = _e215.xyz;
    let _e218 = d_8[0u];
    gOcclusion = _e218;
    return;
}

fn decalSpace_u0028_vf3_u003b(p_6: ptr<function, vec3<f32>>) -> vec3<f32> {
    let _e168 = decal.inverseModel;
    let _e169 = (*p_6);
    return (_e168 * vec4<f32>(_e169.x, _e169.y, _e169.z, 1f)).xyz;
}

fn depthPoint_u0028_vi2_u003b_vi2_u003b(t_2: ptr<function, vec2<i32>>, size_2: ptr<function, vec2<i32>>) -> vec3<f32> {
    var z: f32;
    var ndc: vec2<f32>;
    var world: vec4<f32>;

    let _e171 = (*t_2);
    let _e172 = (*size_2);
    (*t_2) = clamp(_e171, vec2<i32>(0i, 0i), (_e172 - vec2(1i)));
    let _e176 = (*t_2);
    let _e177 = textureLoad(sceneDepth, _e176, 0i);
    z = _e177.x;
    let _e180 = (*t_2)[0u];
    let _e184 = (*size_2)[0u];
    let _e190 = (*t_2)[1u];
    let _e194 = (*size_2)[1u];
    ndc = vec2<f32>(((((f32(_e180) + 0.5f) / f32(_e184)) * 2f) - 1f), (1f - (((f32(_e190) + 0.5f) / f32(_e194)) * 2f)));
    let _e201 = decal.inverseViewProj;
    let _e202 = ndc;
    let _e203 = z;
    world = (_e201 * vec4<f32>(_e202.x, _e202.y, _e203, 1f));
    let _e208 = world;
    let _e211 = world[3u];
    return (_e208.xyz / vec3(_e211));
}

fn main_1() {
    var size_3: vec2<i32>;
    var texel_3: vec2<i32>;
    var p_7: vec3<f32>;
    var param_48: vec2<i32>;
    var param_49: vec2<i32>;
    var q_1: vec3<f32>;
    var param_50: vec3<f32>;
    var px: vec3<f32>;
    var param_51: vec2<i32>;
    var param_52: vec2<i32>;
    var mx: vec3<f32>;
    var param_53: vec2<i32>;
    var param_54: vec2<i32>;
    var py: vec3<f32>;
    var param_55: vec2<i32>;
    var param_56: vec2<i32>;
    var my: vec3<f32>;
    var param_57: vec2<i32>;
    var param_58: vec2<i32>;
    var ax: vec3<f32>;
    var bx: vec3<f32>;
    var ay: vec3<f32>;
    var by: vec3<f32>;
    var tx: vec3<f32>;
    var ty: vec3<f32>;
    var v_1: vec3<f32>;
    var n_2: vec3<f32>;
    var local_4: vec3<f32>;
    var uv_5: vec2<f32>;
    var duvdx: vec2<f32>;
    var param_59: vec3<f32>;
    var duvdy: vec2<f32>;
    var param_60: vec3<f32>;
    var albedo: vec3<f32>;
    var alpha: f32;
    var metallic: f32;
    var gt: vec3<f32>;
    var gb: vec3<f32>;
    var m_2: vec3<f32>;
    var roughness_2: f32;
    var a_6: f32;
    var f0_1: vec3<f32>;
    var diffuse: vec3<f32>;
    var l_1: vec3<f32>;
    var h: vec3<f32>;
    var shadow: f32;
    var cascadeTint: vec3<f32>;
    var param_61: vec3<f32>;
    var param_62: vec3<f32>;
    var param_63: vec3<f32>;
    var light: vec3<f32>;
    var NoV_2: f32;
    var NoL_1: f32;
    var NoH_1: f32;
    var VoH_1: f32;
    var F: vec3<f32>;
    var param_64: vec3<f32>;
    var param_65: f32;
    var specular: vec3<f32>;
    var param_66: f32;
    var param_67: f32;
    var param_68: f32;
    var param_69: f32;
    var param_70: f32;
    var color: vec3<f32>;
    var dfg: vec2<f32>;
    var param_71: f32;
    var param_72: f32;
    var irradiance: vec3<f32>;
    var param_73: vec3<f32>;
    var reflected: vec3<f32>;
    var param_74: vec3<f32>;
    var param_75: f32;
    var param_76: f32;
    var param_77: f32;
    var param_78: vec3<f32>;
    var param_79: vec3<f32>;
    var specularAmbient: vec3<f32>;
    var ao: f32;
    var depth_1: f32;
    var tile: vec2<f32>;
    var slice: f32;
    var cluster: u32;
    var cell: u32;
    var first: u32;
    var count_1: u32;
    var i_4: u32;
    var word: u32;
    var li: u32;
    var position_1: vec4<f32>;
    var toLight: vec3<f32>;
    var d2_: f32;
    var x: f32;
    var window: f32;
    var pl: vec3<f32>;
    var lc: vec4<f32>;
    var direction: vec4<f32>;
    var cone: f32;
    var radiance: vec3<f32>;
    var param_80: u32;
    var param_81: vec3<f32>;
    var param_82: vec3<f32>;
    var param_83: vec3<f32>;
    var ph: vec3<f32>;
    var pNoL: f32;
    var pNoH: f32;
    var pF: vec3<f32>;
    var param_84: vec3<f32>;
    var param_85: f32;
    var pSpecular: vec3<f32>;
    var param_86: f32;
    var param_87: f32;
    var param_88: f32;
    var param_89: f32;
    var param_90: f32;
    var dist: f32;
    var fog: f32;
    var phi_2039_: bool;
    var phi_2046_: bool;

    let _e283 = textureDimensions(sceneDepth, 0i);
    size_3 = vec2<i32>(_e283);
    let _e285 = gl_FragCoord_1;
    texel_3 = vec2<i32>(_e285.xy);
    let _e288 = texel_3;
    param_48 = _e288;
    let _e289 = size_3;
    param_49 = _e289;
    let _e290 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_48), (&param_49));
    p_7 = _e290;
    let _e291 = p_7;
    param_50 = _e291;
    let _e292 = decalSpace_u0028_vf3_u003b((&param_50));
    q_1 = _e292;
    let _e293 = q_1;
    if any((abs(_e293) > vec3<f32>(0.5f, 0.5f, 0.5f))) {
        discard;
    }
    let _e297 = texel_3;
    param_51 = (_e297 + vec2<i32>(1i, 0i));
    let _e299 = size_3;
    param_52 = _e299;
    let _e300 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_51), (&param_52));
    px = _e300;
    let _e301 = texel_3;
    param_53 = (_e301 - vec2<i32>(1i, 0i));
    let _e303 = size_3;
    param_54 = _e303;
    let _e304 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_53), (&param_54));
    mx = _e304;
    let _e305 = texel_3;
    param_55 = (_e305 + vec2<i32>(0i, 1i));
    let _e307 = size_3;
    param_56 = _e307;
    let _e308 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_55), (&param_56));
    py = _e308;
    let _e309 = texel_3;
    param_57 = (_e309 - vec2<i32>(0i, 1i));
    let _e311 = size_3;
    param_58 = _e311;
    let _e312 = depthPoint_u0028_vi2_u003b_vi2_u003b((&param_57), (&param_58));
    my = _e312;
    let _e313 = px;
    let _e314 = p_7;
    ax = (_e313 - _e314);
    let _e316 = p_7;
    let _e317 = mx;
    bx = (_e316 - _e317);
    let _e319 = py;
    let _e320 = p_7;
    ay = (_e319 - _e320);
    let _e322 = p_7;
    let _e323 = my;
    by = (_e322 - _e323);
    let _e325 = ax;
    let _e326 = ax;
    let _e328 = bx;
    let _e329 = bx;
    let _e332 = ax;
    let _e333 = bx;
    tx = select(_e333, _e332, vec3((dot(_e325, _e326) < dot(_e328, _e329))));
    let _e336 = ay;
    let _e337 = ay;
    let _e339 = by;
    let _e340 = by;
    let _e343 = ay;
    let _e344 = by;
    ty = select(_e344, _e343, vec3((dot(_e336, _e337) < dot(_e339, _e340))));
    let _e348 = frame.cameraPos;
    let _e350 = p_7;
    v_1 = (_e348.xyz - _e350);
    let _e352 = tx;
    let _e353 = ty;
    n_2 = cross(_e352, _e353);
    let _e355 = n_2;
    let _e356 = n_2;
    if (dot(_e355, _e356) > 0.00000000000000000001f) {
        let _e359 = n_2;
        local_4 = normalize(_e359);
    } else {
        let _e361 = v_1;
        local_4 = normalize(_e361);
    }
    let _e363 = local_4;
    n_2 = _e363;
    let _e364 = n_2;
    let _e365 = v_1;
    if (dot(_e364, _e365) < 0f) {
        let _e368 = n_2;
        n_2 = -(_e368);
    }
    let _e370 = v_1;
    v_1 = normalize(_e370);
    let _e373 = q_1[0u];
    let _e376 = q_1[1u];
    uv_5 = vec2<f32>((_e373 + 0.5f), (0.5f - _e376));
    let _e379 = p_7;
    let _e380 = tx;
    param_59 = (_e379 + _e380);
    let _e382 = decalSpace_u0028_vf3_u003b((&param_59));
    let _e384 = q_1;
    duvdx = ((_e382.xy - _e384.xy) * vec2<f32>(1f, -1f));
    let _e388 = p_7;
    let _e389 = ty;
    param_60 = (_e388 + _e389);
    let _e391 = decalSpace_u0028_vf3_u003b((&param_60));
    let _e393 = q_1;
    duvdy = ((_e391.xy - _e393.xy) * vec2<f32>(1f, -1f));
    let _e397 = uv_5;
    gUV = _e397;
    let _e398 = p_7;
    gPosition = _e398;
    let _e399 = n_2;
    gNormal = _e399;
    let _e400 = v_1;
    gView = _e400;
    let _e402 = decal.color;
    gVertexColor = _e402;
    let _e405 = graphPush.params[0u];
    gTime = _e405;
    graphSurface_u0028_();
    let _e407 = decal.color;
    let _e409 = gBaseColor;
    albedo = (_e407.xyz * max(_e409, vec3<f32>(0f, 0f, 0f)));
    let _e414 = decal.color[3u];
    let _e415 = gOpacity;
    alpha = (_e414 * clamp(_e415, 0f, 1f));
    let _e418 = gMetallic;
    metallic = clamp(_e418, 0f, 1f);
    let _e422 = decal.model[0];
    let _e424 = n_2;
    let _e425 = n_2;
    let _e428 = decal.model[0];
    gt = (_e422.xyz - (_e424 * dot(_e425, _e428.xyz)));
    let _e435 = decal.model[1];
    let _e437 = n_2;
    let _e438 = n_2;
    let _e441 = decal.model[1];
    gb = (_e435.xyz - (_e437 * dot(_e438, _e441.xyz)));
    let _e446 = gt;
    let _e447 = gt;
    let _e449 = (dot(_e446, _e447) > 0.000000000001f);
    phi_2039_ = _e449;
    if _e449 {
        let _e450 = gb;
        let _e451 = gb;
        phi_2039_ = (dot(_e450, _e451) > 0.000000000001f);
    }
    let _e455 = phi_2039_;
    phi_2046_ = _e455;
    if _e455 {
        let _e456 = gNormalTS;
        let _e457 = gNormalTS;
        phi_2046_ = (dot(_e456, _e457) > 0.000000000001f);
    }
    let _e461 = phi_2046_;
    if _e461 {
        let _e462 = gNormalTS;
        m_2 = normalize(_e462);
        let _e464 = gt;
        let _e467 = m_2[0u];
        let _e469 = gb;
        let _e472 = m_2[1u];
        let _e475 = n_2;
        let _e477 = m_2[2u];
        n_2 = normalize((((normalize(_e464) * _e467) + (normalize(_e469) * _e472)) + (_e475 * _e477)));
        let _e481 = n_2;
        let _e482 = v_1;
        if (dot(_e481, _e482) < 0f) {
            let _e485 = n_2;
            let _e486 = v_1;
            let _e487 = n_2;
            let _e488 = v_1;
            n_2 = normalize((_e485 - (_e486 * (dot(_e487, _e488) - 0.001f))));
        }
    }
    let _e496 = decal.params[2u];
    if (_e496 > 0f) {
        let _e498 = n_2;
        let _e500 = decal.axis;
        let _e506 = decal.params[2u];
        let _e509 = alpha;
        alpha = (_e509 * clamp((dot(_e498, -(_e500.xyz)) / _e506), 0f, 1f));
    }
    let _e511 = alpha;
    if (_e511 <= 0f) {
        discard;
    }
    let _e513 = gRoughness;
    roughness_2 = clamp(_e513, 0.045f, 1f);
    let _e515 = roughness_2;
    let _e516 = roughness_2;
    a_6 = (_e515 * _e516);
    let _e518 = albedo;
    let _e519 = metallic;
    f0_1 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e518, vec3(_e519));
    let _e522 = albedo;
    let _e523 = metallic;
    diffuse = (_e522 * (1f - _e523));
    let _e527 = frame.lightDir;
    l_1 = normalize(_e527.xyz);
    let _e530 = l_1;
    let _e531 = v_1;
    h = normalize((_e530 + _e531));
    shadow = 1f;
    let _e536 = frame.lightColor[3u];
    if (_e536 > 0.5f) {
        let _e538 = p_7;
        param_61 = _e538;
        let _e539 = n_2;
        param_62 = _e539;
        let _e540 = directionalShadow_u0028_vf3_u003b_vf3_u003b_vf3_u003b((&param_61), (&param_62), (&param_63));
        let _e541 = param_63;
        cascadeTint = _e541;
        shadow = _e540;
    }
    let _e543 = frame.lightColor;
    let _e547 = frame.lightDir[3u];
    light = (_e543.xyz * _e547);
    let _e549 = n_2;
    let _e550 = v_1;
    NoV_2 = max(dot(_e549, _e550), 0.0001f);
    let _e553 = n_2;
    let _e554 = l_1;
    NoL_1 = clamp(dot(_e553, _e554), 0f, 1f);
    let _e557 = n_2;
    let _e558 = h;
    NoH_1 = clamp(dot(_e557, _e558), 0f, 1f);
    let _e561 = v_1;
    let _e562 = h;
    VoH_1 = clamp(dot(_e561, _e562), 0f, 1f);
    let _e565 = f0_1;
    param_64 = _e565;
    let _e566 = VoH_1;
    param_65 = _e566;
    let _e567 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_64), (&param_65));
    F = _e567;
    let _e568 = NoH_1;
    param_66 = _e568;
    let _e569 = a_6;
    param_67 = _e569;
    let _e570 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_66), (&param_67));
    let _e571 = NoV_2;
    param_68 = _e571;
    let _e572 = NoL_1;
    param_69 = _e572;
    let _e573 = a_6;
    param_70 = _e573;
    let _e574 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_68), (&param_69), (&param_70));
    let _e576 = F;
    specular = ((_e576 * (_e570 * _e574)) * 3.1415927f);
    let _e579 = F;
    let _e581 = diffuse;
    let _e583 = specular;
    let _e585 = NoL_1;
    let _e587 = light;
    let _e589 = shadow;
    color = ((((((vec3<f32>(1f, 1f, 1f) - _e579) * _e581) + _e583) * _e585) * _e587) * _e589);
    let _e593 = frame.environment[0u];
    if (_e593 > 0.5f) {
        let _e595 = NoV_2;
        param_71 = _e595;
        let _e596 = roughness_2;
        param_72 = _e596;
        let _e597 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_71), (&param_72));
        dfg = _e597;
        let _e598 = n_2;
        param_73 = _e598;
        let _e599 = environmentIrradiance_u0028_vf3_u003b((&param_73));
        irradiance = _e599;
        let _e600 = v_1;
        let _e602 = n_2;
        param_74 = reflect(-(_e600), _e602);
        let _e604 = roughness_2;
        param_75 = _e604;
        let _e605 = environmentRadiance_u0028_vf3_u003b_f1_u003b((&param_74), (&param_75));
        reflected = _e605;
    } else {
        let _e606 = NoV_2;
        param_76 = _e606;
        let _e607 = roughness_2;
        param_77 = _e607;
        let _e608 = environmentBRDF_u0028_f1_u003b_f1_u003b((&param_76), (&param_77));
        dfg = _e608;
        let _e609 = n_2;
        param_78 = _e609;
        let _e610 = hemisphere_u0028_vf3_u003b((&param_78));
        irradiance = _e610;
        let _e611 = v_1;
        let _e613 = n_2;
        param_79 = reflect(-(_e611), _e613);
        let _e615 = hemisphere_u0028_vf3_u003b((&param_79));
        let _e616 = irradiance;
        let _e617 = roughness_2;
        reflected = mix(_e615, _e616, vec3(_e617));
    }
    let _e620 = f0_1;
    let _e622 = dfg[0u];
    let _e625 = dfg[1u];
    specularAmbient = ((_e620 * _e622) + vec3(_e625));
    let _e628 = gOcclusion;
    ao = clamp(_e628, 0f, 1f);
    let _e630 = specularAmbient;
    let _e632 = diffuse;
    let _e634 = irradiance;
    let _e636 = specularAmbient;
    let _e637 = reflected;
    let _e640 = ao;
    let _e642 = color;
    color = (_e642 + (((((vec3<f32>(1f, 1f, 1f) - _e630) * _e632) * _e634) + (_e636 * _e637)) * _e640));
    let _e646 = frame.clusterGrid[3u];
    if (_e646 > 0.5f) {
        let _e649 = frame.viewDepth;
        let _e651 = p_7;
        let _e655 = frame.viewDepth[3u];
        depth_1 = (dot(_e649.xyz, _e651) + _e655);
        let _e657 = gl_FragCoord_1;
        let _e660 = frame.clusterScale;
        let _e665 = frame.clusterGrid;
        tile = clamp(floor((_e657.xy * _e660.xy)), vec2<f32>(0f, 0f), (_e665.xy - vec2(1f)));
        let _e670 = depth_1;
        let _e675 = frame.clusterScale[2u];
        let _e679 = frame.clusterScale[3u];
        let _e684 = frame.clusterGrid[2u];
        slice = clamp(floor(((log2(max(_e670, 0.000001f)) * _e675) + _e679)), 0f, (_e684 - 1f));
        let _e687 = slice;
        let _e690 = frame.clusterGrid[1u];
        let _e693 = tile[1u];
        let _e697 = frame.clusterGrid[0u];
        let _e700 = tile[0u];
        cluster = u32(((((_e687 * _e690) + _e693) * _e697) + _e700));
        let _e703 = cluster;
        let _e706 = cluster;
        let _e711 = lightCells.data[(_e703 >> bitcast<u32>(2i))][(_e706 & 3u)];
        cell = _e711;
        let _e712 = cell;
        first = (_e712 & 65535u);
        let _e714 = cell;
        count_1 = (_e714 >> bitcast<u32>(16i));
        let _e717 = first;
        i_4 = _e717;
        loop {
            let _e718 = i_4;
            let _e719 = first;
            let _e720 = count_1;
            if (_e718 < (_e719 + _e720)) {
                let _e723 = i_4;
                word = (_e723 / 3u);
                let _e725 = word;
                let _e728 = word;
                let _e733 = lightIndices.data[(_e725 >> bitcast<u32>(2i))][(_e728 & 3u)];
                let _e734 = i_4;
                let _e735 = word;
                li = ((_e733 >> bitcast<u32>(((_e734 - (_e735 * 3u)) * 10u))) & 1023u);
                let _e742 = li;
                let _e745 = lightPositions.data[_e742];
                position_1 = _e745;
                let _e746 = position_1;
                let _e748 = p_7;
                toLight = (_e746.xyz - _e748);
                let _e750 = toLight;
                let _e751 = toLight;
                d2_ = dot(_e750, _e751);
                let _e753 = d2_;
                let _e755 = position_1[3u];
                x = (_e753 * _e755);
                let _e757 = x;
                let _e758 = x;
                window = clamp((1f - (_e757 * _e758)), 0f, 1f);
                let _e762 = toLight;
                let _e763 = d2_;
                pl = (_e762 * inverseSqrt(max(_e763, 0.00000001f)));
                let _e767 = li;
                let _e770 = lightColors.data[_e767];
                lc = _e770;
                let _e771 = li;
                let _e774 = lightDirections.data[_e771];
                direction = _e774;
                let _e775 = pl;
                let _e777 = direction;
                let _e781 = lc[3u];
                let _e784 = direction[3u];
                cone = clamp(((dot(-(_e775), _e777.xyz) * _e781) + _e784), 0f, 1f);
                let _e787 = lc;
                let _e789 = window;
                let _e790 = window;
                let _e792 = cone;
                let _e794 = cone;
                let _e796 = d2_;
                radiance = (_e787.xyz * ((((_e789 * _e790) * _e792) * _e794) / max(_e796, 0.0001f)));
                let _e800 = li;
                param_80 = _e800;
                let _e801 = p_7;
                param_81 = _e801;
                let _e802 = n_2;
                param_82 = _e802;
                let _e803 = pl;
                param_83 = _e803;
                let _e804 = localShadow_u0028_u1_u003b_vf3_u003b_vf3_u003b_vf3_u003b((&param_80), (&param_81), (&param_82), (&param_83));
                let _e805 = radiance;
                radiance = (_e805 * _e804);
                let _e807 = pl;
                let _e808 = v_1;
                ph = normalize((_e807 + _e808));
                let _e811 = n_2;
                let _e812 = pl;
                pNoL = clamp(dot(_e811, _e812), 0f, 1f);
                let _e815 = n_2;
                let _e816 = ph;
                pNoH = clamp(dot(_e815, _e816), 0f, 1f);
                let _e819 = v_1;
                let _e820 = ph;
                let _e823 = f0_1;
                param_84 = _e823;
                param_85 = clamp(dot(_e819, _e820), 0f, 1f);
                let _e824 = fresnelSchlick_u0028_vf3_u003b_f1_u003b((&param_84), (&param_85));
                pF = _e824;
                let _e825 = pNoH;
                param_86 = _e825;
                let _e826 = a_6;
                param_87 = _e826;
                let _e827 = distributionGGX_u0028_f1_u003b_f1_u003b((&param_86), (&param_87));
                let _e828 = NoV_2;
                param_88 = _e828;
                let _e829 = pNoL;
                param_89 = _e829;
                let _e830 = a_6;
                param_90 = _e830;
                let _e831 = visibilitySmithGGXCorrelated_u0028_f1_u003b_f1_u003b_f1_u003b((&param_88), (&param_89), (&param_90));
                let _e833 = pF;
                pSpecular = ((_e833 * (_e827 * _e831)) * 3.1415927f);
                let _e836 = pF;
                let _e838 = diffuse;
                let _e840 = pSpecular;
                let _e842 = pNoL;
                let _e844 = radiance;
                let _e846 = color;
                color = (_e846 + (((((vec3<f32>(1f, 1f, 1f) - _e836) * _e838) + _e840) * _e842) * _e844));
                continue;
            } else {
                break;
            }
            continuing {
                let _e848 = i_4;
                i_4 = (_e848 + bitcast<u32>(1i));
            }
        }
    }
    let _e851 = albedo;
    let _e854 = decal.params[0u];
    let _e856 = gEmissive;
    let _e859 = color;
    color = (_e859 + ((_e851 * _e854) + max(_e856, vec3<f32>(0f, 0f, 0f))));
    let _e862 = frame.cameraPos;
    let _e864 = p_7;
    dist = length((_e862.xyz - _e864));
    let _e867 = dist;
    let _e871 = frame.fogColor[3u];
    fog = (1f - exp((-(_e867) * _e871)));
    let _e875 = color;
    let _e877 = frame.fogColor;
    let _e879 = fog;
    let _e881 = mix(_e875, _e877.xyz, vec3(_e879));
    let _e882 = alpha;
    outColor = vec4<f32>(_e881.x, _e881.y, _e881.z, _e882);
    return;
}

@fragment 
fn main(@builtin(position) gl_FragCoord: vec4<f32>) -> @location(0) vec4<f32> {
    gl_FragCoord_1 = gl_FragCoord;
    main_1();
    let _e3 = outColor;
    return _e3;
}
