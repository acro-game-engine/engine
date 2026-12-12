// Generated from water_forward.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: dcabceae1339766f
// glsl-fnv1a64: ffc6c4f8b5b47ee5

diagnostic(off, derivative_uniformity);

struct type_15 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_18 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: array<type_15, 4>,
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
var<uniform> global: type_18;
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
var<private> global_8: i32;
var<private> global_9: vec4<f32>;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;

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
    var phi_8971_: vec2<f32>;
    var phi_8973_: vec2<f32>;
    var phi_8972_: i32;
    var phi_9212_: vec3<f32>;
    var phi_9211_: i32;
    var local_10: vec3<f32>;
    var local_11: vec3<f32>;
    var phi_8976_: vec3<f32>;
    var phi_8975_: vec3<f32>;
    var phi_8974_: i32;
    var local_12: vec2<f32>;
    var local_13: vec3<f32>;
    var local_14: vec3<f32>;
    var local_15: vec3<f32>;
    var local_16: vec3<f32>;
    var local_17: vec3<f32>;
    var local_18: vec3<f32>;
    var phi_8977_: vec2<f32>;
    var phi_8978_: vec3<f32>;
    var phi_5055_: bool;
    var phi_8979_: i32;
    var phi_5113_: bool;
    var local_19: i32;
    var local_20: i32;
    var phi_8981_: f32;
    var local_21: i32;
    var local_22: i32;
    var phi_5303_: bool;
    var phi_5310_: bool;
    var phi_5317_: bool;
    var local_23: i32;
    var local_24: i32;
    var local_25: i32;
    var local_26: f32;
    var phi_8998_: vec2<f32>;
    var phi_8996_: f32;
    var phi_8995_: f32;
    var phi_8994_: i32;
    var local_27: f32;
    var local_28: f32;
    var phi_8986_: f32;
    var phi_8983_: i32;
    var phi_8992_: f32;
    var phi_8989_: i32;
    var local_29: f32;
    var phi_8993_: f32;
    var phi_8997_: f32;
    var phi_8999_: f32;
    var local_30: i32;
    var local_31: i32;
    var local_32: bool;
    var phi_9010_: f32;
    var phi_5789_: bool;
    var phi_5796_: bool;
    var phi_5803_: bool;
    var local_33: f32;
    var phi_9028_: vec2<f32>;
    var phi_9026_: f32;
    var phi_9025_: f32;
    var phi_9024_: i32;
    var local_34: f32;
    var local_35: f32;
    var phi_9016_: f32;
    var phi_9013_: i32;
    var phi_9022_: f32;
    var phi_9019_: i32;
    var local_36: f32;
    var phi_9023_: f32;
    var phi_9027_: f32;
    var phi_9029_: f32;
    var phi_9031_: f32;
    var phi_9030_: f32;
    var phi_9032_: f32;
    var phi_9033_: f32;
    var phi_9035_: vec3<f32>;
    var phi_9034_: i32;
    var local_37: vec3<f32>;
    var phi_9036_: vec3<f32>;
    var local_38: bool;
    var phi_9068_: i32;
    var phi_9069_: i32;
    var phi_9075_: i32;
    var phi_9076_: i32;
    var phi_9082_: vec3<f32>;
    var phi_9150_: vec3<f32>;
    var phi_9084_: f32;
    var phi_9083_: i32;
    var phi_9085_: f32;
    var phi_9086_: vec3<f32>;
    var phi_9087_: vec3<f32>;
    var phi_9088_: i32;
    var phi_9089_: i32;
    var phi_9095_: vec2<u32>;
    var phi_9097_: vec2<u32>;
    var phi_9100_: vec2<u32>;
    var phi_9101_: vec2<u32>;
    var phi_9102_: i32;
    var phi_9103_: i32;
    var phi_9109_: vec2<u32>;
    var phi_9111_: vec2<u32>;
    var phi_9114_: vec2<u32>;
    var phi_9115_: vec2<u32>;
    var phi_9217_: vec3<f32>;
    var phi_9216_: f32;
    var local_39: f32;
    var local_40: vec3<f32>;
    var local_41: bool;
    var phi_9199_: vec3<f32>;
    var phi_9198_: i32;
    var local_42: vec3<f32>;
    var phi_9200_: vec3<f32>;
    var phi_9205_: f32;
    var phi_9206_: f32;
    var local_43: vec2<f32>;
    var local_44: f32;
    var local_45: f32;

    let _e175 = global_8;
    let _e179 = global.member_4[_e175].member_1;
    let _e181 = global.member_4[_e175].member_2;
    let _e183 = global.member_4[_e175].member_3;
    let _e185 = global.member_4[_e175].member_4;
    let _e187 = global.member_4[_e175].member_5;
    let _e189 = global.member_4[_e175].member_6;
    let _e191 = global.member_4[_e175].member;
    let _e194 = global.member_3[0u];
    if (_e189.z > 1.5f) {
        let _e197 = global_9;
        phi_8971_ = _e197.zw;
    } else {
        phi_8971_ = vec2<f32>(0f, 0f);
    }
    let _e200 = phi_8971_;
    let _e201 = global_10;
    let _e202 = _e201.xz;
    phi_8973_ = _e202;
    phi_8972_ = 0i;
    loop {
        let _e204 = phi_8973_;
        let _e206 = phi_8972_;
        local_12 = _e204;
        if (_e206 < 4i) {
            let _e212 = global.member_4[_e175].member[1u];
            let _e218 = global.member_4[_e175].member[2u];
            phi_9212_ = vec3<f32>(0f, 0f, 0f);
            phi_9211_ = 0i;
            loop {
                let _e221 = phi_9212_;
                let _e223 = phi_9211_;
                local_10 = _e221;
                local_11 = _e221;
                if (_e223 < i32(_e218)) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e226 = ((i32(_e212) + _e223) * 2i);
                    let _e229 = global.member_5[_e226];
                    let _e233 = global.member_5[(_e226 + 1i)];
                    let _e235 = _e229.xy;
                    let _e242 = (((_e229.z * dot(_e235, _e204)) - (_e229.w * _e194)) + _e233.z);
                    let _e249 = (_e221.xz + ((_e235 * _e233.y) * cos(_e242)));
                    phi_9212_ = vec3<f32>(_e249.x, (_e221.y + (_e233.x * sin(_e242))), _e249.y);
                    phi_9211_ = (_e223 + 1i);
                }
            }
            let _e259 = local_10;
            local_43 = (_e202 - _e259.xz);
            continue;
        } else {
            break;
        }
        continuing {
            let _e2650 = local_43;
            phi_8973_ = _e2650;
            phi_8972_ = (_e206 + 1i);
        }
    }
    let _e269 = global.member_4[_e175].member[1u];
    let _e275 = global.member_4[_e175].member[2u];
    phi_8976_ = vec3<f32>(1f, 0f, 0f);
    phi_8975_ = vec3<f32>(0f, 0f, 1f);
    phi_8974_ = 0i;
    loop {
        let _e278 = phi_8976_;
        let _e280 = phi_8975_;
        let _e282 = phi_8974_;
        local_13 = _e280;
        local_14 = _e278;
        local_15 = _e278;
        local_16 = _e280;
        local_17 = _e278;
        local_18 = _e280;
        if (_e282 < i32(_e275)) {
            continue;
        } else {
            break;
        }
        continuing {
            let _e285 = ((i32(_e269) + _e282) * 2i);
            let _e288 = global.member_5[_e285];
            let _e292 = global.member_5[(_e285 + 1i)];
            let _e296 = local_12;
            let _e303 = (((_e288.z * dot(_e288.xy, _e296)) - (_e288.w * _e194)) + _e292.z);
            let _e311 = ((_e292.x * _e288.z) * cos(_e303));
            let _e312 = -(((_e292.y * _e288.z) * sin(_e303)));
            let _e314 = (_e312 * _e288.x);
            let _e318 = (_e314 * _e288.y);
            phi_8976_ = (_e278 + vec3<f32>((_e314 * _e288.x), (_e311 * _e288.x), _e318));
            phi_8975_ = (_e280 + vec3<f32>(_e318, (_e311 * _e288.y), ((_e312 * _e288.y) * _e288.y)));
            phi_8974_ = (_e282 + 1i);
        }
    }
    let _e328 = local_13;
    let _e330 = local_14;
    let _e332 = normalize(cross(_e328, _e330));
    let _e334 = local_15;
    let _e337 = local_16;
    let _e341 = local_17;
    let _e344 = local_18;
    let _e347 = ((_e334.x * _e337.z) - (_e341.z * _e344.x));
    let _e353 = global_1.member_6;
    let _e354 = _e353.xyz;
    let _e355 = (_e354 - _e201);
    let _e356 = length(_e355);
    let _e357 = -(_e356);
    switch bitcast<i32>(0u) {
        default: {
            if (dot(_e200, _e200) < 0.000001f) {
                let _e365 = (1f / max(_e189.x, 0.05f));
                let _e366 = (_e202 * _e365);
                let _e370 = (_e366 + vec2<f32>((_e194 * 0.11f), (_e194 * 0.07f)));
                let _e371 = floor(_e370);
                let _e372 = (_e370 - _e371);
                let _e376 = ((_e372 * _e372) * (vec2<f32>(3f, 3f) - (_e372 * 2f)));
                let _e383 = bitcast<vec2<u32>>((vec2<i32>(floor(_e371)) + vec2<i32>(1048576i, 1048576i)));
                let _e389 = (((_e383.x * 1597334677u) ^ (_e383.y * 3812015801u)) * 1597334677u);
                let _e395 = (f32(((_e389 ^ (_e389 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e400 = bitcast<vec2<u32>>((vec2<i32>(floor((_e371 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e406 = (((_e400.x * 1597334677u) ^ (_e400.y * 3812015801u)) * 1597334677u);
                let _e412 = (f32(((_e406 ^ (_e406 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e417 = bitcast<vec2<u32>>((vec2<i32>(floor((_e371 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e423 = (((_e417.x * 1597334677u) ^ (_e417.y * 3812015801u)) * 1597334677u);
                let _e429 = (f32(((_e423 ^ (_e423 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e434 = bitcast<vec2<u32>>((vec2<i32>(floor((_e371 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e440 = (((_e434.x * 1597334677u) ^ (_e434.y * 3812015801u)) * 1597334677u);
                let _e453 = (((_e395 - _e412) - _e429) + (f32(((_e440 ^ (_e440 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                let _e459 = (((_e372 * 6f) * (vec2<f32>(1f, 1f) - _e372)) * vec2<f32>(((_e412 - _e395) + (_e453 * _e376.y)), ((_e429 - _e395) + (_e453 * _e376.x))));
                let _e470 = (((_e366 * 2.3f) + vec2<f32>((_e194 * -0.13f), (_e194 * 0.17f))) + vec2<f32>(17f, 17f));
                let _e471 = floor(_e470);
                let _e472 = (_e470 - _e471);
                let _e476 = ((_e472 * _e472) * (vec2<f32>(3f, 3f) - (_e472 * 2f)));
                let _e483 = bitcast<vec2<u32>>((vec2<i32>(floor(_e471)) + vec2<i32>(1048576i, 1048576i)));
                let _e489 = (((_e483.x * 1597334677u) ^ (_e483.y * 3812015801u)) * 1597334677u);
                let _e495 = (f32(((_e489 ^ (_e489 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e500 = bitcast<vec2<u32>>((vec2<i32>(floor((_e471 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e506 = (((_e500.x * 1597334677u) ^ (_e500.y * 3812015801u)) * 1597334677u);
                let _e512 = (f32(((_e506 ^ (_e506 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e517 = bitcast<vec2<u32>>((vec2<i32>(floor((_e471 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e523 = (((_e517.x * 1597334677u) ^ (_e517.y * 3812015801u)) * 1597334677u);
                let _e529 = (f32(((_e523 ^ (_e523 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                let _e534 = bitcast<vec2<u32>>((vec2<i32>(floor((_e471 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
                let _e540 = (((_e534.x * 1597334677u) ^ (_e534.y * 3812015801u)) * 1597334677u);
                let _e553 = (((_e495 - _e512) - _e529) + (f32(((_e540 ^ (_e540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                let _e559 = (((_e472 * 6f) * (vec2<f32>(1f, 1f) - _e472)) * vec2<f32>(((_e512 - _e495) + (_e553 * _e476.y)), ((_e529 - _e495) + (_e553 * _e476.x))));
                phi_8977_ = ((((vec3<f32>(_e459.x, _e459.y, f32()).xy * _e365) + (((vec3<f32>(_e559.x, _e559.y, f32()).xy * 0.5f) * _e365) * 2.3f)) * 0.12f) * _e189.x);
                break;
            }
            let _e570 = (_e194 * 0.5f);
            let _e571 = fract(_e570);
            let _e582 = (1f / max(_e189.x, 0.05f));
            let _e583 = (((_e202 - ((_e200 * _e571) * 2f)) + vec2<f32>(3.1f, 1.7f)) * _e582);
            let _e586 = vec2<f32>((_e194 * 0.11f), (_e194 * 0.07f));
            let _e587 = (_e583 + _e586);
            let _e588 = floor(_e587);
            let _e589 = (_e587 - _e588);
            let _e593 = ((_e589 * _e589) * (vec2<f32>(3f, 3f) - (_e589 * 2f)));
            let _e600 = bitcast<vec2<u32>>((vec2<i32>(floor(_e588)) + vec2<i32>(1048576i, 1048576i)));
            let _e606 = (((_e600.x * 1597334677u) ^ (_e600.y * 3812015801u)) * 1597334677u);
            let _e612 = (f32(((_e606 ^ (_e606 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e617 = bitcast<vec2<u32>>((vec2<i32>(floor((_e588 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e623 = (((_e617.x * 1597334677u) ^ (_e617.y * 3812015801u)) * 1597334677u);
            let _e629 = (f32(((_e623 ^ (_e623 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e634 = bitcast<vec2<u32>>((vec2<i32>(floor((_e588 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e640 = (((_e634.x * 1597334677u) ^ (_e634.y * 3812015801u)) * 1597334677u);
            let _e646 = (f32(((_e640 ^ (_e640 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e651 = bitcast<vec2<u32>>((vec2<i32>(floor((_e588 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e657 = (((_e651.x * 1597334677u) ^ (_e651.y * 3812015801u)) * 1597334677u);
            let _e670 = (((_e612 - _e629) - _e646) + (f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
            let _e676 = (((_e589 * 6f) * (vec2<f32>(1f, 1f) - _e589)) * vec2<f32>(((_e629 - _e612) + (_e670 * _e593.y)), ((_e646 - _e612) + (_e670 * _e593.x))));
            let _e685 = vec2<f32>((_e194 * -0.13f), (_e194 * 0.17f));
            let _e687 = (((_e583 * 2.3f) + _e685) + vec2<f32>(17f, 17f));
            let _e688 = floor(_e687);
            let _e689 = (_e687 - _e688);
            let _e693 = ((_e689 * _e689) * (vec2<f32>(3f, 3f) - (_e689 * 2f)));
            let _e700 = bitcast<vec2<u32>>((vec2<i32>(floor(_e688)) + vec2<i32>(1048576i, 1048576i)));
            let _e706 = (((_e700.x * 1597334677u) ^ (_e700.y * 3812015801u)) * 1597334677u);
            let _e712 = (f32(((_e706 ^ (_e706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e717 = bitcast<vec2<u32>>((vec2<i32>(floor((_e688 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e723 = (((_e717.x * 1597334677u) ^ (_e717.y * 3812015801u)) * 1597334677u);
            let _e729 = (f32(((_e723 ^ (_e723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e734 = bitcast<vec2<u32>>((vec2<i32>(floor((_e688 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e740 = (((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) * 1597334677u);
            let _e746 = (f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e751 = bitcast<vec2<u32>>((vec2<i32>(floor((_e688 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e757 = (((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) * 1597334677u);
            let _e770 = (((_e712 - _e729) - _e746) + (f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
            let _e776 = (((_e689 * 6f) * (vec2<f32>(1f, 1f) - _e689)) * vec2<f32>(((_e729 - _e712) + (_e770 * _e693.y)), ((_e746 - _e712) + (_e770 * _e693.x))));
            let _e790 = ((_e202 - ((_e200 * fract((_e570 + 0.5f))) * 2f)) * _e582);
            let _e791 = (_e790 + _e586);
            let _e792 = floor(_e791);
            let _e793 = (_e791 - _e792);
            let _e797 = ((_e793 * _e793) * (vec2<f32>(3f, 3f) - (_e793 * 2f)));
            let _e804 = bitcast<vec2<u32>>((vec2<i32>(floor(_e792)) + vec2<i32>(1048576i, 1048576i)));
            let _e810 = (((_e804.x * 1597334677u) ^ (_e804.y * 3812015801u)) * 1597334677u);
            let _e816 = (f32(((_e810 ^ (_e810 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e821 = bitcast<vec2<u32>>((vec2<i32>(floor((_e792 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e827 = (((_e821.x * 1597334677u) ^ (_e821.y * 3812015801u)) * 1597334677u);
            let _e833 = (f32(((_e827 ^ (_e827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e838 = bitcast<vec2<u32>>((vec2<i32>(floor((_e792 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e844 = (((_e838.x * 1597334677u) ^ (_e838.y * 3812015801u)) * 1597334677u);
            let _e850 = (f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e855 = bitcast<vec2<u32>>((vec2<i32>(floor((_e792 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e861 = (((_e855.x * 1597334677u) ^ (_e855.y * 3812015801u)) * 1597334677u);
            let _e874 = (((_e816 - _e833) - _e850) + (f32(((_e861 ^ (_e861 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
            let _e880 = (((_e793 * 6f) * (vec2<f32>(1f, 1f) - _e793)) * vec2<f32>(((_e833 - _e816) + (_e874 * _e797.y)), ((_e850 - _e816) + (_e874 * _e797.x))));
            let _e888 = (((_e790 * 2.3f) + _e685) + vec2<f32>(17f, 17f));
            let _e889 = floor(_e888);
            let _e890 = (_e888 - _e889);
            let _e894 = ((_e890 * _e890) * (vec2<f32>(3f, 3f) - (_e890 * 2f)));
            let _e901 = bitcast<vec2<u32>>((vec2<i32>(floor(_e889)) + vec2<i32>(1048576i, 1048576i)));
            let _e907 = (((_e901.x * 1597334677u) ^ (_e901.y * 3812015801u)) * 1597334677u);
            let _e913 = (f32(((_e907 ^ (_e907 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e918 = bitcast<vec2<u32>>((vec2<i32>(floor((_e889 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e924 = (((_e918.x * 1597334677u) ^ (_e918.y * 3812015801u)) * 1597334677u);
            let _e930 = (f32(((_e924 ^ (_e924 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e935 = bitcast<vec2<u32>>((vec2<i32>(floor((_e889 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e941 = (((_e935.x * 1597334677u) ^ (_e935.y * 3812015801u)) * 1597334677u);
            let _e947 = (f32(((_e941 ^ (_e941 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
            let _e952 = bitcast<vec2<u32>>((vec2<i32>(floor((_e889 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
            let _e958 = (((_e952.x * 1597334677u) ^ (_e952.y * 3812015801u)) * 1597334677u);
            let _e971 = (((_e913 - _e930) - _e947) + (f32(((_e958 ^ (_e958 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
            let _e977 = (((_e890 * 6f) * (vec2<f32>(1f, 1f) - _e890)) * vec2<f32>(((_e930 - _e913) + (_e971 * _e894.y)), ((_e947 - _e913) + (_e971 * _e894.x))));
            phi_8977_ = mix(((((vec3<f32>(_e676.x, _e676.y, f32()).xy * _e582) + (((vec3<f32>(_e776.x, _e776.y, f32()).xy * 0.5f) * _e582) * 2.3f)) * 0.12f) * _e189.x), ((((vec3<f32>(_e880.x, _e880.y, f32()).xy * _e582) + (((vec3<f32>(_e977.x, _e977.y, f32()).xy * 0.5f) * _e582) * 2.3f)) * 0.12f) * _e189.x), vec2(abs(((_e571 * 2f) - 1f))));
            break;
        }
    }
    let _e991 = phi_8977_;
    let _e994 = ((_e991 * _e187.w) * exp((_e356 * -0.016666668f)));
    let _e1002 = normalize((vec4<f32>(_e332.x, _e332.y, _e332.z, _e347).xyz + vec3<f32>(-(_e994.x), 0f, -(_e994.y))));
    let _e1018 = clamp(mix(_e191.w, 0.22f, clamp((_e356 * 0.0016666667f), 0f, 1f)), 0.01f, 0.5f);
    let _e1019 = normalize(_e355);
    let _e1020 = dot(_e1002, _e1019);
    phi_8978_ = _e1002;
    if (_e1020 < 0f) {
        phi_8978_ = normalize((_e1002 - (_e1019 * (2f * _e1020))));
    }
    let _e1027 = phi_8978_;
    let _e1028 = dot(_e1027, _e1019);
    let _e1029 = max(_e1028, 0.001f);
    switch bitcast<i32>(0u) {
        default: {
            let _e1033 = global_1.member_5[3u];
            let _e1034 = (_e1033 < 0.5f);
            phi_5055_ = _e1034;
            if !(_e1034) {
                let _e1038 = global_1.member_21[0u];
                phi_5055_ = (_e1038 < 0.5f);
            }
            let _e1041 = phi_5055_;
            if _e1041 {
                phi_9033_ = 1f;
                break;
            }
            switch bitcast<i32>(0u) {
                default: {
                    let _e1045 = global_1.member_21[0u];
                    let _e1046 = i32(_e1045);
                    let _e1048 = global_1.member_20;
                    let _e1053 = global_1.member_20[3u];
                    let _e1054 = (dot(_e1048.xyz, _e201) + _e1053);
                    phi_8979_ = 0i;
                    loop {
                        let _e1056 = phi_8979_;
                        local_19 = _e1056;
                        local_20 = _e1056;
                        local_21 = _e1056;
                        local_22 = _e1056;
                        local_23 = _e1056;
                        local_24 = _e1056;
                        local_25 = _e1056;
                        local_30 = _e1056;
                        local_31 = _e1056;
                        let _e1058 = (_e1056 < (_e1046 - 1i));
                        phi_5113_ = _e1058;
                        if _e1058 {
                            let _e1061 = global_1.member_16[_e1056];
                            phi_5113_ = (_e1054 > _e1061);
                        }
                        let _e1064 = phi_5113_;
                        if _e1064 {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            phi_8979_ = (_e1056 + 1i);
                        }
                    }
                    let _e1068 = local_19;
                    let _e1070 = global_1.member_16[_e1068];
                    if (_e1054 > _e1070) {
                        phi_9032_ = 1f;
                        break;
                    }
                    let _e1073 = global_1.member_4;
                    let _e1080 = sqrt(max((1f - (normalize(_e1073.xyz).y * normalize(_e1073.xyz).y)), 0f));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1084 = global_1.member_25[2u];
                            let _e1085 = (_e1084 <= 0f);
                            local_26 = _e1084;
                            local_32 = _e1085;
                            local_33 = _e1084;
                            if _e1085 {
                                let _e1088 = global_1.member_22[2u];
                                phi_8981_ = _e1088;
                                break;
                            }
                            let _e1091 = global_1.member_14[0i];
                            let _e1094 = local_20;
                            let _e1096 = global_1.member_14[_e1094];
                            let _e1116 = global_1.member_25[3u];
                            phi_8981_ = max((_e1116 * (length(vec3<f32>(_e1096[0].x, _e1096[1].x, _e1096[2].x)) / length(vec3<f32>(_e1091[0].x, _e1091[1].x, _e1091[2].x)))), min(_e1116, 1f));
                            break;
                        }
                    }
                    let _e1121 = phi_8981_;
                    let _e1124 = local_21;
                    let _e1126 = global_1.member_18[_e1124];
                    let _e1131 = (_e201 + (vec3<f32>(0f, 1f, 0f) * (_e1126 * (1f + (_e1121 * _e1080)))));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e1135 = local_22;
                            let _e1137 = global_1.member_14[_e1135];
                            let _e1142 = (_e1137 * vec4<f32>(_e1131.x, _e1131.y, _e1131.z, 1f));
                            let _e1144 = (_e1142.x < 0f);
                            phi_5303_ = _e1144;
                            if !(_e1144) {
                                phi_5303_ = (_e1142.x > 1f);
                            }
                            let _e1148 = phi_5303_;
                            phi_5310_ = _e1148;
                            if !(_e1148) {
                                phi_5310_ = (_e1142.y < 0f);
                            }
                            let _e1153 = phi_5310_;
                            phi_5317_ = _e1153;
                            if !(_e1153) {
                                phi_5317_ = (_e1142.y > 1f);
                            }
                            let _e1158 = phi_5317_;
                            if _e1158 {
                                phi_8999_ = 1f;
                                break;
                            }
                            let _e1160 = local_23;
                            let _e1164 = local_24;
                            let _e1170 = global_1.member_23;
                            let _e1171 = _e1170.xy;
                            let _e1172 = (vec2<f32>(f32((_e1160 & 1i)), f32((_e1164 >> bitcast<u32>(1i)))) * _e1171);
                            let _e1177 = local_25;
                            let _e1179 = global_1.member_19[_e1177];
                            let _e1180 = (min(_e1142.z, 1f) - _e1179);
                            let _e1183 = (_e1172 + (_e1142.xy * _e1171));
                            let _e1185 = global_1.member_22;
                            let _e1186 = _e1185.xy;
                            let _e1187 = (_e1186 * 0.5f);
                            let _e1188 = (_e1172 + _e1187);
                            let _e1190 = ((_e1172 + _e1171) - _e1187);
                            let _e1195 = vec4<f32>(_e1188.x, _e1188.y, _e1190.x, _e1190.y);
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1198 = local_26;
                                    let _e1199 = i32(_e1198);
                                    if (_e1199 > 0i) {
                                        let _e1202 = global_4;
                                        let _e1206 = global_1.member_10[3u];
                                        let _e1214 = (fract((52.982918f * fract(dot((_e1202.xy + vec2((5.588238f * _e1206))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                        phi_8998_ = vec2<f32>(cos(_e1214), sin(_e1214));
                                        phi_8996_ = 0f;
                                        phi_8995_ = 0f;
                                        phi_8994_ = 0i;
                                        loop {
                                            let _e1221 = phi_8998_;
                                            let _e1223 = phi_8996_;
                                            let _e1225 = phi_8995_;
                                            let _e1227 = phi_8994_;
                                            local_27 = _e1225;
                                            local_28 = _e1223;
                                            if (_e1227 < _e1199) {
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e1231 = ((f32(_e1227) + 0.5f) * (1f / f32(_e1199)));
                                                let _e1235 = (1f - (0.5f * _e1231));
                                                let _e1240 = clamp((_e1183 + ((_e1221 * sqrt(_e1231)) * (_e1186 * _e1121))), _e1195.xy, _e1195.zw);
                                                let _e1245 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1240.x, _e1240.y, _e1180).xy, _e1180);
                                                phi_8998_ = vec2<f32>(((_e1221.x * -0.7373688f) - (_e1221.y * 0.6754903f)), ((_e1221.x * 0.6754903f) + (_e1221.y * -0.7373688f)));
                                                phi_8996_ = (_e1223 + _e1235);
                                                phi_8995_ = (_e1225 + (_e1235 * _e1245));
                                                phi_8994_ = (_e1227 + 1i);
                                            }
                                        }
                                        let _e1260 = local_27;
                                        let _e1262 = local_28;
                                        phi_8997_ = (_e1260 / _e1262);
                                        break;
                                    }
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1267 = global_1.member_22[2u];
                                            let _e1268 = i32(_e1267);
                                            if (_e1268 <= 0i) {
                                                let _e1272 = clamp(_e1183, _e1195.xy, _e1195.zw);
                                                let _e1277 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1272.x, _e1272.y, _e1180).xy, _e1180);
                                                phi_8993_ = _e1277;
                                                break;
                                            }
                                            let _e1279 = ((_e1183 / _e1186) + vec2<f32>(0.5f, 0.5f));
                                            let _e1280 = floor(_e1279);
                                            let _e1281 = (_e1279 - _e1280);
                                            let _e1283 = (_e1268 == 1i);
                                            if _e1283 {
                                                let _e1284 = (_e1281 * 2f);
                                                local_8[0i] = (vec2<f32>(3f, 3f) - _e1284);
                                                local_8[1i] = (vec2<f32>(1f, 1f) + _e1284);
                                                let _e1290 = local_8[0i];
                                                local_9[0i] = (((vec2<f32>(2f, 2f) - _e1281) / _e1290) - vec2<f32>(1f, 1f));
                                                let _e1294 = local_8[1i];
                                                local_9[1i] = ((_e1281 / _e1294) + vec2<f32>(1f, 1f));
                                            } else {
                                                let _e1298 = (_e1281 * 3f);
                                                local_8[0i] = (vec2<f32>(4f, 4f) - _e1298);
                                                local_8[1i] = vec2<f32>(7f, 7f);
                                                local_8[2i] = (vec2<f32>(1f, 1f) + _e1298);
                                                let _e1306 = local_8[0i];
                                                local_9[0i] = (((vec2<f32>(3f, 3f) - (_e1281 * 2f)) / _e1306) - vec2<f32>(2f, 2f));
                                                let _e1311 = local_8[1i];
                                                local_9[1i] = ((vec2<f32>(3f, 3f) + _e1281) / _e1311);
                                                let _e1314 = local_8[2i];
                                                local_9[2i] = ((_e1281 / _e1314) + vec2<f32>(2f, 2f));
                                            }
                                            let _e1319 = select(3i, 2i, _e1283);
                                            phi_8986_ = 0f;
                                            phi_8983_ = 0i;
                                            loop {
                                                let _e1321 = phi_8986_;
                                                let _e1323 = phi_8983_;
                                                local_29 = _e1321;
                                                if (_e1323 < _e1319) {
                                                    phi_8992_ = _e1321;
                                                    phi_8989_ = 0i;
                                                    loop {
                                                        let _e1326 = phi_8992_;
                                                        let _e1328 = phi_8989_;
                                                        local_44 = _e1326;
                                                        if (_e1328 < _e1319) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e1332 = local_9[_e1328][0u];
                                                            let _e1335 = local_9[_e1323][1u];
                                                            let _e1341 = clamp((_e1186 * ((_e1280 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1332, _e1335))), _e1195.xy, _e1195.zw);
                                                            let _e1344 = local_8[_e1328][0u];
                                                            let _e1347 = local_8[_e1323][1u];
                                                            let _e1353 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1341.x, _e1341.y, _e1180).xy, _e1180);
                                                            phi_8992_ = (_e1326 + ((_e1344 * _e1347) * _e1353));
                                                            phi_8989_ = (_e1328 + 1i);
                                                        }
                                                    }
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2691 = local_44;
                                                    phi_8986_ = _e2691;
                                                    phi_8983_ = (_e1323 + 1i);
                                                }
                                            }
                                            let _e1359 = local_29;
                                            phi_8993_ = (_e1359 * select(0.0069444445f, 0.0625f, _e1283));
                                            break;
                                        }
                                    }
                                    let _e1362 = phi_8993_;
                                    phi_8997_ = _e1362;
                                    break;
                                }
                            }
                            let _e1364 = phi_8997_;
                            phi_8999_ = _e1364;
                            break;
                        }
                    }
                    let _e1366 = phi_8999_;
                    let _e1369 = local_30;
                    let _e1371 = global_1.member_17[_e1369];
                    phi_9030_ = _e1366;
                    if (_e1054 > _e1371) {
                        let _e1375 = ((_e1054 - _e1371) / (_e1070 - _e1371));
                        let _e1377 = local_31;
                        let _e1378 = (_e1377 + 1i);
                        if (_e1378 < _e1046) {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1382 = local_32;
                                    if _e1382 {
                                        let _e1385 = global_1.member_22[2u];
                                        phi_9010_ = _e1385;
                                        break;
                                    }
                                    let _e1388 = global_1.member_14[0i];
                                    let _e1391 = global_1.member_14[_e1378];
                                    let _e1411 = global_1.member_25[3u];
                                    phi_9010_ = max((_e1411 * (length(vec3<f32>(_e1391[0].x, _e1391[1].x, _e1391[2].x)) / length(vec3<f32>(_e1388[0].x, _e1388[1].x, _e1388[2].x)))), min(_e1411, 1f));
                                    break;
                                }
                            }
                            let _e1416 = phi_9010_;
                            let _e1419 = global_1.member_18[_e1378];
                            let _e1424 = (_e201 + (vec3<f32>(0f, 1f, 0f) * (_e1419 * (1f + (_e1416 * _e1080)))));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e1428 = global_1.member_14[_e1378];
                                    let _e1433 = (_e1428 * vec4<f32>(_e1424.x, _e1424.y, _e1424.z, 1f));
                                    let _e1435 = (_e1433.x < 0f);
                                    phi_5789_ = _e1435;
                                    if !(_e1435) {
                                        phi_5789_ = (_e1433.x > 1f);
                                    }
                                    let _e1439 = phi_5789_;
                                    phi_5796_ = _e1439;
                                    if !(_e1439) {
                                        phi_5796_ = (_e1433.y < 0f);
                                    }
                                    let _e1444 = phi_5796_;
                                    phi_5803_ = _e1444;
                                    if !(_e1444) {
                                        phi_5803_ = (_e1433.y > 1f);
                                    }
                                    let _e1449 = phi_5803_;
                                    if _e1449 {
                                        phi_9029_ = 1f;
                                        break;
                                    }
                                    let _e1457 = global_1.member_23;
                                    let _e1458 = _e1457.xy;
                                    let _e1459 = (vec2<f32>(f32((_e1378 & 1i)), f32((_e1378 >> bitcast<u32>(1i)))) * _e1458);
                                    let _e1464 = global_1.member_19[_e1378];
                                    let _e1465 = (min(_e1433.z, 1f) - _e1464);
                                    let _e1468 = (_e1459 + (_e1433.xy * _e1458));
                                    let _e1470 = global_1.member_22;
                                    let _e1471 = _e1470.xy;
                                    let _e1472 = (_e1471 * 0.5f);
                                    let _e1473 = (_e1459 + _e1472);
                                    let _e1475 = ((_e1459 + _e1458) - _e1472);
                                    let _e1480 = vec4<f32>(_e1473.x, _e1473.y, _e1475.x, _e1475.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1483 = local_33;
                                            let _e1484 = i32(_e1483);
                                            if (_e1484 > 0i) {
                                                let _e1487 = global_4;
                                                let _e1491 = global_1.member_10[3u];
                                                let _e1499 = (fract((52.982918f * fract(dot((_e1487.xy + vec2((5.588238f * _e1491))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_9028_ = vec2<f32>(cos(_e1499), sin(_e1499));
                                                phi_9026_ = 0f;
                                                phi_9025_ = 0f;
                                                phi_9024_ = 0i;
                                                loop {
                                                    let _e1506 = phi_9028_;
                                                    let _e1508 = phi_9026_;
                                                    let _e1510 = phi_9025_;
                                                    let _e1512 = phi_9024_;
                                                    local_34 = _e1510;
                                                    local_35 = _e1508;
                                                    if (_e1512 < _e1484) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1516 = ((f32(_e1512) + 0.5f) * (1f / f32(_e1484)));
                                                        let _e1520 = (1f - (0.5f * _e1516));
                                                        let _e1525 = clamp((_e1468 + ((_e1506 * sqrt(_e1516)) * (_e1471 * _e1416))), _e1480.xy, _e1480.zw);
                                                        let _e1530 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1525.x, _e1525.y, _e1465).xy, _e1465);
                                                        phi_9028_ = vec2<f32>(((_e1506.x * -0.7373688f) - (_e1506.y * 0.6754903f)), ((_e1506.x * 0.6754903f) + (_e1506.y * -0.7373688f)));
                                                        phi_9026_ = (_e1508 + _e1520);
                                                        phi_9025_ = (_e1510 + (_e1520 * _e1530));
                                                        phi_9024_ = (_e1512 + 1i);
                                                    }
                                                }
                                                let _e1545 = local_34;
                                                let _e1547 = local_35;
                                                phi_9027_ = (_e1545 / _e1547);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1552 = global_1.member_22[2u];
                                                    let _e1553 = i32(_e1552);
                                                    if (_e1553 <= 0i) {
                                                        let _e1557 = clamp(_e1468, _e1480.xy, _e1480.zw);
                                                        let _e1562 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1557.x, _e1557.y, _e1465).xy, _e1465);
                                                        phi_9023_ = _e1562;
                                                        break;
                                                    }
                                                    let _e1564 = ((_e1468 / _e1471) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1565 = floor(_e1564);
                                                    let _e1566 = (_e1564 - _e1565);
                                                    let _e1568 = (_e1553 == 1i);
                                                    if _e1568 {
                                                        let _e1569 = (_e1566 * 2f);
                                                        local_6[0i] = (vec2<f32>(3f, 3f) - _e1569);
                                                        local_6[1i] = (vec2<f32>(1f, 1f) + _e1569);
                                                        let _e1575 = local_6[0i];
                                                        local_7[0i] = (((vec2<f32>(2f, 2f) - _e1566) / _e1575) - vec2<f32>(1f, 1f));
                                                        let _e1579 = local_6[1i];
                                                        local_7[1i] = ((_e1566 / _e1579) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1583 = (_e1566 * 3f);
                                                        local_6[0i] = (vec2<f32>(4f, 4f) - _e1583);
                                                        local_6[1i] = vec2<f32>(7f, 7f);
                                                        local_6[2i] = (vec2<f32>(1f, 1f) + _e1583);
                                                        let _e1591 = local_6[0i];
                                                        local_7[0i] = (((vec2<f32>(3f, 3f) - (_e1566 * 2f)) / _e1591) - vec2<f32>(2f, 2f));
                                                        let _e1596 = local_6[1i];
                                                        local_7[1i] = ((vec2<f32>(3f, 3f) + _e1566) / _e1596);
                                                        let _e1599 = local_6[2i];
                                                        local_7[2i] = ((_e1566 / _e1599) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1604 = select(3i, 2i, _e1568);
                                                    phi_9016_ = 0f;
                                                    phi_9013_ = 0i;
                                                    loop {
                                                        let _e1606 = phi_9016_;
                                                        let _e1608 = phi_9013_;
                                                        local_36 = _e1606;
                                                        if (_e1608 < _e1604) {
                                                            phi_9022_ = _e1606;
                                                            phi_9019_ = 0i;
                                                            loop {
                                                                let _e1611 = phi_9022_;
                                                                let _e1613 = phi_9019_;
                                                                local_45 = _e1611;
                                                                if (_e1613 < _e1604) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1617 = local_7[_e1613][0u];
                                                                    let _e1620 = local_7[_e1608][1u];
                                                                    let _e1626 = clamp((_e1471 * ((_e1565 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1617, _e1620))), _e1480.xy, _e1480.zw);
                                                                    let _e1629 = local_6[_e1613][0u];
                                                                    let _e1632 = local_6[_e1608][1u];
                                                                    let _e1638 = textureSampleCompare(global_3, global_2, vec3<f32>(_e1626.x, _e1626.y, _e1465).xy, _e1465);
                                                                    phi_9022_ = (_e1611 + ((_e1629 * _e1632) * _e1638));
                                                                    phi_9019_ = (_e1613 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e2715 = local_45;
                                                            phi_9016_ = _e2715;
                                                            phi_9013_ = (_e1608 + 1i);
                                                        }
                                                    }
                                                    let _e1644 = local_36;
                                                    phi_9023_ = (_e1644 * select(0.0069444445f, 0.0625f, _e1568));
                                                    break;
                                                }
                                            }
                                            let _e1647 = phi_9023_;
                                            phi_9027_ = _e1647;
                                            break;
                                        }
                                    }
                                    let _e1649 = phi_9027_;
                                    phi_9029_ = _e1649;
                                    break;
                                }
                            }
                            let _e1651 = phi_9029_;
                            phi_9031_ = mix(_e1366, _e1651, _e1375);
                        } else {
                            phi_9031_ = mix(_e1366, 1f, _e1375);
                        }
                        let _e1655 = phi_9031_;
                        phi_9030_ = _e1655;
                    }
                    let _e1657 = phi_9030_;
                    phi_9032_ = _e1657;
                    break;
                }
            }
            let _e1659 = phi_9032_;
            phi_9033_ = _e1659;
            break;
        }
    }
    let _e1661 = phi_9033_;
    let _e1670 = clamp((1f - dot(exp((-(_e183.xyz) * (3f / max(_e1029, 0.2f)))), vec3<f32>(0.3333f, 0.3333f, 0.3333f))), 0.35f, 1f);
    let _e1673 = global_1.member_4;
    let _e1675 = normalize(_e1673.xyz);
    switch bitcast<i32>(0u) {
        default: {
            let _e1679 = global_1.member_29[0u];
            let _e1680 = (_e1679 > 0.5f);
            local_38 = _e1680;
            local_41 = _e1680;
            if _e1680 {
                local_5 = array<f32, 9>(0.282095f, 0.488603f, 0f, 0f, 0f, 0f, -0.315392f, 0f, -0.546274f);
                phi_9035_ = vec3<f32>(0f, 0f, 0f);
                phi_9034_ = 0i;
                loop {
                    let _e1682 = phi_9035_;
                    let _e1684 = phi_9034_;
                    local_37 = _e1682;
                    if (_e1684 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1688 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e1684, 0i)), 0i);
                        let _e1691 = local_5[_e1684];
                        phi_9035_ = (_e1682 + (_e1688.xyz * _e1691));
                        phi_9034_ = (_e1684 + 1i);
                    }
                }
                let _e1696 = local_37;
                let _e1700 = global_1.member_29[1u];
                phi_9036_ = (max(_e1696, vec3<f32>(0f, 0f, 0f)) * _e1700);
                break;
            }
            let _e1703 = global_1.member_8;
            let _e1707 = global_1.member_8[3u];
            phi_9036_ = (_e1703.xyz * _e1707);
            break;
        }
    }
    let _e1710 = phi_9036_;
    let _e1712 = global_1.member_5;
    let _e1716 = global_1.member_4[3u];
    let _e1717 = (_e1712.xyz * _e1716);
    let _e1724 = (((_e1717 * max(_e1675.y, 0f)) * (0.35f + (0.65f * _e1661))) * 0.5f);
    let _e1728 = reflect(-(_e1019), _e1027);
    let _e1735 = normalize(vec3<f32>(_e1728.x, max(_e1728.y, 0.02f), _e1728.z));
    switch bitcast<i32>(0u) {
        default: {
            let _e1738 = local_38;
            if _e1738 {
                let _e1740 = global_1.member_29;
                let _e1759 = vec2<f32>(((atan2(((_e1740.z * _e1735.x) - (_e1740.w * _e1735.z)), -(((_e1740.w * _e1735.x) + (_e1740.z * _e1735.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e1735.y, -1f, 1f)) * 0.31830987f));
                let _e1760 = (_e1018 * 5f);
                let _e1762 = min(i32(_e1760), 4i);
                local_3 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e1764 = local_3[_e1762];
                let _e1768 = ((_e1759 * vec2<f32>(_e1764.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e1769 = floor(_e1768);
                let _e1770 = (_e1768 - _e1769);
                let _e1772 = i32(_e1769.x);
                let _e1774 = i32(_e1769.y);
                phi_9068_ = _e1772;
                if (_e1772 < 0i) {
                    phi_9068_ = (_e1772 + _e1764.z);
                }
                let _e1779 = phi_9068_;
                phi_9069_ = _e1779;
                if (_e1779 >= _e1764.z) {
                    phi_9069_ = (_e1779 - _e1764.z);
                }
                let _e1784 = phi_9069_;
                let _e1785 = (_e1784 + 1i);
                let _e1787 = select(_e1785, 0i, (_e1785 == _e1764.z));
                let _e1791 = min((_e1774 + 1i), (_e1764.w - 1i));
                let _e1792 = max(_e1774, 0i);
                let _e1793 = _e1764.xy;
                let _e1796 = textureLoad(global_6, (_e1793 + vec2<i32>(_e1784, _e1792)), 0i);
                let _e1800 = textureLoad(global_6, (_e1793 + vec2<i32>(_e1787, _e1792)), 0i);
                let _e1804 = textureLoad(global_6, (_e1793 + vec2<i32>(_e1784, _e1791)), 0i);
                let _e1808 = textureLoad(global_6, (_e1793 + vec2<i32>(_e1787, _e1791)), 0i);
                let _e1811 = vec3(_e1770.x);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e1819 = local_4[(_e1762 + 1i)];
                let _e1823 = ((_e1759 * vec2<f32>(_e1819.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e1824 = floor(_e1823);
                let _e1825 = (_e1823 - _e1824);
                let _e1827 = i32(_e1824.x);
                let _e1829 = i32(_e1824.y);
                phi_9075_ = _e1827;
                if (_e1827 < 0i) {
                    phi_9075_ = (_e1827 + _e1819.z);
                }
                let _e1834 = phi_9075_;
                phi_9076_ = _e1834;
                if (_e1834 >= _e1819.z) {
                    phi_9076_ = (_e1834 - _e1819.z);
                }
                let _e1839 = phi_9076_;
                let _e1840 = (_e1839 + 1i);
                let _e1842 = select(_e1840, 0i, (_e1840 == _e1819.z));
                let _e1846 = min((_e1829 + 1i), (_e1819.w - 1i));
                let _e1847 = max(_e1829, 0i);
                let _e1848 = _e1819.xy;
                let _e1851 = textureLoad(global_6, (_e1848 + vec2<i32>(_e1839, _e1847)), 0i);
                let _e1855 = textureLoad(global_6, (_e1848 + vec2<i32>(_e1842, _e1847)), 0i);
                let _e1859 = textureLoad(global_6, (_e1848 + vec2<i32>(_e1839, _e1846)), 0i);
                let _e1863 = textureLoad(global_6, (_e1848 + vec2<i32>(_e1842, _e1846)), 0i);
                let _e1866 = vec3(_e1825.x);
                let _e1878 = global_1.member_29[1u];
                phi_9082_ = (mix(mix(mix(_e1796.xyz, _e1800.xyz, _e1811), mix(_e1804.xyz, _e1808.xyz, _e1811), vec3(_e1770.y)), mix(mix(_e1851.xyz, _e1855.xyz, _e1866), mix(_e1859.xyz, _e1863.xyz, _e1866), vec3(_e1825.y)), vec3((_e1760 - f32(_e1762)))) * _e1878);
                break;
            }
            let _e1881 = global_1.member_9;
            let _e1884 = global_1.member_8;
            let _e1893 = global_1.member_8[3u];
            phi_9082_ = (mix(_e1881.xyz, _e1884.xyz, vec3(((_e1735.y * 0.5f) + 0.5f))) * _e1893);
            break;
        }
    }
    let _e1896 = phi_9082_;
    let _e1899 = global_1.member_34[0u];
    phi_9150_ = vec3<f32>(0f, 0f, 0f);
    phi_9084_ = 0f;
    phi_9083_ = 0i;
    loop {
        let _e1902 = phi_9150_;
        let _e1904 = phi_9084_;
        let _e1906 = phi_9083_;
        local_39 = _e1904;
        local_40 = _e1902;
        if (_e1906 < i32(_e1899)) {
            if (_e1904 > 0.999f) {
                break;
            }
            let _e1909 = (_e1906 * 8i);
            let _e1912 = global_5.member[_e1909];
            let _e1913 = bitcast<vec4<f32>>(_e1912);
            let _e1917 = global_5.member[(_e1909 + 1i)];
            let _e1918 = bitcast<vec4<f32>>(_e1917);
            let _e1922 = global_5.member[(_e1909 + 2i)];
            let _e1923 = bitcast<vec4<f32>>(_e1922);
            let _e1924 = _e1913.xyz;
            let _e1928 = _e1918.xyz;
            let _e1932 = _e1923.xyz;
            let _e1936 = vec3<f32>((dot(_e1924, _e201) + _e1913.w), (dot(_e1928, _e201) + _e1918.w), (dot(_e1932, _e201) + _e1923.w));
            let _e1940 = global_5.member[(_e1909 + 3i)];
            let _e1941 = bitcast<vec4<f32>>(_e1940);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1946 = (_e1941.xyz - abs(_e1936));
                    let _e1951 = min(_e1946.x, min(_e1946.y, _e1946.z));
                    if (_e1951 <= 0f) {
                        phi_9085_ = 0f;
                        break;
                    }
                    if (_e1941.w <= 0f) {
                        phi_9085_ = 1f;
                        break;
                    }
                    let _e1955 = min((_e1951 / _e1941.w), 1f);
                    phi_9085_ = ((_e1955 * _e1955) * (3f - (2f * _e1955)));
                    break;
                }
            }
            let _e1961 = phi_9085_;
            if (_e1961 <= 0f) {
                phi_9217_ = _e1902;
                phi_9216_ = _e1904;
                continue;
            }
            let _e1966 = global_5.member[(_e1909 + 4i)];
            let _e1967 = bitcast<vec4<f32>>(_e1966);
            let _e1971 = global_5.member[(_e1909 + 5i)];
            let _e1972 = bitcast<vec4<f32>>(_e1971);
            let _e1976 = vec3<f32>(dot(_e1924, _e1735), dot(_e1928, _e1735), dot(_e1932, _e1735));
            if (_e1967.w > 0.5f) {
                let _e1979 = _e1967.xyz;
                let _e1981 = -(_e1979);
                let _e1982 = clamp(_e1936, _e1981, _e1979);
                let _e1986 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e1976));
                let _e1990 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e1981, _e1979, step(vec3<f32>(0f, 0f, 0f), _e1976)) - _e1982) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e1976, _e1986)), _e1986);
                let _e1999 = ((_e1982 + (_e1976 * max(min(_e1990.x, min(_e1990.y, _e1990.z)), 0f))) - _e1972.xyz);
                if (dot(_e1999, _e1999) > 0.000000000001f) {
                    phi_9086_ = normalize(_e1999);
                } else {
                    phi_9086_ = _e1976;
                }
                let _e2004 = phi_9086_;
                phi_9087_ = _e2004;
            } else {
                phi_9087_ = _e1976;
            }
            let _e2006 = phi_9087_;
            let _e2011 = global_5.member[(_e1909 + 6i)][0u];
            let _e2012 = bitcast<i32>(_e2011);
            let _e2023 = vec2<f32>(((atan2(_e2006.x, -(_e2006.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e2006.y, -1f, 1f)) * 0.31830987f));
            let _e2024 = (_e1018 * 5f);
            let _e2026 = min(i32(_e2024), 4i);
            local_2 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
            let _e2028 = local_2[_e2026];
            let _e2030 = (_e2012 + _e2028.x);
            let _e2034 = ((_e2023 * vec2<f32>(_e2028.yz)) - vec2<f32>(0.5f, 0.5f));
            let _e2035 = floor(_e2034);
            let _e2036 = (_e2034 - _e2035);
            let _e2038 = i32(_e2035.x);
            let _e2040 = i32(_e2035.y);
            phi_9088_ = _e2038;
            if (_e2038 < 0i) {
                phi_9088_ = (_e2038 + _e2028.y);
            }
            let _e2045 = phi_9088_;
            phi_9089_ = _e2045;
            if (_e2045 >= _e2028.y) {
                phi_9089_ = (_e2045 - _e2028.y);
            }
            let _e2050 = phi_9089_;
            let _e2051 = (_e2050 + 1i);
            let _e2053 = select(_e2051, 0i, (_e2051 == _e2028.y));
            let _e2060 = (_e2030 + (max(_e2040, 0i) * _e2028.y));
            let _e2061 = (_e2060 + _e2050);
            let _e2066 = global_5.member[(_e2061 >> bitcast<u32>(1i))];
            if ((_e2061 & 1i) == 0i) {
                phi_9095_ = _e2066.xy;
            } else {
                phi_9095_ = _e2066.zw;
            }
            let _e2072 = phi_9095_;
            let _e2074 = unpack2x16float(_e2072.x);
            let _e2081 = (_e2060 + _e2053);
            let _e2086 = global_5.member[(_e2081 >> bitcast<u32>(1i))];
            if ((_e2081 & 1i) == 0i) {
                phi_9097_ = _e2086.xy;
            } else {
                phi_9097_ = _e2086.zw;
            }
            let _e2092 = phi_9097_;
            let _e2094 = unpack2x16float(_e2092.x);
            let _e2102 = (_e2030 + (min((_e2040 + 1i), (_e2028.z - 1i)) * _e2028.y));
            let _e2103 = (_e2102 + _e2050);
            let _e2108 = global_5.member[(_e2103 >> bitcast<u32>(1i))];
            if ((_e2103 & 1i) == 0i) {
                phi_9100_ = _e2108.xy;
            } else {
                phi_9100_ = _e2108.zw;
            }
            let _e2114 = phi_9100_;
            let _e2116 = unpack2x16float(_e2114.x);
            let _e2123 = (_e2102 + _e2053);
            let _e2128 = global_5.member[(_e2123 >> bitcast<u32>(1i))];
            if ((_e2123 & 1i) == 0i) {
                phi_9101_ = _e2128.xy;
            } else {
                phi_9101_ = _e2128.zw;
            }
            let _e2134 = phi_9101_;
            let _e2136 = unpack2x16float(_e2134.x);
            let _e2144 = vec3(_e2036.x);
            local_1 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
            let _e2152 = local_1[(_e2026 + 1i)];
            let _e2154 = (_e2012 + _e2152.x);
            let _e2158 = ((_e2023 * vec2<f32>(_e2152.yz)) - vec2<f32>(0.5f, 0.5f));
            let _e2159 = floor(_e2158);
            let _e2160 = (_e2158 - _e2159);
            let _e2162 = i32(_e2159.x);
            let _e2164 = i32(_e2159.y);
            phi_9102_ = _e2162;
            if (_e2162 < 0i) {
                phi_9102_ = (_e2162 + _e2152.y);
            }
            let _e2169 = phi_9102_;
            phi_9103_ = _e2169;
            if (_e2169 >= _e2152.y) {
                phi_9103_ = (_e2169 - _e2152.y);
            }
            let _e2174 = phi_9103_;
            let _e2175 = (_e2174 + 1i);
            let _e2177 = select(_e2175, 0i, (_e2175 == _e2152.y));
            let _e2184 = (_e2154 + (max(_e2164, 0i) * _e2152.y));
            let _e2185 = (_e2184 + _e2174);
            let _e2190 = global_5.member[(_e2185 >> bitcast<u32>(1i))];
            if ((_e2185 & 1i) == 0i) {
                phi_9109_ = _e2190.xy;
            } else {
                phi_9109_ = _e2190.zw;
            }
            let _e2196 = phi_9109_;
            let _e2198 = unpack2x16float(_e2196.x);
            let _e2205 = (_e2184 + _e2177);
            let _e2210 = global_5.member[(_e2205 >> bitcast<u32>(1i))];
            if ((_e2205 & 1i) == 0i) {
                phi_9111_ = _e2210.xy;
            } else {
                phi_9111_ = _e2210.zw;
            }
            let _e2216 = phi_9111_;
            let _e2218 = unpack2x16float(_e2216.x);
            let _e2226 = (_e2154 + (min((_e2164 + 1i), (_e2152.z - 1i)) * _e2152.y));
            let _e2227 = (_e2226 + _e2174);
            let _e2232 = global_5.member[(_e2227 >> bitcast<u32>(1i))];
            if ((_e2227 & 1i) == 0i) {
                phi_9114_ = _e2232.xy;
            } else {
                phi_9114_ = _e2232.zw;
            }
            let _e2238 = phi_9114_;
            let _e2240 = unpack2x16float(_e2238.x);
            let _e2247 = (_e2226 + _e2177);
            let _e2252 = global_5.member[(_e2247 >> bitcast<u32>(1i))];
            if ((_e2247 & 1i) == 0i) {
                phi_9115_ = _e2252.xy;
            } else {
                phi_9115_ = _e2252.zw;
            }
            let _e2258 = phi_9115_;
            let _e2260 = unpack2x16float(_e2258.x);
            let _e2268 = vec3(_e2160.x);
            let _e2281 = (_e1961 * (1f - _e1904));
            phi_9217_ = (_e1902 + ((mix(mix(mix(vec3<f32>(_e2074.x, _e2074.y, unpack2x16float(_e2072.y).x), vec3<f32>(_e2094.x, _e2094.y, unpack2x16float(_e2092.y).x), _e2144), mix(vec3<f32>(_e2116.x, _e2116.y, unpack2x16float(_e2114.y).x), vec3<f32>(_e2136.x, _e2136.y, unpack2x16float(_e2134.y).x), _e2144), vec3(_e2036.y)), mix(mix(vec3<f32>(_e2198.x, _e2198.y, unpack2x16float(_e2196.y).x), vec3<f32>(_e2218.x, _e2218.y, unpack2x16float(_e2216.y).x), _e2268), mix(vec3<f32>(_e2240.x, _e2240.y, unpack2x16float(_e2238.y).x), vec3<f32>(_e2260.x, _e2260.y, unpack2x16float(_e2258.y).x), _e2268), vec3(_e2160.y)), vec3((_e2024 - f32(_e2026)))) * _e1972.w) * _e2281));
            phi_9216_ = (_e1904 + _e2281);
            continue;
        } else {
            break;
        }
        continuing {
            let _e2286 = phi_9217_;
            let _e2288 = phi_9216_;
            phi_9150_ = _e2286;
            phi_9084_ = _e2288;
            phi_9083_ = (_e1906 + 1i);
        }
    }
    let _e2291 = local_39;
    let _e2295 = local_40;
    let _e2303 = ((0.02f + (0.98f * pow((1f - clamp(_e1029, 0f, 1f)), 5f))) * _e181.w);
    let _e2310 = normalize((_e1675 + _e1019));
    let _e2312 = max(dot(_e1027, _e1675), 0f);
    let _e2313 = max(_e1028, 0.0001f);
    let _e2315 = max(dot(_e1027, _e2310), 0f);
    let _e2316 = (_e1018 * _e1018);
    let _e2317 = (_e2316 * _e2316);
    let _e2321 = (((_e2315 * _e2315) * (_e2317 - 1f)) + 1f);
    let _e2326 = (1f - _e2317);
    let _e2362 = ((_e202 - (_e200 * _e194)) * (1f / max(_e185.w, 0.05f)));
    let _e2365 = (_e2362 + vec2<f32>((_e194 * 0.05f), 0f));
    let _e2366 = floor(_e2365);
    let _e2367 = (_e2365 - _e2366);
    let _e2371 = ((_e2367 * _e2367) * (vec2<f32>(3f, 3f) - (_e2367 * 2f)));
    let _e2375 = bitcast<vec2<u32>>((vec2<i32>(floor(_e2366)) + vec2<i32>(1048576i, 1048576i)));
    let _e2381 = (((_e2375.x * 1597334677u) ^ (_e2375.y * 3812015801u)) * 1597334677u);
    let _e2387 = (f32(((_e2381 ^ (_e2381 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2392 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2366 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2398 = (((_e2392.x * 1597334677u) ^ (_e2392.y * 3812015801u)) * 1597334677u);
    let _e2404 = (f32(((_e2398 ^ (_e2398 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2409 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2366 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2415 = (((_e2409.x * 1597334677u) ^ (_e2409.y * 3812015801u)) * 1597334677u);
    let _e2421 = (f32(((_e2415 ^ (_e2415 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2426 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2366 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2432 = (((_e2426.x * 1597334677u) ^ (_e2426.y * 3812015801u)) * 1597334677u);
    let _e2457 = ((_e2362 * 2.7f) - vec2<f32>(0f, (_e194 * 0.08f)));
    let _e2458 = floor(_e2457);
    let _e2459 = (_e2457 - _e2458);
    let _e2463 = ((_e2459 * _e2459) * (vec2<f32>(3f, 3f) - (_e2459 * 2f)));
    let _e2467 = bitcast<vec2<u32>>((vec2<i32>(floor(_e2458)) + vec2<i32>(1048576i, 1048576i)));
    let _e2473 = (((_e2467.x * 1597334677u) ^ (_e2467.y * 3812015801u)) * 1597334677u);
    let _e2479 = (f32(((_e2473 ^ (_e2473 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2484 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2458 + vec2<f32>(1f, 0f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2490 = (((_e2484.x * 1597334677u) ^ (_e2484.y * 3812015801u)) * 1597334677u);
    let _e2496 = (f32(((_e2490 ^ (_e2490 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2501 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2458 + vec2<f32>(0f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2507 = (((_e2501.x * 1597334677u) ^ (_e2501.y * 3812015801u)) * 1597334677u);
    let _e2513 = (f32(((_e2507 ^ (_e2507 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
    let _e2518 = bitcast<vec2<u32>>((vec2<i32>(floor((_e2458 + vec2<f32>(1f, 1f)))) + vec2<i32>(1048576i, 1048576i)));
    let _e2524 = (((_e2518.x * 1597334677u) ^ (_e2518.y * 3812015801u)) * 1597334677u);
    let _e2553 = clamp(((((clamp(((0.75f - _e347) * 2.5f), 0f, 1f) * smoothstep(0.1f, 0.7f, ((_e201.y - _e191.x) / max(_e189.w, 0.001f)))) * _e185.y) * smoothstep(0.35f, 0.8f, (((((_e2387 + ((_e2404 - _e2387) * _e2371.x)) + ((_e2421 - _e2387) * _e2371.y)) + (((((_e2387 - _e2404) - _e2421) + (f32(((_e2432 ^ (_e2432 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * _e2371.x) * _e2371.y)) * 0.65f) + ((((_e2479 + ((_e2496 - _e2479) * _e2463.x)) + ((_e2513 - _e2479) * _e2463.y)) + (((((_e2479 - _e2496) - _e2513) + (f32(((_e2524 ^ (_e2524 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * _e2463.x) * _e2463.y)) * 0.35f)))) * _e185.z), 0f, 1f);
    switch bitcast<i32>(0u) {
        default: {
            let _e2557 = local_41;
            if _e2557 {
                local = array<f32, 9>(0.282095f, 0.488603f, 0f, 0f, 0f, 0f, -0.315392f, 0f, -0.546274f);
                phi_9199_ = vec3<f32>(0f, 0f, 0f);
                phi_9198_ = 0i;
                loop {
                    let _e2559 = phi_9199_;
                    let _e2561 = phi_9198_;
                    local_42 = _e2559;
                    if (_e2561 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2565 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2561, 0i)), 0i);
                        let _e2568 = local[_e2561];
                        phi_9199_ = (_e2559 + (_e2565.xyz * _e2568));
                        phi_9198_ = (_e2561 + 1i);
                    }
                }
                let _e2573 = local_42;
                let _e2577 = global_1.member_29[1u];
                phi_9200_ = (max(_e2573, vec3<f32>(0f, 0f, 0f)) * _e2577);
                break;
            }
            let _e2580 = global_1.member_8;
            let _e2584 = global_1.member_8[3u];
            phi_9200_ = (_e2580.xyz * _e2584);
            break;
        }
    }
    let _e2587 = phi_9200_;
    let _e2594 = mix((_e1670 + ((1f - _e1670) * _e2303)), 1f, _e2553);
    let _e2597 = global_1.member_7[3u];
    let _e2603 = global_1.member_9[3u];
    phi_9206_ = (1f - exp((_e357 * _e2597)));
    if (_e2603 != 0f) {
        let _e2607 = (_e2603 * (_e201 - _e354).y);
        if (abs(_e2607) < 0.0001f) {
            phi_9205_ = (1f - (0.5f * _e2607));
        } else {
            phi_9205_ = ((1f - exp(min(-(_e2607), 60f))) / _e2607);
        }
        let _e2618 = phi_9205_;
        let _e2622 = global_1.member_6[1u];
        let _e2625 = global_1.member_6[3u];
        phi_9206_ = (1f - exp(((_e357 * (_e2597 * exp(min((-(_e2603) * (_e2622 - _e2625)), 30f)))) * _e2618)));
    }
    let _e2636 = phi_9206_;
    let _e2638 = global_1.member_7;
    let _e2642 = mix(mix((((((_e179.xyz * (_e1710 + _e1724)) * _e1670) * (1f - _e2303)) + ((_e2295 + (_e1896 * (1f - _e2291))) * _e2303)) + (((_e1717 * (((((_e2317 / ((3.1415927f * _e2321) * _e2321)) * (0.5f / max(((_e2312 * sqrt((((_e2313 * _e2313) * _e2326) + _e2317))) + (_e2313 * sqrt((((_e2312 * _e2312) * _e2326) + _e2317)))), 0.00001f))) * (0.02f + (0.98f * pow((1f - clamp(max(dot(_e1019, _e2310), 0f), 0f, 1f)), 5f)))) * _e2312) * 3.1415927f)) * _e1661) * _e181.w)), (_e187.xyz * ((_e2587 + _e1724) + (_e1717 * 0.2f))), vec3(_e2553)), (_e2638.xyz * _e2594), vec3(_e2636));
    global_11 = vec4<f32>(_e2642.x, _e2642.y, _e2642.z, _e2594);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(2) @interpolate(flat) param_1: i32, @location(1) param_2: vec4<f32>, @location(0) param_3: vec3<f32>) -> @location(0) vec4<f32> {
    global_4 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    function_();
    let _e9 = global_11;
    return _e9;
}
