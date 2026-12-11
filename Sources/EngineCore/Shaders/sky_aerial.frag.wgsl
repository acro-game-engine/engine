// Generated from sky_aerial.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 5a3eed96376ad2a2
// glsl-fnv1a64: 5bca6c19a130d571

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
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(10) 
var global_3: texture_2d<f32>;
var<private> global_4: vec4<f32>;
var<private> global_5: vec4<f32>;

fn function_() {
    var phi_865_: bool;
    var phi_878_: bool;
    var phi_1740_: f32;
    var phi_1741_: f32;
    var phi_1749_: f32;
    var phi_1744_: vec3<f32>;
    var phi_1743_: vec3<f32>;
    var phi_1742_: i32;
    var phi_1365_: bool;
    var phi_1378_: bool;
    var phi_1750_: vec3<f32>;
    var local: f32;
    var phi_1567_: bool;
    var local_1: f32;
    var phi_1580_: bool;
    var phi_1751_: vec3<f32>;
    var phi_1755_: vec3<f32>;
    var local_2: vec3<f32>;
    var local_3: vec3<f32>;
    var local_4: f32;
    var local_5: vec3<f32>;
    var local_6: vec3<f32>;

    let _e45 = global_4;
    let _e47 = vec2<i32>(_e45.xy);
    let _e49 = (_e47.x / 32i);
    let _e57 = ((vec2<f32>(f32((_e47.x - (_e49 * 32i))), f32(_e47.y)) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f));
    let _e59 = global.member;
    let _e67 = (_e59 * vec4<f32>(((_e57.x * 2f) - 1f), (1f - (_e57.y * 2f)), 1f, 1f));
    let _e72 = normalize((_e67.xyz / vec3(_e67.w)));
    let _e75 = global.member_3[0u];
    let _e78 = global.member_3[2u];
    let _e81 = vec3<f32>(0f, (_e75 + max(_e78, 0.001f)), 0f);
    let _e84 = ((f32(_e49) + 1f) * 0.03125f);
    let _e87 = global.member_6[3u];
    let _e89 = ((_e87 * _e84) * _e84);
    let _e90 = dot(_e81, _e72);
    let _e92 = (_e75 * _e75);
    let _e93 = (dot(_e81, _e81) - _e92);
    let _e94 = (_e90 < 0f);
    phi_865_ = _e94;
    if _e94 {
        phi_865_ = (((_e90 * _e90) - _e93) >= 0f);
    }
    let _e99 = phi_865_;
    phi_878_ = _e99;
    if _e99 {
        phi_878_ = ((-(_e90) - sqrt(((_e90 * _e90) - _e93))) >= 0f);
    }
    let _e107 = phi_878_;
    phi_1741_ = _e89;
    if _e107 {
        switch bitcast<i32>(0u) {
            default: {
                let _e110 = ((_e90 * _e90) - _e93);
                if (_e110 < 0f) {
                    phi_1740_ = -1f;
                    break;
                }
                let _e112 = sqrt(_e110);
                let _e114 = (-(_e90) - _e112);
                let _e115 = (_e112 - _e90);
                if (_e114 >= 0f) {
                    phi_1740_ = _e114;
                    break;
                }
                phi_1740_ = select(-1f, _e115, (_e115 >= 0f));
                break;
            }
        }
        let _e120 = phi_1740_;
        phi_1741_ = min(_e89, _e120);
    }
    let _e123 = phi_1741_;
    let _e125 = (4i + (_e49 / 3i));
    let _e127 = global.member_9;
    let _e128 = _e127.xyz;
    let _e130 = global.member_11;
    let _e131 = _e130.xyz;
    let _e132 = dot(_e72, _e128);
    let _e133 = dot(_e72, _e131);
    let _e136 = global.member_6[1u];
    let _e138 = (1f + (_e132 * _e132));
    let _e140 = (_e136 * _e136);
    let _e144 = ((0.119366206f * (1f - _e140)) / (2f + _e140));
    let _e146 = (1f + _e140);
    let _e147 = (2f * _e136);
    let _e154 = (1f + (_e133 * _e133));
    let _e164 = global.member_12[0u];
    let _e167 = global.member_12[1u];
    let _e171 = global.member_12[2u];
    phi_1749_ = 0f;
    phi_1744_ = vec3<f32>(1f, 1f, 1f);
    phi_1743_ = vec3<f32>(0f, 0f, 0f);
    phi_1742_ = 0i;
    loop {
        let _e175 = phi_1749_;
        let _e177 = phi_1744_;
        let _e179 = phi_1743_;
        let _e181 = phi_1742_;
        local_2 = _e179;
        local_3 = _e177;
        if (_e181 < _e125) {
            let _e183 = f32(_e181);
            let _e185 = f32(_e125);
            let _e190 = (_e123 * ((_e183 + 1f) / _e185));
            let _e193 = (_e81 + (_e72 * (_e123 * ((_e183 + 0.5f) / _e185))));
            let _e194 = length(_e193);
            let _e196 = (_e193 / vec3(_e194));
            let _e197 = (_e194 - _e75);
            let _e198 = max(_e197, 0f);
            let _e199 = -(_e198);
            let _e202 = global.member_4[3u];
            let _e207 = global.member_5[3u];
            let _e209 = exp((_e199 / _e207));
            let _e216 = global.member_4;
            let _e218 = (_e216.xyz * exp((_e199 / _e202)));
            let _e220 = global.member_5;
            let _e222 = (_e220.xyz * _e209);
            let _e223 = (_e218 + _e222);
            let _e226 = global.member_6[0u];
            let _e231 = global.member_7;
            let _e234 = ((_e223 + vec3((_e226 * _e209))) + (_e231.xyz * max(0f, (1f - (abs((_e198 - 25f)) * 0.06666667f)))));
            local_4 = _e190;
            switch bitcast<i32>(0u) {
                default: {
                    let _e240 = dot(_e193, _e128);
                    let _e242 = (dot(_e193, _e193) - _e92);
                    let _e243 = (_e240 < 0f);
                    phi_1365_ = _e243;
                    local = _e242;
                    local_1 = _e242;
                    if _e243 {
                        phi_1365_ = (((_e240 * _e240) - _e242) >= 0f);
                    }
                    let _e248 = phi_1365_;
                    phi_1378_ = _e248;
                    if _e248 {
                        phi_1378_ = ((-(_e240) - sqrt(((_e240 * _e240) - _e242))) >= 0f);
                    }
                    let _e256 = phi_1378_;
                    if _e256 {
                        phi_1750_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e257 = (_e240 / _e194);
                    let _e260 = global.member_3[1u];
                    let _e261 = (_e260 * _e260);
                    let _e264 = sqrt(max((_e261 - _e92), 0f));
                    let _e265 = (_e194 * _e194);
                    let _e268 = sqrt(max((_e265 - _e92), 0f));
                    let _e279 = (_e260 - _e194);
                    let _e288 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e194) * _e257) + sqrt(max(((_e265 * ((_e257 * _e257) - 1f)) + _e261), 0f))), 0f) - _e279) / max(((_e268 + _e264) - _e279), 0.00001f)), (_e268 / max(_e264, 0.00001f))), 0f);
                    phi_1750_ = _e288.xyz;
                    break;
                }
            }
            let _e291 = phi_1750_;
            let _e297 = global.member_3[1u];
            let _e300 = clamp((_e197 / (_e297 - _e75)), 0f, 1f);
            let _e302 = textureSampleLevel(global_3, global_2, vec2<f32>(((dot(_e196, _e128) * 0.5f) + 0.5f), _e300), 0f);
            let _e307 = global.member_3[3u];
            let _e311 = global.member_10;
            let _e313 = (((((_e218 * (0.059683103f * _e138)) + (_e222 * ((_e144 * _e138) / pow(max((_e146 - (_e147 * _e132)), 0.0001f), 1.5f)))) * _e291) + ((_e223 * _e302.xyz) * _e307)) * _e311.xyz);
            phi_1755_ = _e313;
            if (((_e164 + _e167) + _e171) > 0f) {
                switch bitcast<i32>(0u) {
                    default: {
                        let _e319 = dot(_e193, _e131);
                        let _e320 = (_e319 < 0f);
                        phi_1567_ = _e320;
                        if _e320 {
                            let _e323 = local;
                            phi_1567_ = (((_e319 * _e319) - _e323) >= 0f);
                        }
                        let _e327 = phi_1567_;
                        phi_1580_ = _e327;
                        if _e327 {
                            let _e331 = local_1;
                            phi_1580_ = ((-(_e319) - sqrt(((_e319 * _e319) - _e331))) >= 0f);
                        }
                        let _e337 = phi_1580_;
                        if _e337 {
                            phi_1751_ = vec3<f32>(0f, 0f, 0f);
                            break;
                        }
                        let _e338 = (_e319 / _e194);
                        let _e339 = (_e297 * _e297);
                        let _e342 = sqrt(max((_e339 - _e92), 0f));
                        let _e343 = (_e194 * _e194);
                        let _e346 = sqrt(max((_e343 - _e92), 0f));
                        let _e357 = (_e297 - _e194);
                        let _e366 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e194) * _e338) + sqrt(max(((_e343 * ((_e338 * _e338) - 1f)) + _e339), 0f))), 0f) - _e357) / max(((_e346 + _e342) - _e357), 0.00001f)), (_e346 / max(_e342, 0.00001f))), 0f);
                        phi_1751_ = _e366.xyz;
                        break;
                    }
                }
                let _e369 = phi_1751_;
                let _e374 = textureSampleLevel(global_3, global_2, vec2<f32>(((dot(_e196, _e131) * 0.5f) + 0.5f), _e300), 0f);
                let _e380 = global.member_12;
                phi_1755_ = (_e313 + (((((_e218 * (0.059683103f * _e154)) + (_e222 * ((_e144 * _e154) / pow(max((_e146 - (_e147 * _e133)), 0.0001f), 1.5f)))) * _e369) + ((_e223 * _e374.xyz) * _e307)) * _e380.xyz));
            }
            let _e385 = phi_1755_;
            let _e388 = exp((-(_e234) * (_e190 - _e175)));
            local_5 = (_e177 * _e388);
            local_6 = (_e179 + (_e177 * ((_e385 - (_e385 * _e388)) / max(_e234, vec3<f32>(0.0000001f, 0.0000001f, 0.0000001f)))));
            continue;
        } else {
            break;
        }
        continuing {
            let _e416 = local_4;
            phi_1749_ = _e416;
            let _e419 = local_5;
            phi_1744_ = _e419;
            let _e422 = local_6;
            phi_1743_ = _e422;
            phi_1742_ = (_e181 + 1i);
        }
    }
    let _e398 = global.member_14;
    let _e401 = local_2;
    let _e402 = (_e401 * _e398.xyz);
    let _e404 = local_3;
    global_5 = vec4<f32>(_e402.x, _e402.y, _e402.z, dot(_e404, vec3<f32>(0.33333334f, 0.33333334f, 0.33333334f)));
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_4 = param;
    function_();
    let _e3 = global_5;
    return _e3;
}
