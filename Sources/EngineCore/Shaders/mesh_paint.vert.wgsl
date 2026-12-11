// Generated from mesh_paint.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 67c8cf8064e90c22
// glsl-fnv1a64: b6f2324cb671e9d1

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
    @location(9) member_13: vec4<f32>,
    @location(10) member_14: vec4<f32>,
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
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec4<f32>;

fn function_() {
    let _e40 = global;
    let _e41 = global_1;
    let _e42 = global_2;
    let _e43 = global_3;
    let _e45 = global_4;
    let _e46 = global_5;
    let _e47 = global_6;
    let _e48 = global_7;
    let _e50 = global_8;
    let _e54 = vec4<f32>(_e50.x, _e50.y, _e50.z, 1f);
    let _e55 = (mat4x4<f32>(_e40, _e41, _e42, _e43) * _e54);
    let _e57 = _e40.xyz;
    let _e58 = _e41.xyz;
    let _e59 = _e42.xyz;
    let _e62 = cross(_e57, _e58);
    let _e66 = select(1f, -1f, (dot(_e62, _e59) < 0f));
    let _e68 = global_10.member;
    global_9.member = (_e68 * _e55);
    let _e73 = global_9.member[1u];
    global_9.member[1u] = -(_e73);
    global_11 = _e55.xyz;
    let _e76 = global_13;
    global_12 = ((mat3x3<f32>(cross(_e58, _e59), cross(_e59, _e57), _e62) * _e76) * _e66);
    let _e79 = global_15;
    global_14 = _e79;
    let _e80 = global_17;
    global_16 = _e80;
    let _e81 = global_19;
    global_18 = _e81;
    let _e83 = global_10.member_2;
    global_20 = (_e83 * _e55);
    let _e86 = global_10.member_3;
    global_21 = (_e86 * (mat4x4<f32>(_e45, _e46, _e47, _e48) * _e54));
    let _e101 = global_23;
    let _e103 = (mat3x3<f32>(vec3<f32>(_e40.x, _e40.y, _e40.z), vec3<f32>(_e41.x, _e41.y, _e41.z), vec3<f32>(_e42.x, _e42.y, _e42.z)) * _e101.xyz);
    let _e105 = global_23[3u];
    global_22 = vec4<f32>(_e103.x, _e103.y, _e103.z, (_e105 * _e66));
    global_24 = _e50;
    global_25 = _e57;
    global_26 = _e58;
    global_27 = _e59;
    let _e111 = global_29;
    global_28 = _e111;
    let _e112 = global_31;
    global_30 = _e112;
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(7) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @location(9) param_6: vec4<f32>, @location(10) param_7: vec4<f32>, @location(0) param_8: vec3<f32>, @location(1) param_9: vec3<f32>, @location(2) param_10: vec2<f32>, @location(11) param_11: vec4<f32>, @location(12) param_12: vec4<f32>, @location(13) param_13: vec4<f32>, @location(14) param_14: vec4<f32>, @location(15) param_15: vec4<f32>) -> VertexOutput {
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
    global_29 = param_14;
    global_31 = param_15;
    function_();
    let _e49 = global_9.member.y;
    global_9.member.y = -(_e49);
    let _e51 = global_9.member;
    let _e52 = global_11;
    let _e53 = global_12;
    let _e54 = global_14;
    let _e55 = global_16;
    let _e56 = global_18;
    let _e57 = global_20;
    let _e58 = global_21;
    let _e59 = global_22;
    let _e60 = global_24;
    let _e61 = global_25;
    let _e62 = global_26;
    let _e63 = global_27;
    let _e64 = global_28;
    let _e65 = global_30;
    return VertexOutput(_e51, _e52, _e53, _e54, _e55, _e56, _e57, _e58, _e59, _e60, _e61, _e62, _e63, _e64, _e65);
}
