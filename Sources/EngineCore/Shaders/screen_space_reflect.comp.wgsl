// Generated from screen_space_reflect.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: fcc9a075ab5c37e3
// glsl-fnv1a64: 9d38e2562ad0ded2

diagnostic(off, derivative_uniformity);

struct type_11 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
    member_10: vec4<f32>,
    member_11: vec4<f32>,
    member_12: vec4<f32>,
    member_13: vec4<f32>,
}

struct type_18 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_11;
@group(2) @binding(24) 
var<storage> global_1: type_18;
var<private> global_2: vec3<u32>;
@group(2) @binding(25) 
var<storage, read_write> global_3: type_18;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;

fn function_() {
    var phi_835_: bool;
    var phi_872_: bool;
    var phi_2035_: vec3<f32>;
    var phi_2036_: f32;
    var phi_2037_: f32;
    var phi_2038_: f32;
    var phi_2039_: f32;
    var phi_2040_: f32;
    var phi_2045_: f32;
    var phi_2041_: i32;
    var phi_1437_: bool;
    var phi_2058_: f32;
    var phi_2047_: f32;
    var phi_2046_: i32;
    var local: f32;
    var phi_2082_: f32;
    var phi_2063_: vec2<i32>;
    var phi_2051_: bool;
    var phi_2076_: f32;
    var phi_2062_: vec2<i32>;
    var phi_2088_: vec3<f32>;
    var phi_2089_: vec3<f32>;
    var phi_2091_: i32;
    var phi_2090_: f32;
    var local_1: f32;
    var local_2: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e69 = global_2;
            let _e71 = bitcast<vec2<i32>>(_e69.xy);
            let _e73 = global.member_4;
            let _e75 = vec2<i32>(_e73.xy);
            let _e78 = (_e71.x >= _e75.x);
            phi_835_ = _e78;
            if !(_e78) {
                phi_835_ = (_e71.y >= _e75.y);
            }
            let _e84 = phi_835_;
            if _e84 {
                break;
            }
            let _e88 = global.member_4[0u];
            let _e89 = i32(_e88);
            let _e91 = ((_e71.y * _e89) + _e71.x);
            let _e94 = global.member_4[1u];
            let _e96 = (_e89 * i32(_e94));
            let _e99 = global_1.member[_e91];
            let _e100 = bitcast<f32>(_e99);
            global_3.member[((3i * _e96) + _e91)] = 0u;
            global_3.member[((4i * _e96) + _e91)] = 0u;
            let _e109 = (_e100 <= 0f);
            phi_872_ = _e109;
            if !(_e109) {
                let _e113 = global.member_10[3u];
                phi_872_ = (_e113 < 0.5f);
            }
            let _e116 = phi_872_;
            if _e116 {
                break;
            }
            let _e119 = global.member_4[2u];
            let _e120 = i32(_e119);
            let _e121 = vec2(_e120);
            let _e125 = (vec2<f32>((_e71 << bitcast<vec2<u32>>(_e121))) + vec2<f32>(0.5f, 0.5f));
            let _e129 = global.member_3[2u];
            let _e136 = global.member_3[3u];
            let _e142 = global.member_7[2u];
            let _e147 = global.member_7[0u];
            let _e151 = global.member_7[3u];
            let _e156 = global.member_7[1u];
            let _e159 = vec3<f32>(((_e100 * ((((_e125.x * _e129) * 2f) - 1f) + _e142)) * _e147), ((_e100 * ((1f - ((_e125.y * _e136) * 2f)) + _e151)) * _e156), -(_e100));
            let _e163 = global_1.member[(_e96 + _e91)];
            let _e164 = unpack2x16snorm(_e163);
            let _e170 = ((1f - abs(_e164.x)) - abs(_e164.y));
            let _e171 = vec3<f32>(_e164.x, _e164.y, _e170);
            phi_2035_ = _e171;
            if (_e170 < 0f) {
                let _e181 = ((vec2<f32>(1f, 1f) - abs(_e171.yx)) * vec2<f32>(select(-1f, 1f, (_e164.x >= 0f)), select(-1f, 1f, (_e164.y >= 0f))));
                let _e186 = vec3<f32>(_e181.x, _e171.y, _e171.z);
                phi_2035_ = vec3<f32>(_e186.x, _e181.y, _e186.z);
            }
            let _e193 = phi_2035_;
            let _e194 = normalize(_e193);
            let _e196 = normalize(-(_e159));
            if (dot(_e194, _e196) <= 0f) {
                break;
            }
            let _e200 = reflect(-(_e196), _e194);
            let _e203 = (_e159 + (_e194 * (0.002f * _e100)));
            let _e206 = global.member_11[0u];
            let _e207 = i32(_e206);
            let _e211 = global.member_4[3u];
            let _e222 = global.member_11[1u];
            let _e225 = global.member_11[2u];
            switch bitcast<i32>(0u) {
                default: {
                    phi_2036_ = _e222;
                    if (_e200.z > 0.00001f) {
                        phi_2036_ = min(_e222, max(((-0.05f - _e203.z) / _e200.z), 0f));
                    }
                    let _e235 = phi_2036_;
                    if (_e235 <= 0.0001f) {
                        phi_2076_ = 1f;
                        phi_2062_ = vec2<i32>(-1i, -1i);
                        break;
                    }
                    let _e238 = (_e203 + (_e200 * _e235));
                    let _e240 = global.member;
                    let _e245 = (_e240 * vec4<f32>(_e203.x, _e203.y, _e203.z, 1f));
                    let _e253 = global.member_3[0u];
                    let _e261 = global.member_3[1u];
                    let _e268 = (_e240 * vec4<f32>(_e238.x, _e238.y, _e238.z, 1f));
                    let _e284 = (1f / f32((1i << bitcast<u32>(_e120))));
                    let _e286 = (vec3<f32>(((((_e245.x / _e245.w) * 0.5f) + 0.5f) * _e253), ((0.5f - ((_e245.y / _e245.w) * 0.5f)) * _e261), _e245.w).xy * _e284);
                    let _e289 = ((vec3<f32>(((((_e268.x / _e268.w) * 0.5f) + 0.5f) * _e253), ((0.5f - ((_e268.y / _e268.w) * 0.5f)) * _e261), _e268.w).xy * _e284) - _e286);
                    phi_2037_ = 1f;
                    if (_e289.x > 0.000001f) {
                        phi_2037_ = min(1f, (((_e73.x - 0.5f) - _e286.x) / _e289.x));
                    }
                    let _e299 = phi_2037_;
                    phi_2038_ = _e299;
                    if (_e289.x < -0.000001f) {
                        phi_2038_ = min(_e299, ((0.5f - _e286.x) / _e289.x));
                    }
                    let _e306 = phi_2038_;
                    phi_2039_ = _e306;
                    if (_e289.y > 0.000001f) {
                        phi_2039_ = min(_e306, (((_e73.y - 0.5f) - _e286.y) / _e289.y));
                    }
                    let _e316 = phi_2039_;
                    phi_2040_ = _e316;
                    if (_e289.y < -0.000001f) {
                        phi_2040_ = min(_e316, ((0.5f - _e286.y) / _e289.y));
                    }
                    let _e323 = phi_2040_;
                    let _e324 = max(_e323, 0f);
                    let _e325 = length(_e289);
                    if ((_e325 * _e324) < 1f) {
                        phi_2076_ = 1f;
                        phi_2062_ = vec2<i32>(-1i, -1i);
                        break;
                    }
                    let _e328 = (1f / _e245.w);
                    let _e329 = (1f / _e268.w);
                    phi_2045_ = 0f;
                    phi_2041_ = 0i;
                    loop {
                        let _e331 = phi_2045_;
                        let _e333 = phi_2041_;
                        phi_2082_ = 1f;
                        phi_2063_ = vec2<i32>();
                        phi_2051_ = false;
                        if (_e333 < _e207) {
                            let _e340 = (pow(((f32(_e333) + fract((52.982918f * fract(dot((vec2<f32>(_e71) + vec2((5.588238f * (_e211 + 51f)))), vec2<f32>(0.06711056f, 0.00583715f)))))) / f32(_e207)), 1f) * _e324);
                            local_1 = _e340;
                            if ((_e340 * _e325) < 1.5f) {
                                continue;
                            }
                            let _e346 = vec2<i32>(floor((_e286 + (_e289 * _e340))));
                            let _e353 = global_1.member[((_e346.y * _e89) + _e346.x)];
                            let _e354 = bitcast<f32>(_e353);
                            if (_e354 <= 0f) {
                                continue;
                            }
                            let _e357 = (1f / mix(_e328, _e329, _e340));
                            let _e358 = (_e357 - _e354);
                            let _e359 = (_e358 > 0f);
                            phi_1437_ = _e359;
                            if _e359 {
                                phi_1437_ = (_e358 < (_e225 * _e357));
                            }
                            let _e363 = phi_1437_;
                            if _e363 {
                                phi_2058_ = _e331;
                                phi_2047_ = _e340;
                                phi_2046_ = 0i;
                                loop {
                                    let _e365 = phi_2058_;
                                    let _e367 = phi_2047_;
                                    let _e369 = phi_2046_;
                                    local = _e367;
                                    local_2 = _e367;
                                    if (_e369 < 5i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e372 = (0.5f * (_e365 + _e367));
                                        let _e376 = vec2<i32>(floor((_e286 + (_e289 * _e372))));
                                        let _e383 = global_1.member[((_e376.y * _e89) + _e376.x)];
                                        let _e384 = bitcast<f32>(_e383);
                                        let _e389 = ((_e384 > 0f) && ((1f / mix(_e328, _e329, _e372)) > _e384));
                                        phi_2058_ = select(_e372, _e365, _e389);
                                        phi_2047_ = select(_e367, _e372, _e389);
                                        phi_2046_ = (_e369 + 1i);
                                    }
                                }
                                let _e394 = local;
                                let _e398 = vec2<i32>(floor((_e286 + (_e289 * _e394))));
                                let _e405 = global_1.member[((_e398.y * _e89) + _e398.x)];
                                if (bitcast<f32>(_e405) <= 0f) {
                                    phi_2082_ = 1f;
                                    phi_2063_ = vec2<i32>(-1i, -1i);
                                    phi_2051_ = true;
                                    break;
                                }
                                let _e622 = local_2;
                                phi_2082_ = _e622;
                                phi_2063_ = _e398;
                                phi_2051_ = true;
                                break;
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e613 = local_1;
                            phi_2045_ = _e613;
                            phi_2041_ = (_e333 + 1i);
                        }
                    }
                    let _e410 = phi_2082_;
                    let _e412 = phi_2063_;
                    let _e414 = phi_2051_;
                    phi_2076_ = _e410;
                    phi_2062_ = _e412;
                    if _e414 {
                        break;
                    }
                    phi_2076_ = _e410;
                    phi_2062_ = vec2<i32>(-1i, -1i);
                    break;
                }
            }
            let _e416 = phi_2076_;
            let _e418 = phi_2062_;
            if (_e418.x < 0i) {
                break;
            }
            let _e423 = ((_e418.y * _e89) + _e418.x);
            let _e427 = global_1.member[(_e96 + _e423)];
            let _e428 = unpack2x16snorm(_e427);
            let _e434 = ((1f - abs(_e428.x)) - abs(_e428.y));
            let _e435 = vec3<f32>(_e428.x, _e428.y, _e434);
            phi_2088_ = _e435;
            if (_e434 < 0f) {
                let _e445 = ((vec2<f32>(1f, 1f) - abs(_e435.yx)) * vec2<f32>(select(-1f, 1f, (_e428.x >= 0f)), select(-1f, 1f, (_e428.y >= 0f))));
                let _e450 = vec3<f32>(_e445.x, _e435.y, _e435.z);
                phi_2088_ = vec3<f32>(_e450.x, _e445.y, _e450.z);
            }
            let _e457 = phi_2088_;
            if (dot(normalize(_e457), _e200) > 0.1f) {
                break;
            }
            let _e462 = global.member_1;
            let _e466 = (vec2<f32>((_e418 << bitcast<vec2<u32>>(_e121))) + vec2<f32>(0.5f, 0.5f));
            let _e477 = global_1.member[_e423];
            let _e478 = bitcast<f32>(_e477);
            let _e487 = (_e462 * vec4<f32>(((_e478 * ((((_e466.x * _e129) * 2f) - 1f) + _e142)) * _e147), ((_e478 * ((1f - ((_e466.y * _e136) * 2f)) + _e151)) * _e156), -(_e478), 1f));
            switch bitcast<i32>(0u) {
                default: {
                    let _e490 = global.member_2;
                    let _e495 = (_e490 * vec4<f32>(_e487.x, _e487.y, _e487.z, 1f));
                    if (_e495.w <= 0.0001f) {
                        phi_2089_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    phi_2089_ = vec3<f32>((((_e495.x / _e495.w) * 0.5f) + 0.5f), (0.5f - ((_e495.y / _e495.w) * 0.5f)), 1f);
                    break;
                }
            }
            let _e508 = phi_2089_;
            let _e509 = _e508.xy;
            let _e511 = min(_e509, (vec2<f32>(1f, 1f) - _e509));
            let _e520 = ((_e508.z * smoothstep(0f, 0.06f, min(_e511.x, _e511.y))) * (1f - smoothstep(0.75f, 1f, _e416)));
            if (_e520 <= 0f) {
                break;
            }
            let _e523 = global.member_12;
            let _e524 = _e523.xy;
            let _e526 = ((_e509 * _e524) - vec2<f32>(0.5f, 0.5f));
            let _e528 = vec2<i32>(floor(_e526));
            let _e530 = (_e526 - vec2<f32>(_e528));
            let _e532 = (vec2<i32>(_e524) - vec2<i32>(1i, 1i));
            let _e534 = textureLoad(global_4, clamp(_e528, vec2<i32>(0i, 0i), _e532), 0i);
            let _e538 = textureLoad(global_4, clamp((_e528 + vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e532), 0i);
            let _e542 = textureLoad(global_4, clamp((_e528 + vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e532), 0i);
            let _e546 = textureLoad(global_4, clamp((_e528 + vec2<i32>(1i, 1i)), vec2<i32>(0i, 0i), _e532), 0i);
            let _e549 = vec3(_e530.x);
            let _e556 = clamp(max(mix(mix(_e534.xyz, _e538.xyz, _e549), mix(_e542.xyz, _e546.xyz, _e549), vec3(_e530.y)), vec3<f32>(0f, 0f, 0f)), vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
            let _e561 = max(_e556.x, max(_e556.y, _e556.z));
            let _e566 = max(-16i, i32(floor(log2(max(_e561, 0.000000000000000000000000000001f)))));
            let _e570 = exp2(f32((_e566 + -8i)));
            phi_2091_ = (_e566 + 1i);
            phi_2090_ = _e570;
            if (i32(floor(((_e561 / _e570) + 0.5f))) == 512i) {
                phi_2091_ = (_e566 + 2i);
                phi_2090_ = (_e570 * 2f);
            }
            let _e579 = phi_2091_;
            let _e581 = phi_2090_;
            let _e587 = vec3<u32>(clamp(floor(((_e556 / vec3(_e581)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
            global_3.member[((3i * _e96) + _e91)] = (((_e587.x | (_e587.y << bitcast<u32>(9i))) | (_e587.z << bitcast<u32>(18i))) | (bitcast<u32>((_e579 + 15i)) << bitcast<u32>(27i)));
            global_3.member[((4i * _e96) + _e91)] = bitcast<u32>(_e520);
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_2 = param;
    function_();
}
