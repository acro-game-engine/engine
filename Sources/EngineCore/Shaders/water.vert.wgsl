// Generated from water.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 114739a3fcf72615
// glsl-fnv1a64: bfe1ca5fcf63be14

diagnostic(off, derivative_uniformity);

struct type_6 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_10 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: array<type_6, 4>,
    member_5: array<vec4<f32>, 64>,
}

struct type_15 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
}

struct type_22 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
}

struct VertexOutput {
    @location(0) member: vec3<f32>,
    @location(1) member_1: vec4<f32>,
    @location(2) @interpolate(flat) member_2: i32,
    @builtin(position) member_3: vec4<f32>,
}

@group(2) @binding(2) 
var<uniform> global: type_10;
@group(3) @binding(0) 
var<uniform> global_1: type_15;
var<private> global_2: vec3<f32>;
var<private> global_3: vec3<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: i32;
var<private> global_7: type_22 = type_22(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());

fn function_() {
    var phi_303_: vec3<f32>;
    var phi_302_: i32;
    var local: vec3<f32>;

    let _e24 = global_1.member_1[0u];
    let _e25 = i32(_e24);
    let _e27 = global_1.member;
    let _e28 = global_2;
    let _e33 = (_e27 * vec4<f32>(_e28.x, _e28.y, _e28.z, 1f));
    let _e37 = global.member_3[0u];
    let _e42 = global.member_4[_e25].member[1u];
    let _e48 = global.member_4[_e25].member[2u];
    phi_303_ = vec3<f32>(0f, 0f, 0f);
    phi_302_ = 0i;
    loop {
        let _e51 = phi_303_;
        let _e53 = phi_302_;
        local = _e51;
        if (_e53 < i32(_e48)) {
            continue;
        } else {
            break;
        }
        continuing {
            let _e56 = ((i32(_e42) + _e53) * 2i);
            let _e59 = global.member_5[_e56];
            let _e63 = global.member_5[(_e56 + 1i)];
            let _e65 = _e59.xy;
            let _e72 = (((_e59.z * dot(_e65, _e33.xz)) - (_e59.w * _e37)) + _e63.z);
            let _e79 = (_e51.xz + ((_e65 * _e63.y) * cos(_e72)));
            phi_303_ = vec3<f32>(_e79.x, (_e51.y + (_e63.x * sin(_e72))), _e79.y);
            phi_302_ = (_e53 + 1i);
        }
    }
    let _e90 = local;
    let _e91 = (_e33.xyz + _e90);
    global_3 = _e91;
    let _e92 = global_5;
    global_4 = vec4<f32>(_e33.x, _e33.z, _e92.x, _e92.y);
    global_6 = _e25;
    let _e99 = global.member;
    global_7.member = (_e99 * vec4<f32>(_e91.x, _e91.y, _e91.z, 1f));
    let _e108 = global_7.member[1u];
    global_7.member[1u] = -(_e108);
    return;
}

@vertex 
fn main(@location(0) param: vec3<f32>, @location(1) param_1: vec4<f32>) -> VertexOutput {
    global_2 = param;
    global_5 = param_1;
    function_();
    let _e10 = global_7.member.y;
    global_7.member.y = -(_e10);
    let _e12 = global_3;
    let _e13 = global_4;
    let _e14 = global_6;
    let _e15 = global_7.member;
    return VertexOutput(_e12, _e13, _e14, _e15);
}
