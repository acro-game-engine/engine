// Generated from clouds_resolve.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 8c9c55032919f0f6
// glsl-fnv1a64: 53279b15e9367ea6

diagnostic(off, derivative_uniformity);

struct type_7 {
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

struct type_12 {
    member: vec4<f32>,
}

var<private> global: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_1: type_7;
@group(2) @binding(9) 
var global_2: texture_2d<f32>;
@group(2) @binding(17) 
var global_3: sampler;
@group(3) @binding(0) 
var<uniform> global_4: type_12;
var<private> global_5: vec4<f32>;
@group(2) @binding(10) 
var global_6: texture_2d<f32>;
@group(2) @binding(18) 
var global_7: sampler;

fn function_() {
    var phi_144_: bool;
    var phi_151_: bool;
    var phi_158_: bool;
    var phi_251_: vec4<f32>;
    var phi_250_: vec4<f32>;
    var phi_249_: i32;
    var phi_255_: vec4<f32>;
    var phi_254_: vec4<f32>;
    var phi_252_: i32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e23 = global;
            let _e25 = vec2<i32>(_e23.xy);
            let _e27 = global_1.member_24;
            let _e28 = _e27.zw;
            let _e30 = textureLoad(global_2, _e25, 0i);
            let _e33 = global_4.member[0u];
            if (_e33 < 0.5f) {
                global_5 = _e30;
                break;
            }
            let _e37 = ((vec2<f32>(_e25) + vec2<f32>(0.5f, 0.5f)) / _e28);
            let _e39 = global_1.member;
            let _e47 = (_e39 * vec4<f32>(((_e37.x * 2f) - 1f), (1f - (_e37.y * 2f)), 1f, 1f));
            let _e52 = normalize((_e47.xyz / vec3(_e47.w)));
            let _e54 = global_1.member_27;
            let _e59 = (_e54 * vec4<f32>(_e52.x, _e52.y, _e52.z, 0f));
            if (_e59.w <= 0f) {
                global_5 = _e30;
                break;
            }
            let _e65 = (((_e59.x / _e59.w) * 0.5f) + 0.5f);
            let _e69 = (0.5f - ((_e59.y / _e59.w) * 0.5f));
            let _e71 = (_e65 < 0f);
            phi_144_ = _e71;
            if !(_e71) {
                phi_144_ = (_e69 < 0f);
            }
            let _e75 = phi_144_;
            phi_151_ = _e75;
            if !(_e75) {
                phi_151_ = (_e65 > 1f);
            }
            let _e79 = phi_151_;
            phi_158_ = _e79;
            if !(_e79) {
                phi_158_ = (_e69 > 1f);
            }
            let _e83 = phi_158_;
            if _e83 {
                global_5 = _e30;
                break;
            }
            phi_251_ = _e30;
            phi_250_ = _e30;
            phi_249_ = -1i;
            loop {
                let _e85 = phi_251_;
                let _e87 = phi_250_;
                let _e89 = phi_249_;
                local = _e87;
                local_1 = _e85;
                if (_e89 <= 1i) {
                    phi_255_ = _e85;
                    phi_254_ = _e87;
                    phi_252_ = -1i;
                    loop {
                        let _e92 = phi_255_;
                        let _e94 = phi_254_;
                        let _e96 = phi_252_;
                        local_2 = _e92;
                        local_3 = _e94;
                        if (_e96 <= 1i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e102 = textureLoad(global_2, clamp((_e25 + vec2<i32>(_e96, _e89)), vec2<i32>(0i, 0i), (vec2<i32>(_e28) - vec2<i32>(1i, 1i))), 0i);
                            phi_255_ = max(_e92, _e102);
                            phi_254_ = min(_e94, _e102);
                            phi_252_ = (_e96 + 1i);
                        }
                    }
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e123 = local_2;
                    phi_251_ = _e123;
                    let _e126 = local_3;
                    phi_250_ = _e126;
                    phi_249_ = (_e89 + 1i);
                }
            }
            let _e107 = textureSampleLevel(global_6, global_7, vec2<f32>(_e65, _e69), 0f);
            let _e109 = local;
            let _e111 = local_1;
            let _e115 = global_4.member[1u];
            global_5 = mix(clamp(_e107, _e109, _e111), _e30, vec4(_e115));
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global = param;
    function_();
    let _e3 = global_5;
    return _e3;
}
