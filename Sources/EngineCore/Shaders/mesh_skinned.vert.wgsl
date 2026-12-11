// Generated from mesh_skinned.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 96bebd0e8a53cf51
// glsl-fnv1a64: 55ed281294f81810

diagnostic(off, derivative_uniformity);

struct type_10 {
    member: array<vec4<f32>, 8>,
    member_1: array<vec4<f32>, 384>,
    member_2: array<vec4<f32>, 384>,
}

struct type_16 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
}

struct type_20 {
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
}

var<private> global: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_1: type_10;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec4<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
@group(0) @binding(0) 
var<uniform> global_12: type_16;
var<private> global_13: type_20 = type_20(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec2<f32>;
var<private> global_18: vec2<f32>;
var<private> global_19: vec4<f32>;
var<private> global_20: vec4<f32>;
var<private> global_21: vec4<f32>;
var<private> global_22: vec4<f32>;
var<private> global_23: vec4<f32>;
var<private> global_24: vec4<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec3<f32>;
var<private> global_28: vec3<f32>;
var<private> global_29: vec3<f32>;
var<private> global_30: vec3<f32>;

fn function_() {
    var phi_576_: vec4<f32>;
    var phi_575_: vec4<f32>;
    var phi_574_: vec4<f32>;
    var phi_573_: i32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var phi_580_: vec4<f32>;
    var phi_579_: vec4<f32>;
    var phi_578_: vec4<f32>;
    var phi_577_: i32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var local_5: vec4<f32>;

    let _e45 = global_3;
    let _e46 = global_4;
    let _e47 = global_5;
    let _e48 = global_6;
    phi_576_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_575_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_574_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_573_ = 0i;
    loop {
        let _e51 = phi_576_;
        let _e53 = phi_575_;
        let _e55 = phi_574_;
        let _e57 = phi_573_;
        local = _e55;
        local_1 = _e53;
        local_2 = _e51;
        if (_e57 < 4i) {
            continue;
        } else {
            break;
        }
        continuing {
            let _e60 = global[_e57];
            let _e62 = (i32(_e60) * 3i);
            let _e65 = global_1.member_1[_e62];
            let _e67 = global_2[_e57];
            let _e73 = global_1.member_1[(_e62 + 1i)];
            let _e79 = global_1.member_1[(_e62 + 2i)];
            phi_576_ = (_e51 + (_e79 * _e67));
            phi_575_ = (_e53 + (_e73 * _e67));
            phi_574_ = (_e55 + (_e65 * _e67));
            phi_573_ = (_e57 + 1i);
        }
    }
    let _e84 = local;
    let _e86 = local_1;
    let _e88 = local_2;
    let _e91 = (mat4x4<f32>(_e45, _e46, _e47, _e48) * transpose(mat4x4<f32>(_e84, _e86, _e88, vec4<f32>(0f, 0f, 0f, 1f))));
    let _e92 = global_7;
    let _e93 = global_8;
    let _e94 = global_9;
    let _e95 = global_10;
    phi_580_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_579_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_578_ = vec4<f32>(0f, 0f, 0f, 0f);
    phi_577_ = 0i;
    loop {
        let _e98 = phi_580_;
        let _e100 = phi_579_;
        let _e102 = phi_578_;
        let _e104 = phi_577_;
        local_3 = _e102;
        local_4 = _e100;
        local_5 = _e98;
        if (_e104 < 4i) {
            continue;
        } else {
            break;
        }
        continuing {
            let _e107 = global[_e104];
            let _e109 = (i32(_e107) * 3i);
            let _e112 = global_1.member_2[_e109];
            let _e114 = global_2[_e104];
            let _e120 = global_1.member_2[(_e109 + 1i)];
            let _e126 = global_1.member_2[(_e109 + 2i)];
            phi_580_ = (_e98 + (_e126 * _e114));
            phi_579_ = (_e100 + (_e120 * _e114));
            phi_578_ = (_e102 + (_e112 * _e114));
            phi_577_ = (_e104 + 1i);
        }
    }
    let _e131 = local_3;
    let _e133 = local_4;
    let _e135 = local_5;
    let _e139 = global_11;
    let _e143 = vec4<f32>(_e139.x, _e139.y, _e139.z, 1f);
    let _e144 = (_e91 * _e143);
    let _e147 = _e91[0].xyz;
    let _e149 = _e91[1].xyz;
    let _e151 = _e91[2].xyz;
    let _e154 = cross(_e147, _e149);
    let _e158 = select(1f, -1f, (dot(_e154, _e151) < 0f));
    let _e160 = global_12.member;
    global_13.member = (_e160 * _e144);
    let _e165 = global_13.member[1u];
    global_13.member[1u] = -(_e165);
    global_14 = _e144.xyz;
    let _e168 = global_16;
    global_15 = ((mat3x3<f32>(cross(_e149, _e151), cross(_e151, _e147), _e154) * _e168) * _e158);
    let _e171 = global_18;
    global_17 = _e171;
    let _e172 = global_20;
    global_19 = _e172;
    let _e173 = global_22;
    global_21 = _e173;
    let _e175 = global_12.member_2;
    let _e178 = global_12.member_3;
    global_23 = (_e175 * _e144);
    global_24 = (_e178 * ((mat4x4<f32>(_e92, _e93, _e94, _e95) * transpose(mat4x4<f32>(_e131, _e133, _e135, vec4<f32>(0f, 0f, 0f, 1f)))) * _e143));
    let _e193 = global_26;
    let _e195 = (mat3x3<f32>(vec3<f32>(_e91[0].x, _e91[0].y, _e91[0].z), vec3<f32>(_e91[1].x, _e91[1].y, _e91[1].z), vec3<f32>(_e91[2].x, _e91[2].y, _e91[2].z)) * _e193.xyz);
    let _e197 = global_26[3u];
    global_25 = vec4<f32>(_e195.x, _e195.y, _e195.z, (_e197 * _e158));
    global_27 = _e139;
    global_28 = _e147;
    global_29 = _e149;
    global_30 = _e151;
    return;
}

@vertex 
fn main(@location(14) param: vec4<f32>, @location(15) param_1: vec4<f32>, @location(3) param_2: vec4<f32>, @location(4) param_3: vec4<f32>, @location(5) param_4: vec4<f32>, @location(6) param_5: vec4<f32>, @location(7) param_6: vec4<f32>, @location(8) param_7: vec4<f32>, @location(9) param_8: vec4<f32>, @location(10) param_9: vec4<f32>, @location(0) param_10: vec3<f32>, @location(1) param_11: vec3<f32>, @location(2) param_12: vec2<f32>, @location(11) param_13: vec4<f32>, @location(12) param_14: vec4<f32>, @location(13) param_15: vec4<f32>) -> VertexOutput {
    global = param;
    global_2 = param_1;
    global_3 = param_2;
    global_4 = param_3;
    global_5 = param_4;
    global_6 = param_5;
    global_7 = param_6;
    global_8 = param_7;
    global_9 = param_8;
    global_10 = param_9;
    global_11 = param_10;
    global_16 = param_11;
    global_18 = param_12;
    global_20 = param_13;
    global_22 = param_14;
    global_26 = param_15;
    function_();
    let _e47 = global_13.member.y;
    global_13.member.y = -(_e47);
    let _e49 = global_13.member;
    let _e50 = global_14;
    let _e51 = global_15;
    let _e52 = global_17;
    let _e53 = global_19;
    let _e54 = global_21;
    let _e55 = global_23;
    let _e56 = global_24;
    let _e57 = global_25;
    let _e58 = global_27;
    let _e59 = global_28;
    let _e60 = global_29;
    let _e61 = global_30;
    return VertexOutput(_e49, _e50, _e51, _e52, _e53, _e54, _e55, _e56, _e57, _e58, _e59, _e60, _e61);
}
