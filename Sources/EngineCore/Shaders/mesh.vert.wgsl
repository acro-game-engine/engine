// Generated from mesh.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ff0ff50285cecd95
// glsl-fnv1a64: bacf28d0113fec6f

diagnostic(off, derivative_uniformity);

struct type_10 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
}

struct type_13 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
    member_10: vec4<f32>,
}

struct VertexOutput {
    @builtin(position) member: vec4<f32>,
    @location(0) member_1: vec3<f32>,
    @location(1) member_2: vec3<f32>,
    @location(2) member_3: vec2<f32>,
    @location(3) member_4: vec4<f32>,
    @location(5) member_5: vec4<f32>,
    @location(6) member_6: vec4<f32>,
    @location(7) member_7: vec4<f32>,
    @location(8) member_8: vec4<f32>,
    @location(4) member_9: vec3<f32>,
    @location(11) member_10: vec3<f32>,
    @location(12) member_11: vec3<f32>,
    @location(13) member_12: vec3<f32>,
}

var<private> global: vec4<f32>;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: vec3<f32>;
var<private> global_9: type_10 = type_10(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
@group(0) @binding(0) 
var<uniform> global_10: type_13;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec2<f32>;
var<private> global_15: vec2<f32>;
var<private> global_16: vec4<f32>;
var<private> global_17: vec4<f32>;
var<private> global_18: vec4<f32>;
var<private> global_19: vec4<f32>;
var<private> global_20: vec4<f32>;
var<private> global_21: vec4<f32>;
var<private> global_22: vec4<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec3<f32>;
var<private> global_25: vec3<f32>;
var<private> global_26: vec3<f32>;
var<private> global_27: vec3<f32>;

fn function_() {
    let _e36 = global;
    let _e37 = global_1;
    let _e38 = global_2;
    let _e39 = global_3;
    let _e41 = global_4;
    let _e42 = global_5;
    let _e43 = global_6;
    let _e44 = global_7;
    let _e46 = global_8;
    let _e50 = vec4<f32>(_e46.x, _e46.y, _e46.z, 1f);
    let _e51 = (mat4x4<f32>(_e36, _e37, _e38, _e39) * _e50);
    let _e53 = _e36.xyz;
    let _e54 = _e37.xyz;
    let _e55 = _e38.xyz;
    let _e58 = cross(_e53, _e54);
    let _e62 = select(1f, -1f, (dot(_e58, _e55) < 0f));
    let _e64 = global_10.member;
    global_9.member = (_e64 * _e51);
    let _e69 = global_9.member[1u];
    global_9.member[1u] = -(_e69);
    global_11 = _e51.xyz;
    let _e72 = global_13;
    global_12 = ((mat3x3<f32>(cross(_e54, _e55), cross(_e55, _e53), _e58) * _e72) * _e62);
    let _e75 = global_15;
    global_14 = _e75;
    let _e76 = global_17;
    global_16 = _e76;
    let _e77 = global_19;
    global_18 = _e77;
    let _e79 = global_10.member_2;
    global_20 = (_e79 * _e51);
    let _e82 = global_10.member_3;
    global_21 = (_e82 * (mat4x4<f32>(_e41, _e42, _e43, _e44) * _e50));
    let _e97 = global_23;
    let _e99 = (mat3x3<f32>(vec3<f32>(_e36.x, _e36.y, _e36.z), vec3<f32>(_e37.x, _e37.y, _e37.z), vec3<f32>(_e38.x, _e38.y, _e38.z)) * _e97.xyz);
    let _e101 = global_23[3u];
    global_22 = vec4<f32>(_e99.x, _e99.y, _e99.z, (_e101 * _e62));
    global_24 = _e46;
    global_25 = _e53;
    global_26 = _e54;
    global_27 = _e55;
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(7) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @location(9) param_6: vec4<f32>, @location(10) param_7: vec4<f32>, @location(0) param_8: vec3<f32>, @location(1) param_9: vec3<f32>, @location(2) param_10: vec2<f32>, @location(11) param_11: vec4<f32>, @location(12) param_12: vec4<f32>, @location(13) param_13: vec4<f32>) -> VertexOutput {
    global = param;
    global_1 = param_1;
    global_2 = param_2;
    global_3 = param_3;
    global_4 = param_4;
    global_5 = param_5;
    global_6 = param_6;
    global_7 = param_7;
    global_8 = param_8;
    global_13 = param_9;
    global_15 = param_10;
    global_17 = param_11;
    global_19 = param_12;
    global_23 = param_13;
    function_();
    let _e43 = global_9.member.y;
    global_9.member.y = -(_e43);
    let _e45 = global_9.member;
    let _e46 = global_11;
    let _e47 = global_12;
    let _e48 = global_14;
    let _e49 = global_16;
    let _e50 = global_18;
    let _e51 = global_20;
    let _e52 = global_21;
    let _e53 = global_22;
    let _e54 = global_24;
    let _e55 = global_25;
    let _e56 = global_26;
    let _e57 = global_27;
    return VertexOutput(_e45, _e46, _e47, _e48, _e49, _e50, _e51, _e52, _e53, _e54, _e55, _e56, _e57);
}
