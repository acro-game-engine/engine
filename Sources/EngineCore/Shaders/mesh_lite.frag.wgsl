// Generated from mesh_lite.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 9f22cf94ece06824
// glsl-fnv1a64: eed610d38f5ef1b9

diagnostic(off, derivative_uniformity);

struct type_20 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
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
    member_14: array<mat4x4<f32>, 4>,
    member_15: array<mat4x4<f32>, 8>,
    member_16: vec4<f32>,
    member_17: vec4<f32>,
    member_18: vec4<f32>,
    member_19: vec4<f32>,
    member_20: vec4<f32>,
    member_21: vec4<f32>,
    member_22: vec4<f32>,
    member_23: vec4<f32>,
    member_24: vec4<f32>,
    member_25: vec4<f32>,
    member_26: array<vec4<f32>, 8>,
    member_27: array<vec4<f32>, 4>,
    member_28: array<vec4<f32>, 4>,
    member_29: vec4<f32>,
    member_30: mat4x4<f32>,
    member_31: vec4<f32>,
    member_32: vec4<f32>,
    member_33: vec4<f32>,
    member_34: vec4<f32>,
    member_35: vec4<f32>,
    member_36: vec4<f32>,
}

struct type_32 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_36 {
    member: array<vec4<f32>, 1024>,
}

