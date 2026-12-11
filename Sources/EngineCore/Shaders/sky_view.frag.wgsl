// Generated from sky_view.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a7bcfd2f2ebc13e6
// glsl-fnv1a64: 7229f31ed1e414f3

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
    var phi_937_: bool;
    var phi_950_: bool;
    var phi_2187_: f32;
    var phi_2188_: f32;
    var phi_2189_: f32;
    var phi_2206_: f32;
    var phi_2192_: vec3<f32>;
    var phi_2191_: vec3<f32>;
    var phi_2190_: i32;
    var phi_1492_: bool;
    var phi_1505_: bool;
    var phi_2207_: vec3<f32>;
    var local: f32;
    var phi_1694_: bool;
    var local_1: f32;
    var phi_1707_: bool;
    var phi_2208_: vec3<f32>;
    var phi_2212_: vec3<f32>;
    var phi_1896_: bool;
    var phi_1909_: bool;
    var phi_2193_: vec3<f32>;
    var local_2: f32;
    var phi_2059_: bool;
    var local_3: f32;
    var phi_2072_: bool;
    var phi_2194_: vec3<f32>;
    var local_4: vec3<f32>;
    var local_5: vec3<f32>;
    var phi_2201_: vec3<f32>;
    var local_6: f32;
    var local_7: vec3<f32>;
    var local_8: vec3<f32>;
    var local_9: vec3<f32>;

    let _e48 = global_4;
    let _e50 = (_e48.xy * vec2<f32>(0.00390625f, 0.0078125f));
    let _e53 = ((_e50.x - 0.5f) * 6.2831855f);
    let _e55 = (0.5f - _e50.y);
    let _e57 = (2f * _e55);
    let _e60 = (((sign(_e55) * _e57) * _e57) * 1.5707964f);
    let _e61 = cos(_e60);
    let _e68 = vec3<f32>((_e61 * sin(_e53)), sin(_e60), (-(_e61) * cos(_e53)));
    let _e71 = global.member_3[0u];
    let _e74 = global.member_3[2u];
    let _e77 = vec3<f32>(0f, (_e71 + max(_e74, 0.001f)), 0f);
    let _e78 = dot(_e77, _e68);
    let _e79 = dot(_e77, _e77);
    let _e80 = (_e71 * _e71);
    let _e81 = (_e79 - _e80);
    let _e82 = (_e78 < 0f);
    phi_937_ = _e82;
    if _e82 {
        phi_937_ = (((_e78 * _e78) - _e81) >= 0f);
    }
    let _e87 = phi_937_;
    phi_950_ = _e87;
    if _e87 {
        phi_950_ = ((-(_e78) - sqrt(((_e78 * _e78) - _e81))) >= 0f);
    }
    let _e95 = phi_950_;
    if _e95 {
        switch bitcast<i32>(0u) {
            default: {
                let _e116 = ((_e78 * _e78) - _e81);
                if (_e116 < 0f) {
                    phi_2188_ = -1f;
                    break;
                }
                let _e118 = sqrt(_e116);
                let _e120 = (-(_e78) - _e118);
                let _e121 = (_e118 - _e78);
                if (_e120 >= 0f) {
                    phi_2188_ = _e120;
                    break;
                }
                phi_2188_ = select(-1f, _e121, (_e121 >= 0f));
                break;
            }
        }
        let _e126 = phi_2188_;
        phi_2189_ = _e126;
    } else {
        let _e98 = global.member_3[1u];
        switch bitcast<i32>(0u) {
            default: {
                let _e103 = ((_e78 * _e78) - (_e79 - (_e98 * _e98)));
                if (_e103 < 0f) {
                    phi_2187_ = -1f;
                    break;
                }
                let _e105 = sqrt(_e103);
                let _e107 = (-(_e78) - _e105);
                let _e108 = (_e105 - _e78);
                if (_e107 >= 0f) {
                    phi_2187_ = _e107;
                    break;
                }
                phi_2187_ = select(-1f, _e108, (_e108 >= 0f));
                break;
            }
        }
        let _e113 = phi_2187_;
        phi_2189_ = _e113;
    }
    let _e128 = phi_2189_;
    let _e129 = max(_e128, 0f);
    let _e131 = global.member_9;
    let _e132 = _e131.xyz;
    let _e134 = global.member_11;
    let _e135 = _e134.xyz;
    let _e136 = dot(_e68, _e132);
    let _e137 = dot(_e68, _e135);
    let _e140 = global.member_6[1u];
    let _e142 = (1f + (_e136 * _e136));
    let _e144 = (_e140 * _e140);
    let _e148 = ((0.119366206f * (1f - _e144)) / (2f + _e144));
    let _e150 = (1f + _e144);
    let _e151 = (2f * _e140);
    let _e158 = (1f + (_e137 * _e137));
    let _e168 = global.member_12[0u];
    let _e171 = global.member_12[1u];
    let _e175 = global.member_12[2u];
    phi_2206_ = 0f;
    phi_2192_ = vec3<f32>(1f, 1f, 1f);
    phi_2191_ = vec3<f32>(0f, 0f, 0f);
    phi_2190_ = 0i;
    loop {
        let _e179 = phi_2206_;
        let _e181 = phi_2192_;
        let _e183 = phi_2191_;
        let _e185 = phi_2190_;
        local_4 = _e181;
        local_5 = _e183;
        local_9 = _e183;
        if (_e185 < 32i) {
            let _e187 = f32(_e185);
            let _e189 = ((_e187 + 0.5f) * 0.03125f);
            let _e191 = ((_e187 + 1f) * 0.03125f);
            let _e195 = ((_e129 * _e191) * _e191);
            let _e198 = (_e77 + (_e68 * ((_e129 * _e189) * _e189)));
            let _e199 = length(_e198);
            let _e201 = (_e198 / vec3(_e199));
            let _e202 = (_e199 - _e71);
            let _e203 = max(_e202, 0f);
            let _e204 = -(_e203);
            let _e207 = global.member_4[3u];
            let _e212 = global.member_5[3u];
            let _e214 = exp((_e204 / _e212));
            let _e221 = global.member_4;
            let _e223 = (_e221.xyz * exp((_e204 / _e207)));
            let _e225 = global.member_5;
            let _e227 = (_e225.xyz * _e214);
            let _e228 = (_e223 + _e227);
            let _e231 = global.member_6[0u];
            let _e236 = global.member_7;
            let _e239 = ((_e228 + vec3((_e231 * _e214))) + (_e236.xyz * max(0f, (1f - (abs((_e203 - 25f)) * 0.06666667f)))));
            local_6 = _e195;
            switch bitcast<i32>(0u) {
                default: {
                    let _e245 = dot(_e198, _e132);
                    let _e247 = (dot(_e198, _e198) - _e80);
                    let _e248 = (_e245 < 0f);
                    phi_1492_ = _e248;
                    local = _e247;
                    local_1 = _e247;
                    if _e248 {
                        phi_1492_ = (((_e245 * _e245) - _e247) >= 0f);
                    }
                    let _e253 = phi_1492_;
                    phi_1505_ = _e253;
                    if _e253 {
                        phi_1505_ = ((-(_e245) - sqrt(((_e245 * _e245) - _e247))) >= 0f);
                    }
                    let _e261 = phi_1505_;
                    if _e261 {
                        phi_2207_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e262 = (_e245 / _e199);
                    let _e265 = global.member_3[1u];
                    let _e266 = (_e265 * _e265);
                    let _e269 = sqrt(max((_e266 - _e80), 0f));
                    let _e270 = (_e199 * _e199);
                    let _e273 = sqrt(max((_e270 - _e80), 0f));
                    let _e284 = (_e265 - _e199);
                    let _e293 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e199) * _e262) + sqrt(max(((_e270 * ((_e262 * _e262) - 1f)) + _e266), 0f))), 0f) - _e284) / max(((_e273 + _e269) - _e284), 0.00001f)), (_e273 / max(_e269, 0.00001f))), 0f);
                    phi_2207_ = _e293.xyz;
                    break;
                }
            }
            let _e296 = phi_2207_;
            let _e302 = global.member_3[1u];
            let _e305 = clamp((_e202 / (_e302 - _e71)), 0f, 1f);
            let _e307 = textureSampleLevel(global_3, global_2, vec2<f32>(((dot(_e201, _e132) * 0.5f) + 0.5f), _e305), 0f);
            let _e312 = global.member_3[3u];
            let _e316 = global.member_10;
            let _e318 = (((((_e223 * (0.059683103f * _e142)) + (_e227 * ((_e148 * _e142) / pow(max((_e150 - (_e151 * _e136)), 0.0001f), 1.5f)))) * _e296) + ((_e228 * _e307.xyz) * _e312)) * _e316.xyz);
            phi_2212_ = _e318;
            if (((_e168 + _e171) + _e175) > 0f) {
                switch bitcast<i32>(0u) {
                    default: {
                        let _e324 = dot(_e198, _e135);
                        let _e325 = (_e324 < 0f);
                        phi_1694_ = _e325;
                        if _e325 {
                            let _e328 = local;
                            phi_1694_ = (((_e324 * _e324) - _e328) >= 0f);
                        }
                        let _e332 = phi_1694_;
                        phi_1707_ = _e332;
                        if _e332 {
                            let _e336 = local_1;
                            phi_1707_ = ((-(_e324) - sqrt(((_e324 * _e324) - _e336))) >= 0f);
                        }
                        let _e342 = phi_1707_;
                        if _e342 {
                            phi_2208_ = vec3<f32>(0f, 0f, 0f);
                            break;
                        }
                        let _e343 = (_e324 / _e199);
                        let _e344 = (_e302 * _e302);
                        let _e347 = sqrt(max((_e344 - _e80), 0f));
                        let _e348 = (_e199 * _e199);
                        let _e351 = sqrt(max((_e348 - _e80), 0f));
                        let _e362 = (_e302 - _e199);
                        let _e371 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e199) * _e343) + sqrt(max(((_e348 * ((_e343 * _e343) - 1f)) + _e344), 0f))), 0f) - _e362) / max(((_e351 + _e347) - _e362), 0.00001f)), (_e351 / max(_e347, 0.00001f))), 0f);
                        phi_2208_ = _e371.xyz;
                        break;
                    }
                }
                let _e374 = phi_2208_;
                let _e379 = textureSampleLevel(global_3, global_2, vec2<f32>(((dot(_e201, _e135) * 0.5f) + 0.5f), _e305), 0f);
                let _e385 = global.member_12;
                phi_2212_ = (_e318 + (((((_e223 * (0.059683103f * _e158)) + (_e227 * ((_e148 * _e158) / pow(max((_e150 - (_e151 * _e137)), 0.0001f), 1.5f)))) * _e374) + ((_e228 * _e379.xyz) * _e312)) * _e385.xyz));
            }
            let _e390 = phi_2212_;
            let _e393 = exp((-(_e239) * (_e195 - _e179)));
            local_7 = (_e181 * _e393);
            local_8 = (_e183 + (_e181 * ((_e390 - (_e390 * _e393)) / max(_e239, vec3<f32>(0.0000001f, 0.0000001f, 0.0000001f)))));
            continue;
        } else {
            break;
        }
        continuing {
            let _e554 = local_6;
            phi_2206_ = _e554;
            let _e557 = local_7;
            phi_2192_ = _e557;
            let _e560 = local_8;
            phi_2191_ = _e560;
            phi_2190_ = (_e185 + 1i);
        }
    }
    let _e583 = local_9;
    phi_2201_ = _e583;
    if _e95 {
        let _e403 = (_e77 + (_e68 * _e128));
        let _e404 = normalize(_e403);
        switch bitcast<i32>(0u) {
            default: {
                let _e406 = dot(_e403, _e132);
                let _e408 = (dot(_e403, _e403) - _e80);
                let _e409 = (_e406 < 0f);
                phi_1896_ = _e409;
                local_2 = _e408;
                local_3 = _e408;
                if _e409 {
                    phi_1896_ = (((_e406 * _e406) - _e408) >= 0f);
                }
                let _e414 = phi_1896_;
                phi_1909_ = _e414;
                if _e414 {
                    phi_1909_ = ((-(_e406) - sqrt(((_e406 * _e406) - _e408))) >= 0f);
                }
                let _e422 = phi_1909_;
                if _e422 {
                    phi_2193_ = vec3<f32>(0f, 0f, 0f);
                    break;
                }
                let _e423 = length(_e403);
                let _e424 = (_e406 / _e423);
                let _e427 = global.member_3[1u];
                let _e428 = (_e427 * _e427);
                let _e431 = sqrt(max((_e428 - _e80), 0f));
                let _e432 = (_e423 * _e423);
                let _e435 = sqrt(max((_e432 - _e80), 0f));
                let _e446 = (_e427 - _e423);
                let _e455 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e423) * _e424) + sqrt(max(((_e432 * ((_e424 * _e424) - 1f)) + _e428), 0f))), 0f) - _e446) / max(((_e435 + _e431) - _e446), 0.00001f)), (_e435 / max(_e431, 0.00001f))), 0f);
                phi_2193_ = _e455.xyz;
                break;
            }
        }
        let _e458 = phi_2193_;
        let _e463 = global.member_10;
        switch bitcast<i32>(0u) {
            default: {
                let _e467 = dot(_e403, _e135);
                let _e468 = (_e467 < 0f);
                phi_2059_ = _e468;
                if _e468 {
                    let _e471 = local_2;
                    phi_2059_ = (((_e467 * _e467) - _e471) >= 0f);
                }
                let _e475 = phi_2059_;
                phi_2072_ = _e475;
                if _e475 {
                    let _e479 = local_3;
                    phi_2072_ = ((-(_e467) - sqrt(((_e467 * _e467) - _e479))) >= 0f);
                }
                let _e485 = phi_2072_;
                if _e485 {
                    phi_2194_ = vec3<f32>(0f, 0f, 0f);
                    break;
                }
                let _e486 = length(_e403);
                let _e487 = (_e467 / _e486);
                let _e490 = global.member_3[1u];
                let _e491 = (_e490 * _e490);
                let _e494 = sqrt(max((_e491 - _e80), 0f));
                let _e495 = (_e486 * _e486);
                let _e498 = sqrt(max((_e495 - _e80), 0f));
                let _e509 = (_e490 - _e486);
                let _e518 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e486) * _e487) + sqrt(max(((_e495 * ((_e487 * _e487) - 1f)) + _e491), 0f))), 0f) - _e509) / max(((_e498 + _e494) - _e509), 0.00001f)), (_e498 / max(_e494, 0.00001f))), 0f);
                phi_2194_ = _e518.xyz;
                break;
            }
        }
        let _e521 = phi_2194_;
        let _e526 = global.member_12;
        let _e531 = local_4;
        let _e534 = global.member_8;
        let _e539 = local_5;
        phi_2201_ = (_e539 + (((_e531 * (((_e458 * max(dot(_e404, _e132), 0f)) * _e463.xyz) + ((_e521 * max(dot(_e404, _e135), 0f)) * _e526.xyz))) * _e534.xyz) * vec3<f32>(0.31830987f, 0.31830987f, 0.31830987f)));
    }
    let _e542 = phi_2201_;
    global_5 = vec4<f32>(_e542.x, _e542.y, _e542.z, 1f);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_4 = param;
    function_();
    let _e3 = global_5;
    return _e3;
}
