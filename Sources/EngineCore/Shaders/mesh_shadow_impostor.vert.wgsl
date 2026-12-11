// Generated from mesh_shadow_impostor.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 674748a32d849dcf
// glsl-fnv1a64: e44b64829b1d734f

diagnostic(off, derivative_uniformity);

struct type_12 {
    member: vec4<f32>,
}

struct type_16 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
}

struct type_18 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
}

struct VertexOutput {
    @builtin(position) member: vec4<f32>,
    @location(0) member_1: vec2<f32>,
    @location(1) member_2: vec4<f32>,
    @location(2) member_3: vec4<f32>,
    @location(3) member_4: vec4<f32>,
}

var<private> global: vec4<f32>;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: vec3<f32>;
var<private> global_5: vec3<f32>;
var<private> global_6: vec2<f32>;
var<private> global_7: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_8: type_12;
var<private> global_9: type_16 = type_16(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
@group(0) @binding(0) 
var<uniform> global_10: type_18;
var<private> global_11: vec2<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: vec4<f32>;

fn function_() {
    var phi_1141_: vec3<f32>;
    var phi_1142_: vec3<f32>;
    var phi_1158_: vec3<f32>;
    var phi_1149_: vec2<f32>;
    var phi_1144_: vec3<f32>;
    var phi_1146_: vec3<f32>;
    var phi_1150_: vec3<f32>;
    var phi_1151_: vec3<f32>;

    let _e33 = global;
    let _e34 = global_1;
    let _e35 = global_2;
    let _e36 = global_3;
    let _e38 = global_4;
    let _e39 = global_5;
    let _e40 = global_6;
    let _e41 = global_7;
    let _e44 = global_8.member;
    let _e50 = (mat4x4<f32>(_e33, _e34, _e35, _e36) * vec4<f32>(_e38.x, _e38.y, _e38.z, 1f)).xyz;
    let _e52 = _e34.xyz;
    let _e55 = (mat3x3<f32>(_e33.xyz, _e52, _e35.xyz) * _e41.xyz);
    let _e57 = max(length(_e55), 0.000001f);
    let _e59 = (_e55 / vec3(_e57));
    let _e60 = normalize(_e52);
    let _e64 = normalize((_e59 - (_e60 * dot(_e59, _e60))));
    let _e65 = cross(_e64, _e60);
    let _e67 = (_e39.x * _e57);
    let _e69 = max(_e39.y, 2f);
    if (_e44.w > 0.5f) {
        phi_1141_ = (_e44.xyz - _e50);
    } else {
        phi_1141_ = _e44.xyz;
    }
    let _e76 = phi_1141_;
    if (dot(_e76, _e76) > 0.000000000001f) {
        phi_1142_ = normalize(_e76);
    } else {
        phi_1142_ = _e60;
    }
    let _e81 = phi_1142_;
    let _e82 = dot(_e81, _e64);
    let _e83 = dot(_e81, _e60);
    let _e84 = dot(_e81, _e65);
    let _e94 = (vec3<f32>(_e82, _e83, _e84) / vec3(max(((abs(_e82) + abs(max(_e83, 0f))) + abs(_e84)), 0.000001f)));
    let _e102 = (_e69 - 1f);
    let _e103 = (((vec2<f32>((_e94.x + _e94.z), (_e94.x - _e94.z)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) * _e102);
    let _e107 = clamp(floor(_e103), vec2<f32>(0f, 0f), vec2((_e69 - 2f)));
    let _e109 = clamp((_e103 - _e107), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f));
    if (_e109.x >= _e109.y) {
        phi_1158_ = vec3<f32>((1f - _e109.x), (_e109.x - _e109.y), _e109.y);
        phi_1149_ = (_e107 + vec2<f32>(1f, 0f));
    } else {
        phi_1158_ = vec3<f32>((1f - _e109.y), (_e109.y - _e109.x), _e109.x);
        phi_1149_ = (_e107 + vec2<f32>(0f, 1f));
    }
    let _e122 = phi_1158_;
    let _e124 = phi_1149_;
    let _e125 = (_e107 + vec2<f32>(1f, 1f));
    let _e126 = cross(_e60, _e81);
    if (dot(_e126, _e126) > 0.00000001f) {
        phi_1144_ = normalize(_e126);
    } else {
        phi_1144_ = _e64;
    }
    let _e131 = phi_1144_;
    let _e138 = (((_e131 * _e40.x) + (cross(_e81, _e131) * _e40.y)) * _e67);
    let _e139 = (_e50 + _e138);
    let _e145 = (vec3<f32>(dot(_e138, _e64), dot(_e138, _e60), dot(_e138, _e65)) / vec3(_e67));
    let _e146 = vec2(_e102);
    let _e149 = (((_e107 / _e146) * 2f) - vec2<f32>(1f, 1f));
    let _e153 = ((_e149.x + _e149.y) * 0.5f);
    let _e155 = ((_e149.x - _e149.y) * 0.5f);
    let _e161 = normalize(vec3<f32>(_e153, ((1f - abs(_e153)) - abs(_e155)), _e155));
    if (_e161.y > 0.999f) {
        phi_1146_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1146_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e161));
    }
    let _e167 = phi_1146_;
    let _e176 = (((_e124 / _e146) * 2f) - vec2<f32>(1f, 1f));
    let _e180 = ((_e176.x + _e176.y) * 0.5f);
    let _e182 = ((_e176.x - _e176.y) * 0.5f);
    let _e188 = normalize(vec3<f32>(_e180, ((1f - abs(_e180)) - abs(_e182)), _e182));
    if (_e188.y > 0.999f) {
        phi_1150_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1150_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e188));
    }
    let _e194 = phi_1150_;
    let _e200 = ((vec2<f32>(dot(_e145, _e194), dot(_e145, cross(_e188, _e194))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    let _e203 = (((_e125 / _e146) * 2f) - vec2<f32>(1f, 1f));
    let _e207 = ((_e203.x + _e203.y) * 0.5f);
    let _e209 = ((_e203.x - _e203.y) * 0.5f);
    let _e215 = normalize(vec3<f32>(_e207, ((1f - abs(_e207)) - abs(_e209)), _e209));
    if (_e215.y > 0.999f) {
        phi_1151_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1151_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e215));
    }
    let _e221 = phi_1151_;
    let _e227 = ((vec2<f32>(dot(_e145, _e221), dot(_e145, cross(_e215, _e221))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    let _e241 = global_10.member_1;
    global_9.member = (_e241 * vec4<f32>(_e139.x, _e139.y, _e139.z, 1f));
    let _e250 = global_9.member[1u];
    global_9.member[1u] = -(_e250);
    global_11 = ((vec2<f32>(dot(_e145, _e167), dot(_e145, cross(_e161, _e167))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    global_12 = vec4<f32>(_e200.x, _e200.y, _e227.x, _e227.y);
    global_13 = vec4<f32>(_e122.x, _e122.y, _e122.z, _e69);
    global_14 = vec4<f32>(((_e107.y * _e69) + _e107.x), ((_e124.y * _e69) + _e124.x), ((_e125.y * _e69) + _e125.x), 0f);
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(0) param_4: vec3<f32>, @location(1) param_5: vec3<f32>, @location(2) param_6: vec2<f32>, @location(13) param_7: vec4<f32>) -> VertexOutput {
    global = param;
    global_1 = param_1;
    global_2 = param_2;
    global_3 = param_3;
    global_4 = param_4;
    global_5 = param_5;
    global_6 = param_6;
    global_7 = param_7;
    function_();
    let _e23 = global_9.member.y;
    global_9.member.y = -(_e23);
    let _e25 = global_9.member;
    let _e26 = global_11;
    let _e27 = global_12;
    let _e28 = global_13;
    let _e29 = global_14;
    return VertexOutput(_e25, _e26, _e27, _e28, _e29);
}
