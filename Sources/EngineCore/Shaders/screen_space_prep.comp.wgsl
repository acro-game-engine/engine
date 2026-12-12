// Generated from screen_space_prep.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 121a4f1657bc6a3e
// glsl-fnv1a64: 6e9918b7de54771e

diagnostic(off, derivative_uniformity);

struct type_8 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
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
}

struct type_19 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_8;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: vec3<u32>;
@group(2) @binding(24) 
var<storage, read_write> global_4: type_19;

fn function_() {
    var phi_283_: bool;
    var phi_1151_: bool;
    var phi_1152_: bool;
    var phi_1153_: f32;
    var phi_1154_: bool;
    var phi_1155_: f32;
    var phi_1156_: bool;
    var phi_1157_: f32;
    var phi_1158_: bool;
    var phi_1159_: f32;
    var phi_1160_: vec3<f32>;
    var phi_1161_: vec3<f32>;
    var phi_1162_: vec3<f32>;
    var phi_1163_: vec3<f32>;
    var phi_1164_: vec2<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e35 = global_3;
            let _e37 = bitcast<vec2<i32>>(_e35.xy);
            let _e39 = global.member_4;
            let _e41 = vec2<i32>(_e39.xy);
            let _e44 = (_e37.x >= _e41.x);
            phi_283_ = _e44;
            if !(_e44) {
                phi_283_ = (_e37.y >= _e41.y);
            }
            let _e50 = phi_283_;
            if _e50 {
                break;
            }
            let _e53 = ((_e37.y * _e41.x) + _e37.x);
            let _e56 = global.member_4[0u];
            let _e60 = global.member_4[1u];
            let _e62 = (i32(_e56) * i32(_e60));
            let _e65 = global.member_4[2u];
            let _e71 = global.member_3;
            let _e74 = (vec2<i32>(_e71.xy) - vec2<i32>(1i, 1i));
            let _e75 = min((_e37 << bitcast<vec2<u32>>(vec2(i32(_e65)))), _e74);
            let _e77 = textureLoad(global_1, clamp(_e75, vec2<i32>(0i, 0i), _e74), 0i);
            let _e81 = global.member_5[3u];
            let _e82 = (_e81 > 0.5f);
            if _e82 {
                phi_1151_ = (_e77.x <= 0f);
            } else {
                phi_1151_ = (_e77.x >= 1f);
            }
            let _e86 = phi_1151_;
            if _e86 {
                global_4.member[_e53] = 0u;
                global_4.member[(_e62 + _e53)] = 0u;
                break;
            }
            let _e94 = global.member_8[2u];
            let _e98 = global.member_8[3u];
            let _e99 = ((_e94 * _e77.x) + _e98);
            let _e102 = global.member_8[0u];
            let _e106 = global.member_8[1u];
            let _e112 = abs((((_e102 * _e77.x) + _e106) / select(_e99, 0.000000000001f, (abs(_e99) < 0.000000000001f))));
            let _e114 = (vec2<f32>(_e75) + vec2<f32>(0.5f, 0.5f));
            let _e118 = global.member_3[2u];
            let _e125 = global.member_3[3u];
            let _e131 = global.member_7[2u];
            let _e136 = global.member_7[0u];
            let _e140 = global.member_7[3u];
            let _e145 = global.member_7[1u];
            let _e148 = vec3<f32>(((_e112 * ((((_e114.x * _e118) * 2f) - 1f) + _e131)) * _e136), ((_e112 * ((1f - ((_e114.y * _e125) * 2f)) + _e140)) * _e145), -(_e112));
            let _e149 = (_e75 - vec2<i32>(1i, 0i));
            let _e151 = textureLoad(global_1, clamp(_e149, vec2<i32>(0i, 0i), _e74), 0i);
            if _e82 {
                phi_1152_ = (_e151.x <= 0f);
            } else {
                phi_1152_ = (_e151.x >= 1f);
            }
            let _e156 = phi_1152_;
            if _e156 {
                phi_1153_ = 1000000f;
            } else {
                let _e158 = ((_e94 * _e151.x) + _e98);
                phi_1153_ = abs((((_e102 * _e151.x) + _e106) / select(_e158, 0.000000000001f, (abs(_e158) < 0.000000000001f))));
            }
            let _e167 = phi_1153_;
            let _e169 = (vec2<f32>(_e149) + vec2<f32>(0.5f, 0.5f));
            let _e186 = (_e75 + vec2<i32>(1i, 0i));
            let _e188 = textureLoad(global_1, clamp(_e186, vec2<i32>(0i, 0i), _e74), 0i);
            if _e82 {
                phi_1154_ = (_e188.x <= 0f);
            } else {
                phi_1154_ = (_e188.x >= 1f);
            }
            let _e193 = phi_1154_;
            if _e193 {
                phi_1155_ = 1000000f;
            } else {
                let _e195 = ((_e94 * _e188.x) + _e98);
                phi_1155_ = abs((((_e102 * _e188.x) + _e106) / select(_e195, 0.000000000001f, (abs(_e195) < 0.000000000001f))));
            }
            let _e204 = phi_1155_;
            let _e206 = (vec2<f32>(_e186) + vec2<f32>(0.5f, 0.5f));
            let _e223 = (_e75 - vec2<i32>(0i, 1i));
            let _e225 = textureLoad(global_1, clamp(_e223, vec2<i32>(0i, 0i), _e74), 0i);
            if _e82 {
                phi_1156_ = (_e225.x <= 0f);
            } else {
                phi_1156_ = (_e225.x >= 1f);
            }
            let _e230 = phi_1156_;
            if _e230 {
                phi_1157_ = 1000000f;
            } else {
                let _e232 = ((_e94 * _e225.x) + _e98);
                phi_1157_ = abs((((_e102 * _e225.x) + _e106) / select(_e232, 0.000000000001f, (abs(_e232) < 0.000000000001f))));
            }
            let _e241 = phi_1157_;
            let _e243 = (vec2<f32>(_e223) + vec2<f32>(0.5f, 0.5f));
            let _e260 = (_e75 + vec2<i32>(0i, 1i));
            let _e262 = textureLoad(global_1, clamp(_e260, vec2<i32>(0i, 0i), _e74), 0i);
            if _e82 {
                phi_1158_ = (_e262.x <= 0f);
            } else {
                phi_1158_ = (_e262.x >= 1f);
            }
            let _e267 = phi_1158_;
            if _e267 {
                phi_1159_ = 1000000f;
            } else {
                let _e269 = ((_e94 * _e262.x) + _e98);
                phi_1159_ = abs((((_e102 * _e262.x) + _e106) / select(_e269, 0.000000000001f, (abs(_e269) < 0.000000000001f))));
            }
            let _e278 = phi_1159_;
            let _e280 = (vec2<f32>(_e260) + vec2<f32>(0.5f, 0.5f));
            if (abs((_e112 - _e204)) < abs((_e167 - _e112))) {
                phi_1160_ = (vec3<f32>(((_e204 * ((((_e206.x * _e118) * 2f) - 1f) + _e131)) * _e136), ((_e204 * ((1f - ((_e206.y * _e125) * 2f)) + _e140)) * _e145), -(_e204)) - _e148);
            } else {
                phi_1160_ = (_e148 - vec3<f32>(((_e167 * ((((_e169.x * _e118) * 2f) - 1f) + _e131)) * _e136), ((_e167 * ((1f - ((_e169.y * _e125) * 2f)) + _e140)) * _e145), -(_e167)));
            }
            let _e305 = phi_1160_;
            if (abs((_e112 - _e278)) < abs((_e241 - _e112))) {
                phi_1161_ = (vec3<f32>(((_e278 * ((((_e280.x * _e118) * 2f) - 1f) + _e131)) * _e136), ((_e278 * ((1f - ((_e280.y * _e125) * 2f)) + _e140)) * _e145), -(_e278)) - _e148);
            } else {
                phi_1161_ = (_e148 - vec3<f32>(((_e241 * ((((_e243.x * _e118) * 2f) - 1f) + _e131)) * _e136), ((_e241 * ((1f - ((_e243.y * _e125) * 2f)) + _e140)) * _e145), -(_e241)));
            }
            let _e314 = phi_1161_;
            let _e315 = cross(_e314, _e305);
            let _e316 = length(_e315);
            if (_e316 > 0.00000000000000000001f) {
                phi_1162_ = (_e315 / vec3(_e316));
            } else {
                phi_1162_ = vec3<f32>(0f, 0f, 1f);
            }
            let _e321 = phi_1162_;
            phi_1163_ = _e321;
            if (dot(_e321, -(_e148)) < 0f) {
                phi_1163_ = -(_e321);
            }
            let _e327 = phi_1163_;
            global_4.member[_e53] = bitcast<u32>(_e112);
            let _e341 = (_e327 / vec3(((abs(_e327.x) + abs(_e327.y)) + abs(_e327.z))));
            phi_1164_ = _e341.xy;
            if (_e341.z < 0f) {
                phi_1164_ = ((vec2<f32>(1f, 1f) - abs(_e341.yx)) * vec2<f32>(select(-1f, 1f, (_e341.x >= 0f)), select(-1f, 1f, (_e341.y >= 0f))));
            }
            let _e357 = phi_1164_;
            global_4.member[(_e62 + _e53)] = pack2x16snorm(_e357);
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_3 = param;
    function_();
}
