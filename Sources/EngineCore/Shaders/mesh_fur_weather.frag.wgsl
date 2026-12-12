// Generated from mesh_fur_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f618dc8b8186b24a
// glsl-fnv1a64: 4deb383ad85d5e70

diagnostic(off, derivative_uniformity);

struct type_18 {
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
    member_37: mat4x4<f32>,
    member_38: vec4<f32>,
    member_39: vec4<f32>,
}

struct type_33 {
    member: array<vec4<f32>, 1024>,
}

struct type_38 {
    member: array<vec4<u32>, 1024>,
}

struct type_43 {
    member: array<vec4<f32>, 8>,
    member_1: array<vec4<f32>, 8>,
}

struct type_48 {
    member: array<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_18;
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
var<uniform> global_6: type_33;
var<private> global_7: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_8: type_33;
@group(2) @binding(5) 
var<uniform> global_9: type_33;
@group(2) @binding(6) 
var<uniform> global_10: type_38;
@group(2) @binding(7) 
var<uniform> global_11: type_38;
@group(2) @binding(2) 
var<uniform> global_12: type_43;
var<private> global_13: vec4<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec2<f32>;
@group(2) @binding(10) 
var global_16: texture_2d<f32>;
var<private> global_17: vec3<f32>;
@group(2) @binding(27) 
var<storage> global_18: type_48;
var<private> global_19: vec3<f32>;
var<private> global_20: vec4<f32>;
var<private> global_21: bool;
var<private> global_22: vec3<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec4<f32>;
var<private> global_25: vec2<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec4<f32>;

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
    var local_9: array<f32, 4>;
    var phi_3208_: bool;
    var phi_4059_: bool;
    var phi_9047_: f32;
    var phi_9046_: f32;
    var phi_9085_: f32;
    var phi_9082_: f32;
    var phi_9086_: f32;
    var phi_9084_: f32;
    var phi_9083_: f32;
    var phi_9080_: f32;
    var phi_9077_: f32;
    var phi_9081_: f32;
    var phi_9079_: f32;
    var phi_9078_: f32;
    var phi_9109_: f32;
    var phi_9050_: vec3<f32>;
    var phi_9044_: f32;
    var phi_9048_: f32;
    var phi_9124_: f32;
    var phi_9071_: f32;
    var phi_9065_: f32;
    var phi_9052_: vec3<f32>;
    var phi_9054_: vec3<f32>;
    var phi_9058_: vec3<f32>;
    var phi_9059_: vec3<f32>;
    var phi_9094_: f32;
    var phi_9060_: f32;
    var phi_9099_: f32;
    var phi_9091_: f32;
    var phi_9076_: f32;
    var phi_9116_: f32;
    var phi_9100_: f32;
    var phi_9098_: f32;
    var phi_9088_: f32;
    var phi_9087_: f32;
    var local_10: bool;
    var phi_9132_: f32;
    var phi_3316_: bool;
    var phi_9133_: f32;
    var phi_9134_: vec2<f32>;
    var phi_9137_: f32;
    var phi_9136_: f32;
    var phi_5921_: bool;
    var phi_5928_: bool;
    var phi_5935_: bool;
    var phi_9138_: i32;
    var phi_9139_: f32;
    var phi_9155_: vec3<f32>;
    var phi_9161_: f32;
    var phi_9159_: f32;
    var phi_9158_: vec3<f32>;
    var phi_9162_: f32;
    var phi_9163_: f32;
    var phi_9284_: f32;
    var phi_3580_: bool;
    var phi_9167_: vec3<f32>;
    var phi_9168_: i32;
    var phi_6346_: bool;
    var local_11: i32;
    var local_12: i32;
    var local_13: i32;
    var phi_6467_: bool;
    var phi_6474_: bool;
    var phi_6481_: bool;
    var local_14: i32;
    var local_15: i32;
    var local_16: i32;
    var phi_9170_: f32;
    var local_17: i32;
    var local_18: i32;
    var local_19: i32;
    var phi_6631_: bool;
    var phi_6638_: bool;
    var phi_6645_: bool;
    var phi_9175_: f32;
    var phi_9188_: f32;
    var phi_9185_: vec3<f32>;
    var phi_9187_: f32;
    var phi_9184_: vec3<f32>;
    var phi_9190_: vec3<f32>;
    var phi_9189_: f32;
    var phi_9277_: f32;
    var phi_9276_: vec3<f32>;
    var phi_9278_: f32;
    var phi_9301_: vec3<f32>;
    var phi_9300_: i32;
    var local_20: vec3<f32>;
    var phi_9302_: vec3<f32>;
    var phi_9314_: vec3<f32>;
    var phi_9310_: u32;
    var phi_7512_: bool;
    var phi_7519_: bool;
    var phi_7526_: bool;
    var phi_7533_: bool;
    var phi_9392_: vec2<f32>;
    var phi_9390_: f32;
    var phi_9389_: f32;
    var phi_9388_: i32;
    var local_21: f32;
    var local_22: f32;
    var phi_9380_: f32;
    var phi_9377_: i32;
    var phi_9386_: f32;
    var phi_9383_: i32;
    var local_23: f32;
    var phi_9387_: f32;
    var phi_9391_: f32;
    var phi_7605_: bool;
    var phi_9360_: i32;
    var phi_9359_: i32;
    var phi_9357_: f32;
    var phi_9376_: vec2<f32>;
    var phi_9374_: f32;
    var phi_9373_: f32;
    var phi_9372_: i32;
    var local_24: f32;
    var local_25: f32;
    var phi_9364_: f32;
    var phi_9361_: i32;
    var phi_9370_: f32;
    var phi_9367_: i32;
    var local_26: f32;
    var phi_9371_: f32;
    var phi_9375_: f32;
    var phi_9393_: f32;
    var phi_9394_: f32;
    var phi_9438_: f32;
    var phi_9313_: vec3<f32>;
    var phi_9311_: f32;
    var phi_9316_: f32;
    var phi_9317_: vec3<f32>;
    var phi_9353_: vec2<f32>;
    var local_27: vec3<f32>;
    var local_28: f32;
    var local_29: f32;
    var local_30: vec3<f32>;

