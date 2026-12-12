// Generated from screen_space_denoise.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 9872800f60339a49
// glsl-fnv1a64: a7df397a52c0b7c4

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

struct type_15 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_8;
@group(2) @binding(24) 
var<storage> global_1: type_15;
var<private> global_2: vec3<u32>;
@group(2) @binding(27) 
var<storage, read_write> global_3: type_15;
@group(2) @binding(25) 
var<storage> global_4: type_15;
@group(2) @binding(26) 
var<storage> global_5: type_15;

fn function_() {
    var phi_463_: bool;
    var phi_1648_: vec3<f32>;
    var phi_1676_: vec3<f32>;
    var phi_1673_: f32;
    var phi_1665_: vec3<f32>;
    var phi_1657_: f32;
    var phi_1649_: i32;
    var phi_1705_: bool;
    var phi_1711_: vec3<f32>;
    var phi_1710_: f32;
    var phi_1709_: f32;
    var phi_1708_: vec3<f32>;
    var phi_1707_: f32;
    var phi_1706_: i32;
    var phi_1758_: vec3<f32>;
    var phi_1751_: f32;
    var phi_1743_: f32;
    var phi_1737_: vec3<f32>;
    var phi_1731_: f32;
    var phi_1713_: i32;
    var phi_630_: bool;
    var phi_639_: bool;
    var phi_648_: bool;
    var phi_679_: bool;
    var phi_1715_: vec3<f32>;
    var phi_1744_: vec3<f32>;
    var phi_1846_: vec3<f32>;
    var phi_1844_: f32;
    var phi_1841_: f32;
    var phi_1838_: vec3<f32>;
    var phi_1845_: vec3<f32>;
    var phi_1843_: f32;
    var phi_1840_: f32;
    var phi_1837_: vec3<f32>;
    var phi_1834_: f32;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: vec3<f32>;
    var local_4: vec3<f32>;
    var phi_1712_: vec3<f32>;
    var local_5: f32;
    var local_6: f32;
    var local_7: f32;
    var local_8: vec3<f32>;
    var local_9: f32;
    var local_10: f32;
    var phi_1830_: vec3<f32>;
    var phi_1816_: f32;
    var phi_1802_: vec3<f32>;
    var phi_1788_: f32;
    var phi_1818_: vec3<f32>;
    var phi_1804_: f32;
    var phi_1790_: vec3<f32>;
    var phi_1776_: f32;
    var phi_820_: bool;
    var phi_1650_: vec3<f32>;
    var phi_857_: bool;
    var phi_863_: bool;
    var phi_871_: bool;
    var phi_879_: bool;
    var local_11: f32;
    var phi_1690_: f32;
    var local_12: vec3<f32>;
    var local_13: f32;
    var phi_1704_: f32;
    var phi_1696_: vec3<f32>;
    var phi_1703_: f32;
    var phi_1695_: vec3<f32>;
    var phi_1688_: f32;
    var phi_1702_: f32;
    var phi_1694_: vec3<f32>;
    var phi_1687_: f32;
    var phi_1701_: f32;
    var phi_1693_: vec3<f32>;
    var phi_1686_: f32;
    var local_14: vec3<f32>;
    var phi_1691_: vec2<f32>;
    var phi_1698_: i32;
    var phi_1697_: f32;
    var local_15: vec3<f32>;
    var local_16: f32;
    var local_17: f32;
    var local_18: vec3<f32>;
    var local_19: f32;
    var local_20: f32;
    var local_21: f32;
    var local_22: vec3<f32>;
    var local_23: f32;
    var local_24: vec3<f32>;
    var local_25: f32;
    var local_26: f32;
    var local_27: vec3<f32>;
    var local_28: f32;
    var local_29: f32;
    var local_30: vec3<f32>;
    var local_31: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e66 = global_2;
            let _e68 = bitcast<vec2<i32>>(_e66.xy);
            let _e70 = global.member_4;
            let _e72 = vec2<i32>(_e70.xy);
            let _e75 = (_e68.x >= _e72.x);
            phi_463_ = _e75;
            if !(_e75) {
                phi_463_ = (_e68.y >= _e72.y);
            }
            let _e81 = phi_463_;
            if _e81 {
                break;
            }
            let _e85 = global.member_4[0u];
            let _e86 = i32(_e85);
            let _e88 = ((_e68.y * _e86) + _e68.x);
            let _e91 = global.member_4[1u];
            let _e93 = (_e86 * i32(_e91));
            let _e96 = global_1.member[_e88];
            let _e97 = bitcast<f32>(_e96);
            if (_e97 <= 0f) {
                global_3.member[_e88] = 2130706687u;
                global_3.member[(_e93 + _e88)] = 0u;
                global_3.member[((2i * _e93) + _e88)] = 0u;
                global_3.member[((3i * _e93) + _e88)] = 1065353216u;
                break;
            }
            let _e114 = global.member_4[2u];
            let _e115 = i32(_e114);
            let _e116 = vec2(_e115);
            let _e120 = (vec2<f32>((_e68 << bitcast<vec2<u32>>(_e116))) + vec2<f32>(0.5f, 0.5f));
            let _e124 = global.member_3[2u];
            let _e131 = global.member_3[3u];
            let _e137 = global.member_7[2u];
            let _e142 = global.member_7[0u];
            let _e143 = ((_e97 * ((((_e120.x * _e124) * 2f) - 1f) + _e137)) * _e142);
            let _e146 = global.member_7[3u];
            let _e151 = global.member_7[1u];
            let _e152 = ((_e97 * ((1f - ((_e120.y * _e131) * 2f)) + _e146)) * _e151);
            let _e153 = -(_e97);
            let _e154 = vec3<f32>(_e143, _e152, _e153);
            let _e155 = (_e93 + _e88);
            let _e158 = global_1.member[_e155];
            let _e159 = unpack2x16snorm(_e158);
            let _e165 = ((1f - abs(_e159.x)) - abs(_e159.y));
            let _e166 = vec3<f32>(_e159.x, _e159.y, _e165);
            phi_1648_ = _e166;
            if (_e165 < 0f) {
                let _e176 = ((vec2<f32>(1f, 1f) - abs(_e166.yx)) * vec2<f32>(select(-1f, 1f, (_e159.x >= 0f)), select(-1f, 1f, (_e159.y >= 0f))));
                let _e181 = vec3<f32>(_e176.x, _e166.y, _e166.z);
                phi_1648_ = vec3<f32>(_e181.x, _e176.y, _e181.z);
            }
            let _e188 = phi_1648_;
            let _e189 = normalize(_e188);
            let _e191 = global.member_1;
            let _e193 = (_e191 * vec4<f32>(_e143, _e152, _e153, 1f));
            let _e194 = _e193.xyz;
            let _e196 = global.member_5;
            let _e202 = global.member_13[0u];
            let _e203 = (_e202 > 0.5f);
            let _e206 = global.member_13[1u];
            let _e207 = (_e206 > 0.5f);
            phi_1676_ = _e189;
            phi_1673_ = 1f;
            phi_1665_ = vec3<f32>(0f, 0f, 0f);
            phi_1657_ = 1f;
            phi_1649_ = 0i;
            loop {
                let _e211 = phi_1676_;
                let _e213 = phi_1673_;
                let _e215 = phi_1665_;
                let _e217 = phi_1657_;
                let _e219 = phi_1649_;
                local_11 = _e217;
                local_20 = _e217;
                local_12 = _e215;
                local_13 = _e213;
                local_21 = _e213;
                local_22 = _e215;
                local_23 = _e213;
                local_24 = _e215;
                local_25 = _e217;
                local_26 = _e213;
                local_27 = _e215;
                local_28 = _e217;
                local_29 = _e213;
                local_30 = _e215;
                local_31 = _e217;
                local_14 = _e211;
                if (_e219 < 2i) {
                    let _e221 = (_e219 == 0i);
                    if _e221 {
                        phi_1705_ = !(_e203);
                    } else {
                        phi_1705_ = !(_e207);
                    }
                    let _e225 = phi_1705_;
                    if _e225 {
                        phi_1818_ = _e211;
                        phi_1804_ = _e213;
                        phi_1790_ = _e215;
                        phi_1776_ = _e217;
                        continue;
                    }
                    let _e226 = select(2i, 1i, _e221);
                    let _e227 = -(_e226);
                    phi_1711_ = vec3<f32>(0f, 0f, 0f);
                    phi_1710_ = 0f;
                    phi_1709_ = 0f;
                    phi_1708_ = vec3<f32>(0f, 0f, 0f);
                    phi_1707_ = 0f;
                    phi_1706_ = _e227;
                    loop {
                        let _e229 = phi_1711_;
                        let _e231 = phi_1710_;
                        let _e233 = phi_1709_;
                        let _e235 = phi_1708_;
                        let _e237 = phi_1707_;
                        let _e239 = phi_1706_;
                        local = _e237;
                        local_1 = _e231;
                        local_2 = _e237;
                        local_3 = _e229;
                        local_4 = _e229;
                        local_5 = _e237;
                        local_6 = _e237;
                        local_7 = _e237;
                        local_8 = _e235;
                        local_9 = _e233;
                        local_10 = _e237;
                        if (_e239 <= _e226) {
                            phi_1758_ = _e229;
                            phi_1751_ = _e231;
                            phi_1743_ = _e233;
                            phi_1737_ = _e235;
                            phi_1731_ = _e237;
                            phi_1713_ = _e227;
                            loop {
                                let _e242 = phi_1758_;
                                let _e244 = phi_1751_;
                                let _e246 = phi_1743_;
                                let _e248 = phi_1737_;
                                let _e250 = phi_1731_;
                                let _e252 = phi_1713_;
                                local_15 = _e242;
                                local_16 = _e244;
                                local_17 = _e246;
                                local_18 = _e248;
                                local_19 = _e250;
                                if (_e252 <= _e226) {
                                    let _e257 = (_e68 + (vec2<i32>(_e252, _e239) * vec2(_e226)));
                                    let _e259 = (_e257.x < 0i);
                                    phi_630_ = _e259;
                                    if !(_e259) {
                                        phi_630_ = (_e257.y < 0i);
                                    }
                                    let _e264 = phi_630_;
                                    phi_639_ = _e264;
                                    if !(_e264) {
                                        phi_639_ = (_e257.x >= _e72.x);
                                    }
                                    let _e268 = phi_639_;
                                    phi_648_ = _e268;
                                    if !(_e268) {
                                        phi_648_ = (_e257.y >= _e72.y);
                                    }
                                    let _e274 = phi_648_;
                                    if _e274 {
                                        phi_1845_ = _e242;
                                        phi_1843_ = _e244;
                                        phi_1840_ = _e246;
                                        phi_1837_ = _e248;
                                        phi_1834_ = _e250;
                                        continue;
                                    }
                                    let _e277 = ((_e257.y * _e86) + _e257.x);
                                    let _e280 = global_1.member[_e277];
                                    let _e281 = bitcast<f32>(_e280);
                                    let _e282 = (_e281 <= 0f);
                                    phi_679_ = _e282;
                                    if !(_e282) {
                                        let _e287 = (vec2<f32>((_e257 << bitcast<vec2<u32>>(_e116))) + vec2<f32>(0.5f, 0.5f));
                                        phi_679_ = (abs(dot(_e189, (vec3<f32>(((_e281 * ((((_e287.x * _e124) * 2f) - 1f) + _e137)) * _e142), ((_e281 * ((1f - ((_e287.y * _e131) * 2f)) + _e146)) * _e151), -(_e281)) - _e154))) > ((0.02f * _e97) + 0.01f));
                                    }
                                    let _e309 = phi_679_;
                                    if _e309 {
                                        phi_1845_ = _e242;
                                        phi_1843_ = _e244;
                                        phi_1840_ = _e246;
                                        phi_1837_ = _e248;
                                        phi_1834_ = _e250;
                                        continue;
                                    }
                                    let _e310 = (_e93 + _e277);
                                    let _e313 = global_1.member[_e310];
                                    let _e314 = unpack2x16snorm(_e313);
                                    let _e320 = ((1f - abs(_e314.x)) - abs(_e314.y));
                                    let _e321 = vec3<f32>(_e314.x, _e314.y, _e320);
                                    phi_1715_ = _e321;
                                    if (_e320 < 0f) {
                                        let _e331 = ((vec2<f32>(1f, 1f) - abs(_e321.yx)) * vec2<f32>(select(-1f, 1f, (_e314.x >= 0f)), select(-1f, 1f, (_e314.y >= 0f))));
                                        let _e336 = vec3<f32>(_e331.x, _e321.y, _e321.z);
                                        phi_1715_ = vec3<f32>(_e336.x, _e331.y, _e336.z);
                                    }
                                    let _e343 = phi_1715_;
                                    let _e346 = max(dot(normalize(_e343), _e189), 0f);
                                    let _e347 = (_e346 * _e346);
                                    let _e348 = (_e347 * _e347);
                                    let _e357 = ((exp((select(-0.25f, -0.5f, _e221) * f32(((_e252 * _e252) + (_e239 * _e239))))) * _e348) * _e348);
                                    if (_e357 <= 0.0001f) {
                                        phi_1845_ = _e242;
                                        phi_1843_ = _e244;
                                        phi_1840_ = _e246;
                                        phi_1837_ = _e248;
                                        phi_1834_ = _e250;
                                        continue;
                                    }
                                    if _e221 {
                                        let _e362 = global_4.member[_e277];
                                        let _e373 = (((vec2<f32>(f32(((_e362 >> bitcast<u32>(8i)) & 4095u)), f32((_e362 >> bitcast<u32>(20i)))) * vec2<f32>(0.00024420026f, 0.00024420026f)) * 2f) - vec2<f32>(1f, 1f));
                                        let _e379 = ((1f - abs(_e373.x)) - abs(_e373.y));
                                        let _e380 = vec3<f32>(_e373.x, _e373.y, _e379);
                                        phi_1744_ = _e380;
                                        if (_e379 < 0f) {
                                            let _e390 = ((vec2<f32>(1f, 1f) - abs(_e380.yx)) * vec2<f32>(select(-1f, 1f, (_e373.x >= 0f)), select(-1f, 1f, (_e373.y >= 0f))));
                                            let _e395 = vec3<f32>(_e390.x, _e380.y, _e380.z);
                                            phi_1744_ = vec3<f32>(_e395.x, _e390.y, _e395.z);
                                        }
                                        let _e402 = phi_1744_;
                                        phi_1846_ = (_e242 + (normalize(_e402) * _e357));
                                        phi_1844_ = (_e244 + (_e357 * (f32((_e362 & 255u)) * 0.003921569f)));
                                        phi_1841_ = _e246;
                                        phi_1838_ = _e248;
                                    } else {
                                        let _e413 = global_4.member[_e310];
                                        let _e438 = global_4.member[((2i * _e93) + _e277)];
                                        phi_1846_ = _e242;
                                        phi_1844_ = _e244;
                                        phi_1841_ = (_e246 + (_e357 * bitcast<f32>(_e438)));
                                        phi_1838_ = (_e248 + ((vec3<f32>(f32((_e413 & 511u)), f32(((_e413 >> bitcast<u32>(9i)) & 511u)), f32(((_e413 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e413 >> bitcast<u32>(27i))) - 24i)))) * _e357));
                                    }
                                    let _e443 = phi_1846_;
                                    let _e445 = phi_1844_;
                                    let _e447 = phi_1841_;
                                    let _e449 = phi_1838_;
                                    phi_1845_ = _e443;
                                    phi_1843_ = _e445;
                                    phi_1840_ = _e447;
                                    phi_1837_ = _e449;
                                    phi_1834_ = (_e250 + _e357);
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e451 = phi_1845_;
                                    let _e453 = phi_1843_;
                                    let _e455 = phi_1840_;
                                    let _e457 = phi_1837_;
                                    let _e459 = phi_1834_;
                                    phi_1758_ = _e451;
                                    phi_1751_ = _e453;
                                    phi_1743_ = _e455;
                                    phi_1737_ = _e457;
                                    phi_1731_ = _e459;
                                    phi_1713_ = (_e252 + 1i);
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e790 = local_15;
                            phi_1711_ = _e790;
                            let _e793 = local_16;
                            phi_1710_ = _e793;
                            let _e796 = local_17;
                            phi_1709_ = _e796;
                            let _e799 = local_18;
                            phi_1708_ = _e799;
                            let _e802 = local_19;
                            phi_1707_ = _e802;
                            phi_1706_ = (_e239 + 1i);
                        }
                    }
                    let _e463 = local;
                    if (_e463 <= 0f) {
                        phi_1818_ = _e211;
                        phi_1804_ = _e213;
                        phi_1790_ = _e215;
                        phi_1776_ = _e217;
                        continue;
                    }
                    if _e221 {
                        let _e466 = local_1;
                        let _e468 = local_2;
                        let _e471 = local_3;
                        let _e472 = length(_e471);
                        if (_e472 > 0.00001f) {
                            let _e476 = local_4;
                            phi_1712_ = (_e476 / vec3(_e472));
                        } else {
                            phi_1712_ = _e189;
                        }
                        let _e479 = phi_1712_;
                        phi_1830_ = _e479;
                        phi_1816_ = _e213;
                        phi_1802_ = _e215;
                        phi_1788_ = (_e466 / _e468);
                    } else {
                        let _e481 = local_5;
                        let _e483 = local_6;
                        let _e485 = local_7;
                        let _e488 = local_8;
                        let _e491 = local_9;
                        let _e493 = local_10;
                        phi_1830_ = _e211;
                        phi_1816_ = (_e491 / _e493);
                        phi_1802_ = (_e488 / vec3<f32>(_e481, _e483, _e485));
                        phi_1788_ = _e217;
                    }
                    let _e496 = phi_1830_;
                    let _e498 = phi_1816_;
                    let _e500 = phi_1802_;
                    let _e502 = phi_1788_;
                    phi_1818_ = _e496;
                    phi_1804_ = _e498;
                    phi_1790_ = _e500;
                    phi_1776_ = _e502;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e504 = phi_1818_;
                    let _e506 = phi_1804_;
                    let _e508 = phi_1790_;
                    let _e510 = phi_1776_;
                    phi_1676_ = _e504;
                    phi_1673_ = _e506;
                    phi_1665_ = _e508;
                    phi_1657_ = _e510;
                    phi_1649_ = (_e219 + 1i);
                }
            }
            let _e514 = global.member_6[3u];
            let _e515 = (_e514 > 0.5f);
            phi_820_ = _e515;
            if _e515 {
                phi_820_ = (_e203 || _e207);
            }
            let _e518 = phi_820_;
            let _e883 = local_29;
            phi_1701_ = _e883;
            let _e886 = local_30;
            phi_1693_ = _e886;
            let _e889 = local_31;
            phi_1686_ = _e889;
            if _e518 {
                switch bitcast<i32>(0u) {
                    default: {
                        let _e521 = global.member_2;
                        let _e526 = (_e521 * vec4<f32>(_e193.x, _e193.y, _e193.z, 1f));
                        if (_e526.w <= 0.0001f) {
                            phi_1650_ = vec3<f32>(0f, 0f, 0f);
                            break;
                        }
                        phi_1650_ = vec3<f32>((((_e526.x / _e526.w) * 0.5f) + 0.5f), (0.5f - ((_e526.y / _e526.w) * 0.5f)), 1f);
                        break;
                    }
                }
                let _e539 = phi_1650_;
                let _e542 = global.member_3;
                let _e548 = f32((1i << bitcast<u32>(_e115)));
                let _e553 = vec2<i32>(floor(((((_e539.xy * _e542.xy) - vec2<f32>(0.5f, 0.5f)) / vec2(_e548)) + vec2<f32>(0.5f, 0.5f))));
                let _e555 = (_e539.z > 0.5f);
                phi_857_ = _e555;
                if _e555 {
                    phi_857_ = (_e553.x >= 0i);
                }
                let _e559 = phi_857_;
                phi_863_ = _e559;
                if _e559 {
                    phi_863_ = (_e553.y >= 0i);
                }
                let _e563 = phi_863_;
                phi_871_ = _e563;
                if _e563 {
                    phi_871_ = (_e553.x < _e72.x);
                }
                let _e567 = phi_871_;
                phi_879_ = _e567;
                if _e567 {
                    phi_879_ = (_e553.y < _e72.y);
                }
                let _e572 = phi_879_;
                let _e874 = local_26;
                phi_1702_ = _e874;
                let _e877 = local_27;
                phi_1694_ = _e877;
                let _e880 = local_28;
                phi_1687_ = _e880;
                if _e572 {
                    let _e576 = ((_e553.y * _e86) + _e553.x);
                    let _e579 = global_5.member[_e576];
                    let _e581 = global.member_6;
                    let _e584 = length((_e194 - _e581.xyz));
                    let _e589 = global.member[1][1u];
                    let _e592 = global.member_3[1u];
                    let _e865 = local_23;
                    phi_1703_ = _e865;
                    let _e868 = local_24;
                    phi_1695_ = _e868;
                    let _e871 = local_25;
                    phi_1688_ = _e871;
                    if (abs((bitcast<f32>((_e579 & 4294967040u)) - _e584)) < (((0.01f * _e584) + 0.01f) + ((((2f * _e97) / (_e589 * _e592)) * _e548) / max(abs(dot(_e189, normalize(-(_e154)))), 0.15f)))) {
                        let _e854 = local_20;
                        phi_1690_ = _e854;
                        if _e203 {
                            let _e614 = local_11;
                            phi_1690_ = mix((f32((_e579 & 255u)) * 0.003921569f), _e614, 0.15f);
                        }
                        let _e617 = phi_1690_;
                        let _e859 = local_21;
                        phi_1704_ = _e859;
                        let _e862 = local_22;
                        phi_1696_ = _e862;
                        if _e207 {
                            let _e622 = global_5.member[((2i * _e93) + _e576)];
                            let _e642 = local_12;
                            let _e648 = global_5.member[((3i * _e93) + _e576)];
                            let _e651 = local_13;
                            phi_1704_ = mix(bitcast<f32>(_e648), _e651, 0.1f);
                            phi_1696_ = mix((vec3<f32>(f32((_e622 & 511u)), f32(((_e622 >> bitcast<u32>(9i)) & 511u)), f32(((_e622 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e622 >> bitcast<u32>(27i))) - 24i)))), _e642, vec3<f32>(0.1f, 0.1f, 0.1f));
                        }
                        let _e654 = phi_1704_;
                        let _e656 = phi_1696_;
                        phi_1703_ = _e654;
                        phi_1695_ = _e656;
                        phi_1688_ = _e617;
                    }
                    let _e658 = phi_1703_;
                    let _e660 = phi_1695_;
                    let _e662 = phi_1688_;
                    phi_1702_ = _e658;
                    phi_1694_ = _e660;
                    phi_1687_ = _e662;
                }
                let _e664 = phi_1702_;
                let _e666 = phi_1694_;
                let _e668 = phi_1687_;
                phi_1701_ = _e664;
                phi_1693_ = _e666;
                phi_1686_ = _e668;
            }
            let _e670 = phi_1701_;
            let _e672 = phi_1693_;
            let _e674 = phi_1686_;
            let _e683 = local_14;
            let _e685 = normalize((mat3x3<f32>(_e191[0].xyz, _e191[1].xyz, _e191[2].xyz) * _e683));
            global_3.member[_e88] = ((bitcast<u32>(length((_e194 - _e196.xyz))) & 4294967040u) | u32(((clamp(_e674, 0f, 1f) * 255f) + 0.5f)));
            let _e704 = (_e685 / vec3(((abs(_e685.x) + abs(_e685.y)) + abs(_e685.z))));
            phi_1691_ = _e704.xy;
            if (_e704.z < 0f) {
                phi_1691_ = ((vec2<f32>(1f, 1f) - abs(_e704.yx)) * vec2<f32>(select(-1f, 1f, (_e704.x >= 0f)), select(-1f, 1f, (_e704.y >= 0f))));
            }
            let _e720 = phi_1691_;
            global_3.member[_e155] = pack2x16snorm(_e720);
            let _e726 = clamp(_e672, vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
            let _e731 = max(_e726.x, max(_e726.y, _e726.z));
            let _e736 = max(-16i, i32(floor(log2(max(_e731, 0.000000000000000000000000000001f)))));
            let _e740 = exp2(f32((_e736 + -8i)));
            phi_1698_ = (_e736 + 1i);
            phi_1697_ = _e740;
            if (i32(floor(((_e731 / _e740) + 0.5f))) == 512i) {
                phi_1698_ = (_e736 + 2i);
                phi_1697_ = (_e740 * 2f);
            }
            let _e749 = phi_1698_;
            let _e751 = phi_1697_;
            let _e757 = vec3<u32>(clamp(floor(((_e726 / vec3(_e751)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
            global_3.member[((2i * _e93) + _e88)] = (((_e757.x | (_e757.y << bitcast<u32>(9i))) | (_e757.z << bitcast<u32>(18i))) | (bitcast<u32>((_e749 + 15i)) << bitcast<u32>(27i)));
            global_3.member[((3i * _e93) + _e88)] = bitcast<u32>(clamp(_e670, 0f, 1f));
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
