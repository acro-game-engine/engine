// Generated from env_base_atmosphere.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 008dc91917c7271b
// glsl-fnv1a64: 8d5e0b94f3f6071f

diagnostic(off, derivative_uniformity);

struct type_9 {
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

var<private> global: vec4<f32>;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(2) 
var<uniform> global_3: type_9;
var<private> global_4: vec4<f32>;

fn function_() {
    var phi_224_: vec3<f32>;

    let _e35 = global;
    let _e37 = (_e35.xy * vec2<f32>(0.001953125f, 0.00390625f));
    let _e40 = ((_e37.x - 0.5f) * 6.2831855f);
    let _e42 = (_e37.y * 3.1415927f);
    let _e43 = sin(_e42);
    let _e46 = cos(_e42);
    let _e55 = asin(clamp(_e46, -1f, 1f));
    let _e64 = textureSampleLevel(global_1, global_2, vec2<f32>(((atan2((_e43 * sin(_e40)), -((-(_e43) * cos(_e40)))) * 0.15915494f) + 0.5f), (0.5f - ((0.5f * sign(_e55)) * sqrt((abs(_e55) * 0.63661975f))))), 0f);
    let _e67 = global_3.member_14;
    let _e71 = global_3.member_13;
    let _e73 = ((_e64.xyz * _e67.xyz) + _e71.xyz);
    let _e76 = global_3.member_19[3u];
    phi_224_ = _e73;
    if (_e76 > 0.5f) {
        let _e80 = global_3.member_21;
        let _e84 = global_3.member_20[1u];
        let _e90 = global_3.member_22;
        let _e95 = global_3.member_19;
        let _e100 = global_3.member_16[2u];
        phi_224_ = mix(_e73, (((_e80.xyz * (0.08f + (0.25f * max(_e84, 0f)))) + (_e90.xyz * 0.8f)) * _e95.xyz), vec3(((clamp(_e100, 0f, 1f) * 0.85f) * smoothstep(-0.02f, 0.2f, _e46))));
    }
    let _e107 = phi_224_;
    let _e109 = min(max(_e107, vec3<f32>(0f, 0f, 0f)), vec3<f32>(60000f, 60000f, 60000f));
    global_4 = vec4<f32>(_e109.x, _e109.y, _e109.z, 1f);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global = param;
    function_();
    let _e3 = global_4;
    return _e3;
}
