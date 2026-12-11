// Generated from mesh_wind.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 6ab3a7b168fe0117
// glsl-fnv1a64: b94c27ee91d897e9

diagnostic(off, derivative_uniformity);

struct type_7 {
    member: array<vec4<f32>, 8>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
}

struct type_17 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
}

struct type_19 {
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

@group(2) @binding(2) 
var<uniform> global: type_7;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec3<f32>;
var<private> global_10: type_17 = type_17(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
@group(0) @binding(0) 
var<uniform> global_11: type_19;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec2<f32>;
var<private> global_16: vec2<f32>;
var<private> global_17: vec4<f32>;
var<private> global_18: vec4<f32>;
var<private> global_19: vec4<f32>;
var<private> global_20: vec4<f32>;
var<private> global_21: vec4<f32>;
var<private> global_22: vec4<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec4<f32>;
var<private> global_25: vec3<f32>;
var<private> global_26: vec3<f32>;
var<private> global_27: vec3<f32>;
var<private> global_28: vec3<f32>;

fn function_() {
    var phi_979_: vec3<f32>;
    var phi_980_: vec3<f32>;

    let _e73 = global_1;
    let _e74 = global_2;
    let _e75 = global_3;
    let _e76 = global_4;
    let _e77 = mat4x4<f32>(_e73, _e74, _e75, _e76);
    let _e78 = global_5;
    let _e79 = global_6;
    let _e80 = global_7;
    let _e81 = global_8;
    let _e82 = mat4x4<f32>(_e78, _e79, _e80, _e81);
    let _e83 = global_9;
    let _e86 = global.member_4[0u];
    let _e88 = global.member_1;
    let _e93 = vec4<f32>(_e88.x, _e88.y, _e88.z, 1f);
    let _e107 = mat3x3<f32>(vec3<f32>(_e73.x, _e73.y, _e73.z), vec3<f32>(_e74.x, _e74.y, _e74.z), vec3<f32>(_e75.x, _e75.y, _e75.z));
    let _e109 = global.member_2;
    let _e110 = _e109.xyz;
    let _e113 = max(dot(_e110, (_e83 - _e88.xyz)), 0f);
    let _e116 = global.member_3[2u];
    let _e118 = global.member_3;
    let _e119 = _e118.xy;
    let _e120 = (_e77 * _e93).xz;
    let _e125 = ((dot(_e120, _e119) * 0.35f) + (dot(_e120, vec2<f32>(0.83f, -0.57f)) * 1.7f));
    let _e138 = global.member_3[3u];
    let _e142 = (1f + (_e138 * (((0.5f + ((0.5f * sin(((_e86 * 0.61f) + _e125))) * sin(((_e86 * 0.23f) + (_e125 * 0.7f))))) * 1.6f) - 0.6f)));
    let _e156 = global.member_2[3u];
    let _e157 = ((((((_e116 * _e142) * (0.75f + (0.25f * sin(((_e86 * 1.7f) + (_e125 * 1.3f)))))) * 0.06f) * _e113) * _e113) * _e156);
    let _e161 = vec3<f32>(_e118.x, 0f, _e118.y);
    let _e162 = (transpose(_e107) * _e161);
    let _e163 = dot(_e162, _e162);
    if (_e163 > 0.000000000001f) {
        phi_979_ = (_e162 * inverseSqrt(_e163));
    } else {
        phi_979_ = vec3<f32>(0f, 0f, 0f);
    }
    let _e168 = phi_979_;
    let _e172 = max(_e113, 0.001f);
    let _e176 = dot(_e83, vec3<f32>(3.1f, 2.3f, 2.7f));
    let _e182 = (_e176 * 1.7f);
    let _e191 = global.member_1[3u];
    let _e192 = (_e191 * _e116);
    let _e197 = clamp((_e113 * 3f), 0f, 1f);
    let _e208 = vec3<f32>(sin(((_e176 * 1.3f) + 1f)), cos((_e176 * 0.9f)), sin((_e182 + 2f)));
    let _e211 = (_e83 + (((_e168 * _e157) - (_e110 * (((0.5f * _e157) * _e157) / _e172))) + (_e208 * ((((_e192 * (0.6f + (0.4f * _e142))) * _e197) * 0.02f) * (sin((((_e86 * 7.3f) + _e176) + _e125)) + (0.5f * sin((((_e86 * 11.1f) + _e182) + (_e125 * 2.1f)))))))));
    let _e214 = global.member_4[1u];
    let _e229 = (_e82 * _e93).xz;
    let _e234 = ((dot(_e229, _e119) * 0.35f) + (dot(_e229, vec2<f32>(0.83f, -0.57f)) * 1.7f));
    let _e248 = (1f + (_e138 * (((0.5f + ((0.5f * sin(((_e214 * 0.61f) + _e234))) * sin(((_e214 * 0.23f) + (_e234 * 0.7f))))) * 1.6f) - 0.6f)));
    let _e260 = ((((((_e116 * _e248) * (0.75f + (0.25f * sin(((_e214 * 1.7f) + (_e234 * 1.3f)))))) * 0.06f) * _e113) * _e113) * _e156);
    let _e262 = (transpose(mat3x3<f32>(vec3<f32>(_e78.x, _e78.y, _e78.z), vec3<f32>(_e79.x, _e79.y, _e79.z), vec3<f32>(_e80.x, _e80.y, _e80.z))) * _e161);
    let _e263 = dot(_e262, _e262);
    if (_e263 > 0.000000000001f) {
        phi_980_ = (_e262 * inverseSqrt(_e263));
    } else {
        phi_980_ = vec3<f32>(0f, 0f, 0f);
    }
    let _e268 = phi_980_;
    let _e294 = (_e83 + (((_e268 * _e260) - (_e110 * (((0.5f * _e260) * _e260) / _e172))) + (_e208 * ((((_e192 * (0.6f + (0.4f * _e248))) * _e197) * 0.02f) * (sin((((_e214 * 7.3f) + _e176) + _e234)) + (0.5f * sin((((_e214 * 11.1f) + _e182) + (_e234 * 2.1f)))))))));
    let _e299 = (_e77 * vec4<f32>(_e211.x, _e211.y, _e211.z, 1f));
    let _e305 = _e73.xyz;
    let _e306 = _e74.xyz;
    let _e307 = _e75.xyz;
    let _e310 = cross(_e305, _e306);
    let _e314 = select(1f, -1f, (dot(_e310, _e307) < 0f));
    let _e316 = global_11.member;
    global_10.member = (_e316 * _e299);
    let _e321 = global_10.member[1u];
    global_10.member[1u] = -(_e321);
    global_12 = _e299.xyz;
    let _e324 = global_14;
    global_13 = ((mat3x3<f32>(cross(_e306, _e307), cross(_e307, _e305), _e310) * _e324) * _e314);
    let _e327 = global_16;
    global_15 = _e327;
    let _e328 = global_18;
    global_17 = _e328;
    let _e329 = global_20;
    global_19 = _e329;
    let _e331 = global_11.member_2;
    global_21 = (_e331 * _e299);
    let _e334 = global_11.member_3;
    global_22 = (_e334 * (_e82 * vec4<f32>(_e294.x, _e294.y, _e294.z, 1f)));
    let _e336 = global_24;
    let _e338 = (_e107 * _e336.xyz);
    let _e340 = global_24[3u];
    global_23 = vec4<f32>(_e338.x, _e338.y, _e338.z, (_e340 * _e314));
    global_25 = _e83;
    global_26 = _e305;
    global_27 = _e306;
    global_28 = _e307;
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(7) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @location(9) param_6: vec4<f32>, @location(10) param_7: vec4<f32>, @location(0) param_8: vec3<f32>, @location(1) param_9: vec3<f32>, @location(2) param_10: vec2<f32>, @location(11) param_11: vec4<f32>, @location(12) param_12: vec4<f32>, @location(13) param_13: vec4<f32>) -> VertexOutput {
    global_1 = param;
    global_2 = param_1;
    global_3 = param_2;
    global_4 = param_3;
    global_5 = param_4;
    global_6 = param_5;
    global_7 = param_6;
    global_8 = param_7;
    global_9 = param_8;
    global_14 = param_9;
    global_16 = param_10;
    global_18 = param_11;
    global_20 = param_12;
    global_24 = param_13;
    function_();
    let _e43 = global_10.member.y;
    global_10.member.y = -(_e43);
    let _e45 = global_10.member;
    let _e46 = global_12;
    let _e47 = global_13;
    let _e48 = global_15;
    let _e49 = global_17;
    let _e50 = global_19;
    let _e51 = global_21;
    let _e52 = global_22;
    let _e53 = global_23;
    let _e54 = global_25;
    let _e55 = global_26;
    let _e56 = global_27;
    let _e57 = global_28;
    return VertexOutput(_e45, _e46, _e47, _e48, _e49, _e50, _e51, _e52, _e53, _e54, _e55, _e56, _e57);
}
