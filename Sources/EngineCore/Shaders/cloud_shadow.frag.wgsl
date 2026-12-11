// Generated from cloud_shadow.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c39cad43a91ab81f
// glsl-fnv1a64: df21e6d5cceb3577

diagnostic(off, derivative_uniformity);

struct type_7 {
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

@group(2) @binding(2) 
var<uniform> global: type_7;
@group(2) @binding(17) 
var global_1: sampler;
@group(2) @binding(11) 
var global_2: texture_2d<f32>;
@group(2) @binding(9) 
var global_3: texture_2d<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;

fn function_() {
    var phi_465_: bool;
    var phi_1096_: f32;
    var phi_1095_: i32;
    var phi_1099_: f32;
    var local: f32;
    var local_1: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e54 = global_4;
            let _e58 = global.member_20;
            let _e61 = (_e58.y < 0.03f);
            phi_465_ = _e61;
            if !(_e61) {
                let _e65 = global.member_19[3u];
                phi_465_ = (_e65 < 0.5f);
            }
            let _e68 = phi_465_;
            if _e68 {
                global_5 = vec4<f32>(1f, 1f, 1f, 1f);
                break;
            }
            let _e70 = global.member_23;
            let _e75 = global.member_23[2u];
            let _e77 = (_e70.xy + (((_e54.xy * vec2<f32>(0.00390625f, 0.00390625f)) - vec2<f32>(0.5f, 0.5f)) * _e75));
            let _e80 = global.member_23[3u];
            let _e81 = (_e80 * 0.001f);
            let _e85 = global.member_28[0u];
            let _e90 = global.member_3[0u];
            let _e95 = global.member_28[2u];
            let _e101 = global.member_16[0u];
            let _e104 = (max((_e101 - _e81), 0f) / _e58.y);
            let _e107 = global.member_16[1u];
            let _e114 = ((min((max((_e107 - _e81), 0f) / _e58.y), (_e104 + 30f)) - _e104) * 0.0625f);
            phi_1096_ = 0f;
            phi_1095_ = 0i;
            loop {
                let _e116 = phi_1096_;
                let _e118 = phi_1095_;
                local = _e116;
                if (_e118 < 16i) {
                    let _e125 = (vec3<f32>(((_e77.x - _e85) * 0.001f), (_e90 + _e81), ((_e77.y - _e95) * 0.001f)) + (_e58.xyz * (_e104 + ((f32(_e118) + 0.5f) * _e114))));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e127 = length(_e125);
                            let _e128 = (_e90 + _e101);
                            let _e133 = ((_e127 - _e128) / max(((_e90 + _e107) - _e128), 0.001f));
                            if ((_e133 <= 0f) || (_e133 >= 1f)) {
                                phi_1099_ = 0f;
                                break;
                            }
                            let _e139 = global.member_28;
                            let _e144 = global.member_18;
                            let _e146 = ((_e125.xz + (_e139.xz * 0.001f)) + _e144.xy);
                            let _e149 = global.member_17[3u];
                            let _e154 = global.member_18[2u];
                            let _e157 = textureSampleLevel(global_2, global_1, ((_e146 / vec2(_e149)) + vec2(_e154)), 0f);
                            let _e160 = global.member_16[2u];
                            let _e164 = smoothstep((0.7f - _e160), (1.3f - _e160), _e157.x);
                            if (_e164 <= 0f) {
                                phi_1099_ = 0f;
                                break;
                            }
                            let _e168 = global.member_16[3u];
                            let _e173 = clamp((_e168 + ((_e157.y - 0.5f) * 0.5f)), 0f, 1f);
                            let _e174 = mix(0.35f, 1f, _e164);
                            let _e179 = (1f - _e164);
                            let _e185 = (smoothstep(0f, (0.06f + (0.1f * _e179)), _e133) * (1f - smoothstep((mix(0.08f, 0.45f, _e173) * _e174), (mix(0.3f, 1f, _e173) * _e174), _e133)));
                            if (_e185 <= 0f) {
                                phi_1099_ = 0f;
                                break;
                            }
                            let _e193 = global.member_18[0u];
                            let _e196 = global.member_18[1u];
                            let _e203 = (fract(((vec3<f32>(_e146.x, (_e127 - _e90), _e146.y) + ((vec3<f32>(_e193, 0f, _e196) * _e133) * 0.1f)) * vec3<f32>(0.2f, 0.2f, 0.2f))) * 64f);
                            let _e205 = (_e203.z - 0.5f);
                            let _e206 = floor(_e205);
                            let _e208 = (_e206 + 64f);
                            let _e212 = (_e208 - (floor((_e208 / 64f)) * 64f));
                            let _e213 = (_e206 + 1f);
                            let _e217 = (_e213 - (floor((_e213 / 64f)) * 64f));
                            let _e227 = _e203.xy;
                            let _e240 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e212 - (floor((_e212 / 8f)) * 8f)), floor((_e212 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e227) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                            let _e242 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e217 - (floor((_e217 / 8f)) * 8f)), floor((_e217 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e227) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                            let _e244 = mix(_e240, _e242, vec4((_e205 - _e206)));
                            let _e252 = (((_e244.y * 0.625f) + (_e244.z * 0.25f)) + (_e244.w * 0.125f));
                            let _e267 = global.member_17[0u];
                            phi_1099_ = ((clamp((((((_e244.x - (_e252 - 1f)) / max((2f - _e252), 0.0001f)) * _e185) - _e179) / max(_e164, 0.0001f)), 0f, 1f) * _e164) * _e267);
                            break;
                        }
                    }
                    let _e270 = phi_1099_;
                    local_1 = (_e116 + (_e270 * _e114));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e286 = local_1;
                    phi_1096_ = _e286;
                    phi_1095_ = (_e118 + 1i);
                }
            }
            let _e275 = local;
            let _e280 = global.member_18[3u];
            let _e281 = mix(1f, exp((_e275 * -40f)), _e280);
            global_5 = vec4<f32>(_e281, _e281, _e281, 1f);
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_4 = param;
    function_();
    let _e3 = global_5;
    return _e3;
}
