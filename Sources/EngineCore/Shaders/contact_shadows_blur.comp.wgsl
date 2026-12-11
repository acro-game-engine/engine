// Generated from contact_shadows_blur.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f1fbde7a0098b124
// glsl-fnv1a64: 410b60a74e986858

diagnostic(off, derivative_uniformity);

struct type_7 {
    member: vec4<i32>,
}

struct type_12 {
    member: array<u32>,
}

var<private> global: vec3<u32>;
@group(3) @binding(0) 
var<uniform> global_1: type_7;
@group(2) @binding(24) 
var<storage> global_2: type_12;
@group(2) @binding(25) 
var<storage, read_write> global_3: type_12;

fn function_() {
    var phi_45_: bool;
    var phi_257_: f32;
    var phi_256_: f32;
    var phi_255_: i32;
    var phi_146_: bool;
    var phi_155_: bool;
    var phi_164_: bool;
    var phi_269_: f32;
    var phi_268_: f32;
    var local: f32;
    var local_1: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e25 = global;
            let _e27 = bitcast<vec2<i32>>(_e25.xy);
            let _e29 = global_1.member;
            let _e32 = (_e27.x >= _e29.x);
            phi_45_ = _e32;
            if !(_e32) {
                phi_45_ = (_e27.y >= _e29.y);
            }
            let _e38 = phi_45_;
            if _e38 {
                break;
            }
            let _e41 = ((_e27.y * _e29.x) + _e27.x);
            let _e44 = global_2.member[_e41];
            let _e45 = (_e44 & 4294967040u);
            let _e46 = bitcast<f32>(_e45);
            if (_e46 > 1000000000000000000000000000000f) {
                global_3.member[_e41] = _e44;
                break;
            }
            let _e54 = global_1.member[2u];
            let _e57 = max((f32(_e54) * 0.5f), 0.5f);
            let _e60 = global_1.member[3u];
            phi_257_ = 0f;
            phi_256_ = 0f;
            phi_255_ = -(_e54);
            loop {
                let _e66 = phi_257_;
                let _e68 = phi_256_;
                let _e70 = phi_255_;
                local = _e66;
                local_1 = _e68;
                if (_e70 <= _e54) {
                    let _e74 = (_e27 + (select(vec2<i32>(0i, 1i), vec2<i32>(1i, 0i), vec2((_e60 == 0i))) * vec2(_e70)));
                    let _e76 = (_e74.x < 0i);
                    phi_146_ = _e76;
                    if !(_e76) {
                        phi_146_ = (_e74.y < 0i);
                    }
                    let _e81 = phi_146_;
                    phi_155_ = _e81;
                    if !(_e81) {
                        phi_155_ = (_e74.x >= _e29.x);
                    }
                    let _e85 = phi_155_;
                    phi_164_ = _e85;
                    if !(_e85) {
                        phi_164_ = (_e74.y >= _e29.y);
                    }
                    let _e91 = phi_164_;
                    if _e91 {
                        phi_269_ = _e66;
                        phi_268_ = _e68;
                        continue;
                    }
                    let _e97 = global_2.member[((_e74.y * _e29.x) + _e74.x)];
                    if (abs((bitcast<f32>((_e97 & 4294967040u)) - _e46)) > ((0.005f * _e46) + 0.001f)) {
                        phi_269_ = _e66;
                        phi_268_ = _e68;
                        continue;
                    }
                    let _e108 = exp(((-0.5f * f32((_e70 * _e70))) / (_e57 * _e57)));
                    phi_269_ = (_e66 + _e108);
                    phi_268_ = (_e68 + (_e108 * f32((_e97 & 255u))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e115 = phi_269_;
                    let _e117 = phi_268_;
                    phi_257_ = _e115;
                    phi_256_ = _e117;
                    phi_255_ = (_e70 + 1i);
                }
            }
            let _e120 = local;
            let _e123 = local_1;
            global_3.member[_e41] = (_e45 | u32((clamp((_e123 / max(_e120, 0.000001f)), 0f, 255f) + 0.5f)));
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
