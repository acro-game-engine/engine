// Generated from screen_space_ao.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 66c138f56774f21a
// glsl-fnv1a64: 468fef3624c3b60b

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

struct type_13 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_8;
@group(2) @binding(24) 
var<storage> global_1: type_13;
var<private> global_2: vec3<u32>;
@group(2) @binding(25) 
var<storage, read_write> global_3: type_13;

fn function_() {
    var phi_344_: bool;
    var phi_1447_: vec2<f32>;
    var phi_1401_: vec3<f32>;
    var phi_1446_: vec2<f32>;
    var phi_1407_: vec3<f32>;
    var phi_1404_: f32;
    var phi_1403_: f32;
    var phi_1402_: i32;
    var phi_1412_: f32;
    var phi_1411_: f32;
    var phi_1410_: i32;
    var phi_1434_: f32;
    var phi_1429_: f32;
    var phi_1418_: i32;
    var phi_1420_: vec2<f32>;
    var phi_615_: bool;
    var phi_624_: bool;
    var phi_633_: bool;
    var phi_1489_: f32;
    var phi_1487_: f32;
    var phi_1488_: f32;
    var phi_1486_: f32;
    var local: f32;
    var local_1: f32;
    var phi_1450_: vec3<f32>;
    var phi_1449_: f32;
    var phi_1448_: f32;
    var local_2: f32;
    var local_3: f32;
    var local_4: f32;
    var phi_1405_: f32;
    var local_5: vec3<f32>;
    var local_6: vec3<f32>;
    var phi_1408_: vec3<f32>;
    var phi_1409_: vec2<f32>;
    var local_7: f32;
    var local_8: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e54 = global_2;
            let _e56 = bitcast<vec2<i32>>(_e54.xy);
            let _e58 = global.member_4;
            let _e60 = vec2<i32>(_e58.xy);
            let _e63 = (_e56.x >= _e60.x);
            phi_344_ = _e63;
            if !(_e63) {
                phi_344_ = (_e56.y >= _e60.y);
            }
            let _e69 = phi_344_;
            if _e69 {
                break;
            }
            let _e73 = global.member_4[0u];
            let _e74 = i32(_e73);
            let _e76 = ((_e56.y * _e74) + _e56.x);
            let _e79 = global_1.member[_e76];
            let _e80 = bitcast<f32>(_e79);
            if (_e80 <= 0f) {
                let _e82 = abs(0f);
                let _e87 = (vec3<f32>(0f, 0f, 1f) / vec3(((_e82 + _e82) + abs(1f))));
                phi_1447_ = _e87.xy;
                if (_e87.z < 0f) {
                    phi_1447_ = ((vec2<f32>(1f, 1f) - abs(_e87.yx)) * vec2<f32>(select(-1f, 1f, (_e87.x >= 0f)), select(-1f, 1f, (_e87.y >= 0f))));
                }
                let _e103 = phi_1447_;
                let _e109 = vec2<u32>(((clamp(((_e103 * 0.5f) + vec2<f32>(0.5f, 0.5f)), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)) * 4095f) + vec2<f32>(0.5f, 0.5f)));
                global_3.member[_e76] = ((255u | (_e109.x << bitcast<u32>(8i))) | (_e109.y << bitcast<u32>(20i)));
                break;
            }
            let _e122 = global.member_4[2u];
            let _e123 = i32(_e122);
            let _e124 = vec2(_e123);
            let _e128 = (vec2<f32>((_e56 << bitcast<vec2<u32>>(_e124))) + vec2<f32>(0.5f, 0.5f));
            let _e132 = global.member_3[2u];
            let _e139 = global.member_3[3u];
            let _e145 = global.member_7[2u];
            let _e150 = global.member_7[0u];
            let _e154 = global.member_7[3u];
            let _e159 = global.member_7[1u];
            let _e162 = vec3<f32>(((_e80 * ((((_e128.x * _e132) * 2f) - 1f) + _e145)) * _e150), ((_e80 * ((1f - ((_e128.y * _e139) * 2f)) + _e154)) * _e159), -(_e80));
            let _e165 = global.member_4[1u];
            let _e171 = global_1.member[((_e74 * i32(_e165)) + _e76)];
            let _e172 = unpack2x16snorm(_e171);
            let _e178 = ((1f - abs(_e172.x)) - abs(_e172.y));
            let _e179 = vec3<f32>(_e172.x, _e172.y, _e178);
            phi_1401_ = _e179;
            if (_e178 < 0f) {
                let _e189 = ((vec2<f32>(1f, 1f) - abs(_e179.yx)) * vec2<f32>(select(-1f, 1f, (_e172.x >= 0f)), select(-1f, 1f, (_e172.y >= 0f))));
                let _e194 = vec3<f32>(_e189.x, _e179.y, _e179.z);
                phi_1401_ = vec3<f32>(_e194.x, _e189.y, _e194.z);
            }
            let _e201 = phi_1401_;
            let _e202 = normalize(_e201);
            let _e204 = normalize(-(_e162));
            let _e207 = global.member_9[0u];
            let _e211 = global.member[1][1u];
            let _e216 = global.member_3[1u];
            let _e222 = (((((_e207 * _e211) * 0.5f) * _e216) / _e80) / f32((1i << bitcast<u32>(_e123))));
            if (_e222 < 1f) {
                let _e233 = (_e202 / vec3(((abs(_e202.x) + abs(_e202.y)) + abs(_e202.z))));
                phi_1446_ = _e233.xy;
                if (_e233.z < 0f) {
                    phi_1446_ = ((vec2<f32>(1f, 1f) - abs(_e233.yx)) * vec2<f32>(select(-1f, 1f, (_e233.x >= 0f)), select(-1f, 1f, (_e233.y >= 0f))));
                }
                let _e249 = phi_1446_;
                let _e255 = vec2<u32>(((clamp(((_e249 * 0.5f) + vec2<f32>(0.5f, 0.5f)), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)) * 4095f) + vec2<f32>(0.5f, 0.5f)));
                global_3.member[_e76] = ((255u | (_e255.x << bitcast<u32>(8i))) | (_e255.y << bitcast<u32>(20i)));
                break;
            }
            let _e269 = global.member_9[2u];
            let _e270 = i32(_e269);
            let _e273 = global.member_9[3u];
            let _e274 = i32(_e273);
            let _e275 = vec2<f32>(_e56);
            let _e278 = global.member_4[3u];
            let _e294 = (0.6f * _e207);
            phi_1407_ = vec3<f32>(0f, 0f, 0f);
            phi_1404_ = 0f;
            phi_1403_ = 0f;
            phi_1402_ = 0i;
            loop {
                let _e300 = phi_1407_;
                let _e302 = phi_1404_;
                let _e304 = phi_1403_;
                let _e306 = phi_1402_;
                local_2 = _e304;
                local_3 = _e302;
                local_4 = _e304;
                local_5 = _e300;
                local_6 = _e300;
                if (_e306 < _e270) {
                    let _e312 = (((f32(_e306) + fract((52.982918f * fract(dot((_e275 + vec2((5.588238f * _e278))), vec2<f32>(0.06711056f, 0.00583715f)))))) * 3.1415927f) / f32(_e270));
                    let _e313 = cos(_e312);
                    let _e314 = sin(_e312);
                    let _e317 = vec3<f32>(_e313, _e314, 0f);
                    let _e321 = normalize((_e317 - (_e204 * dot(_e317, _e204))));
                    let _e323 = normalize(cross(_e321, _e204));
                    let _e326 = (_e202 - (_e323 * dot(_e202, _e323)));
                    let _e327 = length(_e326);
                    if (_e327 < 0.0001f) {
                        phi_1450_ = _e300;
                        phi_1449_ = _e302;
                        phi_1448_ = _e304;
                        continue;
                    }
                    let _e331 = clamp((dot(_e326, _e204) / _e327), -1f, 1f);
                    let _e336 = (select(-1f, 1f, (dot(_e321, _e326) >= 0f)) * acos(_e331));
                    let _e338 = cos((_e336 + 1.5707964f));
                    let _e340 = cos((_e336 - 1.5707964f));
                    phi_1412_ = _e338;
                    phi_1411_ = _e340;
                    phi_1410_ = 0i;
                    loop {
                        let _e342 = phi_1412_;
                        let _e344 = phi_1411_;
                        let _e346 = phi_1410_;
                        local = _e344;
                        local_1 = _e342;
                        if (_e346 < _e274) {
                            let _e351 = ((f32(_e346) + fract((52.982918f * fract(dot((_e275 + vec2((5.588238f * (_e278 + 17f)))), vec2<f32>(0.06711056f, 0.00583715f)))))) / f32(_e274));
                            let _e355 = (vec2<f32>(_e313, -(_e314)) * max(1f, ((min(_e222, 96f) * _e351) * _e351)));
                            phi_1434_ = _e342;
                            phi_1429_ = _e344;
                            phi_1418_ = 0i;
                            loop {
                                let _e357 = phi_1434_;
                                let _e359 = phi_1429_;
                                let _e361 = phi_1418_;
                                local_7 = _e357;
                                local_8 = _e359;
                                if (_e361 < 2i) {
                                    let _e364 = (_e361 == 0i);
                                    if _e364 {
                                        phi_1420_ = _e355;
                                    } else {
                                        phi_1420_ = -(_e355);
                                    }
                                    let _e367 = phi_1420_;
                                    let _e370 = vec2<i32>(floor(((_e275 + vec2<f32>(0.5f, 0.5f)) + _e367)));
                                    let _e372 = (_e370.x < 0i);
                                    phi_615_ = _e372;
                                    if !(_e372) {
                                        phi_615_ = (_e370.y < 0i);
                                    }
                                    let _e377 = phi_615_;
                                    phi_624_ = _e377;
                                    if !(_e377) {
                                        phi_624_ = (_e370.x >= _e60.x);
                                    }
                                    let _e381 = phi_624_;
                                    phi_633_ = _e381;
                                    if !(_e381) {
                                        phi_633_ = (_e370.y >= _e60.y);
                                    }
                                    let _e387 = phi_633_;
                                    if _e387 {
                                        phi_1488_ = _e357;
                                        phi_1486_ = _e359;
                                        continue;
                                    }
                                    let _e393 = global_1.member[((_e370.y * _e74) + _e370.x)];
                                    let _e394 = bitcast<f32>(_e393);
                                    if (_e394 <= 0f) {
                                        phi_1488_ = _e357;
                                        phi_1486_ = _e359;
                                        continue;
                                    }
                                    let _e399 = (vec2<f32>((_e370 << bitcast<vec2<u32>>(_e124))) + vec2<f32>(0.5f, 0.5f));
                                    let _e416 = (vec3<f32>(((_e394 * ((((_e399.x * _e132) * 2f) - 1f) + _e145)) * _e150), ((_e394 * ((1f - ((_e399.y * _e139) * 2f)) + _e154)) * _e159), -(_e394)) - _e162);
                                    let _e417 = length(_e416);
                                    if (_e417 < 0.00001f) {
                                        phi_1488_ = _e357;
                                        phi_1486_ = _e359;
                                        continue;
                                    }
                                    let _e421 = clamp(((_e417 * (-1.6666666f / _e207)) + (((_e207 - _e294) / _e294) + 1f)), 0f, 1f);
                                    let _e424 = dot((_e416 / vec3(_e417)), _e204);
                                    if _e364 {
                                        phi_1489_ = max(_e357, mix(_e338, _e424, _e421));
                                        phi_1487_ = _e359;
                                    } else {
                                        phi_1489_ = _e357;
                                        phi_1487_ = max(_e359, mix(_e340, _e424, _e421));
                                    }
                                    let _e430 = phi_1489_;
                                    let _e432 = phi_1487_;
                                    phi_1488_ = _e430;
                                    phi_1486_ = _e432;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e434 = phi_1488_;
                                    let _e436 = phi_1486_;
                                    phi_1434_ = _e434;
                                    phi_1429_ = _e436;
                                    phi_1418_ = (_e361 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e606 = local_7;
                            phi_1412_ = _e606;
                            let _e609 = local_8;
                            phi_1411_ = _e609;
                            phi_1410_ = (_e346 + 1i);
                        }
                    }
                    let _e440 = local;
                    let _e445 = local_1;
                    let _e450 = (_e336 + clamp((-(acos(clamp(_e440, -1f, 1f))) - _e336), -1.5707964f, 1.5707964f));
                    let _e453 = (_e336 + clamp((acos(clamp(_e445, -1f, 1f)) - _e336), -1.5707964f, 1.5707964f));
                    let _e454 = sin(_e336);
                    let _e455 = (2f * _e450);
                    let _e461 = (2f * _e453);
                    let _e479 = ((3f * _e450) - _e336);
                    let _e487 = ((3f * _e453) - _e336);
                    let _e492 = (_e450 + _e336);
                    let _e494 = (_e453 + _e336);
                    phi_1450_ = (_e300 + (((_e321 * (((((((6f * sin((_e450 - _e336))) - sin(_e479)) + (6f * sin((_e453 - _e336)))) - sin(_e487)) + (16f * _e454)) - (3f * (sin(_e492) + sin(_e494)))) * 0.083333336f)) + (_e204 * ((((-(cos(_e479)) - cos(_e487)) + (8f * _e331)) - (3f * (cos(_e492) + cos(_e494)))) * 0.083333336f))) * _e327));
                    phi_1449_ = (_e302 + (_e327 * (0.25f * (((_e331 + (_e455 * _e454)) - cos((_e455 - _e336))) + ((_e331 + (_e461 * _e454)) - cos((_e461 - _e336)))))));
                    phi_1448_ = (_e304 + (_e327 * (_e331 + (_e336 * _e454))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e518 = phi_1450_;
                    let _e520 = phi_1449_;
                    let _e522 = phi_1448_;
                    phi_1407_ = _e518;
                    phi_1404_ = _e520;
                    phi_1403_ = _e522;
                    phi_1402_ = (_e306 + 1i);
                }
            }
            let _e525 = local_2;
            if (_e525 > 0.00001f) {
                let _e528 = local_3;
                let _e530 = local_4;
                phi_1405_ = clamp((_e528 / _e530), 0f, 1f);
            } else {
                phi_1405_ = 1f;
            }
            let _e534 = phi_1405_;
            let _e537 = global.member_9[1u];
            let _e541 = local_5;
            let _e542 = length(_e541);
            if (_e542 > 0.00001f) {
                let _e546 = local_6;
                phi_1408_ = (_e546 / vec3(_e542));
            } else {
                phi_1408_ = _e202;
            }
            let _e549 = phi_1408_;
            let _e559 = (_e549 / vec3(((abs(_e549.x) + abs(_e549.y)) + abs(_e549.z))));
            phi_1409_ = _e559.xy;
            if (_e559.z < 0f) {
                phi_1409_ = ((vec2<f32>(1f, 1f) - abs(_e559.yx)) * vec2<f32>(select(-1f, 1f, (_e559.x >= 0f)), select(-1f, 1f, (_e559.y >= 0f))));
            }
            let _e575 = phi_1409_;
            let _e581 = vec2<u32>(((clamp(((_e575 * 0.5f) + vec2<f32>(0.5f, 0.5f)), vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)) * 4095f) + vec2<f32>(0.5f, 0.5f)));
            global_3.member[_e76] = ((u32(((clamp(pow(_e534, max(_e537, 0f)), 0f, 1f) * 255f) + 0.5f)) | (_e581.x << bitcast<u32>(8i))) | (_e581.y << bitcast<u32>(20i)));
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_2 = param;
    function_();
}