    let _e251 = global_13[0u];
    let _e253 = global_13[2u];
    let _e254 = (_e253 > 0.5f);
    phi_3208_ = _e254;
    if _e254 {
        phi_3208_ = (_e253 < 1.5f);
    }
    let _e257 = phi_3208_;
    let _e258 = (_e253 > 1.5f);
    let _e260 = global_13[3u];
    let _e261 = (_e260 > 0.5f);
    let _e264 = global_12.member_1[0i];
    let _e267 = global_12.member_1[2i];
    let _e269 = global.member_6;
    let _e270 = _e269.xyz;
    let _e271 = global_7;
    let _e272 = (_e270 - _e271);
    let _e273 = normalize(_e272);
    let _e274 = dpdx(_e271);
    let _e275 = dpdy(_e271);
    let _e276 = cross(_e274, _e275);
    switch bitcast<i32>(0u) {
        default: {
            phi_4059_ = _e254;
            if _e254 {
                phi_4059_ = (_e253 < 1.5f);
            }
            let _e280 = phi_4059_;
            let _e283 = global_12.member_1[1i];
            let _e284 = global_14;
            let _e285 = dpdx(_e284);
            let _e286 = dpdy(_e284);
            let _e288 = global_15[0u];
            let _e289 = dpdx(_e288);
            let _e290 = dpdy(_e288);
            let _e291 = vec2<f32>(_e289, _e290);
            let _e295 = global_12.member_1[6i][2u];
            let _e297 = !(_e258);
            phi_9046_ = 1f;
            local_10 = _e297;
            if ((_e295 > 0.5f) && _e297) {
                let _e299 = global_15;
                let _e300 = textureSample(global_16, global_5, _e299);
                let _e305 = global_12.member_1[6i][3u];
                phi_9047_ = _e300.x;
                if (_e305 > 0.5f) {
                    phi_9047_ = (1f - _e300.x);
                }
                let _e309 = phi_9047_;
                phi_9046_ = _e309;
            }
            let _e311 = phi_9046_;
            if _e261 {
                if (_e311 < 0.02f) {
                    phi_9116_ = 0f;
                    phi_9100_ = 0f;
                    phi_9098_ = 0.5f;
                    phi_9088_ = 0f;
                    phi_9087_ = 0f;
                    break;
                }
                let _e320 = bitcast<vec3<u32>>((vec3<i32>(floor((_e284 / vec3(max(_e264.y, 0.00001f))))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e328 = (((_e320.x * 1597334677u) ^ (_e320.y * 3812015801u)) ^ (_e320.z * 2798796415u));
                let _e332 = ((_e328 ^ (_e328 >> bitcast<u32>(15i))) * 2246822519u);
                let _e336 = ((_e332 ^ (_e332 >> bitcast<u32>(13i))) * 3266489917u);
                let _e340 = ((_e336 ^ (_e336 >> bitcast<u32>(16i))) * 668265263u);
                phi_9116_ = 0f;
                phi_9100_ = 0f;
                phi_9098_ = (vec3<f32>(f32(), f32(), f32(((_e340 ^ (_e340 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).z;
                phi_9088_ = 0f;
                phi_9087_ = 1f;
                break;
            }
            if _e280 {
                let _e352 = global_12.member_1[4i][3u];
                let _e353 = max(_e352, 1f);
                let _e354 = (_e288 * _e353);
                let _e356 = (length(_e291) * _e353);
                let _e358 = global_13[1u];
                let _e362 = smoothstep(0.45f, 1.3f, _e356);
                let _e374 = ((min(mix(_e264.z, _e264.w, _e251), 1f) * clamp(((1f - _e251) / max(_e267.y, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e251)));
                phi_9086_ = 0.5f;
                phi_9084_ = _e251;
                phi_9083_ = _e374;
                if (_e362 < 0.999f) {
                    let _e380 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e354), floor((_e358 * 65535f)), 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e388 = (((_e380.x * 1597334677u) ^ (_e380.y * 3812015801u)) ^ (_e380.z * 2798796415u));
                    let _e392 = ((_e388 ^ (_e388 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e395 = (_e392 ^ (_e392 >> bitcast<u32>(13i)));
                    let _e396 = (_e395 * 3266489917u);
                    let _e399 = (_e396 ^ (_e396 >> bitcast<u32>(16i)));
                    let _e400 = (_e399 * 668265263u);
                    let _e411 = (vec3<f32>(f32((_e395 & 65535u)), f32((_e399 & 65535u)), f32(((_e400 ^ (_e400 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e421 = (1f - (_e267.y * _e411.y));
                    phi_9085_ = _e251;
                    phi_9082_ = 0f;
                    if (_e251 <= _e421) {
                        let _e424 = (_e251 / max(_e421, 0.001f));
                        let _e426 = (mix(_e264.z, _e264.w, _e424) * 0.5f);
                        let _e428 = (0.5f * max(_e356, 0.0001f));
                        let _e429 = max(_e426, _e428);
                        phi_9085_ = mix(_e424, _e251, _e362);
                        phi_9082_ = (((1f - smoothstep((_e429 - _e428), (_e429 + _e428), abs(((fract(_e354) - 0.5f) + ((_e411.x - 0.5f) * 0.3f))))) * (_e426 / _e429)) * (1f - smoothstep(0.75f, 1f, _e424)));
                    }
                    let _e441 = phi_9085_;
                    let _e443 = phi_9082_;
                    phi_9086_ = mix(_e411.z, 0.5f, _e362);
                    phi_9084_ = _e441;
                    phi_9083_ = mix(_e443, _e374, _e362);
                }
                let _e448 = phi_9086_;
                let _e450 = phi_9084_;
                let _e452 = phi_9083_;
                phi_9116_ = 0f;
                phi_9100_ = 0f;
                phi_9098_ = _e448;
                phi_9088_ = _e450;
                phi_9087_ = _e452;
                break;
            }
            if _e258 {
                let _e453 = length(_e291);
                let _e455 = max(_e267.y, 0.3f);
                let _e456 = smoothstep(0.45f, 1.3f, _e453);
                let _e468 = ((min(mix(_e264.z, _e264.w, _e251), 1f) * clamp(((1f - _e251) / max(_e455, 0.02f)), 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e251)));
                phi_9081_ = 0.5f;
                phi_9079_ = _e251;
                phi_9078_ = _e468;
                if (_e456 < 0.999f) {
                    let _e474 = bitcast<vec3<u32>>((vec3<i32>(vec3<f32>(floor(_e288), 3f, 7f)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e482 = (((_e474.x * 1597334677u) ^ (_e474.y * 3812015801u)) ^ (_e474.z * 2798796415u));
                    let _e486 = ((_e482 ^ (_e482 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e489 = (_e486 ^ (_e486 >> bitcast<u32>(13i)));
                    let _e490 = (_e489 * 3266489917u);
                    let _e493 = (_e490 ^ (_e490 >> bitcast<u32>(16i)));
                    let _e494 = (_e493 * 668265263u);
                    let _e505 = (vec3<f32>(f32((_e489 & 65535u)), f32((_e493 & 65535u)), f32(((_e494 ^ (_e494 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                    let _e515 = (1f - (_e455 * _e505.y));
                    phi_9080_ = _e251;
                    phi_9077_ = 0f;
                    if (_e251 <= _e515) {
                        let _e518 = (_e251 / max(_e515, 0.001f));
                        let _e520 = (mix(_e264.z, _e264.w, _e518) * 0.5f);
                        let _e522 = (0.5f * max(_e453, 0.0001f));
                        let _e523 = max(_e520, _e522);
                        phi_9080_ = mix(_e518, _e251, _e456);
                        phi_9077_ = (((1f - smoothstep((_e523 - _e522), (_e523 + _e522), abs(((fract(_e288) - 0.5f) + ((_e505.x - 0.5f) * 0.3f))))) * (_e520 / _e523)) * (1f - smoothstep(0.75f, 1f, _e518)));
                    }
                    let _e535 = phi_9080_;
                    let _e537 = phi_9077_;
                    phi_9081_ = mix(_e505.z, 0.5f, _e456);
                    phi_9079_ = _e535;
                    phi_9078_ = mix(_e537, _e468, _e456);
                }
                let _e542 = phi_9081_;
                let _e544 = phi_9079_;
                let _e546 = phi_9078_;
                phi_9116_ = 0f;
                phi_9100_ = 0f;
                phi_9098_ = _e542;
                phi_9088_ = _e544;
                phi_9087_ = (((_e546 * 0.6f) * smoothstep(0f, 0.35f, _e251)) * (1f - smoothstep(0.3f, 0.9f, _e453)));
                break;
            }
            let _e554 = max(_e264.y, 0.00001f);
            let _e555 = global_17;
            let _e556 = normalize(_e555);
            phi_9109_ = 0f;
            phi_9050_ = _e284;
            phi_9044_ = 1f;
            if (_e283.x > 0f) {
                let _e559 = (_e554 * 4f);
                let _e562 = floor((_e284 / vec3(_e559)));
                let _e567 = bitcast<vec3<u32>>((vec3<i32>((_e562 + vec3<f32>(31f, 17f, 5f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e575 = (((_e567.x * 1597334677u) ^ (_e567.y * 3812015801u)) ^ (_e567.z * 2798796415u));
                let _e579 = ((_e575 ^ (_e575 >> bitcast<u32>(15i))) * 2246822519u);
                let _e582 = (_e579 ^ (_e579 >> bitcast<u32>(13i)));
                let _e583 = (_e582 * 3266489917u);
                let _e586 = (_e583 ^ (_e583 >> bitcast<u32>(16i)));
                let _e587 = (_e586 * 668265263u);
                let _e602 = (((_e562 + vec3<f32>(0.5f, 0.5f, 0.5f)) + (((vec3<f32>(f32((_e582 & 65535u)), f32((_e586 & 65535u)), f32(((_e587 ^ (_e587 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)) - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.6f)) * _e559);
                let _e606 = (_e602 - (_e556 * dot((_e602 - _e284), _e556)));
                let _e607 = (_e284 - _e606);
                let _e616 = (1f / (1f - min(((_e283.x * _e251) * 0.85f), 0.9f)));
                phi_9109_ = (_e283.x * smoothstep(0.15f, 0.6f, (length(_e607) / _e559)));
                phi_9050_ = (_e606 + (_e607 * _e616));
                phi_9044_ = _e616;
            }
            let _e620 = phi_9109_;
            let _e622 = phi_9050_;
            let _e624 = phi_9044_;
            let _e628 = ((_e285 - (_e556 * dot(_e285, _e556))) * _e624);
            let _e632 = ((_e286 - (_e556 * dot(_e286, _e556))) * _e624);
            let _e637 = (sqrt(max(dot(_e628, _e628), dot(_e632, _e632))) / _e554);
            let _e638 = smoothstep(0.6f, 1.6f, _e637);
            let _e639 = min(_e311, 1f);
            let _e642 = mix(_e264.z, _e264.w, _e251);
            phi_9124_ = 0f;
            phi_9071_ = 0.5f;
            phi_9065_ = 0f;
            if ((_e638 > 0.001f) && (_e639 > 0.01f)) {
                let _e648 = smoothstep(2f, 5f, _e637);
                if (_e638 >= 1f) {
                    phi_9048_ = (1f + step(1f, _e648));
                } else {
                    phi_9048_ = 0f;
                }
                let _e653 = phi_9048_;
                let _e656 = (_e284 / vec3((_e554 * 3f)));
                let _e657 = floor(_e656);
                let _e658 = (_e656 - _e657);
                let _e662 = ((_e658 * _e658) * (vec3<f32>(3f, 3f, 3f) - (_e658 * 2f)));
                let _e665 = bitcast<vec3<u32>>((vec3<i32>(_e657) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e673 = (((_e665.x * 1597334677u) ^ (_e665.y * 3812015801u)) ^ (_e665.z * 2798796415u));
                let _e677 = ((_e673 ^ (_e673 >> bitcast<u32>(15i))) * 2246822519u);
                let _e680 = (_e677 ^ (_e677 >> bitcast<u32>(13i)));
                let _e681 = (_e680 * 3266489917u);
                let _e695 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(1f, 0f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e703 = (((_e695.x * 1597334677u) ^ (_e695.y * 3812015801u)) ^ (_e695.z * 2798796415u));
                let _e707 = ((_e703 ^ (_e703 >> bitcast<u32>(15i))) * 2246822519u);
                let _e710 = (_e707 ^ (_e707 >> bitcast<u32>(13i)));
                let _e711 = (_e710 * 3266489917u);
                let _e723 = vec2(_e662.x);
                let _e728 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(0f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e736 = (((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u));
                let _e740 = ((_e736 ^ (_e736 >> bitcast<u32>(15i))) * 2246822519u);
                let _e743 = (_e740 ^ (_e740 >> bitcast<u32>(13i)));
                let _e744 = (_e743 * 3266489917u);
                let _e758 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(1f, 1f, 0f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e766 = (((_e758.x * 1597334677u) ^ (_e758.y * 3812015801u)) ^ (_e758.z * 2798796415u));
                let _e770 = ((_e766 ^ (_e766 >> bitcast<u32>(15i))) * 2246822519u);
                let _e773 = (_e770 ^ (_e770 >> bitcast<u32>(13i)));
                let _e774 = (_e773 * 3266489917u);
                let _e787 = vec2(_e662.y);
                let _e792 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(0f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e800 = (((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u));
                let _e804 = ((_e800 ^ (_e800 >> bitcast<u32>(15i))) * 2246822519u);
                let _e807 = (_e804 ^ (_e804 >> bitcast<u32>(13i)));
                let _e808 = (_e807 * 3266489917u);
                let _e822 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(1f, 0f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e830 = (((_e822.x * 1597334677u) ^ (_e822.y * 3812015801u)) ^ (_e822.z * 2798796415u));
                let _e834 = ((_e830 ^ (_e830 >> bitcast<u32>(15i))) * 2246822519u);
                let _e837 = (_e834 ^ (_e834 >> bitcast<u32>(13i)));
                let _e838 = (_e837 * 3266489917u);
                let _e853 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(0f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e861 = (((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u));
                let _e865 = ((_e861 ^ (_e861 >> bitcast<u32>(15i))) * 2246822519u);
                let _e868 = (_e865 ^ (_e865 >> bitcast<u32>(13i)));
                let _e869 = (_e868 * 3266489917u);
                let _e883 = bitcast<vec3<u32>>((vec3<i32>((_e657 + vec3<f32>(1f, 1f, 1f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e891 = (((_e883.x * 1597334677u) ^ (_e883.y * 3812015801u)) ^ (_e883.z * 2798796415u));
                let _e895 = ((_e891 ^ (_e891 >> bitcast<u32>(15i))) * 2246822519u);
                let _e898 = (_e895 ^ (_e895 >> bitcast<u32>(13i)));
                let _e899 = (_e898 * 3266489917u);
                let _e914 = mix(mix(mix((vec3<f32>(f32((_e680 & 65535u)), f32(((_e681 ^ (_e681 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e710 & 65535u)), f32(((_e711 ^ (_e711 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e723), mix((vec3<f32>(f32((_e743 & 65535u)), f32(((_e744 ^ (_e744 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e773 & 65535u)), f32(((_e774 ^ (_e774 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e723), _e787), mix(mix((vec3<f32>(f32((_e807 & 65535u)), f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e837 & 65535u)), f32(((_e838 ^ (_e838 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e723), mix((vec3<f32>(f32((_e868 & 65535u)), f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, (vec3<f32>(f32((_e898 & 65535u)), f32(((_e899 ^ (_e899 >> bitcast<u32>(16i))) & 65535u)), f32()) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)).xy, _e723), _e787), vec2(_e662.z));
                let _e921 = (_e251 / _e639);
                phi_9124_ = _e653;
                phi_9071_ = mix(_e914.y, 0.5f, _e648);
                phi_9065_ = ((0.7853982f * (_e642 * _e642)) * mix(clamp(((((1f - (_e267.y * _e914.x)) - _e921) / max((_e267.y * 0.35f), 0.04f)) + 0.5f), 0f, 1f), clamp(((1f - _e921) / max(_e267.y, 0.02f)), 0f, 1f), _e648));
            }
            let _e935 = phi_9124_;
            let _e937 = phi_9071_;
            let _e939 = phi_9065_;
            phi_9099_ = _e937;
            phi_9091_ = _e251;
            phi_9076_ = _e939;
            if (_e638 < 0.999f) {
                let _e943 = floor((_e622 / vec3(_e554)));
                let _e946 = bitcast<vec3<u32>>((vec3<i32>(_e943) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e954 = (((_e946.x * 1597334677u) ^ (_e946.y * 3812015801u)) ^ (_e946.z * 2798796415u));
                let _e958 = ((_e954 ^ (_e954 >> bitcast<u32>(15i))) * 2246822519u);
                let _e961 = (_e958 ^ (_e958 >> bitcast<u32>(13i)));
                let _e962 = (_e961 * 3266489917u);
                let _e965 = (_e962 ^ (_e962 >> bitcast<u32>(16i)));
                let _e966 = (_e965 * 668265263u);
                let _e977 = (vec3<f32>(f32((_e961 & 65535u)), f32((_e965 & 65535u)), f32(((_e966 ^ (_e966 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f));
                let _e982 = (((_e943 + vec3<f32>(0.5f, 0.5f, 0.5f)) + ((_e977 - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.5f)) * _e554);
                if (abs(_e556.y) < 0.9f) {
                    phi_9052_ = cross(_e556, vec3<f32>(0f, 1f, 0f));
                } else {
                    phi_9052_ = cross(_e556, vec3<f32>(1f, 0f, 0f));
                }
                let _e989 = phi_9052_;
                let _e990 = normalize(_e989);
                phi_9054_ = _e982;
                if (_e283.y > 0f) {
                    let _e997 = ((_e251 * 12.566f) + (_e977.x * 6.283f));
                    phi_9054_ = (_e982 + (((_e990 * cos(_e997)) + (cross(_e556, _e990) * sin(_e997))) * ((_e283.y * 0.3f) * _e554)));
                }
                let _e1008 = phi_9054_;
                phi_9058_ = _e1008;
                if (_e283.z > 0f) {
                    let _e1011 = (_e251 * 4f);
                    let _e1013 = (floor(_e1011) * 7f);
                    let _e1018 = bitcast<vec3<u32>>((vec3<i32>((_e943 + vec3<f32>(_e1013, 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1026 = (((_e1018.x * 1597334677u) ^ (_e1018.y * 3812015801u)) ^ (_e1018.z * 2798796415u));
                    let _e1030 = ((_e1026 ^ (_e1026 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1033 = (_e1030 ^ (_e1030 >> bitcast<u32>(13i)));
                    let _e1034 = (_e1033 * 3266489917u);
                    let _e1037 = (_e1034 ^ (_e1034 >> bitcast<u32>(16i)));
                    let _e1038 = (_e1037 * 668265263u);
                    let _e1055 = bitcast<vec3<u32>>((vec3<i32>((_e943 + vec3<f32>((_e1013 + 7f), 3f, 11f))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                    let _e1063 = (((_e1055.x * 1597334677u) ^ (_e1055.y * 3812015801u)) ^ (_e1055.z * 2798796415u));
                    let _e1067 = ((_e1063 ^ (_e1063 >> bitcast<u32>(15i))) * 2246822519u);
                    let _e1070 = (_e1067 ^ (_e1067 >> bitcast<u32>(13i)));
                    let _e1071 = (_e1070 * 3266489917u);
                    let _e1074 = (_e1071 ^ (_e1071 >> bitcast<u32>(16i)));
                    let _e1075 = (_e1074 * 668265263u);
                    phi_9058_ = (_e1008 + ((mix((vec3<f32>(f32((_e1033 & 65535u)), f32((_e1037 & 65535u)), f32(((_e1038 ^ (_e1038 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), (vec3<f32>(f32((_e1070 & 65535u)), f32((_e1074 & 65535u)), f32(((_e1075 ^ (_e1075 >> bitcast<u32>(15i))) & 65535u))) * vec3<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f)), vec3(smoothstep(0f, 1f, fract(_e1011)))) - vec3<f32>(0.5f, 0.5f, 0.5f)) * (((_e283.z * 0.4f) * _e554) * _e251)));
                }
                let _e1098 = phi_9058_;
                let _e1099 = (_e622 - _e1098);
                let _e1102 = (_e1099 - (_e556 * dot(_e1099, _e556)));
                let _e1107 = ((1f - (_e267.y * _e977.y)) * _e639);
                phi_9094_ = _e251;
                phi_9060_ = 0f;
                if (_e251 <= _e1107) {
                    let _e1110 = (_e251 / max(_e1107, 0.001f));
                    let _e1113 = ((mix(_e264.z, _e264.w, _e1110) * 0.5f) * _e554);
                    let _e1114 = length(_e1102);
                    if (_e1114 > 0.000000001f) {
                        phi_9059_ = (_e1102 / vec3(_e1114));
                    } else {
                        phi_9059_ = _e990;
                    }
                    let _e1119 = phi_9059_;
                    let _e1120 = dot(_e628, _e1119);
                    let _e1122 = dot(_e632, _e1119);
                    let _e1128 = (0.5f * max(sqrt(((_e1120 * _e1120) + (_e1122 * _e1122))), (_e554 * 0.001f)));
                    let _e1129 = max(_e1113, _e1128);
                    let _e1130 = (_e1113 / _e1129);
                    phi_9094_ = mix(_e1110, _e251, _e638);
                    phi_9060_ = (((1f - smoothstep((_e1129 - _e1128), (_e1129 + _e1128), _e1114)) * _e1130) * _e1130);
                }
                let _e1139 = phi_9094_;
                let _e1141 = phi_9060_;
                phi_9099_ = mix(_e977.z, _e937, _e638);
                phi_9091_ = _e1139;
                phi_9076_ = mix(_e1141, _e939, _e638);
            }
            let _e1146 = phi_9099_;
            let _e1148 = phi_9091_;
            let _e1150 = phi_9076_;
            phi_9116_ = _e935;
            phi_9100_ = _e620;
            phi_9098_ = _e1146;
            phi_9088_ = _e1148;
            phi_9087_ = _e1150;
            break;
        }
    }
    let _e1152 = phi_9116_;
    let _e1154 = phi_9100_;
    let _e1156 = phi_9098_;
    let _e1158 = phi_9088_;
    let _e1160 = phi_9087_;
    let _e1162 = global_20[3u];
    let _e1163 = floor(_e1162);
    let _e1164 = (_e1162 - _e1163);
    let _e1165 = !(_e257);
    let _e1167 = local_10;
    let _e1170 = ((_e1165 && _e1167) && !(_e261));
    phi_9132_ = _e1160;
    if (_e1170 && (_e1164 > 0.005f)) {
        phi_9132_ = (1f - pow((1f - min(_e1160, 0.999f)), (1f + ((_e1164 - 0.01f) * 8.163265f))));
    }
    let _e1181 = phi_9132_;
    let _e1185 = ((_e1170 && (_e1152 > 0.5f)) && (_e1163 >= 8f));
    phi_3316_ = _e1185;
    if _e1185 {
        let _e1186 = global_19;
        phi_3316_ = (abs(dot(normalize(_e1186), _e273)) > 0.45f);
    }
    let _e1192 = phi_3316_;
    phi_9133_ = _e1181;
    if _e1192 {
        let _e1196 = select(2f, 4f, ((_e1152 > 1.5f) && (_e1163 >= 16f)));
        let _e1199 = floor(((_e251 * _e1163) + 0.5f));
        if ((_e1199 - (floor((_e1199 / _e1196)) * _e1196)) > 0.5f) {
            discard;
        }
        phi_9133_ = (1f - pow((1f - min(_e1181, 0.999f)), _e1196));
    }
    let _e1210 = phi_9133_;
    if _e257 {
        let _e1211 = global_19;
        let _e1221 = global_12.member_1[7i][0u];
        let _e1222 = clamp(_e1221, 1f, 8f);
        let _e1223 = global_2;
        if (_e1222 < 1.5f) {
            let _e1229 = global_12.member_1[7i][1u];
            phi_9134_ = (vec2<f32>(5.588238f, 3.1416f) * _e1229);
        } else {
            phi_9134_ = vec2<f32>(0f, 0f);
        }
        let _e1232 = phi_9134_;
        let _e1242 = global_13[1u];
        if (floor((((_e1210 * mix(0.35f, 1f, smoothstep(0.03f, 0.3f, abs(dot(normalize(_e1211), _e273))))) * _e1222) + fract(((fract((52.982918f * fract(dot((_e1223.xy + _e1232), vec2<f32>(0.06711056f, 0.00583715f))))) + (_e1156 * 0.618034f)) + (_e1242 * 0.414214f))))) < 0.5f) {
            discard;
        }
        phi_9136_ = 1f;
    } else {
        phi_9137_ = _e1210;
        if _e258 {
            let _e1249 = global_19;
            phi_9137_ = (_e1210 * (smoothstep(0.72f, 0.95f, (1f - abs(dot(normalize(_e1249), _e273)))) * smoothstep(0.08f, 0.35f, abs(dot((_e276 * inverseSqrt(max(dot(_e276, _e276), 0.00000000000000000001f))), _e273)))));
        }
        let _e1265 = phi_9137_;
        phi_9136_ = _e1265;
    }
    let _e1267 = phi_9136_;
    if (_e1267 < 0.004f) {
        discard;
    }
    let _e1271 = global_12.member_1[3i];
    let _e1275 = global_12.member_1[4i];
    let _e1277 = (_e1156 - 0.5f);
    let _e1287 = global_20;
    let _e1289 = ((mix(_e1271.xyz, _e1275.xyz, vec3(pow(_e1158, 0.8f))) * max((1f + ((_e1277 * 2f) * _e267.z)), 0f)) * _e1287.xyz);
    let _e1290 = select(_e251, _e1158, _e257);
    switch bitcast<i32>(0u) {
        default: {
            let _e1294 = global.member_38[0u];
            let _e1297 = global.member_38[2u];
            if ((_e1294 + _e1297) <= 0f) {
                phi_9161_ = 1f;
                phi_9159_ = 1f;
                phi_9158_ = _e1289;
                break;
            }
            let _e1300 = global_19;
            let _e1301 = normalize(_e1300);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1305 = global.member_39[0u];
                    if (_e1305 < 0.5f) {
                        phi_9139_ = 1f;
                        break;
                    }
                    let _e1308 = global.member_37;
                    let _e1310 = (_e271 + (_e1301 * 0.04f));
                    let _e1315 = (_e1308 * vec4<f32>(_e1310.x, _e1310.y, _e1310.z, 1f));
                    let _e1317 = (_e1315.x <= 0f);
                    phi_5921_ = _e1317;
                    if !(_e1317) {
                        phi_5921_ = (_e1315.y <= 0f);
                    }
                    let _e1322 = phi_5921_;
                    phi_5928_ = _e1322;
                    if !(_e1322) {
                        phi_5928_ = (_e1315.x >= 1f);
                    }
                    let _e1326 = phi_5928_;
                    phi_5935_ = _e1326;
                    if !(_e1326) {
                        phi_5935_ = (_e1315.y >= 1f);
                    }
                    let _e1331 = phi_5935_;
                    if _e1331 {
                        phi_9139_ = 1f;
                        break;
                    }
                    let _e1334 = ((_e1315.xy * _e1305) - vec2<f32>(0.5f, 0.5f));
                    let _e1335 = floor(_e1334);
                    let _e1336 = (_e1334 - _e1335);
                    let _e1337 = i32(_e1305);
                    phi_9138_ = 0i;
                    loop {
                        let _e1339 = phi_9138_;
                        if (_e1339 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1349 = clamp((vec2<i32>(_e1335) + vec2<i32>((_e1339 & 1i), (_e1339 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1337 - 1i)));
                            let _e1356 = global_18.member[((_e1349.y * _e1337) + _e1349.x)];
                            let _e1360 = global.member_39[3u];
                            local_9[_e1339] = select(0f, 1f, (_e1315.z <= (_e1356 + _e1360)));
                            phi_9138_ = (_e1339 + 1i);
                        }
                    }
                    let _e1367 = local_9[0i];
                    let _e1369 = local_9[1i];
                    let _e1373 = local_9[2i];
                    let _e1375 = local_9[3i];
                    phi_9139_ = mix(mix(_e1367, _e1369, _e1336.x), mix(_e1373, _e1375, _e1336.x), _e1336.y);
                    break;
                }
            }
            let _e1380 = phi_9139_;
            if (_e1380 <= 0f) {
                phi_9161_ = 1f;
                phi_9159_ = 1f;
                phi_9158_ = _e1289;
                break;
            }
            let _e1382 = _e271.xz;
            let _e1383 = (_e1382 * 9f);
            let _e1384 = floor(_e1383);
            let _e1385 = (_e1383 - _e1384);
            let _e1389 = ((_e1385 * _e1385) * (vec2<f32>(3f, 3f) - (_e1385 * 2f)));
            let _e1393 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1384)) + vec2<i32>(32768i, 32768i)));
            let _e1399 = (((_e1393.x * 1597334677u) ^ (_e1393.y * 3812015801u)) * 1597334677u);
            let _e1410 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1384 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1416 = (((_e1410.x * 1597334677u) ^ (_e1410.y * 3812015801u)) * 1597334677u);
            let _e1429 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1384 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1435 = (((_e1429.x * 1597334677u) ^ (_e1429.y * 3812015801u)) * 1597334677u);
            let _e1446 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1384 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1452 = (((_e1446.x * 1597334677u) ^ (_e1446.y * 3812015801u)) * 1597334677u);
            let _e1463 = (_e1382 * 31f);
            let _e1464 = floor(_e1463);
            let _e1465 = (_e1463 - _e1464);
            let _e1469 = ((_e1465 * _e1465) * (vec2<f32>(3f, 3f) - (_e1465 * 2f)));
            let _e1473 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1464)) + vec2<i32>(32768i, 32768i)));
            let _e1479 = (((_e1473.x * 1597334677u) ^ (_e1473.y * 3812015801u)) * 1597334677u);
            let _e1490 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1464 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1496 = (((_e1490.x * 1597334677u) ^ (_e1490.y * 3812015801u)) * 1597334677u);
            let _e1509 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1464 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1515 = (((_e1509.x * 1597334677u) ^ (_e1509.y * 3812015801u)) * 1597334677u);
            let _e1526 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1464 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1532 = (((_e1526.x * 1597334677u) ^ (_e1526.y * 3812015801u)) * 1597334677u);
            let _e1554 = (((_e1297 * _e1380) * smoothstep(0f, 0.2f, ((_e1301.y + ((((mix(mix((f32(((_e1399 ^ (_e1399 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1416 ^ (_e1416 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1389.x), mix((f32(((_e1435 ^ (_e1435 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1452 ^ (_e1452 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1389.x), _e1389.y) * 0.6f) + (mix(mix((f32(((_e1479 ^ (_e1479 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1496 ^ (_e1496 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1469.x), mix((f32(((_e1515 ^ (_e1515 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1532 ^ (_e1532 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1469.x), _e1469.y) * 0.4f)) - 0.5f) * 0.4f)) - mix(1.05f, 0.2f, _e1297)))) * smoothstep(0.35f, 0.9f, _e1290));
            let _e1560 = (((_e1294 * _e1380) * mix(0.6f, 1f, clamp(_e1301.y, 0f, 1f))) * (1f - _e1554));
            let _e1568 = global.member_39[2u];
            if (_e1568 > 0f) {
                phi_9155_ = (vec3(_e1568) * vec3<f32>(1f, 0.95f, 0.9f));
            } else {
                phi_9155_ = vec3<f32>(0.86f, 0.88f, 0.92f);
            }
            let _e1573 = phi_9155_;
            phi_9161_ = ((1f + (1.5f * _e1560)) * (1f - (0.7f * _e1554)));
            phi_9159_ = mix(1f, 0.65f, _e1560);
            phi_9158_ = mix((_e1289 * mix(1f, 0.45f, _e1560)), _e1573, vec3(_e1554));
            break;
        }
    }
    let _e1580 = phi_9161_;
    let _e1582 = phi_9159_;
    let _e1584 = phi_9158_;
    if _e257 {
        phi_9162_ = 3f;
    } else {
        phi_9162_ = (((_e264.x * (_e264.z + _e264.w)) * 0.5f) / max(_e264.y, 0.00001f));
    }
    let _e1595 = phi_9162_;
    let _e1601 = (1f - exp(((_e1595 * (1f - (0.6f * _e1154))) * -0.2f)));
    if _e261 {
        phi_9163_ = 1f;
    } else {
        phi_9163_ = (1f - _e1290);
    }
    let _e1605 = phi_9163_;
    let _e1614 = max(mix(exp(((_e1601 * -2.5f) * _e1605)), 1f, (0.3f * sqrt(clamp(dot(_e1584, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f, 1f)))), 0.12f);
    phi_9284_ = _e1614;
    if _e257 {
        phi_9284_ = (_e1614 * mix(0.85f, 1f, _e1156));
    }
    let _e1618 = phi_9284_;
    let _e1619 = global_19;
    let _e1620 = normalize(_e1619);
    phi_3580_ = _e257;
    if _e257 {
        let _e1621 = global_21;
        phi_3580_ = !(_e1621);
    }
    let _e1624 = phi_3580_;
    phi_9167_ = _e1620;
    if _e1624 {
        phi_9167_ = -(_e1620);
    }
    let _e1627 = phi_9167_;
    let _e1628 = global_22;
    let _e1629 = normalize(_e1628);
    let _e1631 = global.member_4;
    let _e1633 = normalize(_e1631.xyz);
    let _e1635 = global_23[0u];
    let _e1636 = (_e1635 > 0.5f);
    let _e1641 = clamp(((_e264.x * 2f) / max((5f * _e1601), 1f)), 0.004f, 0.06f);
    let _e1644 = global.member_5[3u];
    phi_9277_ = 1f;
    phi_9276_ = _e1584;
    if ((_e1644 > 0.5f) && _e1636) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1650 = global.member_21[0u];
                let _e1651 = i32(_e1650);
                let _e1653 = global.member_20;
                let _e1658 = global.member_20[3u];
                let _e1659 = (dot(_e1653.xyz, _e271) + _e1658);
                phi_9168_ = 0i;
                loop {
                    let _e1661 = phi_9168_;
                    local_11 = _e1661;
                    local_12 = _e1661;
                    local_13 = _e1661;
                    local_14 = _e1661;
                    local_15 = _e1661;
                    local_16 = _e1661;
                    local_17 = _e1661;
                    local_18 = _e1661;
                    local_19 = _e1661;
                    let _e1663 = (_e1661 < (_e1651 - 1i));
                    phi_6346_ = _e1663;
                    if _e1663 {
                        let _e1666 = global.member_16[_e1661];
                        phi_6346_ = (_e1659 > _e1666);
                    }
                    let _e1669 = phi_6346_;
                    if _e1669 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_9168_ = (_e1661 + 1i);
                    }
                }
                let _e1673 = local_11;
                let _e1675 = global.member_16[_e1673];
                if (_e1659 > _e1675) {
                    phi_9190_ = vec3<f32>(1f, 1f, 1f);
                    phi_9189_ = 1f;
                    break;
                }
                let _e1679 = local_12;
                let _e1681 = global.member_18[_e1679];
                let _e1683 = (_e271 + (_e1627 * _e1681));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1687 = local_13;
                        let _e1689 = global.member_14[_e1687];
                        let _e1694 = (_e1689 * vec4<f32>(_e1683.x, _e1683.y, _e1683.z, 1f));
                        let _e1696 = (_e1694.x < 0f);
                        phi_6467_ = _e1696;
                        if !(_e1696) {
                            phi_6467_ = (_e1694.x > 1f);
                        }
                        let _e1700 = phi_6467_;
                        phi_6474_ = _e1700;
                        if !(_e1700) {
                            phi_6474_ = (_e1694.y < 0f);
                        }
                        let _e1705 = phi_6474_;
                        phi_6481_ = _e1705;
                        if !(_e1705) {
                            phi_6481_ = (_e1694.y > 1f);
                        }
                        let _e1710 = phi_6481_;
                        if _e1710 {
                            phi_9170_ = 1f;
                            break;
                        }
                        let _e1712 = local_14;
                        let _e1716 = local_15;
                        let _e1722 = global.member_23;
                        let _e1723 = _e1722.xy;
                        let _e1724 = (vec2<f32>(f32((_e1712 & 1i)), f32((_e1716 >> bitcast<u32>(1i)))) * _e1723);
                        let _e1729 = local_16;
                        let _e1731 = global.member_19[_e1729];
                        let _e1732 = (min(_e1694.z, 1f) - _e1731);
                        let _e1741 = (_e1641 * length(vec3<f32>(_e1689[0].z, _e1689[1].z, _e1689[2].z)));
                        let _e1743 = global.member_22;
                        let _e1744 = _e1743.xy;
                        let _e1745 = (_e1744 * 0.5f);
                        let _e1746 = (_e1724 + _e1745);
                        let _e1748 = ((_e1724 + _e1723) - _e1745);
                        let _e1751 = (_e1724 + (_e1694.xy * _e1723));
                        let _e1754 = clamp((_e1751 + (_e1744 * vec2<f32>(0f, 0.85f))), _e1746, _e1748);
                        let _e1756 = (_e1732 - (_e1741 * 0.18f));
                        let _e1761 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1754.x, _e1754.y, _e1756).xy, _e1756);
                        let _e1764 = clamp((_e1751 + (_e1744 * vec2<f32>(-0.74f, -0.43f))), _e1746, _e1748);
                        let _e1766 = (_e1732 - (_e1741 * 0.69f));
                        let _e1771 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1764.x, _e1764.y, _e1766).xy, _e1766);
                        let _e1775 = clamp((_e1751 + (_e1744 * vec2<f32>(0.74f, -0.43f))), _e1746, _e1748);
                        let _e1777 = (_e1732 - (_e1741 * 1.79f));
                        let _e1782 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1775.x, _e1775.y, _e1777).xy, _e1777);
                        phi_9170_ = (((_e1761 + _e1771) + _e1782) * 0.33333334f);
                        break;
                    }
                }
                let _e1786 = phi_9170_;
                local_7 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1788 = local_17;
                let _e1790 = local_7[_e1788];
                let _e1793 = local_18;
                let _e1795 = global.member_17[_e1793];
                phi_9187_ = _e1786;
                phi_9184_ = _e1790;
                if (_e1659 > _e1795) {
                    let _e1799 = ((_e1659 - _e1795) / (_e1675 - _e1795));
                    let _e1801 = local_19;
                    let _e1802 = (_e1801 + 1i);
                    if (_e1802 < _e1651) {
                        let _e1806 = global.member_18[_e1802];
                        let _e1808 = (_e271 + (_e1627 * _e1806));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1812 = global.member_14[_e1802];
                                let _e1817 = (_e1812 * vec4<f32>(_e1808.x, _e1808.y, _e1808.z, 1f));
                                let _e1819 = (_e1817.x < 0f);
                                phi_6631_ = _e1819;
                                if !(_e1819) {
                                    phi_6631_ = (_e1817.x > 1f);
                                }
                                let _e1823 = phi_6631_;
                                phi_6638_ = _e1823;
                                if !(_e1823) {
                                    phi_6638_ = (_e1817.y < 0f);
                                }
                                let _e1828 = phi_6638_;
                                phi_6645_ = _e1828;
                                if !(_e1828) {
                                    phi_6645_ = (_e1817.y > 1f);
                                }
                                let _e1833 = phi_6645_;
                                if _e1833 {
                                    phi_9175_ = 1f;
                                    break;
                                }
                                let _e1841 = global.member_23;
                                let _e1842 = _e1841.xy;
                                let _e1843 = (vec2<f32>(f32((_e1802 & 1i)), f32((_e1802 >> bitcast<u32>(1i)))) * _e1842);
                                let _e1848 = global.member_19[_e1802];
                                let _e1849 = (min(_e1817.z, 1f) - _e1848);
                                let _e1858 = (_e1641 * length(vec3<f32>(_e1812[0].z, _e1812[1].z, _e1812[2].z)));
                                let _e1860 = global.member_22;
                                let _e1861 = _e1860.xy;
                                let _e1862 = (_e1861 * 0.5f);
                                let _e1863 = (_e1843 + _e1862);
                                let _e1865 = ((_e1843 + _e1842) - _e1862);
                                let _e1868 = (_e1843 + (_e1817.xy * _e1842));
                                let _e1871 = clamp((_e1868 + (_e1861 * vec2<f32>(0f, 0.85f))), _e1863, _e1865);
                                let _e1873 = (_e1849 - (_e1858 * 0.18f));
                                let _e1878 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1871.x, _e1871.y, _e1873).xy, _e1873);
                                let _e1881 = clamp((_e1868 + (_e1861 * vec2<f32>(-0.74f, -0.43f))), _e1863, _e1865);
                                let _e1883 = (_e1849 - (_e1858 * 0.69f));
                                let _e1888 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1881.x, _e1881.y, _e1883).xy, _e1883);
                                let _e1892 = clamp((_e1868 + (_e1861 * vec2<f32>(0.74f, -0.43f))), _e1863, _e1865);
                                let _e1894 = (_e1849 - (_e1858 * 1.79f));
                                let _e1899 = textureSampleCompare(global_1, global_4, vec3<f32>(_e1892.x, _e1892.y, _e1894).xy, _e1894);
                                phi_9175_ = (((_e1878 + _e1888) + _e1899) * 0.33333334f);
                                break;
                            }
                        }
                        let _e1903 = phi_9175_;
                        local_8 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1906 = local_8[_e1802];
                        phi_9188_ = mix(_e1786, _e1903, _e1799);
                        phi_9185_ = mix(_e1790, _e1906, vec3(_e1799));
                    } else {
                        phi_9188_ = mix(_e1786, 1f, _e1799);
                        phi_9185_ = _e1790;
                    }
                    let _e1911 = phi_9188_;
                    let _e1913 = phi_9185_;
                    phi_9187_ = _e1911;
                    phi_9184_ = _e1913;
                }
                let _e1915 = phi_9187_;
                let _e1917 = phi_9184_;
                let _e1920 = global.member_22[3u];
                phi_9190_ = select(vec3<f32>(1f, 1f, 1f), _e1917, vec3((_e1920 > 0.5f)));
                phi_9189_ = _e1915;
                break;
            }
        }
        let _e1925 = phi_9190_;
        let _e1927 = phi_9189_;
        phi_9277_ = _e1927;
        phi_9276_ = (_e1584 * _e1925);
    }
    let _e1930 = phi_9277_;
    let _e1932 = phi_9276_;
    let _e1934 = (0.06f + (_e1277 * 0.08f));
    let _e1937 = (select(0.45f, 0.38f, _e257) * _e1582);
    let _e1940 = global.member_5;
    let _e1944 = global.member_4[3u];
    let _e1947 = clamp(dot(_e1629, _e1633), -1f, 1f);
    let _e1949 = clamp(dot(_e1629, _e273), -1f, 1f);
    let _e1950 = asin(_e1949);
    let _e1956 = max(cos((0.5f * abs((_e1950 - asin(_e1947))))), 0.05f);
    let _e1958 = (_e1633 - (_e1629 * _e1947));
    let _e1960 = (_e273 - (_e1629 * _e1949));
    let _e1963 = dot(_e1960, _e1960);
    let _e1967 = (dot(_e1958, _e1960) * inverseSqrt(max((dot(_e1958, _e1958) * _e1963), 0.000001f)));
    let _e1971 = sqrt(clamp((0.5f + (0.5f * _e1967)), 0f, 1f));
    let _e1972 = (_e1937 * _e1937);
    let _e1973 = (_e1947 + _e1949);
    let _e1974 = (2f * _e1934);
    let _e1975 = (_e1973 + _e1974);
    let _e1978 = (_e1972 * _e1972);
    let _e1979 = (1.9999615f * _e1978);
    let _e1982 = (_e1972 * 3.5448735f);
    let _e1992 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e1633, _e273))), 0f, 1f)), 0f, 1f));
    let _e1993 = (_e1992 * _e1992);
    let _e2002 = ((_e1972 * 0.5f) + 0.08f);
    let _e2003 = (_e1973 - _e1934);
    let _e2006 = (_e2002 * _e2002);
    let _e2009 = (2.5066283f * _e2002);
    let _e2015 = (_e1971 * (1f + (0.6451613f * (0.6f - (0.8f * _e1967)))));
    let _e2016 = (_e2015 * _e2015);
    let _e2022 = (1f - clamp((_e1956 * sqrt(clamp((1f - _e2016), 0f, 1f))), 0f, 1f));
    let _e2023 = (_e2022 * _e2022);
    let _e2027 = max(_e1932, vec3<f32>(0.0001f, 0.0001f, 0.0001f));
    let _e2039 = (0.95348f - (((0.95348f * _e2023) * _e2023) * _e2022));
    let _e2044 = (4f * _e1934);
    let _e2045 = (_e1973 - _e2044);
    let _e2048 = (7.999846f * _e1978);
    let _e2051 = (_e1972 * 7.089747f);
    let _e2055 = (1f - clamp((_e1956 * 0.5f), 0f, 1f));
    let _e2056 = (_e2055 * _e2055);
    let _e2059 = (((0.95348f * _e2056) * _e2056) * _e2055);
    let _e2068 = (0.95348f - _e2059);
    if _e1165 {
        let _e2078 = clamp(((dot(_e1627, _e1633) * 0.6f) + 0.4f), 0f, 1f);
        phi_9278_ = (_e2078 * _e2078);
    } else {
        phi_9278_ = mix(clamp(((dot((_e1960 * inverseSqrt(max(_e1963, 0.000001f))), _e1633) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e1947)), 0.33f);
    }
    let _e2091 = phi_9278_;
    let _e2095 = (_e2027 / vec3(max(dot(_e1932, vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0.0001f)));
    let _e2100 = pow(_e2027, vec3<f32>(0.92f, 0.92f, 0.92f));
    let _e2103 = ((_e267.w * _e1580) * 3.1415927f);
    let _e2108 = mix(0.5f, 1f, _e1618);
    let _e2112 = global.member_29[0u];
    if (_e2112 > 0.5f) {
        let _e2115 = global.member_29;
        let _e2122 = ((_e2115.z * _e1627.x) - (_e2115.w * _e1627.z));
        let _e2126 = ((_e2115.w * _e1627.x) + (_e2115.z * _e1627.z));
        let _e2130 = (1.092548f * _e2122);
        local_6 = array<f32, 9>(0.282095f, (0.488603f * _e1627.y), (0.488603f * _e2126), (0.488603f * _e2122), (_e2130 * _e1627.y), ((1.092548f * _e1627.y) * _e2126), (0.315392f * (((3f * _e2126) * _e2126) - 1f)), (_e2130 * _e2126), (0.546274f * ((_e2122 * _e2122) - (_e1627.y * _e1627.y))));
        phi_9301_ = vec3<f32>(0f, 0f, 0f);
        phi_9300_ = 0i;
        loop {
            let _e2145 = phi_9301_;
            let _e2147 = phi_9300_;
            local_20 = _e2145;
            if (_e2147 < 9i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e2151 = textureLoad(global_3, (vec2<i32>(496i, 256i) + vec2<i32>(_e2147, 0i)), 0i);
                let _e2154 = local_6[_e2147];
                phi_9301_ = (_e2145 + (_e2151.xyz * _e2154));
                phi_9300_ = (_e2147 + 1i);
            }
        }
        let _e2159 = local_20;
        let _e2163 = global.member_29[1u];
        phi_9302_ = (max(_e2159, vec3<f32>(0f, 0f, 0f)) * _e2163);
    } else {
        let _e2166 = global.member_9;
        let _e2169 = global.member_8;
        let _e2178 = global.member_8[3u];
        phi_9302_ = (mix(_e2166.xyz, _e2169.xyz, vec3(((_e1627.y * 0.5f) + 0.5f))) * _e2178);
    }
    let _e2181 = phi_9302_;
    let _e2184 = (((((((_e2100 * pow(_e2095, vec3(((1f - _e1930) * 0.35f)))) * _e2091) + (((vec3((((((exp((((-0.5f * _e1975) * _e1975) / _e1979)) / _e1982) * 0.25f) * _e1971) * (0.04652f + (((0.95348f * _e1993) * _e1993) * _e1992))) * 3f)) + (pow(_e2027, vec3((sqrt(clamp((1f - (_e2016 * 0.41623306f)), 0f, 1f)) / _e1956))) * ((((exp((((-0.5f * _e2003) * _e2003) / _e2006)) / _e2009) * exp(((-3.65f * _e1967) - 3.98f))) * _e2039) * _e2039))) + ((pow(_e2027, vec3((0.8f / _e1956))) * (((((exp((((-0.5f * _e2045) * _e2045) / _e2048)) / _e2051) * exp(((17f * _e1967) - 16.78f))) * _e2068) * _e2068) * (0.04652f + _e2059))) * 4f)) * _e2103)) * (_e1940.xyz * _e1944)) * _e1930) * _e2108) + ((_e1932 * _e2181) * _e1618));
    let _e2187 = global.member_13[3u];
    phi_9313_ = _e2184;
    if (_e2187 > 0.5f) {
        let _e2190 = global.member_11;
        let _e2195 = global.member_11[3u];
        let _e2197 = global_2;
        let _e2198 = _e2197.xy;
        let _e2200 = global.member_12;
        let _e2205 = global.member_13;
        let _e2208 = clamp(floor((_e2198 * _e2200.xy)), vec2<f32>(0f, 0f), (_e2205.xy - vec2<f32>(1f, 1f)));
        let _e2213 = global.member_12[2u];
        let _e2217 = global.member_12[3u];
        let _e2222 = global.member_13[2u];
        let _e2227 = global.member_13[1u];
        let _e2233 = global.member_13[0u];
        let _e2237 = u32(((((clamp(floor(((log2(max((dot(_e2190.xyz, _e271) + _e2195), 0.000001f)) * _e2213) + _e2217)), 0f, (_e2222 - 1f)) * _e2227) + _e2208.y) * _e2233) + _e2208.x));
        let _e2244 = global_10.member[(_e2237 >> bitcast<u32>(2i))][(_e2237 & 3u)];
        let _e2245 = (_e2244 & 65535u);
        phi_9314_ = _e2184;
        phi_9310_ = _e2245;
        loop {
            let _e2249 = phi_9314_;
            let _e2251 = phi_9310_;
            local_30 = _e2249;
            if (_e2251 < (_e2245 + (_e2244 >> bitcast<u32>(16i)))) {
                let _e2254 = (_e2251 / 3u);
                let _e2261 = global_11.member[(_e2254 >> bitcast<u32>(2i))][(_e2254 & 3u)];
                let _e2267 = ((_e2261 >> bitcast<u32>(((_e2251 - (_e2254 * 3u)) * 10u))) & 1023u);
                let _e2270 = global_6.member[_e2267];
                let _e2272 = (_e2270.xyz - _e271);
                let _e2273 = dot(_e2272, _e2272);
                let _e2275 = (_e2273 * _e2270.w);
                let _e2278 = clamp((1f - (_e2275 * _e2275)), 0f, 1f);
                let _e2281 = (_e2272 * inverseSqrt(max(_e2273, 0.00000001f)));
                let _e2284 = global_8.member[_e2267];
                let _e2287 = global_9.member[_e2267];
                let _e2295 = clamp(((dot(-(_e2281), _e2287.xyz) * _e2284.w) + _e2287.w), 0f, 1f);
                if _e1636 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2306 = global.member_21[2u];
                            let _e2307 = u32(_e2306);
                            if (_e2267 < _e2307) {
                                let _e2311 = global.member_26[_e2267];
                                let _e2314 = global.member_15[_e2267];
                                let _e2323 = (_e2311.z * max((_e2314 * vec4<f32>(_e271.x, _e271.y, _e271.z, 1f)).w, 0f));
                                let _e2326 = global.member_25[0u];
                                let _e2332 = global.member_25[1u];
                                let _e2335 = ((_e271 + (_e1627 * (_e2323 * _e2326))) + (_e2281 * (_e2323 * _e2332)));
                                let _e2340 = (_e2314 * vec4<f32>(_e2335.x, _e2335.y, _e2335.z, 1f));
                                if (_e2340.w <= 0f) {
                                    phi_9393_ = 1f;
                                    break;
                                }
                                let _e2345 = (_e2340.xyz / vec3(_e2340.w));
                                let _e2347 = (_e2345.x < 0f);
                                phi_7512_ = _e2347;
                                if !(_e2347) {
                                    phi_7512_ = (_e2345.x > 1f);
                                }
                                let _e2351 = phi_7512_;
                                phi_7519_ = _e2351;
                                if !(_e2351) {
                                    phi_7519_ = (_e2345.y < 0f);
                                }
                                let _e2356 = phi_7519_;
                                phi_7526_ = _e2356;
                                if !(_e2356) {
                                    phi_7526_ = (_e2345.y > 1f);
                                }
                                let _e2361 = phi_7526_;
                                phi_7533_ = _e2361;
                                if !(_e2361) {
                                    phi_7533_ = (_e2345.z > 1f);
                                }
                                let _e2366 = phi_7533_;
                                if _e2366 {
                                    phi_9393_ = 1f;
                                    break;
                                }
                                let _e2369 = _e2311.xy;
                                let _e2371 = global.member_23;
                                let _e2372 = _e2371.zw;
                                let _e2375 = global.member_25[3u];
                                let _e2377 = (_e2369 + (_e2345.xy * _e2372));
                                let _e2379 = global.member_22;
                                let _e2380 = _e2379.xy;
                                let _e2381 = (_e2380 * 0.5f);
                                let _e2382 = (_e2369 + _e2381);
                                let _e2384 = ((_e2369 + _e2372) - _e2381);
                                let _e2389 = vec4<f32>(_e2382.x, _e2382.y, _e2384.x, _e2384.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2393 = global.member_25[2u];
                                        let _e2394 = i32(_e2393);
                                        if (_e2394 > 0i) {
                                            let _e2399 = global.member_10[3u];
                                            let _e2407 = (fract((52.982918f * fract(dot((_e2198 + vec2((5.588238f * _e2399))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_9392_ = vec2<f32>(cos(_e2407), sin(_e2407));
                                            phi_9390_ = 0f;
                                            phi_9389_ = 0f;
                                            phi_9388_ = 0i;
                                            loop {
                                                let _e2414 = phi_9392_;
                                                let _e2416 = phi_9390_;
                                                let _e2418 = phi_9389_;
                                                let _e2420 = phi_9388_;
                                                local_21 = _e2418;
                                                local_22 = _e2416;
                                                if (_e2420 < _e2394) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2424 = ((f32(_e2420) + 0.5f) * (1f / f32(_e2394)));
                                                    let _e2428 = (1f - (0.5f * _e2424));
                                                    let _e2433 = clamp((_e2377 + ((_e2414 * sqrt(_e2424)) * (_e2380 * _e2375))), _e2389.xy, _e2389.zw);
                                                    let _e2438 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2433.x, _e2433.y, _e2345.z).xy, _e2345.z);
                                                    phi_9392_ = vec2<f32>(((_e2414.x * -0.7373688f) - (_e2414.y * 0.6754903f)), ((_e2414.x * 0.6754903f) + (_e2414.y * -0.7373688f)));
                                                    phi_9390_ = (_e2416 + _e2428);
                                                    phi_9389_ = (_e2418 + (_e2428 * _e2438));
                                                    phi_9388_ = (_e2420 + 1i);
                                                }
                                            }
                                            let _e2453 = local_21;
                                            let _e2455 = local_22;
                                            phi_9391_ = (_e2453 / _e2455);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2460 = global.member_22[2u];
                                                let _e2461 = i32(_e2460);
                                                if (_e2461 <= 0i) {
                                                    let _e2465 = clamp(_e2377, _e2389.xy, _e2389.zw);
                                                    let _e2470 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2465.x, _e2465.y, _e2345.z).xy, _e2345.z);
                                                    phi_9387_ = _e2470;
                                                    break;
                                                }
                                                let _e2472 = ((_e2377 / _e2380) + vec2<f32>(0.5f, 0.5f));
                                                let _e2473 = floor(_e2472);
                                                let _e2474 = (_e2472 - _e2473);
                                                let _e2476 = (_e2461 == 1i);
                                                if _e2476 {
                                                    let _e2477 = (_e2474 * 2f);
                                                    local_2[0i] = (vec2<f32>(3f, 3f) - _e2477);
                                                    local_2[1i] = (vec2<f32>(1f, 1f) + _e2477);
                                                    let _e2483 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(2f, 2f) - _e2474) / _e2483) - vec2<f32>(1f, 1f));
                                                    let _e2487 = local_2[1i];
                                                    local_3[1i] = ((_e2474 / _e2487) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2491 = (_e2474 * 3f);
                                                    local_2[0i] = (vec2<f32>(4f, 4f) - _e2491);
                                                    local_2[1i] = vec2<f32>(7f, 7f);
                                                    local_2[2i] = (vec2<f32>(1f, 1f) + _e2491);
                                                    let _e2499 = local_2[0i];
                                                    local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2474 * 2f)) / _e2499) - vec2<f32>(2f, 2f));
                                                    let _e2504 = local_2[1i];
                                                    local_3[1i] = ((vec2<f32>(3f, 3f) + _e2474) / _e2504);
                                                    let _e2507 = local_2[2i];
                                                    local_3[2i] = ((_e2474 / _e2507) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2512 = select(3i, 2i, _e2476);
                                                phi_9380_ = 0f;
                                                phi_9377_ = 0i;
                                                loop {
                                                    let _e2514 = phi_9380_;
                                                    let _e2516 = phi_9377_;
                                                    local_23 = _e2514;
                                                    if (_e2516 < _e2512) {
                                                        phi_9386_ = _e2514;
                                                        phi_9383_ = 0i;
                                                        loop {
                                                            let _e2519 = phi_9386_;
                                                            let _e2521 = phi_9383_;
                                                            local_28 = _e2519;
                                                            if (_e2521 < _e2512) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2525 = local_3[_e2521][0u];
                                                                let _e2528 = local_3[_e2516][1u];
                                                                let _e2534 = clamp((_e2380 * ((_e2473 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2525, _e2528))), _e2389.xy, _e2389.zw);
                                                                let _e2537 = local_2[_e2521][0u];
                                                                let _e2540 = local_2[_e2516][1u];
                                                                let _e2546 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2534.x, _e2534.y, _e2345.z).xy, _e2345.z);
                                                                phi_9386_ = (_e2519 + ((_e2537 * _e2540) * _e2546));
                                                                phi_9383_ = (_e2521 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3170 = local_28;
                                                        phi_9380_ = _e3170;
                                                        phi_9377_ = (_e2516 + 1i);
                                                    }
                                                }
                                                let _e2552 = local_23;
                                                phi_9387_ = (_e2552 * select(0.0069444445f, 0.0625f, _e2476));
                                                break;
                                            }
                                        }
                                        let _e2555 = phi_9387_;
                                        phi_9391_ = _e2555;
                                        break;
                                    }
                                }
                                let _e2557 = phi_9391_;
                                phi_9393_ = _e2557;
                                break;
                            }
                            let _e2558 = (_e2267 - _e2307);
                            let _e2561 = global.member_21[3u];
                            if (_e2558 >= u32(_e2561)) {
                                phi_9393_ = 1f;
                                break;
                            }
                            let _e2566 = global.member_27[_e2558];
                            let _e2569 = global.member_28[_e2558];
                            let _e2571 = _e2566.xyz;
                            let _e2574 = (_e2566.w * length((_e271 - _e2571)));
                            let _e2577 = global.member_25[0u];
                            let _e2583 = global.member_25[1u];
                            let _e2587 = (((_e271 + (_e1627 * (_e2574 * _e2577))) + (_e2281 * (_e2574 * _e2583))) - _e2571);
                            let _e2588 = abs(_e2587);
                            let _e2591 = (_e2588.x >= _e2588.y);
                            phi_7605_ = _e2591;
                            if _e2591 {
                                phi_7605_ = (_e2588.x >= _e2588.z);
                            }
                            let _e2595 = phi_7605_;
                            if _e2595 {
                                phi_9359_ = select(1i, 0i, (_e2587.x > 0f));
                                phi_9357_ = _e2588.x;
                            } else {
                                let _e2600 = (_e2588.y >= _e2588.z);
                                if _e2600 {
                                    phi_9360_ = select(3i, 2i, (_e2587.y > 0f));
                                } else {
                                    phi_9360_ = select(5i, 4i, (_e2587.z > 0f));
                                }
                                let _e2608 = phi_9360_;
                                phi_9359_ = _e2608;
                                phi_9357_ = select(_e2588.z, _e2588.y, _e2600);
                            }
                            let _e2611 = phi_9359_;
                            let _e2613 = phi_9357_;
                            if (_e2613 <= 0f) {
                                phi_9393_ = 1f;
                                break;
                            }
                            local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                            let _e2616 = local_4[_e2611];
                            local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                            let _e2619 = local_5[_e2611];
                            let _e2624 = global.member_24[2u];
                            let _e2627 = (vec2<f32>(dot(_e2587, _e2616), dot(_e2587, _e2619)) / vec2((_e2613 * _e2624)));
                            let _e2631 = (_e2569.z + (_e2569.w / _e2613));
                            if (_e2631 > 1f) {
                                phi_9393_ = 1f;
                                break;
                            }
                            let _e2646 = global.member_24;
                            let _e2647 = _e2646.xy;
                            let _e2649 = (_e2569.xy + (vec2<f32>(f32((_e2611 - (i32(floor((f32(_e2611) / f32(3i)))) * 3i))), f32((_e2611 / 3i))) * _e2647));
                            let _e2659 = global.member_25[3u];
                            let _e2661 = (_e2649 + (vec2<f32>((0.5f + (0.5f * _e2627.x)), (0.5f - (0.5f * _e2627.y))) * _e2647));
                            let _e2663 = global.member_22;
                            let _e2664 = _e2663.xy;
                            let _e2665 = (_e2664 * 0.5f);
                            let _e2666 = (_e2649 + _e2665);
                            let _e2668 = ((_e2649 + _e2647) - _e2665);
                            let _e2673 = vec4<f32>(_e2666.x, _e2666.y, _e2668.x, _e2668.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e2677 = global.member_25[2u];
                                    let _e2678 = i32(_e2677);
                                    if (_e2678 > 0i) {
                                        let _e2683 = global.member_10[3u];
                                        let _e2691 = (fract((52.982918f * fract(dot((_e2198 + vec2((5.588238f * _e2683))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_9376_ = vec2<f32>(cos(_e2691), sin(_e2691));
                                        phi_9374_ = 0f;
                                        phi_9373_ = 0f;
                                        phi_9372_ = 0i;
                                        loop {
                                            let _e2698 = phi_9376_;
                                            let _e2700 = phi_9374_;
                                            let _e2702 = phi_9373_;
                                            let _e2704 = phi_9372_;
                                            local_24 = _e2702;
                                            local_25 = _e2700;
                                            if (_e2704 < _e2678) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e2708 = ((f32(_e2704) + 0.5f) * (1f / f32(_e2678)));
                                                let _e2712 = (1f - (0.5f * _e2708));
                                                let _e2717 = clamp((_e2661 + ((_e2698 * sqrt(_e2708)) * (_e2664 * _e2659))), _e2673.xy, _e2673.zw);
                                                let _e2722 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2717.x, _e2717.y, _e2631).xy, _e2631);
                                                phi_9376_ = vec2<f32>(((_e2698.x * -0.7373688f) - (_e2698.y * 0.6754903f)), ((_e2698.x * 0.6754903f) + (_e2698.y * -0.7373688f)));
                                                phi_9374_ = (_e2700 + _e2712);
                                                phi_9373_ = (_e2702 + (_e2712 * _e2722));
                                                phi_9372_ = (_e2704 + 1i);
                                            }
                                        }
                                        let _e2737 = local_24;
                                        let _e2739 = local_25;
                                        phi_9375_ = (_e2737 / _e2739);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2744 = global.member_22[2u];
                                            let _e2745 = i32(_e2744);
                                            if (_e2745 <= 0i) {
                                                let _e2749 = clamp(_e2661, _e2673.xy, _e2673.zw);
                                                let _e2754 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2749.x, _e2749.y, _e2631).xy, _e2631);
                                                phi_9371_ = _e2754;
                                                break;
                                            }
                                            let _e2756 = ((_e2661 / _e2664) + vec2<f32>(0.5f, 0.5f));
                                            let _e2757 = floor(_e2756);
                                            let _e2758 = (_e2756 - _e2757);
                                            let _e2760 = (_e2745 == 1i);
                                            if _e2760 {
                                                let _e2761 = (_e2758 * 2f);
                                                local[0i] = (vec2<f32>(3f, 3f) - _e2761);
                                                local[1i] = (vec2<f32>(1f, 1f) + _e2761);
                                                let _e2767 = local[0i];
                                                local_1[0i] = (((vec2<f32>(2f, 2f) - _e2758) / _e2767) - vec2<f32>(1f, 1f));
                                                let _e2771 = local[1i];
                                                local_1[1i] = ((_e2758 / _e2771) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e2775 = (_e2758 * 3f);
                                                local[0i] = (vec2<f32>(4f, 4f) - _e2775);
                                                local[1i] = vec2<f32>(7f, 7f);
                                                local[2i] = (vec2<f32>(1f, 1f) + _e2775);
                                                let _e2783 = local[0i];
                                                local_1[0i] = (((vec2<f32>(3f, 3f) - (_e2758 * 2f)) / _e2783) - vec2<f32>(2f, 2f));
                                                let _e2788 = local[1i];
                                                local_1[1i] = ((vec2<f32>(3f, 3f) + _e2758) / _e2788);
                                                let _e2791 = local[2i];
                                                local_1[2i] = ((_e2758 / _e2791) + vec2<f32>(2f, 2f));
                                            }
                                            let _e2796 = select(3i, 2i, _e2760);
                                            phi_9364_ = 0f;
                                            phi_9361_ = 0i;
                                            loop {
                                                let _e2798 = phi_9364_;
                                                let _e2800 = phi_9361_;
                                                local_26 = _e2798;
                                                if (_e2800 < _e2796) {
                                                    phi_9370_ = _e2798;
                                                    phi_9367_ = 0i;
                                                    loop {
                                                        let _e2803 = phi_9370_;
                                                        let _e2805 = phi_9367_;
                                                        local_29 = _e2803;
                                                        if (_e2805 < _e2796) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2809 = local_1[_e2805][0u];
                                                            let _e2812 = local_1[_e2800][1u];
                                                            let _e2818 = clamp((_e2664 * ((_e2757 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2809, _e2812))), _e2673.xy, _e2673.zw);
                                                            let _e2821 = local[_e2805][0u];
                                                            let _e2824 = local[_e2800][1u];
                                                            let _e2830 = textureSampleCompare(global_1, global_4, vec3<f32>(_e2818.x, _e2818.y, _e2631).xy, _e2631);
                                                            phi_9370_ = (_e2803 + ((_e2821 * _e2824) * _e2830));
                                                            phi_9367_ = (_e2805 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3189 = local_29;
                                                    phi_9364_ = _e3189;
                                                    phi_9361_ = (_e2800 + 1i);
                                                }
                                            }
                                            let _e2836 = local_26;
                                            phi_9371_ = (_e2836 * select(0.0069444445f, 0.0625f, _e2760));
                                            break;
                                        }
                                    }
                                    let _e2839 = phi_9371_;
                                    phi_9375_ = _e2839;
                                    break;
                                }
                            }
                            let _e2841 = phi_9375_;
                            phi_9393_ = _e2841;
                            break;
                        }
                    }
                    let _e2843 = phi_9393_;
                    phi_9394_ = _e2843;
                } else {
                    phi_9394_ = 1f;
                }
                let _e2845 = phi_9394_;
                let _e2847 = clamp(dot(_e1629, _e2281), -1f, 1f);
                let _e2853 = max(cos((0.5f * abs((_e1950 - asin(_e2847))))), 0.05f);
                let _e2855 = (_e2281 - (_e1629 * _e2847));
                let _e2861 = (dot(_e2855, _e1960) * inverseSqrt(max((dot(_e2855, _e2855) * _e1963), 0.000001f)));
                let _e2865 = sqrt(clamp((0.5f + (0.5f * _e2861)), 0f, 1f));
                let _e2866 = (_e2847 + _e1949);
                let _e2867 = (_e2866 + _e1974);
                let _e2881 = (1f - clamp(sqrt(clamp((0.5f + (0.5f * dot(_e2281, _e273))), 0f, 1f)), 0f, 1f));
                let _e2882 = (_e2881 * _e2881);
                let _e2890 = (_e2866 - _e1934);
                let _e2900 = (_e2865 * (1f + (0.6451613f * (0.6f - (0.8f * _e2861)))));
                let _e2901 = (_e2900 * _e2900);
                let _e2907 = (1f - clamp((_e2853 * sqrt(clamp((1f - _e2901), 0f, 1f))), 0f, 1f));
                let _e2908 = (_e2907 * _e2907);
                let _e2923 = (0.95348f - (((0.95348f * _e2908) * _e2908) * _e2907));
                let _e2928 = (_e2866 - _e2044);
                let _e2936 = (1f - clamp((_e2853 * 0.5f), 0f, 1f));
                let _e2937 = (_e2936 * _e2936);
                let _e2940 = (((0.95348f * _e2937) * _e2937) * _e2936);
                let _e2949 = (0.95348f - _e2940);
                if _e1165 {
                    let _e2959 = clamp(((dot(_e1627, _e2281) * 0.6f) + 0.4f), 0f, 1f);
                    phi_9438_ = (_e2959 * _e2959);
                } else {
                    phi_9438_ = mix(clamp(((dot((_e1960 * inverseSqrt(max(_e1963, 0.000001f))), _e2281) + 1f) * 0.5f), 0f, 1f), (1f - abs(_e2847)), 0.33f);
                }
                let _e2972 = phi_9438_;
                local_27 = (_e2249 + ((((((_e2100 * pow(_e2095, vec3(((1f - _e2845) * 0.35f)))) * _e2972) + (((vec3((((((exp((((-0.5f * _e2867) * _e2867) / _e1979)) / _e1982) * 0.25f) * _e2865) * (0.04652f + (((0.95348f * _e2882) * _e2882) * _e2881))) * 3f)) + (pow(_e2027, vec3((sqrt(clamp((1f - (_e2901 * 0.41623306f)), 0f, 1f)) / _e2853))) * ((((exp((((-0.5f * _e2890) * _e2890) / _e2006)) / _e2009) * exp(((-3.65f * _e2861) - 3.98f))) * _e2923) * _e2923))) + ((pow(_e2027, vec3((0.8f / _e2853))) * (((((exp((((-0.5f * _e2928) * _e2928) / _e2048)) / _e2051) * exp(((17f * _e2861) - 16.78f))) * _e2949) * _e2949) * (0.04652f + _e2940))) * 4f)) * _e2103)) * (_e2284.xyz * ((((_e2278 * _e2278) * _e2295) * _e2295) / max(_e2273, 0.0001f)))) * _e2845) * _e2108));
                continue;
            } else {
                break;
            }
            continuing {
                let _e3156 = local_27;
                phi_9314_ = _e3156;
                phi_9310_ = (_e2251 + bitcast<u32>(1i));
            }
        }
        let _e3201 = local_30;
        phi_9313_ = _e3201;
    }
    let _e2988 = phi_9313_;
    let _e2990 = -(length(_e272));
    let _e2993 = global.member_7[3u];
    let _e2999 = global.member_9[3u];
    phi_9316_ = (1f - exp((_e2990 * _e2993)));
    if (_e2999 != 0f) {
        let _e3003 = (_e2999 * (_e271 - _e270).y);
        if (abs(_e3003) < 0.0001f) {
            phi_9311_ = (1f - (0.5f * _e3003));
        } else {
            phi_9311_ = ((1f - exp(min(-(_e3003), 60f))) / _e3003);
        }
        let _e3014 = phi_9311_;
        let _e3018 = global.member_6[1u];
        let _e3021 = global.member_6[3u];
        phi_9316_ = (1f - exp(((_e2990 * (_e2993 * exp(min((-(_e2999) * (_e3018 - _e3021)), 30f)))) * _e3014)));
    }
    let _e3032 = phi_9316_;
    let _e3034 = global.member_7;
    let _e3037 = mix(_e2988, _e3034.xyz, vec3(_e3032));
    let _e3040 = global.member_33[3u];
    phi_9317_ = _e3037;
    if (_e3040 > 0.5f) {
        phi_9317_ = (_e3037 / (vec3<f32>(1f, 1f, 1f) + _e3037));
    }
    let _e3045 = phi_9317_;
    global_24 = vec4<f32>(_e3045.x, _e3045.y, _e3045.z, _e1267);
    let _e3050 = global_26;
    let _e3051 = global_27;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3051.w <= 0f) {
                phi_9353_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_9353_ = (((_e3051.xy / vec2(_e3051.w)) - (_e3050.xy / vec2(_e3050.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3065 = phi_9353_;
    global_25 = _e3065;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(10) param_5: vec3<f32>, @location(1) param_6: vec3<f32>, @location(3) param_7: vec4<f32>, @builtin(front_facing) param_8: bool, @location(9) param_9: vec3<f32>, @location(5) param_10: vec4<f32>, @location(6) param_11: vec4<f32>, @location(7) param_12: vec4<f32>) -> FragmentOutput {
    global_2 = param;
    global_7 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_17 = param_5;
    global_19 = param_6;
    global_20 = param_7;
    global_21 = param_8;
    global_22 = param_9;
    global_23 = param_10;
    global_26 = param_11;
    global_27 = param_12;
    function_();
    let _e28 = global_24;
    let _e29 = global_25;
    return FragmentOutput(_e28, _e29);
}
