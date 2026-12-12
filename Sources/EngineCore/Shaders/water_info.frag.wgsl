// Generated from water_info.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ed14eac5d04881bd
// glsl-fnv1a64: b7c0546fb2378e57

diagnostic(off, derivative_uniformity);

var<private> global: vec4<f32>;
var<private> global_1: vec4<f32>;
var<private> global_2: i32;

fn function_() {
    let _e13 = global_1;
    let _e17 = clamp(((_e13.zw * vec2<f32>(0.03125f, 0.03125f)) + vec2<f32>(0.5f, 0.5f)), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f));
    let _e18 = global_2;
    global = vec4<f32>(_e17.x, _e17.y, 0f, (f32((_e18 + 1i)) * 0.25f));
    return;
}

@fragment 
fn main(@location(1) param: vec4<f32>, @location(2) @interpolate(flat) param_1: i32) -> @location(0) vec4<f32> {
    global_1 = param;
    global_2 = param_1;
    function_();
    let _e5 = global;
    return _e5;
}
