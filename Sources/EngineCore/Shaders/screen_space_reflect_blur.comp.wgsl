// Generated from screen_space_reflect_blur.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f8637e5e02bca43b
// glsl-fnv1a64: 994527dcd6ff7330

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

struct type_14 {
    member: array<u32>,
}

struct type_21 {
    member: vec4<i32>,
}

@group(2) @binding(2) 
var<uniform> global: type_8;
@group(2) @binding(24) 
var<storage> global_1: type_14;
var<private> global_2: vec3<u32>;
@group(3) @binding(0) 
var<uniform> global_3: type_21;
@group(2) @binding(26) 
var<storage, read_write> global_4: type_14;
@group(2) @binding(25) 
var<storage, read_write> global_5: type_14;

fn function_() {
    var phi_345_: bool;
    var phi_1635_: vec3<f32>;
    var phi_1644_: f32;
    var phi_1638_: vec3<f32>;
    var phi_1637_: f32;
    var phi_1636_: i32;
    var phi_1734_: f32;
    var phi_1727_: f32;
    var phi_1720_: vec3<f32>;
    var phi_1700_: i32;
    var phi_478_: bool;
    var phi_487_: bool;
    var phi_496_: bool;
    var phi_527_: bool;
    var phi_1702_: vec3<f32>;
    var phi_538_: bool;
    var phi_1745_: f32;
    var phi_1744_: f32;
    var phi_1743_: vec3<f32>;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;
    var local_4: vec3<f32>;
    var phi_1639_: vec3<f32>;
    var phi_1641_: i32;
    var phi_1640_: f32;
    var local_5: f32;
    var local_6: f32;
    var local_7: f32;
    var phi_1647_: f32;
    var phi_1651_: f32;
    var phi_1650_: vec3<f32>;
    var phi_1649_: f32;
    var phi_1648_: i32;
    var phi_1662_: i32;
    var phi_1663_: i32;
    var phi_680_: bool;
    var phi_689_: bool;
    var phi_698_: bool;
    var phi_729_: bool;
    var phi_1664_: vec3<f32>;
    var phi_740_: bool;
    var phi_1741_: f32;
    var phi_1739_: vec3<f32>;
    var phi_1740_: f32;
    var phi_1738_: vec3<f32>;
    var phi_1737_: f32;
    var local_8: f32;
    var local_9: f32;
    var local_10: f32;
    var local_11: f32;
    var local_12: vec3<f32>;
    var local_13: f32;
    var local_14: f32;
    var phi_1656_: f32;
    var phi_1652_: vec3<f32>;
    var phi_1657_: vec3<f32>;
    var phi_1659_: i32;
    var phi_1658_: f32;
    var phi_1654_: i32;
    var phi_1653_: f32;
    var local_15: f32;
    var local_16: vec3<f32>;
    var local_17: f32;
    var local_18: f32;
    var local_19: vec3<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e54 = global_2;
            let _e56 = bitcast<vec2<i32>>(_e54.xy);
            let _e58 = global.member_4;
            let _e60 = vec2<i32>(_e58.xy);
            let _e63 = (_e56.x >= _e60.x);
            phi_345_ = _e63;
            if !(_e63) {
                phi_345_ = (_e56.y >= _e60.y);
            }
            let _e69 = phi_345_;
            if _e69 {
                break;
            }
            let _e73 = global.member_4[0u];
            let _e74 = i32(_e73);
            let _e76 = ((_e56.y * _e74) + _e56.x);
            let _e79 = global.member_4[1u];
            let _e81 = (_e74 * i32(_e79));
            let _e84 = global_1.member[_e76];
            let _e85 = bitcast<f32>(_e84);
            let _e88 = global_3.member[0u];
            let _e89 = (_e88 == 1i);
            if (_e85 <= 0f) {
                if _e89 {
                    global_4.member[((5i * _e81) + _e76)] = 0u;
                    global_4.member[((6i * _e81) + _e76)] = 0u;
                } else {
                    global_4.member[((4i * _e81) + _e76)] = 0u;
                    global_5.member[(_e81 + _e76)] = 0u;
                    global_5.member[((2i * _e81) + _e76)] = 0u;
                }
                break;
            }
            let _e110 = (_e81 + _e76);
            let _e113 = global_1.member[_e110];
            let _e114 = unpack2x16snorm(_e113);
            let _e120 = ((1f - abs(_e114.x)) - abs(_e114.y));
            let _e121 = vec3<f32>(_e114.x, _e114.y, _e120);
            phi_1635_ = _e121;
            if (_e120 < 0f) {
                let _e131 = ((vec2<f32>(1f, 1f) - abs(_e121.yx)) * vec2<f32>(select(-1f, 1f, (_e114.x >= 0f)), select(-1f, 1f, (_e114.y >= 0f))));
                let _e136 = vec3<f32>(_e131.x, _e121.y, _e121.z);
                phi_1635_ = vec3<f32>(_e136.x, _e131.y, _e136.z);
            }
            let _e143 = phi_1635_;
            let _e144 = normalize(_e143);
            let _e147 = global.member_4[2u];
            let _e149 = vec2(i32(_e147));
            let _e153 = (vec2<f32>((_e56 << bitcast<vec2<u32>>(_e149))) + vec2<f32>(0.5f, 0.5f));
            let _e157 = global.member_3[2u];
            let _e164 = global.member_3[3u];
            let _e170 = global.member_7[2u];
            let _e175 = global.member_7[0u];
            let _e179 = global.member_7[3u];
            let _e184 = global.member_7[1u];
            let _e187 = vec3<f32>(((_e85 * ((((_e153.x * _e157) * 2f) - 1f) + _e170)) * _e175), ((_e85 * ((1f - ((_e153.y * _e164) * 2f)) + _e179)) * _e184), -(_e85));
            let _e189 = ((0.02f * _e85) + 0.01f);
            let _e192 = global_3.member[1u];
            let _e193 = max(_e192, 1i);
            let _e194 = f32(_e193);
            if !(_e89) {
                phi_1644_ = 0f;
                phi_1638_ = vec3<f32>(0f, 0f, 0f);
                phi_1637_ = 0f;
                phi_1636_ = -1i;
                loop {
                    let _e197 = phi_1644_;
                    let _e199 = phi_1638_;
                    let _e201 = phi_1637_;
                    let _e203 = phi_1636_;
                    local = _e201;
                    local_1 = _e201;
                    local_2 = _e201;
                    local_3 = _e201;
                    local_4 = _e199;
                    local_5 = _e197;
                    local_6 = _e201;
                    local_7 = _e197;
                    if (_e203 <= 1i) {
                        phi_1734_ = _e197;
                        phi_1727_ = _e201;
                        phi_1720_ = _e199;
                        phi_1700_ = -1i;
                        loop {
                            let _e206 = phi_1734_;
                            let _e208 = phi_1727_;
                            let _e210 = phi_1720_;
                            let _e212 = phi_1700_;
                            local_15 = _e206;
                            local_16 = _e210;
                            local_17 = _e208;
                            if (_e212 <= 1i) {
                                let _e215 = (_e56 + vec2<i32>(_e212, _e203));
                                let _e217 = (_e215.x < 0i);
                                phi_478_ = _e217;
                                if !(_e217) {
                                    phi_478_ = (_e215.y < 0i);
                                }
                                let _e222 = phi_478_;
                                phi_487_ = _e222;
                                if !(_e222) {
                                    phi_487_ = (_e215.x >= _e60.x);
                                }
                                let _e226 = phi_487_;
                                phi_496_ = _e226;
                                if !(_e226) {
                                    phi_496_ = (_e215.y >= _e60.y);
                                }
                                let _e232 = phi_496_;
                                if _e232 {
                                    phi_1745_ = _e206;
                                    phi_1744_ = _e208;
                                    phi_1743_ = _e210;
                                    continue;
                                }
                                let _e235 = ((_e215.y * _e74) + _e215.x);
                                let _e238 = global_1.member[_e235];
                                let _e239 = bitcast<f32>(_e238);
                                let _e240 = (_e239 <= 0f);
                                phi_527_ = _e240;
                                if !(_e240) {
                                    let _e245 = (vec2<f32>((_e215 << bitcast<vec2<u32>>(_e149))) + vec2<f32>(0.5f, 0.5f));
                                    phi_527_ = (abs(dot(_e144, (vec3<f32>(((_e239 * ((((_e245.x * _e157) * 2f) - 1f) + _e170)) * _e175), ((_e239 * ((1f - ((_e245.y * _e164) * 2f)) + _e179)) * _e184), -(_e239)) - _e187))) > _e189);
                                }
                                let _e267 = phi_527_;
                                phi_538_ = _e267;
                                if !(_e267) {
                                    let _e272 = global_1.member[(_e81 + _e235)];
                                    let _e273 = unpack2x16snorm(_e272);
                                    let _e279 = ((1f - abs(_e273.x)) - abs(_e273.y));
                                    let _e280 = vec3<f32>(_e273.x, _e273.y, _e279);
                                    phi_1702_ = _e280;
                                    if (_e279 < 0f) {
                                        let _e290 = ((vec2<f32>(1f, 1f) - abs(_e280.yx)) * vec2<f32>(select(-1f, 1f, (_e273.x >= 0f)), select(-1f, 1f, (_e273.y >= 0f))));
                                        let _e295 = vec3<f32>(_e290.x, _e280.y, _e280.z);
                                        phi_1702_ = vec3<f32>(_e295.x, _e290.y, _e295.z);
                                    }
                                    let _e302 = phi_1702_;
                                    phi_538_ = (dot(normalize(_e302), _e144) < 0.9f);
                                }
                                let _e307 = phi_538_;
                                if _e307 {
                                    phi_1745_ = _e206;
                                    phi_1744_ = _e208;
                                    phi_1743_ = _e210;
                                    continue;
                                }
                                let _e311 = select(1f, 2f, ((_e212 == 0i) && (_e203 == 0i)));
                                let _e316 = global_5.member[((4i * _e81) + _e235)];
                                let _e318 = (_e311 * bitcast<f32>(_e316));
                                let _e323 = global_5.member[((3i * _e81) + _e235)];
                                phi_1745_ = (_e206 + _e311);
                                phi_1744_ = (_e208 + _e318);
                                phi_1743_ = (_e210 + ((vec3<f32>(f32((_e323 & 511u)), f32(((_e323 >> bitcast<u32>(9i)) & 511u)), f32(((_e323 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e323 >> bitcast<u32>(27i))) - 24i)))) * _e318));
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e347 = phi_1745_;
                                let _e349 = phi_1744_;
                                let _e351 = phi_1743_;
                                phi_1734_ = _e347;
                                phi_1727_ = _e349;
                                phi_1720_ = _e351;
                                phi_1700_ = (_e212 + 1i);
                            }
                        }
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e779 = local_15;
                        phi_1644_ = _e779;
                        let _e782 = local_16;
                        phi_1638_ = _e782;
                        let _e785 = local_17;
                        phi_1637_ = _e785;
                        phi_1636_ = (_e203 + 1i);
                    }
                }
                let _e357 = local;
                if (_e357 > 0.0001f) {
                    let _e360 = local_1;
                    let _e362 = local_2;
                    let _e364 = local_3;
                    let _e367 = local_4;
                    phi_1639_ = (_e367 / vec3<f32>(_e360, _e362, _e364));
                } else {
                    phi_1639_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e370 = phi_1639_;
                let _e371 = clamp(_e370, vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
                let _e376 = max(_e371.x, max(_e371.y, _e371.z));
                let _e381 = max(-16i, i32(floor(log2(max(_e376, 0.000000000000000000000000000001f)))));
                let _e385 = exp2(f32((_e381 + -8i)));
                phi_1641_ = (_e381 + 1i);
                phi_1640_ = _e385;
                if (i32(floor(((_e376 / _e385) + 0.5f))) == 512i) {
                    phi_1641_ = (_e381 + 2i);
                    phi_1640_ = (_e385 * 2f);
                }
                let _e394 = phi_1641_;
                let _e396 = phi_1640_;
                let _e402 = vec3<u32>(clamp(floor(((_e371 / vec3(_e396)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
                global_4.member[((4i * _e81) + _e76)] = (((_e402.x | (_e402.y << bitcast<u32>(9i))) | (_e402.z << bitcast<u32>(18i))) | (bitcast<u32>((_e394 + 15i)) << bitcast<u32>(27i)));
                let _e422 = local_5;
                if (_e422 > 0f) {
                    let _e425 = local_6;
                    let _e427 = local_7;
                    phi_1647_ = (_e425 / _e427);
                } else {
                    phi_1647_ = 0f;
                }
                let _e430 = phi_1647_;
                global_4.member[((5i * _e81) + _e76)] = pack2x16float(vec2<f32>(_e430, 0f));
            }
            phi_1651_ = 0f;
            phi_1650_ = vec3<f32>(0f, 0f, 0f);
            phi_1649_ = 0f;
            phi_1648_ = (_e193 / -2i);
            loop {
                let _e440 = phi_1651_;
                let _e442 = phi_1650_;
                let _e444 = phi_1649_;
                let _e446 = phi_1648_;
                local_8 = _e444;
                local_9 = _e444;
                local_10 = _e444;
                local_11 = _e444;
                local_12 = _e442;
                local_13 = _e440;
                local_14 = _e444;
                local_18 = _e440;
                local_19 = _e442;
                if (_e446 <= (_e193 / 2i)) {
                    if (_e446 == 0i) {
                        phi_1663_ = 0i;
                    } else {
                        if (_e446 > 0i) {
                            phi_1662_ = ((2i * _e446) - 1i);
                        } else {
                            phi_1662_ = ((2i * _e446) + 1i);
                        }
                        let _e455 = phi_1662_;
                        phi_1663_ = _e455;
                    }
                    let _e457 = phi_1663_;
                    let _e460 = (_e56 + (select(vec2<i32>(1i, 0i), vec2<i32>(0i, 1i), vec2(_e89)) * vec2(_e457)));
                    let _e462 = (_e460.x < 0i);
                    phi_680_ = _e462;
                    if !(_e462) {
                        phi_680_ = (_e460.y < 0i);
                    }
                    let _e467 = phi_680_;
                    phi_689_ = _e467;
                    if !(_e467) {
                        phi_689_ = (_e460.x >= _e60.x);
                    }
                    let _e471 = phi_689_;
                    phi_698_ = _e471;
                    if !(_e471) {
                        phi_698_ = (_e460.y >= _e60.y);
                    }
                    let _e477 = phi_698_;
                    if _e477 {
                        phi_1740_ = _e440;
                        phi_1738_ = _e442;
                        phi_1737_ = _e444;
                        continue;
                    }
                    let _e480 = ((_e460.y * _e74) + _e460.x);
                    let _e483 = global_1.member[_e480];
                    let _e484 = bitcast<f32>(_e483);
                    let _e485 = (_e484 <= 0f);
                    phi_729_ = _e485;
                    if !(_e485) {
                        let _e490 = (vec2<f32>((_e460 << bitcast<vec2<u32>>(_e149))) + vec2<f32>(0.5f, 0.5f));
                        phi_729_ = (abs(dot(_e144, (vec3<f32>(((_e484 * ((((_e490.x * _e157) * 2f) - 1f) + _e170)) * _e175), ((_e484 * ((1f - ((_e490.y * _e164) * 2f)) + _e179)) * _e184), -(_e484)) - _e187))) > _e189);
                    }
                    let _e512 = phi_729_;
                    phi_740_ = _e512;
                    if !(_e512) {
                        let _e517 = global_1.member[(_e81 + _e480)];
                        let _e518 = unpack2x16snorm(_e517);
                        let _e524 = ((1f - abs(_e518.x)) - abs(_e518.y));
                        let _e525 = vec3<f32>(_e518.x, _e518.y, _e524);
                        phi_1664_ = _e525;
                        if (_e524 < 0f) {
                            let _e535 = ((vec2<f32>(1f, 1f) - abs(_e525.yx)) * vec2<f32>(select(-1f, 1f, (_e518.x >= 0f)), select(-1f, 1f, (_e518.y >= 0f))));
                            let _e540 = vec3<f32>(_e535.x, _e525.y, _e525.z);
                            phi_1664_ = vec3<f32>(_e540.x, _e535.y, _e540.z);
                        }
                        let _e547 = phi_1664_;
                        phi_740_ = (dot(normalize(_e547), _e144) < 0.8f);
                    }
                    let _e552 = phi_740_;
                    if _e552 {
                        phi_1740_ = _e440;
                        phi_1738_ = _e442;
                        phi_1737_ = _e444;
                        continue;
                    }
                    let _e558 = exp((-2f * (f32((_e457 * _e457)) / (_e194 * _e194))));
                    if _e89 {
                        let _e562 = global_5.member[(_e81 + _e480)];
                        let _e587 = global_5.member[((2i * _e81) + _e480)];
                        phi_1741_ = (_e440 + (_e558 * bitcast<f32>(_e587)));
                        phi_1739_ = (_e442 + ((vec3<f32>(f32((_e562 & 511u)), f32(((_e562 >> bitcast<u32>(9i)) & 511u)), f32(((_e562 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e562 >> bitcast<u32>(27i))) - 24i)))) * _e558));
                    } else {
                        let _e595 = global_5.member[((4i * _e81) + _e480)];
                        let _e597 = (_e558 * bitcast<f32>(_e595));
                        let _e602 = global_5.member[((3i * _e81) + _e480)];
                        phi_1741_ = (_e440 + _e597);
                        phi_1739_ = (_e442 + ((vec3<f32>(f32((_e602 & 511u)), f32(((_e602 >> bitcast<u32>(9i)) & 511u)), f32(((_e602 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e602 >> bitcast<u32>(27i))) - 24i)))) * _e597));
                    }
                    let _e625 = phi_1741_;
                    let _e627 = phi_1739_;
                    phi_1740_ = _e625;
                    phi_1738_ = _e627;
                    phi_1737_ = (_e444 + _e558);
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e630 = phi_1740_;
                    let _e632 = phi_1738_;
                    let _e634 = phi_1737_;
                    phi_1651_ = _e630;
                    phi_1650_ = _e632;
                    phi_1649_ = _e634;
                    phi_1648_ = (_e446 + 1i);
                }
            }
            let _e637 = local_8;
            let _e838 = local_18;
            phi_1656_ = _e838;
            let _e841 = local_19;
            phi_1652_ = _e841;
            if (_e637 > 0f) {
                let _e640 = local_9;
                let _e642 = local_10;
                let _e644 = local_11;
                let _e647 = local_12;
                let _e650 = local_13;
                let _e652 = local_14;
                phi_1656_ = (_e650 / _e652);
                phi_1652_ = (_e647 / vec3<f32>(_e640, _e642, _e644));
            }
            let _e655 = phi_1656_;
            let _e657 = phi_1652_;
            if _e89 {
                let _e662 = global_4.member[((5i * _e81) + _e76)];
                if (_e655 > 0.0001f) {
                    phi_1657_ = (_e657 / vec3(_e655));
                } else {
                    phi_1657_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e671 = phi_1657_;
                let _e672 = clamp(_e671, vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
                let _e677 = max(_e672.x, max(_e672.y, _e672.z));
                let _e682 = max(-16i, i32(floor(log2(max(_e677, 0.000000000000000000000000000001f)))));
                let _e686 = exp2(f32((_e682 + -8i)));
                phi_1659_ = (_e682 + 1i);
                phi_1658_ = _e686;
                if (i32(floor(((_e677 / _e686) + 0.5f))) == 512i) {
                    phi_1659_ = (_e682 + 2i);
                    phi_1658_ = (_e686 * 2f);
                }
                let _e695 = phi_1659_;
                let _e697 = phi_1658_;
                let _e703 = vec3<u32>(clamp(floor(((_e672 / vec3(_e697)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
                global_4.member[((6i * _e81) + _e76)] = (((_e703.x | (_e703.y << bitcast<u32>(9i))) | (_e703.z << bitcast<u32>(18i))) | (bitcast<u32>((_e695 + 15i)) << bitcast<u32>(27i)));
                global_4.member[((5i * _e81) + _e76)] = pack2x16float(vec2<f32>(unpack2x16float(_e662).x, _e655));
            } else {
                let _e722 = clamp(_e657, vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
                let _e727 = max(_e722.x, max(_e722.y, _e722.z));
                let _e732 = max(-16i, i32(floor(log2(max(_e727, 0.000000000000000000000000000001f)))));
                let _e736 = exp2(f32((_e732 + -8i)));
                phi_1654_ = (_e732 + 1i);
                phi_1653_ = _e736;
                if (i32(floor(((_e727 / _e736) + 0.5f))) == 512i) {
                    phi_1654_ = (_e732 + 2i);
                    phi_1653_ = (_e736 * 2f);
                }
                let _e745 = phi_1654_;
                let _e747 = phi_1653_;
                let _e753 = vec3<u32>(clamp(floor(((_e722 / vec3(_e747)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
                global_5.member[_e110] = (((_e753.x | (_e753.y << bitcast<u32>(9i))) | (_e753.z << bitcast<u32>(18i))) | (bitcast<u32>((_e745 + 15i)) << bitcast<u32>(27i)));
                global_5.member[((2i * _e81) + _e76)] = bitcast<u32>(_e655);
            }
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
