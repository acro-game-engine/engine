// Generated from mesh_impostor.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 740681d8002d36a9
// glsl-fnv1a64: add031c8bfe14938

diagnostic(off, derivative_uniformity);

struct type_10 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
}

struct type_16 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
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
    @location(14) member_15: vec4<f32>,
}

var<private> global: vec4<f32>;
var<private> global_1: vec4<f32>;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec4<f32>;
@group(0) @binding(0) 
var<uniform> global_8: type_10;
var<private> global_9: vec3<f32>;
var<private> global_10: vec3<f32>;
var<private> global_11: vec2<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: type_16 = type_16(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec2<f32>;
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

fn function_() {
    var phi_1830_: vec3<f32>;
    var phi_1846_: vec3<f32>;
    var phi_1837_: vec2<f32>;
    var phi_1832_: vec3<f32>;
    var phi_1834_: vec3<f32>;
    var phi_1838_: vec3<f32>;
    var phi_1839_: vec3<f32>;
    var phi_1848_: vec3<f32>;
    var phi_1850_: vec3<f32>;

    let _e51 = global;
    let _e52 = global_1;
    let _e53 = global_2;
    let _e54 = global_3;
    let _e56 = global_4;
    let _e57 = global_5;
    let _e58 = global_6;
    let _e59 = global_7;
    let _e62 = global_8.member_6;
    let _e67 = global_9;
    let _e68 = global_10;
    let _e69 = global_11;
    let _e70 = global_12;
    let _e71 = _e70.xyz;
    let _e75 = vec4<f32>(_e67.x, _e67.y, _e67.z, 1f);
    let _e77 = (mat4x4<f32>(_e51, _e52, _e53, _e54) * _e75).xyz;
    let _e79 = _e52.xyz;
    let _e82 = (mat3x3<f32>(_e51.xyz, _e79, _e53.xyz) * _e71);
    let _e84 = max(length(_e82), 0.000001f);
    let _e86 = (_e82 / vec3(_e84));
    let _e87 = normalize(_e79);
    let _e91 = normalize((_e86 - (_e87 * dot(_e86, _e87))));
    let _e92 = cross(_e91, _e87);
    let _e94 = (_e68.x * _e84);
    let _e96 = max(_e68.y, 2f);
    let _e97 = vec4<f32>(_e62.x, _e62.y, _e62.z, 1f).xyz;
    let _e98 = (_e97 - _e77);
    if (dot(_e98, _e98) > 0.000000000001f) {
        phi_1830_ = normalize(_e98);
    } else {
        phi_1830_ = _e87;
    }
    let _e103 = phi_1830_;
    let _e104 = dot(_e103, _e91);
    let _e105 = dot(_e103, _e87);
    let _e106 = dot(_e103, _e92);
    let _e116 = (vec3<f32>(_e104, _e105, _e106) / vec3(max(((abs(_e104) + abs(max(_e105, 0f))) + abs(_e106)), 0.000001f)));
    let _e124 = (_e96 - 1f);
    let _e125 = (((vec2<f32>((_e116.x + _e116.z), (_e116.x - _e116.z)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) * _e124);
    let _e129 = clamp(floor(_e125), vec2<f32>(0f, 0f), vec2((_e96 - 2f)));
    let _e131 = clamp((_e125 - _e129), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f));
    if (_e131.x >= _e131.y) {
        phi_1846_ = vec3<f32>((1f - _e131.x), (_e131.x - _e131.y), _e131.y);
        phi_1837_ = (_e129 + vec2<f32>(1f, 0f));
    } else {
        phi_1846_ = vec3<f32>((1f - _e131.y), (_e131.y - _e131.x), _e131.x);
        phi_1837_ = (_e129 + vec2<f32>(0f, 1f));
    }
    let _e144 = phi_1846_;
    let _e146 = phi_1837_;
    let _e147 = (_e129 + vec2<f32>(1f, 1f));
    let _e148 = cross(_e87, _e103);
    if (dot(_e148, _e148) > 0.00000001f) {
        phi_1832_ = normalize(_e148);
    } else {
        phi_1832_ = _e91;
    }
    let _e153 = phi_1832_;
    let _e160 = (((_e153 * _e69.x) + (cross(_e103, _e153) * _e69.y)) * _e94);
    let _e161 = (_e77 + _e160);
    let _e167 = (vec3<f32>(dot(_e160, _e91), dot(_e160, _e87), dot(_e160, _e92)) / vec3(_e94));
    let _e168 = vec2(_e124);
    let _e171 = (((_e129 / _e168) * 2f) - vec2<f32>(1f, 1f));
    let _e175 = ((_e171.x + _e171.y) * 0.5f);
    let _e177 = ((_e171.x - _e171.y) * 0.5f);
    let _e183 = normalize(vec3<f32>(_e175, ((1f - abs(_e175)) - abs(_e177)), _e177));
    if (_e183.y > 0.999f) {
        phi_1834_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1834_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e183));
    }
    let _e189 = phi_1834_;
    let _e198 = (((_e146 / _e168) * 2f) - vec2<f32>(1f, 1f));
    let _e202 = ((_e198.x + _e198.y) * 0.5f);
    let _e204 = ((_e198.x - _e198.y) * 0.5f);
    let _e210 = normalize(vec3<f32>(_e202, ((1f - abs(_e202)) - abs(_e204)), _e204));
    if (_e210.y > 0.999f) {
        phi_1838_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1838_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e210));
    }
    let _e216 = phi_1838_;
    let _e222 = ((vec2<f32>(dot(_e167, _e216), dot(_e167, cross(_e210, _e216))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    let _e225 = (((_e147 / _e168) * 2f) - vec2<f32>(1f, 1f));
    let _e229 = ((_e225.x + _e225.y) * 0.5f);
    let _e231 = ((_e225.x - _e225.y) * 0.5f);
    let _e237 = normalize(vec3<f32>(_e229, ((1f - abs(_e229)) - abs(_e231)), _e231));
    if (_e237.y > 0.999f) {
        phi_1839_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_1839_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e237));
    }
    let _e243 = phi_1839_;
    let _e249 = ((vec2<f32>(dot(_e167, _e243), dot(_e167, cross(_e237, _e243))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    let _e263 = (mat4x4<f32>(_e56, _e57, _e58, _e59) * _e75).xyz;
    let _e265 = _e57.xyz;
    let _e268 = (mat3x3<f32>(_e56.xyz, _e265, _e58.xyz) * _e71);
    let _e270 = max(length(_e268), 0.000001f);
    let _e272 = (_e268 / vec3(_e270));
    let _e273 = normalize(_e265);
    let _e279 = (_e97 - _e263);
    if (dot(_e279, _e279) > 0.000000000001f) {
        phi_1848_ = normalize(_e279);
    } else {
        phi_1848_ = _e273;
    }
    let _e284 = phi_1848_;
    let _e285 = cross(_e273, _e284);
    if (dot(_e285, _e285) > 0.00000001f) {
        phi_1850_ = normalize(_e285);
    } else {
        phi_1850_ = normalize((_e272 - (_e273 * dot(_e272, _e273))));
    }
    let _e290 = phi_1850_;
    let _e296 = (_e263 + (((_e290 * _e69.x) + (cross(_e284, _e290) * _e69.y)) * (_e68.x * _e270)));
    let _e298 = global_8.member;
    let _e302 = vec4<f32>(_e161.x, _e161.y, _e161.z, 1f);
    global_13.member = (_e298 * _e302);
    let _e307 = global_13.member[1u];
    global_13.member[1u] = -(_e307);
    global_14 = _e161;
    global_15 = _e103;
    global_16 = ((vec2<f32>(dot(_e167, _e189), dot(_e167, cross(_e183, _e189))) * 0.5f) + vec2<f32>(0.5f, 0.5f));
    let _e309 = global_18;
    global_17 = _e309;
    let _e310 = global_20;
    global_19 = _e310;
    let _e312 = global_8.member_2;
    global_21 = (_e312 * _e302);
    let _e315 = global_8.member_3;
    global_22 = (_e315 * vec4<f32>(_e296.x, _e296.y, _e296.z, 1f));
    global_23 = vec4<f32>(_e153.x, _e153.y, _e153.z, 1f);
    global_24 = _e167;
    global_25 = _e91;
    global_26 = _e87;
    global_27 = _e92;
    global_28 = vec4<f32>(_e222.x, _e222.y, _e249.x, _e249.y);
    global_29 = vec4<f32>(_e144.x, _e144.y, _e144.z, _e96);
    global_30 = vec4<f32>(((_e129.y * _e96) + _e129.x), ((_e146.y * _e96) + _e146.x), ((_e147.y * _e96) + _e147.x), 0f);
    return;
}

@vertex 
fn main(@location(3) param: vec4<f32>, @location(4) param_1: vec4<f32>, @location(5) param_2: vec4<f32>, @location(6) param_3: vec4<f32>, @location(7) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @location(9) param_6: vec4<f32>, @location(10) param_7: vec4<f32>, @location(0) param_8: vec3<f32>, @location(1) param_9: vec3<f32>, @location(2) param_10: vec2<f32>, @location(13) param_11: vec4<f32>, @location(11) param_12: vec4<f32>, @location(12) param_13: vec4<f32>) -> VertexOutput {
    global = param;
    global_1 = param_1;
    global_2 = param_2;
    global_3 = param_3;
    global_4 = param_4;
    global_5 = param_5;
    global_6 = param_6;
    global_7 = param_7;
    global_9 = param_8;
    global_10 = param_9;
    global_11 = param_10;
    global_12 = param_11;
    global_18 = param_12;
    global_20 = param_13;
    function_();
    let _e46 = global_13.member.y;
    global_13.member.y = -(_e46);
    let _e48 = global_13.member;
    let _e49 = global_14;
    let _e50 = global_15;
    let _e51 = global_16;
    let _e52 = global_17;
    let _e53 = global_19;
    let _e54 = global_21;
    let _e55 = global_22;
    let _e56 = global_23;
    let _e57 = global_24;
    let _e58 = global_25;
    let _e59 = global_26;
    let _e60 = global_27;
    let _e61 = global_28;
    let _e62 = global_29;
    let _e63 = global_30;
    return VertexOutput(_e48, _e49, _e50, _e51, _e52, _e53, _e54, _e55, _e56, _e57, _e58, _e59, _e60, _e61, _e62, _e63);
}
