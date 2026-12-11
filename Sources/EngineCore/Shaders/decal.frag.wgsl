// Generated from decal.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 8387407cbf157675
// glsl-fnv1a64: 0c25c26eb52d7739

diagnostic(off, derivative_uniformity);

struct type_21 {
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
}

struct type_35 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
}

struct type_40 {
    member: array<vec4<u32>, 1024>,
}

struct type_44 {
    member: array<vec4<f32>, 1024>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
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
@group(2) @binding(10) 
var global_8: texture_2d<f32>;
@group(2) @binding(2) 
var<uniform> global_9: type_35;
@group(2) @binding(9) 
var global_10: texture_2d<f32>;
@group(2) @binding(6) 
var<uniform> global_11: type_40;
@group(2) @binding(7) 
var<uniform> global_12: type_40;
@group(2) @binding(3) 
var<uniform> global_13: type_44;
@group(2) @binding(4) 
var<uniform> global_14: type_44;
@group(2) @binding(5) 
var<uniform> global_15: type_44;
var<private> global_16: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec4<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<f32, 9>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var phi_5775_: vec3<f32>;
    var phi_5780_: vec3<f32>;
    var phi_5778_: vec4<f32>;
    var phi_5781_: f32;
    var phi_5785_: i32;
    var phi_2793_: bool;
    var local_13: i32;
    var local_14: i32;
    var phi_5787_: f32;
    var local_15: i32;
    var local_16: i32;
    var phi_2983_: bool;
    var phi_2990_: bool;
    var phi_2997_: bool;
    var local_17: i32;
    var local_18: i32;
    var local_19: i32;
    var local_20: f32;
    var phi_5804_: vec2<f32>;
    var phi_5802_: f32;
    var phi_5801_: f32;
    var phi_5800_: i32;
    var local_21: f32;
    var local_22: f32;
    var phi_5792_: f32;
    var phi_5789_: i32;
    var phi_5798_: f32;
    var phi_5795_: i32;
    var local_23: f32;
    var phi_5799_: f32;
    var phi_5803_: f32;
    var phi_5805_: f32;
    var local_24: i32;
    var local_25: i32;
    var local_26: bool;
    var phi_5816_: f32;
    var phi_3469_: bool;
    var phi_3476_: bool;
    var phi_3483_: bool;
    var local_27: f32;
    var phi_5834_: vec2<f32>;
    var phi_5832_: f32;
    var phi_5831_: f32;
    var phi_5830_: i32;
    var local_28: f32;
    var local_29: f32;
    var phi_5822_: f32;
    var phi_5819_: i32;
    var phi_5828_: f32;
    var phi_5825_: i32;
    var local_30: f32;
    var phi_5829_: f32;
    var phi_5833_: f32;
    var phi_5835_: f32;
    var phi_5837_: f32;
    var phi_5836_: f32;
    var phi_5838_: f32;
    var phi_5895_: f32;
    var phi_5897_: vec3<f32>;
    var phi_5896_: i32;
    var local_31: vec3<f32>;
    var phi_5900_: i32;
    var phi_5901_: i32;
    var phi_5907_: i32;
    var phi_5908_: i32;
    var phi_5929_: vec3<f32>;
    var phi_5922_: vec3<f32>;
    var phi_5914_: vec2<f32>;
    var phi_5940_: vec3<f32>;
    var phi_5938_: u32;
    var phi_4613_: bool;
    var phi_4620_: bool;
    var phi_4627_: bool;
    var phi_4634_: bool;
    var phi_6022_: vec2<f32>;
    var phi_6020_: f32;
    var phi_6019_: f32;
    var phi_6018_: i32;
    var local_32: f32;
    var local_33: f32;
    var phi_6010_: f32;
    var phi_6007_: i32;
    var phi_6016_: f32;
    var phi_6013_: i32;
    var local_34: f32;
    var phi_6017_: f32;
    var phi_6021_: f32;
    var phi_4706_: bool;
    var phi_5990_: i32;
    var phi_5989_: i32;
    var phi_5987_: f32;
    var phi_6006_: vec2<f32>;
    var phi_6004_: f32;
    var phi_6003_: f32;
    var phi_6002_: i32;
    var local_35: f32;
    var local_36: f32;
    var phi_5994_: f32;
    var phi_5991_: i32;
    var phi_6000_: f32;
    var phi_5997_: i32;
    var local_37: f32;
    var phi_6001_: f32;
    var phi_6005_: f32;
    var phi_6023_: f32;
    var phi_5939_: vec3<f32>;
    var local_38: f32;
    var local_39: f32;
    var local_40: vec3<f32>;
    var local_41: f32;
    var local_42: f32;
    var local_43: vec3<f32>;

