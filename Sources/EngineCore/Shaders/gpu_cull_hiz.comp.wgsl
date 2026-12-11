// Generated from gpu_cull_hiz.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 87aa03ccae20c338
// glsl-fnv1a64: b1937141241007f1

diagnostic(off, derivative_uniformity);

struct type_4 {
    member: vec4<i32>,
    member_1: vec4<i32>,
}

struct type_15 {
    member: array<f32>,
}

@group(3) @binding(0) 
var<uniform> global: type_4;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(24) 
var<storage, read_write> global_3: type_15;
var<private> global_4: vec3<u32>;

fn function_() {
    var phi_98_: bool;
    var phi_347_: f32;
    var local: vec2<i32>;
    var local_1: bool;
    var phi_348_: f32;
    var local_2: vec2<i32>;
    var local_3: bool;
    var phi_349_: f32;
    var local_4: vec2<i32>;
    var local_5: bool;
    var phi_350_: f32;
    var phi_351_: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e19 = global_4;
            let _e21 = bitcast<vec2<i32>>(_e19.xy);
            let _e25 = global.member_1[0u];
            let _e26 = (_e21.x >= _e25);
            phi_98_ = _e26;
            if !(_e26) {
                let _e31 = global.member_1[1u];
                phi_98_ = (_e21.y >= _e31);
            }
            let _e34 = phi_98_;
            if _e34 {
                break;
            }
            let _e35 = (_e21 * vec2<i32>(2i, 2i));
            switch bitcast<i32>(0u) {
                default: {
                    let _e38 = global.member;
                    let _e40 = (_e38.xy - vec2<i32>(1i, 1i));
                    let _e41 = min(_e35, _e40);
                    let _e44 = global.member[3u];
                    let _e45 = (_e44 == 1i);
                    local = _e40;
                    local_1 = _e45;
                    local_2 = _e40;
                    local_3 = _e45;
                    local_4 = _e40;
                    local_5 = _e45;
                    if _e45 {
                        let _e46 = textureLoad(global_1, _e41, 0i);
                        phi_347_ = _e46.x;
                        break;
                    }
                    let _e50 = global.member[2u];
                    let _e54 = global.member[0u];
                    let _e61 = global_3.member[((_e50 + (_e41.y * _e54)) + _e41.x)];
                    phi_347_ = _e61;
                    break;
                }
            }
            let _e63 = phi_347_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e67 = local;
                    let _e68 = min((_e35 + vec2<i32>(1i, 0i)), _e67);
                    let _e70 = local_1;
                    if _e70 {
                        let _e71 = textureLoad(global_1, _e68, 0i);
                        phi_348_ = _e71.x;
                        break;
                    }
                    let _e75 = global.member[2u];
                    let _e79 = global.member[0u];
                    let _e86 = global_3.member[((_e75 + (_e68.y * _e79)) + _e68.x)];
                    phi_348_ = _e86;
                    break;
                }
            }
            let _e88 = phi_348_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e92 = local_2;
                    let _e93 = min((_e35 + vec2<i32>(0i, 1i)), _e92);
                    let _e95 = local_3;
                    if _e95 {
                        let _e96 = textureLoad(global_1, _e93, 0i);
                        phi_349_ = _e96.x;
                        break;
                    }
                    let _e100 = global.member[2u];
                    let _e104 = global.member[0u];
                    let _e111 = global_3.member[((_e100 + (_e93.y * _e104)) + _e93.x)];
                    phi_349_ = _e111;
                    break;
                }
            }
            let _e113 = phi_349_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e117 = local_4;
                    let _e118 = min((_e35 + vec2<i32>(1i, 1i)), _e117);
                    let _e120 = local_5;
                    if _e120 {
                        let _e121 = textureLoad(global_1, _e118, 0i);
                        phi_350_ = _e121.x;
                        break;
                    }
                    let _e125 = global.member[2u];
                    let _e129 = global.member[0u];
                    let _e136 = global_3.member[((_e125 + (_e118.y * _e129)) + _e118.x)];
                    phi_350_ = _e136;
                    break;
                }
            }
            let _e138 = phi_350_;
            let _e141 = global.member_1[3u];
            if (_e141 == 1i) {
                phi_351_ = min(min(_e63, _e88), min(_e113, _e138));
            } else {
                phi_351_ = max(max(_e63, _e88), max(_e113, _e138));
            }
            let _e150 = phi_351_;
            let _e153 = global.member_1[2u];
            global_3.member[((_e153 + (_e21.y * _e25)) + _e21.x)] = _e150;
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_4 = param;
    function_();
}
