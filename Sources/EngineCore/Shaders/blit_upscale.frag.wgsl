// Generated from blit_upscale.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f782d339ce89f41b
// glsl-fnv1a64: f06257ad2f0711fd

diagnostic(off, derivative_uniformity);

var<private> global: vec4<f32>;
@group(1) @binding(1) 
var global_1: sampler;
@group(1) @binding(0) 
var global_2: texture_2d<f32>;
var<private> global_3: vec2<f32>;

fn function_() {
    let _e5 = global_3;
    let _e6 = textureSample(global_2, global_1, _e5);
    global = vec4<f32>(_e6.x, _e6.y, _e6.z, 1f);
    return;
}

@fragment 
fn main(@location(0) param: vec2<f32>) -> @location(0) vec4<f32> {
    global_3 = param;
    function_();
    let _e3 = global;
    return _e3;
}
