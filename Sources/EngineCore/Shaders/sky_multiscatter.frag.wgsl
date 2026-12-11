// Generated from sky_multiscatter.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 44c2324ce59a38d6
// glsl-fnv1a64: 5fd496fb65dfbcc0

diagnostic(off, derivative_uniformity);

struct type_6 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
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
    member_14: vec4<f32>,
    member_15: mat4x4<f32>,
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
    member_26: mat4x4<f32>,
    member_27: mat4x4<f32>,
    member_28: vec4<f32>,
}

@group(2) @binding(2) 
var<uniform> global: type_6;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: vec4<f32>;
var<private> global_4: vec4<f32>;

fn function_() {
    var phi_1077_: vec3<f32>;
    var phi_1076_: vec3<f32>;
    var phi_1075_: i32;
    var phi_639_: bool;
    var phi_652_: bool;
    var phi_1079_: f32;
    var phi_1078_: f32;
    var phi_1080_: f32;
    var phi_1093_: vec3<f32>;
    var phi_1083_: vec3<f32>;
    var phi_1082_: vec3<f32>;
    var phi_1081_: i32;
    var phi_856_: bool;
    var phi_869_: bool;
    var phi_1108_: vec3<f32>;
    var local: vec3<f32>;
    var local_1: vec3<f32>;
    var phi_1084_: vec3<f32>;
    var local_2: vec3<f32>;
    var local_3: vec3<f32>;
    var local_4: vec3<f32>;
    var local_5: vec3<f32>;
    var local_6: vec3<f32>;
    var local_7: vec3<f32>;
    var local_8: vec3<f32>;
    var local_9: vec3<f32>;
    var local_10: vec3<f32>;

    let _e43 = global_3;
    let _e45 = (_e43.xy * vec2<f32>(0.03125f, 0.03125f));
    let _e48 = ((_e45.x * 2f) - 1f);
    let _e51 = global.member_3[0u];
    let _e56 = global.member_3[1u];
    let _e60 = vec3<f32>(0f, (_e51 + (clamp(_e45.y, 0.002f, 0.998f) * (_e56 - _e51))), 0f);
    let _e65 = vec3<f32>(sqrt(max((1f - (_e48 * _e48)), 0f)), _e48, 0f);
    phi_1077_ = vec3<f32>(0f, 0f, 0f);
    phi_1076_ = vec3<f32>(0f, 0f, 0f);
    phi_1075_ = 0i;
    loop {
        let _e67 = phi_1077_;
        let _e69 = phi_1076_;
        let _e71 = phi_1075_;
        local_3 = _e69;
        local_4 = _e67;
        if (_e71 < 64i) {
            let _e73 = f32(_e71);
            let _e76 = (1f - ((_e73 + 0.5f) * 0.03125f));
            let _e77 = (_e73 * 2.3999631f);
            let _e81 = sqrt(max((1f - (_e76 * _e76)), 0f));
            let _e86 = vec3<f32>((_e81 * cos(_e77)), _e76, (_e81 * sin(_e77)));
            let _e87 = dot(_e60, _e86);
            let _e88 = dot(_e60, _e60);
            let _e89 = (_e51 * _e51);
            let _e90 = (_e88 - _e89);
            let _e91 = (_e87 < 0f);
            phi_639_ = _e91;
            if _e91 {
                phi_639_ = (((_e87 * _e87) - _e90) >= 0f);
            }
            let _e96 = phi_639_;
            phi_652_ = _e96;
            if _e96 {
                phi_652_ = ((-(_e87) - sqrt(((_e87 * _e87) - _e90))) >= 0f);
            }
            let _e104 = phi_652_;
            if _e104 {
                switch bitcast<i32>(0u) {
                    default: {
                        let _e107 = ((_e87 * _e87) - _e90);
                        if (_e107 < 0f) {
                            phi_1079_ = -1f;
                            break;
                        }
                        let _e109 = sqrt(_e107);
                        let _e111 = (-(_e87) - _e109);
                        let _e112 = (_e109 - _e87);
                        if (_e111 >= 0f) {
                            phi_1079_ = _e111;
                            break;
                        }
                        phi_1079_ = select(-1f, _e112, (_e112 >= 0f));
                        break;
                    }
                }
                let _e117 = phi_1079_;
                phi_1080_ = _e117;
            } else {
                switch bitcast<i32>(0u) {
                    default: {
                        let _e122 = ((_e87 * _e87) - (_e88 - (_e56 * _e56)));
                        if (_e122 < 0f) {
                            phi_1078_ = -1f;
                            break;
                        }
                        let _e124 = sqrt(_e122);
                        let _e126 = (-(_e87) - _e124);
                        let _e127 = (_e124 - _e87);
                        if (_e126 >= 0f) {
                            phi_1078_ = _e126;
                            break;
                        }
                        phi_1078_ = select(-1f, _e127, (_e127 >= 0f));
                        break;
                    }
                }
                let _e132 = phi_1078_;
                phi_1080_ = _e132;
            }
            let _e134 = phi_1080_;
            let _e136 = (max(_e134, 0f) * 0.05f);
            phi_1093_ = vec3<f32>(0f, 0f, 0f);
            phi_1083_ = vec3<f32>(0f, 0f, 0f);
            phi_1082_ = vec3<f32>(1f, 1f, 1f);
            phi_1081_ = 0i;
            loop {
                let _e138 = phi_1093_;
                let _e140 = phi_1083_;
                let _e142 = phi_1082_;
                let _e144 = phi_1081_;
                local = _e142;
                local_1 = _e140;
                local_10 = _e140;
                local_2 = _e138;
                if (_e144 < 20i) {
                    let _e150 = (_e60 + (_e86 * ((f32(_e144) + 0.5f) * _e136)));
                    let _e151 = length(_e150);
                    let _e153 = max((_e151 - _e51), 0f);
                    let _e154 = -(_e153);
                    let _e157 = global.member_4[3u];
                    let _e162 = global.member_5[3u];
                    let _e164 = exp((_e154 / _e162));
                    let _e171 = global.member_4;
                    let _e175 = global.member_5;
                    let _e178 = ((_e171.xyz * exp((_e154 / _e157))) + (_e175.xyz * _e164));
                    let _e181 = global.member_6[0u];
                    let _e186 = global.member_7;
                    let _e189 = ((_e178 + vec3((_e181 * _e164))) + (_e186.xyz * max(0f, (1f - (abs((_e153 - 25f)) * 0.06666667f)))));
                    let _e190 = dot(_e150, _e65);
                    let _e192 = (dot(_e150, _e150) - _e89);
                    let _e193 = (_e190 < 0f);
                    phi_856_ = _e193;
                    if _e193 {
                        phi_856_ = (((_e190 * _e190) - _e192) >= 0f);
                    }
                    let _e198 = phi_856_;
                    phi_869_ = _e198;
                    if _e198 {
                        phi_869_ = ((-(_e190) - sqrt(((_e190 * _e190) - _e192))) >= 0f);
                    }
                    let _e206 = phi_869_;
                    if _e206 {
                        phi_1108_ = vec3<f32>(0f, 0f, 0f);
                    } else {
                        let _e209 = dot((_e150 / vec3(_e151)), _e65);
                        let _e210 = (_e56 * _e56);
                        let _e213 = sqrt(max((_e210 - _e89), 0f));
                        let _e214 = (_e151 * _e151);
                        let _e217 = sqrt(max((_e214 - _e89), 0f));
                        let _e228 = (_e56 - _e151);
                        let _e237 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e151) * _e209) + sqrt(max(((_e214 * ((_e209 * _e209) - 1f)) + _e210), 0f))), 0f) - _e228) / max(((_e217 + _e213) - _e228), 0.00001f)), (_e217 / max(_e213, 0.00001f))), 0f);
                        phi_1108_ = _e237.xyz;
                    }
                    let _e240 = phi_1108_;
                    let _e243 = exp((-(_e189) * _e136));
                    let _e245 = (vec3<f32>(1f, 1f, 1f) / max(_e189, vec3<f32>(0.0000001f, 0.0000001f, 0.0000001f)));
                    let _e249 = (vec3<f32>(1f, 1f, 1f) - _e243);
                    local_7 = (_e138 + (((_e142 * _e178) * _e249) * _e245));
                    local_8 = (_e140 + (((_e142 * ((_e178 * 0.07957747f) * _e240)) * _e249) * _e245));
                    local_9 = (_e142 * _e243);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e341 = local_7;
                    phi_1093_ = _e341;
                    let _e344 = local_8;
                    phi_1083_ = _e344;
                    let _e347 = local_9;
                    phi_1082_ = _e347;
                    phi_1081_ = (_e144 + 1i);
                }
            }
            let _e356 = local_10;
            phi_1084_ = _e356;
            if _e104 {
                let _e260 = (_e60 + (_e86 * _e134));
                let _e261 = length(_e260);
                let _e264 = dot((_e260 / vec3(_e261)), _e65);
                let _e265 = (_e56 * _e56);
                let _e268 = sqrt(max((_e265 - _e89), 0f));
                let _e269 = (_e261 * _e261);
                let _e272 = sqrt(max((_e269 - _e89), 0f));
                let _e283 = (_e56 - _e261);
                let _e292 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e261) * _e264) + sqrt(max(((_e269 * ((_e264 * _e264) - 1f)) + _e265), 0f))), 0f) - _e283) / max(((_e272 + _e268) - _e283), 0.00001f)), (_e272 / max(_e268, 0.00001f))), 0f);
                let _e295 = local;
                let _e300 = global.member_8;
                let _e305 = local_1;
                phi_1084_ = (_e305 + ((((_e295 * _e292.xyz) * max(_e264, 0f)) * _e300.xyz) * vec3<f32>(0.31830987f, 0.31830987f, 0.31830987f)));
            }
            let _e308 = phi_1084_;
            let _e311 = local_2;
            local_5 = (_e67 + _e311);
            local_6 = (_e69 + _e308);
            continue;
        } else {
            break;
        }
        continuing {
            let _e329 = local_5;
            phi_1077_ = _e329;
            let _e332 = local_6;
            phi_1076_ = _e332;
            phi_1075_ = (_e71 + 1i);
        }
    }
    let _e315 = local_3;
    let _e318 = local_4;
    let _e322 = ((_e315 * vec3<f32>(0.015625f, 0.015625f, 0.015625f)) / max((vec3<f32>(1f, 1f, 1f) - (_e318 * vec3<f32>(0.015625f, 0.015625f, 0.015625f))), vec3<f32>(0.001f, 0.001f, 0.001f)));
    global_4 = vec4<f32>(_e322.x, _e322.y, _e322.z, 1f);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_3 = param;
    function_();
    let _e3 = global_4;
    return _e3;
}
