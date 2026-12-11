// Generated from weather_occlusion.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 4e072a6332d58fab
// glsl-fnv1a64: c9fb9623e63bbec1

diagnostic(off, derivative_uniformity);

struct type_7 {
    member: vec4<i32>,
}

struct type_13 {
    member: array<f32>,
}

var<private> global: vec3<u32>;
@group(3) @binding(0) 
var<uniform> global_1: type_7;
@group(2) @binding(24) 
var<storage, read_write> global_2: type_13;
@group(2) @binding(9) 
var global_3: texture_2d<f32>;
@group(2) @binding(17) 
var global_4: sampler;

fn function_() {
    var phi_42_: bool;

    switch bitcast<i32>(0u) {
        default: {
            let _e11 = global;
            let _e13 = bitcast<vec2<i32>>(_e11.xy);
            let _e16 = global_1.member[0u];
            let _e18 = (_e13.x >= _e16);
            phi_42_ = _e18;
            if !(_e18) {
                phi_42_ = (_e13.y >= _e16);
            }
            let _e23 = phi_42_;
            if _e23 {
                break;
            }
            let _e27 = textureLoad(global_3, _e13, 0i);
            global_2.member[((_e13.y * _e16) + _e13.x)] = _e27.x;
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
