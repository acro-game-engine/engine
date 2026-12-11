// Generated from mesh_fur.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b15a44157edd5fb8
// glsl-fnv1a64: be42f480620b7c36

diagnostic(off, derivative_uniformity);

struct type_17 {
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
}

struct type_32 {
    member: array<vec4<f32>, 1024>,
}

struct type_37 {
    member: array<vec4<u32>, 1024>,
}

struct type_42 {
    member: array<vec4<f32>, 8>,
    member_1: array<vec4<f32>, 8>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_17;
@group(1) @binding(0) 
var global_1: texture_depth_2d;
var<private> global_2: vec4<f32>;
@group(2) @binding(14) 
var global_3: texture_2d<f32>;
@group(1) @binding(1) 
var global_4: sampler_comparison;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(3) 
var<uniform> global_6: type_32;
var<private> global_7: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_8: type_32;
@group(2) @binding(5) 
var<uniform> global_9: type_32;
@group(2) @binding(6) 
var<uniform> global_10: type_37;
@group(2) @binding(7) 
var<uniform> global_11: type_37;
@group(2) @binding(2) 
var<uniform> global_12: type_42;
var<private> global_13: vec4<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec2<f32>;
@group(2) @binding(10) 
var global_16: texture_2d<f32>;
var<private> global_17: vec3<f32>;
var<private> global_18: vec4<f32>;
var<private> global_19: vec3<f32>;
var<private> global_20: bool;
var<private> global_21: vec3<f32>;
var<private> global_22: vec4<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec2<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<f32, 9>;
    var local_7: array<vec3<f32>, 4>;
    var local_8: array<vec3<f32>, 4>;
    var phi_2853_: bool;
    var phi_3676_: bool;
    var phi_8099_: f32;
    var phi_8098_: f32;
    var phi_8137_: f32;
    var phi_8134_: f32;
    var phi_8138_: f32;
    var phi_8136_: f32;
    var phi_8135_: f32;
    var phi_8132_: f32;
    var phi_8129_: f32;
    var phi_8133_: f32;
    var phi_8131_: f32;
    var phi_8130_: f32;
    var phi_8161_: f32;
    var phi_8102_: vec3<f32>;
    var phi_8096_: f32;
    var phi_8100_: f32;
    var phi_8176_: f32;
    var phi_8123_: f32;
    var phi_8117_: f32;
    var phi_8104_: vec3<f32>;
    var phi_8106_: vec3<f32>;
    var phi_8110_: vec3<f32>;
    var phi_8111_: vec3<f32>;
    var phi_8146_: f32;
    var phi_8112_: f32;
    var phi_8151_: f32;
    var phi_8143_: f32;
    var phi_8128_: f32;
    var phi_8168_: f32;
    var phi_8152_: f32;
    var phi_8150_: f32;
    var phi_8140_: f32;
    var phi_8139_: f32;
    var local_9: bool;
    var phi_8184_: f32;
    var phi_2962_: bool;
    var phi_8185_: f32;
    var phi_8186_: vec2<f32>;
    var phi_8189_: f32;
    var phi_8188_: f32;
    var phi_8190_: f32;
    var phi_8191_: f32;
    var phi_8272_: f32;
    var phi_3210_: bool;
    var phi_8195_: vec3<f32>;
    var phi_8196_: i32;
    var phi_5432_: bool;
    var local_10: i32;
    var local_11: i32;
    var local_12: i32;
    var phi_5553_: bool;
    var phi_5560_: bool;
    var phi_5567_: bool;
    var local_13: i32;
    var local_14: i32;
    var local_15: i32;
    var phi_8198_: f32;
    var local_16: i32;
    var local_17: i32;
    var local_18: i32;
    var phi_5717_: bool;
    var phi_5724_: bool;
    var phi_5731_: bool;
    var phi_8203_: f32;
    var phi_8216_: f32;
    var phi_8213_: vec3<f32>;
    var phi_8215_: f32;
    var phi_8212_: vec3<f32>;
    var phi_8218_: vec3<f32>;
    var phi_8217_: f32;
    var phi_8265_: f32;
    var phi_8264_: vec3<f32>;
    var phi_8266_: f32;
    var phi_8289_: vec3<f32>;
    var phi_8288_: i32;
    var local_19: vec3<f32>;
    var phi_8290_: vec3<f32>;
    var phi_8302_: vec3<f32>;
    var phi_8298_: u32;
    var phi_6598_: bool;
    var phi_6605_: bool;
    var phi_6612_: bool;
    var phi_6619_: bool;
    var phi_8373_: vec2<f32>;
    var phi_8371_: f32;
    var phi_8370_: f32;
    var phi_8369_: i32;
    var local_20: f32;
    var local_21: f32;
    var phi_8361_: f32;
    var phi_8358_: i32;
    var phi_8367_: f32;
    var phi_8364_: i32;
    var local_22: f32;
    var phi_8368_: f32;
    var phi_8372_: f32;
    var phi_6691_: bool;
    var phi_8341_: i32;
    var phi_8340_: i32;
    var phi_8338_: f32;
    var phi_8357_: vec2<f32>;
    var phi_8355_: f32;
    var phi_8354_: f32;
    var phi_8353_: i32;
    var local_23: f32;
    var local_24: f32;
    var phi_8345_: f32;
    var phi_8342_: i32;
    var phi_8351_: f32;
    var phi_8348_: i32;
    var local_25: f32;
    var phi_8352_: f32;
    var phi_8356_: f32;
    var phi_8374_: f32;
    var phi_8375_: f32;
    var phi_8419_: f32;
    var phi_8301_: vec3<f32>;
    var phi_8299_: f32;
    var phi_8304_: f32;
    var phi_8305_: vec3<f32>;
    var phi_8334_: vec2<f32>;
    var local_26: vec3<f32>;
    var local_27: f32;
    var local_28: f32;
    var local_29: vec3<f32>;