struct type_40 {
    member: array<vec4<u32>, 1024>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_20;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_32;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
@group(2) @binding(11) 
var global_11: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_12: type_36;
var<private> global_13: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_14: type_36;
@group(2) @binding(5) 
var<uniform> global_15: type_36;
@group(2) @binding(6) 
var<uniform> global_16: type_40;
@group(2) @binding(7) 
var<uniform> global_17: type_40;
@group(2) @binding(12) 
var global_18: texture_2d<f32>;
var<private> global_19: vec2<f32>;
@group(2) @binding(9) 
var global_20: texture_2d<f32>;
var<private> global_21: vec4<f32>;
var<private> global_22: bool;
var<private> global_23: vec4<f32>;
@group(2) @binding(10) 
var global_24: texture_2d<f32>;
@group(2) @binding(13) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec2<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;

fn function_() {
    var local: array<f32, 9>;
    var local_1: array<vec4<i32>, 6>;
    var local_2: array<vec4<i32>, 6>;
    var local_3: array<f32, 9>;
    var local_4: array<vec3<f32>, 4>;
    var local_5: array<vec3<f32>, 4>;
    var phi_7906_: vec3<f32>;
    var phi_7689_: vec2<f32>;
    var phi_7690_: vec3<f32>;
    var phi_7859_: vec3<f32>;
    var phi_7858_: vec3<f32>;
    var phi_7854_: f32;
    var phi_3489_: bool;
    var phi_8309_: vec3<f32>;
    var phi_7860_: i32;
    var phi_5274_: bool;
    var local_6: i32;
    var local_7: i32;
    var local_8: i32;
    var phi_5422_: bool;
    var phi_5429_: bool;
    var phi_5436_: bool;
    var local_9: i32;
    var local_10: i32;
    var local_11: i32;
    var phi_7862_: f32;
    var local_12: i32;
    var local_13: i32;
    var local_14: i32;
    var phi_5566_: bool;
    var phi_5573_: bool;
    var phi_5580_: bool;
    var phi_7867_: f32;
    var phi_7880_: f32;
    var phi_7877_: vec3<f32>;
    var phi_7879_: f32;
    var phi_7876_: vec3<f32>;
    var phi_7882_: vec3<f32>;
    var phi_7881_: f32;
    var phi_8349_: f32;
    var phi_8290_: vec3<f32>;
    var phi_8151_: f32;
    var phi_8411_: f32;
    var phi_8336_: vec3<f32>;
    var phi_8335_: vec3<f32>;
    var phi_8340_: f32;
    var phi_8339_: f32;
    var phi_8424_: vec3<f32>;
    var phi_8372_: vec3<f32>;
    var phi_8371_: i32;
    var local_15: vec3<f32>;
    var phi_8375_: i32;
    var phi_8376_: i32;
    var phi_8382_: i32;
    var phi_8383_: i32;
    var phi_8404_: vec3<f32>;
    var phi_8397_: vec3<f32>;
    var phi_8389_: vec2<f32>;
    var phi_8495_: vec3<f32>;
    var phi_8462_: u32;
    var phi_8493_: vec3<f32>;
    var phi_8515_: vec3<f32>;
    var phi_8499_: vec3<f32>;
    var phi_8498_: i32;
    var local_16: vec3<f32>;
    var phi_8500_: vec3<f32>;
    var phi_8518_: vec3<f32>;
    var phi_8513_: u32;
    var phi_8559_: vec3<f32>;
    var phi_8516_: vec3<f32>;
    var phi_8514_: vec3<f32>;
    var phi_8545_: f32;
    var phi_8548_: f32;
    var phi_8549_: vec3<f32>;
    var phi_8550_: vec2<f32>;
    var local_17: vec3<f32>;
    var local_18: vec3<f32>;
    var local_19: vec3<f32>;
    var local_20: vec3<f32>;

    let _e150 = global_8.member_2;
    let _e152 = global_19;
    let _e156 = global_8.member_2[2u];
    let _e159 = global_8.member_3;
    let _e164 = global_8.member_3[2u];
    let _e166 = vec2<f32>((dot(_e150.xy, _e152) + _e156), (dot(_e159.xy, _e152) + _e164));
    let _e167 = textureSample(global_20, global_5, _e166);
    let _e168 = global_21;
    let _e171 = global_8.member;
    let _e175 = ((_e168.xyz * _e171.xyz) * _e167.xyz);
    let _e177 = global_21[3u];
    let _e180 = global_8.member[3u];
    let _e186 = global_8.member_1[0u];
    phi_7906_ = _e175;
    if (_e186 > 0.5f) {
        let _e188 = global_13;
        let _e191 = floor((_e188.xz * vec2<f32>(0.5f, 0.5f)));
        let _e195 = abs((_e191.x + _e191.y));
        phi_7906_ = (_e175 * select(0.75f, 1f, ((_e195 - (floor((_e195 / 2f)) * 2f)) < 0.5f)));
    }
    let _e204 = phi_7906_;
    let _e205 = global_9;
    let _e206 = normalize(_e205);
    let _e209 = global_8.member_6[1u];
    phi_7858_ = _e206;
    if (_e209 > 0.5f) {
        let _e211 = global_10;
        let _e212 = _e211.xyz;
        let _e215 = (_e212 - (_e206 * dot(_e206, _e212)));
        phi_7859_ = _e206;
        if (dot(_e215, _e215) > 0.000000000001f) {
            let _e218 = normalize(_e215);
            let _e221 = global_10[3u];
            let _e225 = textureSample(global_11, global_5, _e166);
            let _e228 = global_8.member_6[2u];
            if (_e228 > 0.5f) {
                if (_e228 > 1.5f) {
                    phi_7689_ = _e225.xw;
                } else {
                    phi_7689_ = _e225.xy;
                }
                let _e237 = phi_7689_;
                let _e239 = ((_e237 * 2f) - vec2<f32>(1f, 1f));
                phi_7690_ = vec3<f32>(_e239.x, _e239.y, sqrt(clamp((1f - dot(_e239, _e239)), 0f, 1f)));
            } else {
                phi_7690_ = ((_e225.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e248 = phi_7690_;
            let _e251 = global_8.member_4[2u];
            let _e253 = (_e248.xy * _e251);
            phi_7859_ = normalize((((_e218 * _e253.x) + ((cross(_e206, _e218) * select(1f, -1f, (_e221 < 0f))) * _e253.y)) + (_e206 * _e248.z)));
        }
        let _e264 = phi_7859_;
        phi_7858_ = _e264;
    }
    let _e266 = phi_7858_;
    let _e269 = global_8.member_5[3u];
    let _e270 = (_e269 > 0.5f);
    if _e270 {
        let _e273 = global_8.member_1[2u];
        phi_7854_ = clamp(_e273, 0f, 1f);
    } else {
        phi_7854_ = 0f;
    }
    let _e276 = phi_7854_;
    phi_3489_ = _e270;
    if _e270 {
        let _e277 = global_22;
        phi_3489_ = !(_e277);
    }
    let _e280 = phi_3489_;
    phi_8309_ = _e266;
    if (_e280 && (_e276 <= 0f)) {
        phi_8309_ = -(_e266);
    }
    let _e285 = phi_8309_;
    let _e287 = global.member_4;
    let _e289 = normalize(_e287.xyz);
    let _e291 = global.member_6;
    let _e292 = _e291.xyz;
    let _e293 = global_13;
    let _e294 = (_e292 - _e293);
    let _e295 = normalize(_e294);
    let _e297 = normalize((_e289 + _e295));
    let _e298 = global_22;
    let _e300 = (_e206 * select(-1f, 1f, _e298));
    let _e302 = global_23[0u];
    let _e303 = (_e302 > 0.5f);
    let _e306 = global.member_5[3u];
    phi_8349_ = 1f;
    phi_8290_ = _e204;
    if ((_e306 > 0.5f) && _e303) {
        switch bitcast<i32>(0u) {
            default: {
                let _e312 = global.member_21[0u];
                let _e313 = i32(_e312);
                let _e315 = global.member_20;
                let _e320 = global.member_20[3u];
                let _e321 = (dot(_e315.xyz, _e293) + _e320);
                phi_7860_ = 0i;
                loop {
                    let _e323 = phi_7860_;
                    local_6 = _e323;
                    local_7 = _e323;
                    local_8 = _e323;
                    local_9 = _e323;
                    local_10 = _e323;
                    local_11 = _e323;
                    local_12 = _e323;
                    local_13 = _e323;
                    local_14 = _e323;
                    let _e325 = (_e323 < (_e313 - 1i));
                    phi_5274_ = _e325;
                    if _e325 {
                        let _e328 = global.member_16[_e323];
                        phi_5274_ = (_e321 > _e328);
                    }
                    let _e331 = phi_5274_;
                    if _e331 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_7860_ = (_e323 + 1i);
                    }
                }
                let _e335 = local_6;
                let _e337 = global.member_16[_e335];
                if (_e321 > _e337) {
                    phi_7882_ = vec3<f32>(1f, 1f, 1f);
                    phi_7881_ = 1f;
                    break;
                }
                let _e341 = local_7;
                let _e343 = global.member_18[_e341];
                let _e345 = (_e293 + (_e300 * _e343));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e349 = local_8;
                        let _e351 = global.member_14[_e349];
                        let _e356 = (_e351 * vec4<f32>(_e345.x, _e345.y, _e345.z, 1f));
                        let _e358 = (_e356.x < 0f);
                        phi_5422_ = _e358;
                        if !(_e358) {
                            phi_5422_ = (_e356.x > 1f);
                        }
                        let _e362 = phi_5422_;
                        phi_5429_ = _e362;
                        if !(_e362) {
                            phi_5429_ = (_e356.y < 0f);
                        }
                        let _e367 = phi_5429_;
                        phi_5436_ = _e367;
                        if !(_e367) {
                            phi_5436_ = (_e356.y > 1f);
                        }
                        let _e372 = phi_5436_;
                        if _e372 {
                            phi_7862_ = 1f;
                            break;
                        }
                        let _e374 = local_9;
                        let _e378 = local_10;
                        let _e384 = global.member_23;
                        let _e385 = _e384.xy;
                        let _e386 = (vec2<f32>(f32((_e374 & 1i)), f32((_e378 >> bitcast<u32>(1i)))) * _e385);
                        let _e391 = local_11;
                        let _e393 = global.member_19[_e391];
                        let _e394 = (min(_e356.z, 1f) - _e393);
                        let _e399 = global.member_22;
                        let _e401 = (_e399.xy * 0.5f);
                        let _e402 = (_e386 + _e401);
                        let _e404 = ((_e386 + _e385) - _e401);
                        let _e409 = vec4<f32>(_e402.x, _e402.y, _e404.x, _e404.y);
                        let _e412 = clamp((_e386 + (_e356.xy * _e385)), _e409.xy, _e409.zw);
                        let _e417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e412.x, _e412.y, _e394).xy, _e394);
                        phi_7862_ = _e417;
                        break;
                    }
                }
                let _e419 = phi_7862_;
                local_4 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e421 = local_12;
                let _e423 = local_4[_e421];
                let _e426 = local_13;
                let _e428 = global.member_17[_e426];
                phi_7879_ = _e419;
                phi_7876_ = _e423;
                if (_e321 > _e428) {
                    let _e432 = ((_e321 - _e428) / (_e337 - _e428));
                    let _e434 = local_14;
                    let _e435 = (_e434 + 1i);
                    if (_e435 < _e313) {
                        let _e440 = global.member_18[_e435];
                        let _e442 = (_e293 + (_e300 * _e440));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e446 = global.member_14[_e435];
                                let _e451 = (_e446 * vec4<f32>(_e442.x, _e442.y, _e442.z, 1f));
                                let _e453 = (_e451.x < 0f);
                                phi_5566_ = _e453;
                                if !(_e453) {
                                    phi_5566_ = (_e451.x > 1f);
                                }
                                let _e457 = phi_5566_;
                                phi_5573_ = _e457;
                                if !(_e457) {
                                    phi_5573_ = (_e451.y < 0f);
                                }
                                let _e462 = phi_5573_;
                                phi_5580_ = _e462;
                                if !(_e462) {
                                    phi_5580_ = (_e451.y > 1f);
                                }
                                let _e467 = phi_5580_;
                                if _e467 {
                                    phi_7867_ = 1f;
                                    break;
                                }
                                let _e475 = global.member_23;
                                let _e476 = _e475.xy;
                                let _e477 = (vec2<f32>(f32((_e435 & 1i)), f32((_e435 >> bitcast<u32>(1i)))) * _e476);
                                let _e482 = global.member_19[_e435];
                                let _e483 = (min(_e451.z, 1f) - _e482);
                                let _e488 = global.member_22;
                                let _e490 = (_e488.xy * 0.5f);
                                let _e491 = (_e477 + _e490);
                                let _e493 = ((_e477 + _e476) - _e490);
                                let _e498 = vec4<f32>(_e491.x, _e491.y, _e493.x, _e493.y);
                                let _e501 = clamp((_e477 + (_e451.xy * _e476)), _e498.xy, _e498.zw);
                                let _e506 = textureSampleCompare(global_2, global_1, vec3<f32>(_e501.x, _e501.y, _e483).xy, _e483);
                                phi_7867_ = _e506;
                                break;
                            }
                        }
                        let _e508 = phi_7867_;
                        local_5 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e511 = local_5[_e435];
                        phi_7880_ = mix(_e419, _e508, _e432);
                        phi_7877_ = mix(_e423, _e511, vec3(_e432));
                    } else {
                        phi_7880_ = mix(_e419, 1f, _e432);
                        phi_7877_ = _e423;
                    }
                    let _e515 = phi_7880_;
                    let _e517 = phi_7877_;
                    phi_7879_ = _e515;
                    phi_7876_ = _e517;
                }
                let _e519 = phi_7879_;
                let _e521 = phi_7876_;
                let _e524 = global.member_22[3u];
                phi_7882_ = select(vec3<f32>(1f, 1f, 1f), _e521, vec3((_e524 > 0.5f)));
                phi_7881_ = _e519;
                break;
            }
        }
        let _e529 = phi_7882_;
        let _e531 = phi_7881_;
        phi_8349_ = _e531;
        phi_8290_ = (_e204 * _e529);
    }
    let _e534 = phi_8349_;
    let _e536 = phi_8290_;
    let _e538 = global.member_5;
    let _e542 = global.member_4[3u];
    let _e543 = (_e538.xyz * _e542);
    let _e546 = global_8.member_6[3u];
    if (_e546 > 0.5f) {
        phi_8151_ = 1f;
    } else {
        let _e550 = global_8.member_4[3u];
        let _e551 = textureSample(global_18, global_5, _e166);
        phi_8151_ = (1f + (_e550 * (_e551.x - 1f)));
    }
    let _e557 = phi_8151_;
    let _e559 = global_10[3u];
    let _e560 = abs(_e559);
    phi_8411_ = _e557;
    if (_e560 > 0f) {
        phi_8411_ = (_e557 * min(_e560, 1f));
    }
    let _e565 = phi_8411_;
    if !(_e270) {
        let _e1086 = dot(_e285, _e289);
        let _e1093 = global_8.member_1[3u];
        let _e1097 = global_8.member_1[2u];
        let _e1104 = global.member_29[0u];
        if (_e1104 > 0.5f) {
            let _e1122 = global.member_29;
            let _e1129 = ((_e1122.z * _e285.x) - (_e1122.w * _e285.z));
            let _e1133 = ((_e1122.w * _e285.x) + (_e1122.z * _e285.z));
            let _e1137 = (1.092548f * _e1129);
            local = array<f32, 9>(0.282095f, (0.488603f * _e285.y), (0.488603f * _e1133), (0.488603f * _e1129), (_e1137 * _e285.y), ((1.092548f * _e285.y) * _e1133), (0.315392f * (((3f * _e1133) * _e1133) - 1f)), (_e1137 * _e1133), (0.546274f * ((_e1129 * _e1129) - (_e285.y * _e285.y))));
            phi_8499_ = vec3<f32>(0f, 0f, 0f);
            phi_8498_ = 0i;
            loop {
                let _e1152 = phi_8499_;
                let _e1154 = phi_8498_;
                local_16 = _e1152;
                if (_e1154 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1158 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1154, 0i)), 0i);
                    let _e1161 = local[_e1154];
                    phi_8499_ = (_e1152 + (_e1158.xyz * _e1161));
                    phi_8498_ = (_e1154 + 1i);
                }
            }
            let _e1166 = local_16;
            let _e1170 = global.member_29[1u];
            phi_8500_ = (max(_e1166, vec3<f32>(0f, 0f, 0f)) * _e1170);
        } else {
            let _e1107 = global.member_9;
            let _e1110 = global.member_8;
            let _e1119 = global.member_8[3u];
            phi_8500_ = (mix(_e1107.xyz, _e1110.xyz, vec3(((_e285.y * 0.5f) + 0.5f))) * _e1119);
        }
        let _e1173 = phi_8500_;
        let _e1179 = ((_e536 * ((_e1173 * _e565) + ((_e543 * max(_e1086, 0f)) * _e534))) + ((_e543 * ((pow(max(dot(_e285, _e297), 0f), _e1093) * _e1097) * step(0f, _e1086))) * _e534));
        let _e1182 = global.member_13[3u];
        phi_8516_ = _e1179;
        if (_e1182 > 0.5f) {
            let _e1185 = global.member_11;
            let _e1190 = global.member_11[3u];
            let _e1192 = global_3;
            let _e1195 = global.member_12;
            let _e1200 = global.member_13;
            let _e1203 = clamp(floor((_e1192.xy * _e1195.xy)), vec2<f32>(0f, 0f), (_e1200.xy - vec2<f32>(1f, 1f)));
            let _e1208 = global.member_12[2u];
            let _e1212 = global.member_12[3u];
            let _e1217 = global.member_13[2u];
            let _e1222 = global.member_13[1u];
            let _e1228 = global.member_13[0u];
            let _e1232 = u32(((((clamp(floor(((log2(max((dot(_e1185.xyz, _e293) + _e1190), 0.000001f)) * _e1208) + _e1212)), 0f, (_e1217 - 1f)) * _e1222) + _e1203.y) * _e1228) + _e1203.x));
            let _e1239 = global_16.member[(_e1232 >> bitcast<u32>(2i))][(_e1232 & 3u)];
            let _e1240 = (_e1239 & 65535u);
            phi_8518_ = _e1179;
            phi_8513_ = _e1240;
            loop {
                let _e1244 = phi_8518_;
                let _e1246 = phi_8513_;
                local_20 = _e1244;
                if (_e1246 < (_e1240 + (_e1239 >> bitcast<u32>(16i)))) {
                    let _e1249 = (_e1246 / 3u);
                    let _e1256 = global_17.member[(_e1249 >> bitcast<u32>(2i))][(_e1249 & 3u)];
                    let _e1262 = ((_e1256 >> bitcast<u32>(((_e1246 - (_e1249 * 3u)) * 10u))) & 1023u);
                    let _e1265 = global_12.member[_e1262];
                    let _e1267 = (_e1265.xyz - _e293);
                    let _e1268 = dot(_e1267, _e1267);
                    let _e1270 = (_e1268 * _e1265.w);
                    let _e1273 = clamp((1f - (_e1270 * _e1270)), 0f, 1f);
                    let _e1276 = (_e1267 * inverseSqrt(max(_e1268, 0.00000001f)));
                    let _e1279 = global_14.member[_e1262];
                    let _e1282 = global_15.member[_e1262];
                    let _e1290 = clamp(((dot(-(_e1276), _e1282.xyz) * _e1279.w) + _e1282.w), 0f, 1f);
                    let _e1297 = (_e1279.xyz * ((((_e1273 * _e1273) * _e1290) * _e1290) / max(_e1268, 0.0001f)));
                    phi_8559_ = _e1297;
                    if _e303 {
                        phi_8559_ = (_e1297 * 1f);
                    }
                    let _e1300 = phi_8559_;
                    let _e1301 = dot(_e285, _e1276);
                    local_19 = (_e1244 + (((_e536 * max(_e1301, 0f)) * _e1300) + (_e1300 * ((pow(max(dot(_e285, normalize((_e1276 + _e295))), 0f), _e1093) * _e1097) * step(0f, _e1301)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1481 = local_19;
                    phi_8518_ = _e1481;
                    phi_8513_ = (_e1246 + bitcast<u32>(1i));
                }
            }
            let _e1486 = local_20;
            phi_8516_ = _e1486;
        }
        let _e1319 = phi_8516_;
        phi_8514_ = _e1319;
    } else {
        let _e567 = textureSample(global_24, global_5, _e166);
        let _e570 = global_8.member_4[0u];
        let _e573 = clamp((_e570 * _e567.z), 0f, 1f);
        let _e576 = global_8.member_4[1u];
        let _e579 = clamp((_e576 * _e567.y), 0.045f, 1f);
        let _e580 = (_e579 * _e579);
        let _e582 = (_e536 * (1f - _e573));
        let _e584 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e536, vec3(_e573));
        let _e585 = (_e276 > 0f);
        phi_8335_ = _e285;
        if _e585 {
            let _e586 = dpdx(_e293);
            let _e587 = dpdy(_e293);
            let _e588 = cross(_e586, _e587);
            phi_8336_ = _e285;
            if (dot(_e588, _e588) > 0.00000000000000000001f) {
                phi_8336_ = normalize(((normalize(_e588) * select(1f, -1f, (dot(_e588, _e295) < 0f))) + (_e285 - _e206)));
            }
            let _e600 = phi_8336_;
            phi_8335_ = _e600;
        }
        let _e602 = phi_8335_;
        let _e604 = max(dot(_e602, _e295), 0.0001f);
        let _e607 = dot(_e602, _e289);
        let _e608 = clamp(_e607, 0f, 1f);
        let _e610 = clamp(dot(_e602, _e297), 0f, 1f);
        let _e612 = clamp(dot(_e295, _e297), 0f, 1f);
        phi_8340_ = _e604;
        phi_8339_ = _e612;
        if _e585 {
            phi_8340_ = max(_e604, 0.5f);
            phi_8339_ = max(_e612, 0.5f);
        }
        let _e616 = phi_8340_;
        let _e618 = phi_8339_;
        let _e621 = (vec3<f32>(1f, 1f, 1f) - _e584);
        let _e623 = (_e584 + (_e621 * pow((1f - _e618), 5f)));
        let _e624 = (_e580 * _e580);
        let _e626 = (_e624 - 1f);
        let _e628 = (((_e610 * _e610) * _e626) + 1f);
        let _e633 = (1f - _e624);
        let _e636 = sqrt((((_e616 * _e616) * _e633) + _e624));
        let _e655 = ((((((vec3<f32>(1f, 1f, 1f) - _e623) * _e582) * clamp(dot(_e285, _e289), 0f, 1f)) + (((_e623 * ((_e624 / ((3.1415927f * _e628) * _e628)) * (0.5f / max(((_e608 * _e636) + (_e616 * sqrt((((_e608 * _e608) * _e633) + _e624)))), 0.00001f)))) * 3.1415927f) * _e608)) * _e543) * _e534);
        phi_8424_ = _e655;
        if _e585 {
            phi_8424_ = (_e655 + (((((_e582 * _e543) * _e534) * _e276) * clamp(-(_e607), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e295), _e289), 0f, 1f), 3f)))));
        }
        let _e671 = phi_8424_;
        let _e674 = global.member_29[0u];
        if (_e674 > 0.5f) {
            let _e718 = textureSample(global_6, global_7, (((vec2<f32>(_e616, _e579) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e721 = global.member_29;
            let _e728 = ((_e721.z * _e285.x) - (_e721.w * _e285.z));
            let _e732 = ((_e721.w * _e285.x) + (_e721.z * _e285.z));
            let _e736 = (1.092548f * _e728);
            local_3 = array<f32, 9>(0.282095f, (0.488603f * _e285.y), (0.488603f * _e732), (0.488603f * _e728), (_e736 * _e285.y), ((1.092548f * _e285.y) * _e732), (0.315392f * (((3f * _e732) * _e732) - 1f)), (_e736 * _e732), (0.546274f * ((_e728 * _e728) - (_e285.y * _e285.y))));
            phi_8372_ = vec3<f32>(0f, 0f, 0f);
            phi_8371_ = 0i;
            loop {
                let _e751 = phi_8372_;
                let _e753 = phi_8371_;
                local_15 = _e751;
                if (_e753 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e757 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e753, 0i)), 0i);
                    let _e760 = local_3[_e753];
                    phi_8372_ = (_e751 + (_e757.xyz * _e760));
                    phi_8371_ = (_e753 + 1i);
                }
            }
            let _e765 = local_15;
            let _e769 = global.member_29[1u];
            let _e772 = reflect(-(_e295), _e602);
            let _e789 = vec2<f32>(((atan2(((_e721.z * _e772.x) - (_e721.w * _e772.z)), -(((_e721.w * _e772.x) + (_e721.z * _e772.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e772.y, -1f, 1f)) * 0.31830987f));
            let _e790 = (_e579 * 5f);
            let _e792 = min(i32(_e790), 4i);
            local_1 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e794 = local_1[_e792];
            let _e798 = ((_e789 * vec2<f32>(_e794.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e799 = floor(_e798);
            let _e800 = (_e798 - _e799);
            let _e802 = i32(_e799.x);
            let _e804 = i32(_e799.y);
            phi_8375_ = _e802;
            if (_e802 < 0i) {
                phi_8375_ = (_e802 + _e794.z);
            }
            let _e809 = phi_8375_;
            phi_8376_ = _e809;
            if (_e809 >= _e794.z) {
                phi_8376_ = (_e809 - _e794.z);
            }
            let _e814 = phi_8376_;
            let _e815 = (_e814 + 1i);
            let _e817 = select(_e815, 0i, (_e815 == _e794.z));
            let _e821 = min((_e804 + 1i), (_e794.w - 1i));
            let _e822 = max(_e804, 0i);
            let _e823 = _e794.xy;
            let _e826 = textureLoad(global_4, (_e823 + vec2<i32>(_e814, _e822)), 0i);
            let _e830 = textureLoad(global_4, (_e823 + vec2<i32>(_e817, _e822)), 0i);
            let _e834 = textureLoad(global_4, (_e823 + vec2<i32>(_e814, _e821)), 0i);
            let _e838 = textureLoad(global_4, (_e823 + vec2<i32>(_e817, _e821)), 0i);
            let _e841 = vec3(_e800.x);
            local_2 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e849 = local_2[(_e792 + 1i)];
            let _e853 = ((_e789 * vec2<f32>(_e849.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e854 = floor(_e853);
            let _e855 = (_e853 - _e854);
            let _e857 = i32(_e854.x);
            let _e859 = i32(_e854.y);
            phi_8382_ = _e857;
            if (_e857 < 0i) {
                phi_8382_ = (_e857 + _e849.z);
            }
            let _e864 = phi_8382_;
            phi_8383_ = _e864;
            if (_e864 >= _e849.z) {
                phi_8383_ = (_e864 - _e849.z);
            }
            let _e869 = phi_8383_;
            let _e870 = (_e869 + 1i);
            let _e872 = select(_e870, 0i, (_e870 == _e849.z));
            let _e876 = min((_e859 + 1i), (_e849.w - 1i));
            let _e877 = max(_e859, 0i);
            let _e878 = _e849.xy;
            let _e881 = textureLoad(global_4, (_e878 + vec2<i32>(_e869, _e877)), 0i);
            let _e885 = textureLoad(global_4, (_e878 + vec2<i32>(_e872, _e877)), 0i);
            let _e889 = textureLoad(global_4, (_e878 + vec2<i32>(_e869, _e876)), 0i);
            let _e893 = textureLoad(global_4, (_e878 + vec2<i32>(_e872, _e876)), 0i);
            let _e896 = vec3(_e855.x);
            phi_8404_ = (mix(mix(mix(_e826.xyz, _e830.xyz, _e841), mix(_e834.xyz, _e838.xyz, _e841), vec3(_e800.y)), mix(mix(_e881.xyz, _e885.xyz, _e896), mix(_e889.xyz, _e893.xyz, _e896), vec3(_e855.y)), vec3((_e790 - f32(_e792)))) * _e769);
            phi_8397_ = (max(_e765, vec3<f32>(0f, 0f, 0f)) * _e769);
            phi_8389_ = _e718.xy;
        } else {
            let _e677 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e579) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e690 = global.member_9;
            let _e691 = _e690.xyz;
            let _e693 = global.member_8;
            let _e694 = _e693.xyz;
            let _e702 = global.member_8[3u];
            let _e703 = (mix(_e691, _e694, vec3(((_e285.y * 0.5f) + 0.5f))) * _e702);
            phi_8404_ = mix((mix(_e691, _e694, vec3(((reflect(-(_e295), _e602).y * 0.5f) + 0.5f))) * _e702), _e703, vec3(_e579));
            phi_8397_ = _e703;
            phi_8389_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e677.x * _e677.x), exp2((-9.28f * _e616))) * _e677.x) + _e677.y)) + _e677.zw);
        }
        let _e908 = phi_8404_;
        let _e910 = phi_8397_;
        let _e912 = phi_8389_;
        let _e917 = ((_e584 * _e912.x) + vec3(_e912.y));
        let _e924 = (_e671 + (((((vec3<f32>(1f, 1f, 1f) - _e917) * _e582) * _e910) + (_e917 * _e908)) * _e565));
        let _e927 = global.member_13[3u];
        phi_8515_ = _e924;
        if (_e927 > 0.5f) {
            let _e930 = global.member_11;
            let _e935 = global.member_11[3u];
            let _e937 = global_3;
            let _e940 = global.member_12;
            let _e945 = global.member_13;
            let _e948 = clamp(floor((_e937.xy * _e940.xy)), vec2<f32>(0f, 0f), (_e945.xy - vec2<f32>(1f, 1f)));
            let _e953 = global.member_12[2u];
            let _e957 = global.member_12[3u];
            let _e962 = global.member_13[2u];
            let _e967 = global.member_13[1u];
            let _e973 = global.member_13[0u];
            let _e977 = u32(((((clamp(floor(((log2(max((dot(_e930.xyz, _e293) + _e935), 0.000001f)) * _e953) + _e957)), 0f, (_e962 - 1f)) * _e967) + _e948.y) * _e973) + _e948.x));
            let _e984 = global_16.member[(_e977 >> bitcast<u32>(2i))][(_e977 & 3u)];
            let _e985 = (_e984 & 65535u);
            phi_8495_ = _e924;
            phi_8462_ = _e985;
            loop {
                let _e989 = phi_8495_;
                let _e991 = phi_8462_;
                local_18 = _e989;
                if (_e991 < (_e985 + (_e984 >> bitcast<u32>(16i)))) {
                    let _e994 = (_e991 / 3u);
                    let _e1001 = global_17.member[(_e994 >> bitcast<u32>(2i))][(_e994 & 3u)];
                    let _e1007 = ((_e1001 >> bitcast<u32>(((_e991 - (_e994 * 3u)) * 10u))) & 1023u);
                    let _e1010 = global_12.member[_e1007];
                    let _e1012 = (_e1010.xyz - _e293);
                    let _e1013 = dot(_e1012, _e1012);
                    let _e1015 = (_e1013 * _e1010.w);
                    let _e1018 = clamp((1f - (_e1015 * _e1015)), 0f, 1f);
                    let _e1021 = (_e1012 * inverseSqrt(max(_e1013, 0.00000001f)));
                    let _e1024 = global_14.member[_e1007];
                    let _e1027 = global_15.member[_e1007];
                    let _e1035 = clamp(((dot(-(_e1021), _e1027.xyz) * _e1024.w) + _e1027.w), 0f, 1f);
                    let _e1042 = (_e1024.xyz * ((((_e1018 * _e1018) * _e1035) * _e1035) / max(_e1013, 0.0001f)));
                    phi_8493_ = _e1042;
                    if _e303 {
                        phi_8493_ = (_e1042 * 1f);
                    }
                    let _e1045 = phi_8493_;
                    let _e1047 = normalize((_e1021 + _e295));
                    let _e1049 = clamp(dot(_e285, _e1021), 0f, 1f);
                    let _e1051 = clamp(dot(_e285, _e1047), 0f, 1f);
                    let _e1057 = (_e584 + (_e621 * pow((1f - clamp(dot(_e295, _e1047), 0f, 1f)), 5f)));
                    let _e1060 = (((_e1051 * _e1051) * _e626) + 1f);
                    local_17 = (_e989 + (((((vec3<f32>(1f, 1f, 1f) - _e1057) * _e582) + ((_e1057 * ((_e624 / ((3.1415927f * _e1060) * _e1060)) * (0.5f / max(((_e1049 * _e636) + (_e616 * sqrt((((_e1049 * _e1049) * _e633) + _e624)))), 0.00001f)))) * 3.1415927f)) * _e1049) * _e1045));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1469 = local_17;
                    phi_8495_ = _e1469;
                    phi_8462_ = (_e991 + bitcast<u32>(1i));
                }
            }
            let _e1474 = local_18;
            phi_8515_ = _e1474;
        }
        let _e1085 = phi_8515_;
        phi_8514_ = _e1085;
    }
    let _e1321 = phi_8514_;
    let _e1324 = global_8.member_1[1u];
    let _e1328 = global_8.member_5;
    let _e1330 = textureSample(global_25, global_5, _e166);
    let _e1333 = global_23;
    let _e1339 = -(length(_e294));
    let _e1342 = global.member_7[3u];
    let _e1348 = global.member_9[3u];
    phi_8548_ = (1f - exp((_e1339 * _e1342)));
    if (_e1348 != 0f) {
        let _e1352 = (_e1348 * (_e293 - _e292).y);
        if (abs(_e1352) < 0.0001f) {
            phi_8545_ = (1f - (0.5f * _e1352));
        } else {
            phi_8545_ = ((1f - exp(min(-(_e1352), 60f))) / _e1352);
        }
        let _e1363 = phi_8545_;
        let _e1367 = global.member_6[1u];
        let _e1370 = global.member_6[3u];
        phi_8548_ = (1f - exp(((_e1339 * (_e1342 * exp(min((-(_e1348) * (_e1367 - _e1370)), 30f)))) * _e1363)));
    }
    let _e1381 = phi_8548_;
    let _e1383 = global.member_7;
    let _e1386 = mix((mix(_e1321, _e536, vec3(_e1324)) + ((_e1328.xyz * _e1330.xyz) * (vec3<f32>(1f, 1f, 1f) + _e1333.yzw))), _e1383.xyz, vec3(_e1381));
    let _e1389 = global.member_33[3u];
    phi_8549_ = _e1386;
    if (_e1389 > 0.5f) {
        phi_8549_ = (_e1386 / (vec3<f32>(1f, 1f, 1f) + _e1386));
    }
    let _e1394 = phi_8549_;
    global_26 = vec4<f32>(_e1394.x, _e1394.y, _e1394.z, ((_e177 * _e180) * _e167.w));
    let _e1399 = global_28;
    let _e1400 = global_29;
    switch bitcast<i32>(0u) {
        default: {
            if (_e1400.w <= 0f) {
                phi_8550_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_8550_ = (((_e1400.xy / vec2(_e1400.w)) - (_e1399.xy / vec2(_e1399.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e1414 = phi_8550_;
    global_27 = _e1414;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(0) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(3) param_5: vec4<f32>, @builtin(front_facing) param_6: bool, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_13 = param_3;
    global_19 = param_4;
    global_21 = param_5;
    global_22 = param_6;
    global_23 = param_7;
    global_28 = param_8;
    global_29 = param_9;
    function_();
    let _e22 = global_26;
    let _e23 = global_27;
    return FragmentOutput(_e22, _e23);
}
