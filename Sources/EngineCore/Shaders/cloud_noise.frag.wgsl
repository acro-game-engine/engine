// Generated from cloud_noise.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 4810865b3cfe4ade
// glsl-fnv1a64: a29236c7b52bfcb6

diagnostic(off, derivative_uniformity);

struct type_5 {
    member: vec4<f32>,
}

@group(3) @binding(0) 
var<uniform> global: type_5;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;

fn function_() {
    var local: array<f32, 8>;
    var local_1: array<f32, 8>;
    var local_2: array<f32, 8>;
    var phi_3218_: f32;
    var phi_3215_: f32;
    var phi_3203_: f32;
    var phi_3202_: f32;
    var phi_3201_: i32;
    var phi_3216_: i32;
    var local_3: f32;
    var local_4: f32;
    var phi_3210_: f32;
    var phi_3207_: f32;
    var phi_3206_: f32;
    var phi_3205_: f32;
    var phi_3204_: i32;
    var phi_3208_: i32;
    var local_5: f32;
    var local_6: f32;
    var phi_3110_: f32;
    var phi_3109_: i32;
    var phi_3194_: i32;
    var phi_3200_: f32;
    var phi_3199_: f32;
    var phi_3196_: i32;
    var local_7: f32;
    var phi_3112_: f32;
    var phi_3111_: i32;
    var phi_3187_: i32;
    var phi_3193_: f32;
    var phi_3192_: f32;
    var phi_3189_: i32;
    var local_8: f32;
    var phi_3114_: f32;
    var phi_3113_: i32;
    var phi_3180_: i32;
    var phi_3186_: f32;
    var phi_3185_: f32;
    var phi_3182_: i32;
    var local_9: f32;
    var phi_3175_: f32;
    var phi_3172_: f32;
    var phi_3117_: f32;
    var phi_3116_: f32;
    var phi_3115_: i32;
    var phi_3173_: i32;
    var local_10: f32;
    var local_11: f32;
    var phi_3119_: f32;
    var phi_3118_: i32;
    var phi_3165_: i32;
    var phi_3171_: f32;
    var phi_3170_: f32;
    var phi_3167_: i32;
    var local_12: f32;
    var phi_3121_: f32;
    var phi_3120_: i32;
    var phi_3158_: i32;
    var phi_3164_: f32;
    var phi_3163_: f32;
    var phi_3160_: i32;
    var local_13: f32;
    var phi_3123_: f32;
    var phi_3122_: i32;
    var phi_3151_: i32;
    var phi_3157_: f32;
    var phi_3156_: f32;
    var phi_3153_: i32;
    var local_14: f32;
    var phi_3125_: f32;
    var phi_3124_: i32;
    var phi_3144_: i32;
    var phi_3150_: f32;
    var phi_3149_: f32;
    var phi_3146_: i32;
    var local_15: f32;
    var phi_3127_: f32;
    var phi_3126_: i32;
    var phi_3137_: i32;
    var phi_3143_: f32;
    var phi_3142_: f32;
    var phi_3139_: i32;
    var local_16: f32;
    var phi_3129_: f32;
    var phi_3128_: i32;
    var phi_3130_: i32;
    var phi_3136_: f32;
    var phi_3135_: f32;
    var phi_3132_: i32;
    var local_17: f32;
    var phi_3029_: f32;
    var phi_3028_: i32;
    var phi_3102_: i32;
    var phi_3108_: f32;
    var phi_3107_: f32;
    var phi_3104_: i32;
    var local_18: f32;
    var phi_3031_: f32;
    var phi_3030_: i32;
    var phi_3095_: i32;
    var phi_3101_: f32;
    var phi_3100_: f32;
    var phi_3097_: i32;
    var local_19: f32;
    var phi_3033_: f32;
    var phi_3032_: i32;
    var phi_3088_: i32;
    var phi_3094_: f32;
    var phi_3093_: f32;
    var phi_3090_: i32;
    var local_20: f32;
    var phi_3035_: f32;
    var phi_3034_: i32;
    var phi_3081_: i32;
    var phi_3087_: f32;
    var phi_3086_: f32;
    var phi_3083_: i32;
    var local_21: f32;
    var phi_3037_: f32;
    var phi_3036_: i32;
    var phi_3074_: i32;
    var phi_3080_: f32;
    var phi_3079_: f32;
    var phi_3076_: i32;
    var local_22: f32;
    var phi_3039_: f32;
    var phi_3038_: i32;
    var phi_3067_: i32;
    var phi_3073_: f32;
    var phi_3072_: f32;
    var phi_3069_: i32;
    var local_23: f32;
    var phi_3041_: f32;
    var phi_3040_: i32;
    var phi_3060_: i32;
    var phi_3066_: f32;
    var phi_3065_: f32;
    var phi_3062_: i32;
    var local_24: f32;
    var phi_3043_: f32;
    var phi_3042_: i32;
    var phi_3053_: i32;
    var phi_3059_: f32;
    var phi_3058_: f32;
    var phi_3055_: i32;
    var local_25: f32;
    var phi_3045_: f32;
    var phi_3044_: i32;
    var phi_3046_: i32;
    var phi_3052_: f32;
    var phi_3051_: f32;
    var phi_3048_: i32;
    var local_26: f32;
    var local_27: f32;
    var local_28: f32;
    var local_29: f32;
    var local_30: f32;
    var local_31: f32;
    var local_32: f32;
    var local_33: f32;
    var local_34: f32;
    var local_35: f32;
    var local_36: f32;
    var local_37: f32;
    var local_38: f32;
    var local_39: f32;
    var local_40: f32;
    var local_41: f32;
    var local_42: f32;
    var local_43: f32;
    var local_44: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var local_49: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: f32;
    var local_65: f32;
    var local_66: f32;
    var local_67: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var local_74: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e73 = global_1;
            let _e75 = vec2<i32>(_e73.xy);
            let _e78 = global.member[0u];
            let _e80 = i32((_e78 + 0.5f));
            if (_e80 == 2i) {
                let _e84 = ((vec2<f32>(_e75) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.00390625f, 0.00390625f));
                let _e87 = vec3<f32>(_e84.x, _e84.y, 0.37f);
                phi_3218_ = 0.5f;
                phi_3215_ = 4f;
                phi_3203_ = 0f;
                phi_3202_ = 0f;
                phi_3201_ = 0i;
                loop {
                    let _e89 = phi_3218_;
                    let _e91 = phi_3215_;
                    let _e93 = phi_3203_;
                    let _e95 = phi_3202_;
                    let _e97 = phi_3201_;
                    local_3 = _e95;
                    local_4 = _e93;
                    if (_e97 < 5i) {
                        let _e99 = (_e87 * _e91);
                        let _e100 = floor(_e99);
                        let _e101 = (_e99 - _e100);
                        let _e108 = (((_e101 * _e101) * _e101) * ((_e101 * ((_e101 * 6f) - vec3<f32>(15f, 15f, 15f))) + vec3<f32>(10f, 10f, 10f)));
                        phi_3216_ = 0i;
                        loop {
                            let _e110 = phi_3216_;
                            if (_e110 < 8i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e122 = vec3<f32>(f32((_e110 & 1i)), f32(((_e110 >> bitcast<u32>(1i)) & 1i)), f32(((_e110 >> bitcast<u32>(2i)) & 1i)));
                                let _e123 = (_e100 + _e122);
                                let _e124 = vec3(_e91);
                                let _e128 = (_e123 - (floor((_e123 / _e124)) * _e124));
                                let _e135 = global.member[1u];
                                local_2[_e110] = dot(normalize(((fract((sin((vec3<f32>(dot(_e128, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e128, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e128, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e135 * 0.618f)))) * 43758.547f)) * 2f) + vec3<f32>(-0.9999f, -0.9999f, -0.9999f))), (_e101 - _e122));
                                phi_3216_ = (_e110 + 1i);
                            }
                        }
                        let _e150 = local_2[0i];
                        let _e152 = local_2[1i];
                        let _e156 = local_2[2i];
                        let _e158 = local_2[3i];
                        let _e161 = local_2[4i];
                        let _e163 = local_2[5i];
                        let _e166 = local_2[6i];
                        let _e168 = local_2[7i];
                        local_27 = (_e89 * 0.5f);
                        local_28 = (_e91 * 2f);
                        local_29 = (_e93 + _e89);
                        local_30 = (_e95 + ((mix(mix(mix(_e150, _e152, _e108.x), mix(_e156, _e158, _e108.x), _e108.y), mix(mix(_e161, _e163, _e108.x), mix(_e166, _e168, _e108.x), _e108.y), _e108.z) * 1.6f) * _e89));
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1387 = local_27;
                        phi_3218_ = _e1387;
                        let _e1390 = local_28;
                        phi_3215_ = _e1390;
                        let _e1393 = local_29;
                        phi_3203_ = _e1393;
                        let _e1396 = local_30;
                        phi_3202_ = _e1396;
                        phi_3201_ = (_e97 + 1i);
                    }
                }
                let _e183 = local_3;
                let _e185 = local_4;
                phi_3210_ = 0.5f;
                phi_3207_ = 2f;
                phi_3206_ = 0f;
                phi_3205_ = 0f;
                phi_3204_ = 0i;
                loop {
                    let _e193 = phi_3210_;
                    let _e195 = phi_3207_;
                    let _e197 = phi_3206_;
                    let _e199 = phi_3205_;
                    let _e201 = phi_3204_;
                    local_5 = _e199;
                    local_6 = _e197;
                    if (_e201 < 3i) {
                        let _e203 = ((_e87 + vec3<f32>(0f, 0f, 0.41f)) * _e195);
                        let _e204 = floor(_e203);
                        let _e205 = (_e203 - _e204);
                        let _e212 = (((_e205 * _e205) * _e205) * ((_e205 * ((_e205 * 6f) - vec3<f32>(15f, 15f, 15f))) + vec3<f32>(10f, 10f, 10f)));
                        phi_3208_ = 0i;
                        loop {
                            let _e214 = phi_3208_;
                            if (_e214 < 8i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e226 = vec3<f32>(f32((_e214 & 1i)), f32(((_e214 >> bitcast<u32>(1i)) & 1i)), f32(((_e214 >> bitcast<u32>(2i)) & 1i)));
                                let _e227 = (_e204 + _e226);
                                let _e228 = vec3(_e195);
                                let _e232 = (_e227 - (floor((_e227 / _e228)) * _e228));
                                let _e239 = global.member[1u];
                                local_1[_e214] = dot(normalize(((fract((sin((vec3<f32>(dot(_e232, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e232, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e232, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e239 * 0.618f)))) * 43758.547f)) * 2f) + vec3<f32>(-0.9999f, -0.9999f, -0.9999f))), (_e205 - _e226));
                                phi_3208_ = (_e214 + 1i);
                            }
                        }
                        let _e254 = local_1[0i];
                        let _e256 = local_1[1i];
                        let _e260 = local_1[2i];
                        let _e262 = local_1[3i];
                        let _e265 = local_1[4i];
                        let _e267 = local_1[5i];
                        let _e270 = local_1[6i];
                        let _e272 = local_1[7i];
                        local_31 = (_e193 * 0.5f);
                        local_32 = (_e195 * 2f);
                        local_33 = (_e197 + _e193);
                        local_34 = (_e199 + ((mix(mix(mix(_e254, _e256, _e212.x), mix(_e260, _e262, _e212.x), _e212.y), mix(mix(_e265, _e267, _e212.x), mix(_e270, _e272, _e212.x), _e212.y), _e212.z) * 1.6f) * _e193));
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1403 = local_31;
                        phi_3210_ = _e1403;
                        let _e1406 = local_32;
                        phi_3207_ = _e1406;
                        let _e1409 = local_33;
                        phi_3206_ = _e1409;
                        let _e1412 = local_34;
                        phi_3205_ = _e1412;
                        phi_3204_ = (_e201 + 1i);
                    }
                }
                let _e287 = local_5;
                let _e289 = local_6;
                global_2 = vec4<f32>(clamp(((((_e183 / _e185) * 0.5f) + 0.19999999f) * 2.2222223f), 0f, 1f), (((_e287 / _e289) * 0.5f) + 0.5f), 0f, 1f);
                break;
            }
            let _e294 = (_e80 == 0i);
            let _e295 = select(32i, 64i, _e294);
            let _e296 = select(34i, 66i, _e294);
            let _e298 = (_e75.x / _e296);
            let _e300 = (_e75.y / _e296);
            let _e304 = (((_e75.x - (_e298 * _e296)) - 1i) + _e295);
            let _e315 = (((_e75.y - (_e300 * _e296)) - 1i) + _e295);
            let _e326 = vec2<f32>(vec2<i32>((_e304 - (i32(floor((f32(_e304) / f32(_e295)))) * _e295)), (_e315 - (i32(floor((f32(_e315) / f32(_e295)))) * _e295))));
            let _e334 = ((vec3<f32>(_e326.x, _e326.y, f32(((_e300 * 8i) + _e298))) + vec3<f32>(0.5f, 0.5f, 0.5f)) / vec3(f32(_e295)));
            if _e294 {
                let _e335 = (_e334 * 4f);
                let _e336 = floor(_e335);
                phi_3110_ = 1000000000f;
                phi_3109_ = -1i;
                loop {
                    let _e339 = phi_3110_;
                    let _e341 = phi_3109_;
                    local_7 = _e339;
                    if (_e341 <= 1i) {
                        phi_3194_ = -1i;
                        phi_3200_ = _e339;
                        loop {
                            let _e344 = phi_3194_;
                            let _e346 = phi_3200_;
                            local_35 = _e346;
                            if (_e344 <= 1i) {
                                phi_3199_ = _e346;
                                phi_3196_ = -1i;
                                loop {
                                    let _e349 = phi_3199_;
                                    let _e351 = phi_3196_;
                                    local_36 = _e349;
                                    if (_e351 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e356 = vec3<f32>(f32(_e351), f32(_e344), f32(_e341));
                                        let _e357 = (_e336 + _e356);
                                        let _e361 = (_e357 - (floor((_e357 / vec3<f32>(4f, 4f, 4f))) * vec3<f32>(4f, 4f, 4f)));
                                        let _e368 = global.member[1u];
                                        let _e376 = ((_e356 + fract((sin((vec3<f32>(dot(_e361, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e361, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e361, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e368 * 0.618f)))) * 43758.547f))) - (_e335 - _e336));
                                        phi_3199_ = min(_e349, dot(_e376, _e376));
                                        phi_3196_ = (_e351 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3194_ = (_e344 + 1i);
                                let _e1424 = local_36;
                                phi_3200_ = _e1424;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1419 = local_35;
                        phi_3110_ = _e1419;
                        phi_3109_ = (_e341 + 1i);
                    }
                }
                let _e383 = local_7;
                let _e388 = (_e334 * 8f);
                let _e389 = floor(_e388);
                let _e390 = (_e388 - _e389);
                phi_3112_ = 1000000000f;
                phi_3111_ = -1i;
                loop {
                    let _e392 = phi_3112_;
                    let _e394 = phi_3111_;
                    local_8 = _e392;
                    if (_e394 <= 1i) {
                        phi_3187_ = -1i;
                        phi_3193_ = _e392;
                        loop {
                            let _e397 = phi_3187_;
                            let _e399 = phi_3193_;
                            local_37 = _e399;
                            if (_e397 <= 1i) {
                                phi_3192_ = _e399;
                                phi_3189_ = -1i;
                                loop {
                                    let _e402 = phi_3192_;
                                    let _e404 = phi_3189_;
                                    local_38 = _e402;
                                    if (_e404 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e409 = vec3<f32>(f32(_e404), f32(_e397), f32(_e394));
                                        let _e410 = (_e389 + _e409);
                                        let _e414 = (_e410 - (floor((_e410 / vec3<f32>(8f, 8f, 8f))) * vec3<f32>(8f, 8f, 8f)));
                                        let _e421 = global.member[1u];
                                        let _e429 = ((_e409 + fract((sin((vec3<f32>(dot(_e414, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e414, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e414, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e421 * 0.618f)))) * 43758.547f))) - _e390);
                                        phi_3192_ = min(_e402, dot(_e429, _e429));
                                        phi_3189_ = (_e404 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3187_ = (_e397 + 1i);
                                let _e1435 = local_38;
                                phi_3193_ = _e1435;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1430 = local_37;
                        phi_3112_ = _e1430;
                        phi_3111_ = (_e394 + 1i);
                    }
                }
                let _e436 = local_8;
                let _e442 = (_e334 * 16f);
                let _e443 = floor(_e442);
                let _e444 = (_e442 - _e443);
                phi_3114_ = 1000000000f;
                phi_3113_ = -1i;
                loop {
                    let _e446 = phi_3114_;
                    let _e448 = phi_3113_;
                    local_9 = _e446;
                    if (_e448 <= 1i) {
                        phi_3180_ = -1i;
                        phi_3186_ = _e446;
                        loop {
                            let _e451 = phi_3180_;
                            let _e453 = phi_3186_;
                            local_39 = _e453;
                            if (_e451 <= 1i) {
                                phi_3185_ = _e453;
                                phi_3182_ = -1i;
                                loop {
                                    let _e456 = phi_3185_;
                                    let _e458 = phi_3182_;
                                    local_40 = _e456;
                                    if (_e458 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e463 = vec3<f32>(f32(_e458), f32(_e451), f32(_e448));
                                        let _e464 = (_e443 + _e463);
                                        let _e468 = (_e464 - (floor((_e464 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e475 = global.member[1u];
                                        let _e483 = ((_e463 + fract((sin((vec3<f32>(dot(_e468, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e468, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e468, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e475 * 0.618f)))) * 43758.547f))) - _e444);
                                        phi_3185_ = min(_e456, dot(_e483, _e483));
                                        phi_3182_ = (_e458 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3180_ = (_e451 + 1i);
                                let _e1446 = local_40;
                                phi_3186_ = _e1446;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1441 = local_39;
                        phi_3114_ = _e1441;
                        phi_3113_ = (_e448 + 1i);
                    }
                }
                let _e490 = local_9;
                let _e495 = ((((1f - clamp(sqrt(_e383), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e436), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e490), 0f, 1f)) * 0.125f));
                phi_3175_ = 0.5f;
                phi_3172_ = 4f;
                phi_3117_ = 0f;
                phi_3116_ = 0f;
                phi_3115_ = 0i;
                loop {
                    let _e497 = phi_3175_;
                    let _e499 = phi_3172_;
                    let _e501 = phi_3117_;
                    let _e503 = phi_3116_;
                    let _e505 = phi_3115_;
                    local_10 = _e503;
                    local_11 = _e501;
                    if (_e505 < 4i) {
                        let _e507 = (_e334 * _e499);
                        let _e508 = floor(_e507);
                        let _e509 = (_e507 - _e508);
                        let _e516 = (((_e509 * _e509) * _e509) * ((_e509 * ((_e509 * 6f) - vec3<f32>(15f, 15f, 15f))) + vec3<f32>(10f, 10f, 10f)));
                        phi_3173_ = 0i;
                        loop {
                            let _e518 = phi_3173_;
                            if (_e518 < 8i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e530 = vec3<f32>(f32((_e518 & 1i)), f32(((_e518 >> bitcast<u32>(1i)) & 1i)), f32(((_e518 >> bitcast<u32>(2i)) & 1i)));
                                let _e531 = (_e508 + _e530);
                                let _e532 = vec3(_e499);
                                let _e536 = (_e531 - (floor((_e531 / _e532)) * _e532));
                                let _e543 = global.member[1u];
                                local[_e518] = dot(normalize(((fract((sin((vec3<f32>(dot(_e536, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e536, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e536, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e543 * 0.618f)))) * 43758.547f)) * 2f) + vec3<f32>(-0.9999f, -0.9999f, -0.9999f))), (_e509 - _e530));
                                phi_3173_ = (_e518 + 1i);
                            }
                        }
                        let _e558 = local[0i];
                        let _e560 = local[1i];
                        let _e564 = local[2i];
                        let _e566 = local[3i];
                        let _e569 = local[4i];
                        let _e571 = local[5i];
                        let _e574 = local[6i];
                        let _e576 = local[7i];
                        local_41 = (_e497 * 0.5f);
                        local_42 = (_e499 * 2f);
                        local_43 = (_e501 + _e497);
                        local_44 = (_e503 + ((mix(mix(mix(_e558, _e560, _e516.x), mix(_e564, _e566, _e516.x), _e516.y), mix(mix(_e569, _e571, _e516.x), mix(_e574, _e576, _e516.x), _e516.y), _e516.z) * 1.6f) * _e497));
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1452 = local_41;
                        phi_3175_ = _e1452;
                        let _e1455 = local_42;
                        phi_3172_ = _e1455;
                        let _e1458 = local_43;
                        phi_3117_ = _e1458;
                        let _e1461 = local_44;
                        phi_3116_ = _e1461;
                        phi_3115_ = (_e505 + 1i);
                    }
                }
                let _e591 = local_10;
                let _e593 = local_11;
                phi_3119_ = 1000000000f;
                phi_3118_ = -1i;
                loop {
                    let _e603 = phi_3119_;
                    let _e605 = phi_3118_;
                    local_12 = _e603;
                    if (_e605 <= 1i) {
                        phi_3165_ = -1i;
                        phi_3171_ = _e603;
                        loop {
                            let _e608 = phi_3165_;
                            let _e610 = phi_3171_;
                            local_45 = _e610;
                            if (_e608 <= 1i) {
                                phi_3170_ = _e610;
                                phi_3167_ = -1i;
                                loop {
                                    let _e613 = phi_3170_;
                                    let _e615 = phi_3167_;
                                    local_46 = _e613;
                                    if (_e615 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e620 = vec3<f32>(f32(_e615), f32(_e608), f32(_e605));
                                        let _e621 = (_e389 + _e620);
                                        let _e625 = (_e621 - (floor((_e621 / vec3<f32>(8f, 8f, 8f))) * vec3<f32>(8f, 8f, 8f)));
                                        let _e632 = global.member[1u];
                                        let _e640 = ((_e620 + fract((sin((vec3<f32>(dot(_e625, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e625, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e625, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e632 * 0.618f)))) * 43758.547f))) - _e390);
                                        phi_3170_ = min(_e613, dot(_e640, _e640));
                                        phi_3167_ = (_e615 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3165_ = (_e608 + 1i);
                                let _e1473 = local_46;
                                phi_3171_ = _e1473;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1468 = local_45;
                        phi_3119_ = _e1468;
                        phi_3118_ = (_e605 + 1i);
                    }
                }
                let _e647 = local_12;
                phi_3121_ = 1000000000f;
                phi_3120_ = -1i;
                loop {
                    let _e653 = phi_3121_;
                    let _e655 = phi_3120_;
                    local_13 = _e653;
                    if (_e655 <= 1i) {
                        phi_3158_ = -1i;
                        phi_3164_ = _e653;
                        loop {
                            let _e658 = phi_3158_;
                            let _e660 = phi_3164_;
                            local_47 = _e660;
                            if (_e658 <= 1i) {
                                phi_3163_ = _e660;
                                phi_3160_ = -1i;
                                loop {
                                    let _e663 = phi_3163_;
                                    let _e665 = phi_3160_;
                                    local_48 = _e663;
                                    if (_e665 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e670 = vec3<f32>(f32(_e665), f32(_e658), f32(_e655));
                                        let _e671 = (_e443 + _e670);
                                        let _e675 = (_e671 - (floor((_e671 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e682 = global.member[1u];
                                        let _e690 = ((_e670 + fract((sin((vec3<f32>(dot(_e675, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e675, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e675, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e682 * 0.618f)))) * 43758.547f))) - _e444);
                                        phi_3163_ = min(_e663, dot(_e690, _e690));
                                        phi_3160_ = (_e665 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3158_ = (_e658 + 1i);
                                let _e1484 = local_48;
                                phi_3164_ = _e1484;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1479 = local_47;
                        phi_3121_ = _e1479;
                        phi_3120_ = (_e655 + 1i);
                    }
                }
                let _e697 = local_13;
                let _e703 = (_e334 * 32f);
                let _e704 = floor(_e703);
                let _e705 = (_e703 - _e704);
                phi_3123_ = 1000000000f;
                phi_3122_ = -1i;
                loop {
                    let _e707 = phi_3123_;
                    let _e709 = phi_3122_;
                    local_14 = _e707;
                    if (_e709 <= 1i) {
                        phi_3151_ = -1i;
                        phi_3157_ = _e707;
                        loop {
                            let _e712 = phi_3151_;
                            let _e714 = phi_3157_;
                            local_49 = _e714;
                            if (_e712 <= 1i) {
                                phi_3156_ = _e714;
                                phi_3153_ = -1i;
                                loop {
                                    let _e717 = phi_3156_;
                                    let _e719 = phi_3153_;
                                    local_50 = _e717;
                                    if (_e719 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e724 = vec3<f32>(f32(_e719), f32(_e712), f32(_e709));
                                        let _e725 = (_e704 + _e724);
                                        let _e729 = (_e725 - (floor((_e725 / vec3<f32>(32f, 32f, 32f))) * vec3<f32>(32f, 32f, 32f)));
                                        let _e736 = global.member[1u];
                                        let _e744 = ((_e724 + fract((sin((vec3<f32>(dot(_e729, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e729, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e729, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e736 * 0.618f)))) * 43758.547f))) - _e705);
                                        phi_3156_ = min(_e717, dot(_e744, _e744));
                                        phi_3153_ = (_e719 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3151_ = (_e712 + 1i);
                                let _e1495 = local_50;
                                phi_3157_ = _e1495;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1490 = local_49;
                        phi_3123_ = _e1490;
                        phi_3122_ = (_e709 + 1i);
                    }
                }
                let _e751 = local_14;
                phi_3125_ = 1000000000f;
                phi_3124_ = -1i;
                loop {
                    let _e758 = phi_3125_;
                    let _e760 = phi_3124_;
                    local_15 = _e758;
                    if (_e760 <= 1i) {
                        phi_3144_ = -1i;
                        phi_3150_ = _e758;
                        loop {
                            let _e763 = phi_3144_;
                            let _e765 = phi_3150_;
                            local_51 = _e765;
                            if (_e763 <= 1i) {
                                phi_3149_ = _e765;
                                phi_3146_ = -1i;
                                loop {
                                    let _e768 = phi_3149_;
                                    let _e770 = phi_3146_;
                                    local_52 = _e768;
                                    if (_e770 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e775 = vec3<f32>(f32(_e770), f32(_e763), f32(_e760));
                                        let _e776 = (_e443 + _e775);
                                        let _e780 = (_e776 - (floor((_e776 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e787 = global.member[1u];
                                        let _e795 = ((_e775 + fract((sin((vec3<f32>(dot(_e780, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e780, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e780, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e787 * 0.618f)))) * 43758.547f))) - _e444);
                                        phi_3149_ = min(_e768, dot(_e795, _e795));
                                        phi_3146_ = (_e770 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3144_ = (_e763 + 1i);
                                let _e1506 = local_52;
                                phi_3150_ = _e1506;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1501 = local_51;
                        phi_3125_ = _e1501;
                        phi_3124_ = (_e760 + 1i);
                    }
                }
                let _e802 = local_15;
                phi_3127_ = 1000000000f;
                phi_3126_ = -1i;
                loop {
                    let _e808 = phi_3127_;
                    let _e810 = phi_3126_;
                    local_16 = _e808;
                    if (_e810 <= 1i) {
                        phi_3137_ = -1i;
                        phi_3143_ = _e808;
                        loop {
                            let _e813 = phi_3137_;
                            let _e815 = phi_3143_;
                            local_53 = _e815;
                            if (_e813 <= 1i) {
                                phi_3142_ = _e815;
                                phi_3139_ = -1i;
                                loop {
                                    let _e818 = phi_3142_;
                                    let _e820 = phi_3139_;
                                    local_54 = _e818;
                                    if (_e820 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e825 = vec3<f32>(f32(_e820), f32(_e813), f32(_e810));
                                        let _e826 = (_e704 + _e825);
                                        let _e830 = (_e826 - (floor((_e826 / vec3<f32>(32f, 32f, 32f))) * vec3<f32>(32f, 32f, 32f)));
                                        let _e837 = global.member[1u];
                                        let _e845 = ((_e825 + fract((sin((vec3<f32>(dot(_e830, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e830, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e830, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e837 * 0.618f)))) * 43758.547f))) - _e705);
                                        phi_3142_ = min(_e818, dot(_e845, _e845));
                                        phi_3139_ = (_e820 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3137_ = (_e813 + 1i);
                                let _e1517 = local_54;
                                phi_3143_ = _e1517;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1512 = local_53;
                        phi_3127_ = _e1512;
                        phi_3126_ = (_e810 + 1i);
                    }
                }
                let _e852 = local_16;
                let _e858 = (_e334 * 64f);
                let _e859 = floor(_e858);
                phi_3129_ = 1000000000f;
                phi_3128_ = -1i;
                loop {
                    let _e862 = phi_3129_;
                    let _e864 = phi_3128_;
                    local_17 = _e862;
                    if (_e864 <= 1i) {
                        phi_3130_ = -1i;
                        phi_3136_ = _e862;
                        loop {
                            let _e867 = phi_3130_;
                            let _e869 = phi_3136_;
                            local_55 = _e869;
                            if (_e867 <= 1i) {
                                phi_3135_ = _e869;
                                phi_3132_ = -1i;
                                loop {
                                    let _e872 = phi_3135_;
                                    let _e874 = phi_3132_;
                                    local_56 = _e872;
                                    if (_e874 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e879 = vec3<f32>(f32(_e874), f32(_e867), f32(_e864));
                                        let _e880 = (_e859 + _e879);
                                        let _e884 = (_e880 - (floor((_e880 / vec3<f32>(64f, 64f, 64f))) * vec3<f32>(64f, 64f, 64f)));
                                        let _e891 = global.member[1u];
                                        let _e899 = ((_e879 + fract((sin((vec3<f32>(dot(_e884, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e884, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e884, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e891 * 0.618f)))) * 43758.547f))) - (_e858 - _e859));
                                        phi_3135_ = min(_e872, dot(_e899, _e899));
                                        phi_3132_ = (_e874 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3130_ = (_e867 + 1i);
                                let _e1528 = local_56;
                                phi_3136_ = _e1528;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1523 = local_55;
                        phi_3129_ = _e1523;
                        phi_3128_ = (_e864 + 1i);
                    }
                }
                let _e906 = local_17;
                global_2 = vec4<f32>(clamp((_e495 + (clamp((((_e591 / _e593) * 0.5f) + 0.5f), 0f, 1f) * (1f - _e495))), 0f, 1f), _e495, ((((1f - clamp(sqrt(_e647), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e697), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e751), 0f, 1f)) * 0.125f)), ((((1f - clamp(sqrt(_e802), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e852), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e906), 0f, 1f)) * 0.125f)));
            } else {
                let _e913 = (_e334 * 4f);
                let _e914 = floor(_e913);
                phi_3029_ = 1000000000f;
                phi_3028_ = -1i;
                loop {
                    let _e917 = phi_3029_;
                    let _e919 = phi_3028_;
                    local_18 = _e917;
                    if (_e919 <= 1i) {
                        phi_3102_ = -1i;
                        phi_3108_ = _e917;
                        loop {
                            let _e922 = phi_3102_;
                            let _e924 = phi_3108_;
                            local_57 = _e924;
                            if (_e922 <= 1i) {
                                phi_3107_ = _e924;
                                phi_3104_ = -1i;
                                loop {
                                    let _e927 = phi_3107_;
                                    let _e929 = phi_3104_;
                                    local_58 = _e927;
                                    if (_e929 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e934 = vec3<f32>(f32(_e929), f32(_e922), f32(_e919));
                                        let _e935 = (_e914 + _e934);
                                        let _e939 = (_e935 - (floor((_e935 / vec3<f32>(4f, 4f, 4f))) * vec3<f32>(4f, 4f, 4f)));
                                        let _e946 = global.member[1u];
                                        let _e954 = ((_e934 + fract((sin((vec3<f32>(dot(_e939, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e939, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e939, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e946 * 0.618f)))) * 43758.547f))) - (_e913 - _e914));
                                        phi_3107_ = min(_e927, dot(_e954, _e954));
                                        phi_3104_ = (_e929 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3102_ = (_e922 + 1i);
                                let _e1539 = local_58;
                                phi_3108_ = _e1539;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1534 = local_57;
                        phi_3029_ = _e1534;
                        phi_3028_ = (_e919 + 1i);
                    }
                }
                let _e961 = local_18;
                let _e966 = (_e334 * 8f);
                let _e967 = floor(_e966);
                let _e968 = (_e966 - _e967);
                phi_3031_ = 1000000000f;
                phi_3030_ = -1i;
                loop {
                    let _e970 = phi_3031_;
                    let _e972 = phi_3030_;
                    local_19 = _e970;
                    if (_e972 <= 1i) {
                        phi_3095_ = -1i;
                        phi_3101_ = _e970;
                        loop {
                            let _e975 = phi_3095_;
                            let _e977 = phi_3101_;
                            local_59 = _e977;
                            if (_e975 <= 1i) {
                                phi_3100_ = _e977;
                                phi_3097_ = -1i;
                                loop {
                                    let _e980 = phi_3100_;
                                    let _e982 = phi_3097_;
                                    local_60 = _e980;
                                    if (_e982 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e987 = vec3<f32>(f32(_e982), f32(_e975), f32(_e972));
                                        let _e988 = (_e967 + _e987);
                                        let _e992 = (_e988 - (floor((_e988 / vec3<f32>(8f, 8f, 8f))) * vec3<f32>(8f, 8f, 8f)));
                                        let _e999 = global.member[1u];
                                        let _e1007 = ((_e987 + fract((sin((vec3<f32>(dot(_e992, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e992, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e992, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e999 * 0.618f)))) * 43758.547f))) - _e968);
                                        phi_3100_ = min(_e980, dot(_e1007, _e1007));
                                        phi_3097_ = (_e982 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3095_ = (_e975 + 1i);
                                let _e1550 = local_60;
                                phi_3101_ = _e1550;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1545 = local_59;
                        phi_3031_ = _e1545;
                        phi_3030_ = (_e972 + 1i);
                    }
                }
                let _e1014 = local_19;
                let _e1020 = (_e334 * 16f);
                let _e1021 = floor(_e1020);
                let _e1022 = (_e1020 - _e1021);
                phi_3033_ = 1000000000f;
                phi_3032_ = -1i;
                loop {
                    let _e1024 = phi_3033_;
                    let _e1026 = phi_3032_;
                    local_20 = _e1024;
                    if (_e1026 <= 1i) {
                        phi_3088_ = -1i;
                        phi_3094_ = _e1024;
                        loop {
                            let _e1029 = phi_3088_;
                            let _e1031 = phi_3094_;
                            local_61 = _e1031;
                            if (_e1029 <= 1i) {
                                phi_3093_ = _e1031;
                                phi_3090_ = -1i;
                                loop {
                                    let _e1034 = phi_3093_;
                                    let _e1036 = phi_3090_;
                                    local_62 = _e1034;
                                    if (_e1036 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1041 = vec3<f32>(f32(_e1036), f32(_e1029), f32(_e1026));
                                        let _e1042 = (_e1021 + _e1041);
                                        let _e1046 = (_e1042 - (floor((_e1042 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e1053 = global.member[1u];
                                        let _e1061 = ((_e1041 + fract((sin((vec3<f32>(dot(_e1046, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1046, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1046, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1053 * 0.618f)))) * 43758.547f))) - _e1022);
                                        phi_3093_ = min(_e1034, dot(_e1061, _e1061));
                                        phi_3090_ = (_e1036 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3088_ = (_e1029 + 1i);
                                let _e1561 = local_62;
                                phi_3094_ = _e1561;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1556 = local_61;
                        phi_3033_ = _e1556;
                        phi_3032_ = (_e1026 + 1i);
                    }
                }
                let _e1068 = local_20;
                phi_3035_ = 1000000000f;
                phi_3034_ = -1i;
                loop {
                    let _e1075 = phi_3035_;
                    let _e1077 = phi_3034_;
                    local_21 = _e1075;
                    if (_e1077 <= 1i) {
                        phi_3081_ = -1i;
                        phi_3087_ = _e1075;
                        loop {
                            let _e1080 = phi_3081_;
                            let _e1082 = phi_3087_;
                            local_63 = _e1082;
                            if (_e1080 <= 1i) {
                                phi_3086_ = _e1082;
                                phi_3083_ = -1i;
                                loop {
                                    let _e1085 = phi_3086_;
                                    let _e1087 = phi_3083_;
                                    local_64 = _e1085;
                                    if (_e1087 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1092 = vec3<f32>(f32(_e1087), f32(_e1080), f32(_e1077));
                                        let _e1093 = (_e967 + _e1092);
                                        let _e1097 = (_e1093 - (floor((_e1093 / vec3<f32>(8f, 8f, 8f))) * vec3<f32>(8f, 8f, 8f)));
                                        let _e1104 = global.member[1u];
                                        let _e1112 = ((_e1092 + fract((sin((vec3<f32>(dot(_e1097, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1097, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1097, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1104 * 0.618f)))) * 43758.547f))) - _e968);
                                        phi_3086_ = min(_e1085, dot(_e1112, _e1112));
                                        phi_3083_ = (_e1087 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3081_ = (_e1080 + 1i);
                                let _e1572 = local_64;
                                phi_3087_ = _e1572;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1567 = local_63;
                        phi_3035_ = _e1567;
                        phi_3034_ = (_e1077 + 1i);
                    }
                }
                let _e1119 = local_21;
                phi_3037_ = 1000000000f;
                phi_3036_ = -1i;
                loop {
                    let _e1125 = phi_3037_;
                    let _e1127 = phi_3036_;
                    local_22 = _e1125;
                    if (_e1127 <= 1i) {
                        phi_3074_ = -1i;
                        phi_3080_ = _e1125;
                        loop {
                            let _e1130 = phi_3074_;
                            let _e1132 = phi_3080_;
                            local_65 = _e1132;
                            if (_e1130 <= 1i) {
                                phi_3079_ = _e1132;
                                phi_3076_ = -1i;
                                loop {
                                    let _e1135 = phi_3079_;
                                    let _e1137 = phi_3076_;
                                    local_66 = _e1135;
                                    if (_e1137 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1142 = vec3<f32>(f32(_e1137), f32(_e1130), f32(_e1127));
                                        let _e1143 = (_e1021 + _e1142);
                                        let _e1147 = (_e1143 - (floor((_e1143 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e1154 = global.member[1u];
                                        let _e1162 = ((_e1142 + fract((sin((vec3<f32>(dot(_e1147, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1147, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1147, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1154 * 0.618f)))) * 43758.547f))) - _e1022);
                                        phi_3079_ = min(_e1135, dot(_e1162, _e1162));
                                        phi_3076_ = (_e1137 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3074_ = (_e1130 + 1i);
                                let _e1583 = local_66;
                                phi_3080_ = _e1583;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1578 = local_65;
                        phi_3037_ = _e1578;
                        phi_3036_ = (_e1127 + 1i);
                    }
                }
                let _e1169 = local_22;
                let _e1175 = (_e334 * 32f);
                let _e1176 = floor(_e1175);
                let _e1177 = (_e1175 - _e1176);
                phi_3039_ = 1000000000f;
                phi_3038_ = -1i;
                loop {
                    let _e1179 = phi_3039_;
                    let _e1181 = phi_3038_;
                    local_23 = _e1179;
                    if (_e1181 <= 1i) {
                        phi_3067_ = -1i;
                        phi_3073_ = _e1179;
                        loop {
                            let _e1184 = phi_3067_;
                            let _e1186 = phi_3073_;
                            local_67 = _e1186;
                            if (_e1184 <= 1i) {
                                phi_3072_ = _e1186;
                                phi_3069_ = -1i;
                                loop {
                                    let _e1189 = phi_3072_;
                                    let _e1191 = phi_3069_;
                                    local_68 = _e1189;
                                    if (_e1191 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1196 = vec3<f32>(f32(_e1191), f32(_e1184), f32(_e1181));
                                        let _e1197 = (_e1176 + _e1196);
                                        let _e1201 = (_e1197 - (floor((_e1197 / vec3<f32>(32f, 32f, 32f))) * vec3<f32>(32f, 32f, 32f)));
                                        let _e1208 = global.member[1u];
                                        let _e1216 = ((_e1196 + fract((sin((vec3<f32>(dot(_e1201, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1201, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1201, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1208 * 0.618f)))) * 43758.547f))) - _e1177);
                                        phi_3072_ = min(_e1189, dot(_e1216, _e1216));
                                        phi_3069_ = (_e1191 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3067_ = (_e1184 + 1i);
                                let _e1594 = local_68;
                                phi_3073_ = _e1594;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1589 = local_67;
                        phi_3039_ = _e1589;
                        phi_3038_ = (_e1181 + 1i);
                    }
                }
                let _e1223 = local_23;
                phi_3041_ = 1000000000f;
                phi_3040_ = -1i;
                loop {
                    let _e1230 = phi_3041_;
                    let _e1232 = phi_3040_;
                    local_24 = _e1230;
                    if (_e1232 <= 1i) {
                        phi_3060_ = -1i;
                        phi_3066_ = _e1230;
                        loop {
                            let _e1235 = phi_3060_;
                            let _e1237 = phi_3066_;
                            local_69 = _e1237;
                            if (_e1235 <= 1i) {
                                phi_3065_ = _e1237;
                                phi_3062_ = -1i;
                                loop {
                                    let _e1240 = phi_3065_;
                                    let _e1242 = phi_3062_;
                                    local_70 = _e1240;
                                    if (_e1242 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1247 = vec3<f32>(f32(_e1242), f32(_e1235), f32(_e1232));
                                        let _e1248 = (_e1021 + _e1247);
                                        let _e1252 = (_e1248 - (floor((_e1248 / vec3<f32>(16f, 16f, 16f))) * vec3<f32>(16f, 16f, 16f)));
                                        let _e1259 = global.member[1u];
                                        let _e1267 = ((_e1247 + fract((sin((vec3<f32>(dot(_e1252, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1252, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1252, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1259 * 0.618f)))) * 43758.547f))) - _e1022);
                                        phi_3065_ = min(_e1240, dot(_e1267, _e1267));
                                        phi_3062_ = (_e1242 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3060_ = (_e1235 + 1i);
                                let _e1605 = local_70;
                                phi_3066_ = _e1605;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1600 = local_69;
                        phi_3041_ = _e1600;
                        phi_3040_ = (_e1232 + 1i);
                    }
                }
                let _e1274 = local_24;
                phi_3043_ = 1000000000f;
                phi_3042_ = -1i;
                loop {
                    let _e1280 = phi_3043_;
                    let _e1282 = phi_3042_;
                    local_25 = _e1280;
                    if (_e1282 <= 1i) {
                        phi_3053_ = -1i;
                        phi_3059_ = _e1280;
                        loop {
                            let _e1285 = phi_3053_;
                            let _e1287 = phi_3059_;
                            local_71 = _e1287;
                            if (_e1285 <= 1i) {
                                phi_3058_ = _e1287;
                                phi_3055_ = -1i;
                                loop {
                                    let _e1290 = phi_3058_;
                                    let _e1292 = phi_3055_;
                                    local_72 = _e1290;
                                    if (_e1292 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1297 = vec3<f32>(f32(_e1292), f32(_e1285), f32(_e1282));
                                        let _e1298 = (_e1176 + _e1297);
                                        let _e1302 = (_e1298 - (floor((_e1298 / vec3<f32>(32f, 32f, 32f))) * vec3<f32>(32f, 32f, 32f)));
                                        let _e1309 = global.member[1u];
                                        let _e1317 = ((_e1297 + fract((sin((vec3<f32>(dot(_e1302, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1302, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1302, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1309 * 0.618f)))) * 43758.547f))) - _e1177);
                                        phi_3058_ = min(_e1290, dot(_e1317, _e1317));
                                        phi_3055_ = (_e1292 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3053_ = (_e1285 + 1i);
                                let _e1616 = local_72;
                                phi_3059_ = _e1616;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1611 = local_71;
                        phi_3043_ = _e1611;
                        phi_3042_ = (_e1282 + 1i);
                    }
                }
                let _e1324 = local_25;
                let _e1330 = (_e334 * 64f);
                let _e1331 = floor(_e1330);
                phi_3045_ = 1000000000f;
                phi_3044_ = -1i;
                loop {
                    let _e1334 = phi_3045_;
                    let _e1336 = phi_3044_;
                    local_26 = _e1334;
                    if (_e1336 <= 1i) {
                        phi_3046_ = -1i;
                        phi_3052_ = _e1334;
                        loop {
                            let _e1339 = phi_3046_;
                            let _e1341 = phi_3052_;
                            local_73 = _e1341;
                            if (_e1339 <= 1i) {
                                phi_3051_ = _e1341;
                                phi_3048_ = -1i;
                                loop {
                                    let _e1344 = phi_3051_;
                                    let _e1346 = phi_3048_;
                                    local_74 = _e1344;
                                    if (_e1346 <= 1i) {
                                        continue;
                                    } else {
                                        break;
                                    }
                                    continuing {
                                        let _e1351 = vec3<f32>(f32(_e1346), f32(_e1339), f32(_e1336));
                                        let _e1352 = (_e1331 + _e1351);
                                        let _e1356 = (_e1352 - (floor((_e1352 / vec3<f32>(64f, 64f, 64f))) * vec3<f32>(64f, 64f, 64f)));
                                        let _e1363 = global.member[1u];
                                        let _e1371 = ((_e1351 + fract((sin((vec3<f32>(dot(_e1356, vec3<f32>(127.1f, 311.7f, 74.7f)), dot(_e1356, vec3<f32>(269.5f, 183.3f, 246.1f)), dot(_e1356, vec3<f32>(113.5f, 271.9f, 124.6f))) + vec3((_e1363 * 0.618f)))) * 43758.547f))) - (_e1330 - _e1331));
                                        phi_3051_ = min(_e1344, dot(_e1371, _e1371));
                                        phi_3048_ = (_e1346 + 1i);
                                    }
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                phi_3046_ = (_e1339 + 1i);
                                let _e1627 = local_74;
                                phi_3052_ = _e1627;
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1622 = local_73;
                        phi_3045_ = _e1622;
                        phi_3044_ = (_e1336 + 1i);
                    }
                }
                let _e1378 = local_26;
                global_2 = vec4<f32>(((((1f - clamp(sqrt(_e961), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e1014), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e1068), 0f, 1f)) * 0.125f)), ((((1f - clamp(sqrt(_e1119), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e1169), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e1223), 0f, 1f)) * 0.125f)), ((((1f - clamp(sqrt(_e1274), 0f, 1f)) * 0.625f) + ((1f - clamp(sqrt(_e1324), 0f, 1f)) * 0.25f)) + ((1f - clamp(sqrt(_e1378), 0f, 1f)) * 0.125f)), 1f);
            }
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_1 = param;
    function_();
    let _e3 = global_2;
    return _e3;
}