    let _e232 = global_13[0u];
    let _e234 = global_13[2u];
    let _e235 = (_e234 > 0.5f);
    phi_2853_ = _e235;
    if _e235 {
        phi_2853_ = (_e234 < 1.5f);
    }
    let _e238 = phi_2853_;
    let _e239 = (_e234 > 1.5f);
    let _e241 = global_13[3u];
    let _e242 = (_e241 > 0.5f);
    let _e245 = global_12.member_1[0i];
    let _e248 = global_12.member_1[2i];
    let _e250 = global.member_6;
    let _e251 = _e250.xyz;
    let _e252 = global_7;
    let _e253 = (_e251 - _e252);
    let _e254 = normalize(_e253);
    let _e255 = dpdx(_e252);
    let _e256 = dpdy(_e252);
    let _e257 = cross(_e255, _e256);
    switch bitcast<i32>(0u) {
        default: {
            phi_3676_ = _e235;
            if _e235 {
                phi_3676_ = (_e234 < 1.5f);
            }
            let _e261 = phi_3676_;
            let _e264 = global_12.member_1[1i];
            let _e265 = global_14;
            let _e266 = dpdx(_e265);
            let _e267 = dpdy(_e265);
            let _e269 = global_15[0u];
            let _e270 = dpdx(_e269);
            let _e271 = dpdy(_e269);
            let _e272 = vec2<f32>(_e270, _e271);
            let _e276 = global_12.member_1[6i][2u];
            let _e278 = !(_e239);
            phi_8098_ = 1f;
            local_9 = _e278;
            if ((_e276 > 0.5f) && _e278) {
                let _e280 = global_15;
                let _e281 = textureSample(global_16, global_5, _e280);
                let _e286 = global_12.member_1[6i][3u];
                phi_8099_ = _e281.x;
                if (_e286 > 0.5f) {
                    phi_8099_ = (1f - _e281.x);
                }
                let _e290 = phi_8099_;
                phi_8098_ = _e290;
            }
            let _e292 = phi_8098_;
            if _e242 {
                if (_e292 < 0.02f) {
                    phi_8168_ = 0f;
                    phi_8152_ = 0f;
                    phi_8150_ = 0.5f;
                    phi_8140_ = 0f;
                    phi_8139_ = 0f;
                    break;
                }
                let _e301 = bitcast<vec3<u32>>((vec3<i32>(floor((_e265 / vec3(max(_e245.y, 0.00001f))))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e309 = (((_e301.x * 1597334677u) ^ (_e301.y * 3812015801u)) ^ (_e301.z * 2798796415u));
                let _e313 = ((_e309 ^ (_e309 >> bitcast<u32>(15i))) * 2246822519u);
                let _e317 = ((_e313 ^ (_e313 >> bitcast<u32>(13i))) * 3266489917u);
                let _e321 = ((_e317 ^ (_e317 >> bitcast<u32>(16i))) * 668265263u);
                phi_8168_ = 0f;
                phi_8152_ = 0f;
                phi_8150_ = (vec3<f32>(f32(), f32(), f32(((_e321 ^ (_e321 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).z;
                phi_8140_ = 0f;
                phi_8139_ = 1f;
                break;
            }
            if _e261 {
                let _e333 = global_12.member_1[4i][3u];
                let _e334 = max(_e333, 1f);
                let _e335 = (_e269 * _e334);
                let _e337 = (length(_e272) * _e334);
                let _e339 = global_13[1u];
                let _e343 = smoothstep(0.45f, 1.3f, _e337);
                let _e355 = ((min(mix(_e245.z, _e245.w, _e232), 1f) * clamp(((1f - _e232) / max(_e248.y, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e232)));
                phi_8138_ = 0.5f;
                phi_8136_ = _e232;
                phi_8135_ = _e355;
                if (_e343 < 0.999f) {
                    let _e361 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e335), floor((_e339 * 65535f)), 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e369 = (((_e361.x * 1597334677u) ^ (_e361.y * 3812015801u)) ^ (_e361.z * 2798796415u));
                    let _e373 = ((_e369 ^ (_e369 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e376 = (_e373 ^ (_e373 >> bitcast<u32>(13i)));
                    let _e377 = (_e376 * 3266489917u);
                    let _e380 = (_e377 ^ (_e377 >> bitcast<u32>(16i)));
                    let _e381 = (_e380 * 668265263u);
                    let _e392 = (vec3<f32>(f32((_e376 & 65535u)), f32((_e380 & 65535u)), f32(((_e381 ^ (_e381 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e402 = (1f - (_e248.y * _e392.y));
                    phi_8137_ = _e232;
                    phi_8134_ = 0f;
                    if (_e232 <= _e402) {
                        let _e405 = (_e232 / max(_e402, 0.001f));
                        let _e407 = (mix(_e245.z, _e245.w, _e405) * 0.5f);
                        let _e409 = (0.5f * max(_e337, 0.0001f));
                        let _e410 = max(_e407, _e409);
                        phi_8137_ = mix(_e405, _e232, _e343);
                        phi_8134_ = (((1f - smoothstep((_e410 - _e409), (_e410 + _e409), abs(((fract(_e335) - 0.5f) + ((_e392.x - 0.5f) * 0.3f))))) * (_e407 / _e410)) * (1f - smoothstep(0.75f, 1f, _e405)));
                    }
                    let _e422 = phi_8137_;
                    let _e424 = phi_8134_;
                    phi_8138_ = mix(_e392.z, 0.5f, _e343);
                    phi_8136_ = _e422;
                    phi_8135_ = mix(_e424, _e355, _e343);
                }
                let _e429 = phi_8138_;
                let _e431 = phi_8136_;
                let _e433 = phi_8135_;
                phi_8168_ = 0f;
                phi_8152_ = 0f;
                phi_8150_ = _e429;
                phi_8140_ = _e431;
                phi_8139_ = _e433;
                break;
            }
            if _e239 {
                let _e434 = length(_e272);
                let _e436 = max(_e248.y, 0.3f);
                let _e437 = smoothstep(0.45f, 1.3f, _e434);
                let _e449 = ((min(mix(_e245.z, _e245.w, _e232), 1f) * clamp(((1f - _e232) / max(_e436, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e232)));
                phi_8133_ = 0.5f;
                phi_8131_ = _e232;
                phi_8130_ = _e449;
                if (_e437 < 0.999f) {
                    let _e455 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e269), 3f, 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e463 = (((_e455.x * 1597334677u) ^ (_e455.y * 3812015801u)) ^ (_e455.z * 2798796415u));
                    let _e467 = ((_e463 ^ (_e463 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e470 = (_e467 ^ (_e467 >> bitcast<u32>(13i)));
                    let _e471 = (_e470 * 3266489917u);
                    let _e474 = (_e471 ^ (_e471 >> bitcast<u32>(16i)));
                    let _e475 = (_e474 * 668265263u);
                    let _e486 = (vec3<f32>(f32((_e470 & 65535u)), f32((_e474 & 65535u)), f32(((_e475 ^ (_e475 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e496 = (1f - (_e436 * _e486.y));
                    phi_8132_ = _e232;
                    phi_8129_ = 0f;
                    if (_e232 <= _e496) {
                        let _e499 = (_e232 / max(_e496, 0.001f));
                        let _e501 = (mix(_e245.z, _e245.w, _e499) * 0.5f);
                        let _e503 = (0.5f * max(_e434, 0.0001f));
                        let _e504 = max(_e501, _e503);
                        phi_8132_ = mix(_e499, _e232, _e437);
                        phi_8129_ = (((1f - smoothstep((_e504 - _e503), (_e504 + _e503), abs(((fract(_e269) - 0.5f) + ((_e486.x - 0.5f) * 0.3f))))) * (_e501 / _e504)) * (1f - smoothstep(0.75f, 1f, _e499)));
                    }
                    let _e516 = phi_8132_;
                    let _e518 = phi_8129_;
                    phi_8133_ = mix(_e486.z, 0.5f, _e437);
                    phi_8131_ = _e516;
                    phi_8130_ = mix(_e518, _e449, _e437);
                }
                let _e523 = phi_8133_;
                let _e525 = phi_8131_;
                let _e527 = phi_8130_;
                phi_8168_ = 0f;
                phi_8152_ = 0f;
                phi_8150_ = _e523;
                phi_8140_ = _e525;
                phi_8139_ = (((_e527 * 0.6f) * smoothstep(0f, 0.35f, _e232)) * (1f - smoothstep(0.3f, 0.9f, _e434)));
                break;
            }
            let _e535 = max(_e245.y, 0.00001f);
            let _e536 = global_17;
            let _e537 = normalize(_e536);
            phi_8161_ = 0f;
            phi_8102_ = _e265;
            phi_8096_ = 1f;
            if (_e264.x > 0f) {
                let _e540 = (_e535 * 4f);
                let _e543 = floor((_e265 / vec3(_e540)));
                let _e548 = bitcast<vec3<u32>>((vec3<i32>((_e543 + vec3<f32>(31f, 17f, 5f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e556 = (((_e548.x * 1597334677u) ^ (_e548.y * 3812015801u)) ^ (_e548.z * 2798796415u));
                let _e560 = ((_e556 ^ (_e556 >> bitcast<u32>(15i))) * 2246822519u);
                let _e563 = (_e560 ^ (_e560 >> bitcast<u32>(13i)));
                let _e564 = (_e563 * 3266489917u);
                let _e567 = (_e564 ^ (_e564 >> bitcast<u32>(16i)));
                let _e568 = (_e567 * 668265263u);
                let _e583 = (((_e543 + vec3<f32>(0.5f, 0.5f, 0.5f)) + (((vec3<f32>(f32((_e563 & 65535u)), f32((_e567 & 65535u)), f32(((_e568 ^ (_e568 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)) - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.6f)) * _e540);
                let _e587 = (_e583 - (_e537 * dot((_e583 - _e265), _e537)));
                let _e588 = (_e265 - _e587);
                let _e597 = (1f / (1f - min(((_e264.x * _e232) * 0.85f), 0.9f)));
                phi_8161_ = (_e264.x * smoothstep(0.15f, 0.6f, (length(_e588) / _e540)));
                phi_8102_ = (_e587 + (_e588 * _e597));
                phi_8096_ = _e597;
            }
            let _e601 = phi_8161_;
            let _e603 = phi_8102_;
            let _e605 = phi_8096_;
            let _e609 = ((_e266 - (_e537 * dot(_e266, _e537))) * _e605);
            let _e613 = ((_e267 - (_e537 * dot(_e267, _e537))) * _e605);
            let _e618 = (sqrt(max(dot(_e609, _e609), dot(_e613, _e613))) / _e535);
            let _e619 = smoothstep(0.6f, 1.6f, _e618);
            let _e620 = min(_e292, 1f);
            let _e623 = mix(_e245.z, _e245.w, _e232);
            phi_8176_ = 0f;
            phi_8123_ = 0.5f;
            phi_8117_ = 0f;
            if ((_e619 > 0.001f) && (_e620 > 0.01f)) {
                let _e629 = smoothstep(2f, 5f, _e618);
                if (_e619 >= 1f) {
                    phi_8100_ = (1f + step(1f, _e629));
                } else {
                    phi_8100_ = 0f;
                }
                let _e634 = phi_8100_;
                let _e637 = (_e265 / vec3((_e535 * 3f)));
                let _e638 = floor(_e637);
                let _e639 = (_e637 - _e638);
                let _e643 = ((_e639 * _e639) * (vec3<f32>(3f, 3f, 3f) - (_e639 * 2f)));
                let _e646 = bitcast<vec3<u32>>((vec3<i32>(_e638) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e654 = (((_e646.x * 1597334677u) ^ (_e646.y * 3812015801u)) ^ (_e646.z * 2798796415u));
                let _e658 = ((_e654 ^ (_e654 >> bitcast<u32>(15i))) * 2246822519u);
                let _e661 = (_e658 ^ (_e658 >> bitcast<u32>(13i)));
                let _e662 = (_e661 * 3266489917u);
                let _e676 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(1f, 0f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e684 = (((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) ^ (_e676.z * 2798796415u));
                let _e688 = ((_e684 ^ (_e684 >> bitcast<u32>(15i))) * 2246822519u);
                let _e691 = (_e688 ^ (_e688 >> bitcast<u32>(13i)));
                let _e692 = (_e691 * 3266489917u);
                let _e704 = vec2(_e643.x);
                let _e709 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(0f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e717 = (((_e709.x * 1597334677u) ^ (_e709.y * 3812015801u)) ^ (_e709.z * 2798796415u));
                let _e721 = ((_e717 ^ (_e717 >> bitcast<u32>(15i))) * 2246822519u);
                let _e724 = (_e721 ^ (_e721 >> bitcast<u32>(13i)));
                let _e725 = (_e724 * 3266489917u);
                let _e739 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(1f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e747 = (((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u));
                let _e751 = ((_e747 ^ (_e747 >> bitcast<u32>(15i))) * 2246822519u);
                let _e754 = (_e751 ^ (_e751 >> bitcast<u32>(13i)));
                let _e755 = (_e754 * 3266489917u);
                let _e768 = vec2(_e643.y);
                let _e773 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(0f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e781 = (((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u));
                let _e785 = ((_e781 ^ (_e781 >> bitcast<u32>(15i))) * 2246822519u);
                let _e788 = (_e785 ^ (_e785 >> bitcast<u32>(13i)));
                let _e789 = (_e788 * 3266489917u);
                let _e803 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(1f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e811 = (((_e803.x * 1597334677u) ^ (_e803.y * 3812015801u)) ^ (_e803.z * 2798796415u));
                let _e815 = ((_e811 ^ (_e811 >> bitcast<u32>(15i))) * 2246822519u);
                let _e818 = (_e815 ^ (_e815 >> bitcast<u32>(13i)));
                let _e819 = (_e818 * 3266489917u);
                let _e834 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(0f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e842 = (((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u));
                let _e846 = ((_e842 ^ (_e842 >> bitcast<u32>(15i))) * 2246822519u);
                let _e849 = (_e846 ^ (_e846 >> bitcast<u32>(13i)));
                let _e850 = (_e849 * 3266489917u);
                let _e864 = bitcast<vec3<u32>>((vec3<i32>((_e638 + vec3<f32>(1f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e872 = (((_e864.x * 1597334677u) ^ (_e864.y * 3812015801u)) ^ (_e864.z * 2798796415u));
                let _e876 = ((_e872 ^ (_e872 >> bitcast<u32>(15i))) * 2246822519u);
                let _e879 = (_e876 ^ (_e876 >> bitcast<u32>(13i)));
                let _e880 = (_e879 * 3266489917u);
                let _e895 = mix(mix(mix((vec3<f32>(f32((_e661 & 65535u)), f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e691 & 65535u)), f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e704), mix((vec3<f32>(f32((_e724 & 65535u)), f32(((_e725 ^ (_e725 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e754 & 65535u)), f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e704), _e768), mix(mix((vec3<f32>(f32((_e788 & 65535u)), f32(((_e789 ^ (_e789 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e818 & 65535u)), f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e704), mix((vec3<f32>(f32((_e849 & 65535u)), f32(((_e850 ^ (_e850 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e879 & 65535u)), f32(((_e880 ^ (_e880 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e704), _e768), vec2(_e643.z));
                let _e902 = (_e232 / _e620);
                phi_8176_ = _e634;
                phi_8123_ = mix(_e895.y, 0.5f, _e629);
                phi_8117_ = ((0.7853982f * (_e623 * _e623)) * mix(clamp(((((1f - (_e248.y * _e895.x)) - _e902) / max((_e248.y * 0.35f), 0.04f)) + 0.5f), 0f, 1f), clamp(((1f - _e902) / max(_e248.y, 0.02f)), 0f, 1f), _e629));
            }
            let _e916 = phi_8176_;
            let _e918 = phi_8123_;
            let _e920 = phi_8117_;
            phi_8151_ = _e918;
            phi_8143_ = _e232;
            phi_8128_ = _e920;
            if (_e619 < 0.999f) {
                let _e924 = floor((_e603 / vec3(_e535)));
                let _e927 = bitcast<vec3<u32>>((vec3<i32>(_e924) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e935 = (((_e927.x * 1597334677u) ^ (_e927.y * 3812015801u)) ^ (_e927.z * 2798796415u));
                let _e939 = ((_e935 ^ (_e935 >> bitcast<u32>(15i))) * 2246822519u);
                let _e942 = (_e939 ^ (_e939 >> bitcast<u32>(13i)));
                let _e943 = (_e942 * 3266489917u);
                let _e946 = (_e943 ^ (_e943 >> bitcast<u32>(16i)));
                let _e947 = (_e946 * 668265263u);
                let _e958 = (vec3<f32>(f32((_e942 & 65535u)), f32((_e946 & 65535u)), f32(((_e947 ^ (_e947 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                let _e963 = (((_e924 + vec3<f32>(0.5f, 0.5f, 0.5f)) + ((_e958 - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.5f)) * _e535);
                if (abs(_e537.y) < 0.9f) {
                    phi_8104_ = cross(_e537, vec3<f32>(0f, 1f, 0f));
                } else {
                    phi_8104_ = cross(_e537, vec3<f32>(1f, 0f, 0f));
                }
                let _e970 = phi_8104_;
                let _e971 = normalize(_e970);
                phi_8106_ = _e963;
                if (_e264.y > 0f) {
                    let _e978 = ((_e232 * 12.566f) + (_e958.x * 6.283f));
                    phi_8106_ = (_e963 + (((_e971 * cos(_e978)) + (cross(_e537, _e971) * sin(_e978))) * ((_e264.y * 0.3f) * _e535)));
                }
                let _e989 = phi_8106_;
                phi_8110_ = _e989;
                if (_e264.z > 0f) {
                    let _e992 = (_e232 * 4f);
                    let _e994 = (floor(_e992) * 7f);
                    let _e999 = bitcast<vec3<u32>>((vec3<i32>((_e924 + vec3<f32>(_e994, 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1007 = (((_e999.x * 1597334677u) ^ (_e999.y * 3812015801u)) ^ (_e999.z * 2798796415u));
                    let _e1011 = ((_e1007 ^ (_e1007 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1014 = (_e1011 ^ (_e1011 >> bitcast<u32>(13i)));
                    let _e1015 = (_e1014 * 3266489917u);
                    let _e1018 = (_e1015 ^ (_e1015 >> bitcast<u32>(16i)));
                    let _e1019 = (_e1018 * 668265263u);
                    let _e1036 = bitcast<vec3<u32>>((vec3<i32>((_e924 + vec3<f32>((_e994 + 7f), 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1044 = (((_e1036.x * 1597334677u) ^ (_e1036.y * 3812015801u)) ^ (_e1036.z * 2798796415u));
                    let _e1048 = ((_e1044 ^ (_e1044 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1051 = (_e1048 ^ (_e1048 >> bitcast<u32>(13i)));
                    let _e1052 = (_e1051 * 3266489917u);
                    let _e1055 = (_e1052 ^ (_e1052 >> bitcast<u32>(16i)));
                    let _e1056 = (_e1055 * 668265263u);
                    phi_8110_ = (_e989 + ((mix((vec3<f32>(f32((_e1014 & 65535u)), f32((_e1018 & 65535u)), f32(((_e1019 ^ (_e1019 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), (vec3<f32>(f32((_e1051 & 65535u)), f32((_e1055 & 65535u)), f32(((_e1056 ^ (_e1056 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), vec3(smoothstep(0f, 1f, fract(_e992)))) - vec3<f32>(0.5f, 0.5f, 0.5f)) * (((_e264.z * 0.4f) * _e535) * _e232)));
                }
                let _e1079 = phi_8110_;
                let _e1080 = (_e603 - _e1079);
                let _e1083 = (_e1080 - (_e537 * dot(_e1080, _e537)));
                let _e1088 = ((1f - (_e248.y * _e958.y)) * _e620);
                phi_8146_ = _e232;
                phi_8112_ = 0f;
                if (_e232 <= _e1088) {
                    let _e1091 = (_e232 / max(_e1088, 0.001f));
                    let _e1094 = ((mix(_e245.z, _e245.w, _e1091) * 0.5f) * _e535);
                    let _e1095 = length(_e1083);
                    if (_e1095 > 0.000000001f) {
                        phi_8111_ = (_e1083 / vec3(_e1095));
                    } else {
                        phi_8111_ = _e971;
                    }
                    let _e1100 = phi_8111_;
                    let _e1101 = dot(_e609, _e1100);
                    let _e1103 = dot(_e613, _e1100);
                    let _e1109 = (0.5f * max(sqrt(((_e1101 * _e1101) + (_e1103 * _e1103))), (_e535 * 0.001f)));
                    let _e1110 = max(_e1094, _e1109);
                    let _e1111 = (_e1094 / _e1110);
                    phi_8146_ = mix(_e1091, _e232, _e619);
                    phi_8112_ = (((1f - smoothstep((_e1110 - _e1109), (_e1110 + _e1109), _e1095)) * _e1111) * _e1111);
                }
                let _e1120 = phi_8146_;
                let _e1122 = phi_8112_;
                phi_8151_ = mix(_e958.z, _e918, _e619);
                phi_8143_ = _e1120;
                phi_8128_ = mix(_e1122, _e920, _e619);
            }
            let _e1127 = phi_8151_;
            let _e1129 = phi_8143_;
            let _e1131 = phi_8128_;
            phi_8168_ = _e916;
            phi_8152_ = _e601;
            phi_8150_ = _e1127;
            phi_8140_ = _e1129;
            phi_8139_ = _e1131;
            break;
        }
    }
    let _e1133 = phi_8168_;
    let _e1135 = phi_8152_;
    let _e1137 = phi_8150_;
    let _e1139 = phi_8140_;
    let _e1141 = phi_8139_;
    let _e1143 = global_18[3u];
    let _e1144 = floor(_e1143);
    let _e1145 = (_e1143 - _e1144);
    let _e1146 = !(_e238);
    let _e1148 = local_9;
    let _e1151 = ((_e1146 && _e1148) && !(_e242));
    phi_8184_ = _e1141;
    if (_e1151 && (_e1145 > 0.005f)) {
        phi_8184_ = (1f - pow((1f - min(_e1141, 0.999f)), (1f + ((_e1145 - 0.01f) * 8.163265f))));
    }
    let _e1162 = phi_8184_;
    let _e1166 = ((_e1151 && (_e1133 > 0.5f)) && (_e1144 >= 8f));
    phi_2962_ = _e1166;
    if _e1166 {
        let _e1167 = global_19;
        phi_2962_ = (abs(dot(normalize(_e1167), _e254)) > 0.45f);
    }
    let _e1173 = phi_2962_;
    phi_8185_ = _e1162;
    if _e1173 {
        let _e1177 = select(2f, 4f, ((_e1133 > 1.5f) && (_e1144 >= 16f)));
        let _e1180 = floor(((_e232 * _e1144) + 0.5f));
        if ((_e1180 - (floor((_e1180 / _e1177)) * _e1177)) > 0.5f) {
            discard;
        }
        phi_8185_ = (1f - pow((1f - min(_e1162, 0.999f)), _e1177));
    }
    let _e1191 = phi_8185_;
    if _e238 {
        let _e1192 = global_19;
        let _e1202 = global_12.member_1[7i][0u];
        let _e1203 = clamp(_e1202, 1f, 8f);
        let _e1204 = global_2;
        if (_e1203 < 1.5f) {
            let _e1210 = global_12.member_1[7i][1u];
            phi_8186_ = (vec2<f32>(5.588238f, 3.1416f) * _e1210);
        } else {
            phi_8186_ = vec2<f32>(0f, 0f);
        }
        let _e1213 = phi_8186_;
        let _e1223 = global_13[1u];
        if (floor((((_e1191 * mix(0.35f, 1f, smoothstep(0.03f, 0.3f, abs(dot(normalize(_e1192), _e254))))) * _e1203) + fract(((fract((52.982918f * fract(dot((_e1204.xy + _e1213), vec2<f32>(0.06711056f, 0.00583715f))))) + (_e1137 * 0.618034f)) + (_e1223 * 0.414214f))))) < 0.5f) {
            discard;
        }
        phi_8188_ = 1f;
    } else {
        phi_8189_ = _e1191;
        if _e239 {
            let _e1230 = global_19;
            phi_8189_ = (_e1191 * (smoothstep(0.72f, 0.95f, (1f - abs(dot(normalize(_e1230), _e254)))) * smoothstep(0.08f, 0.35f, abs(dot((_e257 * inverseSqrt(max(dot(_e257, _e257), 0.00000000000000000001f))), _e254)))));
        }
        let _e1246 = phi_8189_;
        phi_8188_ = _e1246;
    }
    let _e1248 = phi_8188_;
    if (_e1248 < 0.004f) {
        discard;
    }
    let _e1252 = global_12.member_1[3i];
    let _e1256 = global_12.member_1[4i];
    let _e1258 = (_e1137 - 0.5f);
    let _e1268 = global_18;
    let _e1270 = ((mix(_e1252.xyz, _e1256.xyz, vec3(pow(_e1139, 0.8f))) * max((1f + ((_e1258 * 2f) * _e248.z)), 0f)) * _e1268.xyz);
    if _e238 {
        phi_8190_ = 3f;
    } else {
        phi_8190_ = (((_e245.x * (_e245.z + _e245.w)) * 0.5f) / max(_e245.y, 0.00001f));
    }
    let _e1281 = phi_8190_;
    let _e1287 = (1f - exp(((_e1281 * (1f - (0.6f * _e1135))) * -0.2f)));
    if _e242 {
        phi_8191_ = 1f;
    } else {
        phi_8191_ = (1f - select(_e232, _e1139, _e238));
    }
    let _e1292 = phi_8191_;
    let _e1301 = max(mix(exp(((_e1287 * -2.5f) * _e1292)), 1f, (0.3f * sqrt(clamp(dot(_e1270, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f, 1f)))), 0.12f);
    phi_8272_ = _e1301;
    if _e238 {
        phi_8272_ = (_e1301 * mix(0.85f, 1f, _e1137));
    }
    let _e1305 = phi_8272_;
    let _e1306 = global_19;
    let _e1307 = normalize(_e1306);
    phi_3210_ = _e238;
    if _e238 {
        let _e1308 = global_20;
        phi_3210_ = !(_e1308);
    }
    let _e1311 = phi_3210_;
    phi_8195_ = _e1307;
    if _e1311 {
        phi_8195_ = -(_e1307);
    }
    let _e1314 = phi_8195_;
    let _e1315 = global_21;
    let _e1316 = normalize(_e1315);
    let _e1318 = global.member_4;
    let _e1320 = normalize(_e1318.xyz);
    let _e1322 = global_22[0u];
    let _e1323 = (_e1322 > 0.5f);
    let _e1328 = clamp(((_e245.x * 2f) / max((5f * _e1287), 1f)), 0.004f, 0.06f);
    let _e1331 = global.member_5[3u];
    phi_8265_ = 1f;
    phi_8264_ = _e1270;
    if ((_e1331 > 0.5f) && _e1323) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1337 = global.member_21[0u];
                let _e1338 = i32(_e1337);
                let _e1340 = global.member_20;
                let _e1345 = global.member_20[3u];
                let _e1346 = (dot(_e1340.xyz, _e252) + _e1345);
                phi_8196_ = 0i;
                loop {
                    let _e1348 = phi_8196_;
                    local_10 = _e1348;
                    local_11 = _e1348;
                    local_12 = _e1348;
                    local_13 = _e1348;
                    local_14 = _e1348;
                    local_15 = _e1348;
                    local_16 = _e1348;
                    local_17 = _e1348;
                    local_18 = _e1348;
                    let _e1350 = (_e1348 < (_e1338 - 1i));
                    phi_5432_ = _e1350;
                    if _e1350 {
                        let _e1353 = global.member_16[_e1348];
                        phi_5432_ = (_e1346 > _e1353);
                    }
                    let _e1356 = phi_5432_;
                    if _e1356 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_8196_ = (_e1348 + 1i);
                    }
                }
                let _e1360 = local_10;
                let _e1362 = global.member_16[_e1360];
                if (_e1346 > _e1362) {
                    phi_8218_ = vec3<f32>(1f, 1f, 1f);
                    phi_8217_ = 1f;
                    break;
                }
                let _e1366 = local_11;
                let _e1368 = global.member_18[_e1366];
                let _e1370 = (_e252 + (_e1314 * _e1368));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1374 = local_12;
                        let _e1376 = global.member_14[_e1374];
                        let _e1381 = (_e1376 * vec4<f32>(_e1370.x, _e1370.y, _e1370.z, 1f));
                        let _e1383 = (_e1381.x < 0f);
                        phi_5553_ = _e1383;
                        if !(_e1383) {
                            phi_5553_ = (_e1381.x > 1f);
                        }
                        let _e1387 = phi_5553_;
                        phi_5560_ = _e1387;
                        if !(_e1387) {
                            phi_5560_ = (_e1381.y < 0f);
                        }
                        let _e1392 = phi_5560_;
                        phi_5567_ = _e1392;
                        if !(_e1392) {
                            phi_5567_ = (_e1381.y > 1f);
                        }
                        let _e1397 = phi_5567_;
                        if _e1397 {
                            phi_8198_ = 1f;
                            break;
                        }
                        let _e1399 = local_13;
                        let _e1403 = local_14;
                        let _e1409 = global.member_23;
                        let _e1410 = _e1409.xy;
                        let _e1411 = (vec2<f32>(f32((_e1399 & 1i)), f32((_e1403 >> bitcast<u32>(1i)))) * _e1410);
                        let _e1416 = local_15;
                        let _e1418 = global.member_19[_e1416];
                        let _e1419 = (min(_e1381.z, 1f) - _e1418);
                        let _e1428 = (_e1328 * length(vec3<f32>(_e1376[0].z, _e1376[1].z, _e1376[2].z)));
                        let _e1430 = global.member_22;
                        let _e1431 = _e1430.xy;
                        let _e1432 = (_e1431 * 0.5f);
                        let _e1433 = (_e1411 + _e1432);
                        let _e1435 = ((_e1411 + _e1410) - _e1432);
                        let _e1438 = (_e1411 + (_e1381.xy * _e1410));
                        let _e1441 = clamp((_e1438 + (_e1431 * vec2<f32>(0f, 0.85f))), _e1433, _e1435);
                        let _e1443 = (_e1419 - (_e1428 * 0.18f));
                        let _e1448 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1441.x, _e1441.y, _e1443).xy, _e1443);
                        let _e1451 = clamp((_e1438 + (_e1431 * vec2<f32>(-0.74f, -0.43f))), _e1433, _e1435);
                        let _e1453 = (_e1419 - (_e1428 * 0.69f));
                        let _e1458 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1451.x, _e1451.y, _e1453).xy, _e1453);
                        let _e1462 = clamp((_e1438 + (_e1431 * vec2<f32>(0.74f, -0.43f))), _e1433, _e1435);
                        let _e1464 = (_e1419 - (_e1428 * 1.79f));
                        let _e1469 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1462.x, _e1462.y, _e1464).xy, _e1464);
                        phi_8198_ = (((_e1448 + _e1458) + _e1469) * 0.33333334f);
                        break;
                    }
                }
                let _e1473 = phi_8198_;
                local_7 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1475 = local_16;
                let _e1477 = local_7[_e1475];
                let _e1480 = local_17;
                let _e1482 = global.member_17[_e1480];
                phi_8215_ = _e1473;
                phi_8212_ = _e1477;
                if (_e1346 > _e1482) {
                    let _e1486 = ((_e1346 - _e1482) / (_e1362 - _e1482));
                    let _e1488 = local_18;
                    let _e1489 = (_e1488 + 1i);
                    if (_e1489 < _e1338) {
                        let _e1493 = global.member_18[_e1489];
                        let _e1495 = (_e252 + (_e1314 * _e1493));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1499 = global.member_14[_e1489];
                                let _e1504 = (_e1499 * vec4<f32>(_e1495.x, _e1495.y, _e1495.z, 1f));
                                let _e1506 = (_e1504.x < 0f);
                                phi_5717_ = _e1506;
                                if !(_e1506) {
                                    phi_5717_ = (_e1504.x > 1f);
                                }
                                let _e1510 = phi_5717_;
                                phi_5724_ = _e1510;
                                if !(_e1510) {
                                    phi_5724_ = (_e1504.y < 0f);
                                }
                                let _e1515 = phi_5724_;
                                phi_5731_ = _e1515;
                                if !(_e1515) {
                                    phi_5731_ = (_e1504.y > 1f);
                                }
                                let _e1520 = phi_5731_;
                                if _e1520 {
                                    phi_8203_ = 1f;
                                    break;
                                }
                                let _e1528 = global.member_23;
                                let _e1529 = _e1528.xy;
                                let _e1530 = (vec2<f32>(f32((_e1489 & 1i)), f32((_e1489 >> bitcast<u32>(1i)))) * _e1529);
                                let _e1535 = global.member_19[_e1489];
                                let _e1536 = (min(_e1504.z, 1f) - _e1535);
                                let _e1545 = (_e1328 * length(vec3<f32>(_e1499[0].z, _e1499[1].z, _e1499[2].z)));
                                let _e1547 = global.member_22;
                                let _e1548 = _e1547.xy;
                                let _e1549 = (_e1548 * 0.5f);
                                let _e1550 = (_e1530 + _e1549);
                                let _e1552 = ((_e1530 + _e1529) - _e1549);
                                let _e1555 = (_e1530 + (_e1504.xy * _e1529));
                                let _e1558 = clamp((_e1555 + (_e1548 * vec2<f32>(0f, 0.85f))), _e1550, _e1552);
                                let _e1560 = (_e1536 - (_e1545 * 0.18f));
                                let _e1565 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1558.x, _e1558.y, _e1560).xy, _e1560);
                                let _e1568 = clamp((_e1555 + (_e1548 * vec2<f32>(-0.74f, -0.43f))), _e1550, _e1552);
                                let _e1570 = (_e1536 - (_e1545 * 0.69f));
                                let _e1575 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1568.x, _e1568.y, _e1570).xy, _e1570);
                                let _e1579 = clamp((_e1555 + (_e1548 * vec2<f32>(0.74f, -0.43f))), _e1550, _e1552);
                                let _e1581 = (_e1536 - (_e1545 * 1.79f));
                                let _e1586 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1579.x, _e1579.y, _e1581).xy, _e1581);
                                phi_8203_ = (((_e1565 + _e1575) + _e1586) * 0.33333334f);
                                break;
                            }
                        }
                        let _e1590 = phi_8203_;
                        local_8 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1593 = local_8[_e1489];
                        phi_8216_ = mix(_e1473, _e1590, _e1486);
                        phi_8213_ = mix(_e1477, _e1593, vec3(_e1486));
                    } else {
                        phi_8216_ = mix(_e1473, 1f, _e1486);
                        phi_8213_ = _e1477;
                    }
                    let _e1598 = phi_8216_;
                    let _e1600 = phi_8213_;
                    phi_8215_ = _e1598;
                    phi_8212_ = _e1600;
                }
                let _e1602 = phi_8215_;
                let _e1604 = phi_8212_;
                let _e1607 = global.member_22[3u];
                phi_8218_ = select(vec3<f32>(1f, 1f, 1f), _e1604, vec3((_e1607 > 0.5f)));
                phi_8217_ = _e1602;
                break;
            }
        }
        let _e1612 = phi_8218_;
        let _e1614 = phi_8217_;
        phi_8265_ = _e1614;
        phi_8264_ = (_e1270 * _e1612);
    }
    let _e1617 = phi_8265_;
    let _e1619 = phi_8264_;
    let _e1621 = (0.06f + (_e1258 * 0.08f));
    let _e1622 = select(0.45f, 0.38f, _e238);
    let _e1625 = global.member_5;
    let _e1629 = global.member_4[3u];
    let _e1632 = clamp(dot(_e1316, _e1320), -1f, 1f);
    let _e1634 = clamp(dot(_e1316, _e254), -1f, 1f);
    let _e1635 = asin(_e1634);
    let _e1641 = max(cos((0.5f * abs((_e1635 - asin(_e1632))))), 0.05f);
    let _e1643 = (_e1320 - (_e1316 * _e1632));
    let _e1645 = (_e254 - (_e1316 * _e1634));
    let _e1648 = dot(_e1645, _e1645);
    let _e1652 = (dot(_e1643, _e1645) * inverseSqrt(max((dot(_e1643, _e1643) * _e1648), 0.000001f)));
    let _e1656 = sqrt(clamp((0.5f + (0.5f * _e1652)), 0f, 1f));
    let _e1657 = (_e1622 * _e1622);
    let _e1658 = (_e1632 + _e1634);
    let _e1659 = (2f * _e1621);
    let _e1660 = (_e1658 + _e1659);
    let _e1663 = (_e1657 * _e1657);
    let _e1664 = (1.9999615f * _e1663);
    let _e1667 = (_e1657 * 3.5448735f);
    let _e1677 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e1320, _e254))), 0f, 1f)), 0f, 1f));
    let _e1678 = (_e1677 * _e1677);
    let _e1687 = ((_e1657 * 0.5f) + 0.08f);
    let _e1688 = (_e1658 - _e1621);
    let _e1691 = (_e1687 * _e1687);
    let _e1694 = (2.5066283f * _e1687);
    let _e1700 = (_e1656 * (1f + (0.6451613f * (0.6f - (0.8f * _e1652)))));
    let _e1701 = (_e1700 * _e1700);
    let _e1707 = (1f - clamp((_e1641 * sqrt(clamp((1f - _e1701), 0f, 1f))), 0f, 1f));
    let _e1708 = (_e1707 * _e1707);
    let _e1712 = max(_e1619, vec3<f32>(0.0001f, 0.0001f, 0.0001f));
    let _e1724 = (0.95348f - (((0.95348f * _e1708) * _e1708) * _e1707));
    let _e1729 = (4f * _e1621);
    let _e1730 = (_e1658 - _e1729);
    let _e1733 = (7.999846f * _e1663);
    let _e1736 = (_e1657 * 7.089747f);
    let _e1740 = (1f - clamp((_e1641 * 0.5f), 0f, 1f));
    let _e1741 = (_e1740 * _e1740);
    let _e1744 = (((0.95348f * _e1741) * _e1741) * _e1740);
    let _e1753 = (0.95348f - _e1744);
    if _e1146 {
        let _e1763 = clamp(((dot(_e1314, _e1320) * 0.6f) + 0.4f), 0f, 1f);
        phi_8266_ = (_e1763 * _e1763);
    } else {
        phi_8266_ = mix(clamp(((dot((_e1645 * inverseSqrt(max(_e1648, 0.000001f))), _e1320) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e1632)), 0.33f);
    }
    let _e1776 = phi_8266_;
    let _e1780 = (_e1712 / vec3(max(dot(_e1619, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0.0001f)));
    let _e1785 = pow(_e1712, vec3<f32>(0.92f, 0.92f, 0.92f));
    let _e1788 = (_e248.w * 3.1415927f);
    let _e1793 = mix(0.5f, 1f, _e1305);
    let _e1797 = global.member_29[0u];
    if (_e1797 > 0.5f) {
        let _e1800 = global.member_29;
        let _e1807 = ((_e1800.z * _e1314.x) - (_e1800.w * _e1314.z));
        let _e1811 = ((_e1800.w * _e1314.x) + (_e1800.z * _e1314.z));
        let _e1815 = (1.092548f * _e1807);
        local_6 = array<f32, 9>(0.282095f, (0.488603f * _e1314.y), (0.488603f * _e1811), (0.488603f * _e1807), (_e1815 * _e1314.y), ((1.092548f * _e1314.y) * _e1811), (0.315392f * (((3f * _e1811) * _e1811) - 1f)), (_e1815 * _e1811), (0.546274f * ((_e1807 * _e1807) - (_e1314.y * _e1314.y))));
        phi_8289_ = vec3<f32>(0f, 0f, 0f);
        phi_8288_ = 0i;
        loop {
            let _e1830 = phi_8289_;
            let _e1832 = phi_8288_;
            local_19 = _e1830;
            if (_e1832 < 9i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e1836 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e1832, 0i)), 0i);
                let _e1839 = local_6[_e1832];
                phi_8289_ = (_e1830 + (_e1836.xyz * _e1839));
                phi_8288_ = (_e1832 + 1i);
            }
        }
        let _e1844 = local_19;
        let _e1848 = global.member_29[1u];
        phi_8290_ = (max(_e1844, vec3<f32>(0f, 0f, 0f)) * _e1848);
    } else {
        let _e1851 = global.member_9;
        let _e1854 = global.member_8;
        let _e1863 = global.member_8[3u];
        phi_8290_ = (mix(_e1851.xyz, _e1854.xyz, vec3(((_e1314.y * 0.5f) + 0.5f))) * _e1863);
    }
    let _e1866 = phi_8290_;
    let _e1869 = (((((((_e1785 * pow(_e1780, vec3(((1f - _e1617) * 0.35f)))) * _e1776) + (((vec3((((((exp((((-0.5f * _e1660) * _e1660) / _e1664)) / _e1667) * 0.25f) * _e1656) * (0.04652f + (((0.95348f * _e1678) * _e1678) * _e1677))) * 3f)) + (pow(_e1712, vec3((sqrt(clamp((1f - (_e1701 * 0.41623306f)), 0f, 1f)) / _e1641))) * ((((exp((((-0.5f * _e1688) * _e1688) / _e1691)) / _e1694) * exp(((-3.65f * _e1652) - 3.98f))) * _e1724) * _e1724))) + ((pow(_e1712, vec3((0.8f / _e1641))) * (((((exp((((-0.5f * _e1730) * _e1730) / _e1733)) / _e1736) * exp(((17f * _e1652) - 16.78f))) * _e1753) * _e1753) * (0.04652f + _e1744))) * 4f)) * _e1788)) * (_e1625.xyz * _e1629)) * _e1617) * _e1793) + ((_e1619 * _e1866) * _e1305));
    let _e1872 = global.member_13[3u];
    phi_8301_ = _e1869;
    if (_e1872 > 0.5f) {
        let _e1875 = global.member_11;
        let _e1880 = global.member_11[3u];
        let _e1882 = global_2;
        let _e1883 = _e1882.xy;
        let _e1885 = global.member_12;
        let _e1890 = global.member_13;
        let _e1893 = clamp(floor((_e1883 * _e1885.xy)), vec2<f32>(0f, 0f), (_e1890.xy - vec2<f32>(1f, 1f)));
        let _e1898 = global.member_12[2u];
        let _e1902 = global.member_12[3u];
        let _e1907 = global.member_13[2u];
        let _e1912 = global.member_13[1u];
        let _e1918 = global.member_13[0u];
        let _e1922 = u32(((((clamp(floor(((log2(max((dot(_e1875.xyz, _e252) + _e1880), 0.000001f)) * _e1898) + _e1902)), 0f, (_e1907 - 1f)) * _e1912) + _e1893.y) * _e1918) + _e1893.x));
        let _e1929 = global_10.member[(_e1922 >> bitcast<u32>(2i))][(_e1922 & 3u)];
        let _e1930 = (_e1929 & 65535u);
        phi_8302_ = _e1869;
        phi_8298_ = _e1930;
        loop {
            let _e1934 = phi_8302_;
            let _e1936 = phi_8298_;
            local_29 = _e1934;
            if (_e1936 < (_e1930 + (_e1929 >> bitcast<u32>(16i)))) {
                let _e1939 = (_e1936 / 3u);
                let _e1946 = global_11.member[(_e1939 >> bitcast<u32>(2i))][(_e1939 & 3u)];
                let _e1952 = ((_e1946 >> bitcast<u32>(((_e1936 - (_e1939 * 3u)) * 10u))) & 1023u);
                let _e1955 = global_6.member[_e1952];
                let _e1957 = (_e1955.xyz - _e252);
                let _e1958 = dot(_e1957, _e1957);
                let _e1960 = (_e1958 * _e1955.w);
                let _e1963 = clamp((1f - (_e1960 * _e1960)), 0f, 1f);
                let _e1966 = (_e1957 * inverseSqrt(max(_e1958, 0.00000001f)));
                let _e1969 = global_8.member[_e1952];
                let _e1972 = global_9.member[_e1952];
                let _e1980 = clamp(((dot(-(_e1966), _e1972.xyz) * _e1969.w) + _e1972.w), 0f, 1f);
                if _e1323 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1991 = global.member_21[2u];
                            let _e1992 = u32(_e1991);
                            if (_e1952 < _e1992) {
                                let _e1996 = global.member_26[_e1952];
                                let _e1999 = global.member_15[_e1952];
                                let _e2008 = (_e1996.z * max((_e1999 * vec4<f32>(_e252.x, _e252.y, _e252.z, 1f)).w, 0f));
                                let _e2011 = global.member_25[0u];
                                let _e2017 = global.member_25[1u];
                                let _e2020 = ((_e252 + (_e1314 * (_e2008 * _e2011))) + (_e1966 * (_e2008 * _e2017)));
                                let _e2025 = (_e1999 * vec4<f32>(_e2020.x, _e2020.y, _e2020.z, 1f));
                                if (_e2025.w <= 0f) {
                                    phi_8374_ = 1f;
                                    break;
                                }
                                let _e2030 = (_e2025.xyz / vec3(_e2025.w));
                                let _e2032 = (_e2030.x < 0f);
                                phi_6598_ = _e2032;
                                if !(_e2032) {
                                    phi_6598_ = (_e2030.x > 1f);
                                }
                                let _e2036 = phi_6598_;
                                phi_6605_ = _e2036;
                                if !(_e2036) {
                                    phi_6605_ = (_e2030.y < 0f);
                                }
                                let _e2041 = phi_6605_;
                                phi_6612_ = _e2041;
                                if !(_e2041) {
                                    phi_6612_ = (_e2030.y > 1f);
                                }
                                let _e2046 = phi_6612_;
                                phi_6619_ = _e2046;
                                if !(_e2046) {
                                    phi_6619_ = (_e2030.z > 1f);
                                }
                                let _e2051 = phi_6619_;
                                if _e2051 {
                                    phi_8374_ = 1f;
                                    break;
                                }
                                let _e2054 = _e1996.xy;
                                let _e2056 = global.member_23;
                                let _e2057 = _e2056.zw;
                                let _e2060 = global.member_25[3u];
                                let _e2062 = (_e2054 + (_e2030.xy * _e2057));
                                let _e2064 = global.member_22;
                                let _e2065 = _e2064.xy;
                                let _e2066 = (_e2065 * 0.5f);
                                let _e2067 = (_e2054 + _e2066);
                                let _e2069 = ((_e2054 + _e2057) - _e2066);
                                let _e2074 = vec4<f32>(_e2067.x, _e2067.y, _e2069.x, _e2069.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2078 = global.member_25[2u];
                                        let _e2079 = i32(_e2078);
                                        if (_e2079 > 0i) {
                                            let _e2084 = global.member_10[3u];
                                            let _e2092 = (fract((52.982918f * fract(dot((_e1883 + vec2((5.588238f * _e2084))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8373_ = vec2<f32>(cos(_e2092), sin(_e2092));
                                            phi_8371_ = 0f;
                                            phi_8370_ = 0f;
                                            phi_8369_ = 0i;
                                            loop {
                                                let _e2099 = phi_8373_;
                                                let _e2101 = phi_8371_;
                                                let _e2103 = phi_8370_;
                                                let _e2105 = phi_8369_;
                                                local_20 = _e2103;
                                                local_21 = _e2101;
                                                if (_e2105 < _e2079) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2109 = ((f32(_e2105) + 0.5f) * (1f / f32(_e2079)));
                                                    let _e2113 = (1f - (0.5f * _e2109));
                                                    let _e2118 = clamp((_e2062 + ((_e2099 * sqrt(_e2109)) * (_e2065 * _e2060))), _e2074.xy, _e2074.zw);
                                                    let _e2123 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2118.x, _e2118.y, _e2030.z).xy, _e2030.z);
                                                    phi_8373_ = vec2<f32>(((_e2099.x * -0.7373688f) - (_e2099.y * 0.6754903f)), ((_e2099.x * 0.6754903f) + (_e2099.y * -0.7373688f)));
                                                    phi_8371_ = (_e2101 + _e2113);
                                                    phi_8370_ = (_e2103 + (_e2113 * _e2123));
                                                    phi_8369_ = (_e2105 + 1i);
                                                }
                                            }
                                            let _e2138 = local_20;
                                            let _e2140 = local_21;
                                            phi_8372_ = (_e2138 / _e2140);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2145 = global.member_22[2u];
                                                let _e2146 = i32(_e2145);
                                                if (_e2146 <= 0i) {
                                                    let _e2150 = clamp(_e2062, _e2074.xy, _e2074.zw);
                                                    let _e2155 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2150.x, _e2150.y, _e2030.z).xy, _e2030.z);
                                                    phi_8368_ = _e2155;
                                                    break;
                                                }
                                                let _e2157 = ((_e2062 / _e2065) + vec2<f32>(0.5f, 0.5f));
                                                let _e2158 = floor(_e2157);
                                                let _e2159 = (_e2157 - _e2158);
                                                let _e2161 = (_e2146 == 1i);
                                                if _e2161 {
                                                    let _e2162 = (_e2159 * 2f);
                                                    local_2[0i] = (vec2<f32>(3f, 3f) - _e2162);
                                                    local_2[1i] = (vec2<f32>(1f, 1f) + _e2162);
                                                    let _e2168 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(2f, 2f) - _e2159) / _e2168) - vec2<f32>(1f, 1f));
                                                    let _e2172 = local_2[1i];
                                                    local_3[1i] = ((_e2159 / _e2172) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2176 = (_e2159 * 3f);
                                                    local_2[0i] = (vec2<f32>(4f, 4f) - _e2176);
                                                    local_2[1i] = vec2<f32>(7f, 7f);
                                                    local_2[2i] = (vec2<f32>(1f, 1f) + _e2176);
                                                    let _e2184 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2159 * 2f)) / _e2184) - vec2<f32>(2f, 2f));
                                                    let _e2189 = local_2[1i];
                                                    local_3[1i] = ((vec2<f32>(3f, 3f) + _e2159) / _e2189);
                                                    let _e2192 = local_2[2i];
                                                    local_3[2i] = ((_e2159 / _e2192) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2197 = select(3i, 2i, _e2161);
                                                phi_8361_ = 0f;
                                                phi_8358_ = 0i;
                                                loop {
                                                    let _e2199 = phi_8361_;
                                                    let _e2201 = phi_8358_;
                                                    local_22 = _e2199;
                                                    if (_e2201 < _e2197) {
                                                        phi_8367_ = _e2199;
                                                        phi_8364_ = 0i;
                                                        loop {
                                                            let _e2204 = phi_8367_;
                                                            let _e2206 = phi_8364_;
                                                            local_27 = _e2204;
                                                            if (_e2206 < _e2197) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2210 = local_3[_e2206][0u];
                                                                let _e2213 = local_3[_e2201][1u];
                                                                let _e2219 = clamp((_e2065 * ((_e2158 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2210, _e2213))), _e2074.xy, _e2074.zw);
                                                                let _e2222 = local_2[_e2206][0u];
                                                                let _e2225 = local_2[_e2201][1u];
                                                                let _e2231 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2219.x, _e2219.y, _e2030.z).xy, _e2030.z);
                                                                phi_8367_ = (_e2204 + ((_e2222 * _e2225) * _e2231));
                                                                phi_8364_ = (_e2206 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2846 = local_27;
                                                        phi_8361_ = _e2846;
                                                        phi_8358_ = (_e2201 + 1i);
                                                    }
                                                }
                                                let _e2237 = local_22;
                                                phi_8368_ = (_e2237 * select(0.0069444445f, 0.0625f, _e2161));
                                                break;
                                            }
                                        }
                                        let _e2240 = phi_8368_;
                                        phi_8372_ = _e2240;
                                        break;
                                    }
                                }
                                let _e2242 = phi_8372_;
                                phi_8374_ = _e2242;
                                break;
                            }
                            let _e2243 = (_e1952 - _e1992);
                            let _e2246 = global.member_21[3u];
                            if (_e2243 >= u32(_e2246)) {
                                phi_8374_ = 1f;
                                break;
                            }
                            let _e2251 = global.member_27[_e2243];
                            let _e2254 = global.member_28[_e2243];
                            let _e2256 = _e2251.xyz;
                            let _e2259 = (_e2251.w * length((_e252 - _e2256)));
                            let _e2262 = global.member_25[0u];
                            let _e2268 = global.member_25[1u];
                            let _e2272 = (((_e252 + (_e1314 * (_e2259 * _e2262))) + (_e1966 * (_e2259 * _e2268))) - _e2256);
                            let _e2273 = abs(_e2272);
                            let _e2276 = (_e2273.x >= _e2273.y);
                            phi_6691_ = _e2276;
                            if _e2276 {
                                phi_6691_ = (_e2273.x >= _e2273.z);
                            }
                            let _e2280 = phi_6691_;
                            if _e2280 {
                                phi_8340_ = select(1i, 0i, (_e2272.x > 0f));
                                phi_8338_ = _e2273.x;
                            } else {
                                let _e2285 = (_e2273.y >= _e2273.z);
                                if _e2285 {
                                    phi_8341_ = select(3i, 2i, (_e2272.y > 0f));
                                } else {
                                    phi_8341_ = select(5i, 4i, (_e2272.z > 0f));
                                }
                                let _e2293 = phi_8341_;
                                phi_8340_ = _e2293;
                                phi_8338_ = select(_e2273.z, _e2273.y, _e2285);
                            }
                            let _e2296 = phi_8340_;
                            let _e2298 = phi_8338_;
                            if (_e2298 <= 0f) {
                                phi_8374_ = 1f;
                                break;
                            }
                            local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                            let _e2301 = local_4[_e2296];
                            local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                            let _e2304 = local_5[_e2296];
                            let _e2309 = global.member_24[2u];
                            let _e2312 = (vec2<f32>(dot(_e2272, _e2301), dot(_e2272, _e2304)) / vec2((_e2298 * _e2309)));
                            let _e2316 = (_e2254.z + (_e2254.w / _e2298));
                            if (_e2316 > 1f) {
                                phi_8374_ = 1f;
                                break;
                            }
                            let _e2331 = global.member_24;
                            let _e2332 = _e2331.xy;
                            let _e2334 = (_e2254.xy + (vec2<f32>(f32((_e2296 - (i32(floor((f32(_e2296) / f32(3i)))) * 3i))), f32((_e2296 / 3i))) * _e2332));
                            let _e2344 = global.member_25[3u];
                            let _e2346 = (_e2334 + (vec2<f32>((0.5f + (0.5f * _e2312.x)), (0.5f - (0.5f * _e2312.y))) * _e2332));
                            let _e2348 = global.member_22;
                            let _e2349 = _e2348.xy;
                            let _e2350 = (_e2349 * 0.5f);
                            let _e2351 = (_e2334 + _e2350);
                            let _e2353 = ((_e2334 + _e2332) - _e2350);
                            let _e2358 = vec4<f32>(_e2351.x, _e2351.y, _e2353.x, _e2353.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e2362 = global.member_25[2u];
                                    let _e2363 = i32(_e2362);
                                    if (_e2363 > 0i) {
                                        let _e2368 = global.member_10[3u];
                                        let _e2376 = (fract((52.982918f * fract(dot((_e1883 + vec2((5.588238f * _e2368))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_8357_ = vec2<f32>(cos(_e2376), sin(_e2376));
                                        phi_8355_ = 0f;
                                        phi_8354_ = 0f;
                                        phi_8353_ = 0i;
                                        loop {
                                            let _e2383 = phi_8357_;
                                            let _e2385 = phi_8355_;
                                            let _e2387 = phi_8354_;
                                            let _e2389 = phi_8353_;
                                            local_23 = _e2387;
                                            local_24 = _e2385;
                                            if (_e2389 < _e2363) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2393 = ((f32(_e2389) + 0.5f) * (1f / f32(_e2363)));
                                                let _e2397 = (1f - (0.5f * _e2393));
                                                let _e2402 = clamp((_e2346 + ((_e2383 * sqrt(_e2393)) * (_e2349 * _e2344))), _e2358.xy, _e2358.zw);
                                                let _e2407 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2402.x, _e2402.y, _e2316).xy, _e2316);
                                                phi_8357_ = vec2<f32>(((_e2383.x * -0.7373688f) - (_e2383.y * 0.6754903f)), ((_e2383.x * 0.6754903f) + (_e2383.y * -0.7373688f)));
                                                phi_8355_ = (_e2385 + _e2397);
                                                phi_8354_ = (_e2387 + (_e2397 * _e2407));
                                                phi_8353_ = (_e2389 + 1i);
                                            }
                                        }
                                        let _e2422 = local_23;
                                        let _e2424 = local_24;
                                        phi_8356_ = (_e2422 / _e2424);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2429 = global.member_22[2u];
                                            let _e2430 = i32(_e2429);
                                            if (_e2430 <= 0i) {
                                                let _e2434 = clamp(_e2346, _e2358.xy, _e2358.zw);
                                                let _e2439 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2434.x, _e2434.y, _e2316).xy, _e2316);
                                                phi_8352_ = _e2439;
                                                break;
                                            }
                                            let _e2441 = ((_e2346 / _e2349) + vec2<f32>(0.5f, 0.5f));
                                            let _e2442 = floor(_e2441);
                                            let _e2443 = (_e2441 - _e2442);
                                            let _e2445 = (_e2430 == 1i);
                                            if _e2445 {
                                                let _e2446 = (_e2443 * 2f);
                                                local[0i] = (vec2<f32>(3f, 3f) - _e2446);
                                                local[1i] = (vec2<f32>(1f, 1f) + _e2446);
                                                let _e2452 = local[0i];
                                                local_1[0i] = (((vec2<f32>(2f, 2f) - _e2443) / _e2452) - vec2<f32>(1f, 1f));
                                                let _e2456 = local[1i];
                                                local_1[1i] = ((_e2443 / _e2456) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2460 = (_e2443 * 3f);
                                                local[0i] = (vec2<f32>(4f, 4f) - _e2460);
                                                local[1i] = vec2<f32>(7f, 7f);
                                                local[2i] = (vec2<f32>(1f, 1f) + _e2460);
                                                let _e2468 = local[0i];
                                                local_1[0i] = (((vec2<f32>(3f, 3f) - (_e2443 * 2f)) / _e2468) - vec2<f32>(2f, 2f));
                                                let _e2473 = local[1i];
                                                local_1[1i] = ((vec2<f32>(3f, 3f) + _e2443) / _e2473);
                                                let _e2476 = local[2i];
                                                local_1[2i] = ((_e2443 / _e2476) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2481 = select(3i, 2i, _e2445);
                                            phi_8345_ = 0f;
                                            phi_8342_ = 0i;
                                            loop {
                                                let _e2483 = phi_8345_;
                                                let _e2485 = phi_8342_;
                                                local_25 = _e2483;
                                                if (_e2485 < _e2481) {
                                                    phi_8351_ = _e2483;
                                                    phi_8348_ = 0i;
                                                    loop {
                                                        let _e2488 = phi_8351_;
                                                        let _e2490 = phi_8348_;
                                                        local_28 = _e2488;
                                                        if (_e2490 < _e2481) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2494 = local_1[_e2490][0u];
                                                            let _e2497 = local_1[_e2485][1u];
                                                            let _e2503 = clamp((_e2349 * ((_e2442 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2494, _e2497))), _e2358.xy, _e2358.zw);
                                                            let _e2506 = local[_e2490][0u];
                                                            let _e2509 = local[_e2485][1u];
                                                            let _e2515 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2503.x, _e2503.y, _e2316).xy, _e2316);
                                                            phi_8351_ = (_e2488 + ((_e2506 * _e2509) * _e2515));
                                                            phi_8348_ = (_e2490 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2865 = local_28;
                                                    phi_8345_ = _e2865;
                                                    phi_8342_ = (_e2485 + 1i);
                                                }
                                            }
                                            let _e2521 = local_25;
                                            phi_8352_ = (_e2521 * select(0.0069444445f, 0.0625f, _e2445));
                                            break;
                                        }
                                    }
                                    let _e2524 = phi_8352_;
                                    phi_8356_ = _e2524;
                                    break;
                                }
                            }
                            let _e2526 = phi_8356_;
                            phi_8374_ = _e2526;
                            break;
                        }
                    }
                    let _e2528 = phi_8374_;
                    phi_8375_ = _e2528;
                } else {
                    phi_8375_ = 1f;
                }
                let _e2530 = phi_8375_;
                let _e2532 = clamp(dot(_e1316, _e1966), -1f, 1f);
                let _e2538 = max(cos((0.5f * abs((_e1635 - asin(_e2532))))), 0.05f);
                let _e2540 = (_e1966 - (_e1316 * _e2532));
                let _e2546 = (dot(_e2540, _e1645) * inverseSqrt(max((dot(_e2540, _e2540) * _e1648), 0.000001f)));
                let _e2550 = sqrt(clamp((0.5f + (0.5f * _e2546)), 0f, 1f));
                let _e2551 = (_e2532 + _e1634);
                let _e2552 = (_e2551 + _e1659);
                let _e2566 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e1966, _e254))), 0f, 1f)), 0f, 1f));
                let _e2567 = (_e2566 * _e2566);
                let _e2575 = (_e2551 - _e1621);
                let _e2585 = (_e2550 * (1f + (0.6451613f * (0.6f - (0.8f * _e2546)))));
                let _e2586 = (_e2585 * _e2585);
                let _e2592 = (1f - clamp((_e2538 * sqrt(clamp((1f - _e2586), 0f, 1f))), 0f, 1f));
                let _e2593 = (_e2592 * _e2592);
                let _e2608 = (0.95348f - (((0.95348f * _e2593) * _e2593) * _e2592));
                let _e2613 = (_e2551 - _e1729);
                let _e2621 = (1f - clamp((_e2538 * 0.5f), 0f, 1f));
                let _e2622 = (_e2621 * _e2621);
                let _e2625 = (((0.95348f * _e2622) * _e2622) * _e2621);
                let _e2634 = (0.95348f - _e2625);
                if _e1146 {
                    let _e2644 = clamp(((dot(_e1314, _e1966) * 0.6f) + 0.4f), 0f, 1f);
                    phi_8419_ = (_e2644 * _e2644);
                } else {
                    phi_8419_ = mix(clamp(((dot((_e1645 * inverseSqrt(max(_e1648, 0.000001f))), _e1966) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e2532)), 0.33f);
                }
                let _e2657 = phi_8419_;
                local_26 = (_e1934 + ((((((_e1785 * pow(_e1780, vec3(((1f - _e2530) * 0.35f)))) * _e2657) + (((vec3((((((exp((((-0.5f * _e2552) * _e2552) / _e1664)) / _e1667) * 0.25f) * _e2550) * (0.04652f + (((0.95348f * _e2567) * _e2567) * _e2566))) * 3f)) + (pow(_e1712, vec3((sqrt(clamp((1f - (_e2586 * 0.41623306f)), 0f, 1f)) / _e2538))) * ((((exp((((-0.5f * _e2575) * _e2575) / _e1691)) / _e1694) * exp(((-3.65f * _e2546) - 3.98f))) * _e2608) * _e2608))) + ((pow(_e1712, vec3((0.8f / _e2538))) * (((((exp((((-0.5f * _e2613) * _e2613) / _e1733)) / _e1736) * exp(((17f * _e2546) - 16.78f))) * _e2634) * _e2634) * (0.04652f + _e2625))) * 4f)) * _e1788)) * (_e1969.xyz * ((((_e1963 * _e1963) * _e1980) * _e1980) / max(_e1958, 0.0001f)))) * _e2530) * _e1793));
                continue;
            } else {
                break;
            }
            continuing {
                let _e2832 = local_26;
                phi_8302_ = _e2832;
                phi_8298_ = (_e1936 + bitcast<u32>(1i));
            }
        }
        let _e2877 = local_29;
        phi_8301_ = _e2877;
    }
    let _e2673 = phi_8301_;
    let _e2675 = -(length(_e253));
    let _e2678 = global.member_7[3u];
    let _e2684 = global.member_9[3u];
    phi_8304_ = (1f - exp((_e2675 * _e2678)));
    if (_e2684 != 0f) {
        let _e2688 = (_e2684 * (_e252 - _e251).y);
        if (abs(_e2688) < 0.0001f) {
            phi_8299_ = (1f - (0.5f * _e2688));
        } else {
            phi_8299_ = ((1f - exp(min(-(_e2688), 60f))) / _e2688);
        }
        let _e2699 = phi_8299_;
        let _e2703 = global.member_6[1u];
        let _e2706 = global.member_6[3u];
        phi_8304_ = (1f - exp(((_e2675 * (_e2678 * exp(min((-(_e2684) * (_e2703 - _e2706)), 30f)))) * _e2699)));
    }
    let _e2717 = phi_8304_;
    let _e2719 = global.member_7;
    let _e2722 = mix(_e2673, _e2719.xyz, vec3(_e2717));
    let _e2725 = global.member_33[3u];
    phi_8305_ = _e2722;
    if (_e2725 > 0.5f) {
        phi_8305_ = (_e2722 / (vec3<f32>(1f, 1f, 1f) + _e2722));
    }
    let _e2730 = phi_8305_;
    global_23 = vec4<f32>(_e2730.x, _e2730.y, _e2730.z, _e1248);
    let _e2735 = global_25;
    let _e2736 = global_26;
    switch bitcast<i32>(0u) {
        default: {
            if (_e2736.w <= 0f) {
                phi_8334_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_8334_ = (((_e2736.xy / vec2(_e2736.w)) - (_e2735.xy / vec2(_e2735.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e2750 = phi_8334_;
    global_24 = _e2750;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(10) param_5: vec3<f32>, @location(3) param_6: vec4<f32>, @location(1) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(9) param_9: vec3<f32>, @location(5) param_10: vec4<f32>, @location(6) param_11: vec4<f32>, @location(7) param_12: vec4<f32>) -> FragmentOutput {
    global_2 = param;
    global_7 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_17 = param_5;
    global_18 = param_6;
    global_19 = param_7;
    global_20 = param_8;
    global_21 = param_9;
    global_22 = param_10;
    global_25 = param_11;
    global_26 = param_12;
    function_();
    let _e28 = global_23;
    let _e29 = global_24;
    return FragmentOutput(_e28, _e29);
}