    let _e163 = textureDimensions(global_8, 0i);
    let _e164 = vec2<i32>(_e163);
    let _e165 = global_3;
    let _e166 = _e165.xy;
    let _e167 = vec2<i32>(_e166);
    let _e168 = (_e164 - vec2<i32>(1i, 1i));
    let _e169 = clamp(_e167, vec2<i32>(0i, 0i), _e168);
    let _e170 = textureLoad(global_8, _e169, 0i);
    let _e176 = f32(_e164.x);
    let _e184 = f32(_e164.y);
    let _e189 = global_9.member_2;
    let _e191 = (_e189 * vec4<f32>(((((f32(_e169.x) + 0.5f) / _e176) * 2f) - 1f), (1f - (((f32(_e169.y) + 0.5f) / _e184) * 2f)), _e170.x, 1f));
    let _e195 = (_e191.xyz / vec3(_e191.w));
    let _e197 = global_9.member_1;
    let _e201 = vec4<f32>(_e195.x, _e195.y, _e195.z, 1f);
    let _e202 = (_e197 * _e201);
    if any((abs(_e202.xyz) > vec3<f32>(0.5f, 0.5f, 0.5f))) {
        discard;
    }
    let _e208 = clamp((_e167 + vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e168);
    let _e209 = textureLoad(global_8, _e208, 0i);
    let _e224 = (_e189 * vec4<f32>(((((f32(_e208.x) + 0.5f) / _e176) * 2f) - 1f), (1f - (((f32(_e208.y) + 0.5f) / _e184) * 2f)), _e209.x, 1f));
    let _e230 = clamp((_e167 - vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e168);
    let _e231 = textureLoad(global_8, _e230, 0i);
    let _e246 = (_e189 * vec4<f32>(((((f32(_e230.x) + 0.5f) / _e176) * 2f) - 1f), (1f - (((f32(_e230.y) + 0.5f) / _e184) * 2f)), _e231.x, 1f));
    let _e252 = clamp((_e167 + vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e168);
    let _e253 = textureLoad(global_8, _e252, 0i);
    let _e268 = (_e189 * vec4<f32>(((((f32(_e252.x) + 0.5f) / _e176) * 2f) - 1f), (1f - (((f32(_e252.y) + 0.5f) / _e184) * 2f)), _e253.x, 1f));
    let _e274 = clamp((_e167 - vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e168);
    let _e275 = textureLoad(global_8, _e274, 0i);
    let _e290 = (_e189 * vec4<f32>(((((f32(_e274.x) + 0.5f) / _e176) * 2f) - 1f), (1f - (((f32(_e274.y) + 0.5f) / _e184) * 2f)), _e275.x, 1f));
    let _e295 = ((_e224.xyz / vec3(_e224.w)) - _e195);
    let _e296 = (_e195 - (_e246.xyz / vec3(_e246.w)));
    let _e297 = ((_e268.xyz / vec3(_e268.w)) - _e195);
    let _e298 = (_e195 - (_e290.xyz / vec3(_e290.w)));
    let _e303 = select(_e296, _e295, vec3((dot(_e295, _e295) < dot(_e296, _e296))));
    let _e308 = select(_e298, _e297, vec3((dot(_e297, _e297) < dot(_e298, _e298))));
    let _e310 = global.member_6;
    let _e312 = (_e310.xyz - _e195);
    let _e313 = cross(_e303, _e308);
    if (dot(_e313, _e313) > 0.00000000000000000001f) {
        phi_5775_ = normalize(_e313);
    } else {
        phi_5775_ = normalize(_e312);
    }
    let _e319 = phi_5775_;
    phi_5780_ = _e319;
    if (dot(_e319, _e312) < 0f) {
        phi_5780_ = -(_e319);
    }
    let _e324 = phi_5780_;
    let _e325 = normalize(_e312);
    let _e331 = (_e195 + _e303);
    let _e338 = _e202.xy;
    let _e341 = (_e195 + _e308);
    let _e352 = global_9.member_4[3u];
    if (_e352 > 0.5f) {
        let _e354 = textureSampleGrad(global_10, global_5, vec2<f32>((_e202.x + 0.5f), (0.5f - _e202.y)), (((_e197 * vec4<f32>(_e331.x, _e331.y, _e331.z, 1f)).xy - _e338) * vec2<f32>(1f, -1f)), (((_e197 * vec4<f32>(_e341.x, _e341.y, _e341.z, 1f)).xy - _e338) * vec2<f32>(1f, -1f)));
        phi_5778_ = _e354;
    } else {
        phi_5778_ = vec4<f32>(1f, 1f, 1f, 1f);
    }
    let _e356 = phi_5778_;
    let _e358 = global_9.member_3;
    let _e361 = (_e358.xyz * _e356.xyz);
    let _e364 = global_9.member_3[3u];
    let _e366 = (_e364 * _e356.w);
    let _e369 = global_9.member_4[2u];
    phi_5781_ = _e366;
    if (_e369 > 0f) {
        let _e372 = global_9.member_5;
        phi_5781_ = (_e366 * clamp((dot(_e324, -(_e372.xyz)) / _e369), 0f, 1f));
    }
    let _e380 = phi_5781_;
    if (_e380 <= 0f) {
        discard;
    }
    let _e384 = global_9.member_4[1u];
    let _e385 = (_e384 * _e384);
    let _e387 = global.member_4;
    let _e389 = normalize(_e387.xyz);
    let _e391 = normalize((_e389 + _e325));
    let _e394 = global.member_5[3u];
    phi_5895_ = 1f;
    if (_e394 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e399 = global.member_21[0u];
                let _e400 = i32(_e399);
                let _e402 = global.member_20;
                let _e407 = global.member_20[3u];
                let _e408 = (dot(_e402.xyz, _e195) + _e407);
                phi_5785_ = 0i;
                loop {
                    let _e410 = phi_5785_;
                    local_13 = _e410;
                    local_14 = _e410;
                    local_15 = _e410;
                    local_16 = _e410;
                    local_17 = _e410;
                    local_18 = _e410;
                    local_19 = _e410;
                    local_24 = _e410;
                    local_25 = _e410;
                    let _e412 = (_e410 < (_e400 - 1i));
                    phi_2793_ = _e412;
                    if _e412 {
                        let _e415 = global.member_16[_e410];
                        phi_2793_ = (_e408 > _e415);
                    }
                    let _e418 = phi_2793_;
                    if _e418 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_5785_ = (_e410 + 1i);
                    }
                }
                let _e422 = local_13;
                let _e424 = global.member_16[_e422];
                if (_e408 > _e424) {
                    phi_5838_ = 1f;
                    break;
                }
                let _e426 = dot(_e324, _e389);
                let _e430 = sqrt(max((1f - (_e426 * _e426)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e434 = global.member_25[2u];
                        let _e435 = (_e434 <= 0f);
                        local_20 = _e434;
                        local_26 = _e435;
                        local_27 = _e434;
                        if _e435 {
                            let _e438 = global.member_22[2u];
                            phi_5787_ = _e438;
                            break;
                        }
                        let _e441 = global.member_14[0i];
                        let _e444 = local_14;
                        let _e446 = global.member_14[_e444];
                        let _e466 = global.member_25[3u];
                        phi_5787_ = max((_e466 * (length(vec3<f32>(_e446[0].x, _e446[1].x, _e446[2].x)) / length(vec3<f32>(_e441[0].x, _e441[1].x, _e441[2].x)))), min(_e466, 1f));
                        break;
                    }
                }
                let _e471 = phi_5787_;
                let _e474 = local_15;
                let _e476 = global.member_18[_e474];
                let _e481 = (_e195 + (_e324 * (_e476 * (1f + (_e471 * _e430)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e485 = local_16;
                        let _e487 = global.member_14[_e485];
                        let _e492 = (_e487 * vec4<f32>(_e481.x, _e481.y, _e481.z, 1f));
                        let _e494 = (_e492.x < 0f);
                        phi_2983_ = _e494;
                        if !(_e494) {
                            phi_2983_ = (_e492.x > 1f);
                        }
                        let _e498 = phi_2983_;
                        phi_2990_ = _e498;
                        if !(_e498) {
                            phi_2990_ = (_e492.y < 0f);
                        }
                        let _e503 = phi_2990_;
                        phi_2997_ = _e503;
                        if !(_e503) {
                            phi_2997_ = (_e492.y > 1f);
                        }
                        let _e508 = phi_2997_;
                        if _e508 {
                            phi_5805_ = 1f;
                            break;
                        }
                        let _e510 = local_17;
                        let _e514 = local_18;
                        let _e520 = global.member_23;
                        let _e521 = _e520.xy;
                        let _e522 = (vec2<f32>(f32((_e510 & 1i)), f32((_e514 >> bitcast<u32>(1i)))) * _e521);
                        let _e527 = local_19;
                        let _e529 = global.member_19[_e527];
                        let _e530 = (min(_e492.z, 1f) - _e529);
                        let _e533 = (_e522 + (_e492.xy * _e521));
                        let _e535 = global.member_22;
                        let _e536 = _e535.xy;
                        let _e537 = (_e536 * 0.5f);
                        let _e538 = (_e522 + _e537);
                        let _e540 = ((_e522 + _e521) - _e537);
                        let _e545 = vec4<f32>(_e538.x, _e538.y, _e540.x, _e540.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e548 = local_20;
                                let _e549 = i32(_e548);
                                if (_e549 > 0i) {
                                    let _e554 = global.member_10[3u];
                                    let _e562 = (fract((52.982918f * fract(dot((_e166 + vec2((5.588238f * _e554))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_5804_ = vec2<f32>(cos(_e562), sin(_e562));
                                    phi_5802_ = 0f;
                                    phi_5801_ = 0f;
                                    phi_5800_ = 0i;
                                    loop {
                                        let _e569 = phi_5804_;
                                        let _e571 = phi_5802_;
                                        let _e573 = phi_5801_;
                                        let _e575 = phi_5800_;
                                        local_21 = _e573;
                                        local_22 = _e571;
                                        if (_e575 < _e549) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e579 = ((f32(_e575) + 0.5f) * (1f / f32(_e549)));
                                            let _e583 = (1f - (0.5f * _e579));
                                            let _e588 = clamp((_e533 + ((_e569 * sqrt(_e579)) * (_e536 * _e471))), _e545.xy, _e545.zw);
                                            let _e593 = textureSampleCompare(global_2, global_1, vec3<f32>(_e588.x, _e588.y, _e530).xy, _e530);
                                            phi_5804_ = vec2<f32>(((_e569.x * -0.7373688f) - (_e569.y * 0.6754903f)), ((_e569.x * 0.6754903f) + (_e569.y * -0.7373688f)));
                                            phi_5802_ = (_e571 + _e583);
                                            phi_5801_ = (_e573 + (_e583 * _e593));
                                            phi_5800_ = (_e575 + 1i);
                                        }
                                    }
                                    let _e608 = local_21;
                                    let _e610 = local_22;
                                    phi_5803_ = (_e608 / _e610);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e615 = global.member_22[2u];
                                        let _e616 = i32(_e615);
                                        if (_e616 <= 0i) {
                                            let _e620 = clamp(_e533, _e545.xy, _e545.zw);
                                            let _e625 = textureSampleCompare(global_2, global_1, vec3<f32>(_e620.x, _e620.y, _e530).xy, _e530);
                                            phi_5799_ = _e625;
                                            break;
                                        }
                                        let _e627 = ((_e533 / _e536) + vec2<f32>(0.5f, 0.5f));
                                        let _e628 = floor(_e627);
                                        let _e629 = (_e627 - _e628);
                                        let _e631 = (_e616 == 1i);
                                        if _e631 {
                                            let _e632 = (_e629 * 2f);
                                            local_11[0i] = (vec2<f32>(3f, 3f) - _e632);
                                            local_11[1i] = (vec2<f32>(1f, 1f) + _e632);
                                            let _e638 = local_11[0i];
                                            local_12[0i] = (((vec2<f32>(2f, 2f) - _e629) / _e638) - vec2<f32>(1f, 1f));
                                            let _e642 = local_11[1i];
                                            local_12[1i] = ((_e629 / _e642) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e646 = (_e629 * 3f);
                                            local_11[0i] = (vec2<f32>(4f, 4f) - _e646);
                                            local_11[1i] = vec2<f32>(7f, 7f);
                                            local_11[2i] = (vec2<f32>(1f, 1f) + _e646);
                                            let _e654 = local_11[0i];
                                            local_12[0i] = (((vec2<f32>(3f, 3f) - (_e629 * 2f)) / _e654) - vec2<f32>(2f, 2f));
                                            let _e659 = local_11[1i];
                                            local_12[1i] = ((vec2<f32>(3f, 3f) + _e629) / _e659);
                                            let _e662 = local_11[2i];
                                            local_12[2i] = ((_e629 / _e662) + vec2<f32>(2f, 2f));
                                        }
                                        let _e667 = select(3i, 2i, _e631);
                                        phi_5792_ = 0f;
                                        phi_5789_ = 0i;
                                        loop {
                                            let _e669 = phi_5792_;
                                            let _e671 = phi_5789_;
                                            local_23 = _e669;
                                            if (_e671 < _e667) {
                                                phi_5798_ = _e669;
                                                phi_5795_ = 0i;
                                                loop {
                                                    let _e674 = phi_5798_;
                                                    let _e676 = phi_5795_;
                                                    local_38 = _e674;
                                                    if (_e676 < _e667) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e680 = local_12[_e676][0u];
                                                        let _e683 = local_12[_e671][1u];
                                                        let _e689 = clamp((_e536 * ((_e628 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e680, _e683))), _e545.xy, _e545.zw);
                                                        let _e692 = local_11[_e676][0u];
                                                        let _e695 = local_11[_e671][1u];
                                                        let _e701 = textureSampleCompare(global_2, global_1, vec3<f32>(_e689.x, _e689.y, _e530).xy, _e530);
                                                        phi_5798_ = (_e674 + ((_e692 * _e695) * _e701));
                                                        phi_5795_ = (_e676 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2052 = local_38;
                                                phi_5792_ = _e2052;
                                                phi_5789_ = (_e671 + 1i);
                                            }
                                        }
                                        let _e707 = local_23;
                                        phi_5799_ = (_e707 * select(0.0069444445f, 0.0625f, _e631));
                                        break;
                                    }
                                }
                                let _e710 = phi_5799_;
                                phi_5803_ = _e710;
                                break;
                            }
                        }
                        let _e712 = phi_5803_;
                        phi_5805_ = _e712;
                        break;
                    }
                }
                let _e714 = phi_5805_;
                let _e717 = local_24;
                let _e719 = global.member_17[_e717];
                phi_5836_ = _e714;
                if (_e408 > _e719) {
                    let _e723 = ((_e408 - _e719) / (_e424 - _e719));
                    let _e725 = local_25;
                    let _e726 = (_e725 + 1i);
                    if (_e726 < _e400) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e730 = local_26;
                                if _e730 {
                                    let _e733 = global.member_22[2u];
                                    phi_5816_ = _e733;
                                    break;
                                }
                                let _e736 = global.member_14[0i];
                                let _e739 = global.member_14[_e726];
                                let _e759 = global.member_25[3u];
                                phi_5816_ = max((_e759 * (length(vec3<f32>(_e739[0].x, _e739[1].x, _e739[2].x)) / length(vec3<f32>(_e736[0].x, _e736[1].x, _e736[2].x)))), min(_e759, 1f));
                                break;
                            }
                        }
                        let _e764 = phi_5816_;
                        let _e767 = global.member_18[_e726];
                        let _e772 = (_e195 + (_e324 * (_e767 * (1f + (_e764 * _e430)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e776 = global.member_14[_e726];
                                let _e781 = (_e776 * vec4<f32>(_e772.x, _e772.y, _e772.z, 1f));
                                let _e783 = (_e781.x < 0f);
                                phi_3469_ = _e783;
                                if !(_e783) {
                                    phi_3469_ = (_e781.x > 1f);
                                }
                                let _e787 = phi_3469_;
                                phi_3476_ = _e787;
                                if !(_e787) {
                                    phi_3476_ = (_e781.y < 0f);
                                }
                                let _e792 = phi_3476_;
                                phi_3483_ = _e792;
                                if !(_e792) {
                                    phi_3483_ = (_e781.y > 1f);
                                }
                                let _e797 = phi_3483_;
                                if _e797 {
                                    phi_5835_ = 1f;
                                    break;
                                }
                                let _e805 = global.member_23;
                                let _e806 = _e805.xy;
                                let _e807 = (vec2<f32>(f32((_e726 & 1i)), f32((_e726 >> bitcast<u32>(1i)))) * _e806);
                                let _e812 = global.member_19[_e726];
                                let _e813 = (min(_e781.z, 1f) - _e812);
                                let _e816 = (_e807 + (_e781.xy * _e806));
                                let _e818 = global.member_22;
                                let _e819 = _e818.xy;
                                let _e820 = (_e819 * 0.5f);
                                let _e821 = (_e807 + _e820);
                                let _e823 = ((_e807 + _e806) - _e820);
                                let _e828 = vec4<f32>(_e821.x, _e821.y, _e823.x, _e823.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e831 = local_27;
                                        let _e832 = i32(_e831);
                                        if (_e832 > 0i) {
                                            let _e837 = global.member_10[3u];
                                            let _e845 = (fract((52.982918f * fract(dot((_e166 + vec2((5.588238f * _e837))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_5834_ = vec2<f32>(cos(_e845), sin(_e845));
                                            phi_5832_ = 0f;
                                            phi_5831_ = 0f;
                                            phi_5830_ = 0i;
                                            loop {
                                                let _e852 = phi_5834_;
                                                let _e854 = phi_5832_;
                                                let _e856 = phi_5831_;
                                                let _e858 = phi_5830_;
                                                local_28 = _e856;
                                                local_29 = _e854;
                                                if (_e858 < _e832) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e862 = ((f32(_e858) + 0.5f) * (1f / f32(_e832)));
                                                    let _e866 = (1f - (0.5f * _e862));
                                                    let _e871 = clamp((_e816 + ((_e852 * sqrt(_e862)) * (_e819 * _e764))), _e828.xy, _e828.zw);
                                                    let _e876 = textureSampleCompare(global_2, global_1, vec3<f32>(_e871.x, _e871.y, _e813).xy, _e813);
                                                    phi_5834_ = vec2<f32>(((_e852.x * -0.7373688f) - (_e852.y * 0.6754903f)), ((_e852.x * 0.6754903f) + (_e852.y * -0.7373688f)));
                                                    phi_5832_ = (_e854 + _e866);
                                                    phi_5831_ = (_e856 + (_e866 * _e876));
                                                    phi_5830_ = (_e858 + 1i);
                                                }
                                            }
                                            let _e891 = local_28;
                                            let _e893 = local_29;
                                            phi_5833_ = (_e891 / _e893);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e898 = global.member_22[2u];
                                                let _e899 = i32(_e898);
                                                if (_e899 <= 0i) {
                                                    let _e903 = clamp(_e816, _e828.xy, _e828.zw);
                                                    let _e908 = textureSampleCompare(global_2, global_1, vec3<f32>(_e903.x, _e903.y, _e813).xy, _e813);
                                                    phi_5829_ = _e908;
                                                    break;
                                                }
                                                let _e910 = ((_e816 / _e819) + vec2<f32>(0.5f, 0.5f));
                                                let _e911 = floor(_e910);
                                                let _e912 = (_e910 - _e911);
                                                let _e914 = (_e899 == 1i);
                                                if _e914 {
                                                    let _e915 = (_e912 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e915);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e915);
                                                    let _e921 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e912) / _e921) - vec2<f32>(1f, 1f));
                                                    let _e925 = local_9[1i];
                                                    local_10[1i] = ((_e912 / _e925) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e929 = (_e912 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e929);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e929);
                                                    let _e937 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e912 * 2f)) / _e937) - vec2<f32>(2f, 2f));
                                                    let _e942 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e912) / _e942);
                                                    let _e945 = local_9[2i];
                                                    local_10[2i] = ((_e912 / _e945) + vec2<f32>(2f, 2f));
                                                }
                                                let _e950 = select(3i, 2i, _e914);
                                                phi_5822_ = 0f;
                                                phi_5819_ = 0i;
                                                loop {
                                                    let _e952 = phi_5822_;
                                                    let _e954 = phi_5819_;
                                                    local_30 = _e952;
                                                    if (_e954 < _e950) {
                                                        phi_5828_ = _e952;
                                                        phi_5825_ = 0i;
                                                        loop {
                                                            let _e957 = phi_5828_;
                                                            let _e959 = phi_5825_;
                                                            local_39 = _e957;
                                                            if (_e959 < _e950) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e963 = local_10[_e959][0u];
                                                                let _e966 = local_10[_e954][1u];
                                                                let _e972 = clamp((_e819 * ((_e911 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e963, _e966))), _e828.xy, _e828.zw);
                                                                let _e975 = local_9[_e959][0u];
                                                                let _e978 = local_9[_e954][1u];
                                                                let _e984 = textureSampleCompare(global_2, global_1, vec3<f32>(_e972.x, _e972.y, _e813).xy, _e813);
                                                                phi_5828_ = (_e957 + ((_e975 * _e978) * _e984));
                                                                phi_5825_ = (_e959 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2076 = local_39;
                                                        phi_5822_ = _e2076;
                                                        phi_5819_ = (_e954 + 1i);
                                                    }
                                                }
                                                let _e990 = local_30;
                                                phi_5829_ = (_e990 * select(0.0069444445f, 0.0625f, _e914));
                                                break;
                                            }
                                        }
                                        let _e993 = phi_5829_;
                                        phi_5833_ = _e993;
                                        break;
                                    }
                                }
                                let _e995 = phi_5833_;
                                phi_5835_ = _e995;
                                break;
                            }
                        }
                        let _e997 = phi_5835_;
                        phi_5837_ = mix(_e714, _e997, _e723);
                    } else {
                        phi_5837_ = mix(_e714, 1f, _e723);
                    }
                    let _e1001 = phi_5837_;
                    phi_5836_ = _e1001;
                }
                let _e1003 = phi_5836_;
                phi_5838_ = _e1003;
                break;
            }
        }
        let _e1005 = phi_5838_;
        phi_5895_ = _e1005;
    }
    let _e1007 = phi_5895_;
    let _e1009 = global.member_5;
    let _e1013 = global.member_4[3u];
    let _e1016 = max(dot(_e324, _e325), 0.0001f);
    let _e1018 = clamp(dot(_e324, _e389), 0f, 1f);
    let _e1020 = clamp(dot(_e324, _e391), 0f, 1f);
    let _e1025 = (vec3<f32>(0.96f, 0.96f, 0.96f) * pow((1f - clamp(dot(_e325, _e391), 0f, 1f)), 5f));
    let _e1027 = (_e385 * _e385);
    let _e1029 = (_e1027 - 1f);
    let _e1031 = (((_e1020 * _e1020) * _e1029) + 1f);
    let _e1036 = (1f - _e1027);
    let _e1039 = sqrt((((_e1016 * _e1016) * _e1036) + _e1027));
    let _e1060 = global.member_29[0u];
    if (_e1060 > 0.5f) {
        let _e1066 = textureSample(global_6, global_7, (((vec2<f32>(_e1016, _e384) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
        let _e1069 = global.member_29;
        let _e1076 = ((_e1069.z * _e324.x) - (_e1069.w * _e324.z));
        let _e1080 = ((_e1069.w * _e324.x) + (_e1069.z * _e324.z));
        let _e1084 = (1.092548f * _e1076);
        local_8 = array<f32, 9>(0.282095f, (0.488603f * _e324.y), (0.488603f * _e1080), (0.488603f * _e1076), (_e1084 * _e324.y), ((1.092548f * _e324.y) * _e1080), (0.315392f * (((3f * _e1080) * _e1080) - 1f)), (_e1084 * _e1080), (0.546274f * ((_e1076 * _e1076) - (_e324.y * _e324.y))));
        phi_5897_ = vec3<f32>(0f, 0f, 0f);
        phi_5896_ = 0i;
        loop {
            let _e1099 = phi_5897_;
            let _e1101 = phi_5896_;
            local_31 = _e1099;
            if (_e1101 < 9i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e1105 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e1101, 0i)), 0i);
                let _e1108 = local_8[_e1101];
                phi_5897_ = (_e1099 + (_e1105.xyz * _e1108));
                phi_5896_ = (_e1101 + 1i);
            }
        }
        let _e1113 = local_31;
        let _e1117 = global.member_29[1u];
        let _e1120 = reflect(-(_e325), _e324);
        let _e1137 = vec2<f32>(((atan2(((_e1069.z * _e1120.x) - (_e1069.w * _e1120.z)), -(((_e1069.w * _e1120.x) + (_e1069.z * _e1120.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e1120.y, -1f, 1f)) * 0.31830987f));
        let _e1138 = (_e384 * 5f);
        let _e1140 = min(i32(_e1138), 4i);
        local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
        let _e1142 = local_6[_e1140];
        let _e1146 = ((_e1137 * vec2<f32>(_e1142.zw)) - vec2<f32>(0.5f, 0.5f));
        let _e1147 = floor(_e1146);
        let _e1148 = (_e1146 - _e1147);
        let _e1150 = i32(_e1147.x);
        let _e1152 = i32(_e1147.y);
        phi_5900_ = _e1150;
        if (_e1150 < 0i) {
            phi_5900_ = (_e1150 + _e1142.z);
        }
        let _e1157 = phi_5900_;
        phi_5901_ = _e1157;
        if (_e1157 >= _e1142.z) {
            phi_5901_ = (_e1157 - _e1142.z);
        }
        let _e1162 = phi_5901_;
        let _e1163 = (_e1162 + 1i);
        let _e1165 = select(_e1163, 0i, (_e1163 == _e1142.z));
        let _e1169 = min((_e1152 + 1i), (_e1142.w - 1i));
        let _e1170 = max(_e1152, 0i);
        let _e1171 = _e1142.xy;
        let _e1174 = textureLoad(global_4, (_e1171 + vec2<i32>(_e1162, _e1170)), 0i);
        let _e1178 = textureLoad(global_4, (_e1171 + vec2<i32>(_e1165, _e1170)), 0i);
        let _e1182 = textureLoad(global_4, (_e1171 + vec2<i32>(_e1162, _e1169)), 0i);
        let _e1186 = textureLoad(global_4, (_e1171 + vec2<i32>(_e1165, _e1169)), 0i);
        let _e1189 = vec3(_e1148.x);
        local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
        let _e1197 = local_7[(_e1140 + 1i)];
        let _e1201 = ((_e1137 * vec2<f32>(_e1197.zw)) - vec2<f32>(0.5f, 0.5f));
        let _e1202 = floor(_e1201);
        let _e1203 = (_e1201 - _e1202);
        let _e1205 = i32(_e1202.x);
        let _e1207 = i32(_e1202.y);
        phi_5907_ = _e1205;
        if (_e1205 < 0i) {
            phi_5907_ = (_e1205 + _e1197.z);
        }
        let _e1212 = phi_5907_;
        phi_5908_ = _e1212;
        if (_e1212 >= _e1197.z) {
            phi_5908_ = (_e1212 - _e1197.z);
        }
        let _e1217 = phi_5908_;
        let _e1218 = (_e1217 + 1i);
        let _e1220 = select(_e1218, 0i, (_e1218 == _e1197.z));
        let _e1224 = min((_e1207 + 1i), (_e1197.w - 1i));
        let _e1225 = max(_e1207, 0i);
        let _e1226 = _e1197.xy;
        let _e1229 = textureLoad(global_4, (_e1226 + vec2<i32>(_e1217, _e1225)), 0i);
        let _e1233 = textureLoad(global_4, (_e1226 + vec2<i32>(_e1220, _e1225)), 0i);
        let _e1237 = textureLoad(global_4, (_e1226 + vec2<i32>(_e1217, _e1224)), 0i);
        let _e1241 = textureLoad(global_4, (_e1226 + vec2<i32>(_e1220, _e1224)), 0i);
        let _e1244 = vec3(_e1203.x);
        phi_5929_ = (mix(mix(mix(_e1174.xyz, _e1178.xyz, _e1189), mix(_e1182.xyz, _e1186.xyz, _e1189), vec3(_e1148.y)), mix(mix(_e1229.xyz, _e1233.xyz, _e1244), mix(_e1237.xyz, _e1241.xyz, _e1244), vec3(_e1203.y)), vec3((_e1138 - f32(_e1140)))) * _e1117);
        phi_5922_ = (max(_e1113, vec3<f32>(0f, 0f, 0f)) * _e1117);
        phi_5914_ = _e1066.xy;
    } else {
        let _e1256 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e384) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
        let _e1269 = global.member_9;
        let _e1270 = _e1269.xyz;
        let _e1272 = global.member_8;
        let _e1273 = _e1272.xyz;
        let _e1281 = global.member_8[3u];
        let _e1282 = (mix(_e1270, _e1273, vec3(((_e324.y * 0.5f) + 0.5f))) * _e1281);
        phi_5929_ = mix((mix(_e1270, _e1273, vec3(((reflect(-(_e325), _e324).y * 0.5f) + 0.5f))) * _e1281), _e1282, vec3(_e384));
        phi_5922_ = _e1282;
        phi_5914_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e1256.x * _e1256.x), exp2((-9.28f * _e1016))) * _e1256.x) + _e1256.y)) + _e1256.zw);
    }
    let _e1294 = phi_5929_;
    let _e1296 = phi_5922_;
    let _e1298 = phi_5914_;
    let _e1303 = ((vec3<f32>(0.04f, 0.04f, 0.04f) * _e1298.x) + vec3(_e1298.y));
    let _e1309 = (((((((vec3<f32>(0.96f, 0.96f, 0.96f) - _e1025) * _e361) + (((vec3<f32>(0.04f, 0.04f, 0.04f) + _e1025) * ((_e1027 / ((3.1415927f * _e1031) * _e1031)) * (0.5f / max(((_e1018 * _e1039) + (_e1016 * sqrt((((_e1018 * _e1018) * _e1036) + _e1027)))), 0.00001f)))) * 3.1415927f)) * _e1018) * (_e1009.xyz * _e1013)) * _e1007) + ((((vec3<f32>(1f, 1f, 1f) - _e1303) * _e361) * _e1296) + (_e1303 * _e1294)));
    let _e1312 = global.member_13[3u];
    phi_5939_ = _e1309;
    if (_e1312 > 0.5f) {
        let _e1315 = global.member_11;
        let _e1320 = global.member_11[3u];
        let _e1323 = global.member_12;
        let _e1328 = global.member_13;
        let _e1331 = clamp(floor((_e166 * _e1323.xy)), vec2<f32>(0f, 0f), (_e1328.xy - vec2<f32>(1f, 1f)));
        let _e1336 = global.member_12[2u];
        let _e1340 = global.member_12[3u];
        let _e1345 = global.member_13[2u];
        let _e1350 = global.member_13[1u];
        let _e1356 = global.member_13[0u];
        let _e1360 = u32(((((clamp(floor(((log2(max((dot(_e1315.xyz, _e195) + _e1320), 0.000001f)) * _e1336) + _e1340)), 0f, (_e1345 - 1f)) * _e1350) + _e1331.y) * _e1356) + _e1331.x));
        let _e1367 = global_11.member[(_e1360 >> bitcast<u32>(2i))][(_e1360 & 3u)];
        let _e1368 = (_e1367 & 65535u);
        phi_5940_ = _e1309;
        phi_5938_ = _e1368;
        loop {
            let _e1372 = phi_5940_;
            let _e1374 = phi_5938_;
            local_43 = _e1372;
            if (_e1374 < (_e1368 + (_e1367 >> bitcast<u32>(16i)))) {
                let _e1377 = (_e1374 / 3u);
                let _e1384 = global_12.member[(_e1377 >> bitcast<u32>(2i))][(_e1377 & 3u)];
                let _e1390 = ((_e1384 >> bitcast<u32>(((_e1374 - (_e1377 * 3u)) * 10u))) & 1023u);
                let _e1393 = global_13.member[_e1390];
                let _e1395 = (_e1393.xyz - _e195);
                let _e1396 = dot(_e1395, _e1395);
                let _e1398 = (_e1396 * _e1393.w);
                let _e1401 = clamp((1f - (_e1398 * _e1398)), 0f, 1f);
                let _e1404 = (_e1395 * inverseSqrt(max(_e1396, 0.00000001f)));
                let _e1407 = global_14.member[_e1390];
                let _e1410 = global_15.member[_e1390];
                let _e1418 = clamp(((dot(-(_e1404), _e1410.xyz) * _e1407.w) + _e1410.w), 0f, 1f);
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1429 = global.member_21[2u];
                        let _e1430 = u32(_e1429);
                        if (_e1390 < _e1430) {
                            let _e1434 = global.member_26[_e1390];
                            let _e1437 = global.member_15[_e1390];
                            let _e1442 = (_e1434.z * max((_e1437 * _e201).w, 0f));
                            let _e1445 = global.member_25[0u];
                            let _e1451 = global.member_25[1u];
                            let _e1454 = ((_e195 + (_e324 * (_e1442 * _e1445))) + (_e1404 * (_e1442 * _e1451)));
                            let _e1459 = (_e1437 * vec4<f32>(_e1454.x, _e1454.y, _e1454.z, 1f));
                            if (_e1459.w <= 0f) {
                                phi_6023_ = 1f;
                                break;
                            }
                            let _e1464 = (_e1459.xyz / vec3(_e1459.w));
                            let _e1466 = (_e1464.x < 0f);
                            phi_4613_ = _e1466;
                            if !(_e1466) {
                                phi_4613_ = (_e1464.x > 1f);
                            }
                            let _e1470 = phi_4613_;
                            phi_4620_ = _e1470;
                            if !(_e1470) {
                                phi_4620_ = (_e1464.y < 0f);
                            }
                            let _e1475 = phi_4620_;
                            phi_4627_ = _e1475;
                            if !(_e1475) {
                                phi_4627_ = (_e1464.y > 1f);
                            }
                            let _e1480 = phi_4627_;
                            phi_4634_ = _e1480;
                            if !(_e1480) {
                                phi_4634_ = (_e1464.z > 1f);
                            }
                            let _e1485 = phi_4634_;
                            if _e1485 {
                                phi_6023_ = 1f;
                                break;
                            }
                            let _e1488 = _e1434.xy;
                            let _e1490 = global.member_23;
                            let _e1491 = _e1490.zw;
                            let _e1494 = global.member_25[3u];
                            let _e1496 = (_e1488 + (_e1464.xy * _e1491));
                            let _e1498 = global.member_22;
                            let _e1499 = _e1498.xy;
                            let _e1500 = (_e1499 * 0.5f);
                            let _e1501 = (_e1488 + _e1500);
                            let _e1503 = ((_e1488 + _e1491) - _e1500);
                            let _e1508 = vec4<f32>(_e1501.x, _e1501.y, _e1503.x, _e1503.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1512 = global.member_25[2u];
                                    let _e1513 = i32(_e1512);
                                    if (_e1513 > 0i) {
                                        let _e1518 = global.member_10[3u];
                                        let _e1526 = (fract((52.982918f * fract(dot((_e166 + vec2((5.588238f * _e1518))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_6022_ = vec2<f32>(cos(_e1526), sin(_e1526));
                                        phi_6020_ = 0f;
                                        phi_6019_ = 0f;
                                        phi_6018_ = 0i;
                                        loop {
                                            let _e1533 = phi_6022_;
                                            let _e1535 = phi_6020_;
                                            let _e1537 = phi_6019_;
                                            let _e1539 = phi_6018_;
                                            local_32 = _e1537;
                                            local_33 = _e1535;
                                            if (_e1539 < _e1513) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1543 = ((f32(_e1539) + 0.5f) * (1f / f32(_e1513)));
                                                let _e1547 = (1f - (0.5f * _e1543));
                                                let _e1552 = clamp((_e1496 + ((_e1533 * sqrt(_e1543)) * (_e1499 * _e1494))), _e1508.xy, _e1508.zw);
                                                let _e1557 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1552.x, _e1552.y, _e1464.z).xy, _e1464.z);
                                                phi_6022_ = vec2<f32>(((_e1533.x * -0.7373688f) - (_e1533.y * 0.6754903f)), ((_e1533.x * 0.6754903f) + (_e1533.y * -0.7373688f)));
                                                phi_6020_ = (_e1535 + _e1547);
                                                phi_6019_ = (_e1537 + (_e1547 * _e1557));
                                                phi_6018_ = (_e1539 + 1i);
                                            }
                                        }
                                        let _e1572 = local_32;
                                        let _e1574 = local_33;
                                        phi_6021_ = (_e1572 / _e1574);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1579 = global.member_22[2u];
                                            let _e1580 = i32(_e1579);
                                            if (_e1580 <= 0i) {
                                                let _e1584 = clamp(_e1496, _e1508.xy, _e1508.zw);
                                                let _e1589 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1584.x, _e1584.y, _e1464.z).xy, _e1464.z);
                                                phi_6017_ = _e1589;
                                                break;
                                            }
                                            let _e1591 = ((_e1496 / _e1499) + vec2<f32>(0.5f, 0.5f));
                                            let _e1592 = floor(_e1591);
                                            let _e1593 = (_e1591 - _e1592);
                                            let _e1595 = (_e1580 == 1i);
                                            if _e1595 {
                                                let _e1596 = (_e1593 * 2f);
                                                local_2[0i] = (vec2<f32>(3f, 3f) - _e1596);
                                                local_2[1i] = (vec2<f32>(1f, 1f) + _e1596);
                                                let _e1602 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(2f, 2f) - _e1593) / _e1602) - vec2<f32>(1f, 1f));
                                                let _e1606 = local_2[1i];
                                                local_3[1i] = ((_e1593 / _e1606) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e1610 = (_e1593 * 3f);
                                                local_2[0i] = (vec2<f32>(4f, 4f) - _e1610);
                                                local_2[1i] = vec2<f32>(7f, 7f);
                                                local_2[2i] = (vec2<f32>(1f, 1f) + _e1610);
                                                let _e1618 = local_2[0i];
                                                local_3[0i] = (((vec2<f32>(3f, 3f) - (_e1593 * 2f)) / _e1618) - vec2<f32>(2f, 2f));
                                                let _e1623 = local_2[1i];
                                                local_3[1i] = ((vec2<f32>(3f, 3f) + _e1593) / _e1623);
                                                let _e1626 = local_2[2i];
                                                local_3[2i] = ((_e1593 / _e1626) + vec2<f32>(2f, 2f));
                                            }
                                            let _e1631 = select(3i, 2i, _e1595);
                                            phi_6010_ = 0f;
                                            phi_6007_ = 0i;
                                            loop {
                                                let _e1633 = phi_6010_;
                                                let _e1635 = phi_6007_;
                                                local_34 = _e1633;
                                                if (_e1635 < _e1631) {
                                                    phi_6016_ = _e1633;
                                                    phi_6013_ = 0i;
                                                    loop {
                                                        let _e1638 = phi_6016_;
                                                        let _e1640 = phi_6013_;
                                                        local_41 = _e1638;
                                                        if (_e1640 < _e1631) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e1644 = local_3[_e1640][0u];
                                                            let _e1647 = local_3[_e1635][1u];
                                                            let _e1653 = clamp((_e1499 * ((_e1592 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1644, _e1647))), _e1508.xy, _e1508.zw);
                                                            let _e1656 = local_2[_e1640][0u];
                                                            let _e1659 = local_2[_e1635][1u];
                                                            let _e1665 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1653.x, _e1653.y, _e1464.z).xy, _e1464.z);
                                                            phi_6016_ = (_e1638 + ((_e1656 * _e1659) * _e1665));
                                                            phi_6013_ = (_e1640 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2114 = local_41;
                                                    phi_6010_ = _e2114;
                                                    phi_6007_ = (_e1635 + 1i);
                                                }
                                            }
                                            let _e1671 = local_34;
                                            phi_6017_ = (_e1671 * select(0.0069444445f, 0.0625f, _e1595));
                                            break;
                                        }
                                    }
                                    let _e1674 = phi_6017_;
                                    phi_6021_ = _e1674;
                                    break;
                                }
                            }
                            let _e1676 = phi_6021_;
                            phi_6023_ = _e1676;
                            break;
                        }
                        let _e1677 = (_e1390 - _e1430);
                        let _e1680 = global.member_21[3u];
                        if (_e1677 >= u32(_e1680)) {
                            phi_6023_ = 1f;
                            break;
                        }
                        let _e1685 = global.member_27[_e1677];
                        let _e1688 = global.member_28[_e1677];
                        let _e1690 = _e1685.xyz;
                        let _e1693 = (_e1685.w * length((_e195 - _e1690)));
                        let _e1696 = global.member_25[0u];
                        let _e1702 = global.member_25[1u];
                        let _e1706 = (((_e195 + (_e324 * (_e1693 * _e1696))) + (_e1404 * (_e1693 * _e1702))) - _e1690);
                        let _e1707 = abs(_e1706);
                        let _e1710 = (_e1707.x >= _e1707.y);
                        phi_4706_ = _e1710;
                        if _e1710 {
                            phi_4706_ = (_e1707.x >= _e1707.z);
                        }
                        let _e1714 = phi_4706_;
                        if _e1714 {
                            phi_5989_ = select(1i, 0i, (_e1706.x > 0f));
                            phi_5987_ = _e1707.x;
                        } else {
                            let _e1719 = (_e1707.y >= _e1707.z);
                            if _e1719 {
                                phi_5990_ = select(3i, 2i, (_e1706.y > 0f));
                            } else {
                                phi_5990_ = select(5i, 4i, (_e1706.z > 0f));
                            }
                            let _e1727 = phi_5990_;
                            phi_5989_ = _e1727;
                            phi_5987_ = select(_e1707.z, _e1707.y, _e1719);
                        }
                        let _e1730 = phi_5989_;
                        let _e1732 = phi_5987_;
                        if (_e1732 <= 0f) {
                            phi_6023_ = 1f;
                            break;
                        }
                        local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                        let _e1735 = local_4[_e1730];
                        local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                        let _e1738 = local_5[_e1730];
                        let _e1743 = global.member_24[2u];
                        let _e1746 = (vec2<f32>(dot(_e1706, _e1735), dot(_e1706, _e1738)) / vec2((_e1732 * _e1743)));
                        let _e1750 = (_e1688.z + (_e1688.w / _e1732));
                        if (_e1750 > 1f) {
                            phi_6023_ = 1f;
                            break;
                        }
                        let _e1765 = global.member_24;
                        let _e1766 = _e1765.xy;
                        let _e1768 = (_e1688.xy + (vec2<f32>(f32((_e1730 - (i32(floor((f32(_e1730) / f32(3i)))) * 3i))), f32((_e1730 / 3i))) * _e1766));
                        let _e1778 = global.member_25[3u];
                        let _e1780 = (_e1768 + (vec2<f32>((0.5f + (0.5f * _e1746.x)), (0.5f - (0.5f * _e1746.y))) * _e1766));
                        let _e1782 = global.member_22;
                        let _e1783 = _e1782.xy;
                        let _e1784 = (_e1783 * 0.5f);
                        let _e1785 = (_e1768 + _e1784);
                        let _e1787 = ((_e1768 + _e1766) - _e1784);
                        let _e1792 = vec4<f32>(_e1785.x, _e1785.y, _e1787.x, _e1787.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1796 = global.member_25[2u];
                                let _e1797 = i32(_e1796);
                                if (_e1797 > 0i) {
                                    let _e1802 = global.member_10[3u];
                                    let _e1810 = (fract((52.982918f * fract(dot((_e166 + vec2((5.588238f * _e1802))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_6006_ = vec2<f32>(cos(_e1810), sin(_e1810));
                                    phi_6004_ = 0f;
                                    phi_6003_ = 0f;
                                    phi_6002_ = 0i;
                                    loop {
                                        let _e1817 = phi_6006_;
                                        let _e1819 = phi_6004_;
                                        let _e1821 = phi_6003_;
                                        let _e1823 = phi_6002_;
                                        local_35 = _e1821;
                                        local_36 = _e1819;
                                        if (_e1823 < _e1797) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1827 = ((f32(_e1823) + 0.5f) * (1f / f32(_e1797)));
                                            let _e1831 = (1f - (0.5f * _e1827));
                                            let _e1836 = clamp((_e1780 + ((_e1817 * sqrt(_e1827)) * (_e1783 * _e1778))), _e1792.xy, _e1792.zw);
                                            let _e1841 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1836.x, _e1836.y, _e1750).xy, _e1750);
                                            phi_6006_ = vec2<f32>(((_e1817.x * -0.7373688f) - (_e1817.y * 0.6754903f)), ((_e1817.x * 0.6754903f) + (_e1817.y * -0.7373688f)));
                                            phi_6004_ = (_e1819 + _e1831);
                                            phi_6003_ = (_e1821 + (_e1831 * _e1841));
                                            phi_6002_ = (_e1823 + 1i);
                                        }
                                    }
                                    let _e1856 = local_35;
                                    let _e1858 = local_36;
                                    phi_6005_ = (_e1856 / _e1858);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1863 = global.member_22[2u];
                                        let _e1864 = i32(_e1863);
                                        if (_e1864 <= 0i) {
                                            let _e1868 = clamp(_e1780, _e1792.xy, _e1792.zw);
                                            let _e1873 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1868.x, _e1868.y, _e1750).xy, _e1750);
                                            phi_6001_ = _e1873;
                                            break;
                                        }
                                        let _e1875 = ((_e1780 / _e1783) + vec2<f32>(0.5f, 0.5f));
                                        let _e1876 = floor(_e1875);
                                        let _e1877 = (_e1875 - _e1876);
                                        let _e1879 = (_e1864 == 1i);
                                        if _e1879 {
                                            let _e1880 = (_e1877 * 2f);
                                            local[0i] = (vec2<f32>(3f, 3f) - _e1880);
                                            local[1i] = (vec2<f32>(1f, 1f) + _e1880);
                                            let _e1886 = local[0i];
                                            local_1[0i] = (((vec2<f32>(2f, 2f) - _e1877) / _e1886) - vec2<f32>(1f, 1f));
                                            let _e1890 = local[1i];
                                            local_1[1i] = ((_e1877 / _e1890) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1894 = (_e1877 * 3f);
                                            local[0i] = (vec2<f32>(4f, 4f) - _e1894);
                                            local[1i] = vec2<f32>(7f, 7f);
                                            local[2i] = (vec2<f32>(1f, 1f) + _e1894);
                                            let _e1902 = local[0i];
                                            local_1[0i] = (((vec2<f32>(3f, 3f) - (_e1877 * 2f)) / _e1902) - vec2<f32>(2f, 2f));
                                            let _e1907 = local[1i];
                                            local_1[1i] = ((vec2<f32>(3f, 3f) + _e1877) / _e1907);
                                            let _e1910 = local[2i];
                                            local_1[2i] = ((_e1877 / _e1910) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1915 = select(3i, 2i, _e1879);
                                        phi_5994_ = 0f;
                                        phi_5991_ = 0i;
                                        loop {
                                            let _e1917 = phi_5994_;
                                            let _e1919 = phi_5991_;
                                            local_37 = _e1917;
                                            if (_e1919 < _e1915) {
                                                phi_6000_ = _e1917;
                                                phi_5997_ = 0i;
                                                loop {
                                                    let _e1922 = phi_6000_;
                                                    let _e1924 = phi_5997_;
                                                    local_42 = _e1922;
                                                    if (_e1924 < _e1915) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1928 = local_1[_e1924][0u];
                                                        let _e1931 = local_1[_e1919][1u];
                                                        let _e1937 = clamp((_e1783 * ((_e1876 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1928, _e1931))), _e1792.xy, _e1792.zw);
                                                        let _e1940 = local[_e1924][0u];
                                                        let _e1943 = local[_e1919][1u];
                                                        let _e1949 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1937.x, _e1937.y, _e1750).xy, _e1750);
                                                        phi_6000_ = (_e1922 + ((_e1940 * _e1943) * _e1949));
                                                        phi_5997_ = (_e1924 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2133 = local_42;
                                                phi_5994_ = _e2133;
                                                phi_5991_ = (_e1919 + 1i);
                                            }
                                        }
                                        let _e1955 = local_37;
                                        phi_6001_ = (_e1955 * select(0.0069444445f, 0.0625f, _e1879));
                                        break;
                                    }
                                }
                                let _e1958 = phi_6001_;
                                phi_6005_ = _e1958;
                                break;
                            }
                        }
                        let _e1960 = phi_6005_;
                        phi_6023_ = _e1960;
                        break;
                    }
                }
                let _e1962 = phi_6023_;
                let _e1965 = normalize((_e1404 + _e325));
                let _e1967 = clamp(dot(_e324, _e1404), 0f, 1f);
                let _e1969 = clamp(dot(_e324, _e1965), 0f, 1f);
                let _e1974 = (vec3<f32>(0.96f, 0.96f, 0.96f) * pow((1f - clamp(dot(_e325, _e1965), 0f, 1f)), 5f));
                let _e1978 = (((_e1969 * _e1969) * _e1029) + 1f);
                local_40 = (_e1372 + (((((vec3<f32>(0.96f, 0.96f, 0.96f) - _e1974) * _e361) + (((vec3<f32>(0.04f, 0.04f, 0.04f) + _e1974) * ((_e1027 / ((3.1415927f * _e1978) * _e1978)) * (0.5f / max(((_e1967 * _e1039) + (_e1016 * sqrt((((_e1967 * _e1967) * _e1036) + _e1027)))), 0.00001f)))) * 3.1415927f)) * _e1967) * ((_e1407.xyz * ((((_e1401 * _e1401) * _e1418) * _e1418) / max(_e1396, 0.0001f))) * _e1962)));
                continue;
            } else {
                break;
            }
            continuing {
                let _e2100 = local_40;
                phi_5940_ = _e2100;
                phi_5938_ = (_e1374 + bitcast<u32>(1i));
            }
        }
        let _e2143 = local_43;
        phi_5939_ = _e2143;
    }
    let _e2003 = phi_5939_;
    let _e2006 = global_9.member_4[0u];
    let _e2013 = global.member_7[3u];
    let _e2018 = global.member_7;
    let _e2021 = mix((_e2003 + (_e361 * _e2006)), _e2018.xyz, vec3((1f - exp((-(length(_e312)) * _e2013)))));
    global_16 = vec4<f32>(_e2021.x, _e2021.y, _e2021.z, _e380);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_3 = param;
    function_();
    let _e3 = global_16;
    return _e3;
}
