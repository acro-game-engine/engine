// Generated from weather_occlusion.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: be9c3c8741c7b01f
// glsl-fnv1a64: 50b0590aae96b94b

diagnostic(off, derivative_uniformity);

struct type_7 {
    member: vec4<i32>,
}

struct type_20 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: array<mat4x4<f32>, 16>,
    member_4: array<vec4<f32>, 16>,
}

struct type_28 {
    member: array<f32>,
}

var<private> global: vec3<u32>;
@group(3) @binding(0) 
var<uniform> global_1: type_7;
@group(2) @binding(9) 
var global_2: texture_2d<f32>;
@group(2) @binding(17) 
var global_3: sampler;
@group(2) @binding(2) 
var<uniform> global_4: type_20;
@group(2) @binding(24) 
var<storage, read_write> global_5: type_28;

fn function_() {
    var local: vec3<f32>;
    var local_1: vec3<f32>;
    var phi_42_: bool;
    var phi_321_: f32;
    var phi_319_: i32;
    var phi_325_: f32;
    var phi_324_: f32;
    var phi_323_: bool;
    var phi_322_: i32;
    var phi_346_: f32;
    var phi_344_: f32;
    var phi_342_: bool;
    var local_2: f32;
    var local_3: f32;
    var local_4: bool;
    var local_5: f32;
    var phi_329_: f32;
    var phi_326_: f32;
    var phi_341_: f32;
    var phi_320_: f32;
    var local_6: f32;
    var local_7: f32;
    var local_8: f32;
    var local_9: bool;
    var local_10: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e35 = global;
            let _e37 = bitcast<vec2<i32>>(_e35.xy);
            let _e40 = global_1.member[0u];
            let _e42 = (_e37.x >= _e40);
            phi_42_ = _e42;
            if !(_e42) {
                phi_42_ = (_e37.y >= _e40);
            }
            let _e47 = phi_42_;
            if _e47 {
                break;
            }
            let _e48 = textureLoad(global_2, _e37, 0i);
            let _e52 = global_4.member_2[0u];
            let _e54 = i32((_e52 + 0.5f));
            phi_320_ = _e48.x;
            if (_e54 > 0i) {
                let _e60 = ((vec2<f32>(_e37) + vec2<f32>(0.5f, 0.5f)) / vec2(f32(_e40)));
                let _e62 = global_4.member;
                let _e66 = (_e62 * vec4<f32>(_e60.x, _e60.y, 0.5f, 1f));
                let _e70 = (_e66.xyz / vec3(_e66.w));
                phi_321_ = _e48.x;
                phi_319_ = 0i;
                loop {
                    let _e72 = phi_321_;
                    let _e74 = phi_319_;
                    local_10 = _e72;
                    if (_e74 < _e54) {
                        let _e78 = global_4.member_3[_e74];
                        let _e83 = (_e78 * vec4<f32>(_e70.x, 0f, _e70.z, 1f)).xyz;
                        local = _e83;
                        let _e85 = _e78[1].xyz;
                        local_1 = _e85;
                        let _e89 = global_4.member_4[_e74][0u];
                        if (_e89 < 0.5f) {
                            phi_325_ = 1000000000000000000000000000000f;
                            phi_324_ = -1000000000000000000000000000000f;
                            phi_323_ = true;
                            phi_322_ = 0i;
                            loop {
                                let _e92 = phi_325_;
                                let _e94 = phi_324_;
                                let _e96 = phi_323_;
                                let _e98 = phi_322_;
                                local_2 = _e94;
                                local_3 = _e92;
                                local_4 = _e96;
                                local_5 = _e92;
                                if (_e98 < 3i) {
                                    let _e101 = local_1[_e98];
                                    if (abs(_e101) < 0.00000001f) {
                                        let _e105 = local[_e98];
                                        phi_346_ = _e92;
                                        phi_344_ = _e94;
                                        phi_342_ = select(_e96, false, (abs(_e105) > 1f));
                                    } else {
                                        let _e110 = local[_e98];
                                        let _e112 = local_1[_e98];
                                        let _e113 = ((-1f - _e110) / _e112);
                                        let _e114 = local[_e98];
                                        let _e116 = local_1[_e98];
                                        let _e117 = ((1f - _e114) / _e116);
                                        phi_346_ = min(_e92, max(_e113, _e117));
                                        phi_344_ = max(_e94, min(_e113, _e117));
                                        phi_342_ = _e96;
                                    }
                                    let _e123 = phi_346_;
                                    let _e125 = phi_344_;
                                    let _e127 = phi_342_;
                                    local_7 = _e123;
                                    local_8 = _e125;
                                    local_9 = _e127;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e189 = local_7;
                                    phi_325_ = _e189;
                                    let _e192 = local_8;
                                    phi_324_ = _e192;
                                    let _e195 = local_9;
                                    phi_323_ = _e195;
                                    phi_322_ = (_e98 + 1i);
                                }
                            }
                            let _e130 = local_2;
                            let _e132 = local_3;
                            let _e135 = local_4;
                            let _e138 = local_5;
                            phi_326_ = select(-1000000000000000000000000000000f, _e138, (_e135 && (_e130 <= _e132)));
                        } else {
                            let _e140 = dot(_e85, _e85);
                            let _e141 = dot(_e83, _e85);
                            let _e148 = ((4f * (_e141 * _e141)) - ((4f * _e140) * (dot(_e83, _e83) - 1f)));
                            phi_329_ = -1000000000000000000000000000000f;
                            if ((_e140 > 0.000000000001f) && (_e148 >= 0f)) {
                                phi_329_ = (((_e141 * -2f) + sqrt(_e148)) / (2f * _e140));
                            }
                            let _e158 = phi_329_;
                            phi_326_ = _e158;
                        }
                        let _e160 = phi_326_;
                        phi_341_ = _e72;
                        if (_e160 > -100000000000000000000000000000f) {
                            let _e163 = global_4.member_1;
                            let _e169 = global_4.member_1[3u];
                            phi_341_ = min(_e72, (dot(_e163.xyz, vec3<f32>(_e70.x, _e160, _e70.z)) + _e169));
                        }
                        let _e173 = phi_341_;
                        local_6 = _e173;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e185 = local_6;
                        phi_321_ = _e185;
                        phi_319_ = (_e74 + 1i);
                    }
                }
                let _e209 = local_10;
                phi_320_ = _e209;
            }
            let _e176 = phi_320_;
            global_5.member[((_e37.y * _e40) + _e37.x)] = _e176;
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global = param;
    function_();
}
