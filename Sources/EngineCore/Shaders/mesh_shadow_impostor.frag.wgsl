// Generated from mesh_shadow_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c80629043129dd98
// glsl-fnv1a64: 485c85095581090c

diagnostic(off, derivative_uniformity);

struct type_9 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
}

var<private> global: vec4<f32>;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: vec4<f32>;
var<private> global_4: vec2<f32>;
var<private> global_5: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_6: type_9;

fn function_() {
    let _e20 = global[3u];
    let _e22 = global_3[0u];
    let _e23 = global_4;
    let _e25 = floor((_e22 + 0.5f));
    let _e27 = floor((_e25 / _e20));
    let _e31 = clamp(_e23, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e37 = vec2(_e20);
    let _e39 = textureSample(global_1, global_2, ((vec2<f32>((_e25 - (_e20 * _e27)), _e27) + vec2<f32>(_e31.x, (1f - _e31.y))) / _e37));
    let _e42 = global[0u];
    let _e45 = global_3[1u];
    let _e46 = global_5;
    let _e49 = floor((_e45 + 0.5f));
    let _e51 = floor((_e49 / _e20));
    let _e55 = clamp(_e46.xy, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e62 = textureSample(global_1, global_2, ((vec2<f32>((_e49 - (_e20 * _e51)), _e51) + vec2<f32>(_e55.x, (1f - _e55.y))) / _e37));
    let _e65 = global[1u];
    let _e69 = global_3[2u];
    let _e72 = floor((_e69 + 0.5f));
    let _e74 = floor((_e72 / _e20));
    let _e78 = clamp(_e46.zw, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e85 = textureSample(global_1, global_2, ((vec2<f32>((_e72 - (_e20 * _e74)), _e74) + vec2<f32>(_e78.x, (1f - _e78.y))) / _e37));
    let _e88 = global[2u];
    let _e93 = global_6.member[3u];
    let _e97 = global_6.member_6[0u];
    if ((_e93 * (((_e39.w * _e42) + (_e62.w * _e65)) + (_e85.w * _e88))) < _e97) {
        discard;
    }
    return;
}

@fragment 
fn main(@location(2) param: vec4<f32>, @location(3) param_1: vec4<f32>, @location(0) param_2: vec2<f32>, @location(1) param_3: vec4<f32>) {
    global = param;
    global_3 = param_1;
    global_4 = param_2;
    global_5 = param_3;
    function_();
}
