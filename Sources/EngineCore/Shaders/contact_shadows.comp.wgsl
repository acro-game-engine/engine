// Generated from contact_shadows.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 3dd2206a625e3c5f
// glsl-fnv1a64: 2cb193e62f831e75

diagnostic(off, derivative_uniformity);

struct type_6 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
}

struct type_18 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_6;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: vec3<u32>;
@group(2) @binding(24) 
var<storage, read_write> global_4: type_18;
@group(2) @binding(10) 
var global_5: texture_2d<f32>;
@group(2) @binding(18) 
var global_6: sampler;

fn function_() {
    var phi_165_: bool;
    var phi_904_: bool;
    var phi_906_: f32;
    var phi_936_: f32;
    var phi_928_: vec4<f32>;
    var phi_908_: i32;
    var phi_463_: bool;
    var phi_472_: bool;
    var phi_481_: bool;
    var phi_909_: bool;
    var phi_544_: bool;
    var phi_579_: bool;
    var phi_947_: f32;
    var phi_945_: vec4<f32>;
    var phi_946_: f32;
    var phi_944_: vec4<f32>;
    var local: vec4<f32>;
    var local_1: f32;
    var phi_940_: f32;
    var phi_642_: bool;
    var phi_941_: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e54 = global_3;
            let _e56 = bitcast<vec2<i32>>(_e54.xy);
            let _e58 = global.member_7;
            let _e60 = vec2<i32>(_e58.xy);
            let _e63 = (_e56.x >= _e60.x);
            phi_165_ = _e63;
            if !(_e63) {
                phi_165_ = (_e56.y >= _e60.y);
            }
            let _e69 = phi_165_;
            if _e69 {
                break;
            }
            let _e73 = bitcast<u32>(((_e56.y * _e60.x) + _e56.x));
            let _e76 = global.member_7[2u];
            let _e82 = global.member_5;
            let _e83 = _e82.xy;
            let _e85 = (vec2<i32>(_e83) - vec2<i32>(1i, 1i));
            let _e86 = min((_e56 << bitcast<vec2<u32>>(vec2(i32(_e76)))), _e85);
            let _e88 = textureLoad(global_1, clamp(_e86, vec2<i32>(0i, 0i), _e85), 0i);
            let _e92 = global.member_4[2u];
            let _e93 = (_e92 > 0.5f);
            if _e93 {
                phi_904_ = (_e88.x <= 0f);
            } else {
                phi_904_ = (_e88.x >= 1f);
            }
            let _e97 = phi_904_;
            if _e97 {
                global_4.member[_e73] = 2139095039u;
                break;
            }
            let _e101 = global.member_1;
            let _e107 = global.member_5[2u];
            let _e116 = global.member_5[3u];
            let _e121 = (_e101 * vec4<f32>(((((f32(_e86.x) + 0.5f) * _e107) * 2f) - 1f), (1f - (((f32(_e86.y) + 0.5f) * _e116) * 2f)), _e88.x, 1f));
            let _e125 = (_e121.xyz / vec3(_e121.w));
            let _e127 = global.member_2;
            let _e128 = _e127.xyz;
            let _e132 = global.member_2[3u];
            let _e133 = (dot(_e128, _e125) + _e132);
            let _e139 = global.member_3[3u];
            let _e141 = global.member_3;
            let _e144 = (_e125 + (_e141.xyz * _e139));
            let _e148 = global.member;
            let _e153 = (_e148 * vec4<f32>(_e125.x, _e125.y, _e125.z, 1f));
            let _e158 = (_e148 * vec4<f32>(_e144.x, _e144.y, _e144.z, 1f));
            phi_906_ = 1f;
            if (_e158.w < 0.001f) {
                phi_906_ = ((_e153.w - 0.001f) / max((_e153.w - _e158.w), 0.000001f));
            }
            let _e167 = phi_906_;
            let _e169 = mix(_e153, _e158, vec4(_e167));
            let _e181 = (vec2<f32>((((_e153.x / _e153.w) * 0.5f) + 0.5f), (0.5f - ((_e153.y / _e153.w) * 0.5f))) * _e83);
            let _e199 = ((vec2<f32>((((_e169.x / _e169.w) * 0.5f) + 0.5f), (0.5f - ((_e169.y / _e169.w) * 0.5f))) * _e83) - _e181);
            let _e200 = length(_e199);
            phi_940_ = 1f;
            if ((_e200 >= 1f) && (_e167 > 0f)) {
                let _e213 = global.member_4[0u];
                let _e214 = i32(_e213);
                let _e218 = global.member_4[1u];
                let _e228 = global.member_4[3u];
                phi_936_ = 0f;
                phi_928_ = vec4<f32>(0f, 0f, 0f, 0f);
                phi_908_ = 0i;
                loop {
                    let _e232 = phi_936_;
                    let _e234 = phi_928_;
                    let _e236 = phi_908_;
                    local = _e234;
                    local_1 = _e232;
                    if (_e236 < _e214) {
                        let _e241 = ((f32(_e236) + fract((52.982918f * fract(dot((vec2<f32>(_e56) + vec2((5.588238f * _e218))), vec2<f32>(0.06711056f, 0.00583715f)))))) / f32(_e214));
                        if ((_e241 * _e200) < 1f) {
                            phi_946_ = _e232;
                            phi_944_ = _e234;
                            continue;
                        }
                        let _e245 = (_e181 + (_e199 * _e241));
                        let _e247 = (_e245.x < 0f);
                        phi_463_ = _e247;
                        if !(_e247) {
                            phi_463_ = (_e245.y < 0f);
                        }
                        let _e252 = phi_463_;
                        phi_472_ = _e252;
                        if !(_e252) {
                            let _e256 = global.member_5[0u];
                            phi_472_ = (_e245.x >= _e256);
                        }
                        let _e259 = phi_472_;
                        phi_481_ = _e259;
                        if !(_e259) {
                            let _e264 = global.member_5[1u];
                            phi_481_ = (_e245.y >= _e264);
                        }
                        let _e267 = phi_481_;
                        if _e267 {
                            break;
                        }
                        let _e268 = vec2<i32>(_e245);
                        let _e270 = textureLoad(global_1, clamp(_e268, vec2<i32>(0i, 0i), _e85), 0i);
                        if _e93 {
                            phi_909_ = (_e270.x <= 0f);
                        } else {
                            phi_909_ = (_e270.x >= 1f);
                        }
                        let _e275 = phi_909_;
                        if _e275 {
                            phi_946_ = _e232;
                            phi_944_ = _e234;
                            continue;
                        }
                        let _e277 = mix(vec2<f32>((_e133 / _e153.w), (1f / _e153.w)), vec2<f32>((mix(_e133, (dot(_e128, _e144) + _e132), _e167) / _e169.w), (1f / _e169.w)), vec2(_e241));
                        let _e280 = (_e277.x / _e277.y);
                        let _e283 = global.member_6[2u];
                        let _e287 = global.member_6[3u];
                        let _e288 = ((_e283 * _e270.x) + _e287);
                        let _e291 = global.member_6[0u];
                        let _e295 = global.member_6[1u];
                        let _e301 = abs((((_e291 * _e270.x) + _e295) / select(_e288, 0.000000000001f, (abs(_e288) < 0.000000000001f))));
                        let _e302 = (_e280 - _e301);
                        let _e303 = (0.0007f * _e280);
                        let _e304 = (_e302 <= _e303);
                        phi_544_ = _e304;
                        if !(_e304) {
                            phi_544_ = (_e302 >= ((_e303 + _e228) + (0.02f * _e301)));
                        }
                        let _e311 = phi_544_;
                        if _e311 {
                            phi_946_ = _e232;
                            phi_944_ = _e234;
                            continue;
                        }
                        let _e314 = textureLoad(global_1, clamp((_e268 + select(vec2<i32>(1i, 0i), vec2<i32>(0i, 1i), vec2((abs(_e199.x) > abs(_e199.y))))), vec2<i32>(0i, 0i), _e85), 0i);
                        let _e317 = ((_e283 * _e314.x) + _e287);
                        let _e326 = abs((abs((((_e291 * _e314.x) + _e295) / select(_e317, 0.000000000001f, (abs(_e317) < 0.000000000001f)))) - _e301));
                        let _e330 = (_e303 + select(_e326, 0f, (_e326 > (0.02f * _e301))));
                        let _e331 = (_e302 <= _e330);
                        phi_579_ = _e331;
                        if !(_e331) {
                            phi_579_ = (_e302 >= (_e330 + _e228));
                        }
                        let _e336 = phi_579_;
                        if _e336 {
                            phi_946_ = _e232;
                            phi_944_ = _e234;
                            continue;
                        }
                        let _e344 = (clamp(((_e302 - _e330) / ((0.001f * _e280) + 0.0001f)), 0f, 1f) * (1f - smoothstep(0.75f, 1f, _e241)));
                        if (_e236 < max((_e214 / 6i), 1i)) {
                            phi_947_ = max(_e232, _e344);
                            phi_945_ = _e234;
                        } else {
                            phi_947_ = _e232;
                            phi_945_ = max(_e234, (select(vec4<f32>(0f, 0f, 0f, 0f), vec4<f32>(1f, 1f, 1f, 1f), (vec4((_e236 & 3i)) == vec4<i32>(0i, 1i, 2i, 3i))) * _e344));
                        }
                        let _e354 = phi_947_;
                        let _e356 = phi_945_;
                        phi_946_ = _e354;
                        phi_944_ = _e356;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e358 = phi_946_;
                        let _e360 = phi_944_;
                        phi_936_ = _e358;
                        phi_928_ = _e360;
                        phi_908_ = (_e236 + 1i);
                    }
                }
                let _e363 = local;
                let _e366 = local_1;
                phi_940_ = (1f - max(_e366, dot(_e363, vec4<f32>(0.25f, 0.25f, 0.25f, 0.25f))));
            }
            let _e370 = phi_940_;
            let _e373 = global.member_8[2u];
            let _e374 = (_e373 > 0f);
            phi_642_ = _e374;
            if _e374 {
                let _e377 = global.member_9[1u];
                phi_642_ = (_e377 > 0.02f);
            }
            let _e380 = phi_642_;
            phi_941_ = _e370;
            if _e380 {
                let _e382 = global.member_9;
                let _e386 = global.member_8[3u];
                let _e390 = global.member_9[1u];
                let _e396 = global.member_8;
                let _e401 = ((((_e125 - (_e382.xyz * ((_e125.y - _e386) / _e390))).xz - _e396.xy) / vec2(_e373)) + vec2<f32>(0.5f, 0.5f));
                let _e409 = textureSampleLevel(global_5, global_6, _e401, 0f);
                phi_941_ = (_e370 * mix(_e409.x, 1f, smoothstep(0.4f, 0.5f, max(abs((_e401.x - 0.5f)), abs((_e401.y - 0.5f))))));
            }
            let _e415 = phi_941_;
            global_4.member[_e73] = ((bitcast<u32>(max(_e133, 0f)) & 4294967040u) | u32(((clamp(_e415, 0f, 1f) * 255f) + 0.5f)));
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
