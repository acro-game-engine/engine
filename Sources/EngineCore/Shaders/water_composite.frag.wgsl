// Generated from water_composite.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7206ebe11098bcfc
// glsl-fnv1a64: 67d58a0f99bf6d2b

diagnostic(off, derivative_uniformity);

struct type_17 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_20 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: array<type_17, 4>,
    member_5: array<vec4<f32>, 64>,
}

struct type_29 {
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
}

struct type_38 {
    member: array<vec4<u32>>,
}

@group(2) @binding(2) 
var<uniform> global: type_20;
@group(0) @binding(0) 
var<uniform> global_1: type_29;
@group(1) @binding(1) 
var global_2: sampler_comparison;
@group(1) @binding(0) 
var global_3: texture_depth_2d;
var<private> global_4: vec4<f32>;
@group(2) @binding(25) 
var<storage> global_5: type_38;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(9) 
var global_8: texture_2d<f32>;
@group(2) @binding(10) 
var global_9: texture_2d<f32>;
@group(2) @binding(11) 
var global_10: texture_2d<f32>;
@group(2) @binding(12) 
var global_11: texture_2d<f32>;
var<private> global_12: vec4<f32>;

fn function_() {
    var local: array<f32, 9>;
    var local_1: array<vec3<i32>, 6>;
    var local_2: array<vec3<i32>, 6>;
    var local_3: array<vec4<i32>, 6>;
    var local_4: array<vec4<i32>, 6>;
    var local_5: array<f32, 9>;
    var local_6: array<vec2<f32>, 3>;
    var local_7: array<vec2<f32>, 3>;
    var local_8: array<vec2<f32>, 3>;
    var local_9: array<vec2<f32>, 3>;
    var phi_10515_: bool;
    var phi_10516_: bool;
    var phi_3307_: bool;
    var phi_10519_: vec2<f32>;
    var phi_10518_: i32;
    var phi_10939_: vec3<f32>;
    var phi_10938_: i32;
    var local_10: vec3<f32>;
    var local_11: vec3<f32>;
    var phi_10522_: vec3<f32>;
    var phi_10521_: vec3<f32>;
    var phi_10520_: i32;
    var local_12: vec2<f32>;
    var local_13: vec3<f32>;
    var local_14: vec3<f32>;
    var local_15: vec3<f32>;
    var local_16: vec3<f32>;
    var local_17: vec3<f32>;
    var local_18: vec3<f32>;
    var phi_10523_: vec2<f32>;
    var phi_10524_: vec3<f32>;
    var phi_5825_: bool;
    var phi_10525_: i32;
    var phi_5883_: bool;
    var local_19: i32;
    var local_20: i32;
    var phi_10527_: f32;
    var local_21: i32;
    var local_22: i32;
    var phi_6073_: bool;
    var phi_6080_: bool;
    var phi_6087_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var local_26: f32;
    var phi_10544_: vec2<f32>;
    var phi_10542_: f32;
    var phi_10541_: f32;
    var phi_10540_: i32;
    var local_27: f32;
    var local_28: f32;
    var phi_10532_: f32;
    var phi_10529_: i32;
    var phi_10538_: f32;
    var phi_10535_: i32;
    var local_29: f32;
    var phi_10539_: f32;
    var phi_10543_: f32;
    var phi_10545_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: bool;
    var phi_10556_: f32;
    var phi_6559_: bool;
    var phi_6566_: bool;
    var phi_6573_: bool;
    var local_33: f32;
    var phi_10574_: vec2<f32>;
    var phi_10572_: f32;
    var phi_10571_: f32;
    var phi_10570_: i32;
    var local_34: f32;
    var local_35: f32;
    var phi_10562_: f32;
    var phi_10559_: i32;
    var phi_10568_: f32;
    var phi_10565_: i32;
    var local_36: f32;
    var phi_10569_: f32;
    var phi_10573_: f32;
    var phi_10575_: f32;
    var phi_10577_: f32;
    var phi_10576_: f32;
    var phi_10578_: f32;
    var phi_10579_: f32;
    var phi_10580_: bool;
    var phi_10581_: vec3<f32>;
    var phi_10582_: f32;
    var phi_10583_: f32;
    var phi_10618_: bool;
    var phi_10619_: bool;
    var phi_3495_: bool;
    var phi_10620_: bool;
    var phi_10625_: f32;
    var phi_10631_: vec3<f32>;
    var phi_10621_: f32;
    var phi_10627_: vec3<f32>;
    var phi_10626_: i32;
    var local_37: vec3<f32>;
    var phi_10628_: vec3<f32>;
    var local_38: bool;
    var phi_10645_: i32;
    var phi_10646_: i32;
    var phi_10652_: i32;
    var phi_10653_: i32;
    var phi_10659_: vec3<f32>;
    var phi_10727_: vec3<f32>;
    var phi_10661_: f32;
    var phi_10660_: i32;
    var phi_10662_: f32;
    var phi_10663_: vec3<f32>;
    var phi_10664_: vec3<f32>;
    var phi_10665_: i32;
    var phi_10666_: i32;
    var phi_10672_: vec2<u32>;
    var phi_10674_: vec2<u32>;
    var phi_10677_: vec2<u32>;
    var phi_10678_: vec2<u32>;
    var phi_10679_: i32;
    var phi_10680_: i32;
    var phi_10686_: vec2<u32>;
    var phi_10688_: vec2<u32>;
    var phi_10691_: vec2<u32>;
    var phi_10692_: vec2<u32>;
    var phi_10944_: vec3<f32>;
    var phi_10943_: f32;
    var local_39: f32;
    var local_40: vec3<f32>;
    var phi_10783_: f32;
    var phi_10775_: i32;
    var phi_8757_: bool;
    var phi_8764_: bool;
    var phi_8771_: bool;
    var phi_10776_: bool;
    var phi_10777_: bool;
    var phi_8789_: bool;
    var phi_10787_: f32;
    var phi_10786_: f32;
    var phi_10785_: i32;
    var phi_10788_: bool;
    var phi_10789_: bool;
    var phi_8869_: bool;
    var local_41: f32;
    var phi_10811_: vec4<f32>;
    var phi_10801_: bool;
    var phi_10810_: vec4<f32>;
    var phi_10912_: vec3<f32>;
    var phi_10929_: f32;
    var phi_10930_: f32;
    var local_42: bool;
    var phi_10934_: vec3<f32>;
    var phi_10933_: i32;
    var local_43: vec3<f32>;
    var phi_10935_: vec3<f32>;
    var phi_10936_: f32;
    var phi_10937_: f32;
    var local_44: vec2<f32>;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var local_49: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e194 = global_4;
            let _e195 = _e194.xy;
            let _e196 = vec2<i32>(_e195);
            let _e197 = textureLoad(global_8, _e196, 0i);
            let _e198 = textureLoad(global_10, _e196, 0i);
            let _e200 = textureLoad(global_9, _e196, 0i);
            let _e202 = textureLoad(global_11, _e196, 0i);
            let _e207 = (i32(((_e202.w * 4f) + 0.5f)) - 1i);
            let _e210 = global.member_2[3u];
            let _e211 = (_e210 > 0.5f);
            if _e211 {
                phi_10515_ = (_e198.x <= 0f);
            } else {
                phi_10515_ = (_e198.x >= 1f);
            }
            let _e215 = phi_10515_;
            let _e219 = ((_e215 || (_e207 < 0i)) || (_e207 > 3i));
            phi_3307_ = _e219;
            if !(_e219) {
                if _e211 {
                    phi_10516_ = (_e200.x > _e198.x);
                } else {
                    phi_10516_ = (_e200.x < _e198.x);
                }
                let _e224 = phi_10516_;
                phi_3307_ = _e224;
            }
            let _e226 = phi_3307_;
            if _e226 {
                global_12 = _e197;
                break;
            }
            let _e230 = global.member_4[_e207].member_1;
            let _e232 = global.member_4[_e207].member_2;
            let _e234 = global.member_4[_e207].member_3;
            let _e236 = global.member_4[_e207].member_4;
            let _e238 = global.member_4[_e207].member_5;
            let _e240 = global.member_4[_e207].member_6;
            let _e242 = global.member_4[_e207].member;
            let _e246 = global.member_3;
            let _e247 = _e246.zw;
            let _e248 = ((vec2<f32>(_e196) + vec2<f32>(0.5f, 0.5f)) * _e247);
            let _e251 = ((_e248.x * 2f) - 1f);
            let _e254 = (1f - (_e248.y * 2f));
            let _e256 = global.member_1;
            let _e258 = (_e256 * vec4<f32>(_e251, _e254, _e198.x, 1f));
            let _e262 = (_e258.xyz / vec3(_e258.w));
            let _e269 = select(((_e202.xy - vec2<f32>(0.5f, 0.5f)) * 32f), vec2<f32>(0f, 0f), vec2((_e240.z < 1.5f)));
            let _e272 = global.member_3[0u];
            let _e273 = _e262.xz;
            phi_10519_ = _e273;
            phi_10518_ = 0i;
            loop {
                let _e275 = phi_10519_;
                let _e277 = phi_10518_;
                local_12 = _e275;
                if (_e277 < 4i) {
                    let _e283 = global.member_4[_e207].member[1u];
                    let _e289 = global.member_4[_e207].member[2u];
                    phi_10939_ = vec3<f32>(0f, 0f, 0f);
                    phi_10938_ = 0i;
                    loop {
                        let _e292 = phi_10939_;
                        let _e294 = phi_10938_;
                        local_10 = _e292;
                        local_11 = _e292;
                        if (_e294 < i32(_e289)) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e297 = ((i32(_e283) + _e294) * 2i);
                            let _e300 = global.member_5[_e297];
                            let _e304 = global.member_5[(_e297 + 1i)];
                            let _e306 = _e300.xy;
                            let _e313 = (((_e300.z * dot(_e306, _e275)) - (_e300.w * _e272)) + _e304.z);
                            let _e320 = (_e292.xz + ((_e306 * _e304.y) * cos(_e313)));
                            phi_10939_ = vec3<f32>(_e320.x, (_e292.y + (_e304.x * sin(_e313))), _e320.y);
                            phi_10938_ = (_e294 + 1i);
                        }
                    }
                    let _e330 = local_10;
                    local_44 = (_e273 - _e330.xz);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3067 = local_44;
                    phi_10519_ = _e3067;
                    phi_10518_ = (_e277 + 1i);
                }
            }
            let _e340 = global.member_4[_e207].member[1u];
            let _e346 = global.member_4[_e207].member[2u];
            phi_10522_ = vec3<f32>(1f, 0f, 0f);
            phi_10521_ = vec3<f32>(0f, 0f, 1f);
            phi_10520_ = 0i;
            loop {
                let _e349 = phi_10522_;
                let _e351 = phi_10521_;
                let _e353 = phi_10520_;
                local_13 = _e351;
                local_14 = _e349;
                local_15 = _e349;
                local_16 = _e351;
                local_17 = _e349;
                local_18 = _e351;
                if (_e353 < i32(_e346)) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e356 = ((i32(_e340) + _e353) * 2i);
                    let _e359 = global.member_5[_e356];
                    let _e363 = global.member_5[(_e356 + 1i)];
                    let _e367 = local_12;
                    let _e374 = (((_e359.z * dot(_e359.xy, _e367)) - (_e359.w * _e272)) + _e363.z);
                    let _e382 = ((_e363.x * _e359.z) * cos(_e374));
                    let _e383 = -(((_e363.y * _e359.z) * sin(_e374)));
                    let _e385 = (_e383 * _e359.x);
                    let _e389 = (_e385 * _e359.y);
                    phi_10522_ = (_e349 + vec3<f32>((_e385 * _e359.x), (_e382 * _e359.x), _e389));
                    phi_10521_ = (_e351 + vec3<f32>(_e389, (_e382 * _e359.y), ((_e383 * _e359.y) * _e359.y)));
                    phi_10520_ = (_e353 + 1i);
                }
            }
            let _e399 = local_13;
            let _e401 = local_14;
            let _e403 = normalize(cross(_e399, _e401));
            let _e405 = local_15;
            let _e408 = local_16;
            let _e412 = local_17;
            let _e415 = local_18;
            let _e418 = ((_e405.x * _e408.z) - (_e412.z * _e415.x));
            let _e424 = global_1.member_6;
            let _e425 = _e424.xyz;
            let _e427 = length((_e425 - _e262));
            let _e428 = -(_e427);
            switch bitcast<i32>(0u) {
                default: {
                    if (dot(_e269, _e269) < 0.000001f) {
                        let _e436 = (1f / max(_e240.x, 0.05f));
                        let _e437 = (_e273 * _e436);
                        let _e441 = (_e437 + vec2<f32>((_e272 * 0.11f), (_e272 * 0.07f)));
                        let _e442 = floor(_e441);
                        let _e443 = (_e441 - _e442);
                        let _e447 = ((_e443 * _e443) * (vec2<f32>(3f, 3f) - (_e443 * 2f)));
                        let _e454 = bitcast<vec2<u32>>((vec2<i32>(floor(_e442)) + vec2<i32>(1048576i, 1048576i)));
                        let _e460 = (((_e454.x * 1597334677u) ^ (_e454.y * 3812015801u)) * 1597334677u);
                        let _e466 = (f32(((_e460 ^ (_e460 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e471 = bitcast<vec2<u32>>((vec2<i32>(floor((_e442 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e477 = (((_e471.x * 1597334677u) ^ (_e471.y * 3812015801u)) * 1597334677u);
                        let _e483 = (f32(((_e477 ^ (_e477 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e488 = bitcast<vec2<u32>>((vec2<i32>(floor((_e442 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e494 = (((_e488.x * 1597334677u) ^ (_e488.y * 3812015801u)) * 1597334677u);
                        let _e500 = (f32(((_e494 ^ (_e494 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e505 = bitcast<vec2<u32>>((vec2<i32>(floor((_e442 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e511 = (((_e505.x * 1597334677u) ^ (_e505.y * 3812015801u)) * 1597334677u);
                        let _e524 = (((_e466 - _e483) - _e500) + (f32(((_e511 ^ (_e511 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                        let _e530 = (((_e443 * 6f) * (vec2<f32>(1f, 1f) - _e443)) * vec2<f32>(((_e483 - _e466) + (_e524 * _e447.y)), ((_e500 - _e466) + (_e524 * _e447.x))));
                        let _e541 = (((_e437 * 2.3f) + vec2<f32>((_e272 * -0.13f), (_e272 * 0.17f))) + vec2<f32>(17f, 17f));
                        let _e542 = floor(_e541);
                        let _e543 = (_e541 - _e542);
                        let _e547 = ((_e543 * _e543) * (vec2<f32>(3f, 3f) - (_e543 * 2f)));
                        let _e554 = bitcast<vec2<u32>>((vec2<i32>(floor(_e542)) + vec2<i32>(1048576i, 1048576i)));
                        let _e560 = (((_e554.x * 1597334677u) ^ (_e554.y * 3812015801u)) * 1597334677u);
                        let _e566 = (f32(((_e560 ^ (_e560 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e571 = bitcast<vec2<u32>>((vec2<i32>(floor((_e542 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e577 = (((_e571.x * 1597334677u) ^ (_e571.y * 3812015801u)) * 1597334677u);
                        let _e583 = (f32(((_e577 ^ (_e577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e588 = bitcast<vec2<u32>>((vec2<i32>(floor((_e542 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e594 = (((_e588.x * 1597334677u) ^ (_e588.y * 3812015801u)) * 1597334677u);
                        let _e600 = (f32(((_e594 ^ (_e594 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                        let _e605 = bitcast<vec2<u32>>((vec2<i32>(floor((_e542 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                        let _e611 = (((_e605.x * 1597334677u) ^ (_e605.y * 3812015801u)) * 1597334677u);
                        let _e624 = (((_e566 - _e583) - _e600) + (f32(((_e611 ^ (_e611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                        let _e630 = (((_e543 * 6f) * (vec2<f32>(1f, 1f) - _e543)) * vec2<f32>(((_e583 - _e566) + (_e624 * _e547.y)), ((_e600 - _e566) + (_e624 * _e547.x))));
                        phi_10523_ = ((((vec3<f32>(_e530.x, _e530.y, f32()).xy * _e436) + (((vec3<f32>(_e630.x, _e630.y, f32()).xy * 0.5f) * _e436) * 2.3f)) * 0.12f) * _e240.x);
                        break;
                    }
                    let _e641 = (_e272 * 0.5f);
                    let _e642 = fract(_e641);
                    let _e653 = (1f / max(_e240.x, 0.05f));
                    let _e654 = (((_e273 - ((_e269 * _e642) * 2f)) + vec2<f32>(3.1f, 1.7f)) * _e653);
                    let _e657 = vec2<f32>((_e272 * 0.11f), (_e272 * 0.07f));
                    let _e658 = (_e654 + _e657);
                    let _e659 = floor(_e658);
                    let _e660 = (_e658 - _e659);
                    let _e664 = ((_e660 * _e660) * (vec2<f32>(3f, 3f) - (_e660 * 2f)));
                    let _e671 = bitcast<vec2<u32>>((vec2<i32>(floor(_e659)) + vec2<i32>(1048576i, 1048576i)));
                    let _e677 = (((_e671.x * 1597334677u) ^ (_e671.y * 3812015801u)) * 1597334677u);
                    let _e683 = (f32(((_e677 ^ (_e677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e688 = bitcast<vec2<u32>>((vec2<i32>(floor((_e659 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e694 = (((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) * 1597334677u);
                    let _e700 = (f32(((_e694 ^ (_e694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e705 = bitcast<vec2<u32>>((vec2<i32>(floor((_e659 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e711 = (((_e705.x * 1597334677u) ^ (_e705.y * 3812015801u)) * 1597334677u);
                    let _e717 = (f32(((_e711 ^ (_e711 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e722 = bitcast<vec2<u32>>((vec2<i32>(floor((_e659 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e728 = (((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) * 1597334677u);
                    let _e741 = (((_e683 - _e700) - _e717) + (f32(((_e728 ^ (_e728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e747 = (((_e660 * 6f) * (vec2<f32>(1f, 1f) - _e660)) * vec2<f32>(((_e700 - _e683) + (_e741 * _e664.y)), ((_e717 - _e683) + (_e741 * _e664.x))));
                    let _e756 = vec2<f32>((_e272 * -0.13f), (_e272 * 0.17f));
                    let _e758 = (((_e654 * 2.3f) + _e756) + vec2<f32>(17f, 17f));
                    let _e759 = floor(_e758);
                    let _e760 = (_e758 - _e759);
                    let _e764 = ((_e760 * _e760) * (vec2<f32>(3f, 3f) - (_e760 * 2f)));
                    let _e771 = bitcast<vec2<u32>>((vec2<i32>(floor(_e759)) + vec2<i32>(1048576i, 1048576i)));
                    let _e777 = (((_e771.x * 1597334677u) ^ (_e771.y * 3812015801u)) * 1597334677u);
                    let _e783 = (f32(((_e777 ^ (_e777 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e788 = bitcast<vec2<u32>>((vec2<i32>(floor((_e759 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e794 = (((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) * 1597334677u);
                    let _e800 = (f32(((_e794 ^ (_e794 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e805 = bitcast<vec2<u32>>((vec2<i32>(floor((_e759 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e811 = (((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) * 1597334677u);
                    let _e817 = (f32(((_e811 ^ (_e811 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e822 = bitcast<vec2<u32>>((vec2<i32>(floor((_e759 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e828 = (((_e822.x * 1597334677u) ^ (_e822.y * 3812015801u)) * 1597334677u);
                    let _e841 = (((_e783 - _e800) - _e817) + (f32(((_e828 ^ (_e828 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e847 = (((_e760 * 6f) * (vec2<f32>(1f, 1f) - _e760)) * vec2<f32>(((_e800 - _e783) + (_e841 * _e764.y)), ((_e817 - _e783) + (_e841 * _e764.x))));
                    let _e861 = ((_e273 - ((_e269 * fract((_e641 + 0.5f))) * 2f)) * _e653);
                    let _e862 = (_e861 + _e657);
                    let _e863 = floor(_e862);
                    let _e864 = (_e862 - _e863);
                    let _e868 = ((_e864 * _e864) * (vec2<f32>(3f, 3f) - (_e864 * 2f)));
                    let _e875 = bitcast<vec2<u32>>((vec2<i32>(floor(_e863)) + vec2<i32>(1048576i, 1048576i)));
                    let _e881 = (((_e875.x * 1597334677u) ^ (_e875.y * 3812015801u)) * 1597334677u);
                    let _e887 = (f32(((_e881 ^ (_e881 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e892 = bitcast<vec2<u32>>((vec2<i32>(floor((_e863 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e898 = (((_e892.x * 1597334677u) ^ (_e892.y * 3812015801u)) * 1597334677u);
                    let _e904 = (f32(((_e898 ^ (_e898 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e909 = bitcast<vec2<u32>>((vec2<i32>(floor((_e863 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e915 = (((_e909.x * 1597334677u) ^ (_e909.y * 3812015801u)) * 1597334677u);
                    let _e921 = (f32(((_e915 ^ (_e915 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e926 = bitcast<vec2<u32>>((vec2<i32>(floor((_e863 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e932 = (((_e926.x * 1597334677u) ^ (_e926.y * 3812015801u)) * 1597334677u);
                    let _e945 = (((_e887 - _e904) - _e921) + (f32(((_e932 ^ (_e932 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e951 = (((_e864 * 6f) * (vec2<f32>(1f, 1f) - _e864)) * vec2<f32>(((_e904 - _e887) + (_e945 * _e868.y)), ((_e921 - _e887) + (_e945 * _e868.x))));
                    let _e959 = (((_e861 * 2.3f) + _e756) + vec2<f32>(17f, 17f));
                    let _e960 = floor(_e959);
                    let _e961 = (_e959 - _e960);
                    let _e965 = ((_e961 * _e961) * (vec2<f32>(3f, 3f) - (_e961 * 2f)));
                    let _e972 = bitcast<vec2<u32>>((vec2<i32>(floor(_e960)) + vec2<i32>(1048576i, 1048576i)));
                    let _e978 = (((_e972.x * 1597334677u) ^ (_e972.y * 3812015801u)) * 1597334677u);
                    let _e984 = (f32(((_e978 ^ (_e978 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e989 = bitcast<vec2<u32>>((vec2<i32>(floor((_e960 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e995 = (((_e989.x * 1597334677u) ^ (_e989.y * 3812015801u)) * 1597334677u);
                    let _e1001 = (f32(((_e995 ^ (_e995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e1006 = bitcast<vec2<u32>>((vec2<i32>(floor((_e960 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e1012 = (((_e1006.x * 1597334677u) ^ (_e1006.y * 3812015801u)) * 1597334677u);
                    let _e1018 = (f32(((_e1012 ^ (_e1012 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e1023 = bitcast<vec2<u32>>((vec2<i32>(floor((_e960 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                    let _e1029 = (((_e1023.x * 1597334677u) ^ (_e1023.y * 3812015801u)) * 1597334677u);
                    let _e1042 = (((_e984 - _e1001) - _e1018) + (f32(((_e1029 ^ (_e1029 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e1048 = (((_e961 * 6f) * (vec2<f32>(1f, 1f) - _e961)) * vec2<f32>(((_e1001 - _e984) + (_e1042 * _e965.y)), ((_e1018 - _e984) + (_e1042 * _e965.x))));
                    phi_10523_ = mix(((((vec3<f32>(_e747.x, _e747.y, f32()).xy * _e653) + (((vec3<f32>(_e847.x, _e847.y, f32()).xy * 0.5f) * _e653) * 2.3f)) * 0.12f) * _e240.x), ((((vec3<f32>(_e951.x, _e951.y, f32()).xy * _e653) + (((vec3<f32>(_e1048.x, _e1048.y, f32()).xy * 0.5f) * _e653) * 2.3f)) * 0.12f) * _e240.x), vec2(abs(((_e642 * 2f) - 1f))));
                    break;
                }
            }
            let _e1062 = phi_10523_;
            let _e1065 = ((_e1062 * _e238.w) * exp((_e427 * -0.016666668f)));
            let _e1073 = normalize((vec4<f32>(_e403.x, _e403.y, _e403.z, _e418).xyz + vec3<f32>(-(_e1065.x), 0f, -(_e1065.y))));
            let _e1089 = clamp(mix(_e242.w, 0.22f, clamp((_e427 * 0.0016666667f), 0f, 1f)), 0.01f, 0.5f);
            let _e1091 = global.member_2;
            let _e1092 = _e1091.xyz;
            let _e1094 = normalize((_e1092 - _e262));
            let _e1095 = dot(_e1073, _e1094);
            phi_10524_ = _e1073;
            if (_e1095 < 0f) {
                phi_10524_ = normalize((_e1073 - (_e1094 * (2f * _e1095))));
            }
            let _e1102 = phi_10524_;
            let _e1103 = dot(_e1102, _e1094);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1108 = global_1.member_5[3u];
                    let _e1109 = (_e1108 < 0.5f);
                    phi_5825_ = _e1109;
                    if !(_e1109) {
                        let _e1113 = global_1.member_21[0u];
                        phi_5825_ = (_e1113 < 0.5f);
                    }
                    let _e1116 = phi_5825_;
                    if _e1116 {
                        phi_10579_ = 1f;
                        break;
                    }
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1120 = global_1.member_21[0u];
                            let _e1121 = i32(_e1120);
                            let _e1123 = global_1.member_20;
                            let _e1128 = global_1.member_20[3u];
                            let _e1129 = (dot(_e1123.xyz, _e262) + _e1128);
                            phi_10525_ = 0i;
                            loop {
                                let _e1131 = phi_10525_;
                                local_19 = _e1131;
                                local_20 = _e1131;
                                local_21 = _e1131;
                                local_22 = _e1131;
                                local_23 = _e1131;
                                local_24 = _e1131;
                                local_25 = _e1131;
                                local_30 = _e1131;
                                local_31 = _e1131;
                                let _e1133 = (_e1131 < (_e1121 - 1i));
                                phi_5883_ = _e1133;
                                if _e1133 {
                                    let _e1136 = global_1.member_16[_e1131];
                                    phi_5883_ = (_e1129 > _e1136);
                                }
                                let _e1139 = phi_5883_;
                                if _e1139 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_10525_ = (_e1131 + 1i);
                                }
                            }
                            let _e1143 = local_19;
                            let _e1145 = global_1.member_16[_e1143];
                            if (_e1129 > _e1145) {
                                phi_10578_ = 1f;
                                break;
                            }
                            let _e1148 = global_1.member_4;
                            let _e1155 = sqrt(max((1f - (normalize(_e1148.xyz).y * normalize(_e1148.xyz).y)), 0f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1159 = global_1.member_25[2u];
                                    let _e1160 = (_e1159 <= 0f);
                                    local_26 = _e1159;
                                    local_32 = _e1160;
                                    local_33 = _e1159;
                                    if _e1160 {
                                        let _e1163 = global_1.member_22[2u];
                                        phi_10527_ = _e1163;
                                        break;
                                    }
                                    let _e1166 = global_1.member_14[0i];
                                    let _e1169 = local_20;
                                    let _e1171 = global_1.member_14[_e1169];
                                    let _e1191 = global_1.member_25[3u];
                                    phi_10527_ = max((_e1191 * (length(vec3<f32>(_e1171[0].x, _e1171[1].x, _e1171[2].x)) / length(vec3<f32>(_e1166[0].x, _e1166[1].x, _e1166[2].x)))), min(_e1191, 1f));
                                    break;
                                }
                            }
                            let _e1196 = phi_10527_;
                            let _e1199 = local_21;
                            let _e1201 = global_1.member_18[_e1199];
                            let _e1206 = (_e262 + (vec3<f32>(0f, 1f, 0f) * (_e1201 * (1f + (_e1196 * _e1155)))));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1210 = local_22;
                                    let _e1212 = global_1.member_14[_e1210];
                                    let _e1217 = (_e1212 * vec4<f32>(_e1206.x, _e1206.y, _e1206.z, 1f));
                                    let _e1219 = (_e1217.x < 0f);
                                    phi_6073_ = _e1219;
                                    if !(_e1219) {
                                        phi_6073_ = (_e1217.x > 1f);
                                    }
                                    let _e1223 = phi_6073_;
                                    phi_6080_ = _e1223;
                                    if !(_e1223) {
                                        phi_6080_ = (_e1217.y < 0f);
                                    }
                                    let _e1228 = phi_6080_;
                                    phi_6087_ = _e1228;
                                    if !(_e1228) {
                                        phi_6087_ = (_e1217.y > 1f);
                                    }
                                    let _e1233 = phi_6087_;
                                    if _e1233 {
                                        phi_10545_ = 1f;
                                        break;
                                    }
                                    let _e1235 = local_23;
                                    let _e1239 = local_24;
                                    let _e1245 = global_1.member_23;
                                    let _e1246 = _e1245.xy;
                                    let _e1247 = (vec2<f32>(f32((_e1235 & 1i)), f32((_e1239 >> bitcast<u32>(1i)))) * _e1246);
                                    let _e1252 = local_25;
                                    let _e1254 = global_1.member_19[_e1252];
                                    let _e1255 = (min(_e1217.z, 1f) - _e1254);
                                    let _e1258 = (_e1247 + (_e1217.xy * _e1246));
                                    let _e1260 = global_1.member_22;
                                    let _e1261 = _e1260.xy;
                                    let _e1262 = (_e1261 * 0.5f);
                                    let _e1263 = (_e1247 + _e1262);
                                    let _e1265 = ((_e1247 + _e1246) - _e1262);
                                    let _e1270 = vec4<f32>(_e1263.x, _e1263.y, _e1265.x, _e1265.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1273 = local_26;
                                            let _e1274 = i32(_e1273);
                                            if (_e1274 > 0i) {
                                                let _e1279 = global_1.member_10[3u];
                                                let _e1287 = (fract((52.982918f * fract(dot((_e195 + vec2((5.588238f * _e1279))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_10544_ = vec2<f32>(cos(_e1287), sin(_e1287));
                                                phi_10542_ = 0f;
                                                phi_10541_ = 0f;
                                                phi_10540_ = 0i;
                                                loop {
                                                    let _e1294 = phi_10544_;
                                                    let _e1296 = phi_10542_;
                                                    let _e1298 = phi_10541_;
                                                    let _e1300 = phi_10540_;
                                                    local_27 = _e1298;
                                                    local_28 = _e1296;
                                                    if (_e1300 < _e1274) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1304 = ((f32(_e1300) + 0.5f) * (1f / f32(_e1274)));
                                                        let _e1308 = (1f - (0.5f * _e1304));
                                                        let _e1313 = clamp((_e1258 + ((_e1294 * sqrt(_e1304)) * (_e1261 * _e1196))), _e1270.xy, _e1270.zw);
                                                        let _e1318 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1313.x, _e1313.y, _e1255).xy, _e1255);
                                                        phi_10544_ = vec2<f32>(((_e1294.x * -0.7373688f) - (_e1294.y * 0.6754903f)), ((_e1294.x * 0.6754903f) + (_e1294.y * -0.7373688f)));
                                                        phi_10542_ = (_e1296 + _e1308);
                                                        phi_10541_ = (_e1298 + (_e1308 * _e1318));
                                                        phi_10540_ = (_e1300 + 1i);
                                                    }
                                                }
                                                let _e1333 = local_27;
                                                let _e1335 = local_28;
                                                phi_10543_ = (_e1333 / _e1335);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1340 = global_1.member_22[2u];
                                                    let _e1341 = i32(_e1340);
                                                    if (_e1341 <= 0i) {
                                                        let _e1345 = clamp(_e1258, _e1270.xy, _e1270.zw);
                                                        let _e1350 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1345.x, _e1345.y, _e1255).xy, _e1255);
                                                        phi_10539_ = _e1350;
                                                        break;
                                                    }
                                                    let _e1352 = ((_e1258 / _e1261) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1353 = floor(_e1352);
                                                    let _e1354 = (_e1352 - _e1353);
                                                    let _e1356 = (_e1341 == 1i);
                                                    if _e1356 {
                                                        let _e1357 = (_e1354 * 2f);
                                                        local_8[0i] = (vec2<f32>(3f, 3f) - _e1357);
                                                        local_8[1i] = (vec2<f32>(1f, 1f) + _e1357);
                                                        let _e1363 = local_8[0i];
                                                        local_9[0i] = (((vec2<f32>(2f, 2f) - _e1354) / _e1363) - vec2<f32>(1f, 1f));
                                                        let _e1367 = local_8[1i];
                                                        local_9[1i] = ((_e1354 / _e1367) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1371 = (_e1354 * 3f);
                                                        local_8[0i] = (vec2<f32>(4f, 4f) - _e1371);
                                                        local_8[1i] = vec2<f32>(7f, 7f);
                                                        local_8[2i] = (vec2<f32>(1f, 1f) + _e1371);
                                                        let _e1379 = local_8[0i];
                                                        local_9[0i] = (((vec2<f32>(3f, 3f) - (_e1354 * 2f)) / _e1379) - vec2<f32>(2f, 2f));
                                                        let _e1384 = local_8[1i];
                                                        local_9[1i] = ((vec2<f32>(3f, 3f) + _e1354) / _e1384);
                                                        let _e1387 = local_8[2i];
                                                        local_9[2i] = ((_e1354 / _e1387) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1392 = select(3i, 2i, _e1356);
                                                    phi_10532_ = 0f;
                                                    phi_10529_ = 0i;
                                                    loop {
                                                        let _e1394 = phi_10532_;
                                                        let _e1396 = phi_10529_;
                                                        local_29 = _e1394;
                                                        if (_e1396 < _e1392) {
                                                            phi_10538_ = _e1394;
                                                            phi_10535_ = 0i;
                                                            loop {
                                                                let _e1399 = phi_10538_;
                                                                let _e1401 = phi_10535_;
                                                                local_45 = _e1399;
                                                                if (_e1401 < _e1392) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1405 = local_9[_e1401][0u];
                                                                    let _e1408 = local_9[_e1396][1u];
                                                                    let _e1414 = clamp((_e1261 * ((_e1353 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1405, _e1408))), _e1270.xy, _e1270.zw);
                                                                    let _e1417 = local_8[_e1401][0u];
                                                                    let _e1420 = local_8[_e1396][1u];
                                                                    let _e1426 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1414.x, _e1414.y, _e1255).xy, _e1255);
                                                                    phi_10538_ = (_e1399 + ((_e1417 * _e1420) * _e1426));
                                                                    phi_10535_ = (_e1401 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3108 = local_45;
                                                            phi_10532_ = _e3108;
                                                            phi_10529_ = (_e1396 + 1i);
                                                        }
                                                    }
                                                    let _e1432 = local_29;
                                                    phi_10539_ = (_e1432 * select(0.0069444445f, 0.0625f, _e1356));
                                                    break;
                                                }
                                            }
                                            let _e1435 = phi_10539_;
                                            phi_10543_ = _e1435;
                                            break;
                                        }
                                    }
                                    let _e1437 = phi_10543_;
                                    phi_10545_ = _e1437;
                                    break;
                                }
                            }
                            let _e1439 = phi_10545_;
                            let _e1442 = local_30;
                            let _e1444 = global_1.member_17[_e1442];
                            phi_10576_ = _e1439;
                            if (_e1129 > _e1444) {
                                let _e1448 = ((_e1129 - _e1444) / (_e1145 - _e1444));
                                let _e1450 = local_31;
                                let _e1451 = (_e1450 + 1i);
                                if (_e1451 < _e1121) {
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1455 = local_32;
                                            if _e1455 {
                                                let _e1458 = global_1.member_22[2u];
                                                phi_10556_ = _e1458;
                                                break;
                                            }
                                            let _e1461 = global_1.member_14[0i];
                                            let _e1464 = global_1.member_14[_e1451];
                                            let _e1484 = global_1.member_25[3u];
                                            phi_10556_ = max((_e1484 * (length(vec3<f32>(_e1464[0].x, _e1464[1].x, _e1464[2].x)) / length(vec3<f32>(_e1461[0].x, _e1461[1].x, _e1461[2].x)))), min(_e1484, 1f));
                                            break;
                                        }
                                    }
                                    let _e1489 = phi_10556_;
                                    let _e1492 = global_1.member_18[_e1451];
                                    let _e1497 = (_e262 + (vec3<f32>(0f, 1f, 0f) * (_e1492 * (1f + (_e1489 * _e1155)))));
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1501 = global_1.member_14[_e1451];
                                            let _e1506 = (_e1501 * vec4<f32>(_e1497.x, _e1497.y, _e1497.z, 1f));
                                            let _e1508 = (_e1506.x < 0f);
                                            phi_6559_ = _e1508;
                                            if !(_e1508) {
                                                phi_6559_ = (_e1506.x > 1f);
                                            }
                                            let _e1512 = phi_6559_;
                                            phi_6566_ = _e1512;
                                            if !(_e1512) {
                                                phi_6566_ = (_e1506.y < 0f);
                                            }
                                            let _e1517 = phi_6566_;
                                            phi_6573_ = _e1517;
                                            if !(_e1517) {
                                                phi_6573_ = (_e1506.y > 1f);
                                            }
                                            let _e1522 = phi_6573_;
                                            if _e1522 {
                                                phi_10575_ = 1f;
                                                break;
                                            }
                                            let _e1530 = global_1.member_23;
                                            let _e1531 = _e1530.xy;
                                            let _e1532 = (vec2<f32>(f32((_e1451 & 1i)), f32((_e1451 >> bitcast<u32>(1i)))) * _e1531);
                                            let _e1537 = global_1.member_19[_e1451];
                                            let _e1538 = (min(_e1506.z, 1f) - _e1537);
                                            let _e1541 = (_e1532 + (_e1506.xy * _e1531));
                                            let _e1543 = global_1.member_22;
                                            let _e1544 = _e1543.xy;
                                            let _e1545 = (_e1544 * 0.5f);
                                            let _e1546 = (_e1532 + _e1545);
                                            let _e1548 = ((_e1532 + _e1531) - _e1545);
                                            let _e1553 = vec4<f32>(_e1546.x, _e1546.y, _e1548.x, _e1548.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1556 = local_33;
                                                    let _e1557 = i32(_e1556);
                                                    if (_e1557 > 0i) {
                                                        let _e1562 = global_1.member_10[3u];
                                                        let _e1570 = (fract((52.982918f * fract(dot((_e195 + vec2((5.588238f * _e1562))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_10574_ = vec2<f32>(cos(_e1570), sin(_e1570));
                                                        phi_10572_ = 0f;
                                                        phi_10571_ = 0f;
                                                        phi_10570_ = 0i;
                                                        loop {
                                                            let _e1577 = phi_10574_;
                                                            let _e1579 = phi_10572_;
                                                            let _e1581 = phi_10571_;
                                                            let _e1583 = phi_10570_;
                                                            local_34 = _e1581;
                                                            local_35 = _e1579;
                                                            if (_e1583 < _e1557) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1587 = ((f32(_e1583) + 0.5f) * (1f / f32(_e1557)));
                                                                let _e1591 = (1f - (0.5f * _e1587));
                                                                let _e1596 = clamp((_e1541 + ((_e1577 * sqrt(_e1587)) * (_e1544 * _e1489))), _e1553.xy, _e1553.zw);
                                                                let _e1601 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1596.x, _e1596.y, _e1538).xy, _e1538);
                                                                phi_10574_ = vec2<f32>(((_e1577.x * -0.7373688f) - (_e1577.y * 0.6754903f)), ((_e1577.x * 0.6754903f) + (_e1577.y * -0.7373688f)));
                                                                phi_10572_ = (_e1579 + _e1591);
                                                                phi_10571_ = (_e1581 + (_e1591 * _e1601));
                                                                phi_10570_ = (_e1583 + 1i);
                                                            }
                                                        }
                                                        let _e1616 = local_34;
                                                        let _e1618 = local_35;
                                                        phi_10573_ = (_e1616 / _e1618);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e1623 = global_1.member_22[2u];
                                                            let _e1624 = i32(_e1623);
                                                            if (_e1624 <= 0i) {
                                                                let _e1628 = clamp(_e1541, _e1553.xy, _e1553.zw);
                                                                let _e1633 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1628.x, _e1628.y, _e1538).xy, _e1538);
                                                                phi_10569_ = _e1633;
                                                                break;
                                                            }
                                                            let _e1635 = ((_e1541 / _e1544) + vec2<f32>(0.5f, 0.5f));
                                                            let _e1636 = floor(_e1635);
                                                            let _e1637 = (_e1635 - _e1636);
                                                            let _e1639 = (_e1624 == 1i);
                                                            if _e1639 {
                                                                let _e1640 = (_e1637 * 2f);
                                                                local_6[0i] = (vec2<f32>(3f, 3f) - _e1640);
                                                                local_6[1i] = (vec2<f32>(1f, 1f) + _e1640);
                                                                let _e1646 = local_6[0i];
                                                                local_7[0i] = (((vec2<f32>(2f, 2f) - _e1637) / _e1646) - vec2<f32>(1f, 1f));
                                                                let _e1650 = local_6[1i];
                                                                local_7[1i] = ((_e1637 / _e1650) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e1654 = (_e1637 * 3f);
                                                                local_6[0i] = (vec2<f32>(4f, 4f) - _e1654);
                                                                local_6[1i] = vec2<f32>(7f, 7f);
                                                                local_6[2i] = (vec2<f32>(1f, 1f) + _e1654);
                                                                let _e1662 = local_6[0i];
                                                                local_7[0i] = (((vec2<f32>(3f, 3f) - (_e1637 * 2f)) / _e1662) - vec2<f32>(2f, 2f));
                                                                let _e1667 = local_6[1i];
                                                                local_7[1i] = ((vec2<f32>(3f, 3f) + _e1637) / _e1667);
                                                                let _e1670 = local_6[2i];
                                                                local_7[2i] = ((_e1637 / _e1670) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e1675 = select(3i, 2i, _e1639);
                                                            phi_10562_ = 0f;
                                                            phi_10559_ = 0i;
                                                            loop {
                                                                let _e1677 = phi_10562_;
                                                                let _e1679 = phi_10559_;
                                                                local_36 = _e1677;
                                                                if (_e1679 < _e1675) {
                                                                    phi_10568_ = _e1677;
                                                                    phi_10565_ = 0i;
                                                                    loop {
                                                                        let _e1682 = phi_10568_;
                                                                        let _e1684 = phi_10565_;
                                                                        local_46 = _e1682;
                                                                        if (_e1684 < _e1675) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e1688 = local_7[_e1684][0u];
                                                                            let _e1691 = local_7[_e1679][1u];
                                                                            let _e1697 = clamp((_e1544 * ((_e1636 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1688, _e1691))), _e1553.xy, _e1553.zw);
                                                                            let _e1700 = local_6[_e1684][0u];
                                                                            let _e1703 = local_6[_e1679][1u];
                                                                            let _e1709 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1697.x, _e1697.y, _e1538).xy, _e1538);
                                                                            phi_10568_ = (_e1682 + ((_e1700 * _e1703) * _e1709));
                                                                            phi_10565_ = (_e1684 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3132 = local_46;
                                                                    phi_10562_ = _e3132;
                                                                    phi_10559_ = (_e1679 + 1i);
                                                                }
                                                            }
                                                            let _e1715 = local_36;
                                                            phi_10569_ = (_e1715 * select(0.0069444445f, 0.0625f, _e1639));
                                                            break;
                                                        }
                                                    }
                                                    let _e1718 = phi_10569_;
                                                    phi_10573_ = _e1718;
                                                    break;
                                                }
                                            }
                                            let _e1720 = phi_10573_;
                                            phi_10575_ = _e1720;
                                            break;
                                        }
                                    }
                                    let _e1722 = phi_10575_;
                                    phi_10577_ = mix(_e1439, _e1722, _e1448);
                                } else {
                                    phi_10577_ = mix(_e1439, 1f, _e1448);
                                }
                                let _e1726 = phi_10577_;
                                phi_10576_ = _e1726;
                            }
                            let _e1728 = phi_10576_;
                            phi_10578_ = _e1728;
                            break;
                        }
                    }
                    let _e1730 = phi_10578_;
                    phi_10579_ = _e1730;
                    break;
                }
            }
            let _e1732 = phi_10579_;
            if _e211 {
                phi_10580_ = (_e200.x <= 0f);
            } else {
                phi_10580_ = (_e200.x >= 1f);
            }
            let _e1736 = phi_10580_;
            if _e1736 {
                phi_10581_ = (_e262 - (_e1094 * 1000f));
            } else {
                let _e1740 = (_e256 * vec4<f32>(_e251, _e254, _e200.x, 1f));
                phi_10581_ = (_e1740.xyz / vec3(_e1740.w));
            }
            let _e1746 = phi_10581_;
            if _e1736 {
                phi_10582_ = 1000f;
            } else {
                phi_10582_ = length((_e1746 - _e262));
            }
            let _e1750 = phi_10582_;
            if _e1736 {
                phi_10583_ = 1000f;
            } else {
                phi_10583_ = max((_e262.y - _e1746.y), 0f);
            }
            let _e1755 = phi_10583_;
            let _e1763 = textureDimensions(global_8, 0i);
            let _e1768 = (_e196 + vec2<i32>(((((_e1102.xz * _e230.w) * 0.06f) * clamp((_e1750 * 0.5f), 0f, 1f)) * vec2<f32>(vec2<i32>(_e1763)))));
            let _e1769 = textureDimensions(global_8, 0i);
            let _e1773 = textureLoad(global_9, clamp(_e1768, vec2<i32>(0i, 0i), (vec2<i32>(_e1769) - vec2<i32>(1i, 1i))), 0i);
            if _e211 {
                phi_10618_ = (_e198.x > _e1773.x);
            } else {
                phi_10618_ = (_e198.x < _e1773.x);
            }
            let _e1779 = phi_10618_;
            phi_3495_ = _e1779;
            if !(_e1779) {
                if _e211 {
                    phi_10619_ = (_e1773.x <= 0f);
                } else {
                    phi_10619_ = (_e1773.x >= 1f);
                }
                let _e1784 = phi_10619_;
                phi_3495_ = _e1784;
            }
            let _e1786 = phi_3495_;
            phi_10631_ = _e197.xyz;
            phi_10621_ = _e1750;
            if _e1786 {
                let _e1787 = textureDimensions(global_8, 0i);
                let _e1791 = textureLoad(global_8, clamp(_e1768, vec2<i32>(0i, 0i), (vec2<i32>(_e1787) - vec2<i32>(1i, 1i))), 0i);
                if _e211 {
                    phi_10620_ = (_e1773.x <= 0f);
                } else {
                    phi_10620_ = (_e1773.x >= 1f);
                }
                let _e1796 = phi_10620_;
                if !(_e1796) {
                    let _e1800 = ((vec2<f32>(_e1768) + vec2<f32>(0.5f, 0.5f)) * _e247);
                    let _e1808 = (_e256 * vec4<f32>(((_e1800.x * 2f) - 1f), (1f - (_e1800.y * 2f)), _e1773.x, 1f));
                    phi_10625_ = max(length(((_e1808.xyz / vec3(_e1808.w)) - _e262)), 0f);
                } else {
                    phi_10625_ = 1000f;
                }
                let _e1817 = phi_10625_;
                phi_10631_ = _e1791.xyz;
                phi_10621_ = _e1817;
            }
            let _e1819 = phi_10631_;
            let _e1821 = phi_10621_;
            let _e1825 = exp((-(_e234.xyz) * _e1821));
            let _e1828 = global_1.member_4;
            let _e1830 = normalize(_e1828.xyz);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1834 = global_1.member_29[0u];
                    let _e1835 = (_e1834 > 0.5f);
                    local_38 = _e1835;
                    local_42 = _e1835;
                    if _e1835 {
                        local_5 = array<f32, 9>(0.282095f, 0.488603f, 0f, 0f, 0f, 0f, -0.315392f, 0f, -0.546274f);
                        phi_10627_ = vec3<f32>(0f, 0f, 0f);
                        phi_10626_ = 0i;
                        loop {
                            let _e1837 = phi_10627_;
                            let _e1839 = phi_10626_;
                            local_37 = _e1837;
                            if (_e1839 < 9i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e1843 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e1839, 0i)), 0i);
                                let _e1846 = local_5[_e1839];
                                phi_10627_ = (_e1837 + (_e1843.xyz * _e1846));
                                phi_10626_ = (_e1839 + 1i);
                            }
                        }
                        let _e1851 = local_37;
                        let _e1855 = global_1.member_29[1u];
                        phi_10628_ = (max(_e1851, vec3<f32>(0f, 0f, 0f)) * _e1855);
                        break;
                    }
                    let _e1858 = global_1.member_8;
                    let _e1862 = global_1.member_8[3u];
                    phi_10628_ = (_e1858.xyz * _e1862);
                    break;
                }
            }
            let _e1865 = phi_10628_;
            let _e1867 = global_1.member_5;
            let _e1871 = global_1.member_4[3u];
            let _e1872 = (_e1867.xyz * _e1871);
            let _e1879 = (((_e1872 * max(_e1830.y, 0f)) * (0.35f + (0.65f * _e1732))) * 0.5f);
            let _e1889 = reflect(-(_e1094), _e1102);
            let _e1896 = normalize(vec3<f32>(_e1889.x, max(_e1889.y, 0.02f), _e1889.z));
            switch bitcast<i32>(0u) {
                default: {
                    let _e1899 = local_38;
                    if _e1899 {
                        let _e1901 = global_1.member_29;
                        let _e1920 = vec2<f32>(((atan2(((_e1901.z * _e1896.x) - (_e1901.w * _e1896.z)), -(((_e1901.w * _e1896.x) + (_e1901.z * _e1896.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e1896.y, -1f, 1f)) * 0.31830987f));
                        let _e1921 = (_e1089 * 5f);
                        let _e1923 = min(i32(_e1921), 4i);
                        local_3 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                        let _e1925 = local_3[_e1923];
                        let _e1929 = ((_e1920 * vec2<f32>(_e1925.zw)) - vec2<f32>(0.5f, 0.5f));
                        let _e1930 = floor(_e1929);
                        let _e1931 = (_e1929 - _e1930);
                        let _e1933 = i32(_e1930.x);
                        let _e1935 = i32(_e1930.y);
                        phi_10645_ = _e1933;
                        if (_e1933 < 0i) {
                            phi_10645_ = (_e1933 + _e1925.z);
                        }
                        let _e1940 = phi_10645_;
                        phi_10646_ = _e1940;
                        if (_e1940 >= _e1925.z) {
                            phi_10646_ = (_e1940 - _e1925.z);
                        }
                        let _e1945 = phi_10646_;
                        let _e1946 = (_e1945 + 1i);
                        let _e1948 = select(_e1946, 0i, (_e1946 == _e1925.z));
                        let _e1952 = min((_e1935 + 1i), (_e1925.w - 1i));
                        let _e1953 = max(_e1935, 0i);
                        let _e1954 = _e1925.xy;
                        let _e1957 = textureLoad(global_6, (_e1954 + vec2<i32>(_e1945, _e1953)), 0i);
                        let _e1961 = textureLoad(global_6, (_e1954 + vec2<i32>(_e1948, _e1953)), 0i);
                        let _e1965 = textureLoad(global_6, (_e1954 + vec2<i32>(_e1945, _e1952)), 0i);
                        let _e1969 = textureLoad(global_6, (_e1954 + vec2<i32>(_e1948, _e1952)), 0i);
                        let _e1972 = vec3(_e1931.x);
                        local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                        let _e1980 = local_4[(_e1923 + 1i)];
                        let _e1984 = ((_e1920 * vec2<f32>(_e1980.zw)) - vec2<f32>(0.5f, 0.5f));
                        let _e1985 = floor(_e1984);
                        let _e1986 = (_e1984 - _e1985);
                        let _e1988 = i32(_e1985.x);
                        let _e1990 = i32(_e1985.y);
                        phi_10652_ = _e1988;
                        if (_e1988 < 0i) {
                            phi_10652_ = (_e1988 + _e1980.z);
                        }
                        let _e1995 = phi_10652_;
                        phi_10653_ = _e1995;
                        if (_e1995 >= _e1980.z) {
                            phi_10653_ = (_e1995 - _e1980.z);
                        }
                        let _e2000 = phi_10653_;
                        let _e2001 = (_e2000 + 1i);
                        let _e2003 = select(_e2001, 0i, (_e2001 == _e1980.z));
                        let _e2007 = min((_e1990 + 1i), (_e1980.w - 1i));
                        let _e2008 = max(_e1990, 0i);
                        let _e2009 = _e1980.xy;
                        let _e2012 = textureLoad(global_6, (_e2009 + vec2<i32>(_e2000, _e2008)), 0i);
                        let _e2016 = textureLoad(global_6, (_e2009 + vec2<i32>(_e2003, _e2008)), 0i);
                        let _e2020 = textureLoad(global_6, (_e2009 + vec2<i32>(_e2000, _e2007)), 0i);
                        let _e2024 = textureLoad(global_6, (_e2009 + vec2<i32>(_e2003, _e2007)), 0i);
                        let _e2027 = vec3(_e1986.x);
                        let _e2039 = global_1.member_29[1u];
                        phi_10659_ = (mix(mix(mix(_e1957.xyz, _e1961.xyz, _e1972), mix(_e1965.xyz, _e1969.xyz, _e1972), vec3(_e1931.y)), mix(mix(_e2012.xyz, _e2016.xyz, _e2027), mix(_e2020.xyz, _e2024.xyz, _e2027), vec3(_e1986.y)), vec3((_e1921 - f32(_e1923)))) * _e2039);
                        break;
                    }
                    let _e2042 = global_1.member_9;
                    let _e2045 = global_1.member_8;
                    let _e2054 = global_1.member_8[3u];
                    phi_10659_ = (mix(_e2042.xyz, _e2045.xyz, vec3(((_e1896.y * 0.5f) + 0.5f))) * _e2054);
                    break;
                }
            }
            let _e2057 = phi_10659_;
            let _e2060 = global_1.member_34[0u];
            phi_10727_ = vec3<f32>(0f, 0f, 0f);
            phi_10661_ = 0f;
            phi_10660_ = 0i;
            loop {
                let _e2063 = phi_10727_;
                let _e2065 = phi_10661_;
                let _e2067 = phi_10660_;
                local_39 = _e2065;
                local_40 = _e2063;
                if (_e2067 < i32(_e2060)) {
                    if (_e2065 > 0.999f) {
                        break;
                    }
                    let _e2070 = (_e2067 * 8i);
                    let _e2073 = global_5.member[_e2070];
                    let _e2074 = bitcast<vec4<f32>>(_e2073);
                    let _e2078 = global_5.member[(_e2070 + 1i)];
                    let _e2079 = bitcast<vec4<f32>>(_e2078);
                    let _e2083 = global_5.member[(_e2070 + 2i)];
                    let _e2084 = bitcast<vec4<f32>>(_e2083);
                    let _e2085 = _e2074.xyz;
                    let _e2089 = _e2079.xyz;
                    let _e2093 = _e2084.xyz;
                    let _e2097 = vec3<f32>((dot(_e2085, _e262) + _e2074.w), (dot(_e2089, _e262) + _e2079.w), (dot(_e2093, _e262) + _e2084.w));
                    let _e2101 = global_5.member[(_e2070 + 3i)];
                    let _e2102 = bitcast<vec4<f32>>(_e2101);
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2107 = (_e2102.xyz - abs(_e2097));
                            let _e2112 = min(_e2107.x, min(_e2107.y, _e2107.z));
                            if (_e2112 <= 0f) {
                                phi_10662_ = 0f;
                                break;
                            }
                            if (_e2102.w <= 0f) {
                                phi_10662_ = 1f;
                                break;
                            }
                            let _e2116 = min((_e2112 / _e2102.w), 1f);
                            phi_10662_ = ((_e2116 * _e2116) * (3f - (2f * _e2116)));
                            break;
                        }
                    }
                    let _e2122 = phi_10662_;
                    if (_e2122 <= 0f) {
                        phi_10944_ = _e2063;
                        phi_10943_ = _e2065;
                        continue;
                    }
                    let _e2127 = global_5.member[(_e2070 + 4i)];
                    let _e2128 = bitcast<vec4<f32>>(_e2127);
                    let _e2132 = global_5.member[(_e2070 + 5i)];
                    let _e2133 = bitcast<vec4<f32>>(_e2132);
                    let _e2137 = vec3<f32>(dot(_e2085, _e1896), dot(_e2089, _e1896), dot(_e2093, _e1896));
                    if (_e2128.w > 0.5f) {
                        let _e2140 = _e2128.xyz;
                        let _e2142 = -(_e2140);
                        let _e2143 = clamp(_e2097, _e2142, _e2140);
                        let _e2147 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e2137));
                        let _e2151 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e2142, _e2140, step(vec3<f32>(0f, 0f, 0f), _e2137)) - _e2143) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e2137, _e2147)), _e2147);
                        let _e2160 = ((_e2143 + (_e2137 * max(min(_e2151.x, min(_e2151.y, _e2151.z)), 0f))) - _e2133.xyz);
                        if (dot(_e2160, _e2160) > 0.000000000001f) {
                            phi_10663_ = normalize(_e2160);
                        } else {
                            phi_10663_ = _e2137;
                        }
                        let _e2165 = phi_10663_;
                        phi_10664_ = _e2165;
                    } else {
                        phi_10664_ = _e2137;
                    }
                    let _e2167 = phi_10664_;
                    let _e2172 = global_5.member[(_e2070 + 6i)][0u];
                    let _e2173 = bitcast<i32>(_e2172);
                    let _e2184 = vec2<f32>(((atan2(_e2167.x, -(_e2167.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e2167.y, -1f, 1f)) * 0.31830987f));
                    let _e2185 = (_e1089 * 5f);
                    let _e2187 = min(i32(_e2185), 4i);
                    local_2 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                    let _e2189 = local_2[_e2187];
                    let _e2191 = (_e2173 + _e2189.x);
                    let _e2195 = ((_e2184 * vec2<f32>(_e2189.yz)) - vec2<f32>(0.5f, 0.5f));
                    let _e2196 = floor(_e2195);
                    let _e2197 = (_e2195 - _e2196);
                    let _e2199 = i32(_e2196.x);
                    let _e2201 = i32(_e2196.y);
                    phi_10665_ = _e2199;
                    if (_e2199 < 0i) {
                        phi_10665_ = (_e2199 + _e2189.y);
                    }
                    let _e2206 = phi_10665_;
                    phi_10666_ = _e2206;
                    if (_e2206 >= _e2189.y) {
                        phi_10666_ = (_e2206 - _e2189.y);
                    }
                    let _e2211 = phi_10666_;
                    let _e2212 = (_e2211 + 1i);
                    let _e2214 = select(_e2212, 0i, (_e2212 == _e2189.y));
                    let _e2221 = (_e2191 + (max(_e2201, 0i) * _e2189.y));
                    let _e2222 = (_e2221 + _e2211);
                    let _e2227 = global_5.member[(_e2222 >> bitcast<u32>(1i))];
                    if ((_e2222 & 1i) == 0i) {
                        phi_10672_ = _e2227.xy;
                    } else {
                        phi_10672_ = _e2227.zw;
                    }
                    let _e2233 = phi_10672_;
                    let _e2235 = unpack2x16float(_e2233.x);
                    let _e2242 = (_e2221 + _e2214);
                    let _e2247 = global_5.member[(_e2242 >> bitcast<u32>(1i))];
                    if ((_e2242 & 1i) == 0i) {
                        phi_10674_ = _e2247.xy;
                    } else {
                        phi_10674_ = _e2247.zw;
                    }
                    let _e2253 = phi_10674_;
                    let _e2255 = unpack2x16float(_e2253.x);
                    let _e2263 = (_e2191 + (min((_e2201 + 1i), (_e2189.z - 1i)) * _e2189.y));
                    let _e2264 = (_e2263 + _e2211);
                    let _e2269 = global_5.member[(_e2264 >> bitcast<u32>(1i))];
                    if ((_e2264 & 1i) == 0i) {
                        phi_10677_ = _e2269.xy;
                    } else {
                        phi_10677_ = _e2269.zw;
                    }
                    let _e2275 = phi_10677_;
                    let _e2277 = unpack2x16float(_e2275.x);
                    let _e2284 = (_e2263 + _e2214);
                    let _e2289 = global_5.member[(_e2284 >> bitcast<u32>(1i))];
                    if ((_e2284 & 1i) == 0i) {
                        phi_10678_ = _e2289.xy;
                    } else {
                        phi_10678_ = _e2289.zw;
                    }
                    let _e2295 = phi_10678_;
                    let _e2297 = unpack2x16float(_e2295.x);
                    let _e2305 = vec3(_e2197.x);
                    local_1 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                    let _e2313 = local_1[(_e2187 + 1i)];
                    let _e2315 = (_e2173 + _e2313.x);
                    let _e2319 = ((_e2184 * vec2<f32>(_e2313.yz)) - vec2<f32>(0.5f, 0.5f));
                    let _e2320 = floor(_e2319);
                    let _e2321 = (_e2319 - _e2320);
                    let _e2323 = i32(_e2320.x);
                    let _e2325 = i32(_e2320.y);
                    phi_10679_ = _e2323;
                    if (_e2323 < 0i) {
                        phi_10679_ = (_e2323 + _e2313.y);
                    }
                    let _e2330 = phi_10679_;
                    phi_10680_ = _e2330;
                    if (_e2330 >= _e2313.y) {
                        phi_10680_ = (_e2330 - _e2313.y);
                    }
                    let _e2335 = phi_10680_;
                    let _e2336 = (_e2335 + 1i);
                    let _e2338 = select(_e2336, 0i, (_e2336 == _e2313.y));
                    let _e2345 = (_e2315 + (max(_e2325, 0i) * _e2313.y));
                    let _e2346 = (_e2345 + _e2335);
                    let _e2351 = global_5.member[(_e2346 >> bitcast<u32>(1i))];
                    if ((_e2346 & 1i) == 0i) {
                        phi_10686_ = _e2351.xy;
                    } else {
                        phi_10686_ = _e2351.zw;
                    }
                    let _e2357 = phi_10686_;
                    let _e2359 = unpack2x16float(_e2357.x);
                    let _e2366 = (_e2345 + _e2338);
                    let _e2371 = global_5.member[(_e2366 >> bitcast<u32>(1i))];
                    if ((_e2366 & 1i) == 0i) {
                        phi_10688_ = _e2371.xy;
                    } else {
                        phi_10688_ = _e2371.zw;
                    }
                    let _e2377 = phi_10688_;
                    let _e2379 = unpack2x16float(_e2377.x);
                    let _e2387 = (_e2315 + (min((_e2325 + 1i), (_e2313.z - 1i)) * _e2313.y));
                    let _e2388 = (_e2387 + _e2335);
                    let _e2393 = global_5.member[(_e2388 >> bitcast<u32>(1i))];
                    if ((_e2388 & 1i) == 0i) {
                        phi_10691_ = _e2393.xy;
                    } else {
                        phi_10691_ = _e2393.zw;
                    }
                    let _e2399 = phi_10691_;
                    let _e2401 = unpack2x16float(_e2399.x);
                    let _e2408 = (_e2387 + _e2338);
                    let _e2413 = global_5.member[(_e2408 >> bitcast<u32>(1i))];
                    if ((_e2408 & 1i) == 0i) {
                        phi_10692_ = _e2413.xy;
                    } else {
                        phi_10692_ = _e2413.zw;
                    }
                    let _e2419 = phi_10692_;
                    let _e2421 = unpack2x16float(_e2419.x);
                    let _e2429 = vec3(_e2321.x);
                    let _e2442 = (_e2122 * (1f - _e2065));
                    phi_10944_ = (_e2063 + ((mix(mix(mix(vec3<f32>(_e2235.x, _e2235.y, unpack2x16float(_e2233.y).x), vec3<f32>(_e2255.x, _e2255.y, unpack2x16float(_e2253.y).x), _e2305), mix(vec3<f32>(_e2277.x, _e2277.y, unpack2x16float(_e2275.y).x), vec3<f32>(_e2297.x, _e2297.y, unpack2x16float(_e2295.y).x), _e2305), vec3(_e2197.y)), mix(mix(vec3<f32>(_e2359.x, _e2359.y, unpack2x16float(_e2357.y).x), vec3<f32>(_e2379.x, _e2379.y, unpack2x16float(_e2377.y).x), _e2429), mix(vec3<f32>(_e2401.x, _e2401.y, unpack2x16float(_e2399.y).x), vec3<f32>(_e2421.x, _e2421.y, unpack2x16float(_e2419.y).x), _e2429), vec3(_e2321.y)), vec3((_e2185 - f32(_e2187)))) * _e2133.w) * _e2442));
                    phi_10943_ = (_e2065 + _e2442);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2447 = phi_10944_;
                    let _e2449 = phi_10943_;
                    phi_10727_ = _e2447;
                    phi_10661_ = _e2449;
                    phi_10660_ = (_e2067 + 1i);
                }
            }
            let _e2452 = local_39;
            let _e2456 = local_40;
            let _e2457 = (_e2456 + (_e2057 * (1f - _e2452)));
            phi_10912_ = _e2457;
            if (_e234.w > 0.5f) {
                let _e2461 = (_e262 + (_e1102 * 0.05f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2463 = textureDimensions(global_8, 0i);
                        phi_10783_ = 0f;
                        phi_10775_ = 1i;
                        loop {
                            let _e2466 = phi_10783_;
                            let _e2468 = phi_10775_;
                            phi_10811_ = vec4<f32>();
                            phi_10801_ = false;
                            if (_e2468 <= 24i) {
                                let _e2470 = f32(_e2468);
                                let _e2471 = (_e2470 * _e2470);
                                let _e2472 = (0.1388889f * _e2471);
                                let _e2474 = (_e2461 + (_e1896 * _e2472));
                                let _e2476 = global.member;
                                let _e2481 = (_e2476 * vec4<f32>(_e2474.x, _e2474.y, _e2474.z, 1f));
                                local_47 = _e2472;
                                if (_e2481.w <= 0f) {
                                    phi_10811_ = vec4<f32>();
                                    phi_10801_ = false;
                                    break;
                                }
                                let _e2486 = (_e2481.xyz / vec3(_e2481.w));
                                let _e2489 = ((_e2486.x * 0.5f) + 0.5f);
                                let _e2492 = (0.5f - (_e2486.y * 0.5f));
                                let _e2494 = (_e2489 < 0f);
                                phi_8757_ = _e2494;
                                if !(_e2494) {
                                    phi_8757_ = (_e2489 > 1f);
                                }
                                let _e2498 = phi_8757_;
                                phi_8764_ = _e2498;
                                if !(_e2498) {
                                    phi_8764_ = (_e2492 < 0f);
                                }
                                let _e2502 = phi_8764_;
                                phi_8771_ = _e2502;
                                if !(_e2502) {
                                    phi_8771_ = (_e2492 > 1f);
                                }
                                let _e2506 = phi_8771_;
                                if _e2506 {
                                    phi_10811_ = vec4<f32>();
                                    phi_10801_ = false;
                                    break;
                                }
                                let _e2507 = vec2<f32>(vec2<i32>(_e2463));
                                let _e2510 = textureDimensions(global_8, 0i);
                                let _e2514 = textureLoad(global_9, clamp(vec2<i32>((vec2<f32>(_e2489, _e2492) * _e2507)), vec2<i32>(0i, 0i), (vec2<i32>(_e2510) - vec2<i32>(1i, 1i))), 0i);
                                if _e211 {
                                    phi_10776_ = (_e2514.x <= 0f);
                                } else {
                                    phi_10776_ = (_e2514.x >= 1f);
                                }
                                let _e2519 = phi_10776_;
                                let _e2520 = !(_e2519);
                                phi_8789_ = _e2520;
                                if _e2520 {
                                    if _e211 {
                                        phi_10777_ = (_e2514.x > _e2486.z);
                                    } else {
                                        phi_10777_ = (_e2514.x < _e2486.z);
                                    }
                                    let _e2525 = phi_10777_;
                                    phi_8789_ = _e2525;
                                }
                                let _e2527 = phi_8789_;
                                if _e2527 {
                                    let _e2533 = (_e256 * vec4<f32>(((_e2489 * 2f) - 1f), (1f - (_e2492 * 2f)), _e2514.x, 1f));
                                    if ((length((_e2474 - _e1092)) - length(((_e2533.xyz / vec3(_e2533.w)) - _e1092))) > (0.5f + (_e2471 * 0.011111111f))) {
                                        continue;
                                    }
                                    phi_10787_ = _e2466;
                                    phi_10786_ = _e2472;
                                    phi_10785_ = 0i;
                                    loop {
                                        let _e2547 = phi_10787_;
                                        let _e2549 = phi_10786_;
                                        let _e2551 = phi_10785_;
                                        local_41 = _e2549;
                                        if (_e2551 < 4i) {
                                            let _e2554 = (0.5f * (_e2547 + _e2549));
                                            let _e2556 = (_e2461 + (_e1896 * _e2554));
                                            let _e2561 = (_e2476 * vec4<f32>(_e2556.x, _e2556.y, _e2556.z, 1f));
                                            let _e2565 = (_e2561.xyz / vec3(_e2561.w));
                                            let _e2575 = textureDimensions(global_8, 0i);
                                            let _e2579 = textureLoad(global_9, clamp(vec2<i32>((vec2<f32>(((_e2565.x * 0.5f) + 0.5f), (0.5f - (_e2565.y * 0.5f))) * _e2507)), vec2<i32>(0i, 0i), (vec2<i32>(_e2575) - vec2<i32>(1i, 1i))), 0i);
                                            if _e211 {
                                                phi_10788_ = (_e2579.x <= 0f);
                                            } else {
                                                phi_10788_ = (_e2579.x >= 1f);
                                            }
                                            let _e2584 = phi_10788_;
                                            let _e2585 = !(_e2584);
                                            phi_8869_ = _e2585;
                                            if _e2585 {
                                                if _e211 {
                                                    phi_10789_ = (_e2579.x > _e2565.z);
                                                } else {
                                                    phi_10789_ = (_e2579.x < _e2565.z);
                                                }
                                                let _e2590 = phi_10789_;
                                                phi_8869_ = _e2590;
                                            }
                                            let _e2592 = phi_8869_;
                                            local_48 = select(_e2554, _e2547, _e2592);
                                            local_49 = select(_e2549, _e2554, _e2592);
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e3199 = local_48;
                                            phi_10787_ = _e3199;
                                            let _e3202 = local_49;
                                            phi_10786_ = _e3202;
                                            phi_10785_ = (_e2551 + 1i);
                                        }
                                    }
                                    let _e2597 = local_41;
                                    let _e2599 = (_e2461 + (_e1896 * _e2597));
                                    let _e2604 = (_e2476 * vec4<f32>(_e2599.x, _e2599.y, _e2599.z, 1f));
                                    let _e2614 = vec2<f32>((((_e2604.x / _e2604.w) * 0.5f) + 0.5f), (0.5f - ((_e2604.y / _e2604.w) * 0.5f)));
                                    let _e2616 = min(_e2614, (vec2<f32>(1f, 1f) - _e2614));
                                    let _e2627 = textureDimensions(global_8, 0i);
                                    let _e2631 = textureLoad(global_8, clamp(vec2<i32>((_e2614 * _e2507)), vec2<i32>(0i, 0i), (vec2<i32>(_e2627) - vec2<i32>(1i, 1i))), 0i);
                                    phi_10811_ = vec4<f32>(_e2631.x, _e2631.y, _e2631.z, (clamp((min(_e2616.x, _e2616.y) * 10f), 0f, 1f) * (1f - (0.0017361112f * _e2471))));
                                    phi_10801_ = true;
                                    break;
                                }
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e3189 = local_47;
                                phi_10783_ = _e3189;
                                phi_10775_ = (_e2468 + 1i);
                            }
                        }
                        let _e2638 = phi_10811_;
                        let _e2640 = phi_10801_;
                        phi_10810_ = _e2638;
                        if _e2640 {
                            break;
                        }
                        phi_10810_ = vec4<f32>(0f, 0f, 0f, 0f);
                        break;
                    }
                }
                let _e2642 = phi_10810_;
                phi_10912_ = mix(_e2457, _e2642.xyz, vec3(_e2642.w));
            }
            let _e2648 = phi_10912_;
            let _e2659 = normalize((_e1830 + _e1094));
            let _e2661 = max(dot(_e1102, _e1830), 0f);
            let _e2662 = max(_e1103, 0.0001f);
            let _e2664 = max(dot(_e1102, _e2659), 0f);
            let _e2665 = (_e1089 * _e1089);
            let _e2666 = (_e2665 * _e2665);
            let _e2670 = (((_e2664 * _e2664) * (_e2666 - 1f)) + 1f);
            let _e2675 = (1f - _e2666);
            let _e2708 = ((_e273 - (_e269 * _e272)) * (1f / max(_e236.w, 0.05f)));
            let _e2711 = (_e2708 + vec2<f32>((_e272 * 0.05f), 0f));
            let _e2712 = floor(_e2711);
            let _e2713 = (_e2711 - _e2712);
            let _e2717 = ((_e2713 * _e2713) * (vec2<f32>(3f, 3f) - (_e2713 * 2f)));
            let _e2721 = bitcast<vec2<u32>>((vec2<i32>(floor(_e2712)) + vec2<i32>(1048576i, 1048576i)));
            let _e2727 = (((_e2721.x * 1597334677u) ^ (_e2721.y * 3812015801u)) * 1597334677u);
            let _e2733 = (f32(((_e2727 ^ (_e2727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2738 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2712 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2744 = (((_e2738.x * 1597334677u) ^ (_e2738.y * 3812015801u)) * 1597334677u);
            let _e2750 = (f32(((_e2744 ^ (_e2744 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2755 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2712 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2761 = (((_e2755.x * 1597334677u) ^ (_e2755.y * 3812015801u)) * 1597334677u);
            let _e2767 = (f32(((_e2761 ^ (_e2761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2772 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2712 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2778 = (((_e2772.x * 1597334677u) ^ (_e2772.y * 3812015801u)) * 1597334677u);
            let _e2803 = ((_e2708 * 2.7f) - vec2<f32>(0f, (_e272 * 0.08f)));
            let _e2804 = floor(_e2803);
            let _e2805 = (_e2803 - _e2804);
            let _e2809 = ((_e2805 * _e2805) * (vec2<f32>(3f, 3f) - (_e2805 * 2f)));
            let _e2813 = bitcast<vec2<u32>>((vec2<i32>(floor(_e2804)) + vec2<i32>(1048576i, 1048576i)));
            let _e2819 = (((_e2813.x * 1597334677u) ^ (_e2813.y * 3812015801u)) * 1597334677u);
            let _e2825 = (f32(((_e2819 ^ (_e2819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2830 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2804 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2836 = (((_e2830.x * 1597334677u) ^ (_e2830.y * 3812015801u)) * 1597334677u);
            let _e2842 = (f32(((_e2836 ^ (_e2836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2847 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2804 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2853 = (((_e2847.x * 1597334677u) ^ (_e2847.y * 3812015801u)) * 1597334677u);
            let _e2859 = (f32(((_e2853 ^ (_e2853 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e2864 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2804 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e2870 = (((_e2864.x * 1597334677u) ^ (_e2864.y * 3812015801u)) * 1597334677u);
            let _e2892 = (((((_e2733 + ((_e2750 - _e2733) * _e2717.x)) + ((_e2767 - _e2733) * _e2717.y)) + (((((_e2733 - _e2750) - _e2767) + (f32(((_e2778 ^ (_e2778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * _e2717.x) * _e2717.y)) * 0.65f) + ((((_e2825 + ((_e2842 - _e2825) * _e2809.x)) + ((_e2859 - _e2825) * _e2809.y)) + (((((_e2825 - _e2842) - _e2859) + (f32(((_e2870 ^ (_e2870 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * _e2809.x) * _e2809.y)) * 0.35f));
            phi_10930_ = 0f;
            if ((_e236.x > 0f) && !(_e1736)) {
                let _e2897 = (_e196 + vec2<i32>(1i, 0i));
                let _e2900 = ((vec2<f32>(_e2897) + vec2<f32>(0.5f, 0.5f)) * _e247);
                let _e2901 = textureDimensions(global_8, 0i);
                let _e2905 = textureLoad(global_9, clamp(_e2897, vec2<i32>(0i, 0i), (vec2<i32>(_e2901) - vec2<i32>(1i, 1i))), 0i);
                let _e2914 = (_e256 * vec4<f32>(((_e2900.x * 2f) - 1f), (1f - (_e2900.y * 2f)), _e2905.x, 1f));
                let _e2919 = (_e196 + vec2<i32>(0i, 1i));
                let _e2922 = ((vec2<f32>(_e2919) + vec2<f32>(0.5f, 0.5f)) * _e247);
                let _e2923 = textureDimensions(global_8, 0i);
                let _e2927 = textureLoad(global_9, clamp(_e2919, vec2<i32>(0i, 0i), (vec2<i32>(_e2923) - vec2<i32>(1i, 1i))), 0i);
                let _e2936 = (_e256 * vec4<f32>(((_e2922.x * 2f) - 1f), (1f - (_e2922.y * 2f)), _e2927.x, 1f));
                let _e2943 = cross(((_e2914.xyz / vec3(_e2914.w)) - _e1746), ((_e2936.xyz / vec3(_e2936.w)) - _e1746));
                if (dot(_e2943, _e2943) > 0.000000000001f) {
                    phi_10929_ = abs(normalize(_e2943).y);
                } else {
                    phi_10929_ = 1f;
                }
                let _e2950 = phi_10929_;
                let _e2954 = (1f - smoothstep(0f, _e236.x, (_e1755 / max(_e2950, 0.15f))));
                phi_10930_ = (_e2954 * _e2954);
            }
            let _e2957 = phi_10930_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2973 = local_42;
                    if _e2973 {
                        local = array<f32, 9>(0.282095f, 0.488603f, 0f, 0f, 0f, 0f, -0.315392f, 0f, -0.546274f);
                        phi_10934_ = vec3<f32>(0f, 0f, 0f);
                        phi_10933_ = 0i;
                        loop {
                            let _e2975 = phi_10934_;
                            let _e2977 = phi_10933_;
                            local_43 = _e2975;
                            if (_e2977 < 9i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e2981 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2977, 0i)), 0i);
                                let _e2984 = local[_e2977];
                                phi_10934_ = (_e2975 + (_e2981.xyz * _e2984));
                                phi_10933_ = (_e2977 + 1i);
                            }
                        }
                        let _e2989 = local_43;
                        let _e2993 = global_1.member_29[1u];
                        phi_10935_ = (max(_e2989, vec3<f32>(0f, 0f, 0f)) * _e2993);
                        break;
                    }
                    let _e2996 = global_1.member_8;
                    let _e3000 = global_1.member_8[3u];
                    phi_10935_ = (_e2996.xyz * _e3000);
                    break;
                }
            }
            let _e3003 = phi_10935_;
            let _e3011 = global_1.member_7;
            let _e3015 = global_1.member_7[3u];
            let _e3021 = global_1.member_9[3u];
            phi_10937_ = (1f - exp((_e428 * _e3015)));
            if (_e3021 != 0f) {
                let _e3025 = (_e3021 * (_e262 - _e425).y);
                if (abs(_e3025) < 0.0001f) {
                    phi_10936_ = (1f - (0.5f * _e3025));
                } else {
                    phi_10936_ = ((1f - exp(min(-(_e3025), 60f))) / _e3025);
                }
                let _e3036 = phi_10936_;
                let _e3040 = global_1.member_6[1u];
                let _e3043 = global_1.member_6[3u];
                phi_10937_ = (1f - exp(((_e428 * (_e3015 * exp(min((-(_e3021) * (_e3040 - _e3043)), 30f)))) * _e3036)));
            }
            let _e3054 = phi_10937_;
            let _e3056 = mix(mix((mix((((_e1819 * _e232.xyz) * _e1825) + ((_e230.xyz * (_e1865 + _e1879)) * (vec3<f32>(1f, 1f, 1f) - _e1825))), _e2648, vec3(((0.02f + (0.98f * pow((1f - clamp(max(_e1103, 0.001f), 0f, 1f)), 5f))) * _e232.w))) + (((_e1872 * (((((_e2666 / ((3.1415927f * _e2670) * _e2670)) * (0.5f / max(((_e2661 * sqrt((((_e2662 * _e2662) * _e2675) + _e2666))) + (_e2662 * sqrt((((_e2661 * _e2661) * _e2675) + _e2666)))), 0.00001f))) * (0.02f + (0.98f * pow((1f - clamp(max(dot(_e1094, _e2659), 0f), 0f, 1f)), 5f)))) * _e2661) * 3.1415927f)) * _e1732) * _e232.w)), (_e238.xyz * ((_e3003 + _e1879) + (_e1872 * 0.2f))), vec3(clamp((max((_e2957 * smoothstep(0.35f, 0.85f, (_e2892 + (_e2957 * 0.5f)))), (((clamp(((0.75f - _e418) * 2.5f), 0f, 1f) * smoothstep(0.1f, 0.7f, ((_e262.y - _e242.x) / max(_e240.w, 0.001f)))) * _e236.y) * smoothstep(0.35f, 0.8f, _e2892))) * _e236.z), 0f, 1f))), _e3011.xyz, vec3(_e3054));
            global_12 = vec4<f32>(_e3056.x, _e3056.y, _e3056.z, _e197.w);
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_4 = param;
    function_();
    let _e3 = global_12;
    return _e3;
}
