// Generated from screen_space_history.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b93e7fcf4c6e8e57
// glsl-fnv1a64: b6b8ff94647ad793

diagnostic(off, derivative_uniformity);

struct type_10 {
    member: vec4<i32>,
}

@group(2) @binding(17) 
var global: sampler;
var<private> global_1: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_2: type_10;
@group(2) @binding(9) 
var global_3: texture_2d<f32>;
var<private> global_4: vec4<f32>;

fn function_() {
    var phi_158_: vec3<f32>;
    var phi_157_: i32;
    var phi_162_: vec3<f32>;
    var phi_160_: i32;
    var local: vec3<f32>;
    var local_1: vec3<f32>;

    let _e15 = global_1;
    let _e20 = global_2.member[0u];
    let _e25 = global_2.member;
    let _e28 = (1i << bitcast<u32>(_e20));
    phi_158_ = vec3<f32>(0f, 0f, 0f);
    phi_157_ = 0i;
    loop {
        let _e30 = phi_158_;
        let _e32 = phi_157_;
        local = _e30;
        if (_e32 < _e28) {
            phi_162_ = _e30;
            phi_160_ = 0i;
            loop {
                let _e35 = phi_162_;
                let _e37 = phi_160_;
                local_1 = _e35;
                if (_e37 < _e28) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e42 = textureLoad(global_3, clamp(((vec2<i32>(_e15.xy) << bitcast<vec2<u32>>(vec2(_e20))) + vec2<i32>(_e37, _e32)), vec2<i32>(0i, 0i), _e25.yz), 0i);
                    phi_162_ = (_e35 + _e42.xyz);
                    phi_160_ = (_e37 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e71 = local_1;
            phi_158_ = _e71;
            phi_157_ = (_e32 + 1i);
        }
    }
    let _e51 = local;
    let _e52 = (_e51 / vec3(f32((_e28 * _e28))));
    let _e64 = clamp(select(_e52, vec3<f32>(0f, 0f, 0f), vec3((((abs(_e52.x) + abs(_e52.y)) + abs(_e52.z)) >= 1000000000000000000000000000000f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(60000f, 60000f, 60000f));
    global_4 = vec4<f32>(_e64.x, _e64.y, _e64.z, 1f);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_1 = param;
    function_();
    let _e3 = global_4;
    return _e3;
}
