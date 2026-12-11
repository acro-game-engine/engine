// Generated from mesh_paint_wind.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ad0f407e71ad3fdb
// glsl-fnv1a64: 215608e612af82e4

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
    @location(9) member_13: vec4<f32>,
    @location(10) member_14: vec4<f32>,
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
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec4<f32>;

fn function_() {
    var phi_985_: vec3<f32>;
    var phi_986_: vec3<f32>;

    let _e77 = global_1;
    let _e78 = global_2;
    let _e79 = global_3;
    let _e80 = global_4;
    let _e81 = mat4x4<f32>(_e77, _e78, _e79, _e80);
    let _e82 = global_5;
    let _e83 = global_6;
    let _e84 = global_7;
    let _e85 = global_8;
    let _e86 = mat4x4<f32>(_e82, _e83, _e84, _e85);
    let _e87 = global_9;
    let _e90 = global.member_4[0u];
    let _e92 = global.member_1;
    let _e97 = vec4<f32>(_e92.x, _e92.y, _e92.z, 1f);
    let _e111 = mat3x3<f32>(vec3<f32>(_e77.x, _e77.y, _e77.z), vec3<f32>(_e78.x, _e78.y, _e78.z), vec3<f32>(_e79.x, _e79.y, _e79.z));
    let _e113 = global.member_2;
    let _e114 = _e113.xyz;
    let _e117 = max(dot(_e114, (_e87 - _e92.xyz)), 0f);
    let _e120 = global.member_3[2u];
    let _e122 = global.member_3;
    let _e123 = _e122.xy;
    let _e124 = (_e81 * _e97).xz;
    let _e129 = ((dot(_e124, _e123) * 0.35f) + (dot(_e124, vec2<f32>(0.83f, -0.57f)) * 1.7f));
    let _e142 = global.member_3[3u];
    let _e146 = (1f + (_e142 * (((0.5f + ((0.5f * sin(((_e90 * 0.61f) + _e129))) * sin(((_e90 * 0.23f) + (_e129 * 0.7f))))) * 1.6f) - 0.6f)));
    let _e160 = global.member_2[3u];
    let _e161 = ((((((_e120 * _e146) * (0.75f + (0.25f * sin(((_e90 * 1.7f) + (_e129 * 1.3f)))))) * 0.06f) * _e117) * _e117) * _e160);
    let _e165 = vec3<f32>(_e122.x, 0f, _e122.y);
    let _e166 = (transpose(_e111) * _e165);
    let _e167 = dot(_e166, _e166);
    if (_e167 > 0.000000000001f) {
        phi_985_ = (_e166 * inverseSqrt(_e167));
    } else {
        phi_985_ = vec3<f32>(0f, 0f, 0f);
    }
    let _e172 = phi_985_;
    let _e176 = max(_e117, 0.001f);
    let _e180 = dot(_e87, vec3<f32>(3.1f, 2.3f, 2.7f));
    let _e186 = (_e180 * 1.7f);
    let _e195 = global.member_1[3u];
    let _e196 = (_e195 * _e120);
    let _e201 = clamp((_e117 * 3f), 0f, 1f);
    let _e212 = vec3<f32>(sin(((_e180 * 1.3f) + 1f)), cos((_e180 * 0.9f)), sin((_e186 + 2f)));
    let _e215 = (_e87 + (((_e172 * _e161) - (_e114 * (((0.5f * _e161) * _e161) / _e176))) + (_e212 * ((((_e196 * (0.6f + (0.4f * _e146))) * _e201) * 0.02f) * (sin((((_e90 * 7.3f) + _e180) + _e129)) + (0.5f * sin((((_e90 * 11.1f) + _e186) + (_e129 * 2.1f)))))))));
    let _e218 = global.member_4[1u];
    let _e233 = (_e86 * _e97).xz;
    let _e238 = ((dot(_e233, _e123) * 0.35f) + (dot(_e233, vec2<f32>(0.83f, -0.57f)) * 1.7f));
    let _e252 = (1f + (_e142 * (((0.5f + ((0.5f * sin(((_e218 * 0.61f) + _e238))) * sin(((_e218 * 0.23f) + (_e238 * 0.7f))))) * 1.6f) - 0.6f)));
    let _e264 = ((((((_e120 * _e252) * (0.75f + (0.25f * sin(((_e218 * 1.7f) + (_e238 * 1.3f)))))) * 0.06f) * _e117) * _e117) * _e160);
    let _e266 = (transpose(mat3x3<f32>(vec3<f32>(_e82.x, _e82.y, _e82.z), vec3<f32>(_e83.x, _e83.y, _e83.z), vec3<f32>(_e84.x, _e84.y, _e84.z))) * _e165);
    let _e267 = dot(_e266, _e266);
    if (_e267 > 0.000000000001f) {
        phi_986_ = (_e266 * inverseSqrt(_e267));
    } else {
        phi_986_ = vec3<f32>(0f, 0f, 0f);
    }
    let _e272 = phi_986_;
    let _e298 = (_e87 + (((_e272 * _e264) - (_e114 * (((0.5f * _e264) * _e264) / _e176))) + (_e212 * ((((_e196 * (0.6f + (0.4f * _e252))) * _e201) * 0.02f) * (sin((((_e218 * 7.3f) + _e180) + _e238)) + (0.5f * sin((((_e218 * 11.1f) + _e186) + (_e238 * 2.1f)))))))));
    let _e303 = (_e81 * vec4<f32>(_e215.x, _e215.y, _e215.z, 1f));
    let _e309 = _e77.xyz;
    let _e310 = _e78.xyz;
    let _e311 = _e79.xyz;
    let _e314 = cross(_e309, _e310);
    let _e318 = select(1f, -1f, (dot(_e314, _e311) < 0f));
    let _e320 = global_11.member;
    global_10.member = (_e320 * _e303);
    let _e325 = global_10.member[1u];
    global_10.member[1u] = -(_e325);
    global_12 = _e303.xyz;
    let _e328 = global_14;
    global_13 = ((mat3x3<f32>(cross(_e310, _e311), cross(_e311, _e309), _e314) * _e328) * _e318);
    let _e331 = global_16;
    global_15 = _e331;
    let _e332 = global_18;
    global_17 = _e332;
    let _e333 = global_20;
    global_19 = _e333;
    let _e335 = global_11.member_2;
    global_21 = (_e335 * _e303);
    let _e338 = global_11.member_3;
    global_22 = (_e338 * (_e86 * vec4<f32>(_e298.x, _e298.y, _e298.z, 1f)));
    let _e340 = global_24;
    let _e342 = (_e111 * _e340.xyz);
    let _e344 = global_24[3u];
    global_23 = vec4<f32>(_e342.x, _e342.y, _e342.z, (_e344 * _e318));
    global_25 = _e87;
    global_26 = _e309;
    global_27 = _e310;
    global_28 = _e311;
    let _e350 = global_30;
    global_29 = _e350;
    let _e351 = global_32;
    global_31 = _e351;
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(7) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @location(9) param_6: vec4<f32>, @location(10) param_7: vec4<f32>, @location(0) param_8: vec3<f32>, @location(1) param_9: vec3<f32>, @location(2) param_10: vec2<f32>, @location(11) param_11: vec4<f32>, @location(12) param_12: vec4<f32>, @location(13) param_13: vec4<f32>, @location(14) param_14: vec4<f32>, @location(15) param_15: vec4<f32>) -> VertexOutput {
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
    global_30 = param_14;
    global_32 = param_15;
    function_();
    let _e49 = global_10.member.y;
    global_10.member.y = -(_e49);
    let _e51 = global_10.member;
    let _e52 = global_12;
    let _e53 = global_13;
    let _e54 = global_15;
    let _e55 = global_17;
    let _e56 = global_19;
    let _e57 = global_21;
    let _e58 = global_22;
    let _e59 = global_23;
    let _e60 = global_25;
    let _e61 = global_26;
    let _e62 = global_27;
    let _e63 = global_28;
    let _e64 = global_29;
    let _e65 = global_31;
    return VertexOutput(_e51, _e52, _e53, _e54, _e55, _e56, _e57, _e58, _e59, _e60, _e61, _e62, _e63, _e64, _e65);
}
