// Generated from sky_transmittance.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: dec8e8668c949735
// glsl-fnv1a64: 71fadb60289bc7b2

diagnostic(off, derivative_uniformity);

struct type_5 {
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
var<uniform> global: type_5;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;

fn function_() {
    var phi_544_: f32;
    var phi_545_: f32;
    var phi_547_: vec3<f32>;
    var phi_546_: i32;
    var local: vec3<f32>;

    let _e26 = global_1;
    let _e28 = (_e26.xy * vec2<f32>(0.00390625f, 0.015625f));
    let _e31 = global.member_3[1u];
    let _e34 = global.member_3[0u];
    let _e35 = (_e31 * _e31);
    let _e36 = (_e34 * _e34);
    let _e39 = sqrt(max((_e35 - _e36), 0f));
    let _e41 = (_e39 * _e28.y);
    let _e42 = (_e41 * _e41);
    let _e44 = sqrt((_e42 + _e36));
    let _e45 = (_e31 - _e44);
    let _e50 = (_e45 + (_e28.x * ((_e41 + _e39) - _e45)));
    if (_e50 == 0f) {
        phi_544_ = 1f;
    } else {
        phi_544_ = ((((_e39 * _e39) - _e42) - (_e50 * _e50)) / ((2f * _e44) * _e50));
    }
    let _e60 = phi_544_;
    let _e61 = clamp(_e60, -1f, 1f);
    let _e62 = vec3<f32>(0f, _e44, 0f);
    let _e67 = vec3<f32>(sqrt(max((1f - (_e61 * _e61)), 0f)), _e61, 0f);
    switch bitcast<i32>(0u) {
        default: {
            let _e69 = dot(_e62, _e67);
            let _e73 = ((_e69 * _e69) - (dot(_e62, _e62) - _e35));
            if (_e73 < 0f) {
                phi_545_ = -1f;
                break;
            }
            let _e75 = sqrt(_e73);
            let _e77 = (-(_e69) - _e75);
            let _e78 = (_e75 - _e69);
            if (_e77 >= 0f) {
                phi_545_ = _e77;
                break;
            }
            phi_545_ = select(-1f, _e78, (_e78 >= 0f));
            break;
        }
    }
    let _e83 = phi_545_;
    let _e85 = (max(_e83, 0f) * 0.025f);
    phi_547_ = vec3<f32>(0f, 0f, 0f);
    phi_546_ = 0i;
    loop {
        let _e87 = phi_547_;
        let _e89 = phi_546_;
        local = _e87;
        if (_e89 < 40i) {
            continue;
        } else {
            break;
        }
        continuing {
            let _e98 = max((length((_e62 + (_e67 * ((f32(_e89) + 0.5f) * _e85)))) - _e34), 0f);
            let _e99 = -(_e98);
            let _e102 = global.member_4[3u];
            let _e107 = global.member_5[3u];
            let _e109 = exp((_e99 / _e107));
            let _e116 = global.member_4;
            let _e120 = global.member_5;
            let _e126 = global.member_6[0u];
            let _e131 = global.member_7;
            phi_547_ = (_e87 + (((((_e116.xyz * exp((_e99 / _e102))) + (_e120.xyz * _e109)) + vec3((_e126 * _e109))) + (_e131.xyz * max(0f, (1f - (abs((_e98 - 25f)) * 0.06666667f))))) * _e85));
            phi_546_ = (_e89 + 1i);
        }
    }
    let _e139 = local;
    let _e141 = exp(-(_e139));
    global_2 = vec4<f32>(_e141.x, _e141.y, _e141.z, 1f);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_1 = param;
    function_();
    let _e3 = global_2;
    return _e3;
}
