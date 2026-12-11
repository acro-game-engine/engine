// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d82a6e2219110e7b
// glsl-fnv1a64: ac9cff7b81f9cc3b

diagnostic(off, derivative_uniformity);

struct type_18 {
    member: array<vec4<f32>>,
}

struct type_28 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
    member_3: mat4x4<f32>,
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
    member_14: array<mat4x4<f32>, 4>,
    member_15: array<mat4x4<f32>, 8>,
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
    member_26: array<vec4<f32>, 8>,
    member_27: array<vec4<f32>, 4>,
    member_28: array<vec4<f32>, 4>,
    member_29: vec4<f32>,
    member_30: mat4x4<f32>,
    member_31: vec4<f32>,
    member_32: vec4<f32>,
    member_33: vec4<f32>,
    member_34: vec4<f32>,
    member_35: mat4x4<f32>,
    member_36: vec4<f32>,
    member_37: vec4<f32>,
}

struct type_43 {
    member: array<u32>,
}

struct type_47 {
    member: array<f32>,
}

struct type_56 {
    member: array<vec4<f32>, 1024>,
}

struct type_60 {
    member: array<vec4<u32>, 1024>,
}

struct type_64 {
    member: vec4<f32>,
}

struct type_67 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(24) 
var<storage> global: type_18;
@group(2) @binding(10) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(13) 
var global_3: texture_2d<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(11) 
var global_5: texture_2d<f32>;
@group(0) @binding(0) 
var<uniform> global_6: type_28;
@group(1) @binding(1) 
var global_7: sampler_comparison;
@group(1) @binding(0) 
var global_8: texture_depth_2d;
var<private> global_9: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_10: type_43;
@group(2) @binding(27) 
var<storage> global_11: type_47;
var<private> global_12: vec3<f32>;
var<private> global_13: bool;
var<private> global_14: vec3<f32>;
@group(2) @binding(14) 
var global_15: texture_2d<f32>;
@group(2) @binding(15) 
var global_16: texture_2d<f32>;
@group(2) @binding(23) 
var global_17: sampler;
@group(2) @binding(3) 
var<uniform> global_18: type_56;
@group(2) @binding(4) 
var<uniform> global_19: type_56;
@group(2) @binding(5) 
var<uniform> global_20: type_56;
@group(2) @binding(6) 
var<uniform> global_21: type_60;
@group(2) @binding(7) 
var<uniform> global_22: type_60;
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec2<f32>;
var<private> global_25: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_26: type_64;
var<private> global_27: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_28: type_67;
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec2<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec4<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<f32, 9>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec3<f32>, 6>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<f32, 9>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 4>;
    var local_21: array<vec3<f32>, 4>;
    var local_22: array<f32, 4>;
    var local_23: vec4<f32>;
    var local_24: vec4<f32>;
    var phi_10814_: vec4<f32>;
    var phi_10826_: f32;
    var phi_10823_: vec3<f32>;
    var phi_10819_: vec3<f32>;
    var phi_10815_: i32;
    var phi_10816_: f32;
    var phi_10820_: vec3<f32>;
    var phi_11883_: f32;
    var phi_11882_: vec3<f32>;
    var phi_11880_: vec3<f32>;
    var local_25: f32;
    var local_26: f32;
    var phi_10830_: f32;
    var local_27: vec3<f32>;
    var local_28: vec3<f32>;
    var phi_10836_: vec3<f32>;
    var phi_3326_: bool;
    var phi_10839_: vec3<f32>;
    var phi_4684_: bool;
    var phi_4691_: bool;
    var phi_4698_: bool;
    var phi_10843_: i32;
    var phi_10844_: f32;
    var phi_10851_: vec2<f32>;
    var phi_10850_: i32;
    var local_29: vec2<f32>;
    var phi_10852_: vec2<f32>;
    var phi_10860_: vec3<f32>;
    var phi_10861_: vec3<f32>;
    var phi_10876_: vec3<f32>;
    var phi_10873_: vec3<f32>;
    var phi_11218_: f32;
    var phi_11158_: f32;
    var phi_11094_: f32;
    var phi_10875_: vec3<f32>;
    var phi_10872_: vec3<f32>;
    var phi_10877_: f32;
    var phi_3388_: bool;
    var phi_10989_: vec3<f32>;
    var phi_10880_: i32;
    var phi_5737_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_10882_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_5927_: bool;
    var phi_5934_: bool;
    var phi_5941_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_10899_: vec2<f32>;
    var phi_10897_: f32;
    var phi_10896_: f32;
    var phi_10895_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_10887_: f32;
    var phi_10884_: i32;
    var phi_10893_: f32;
    var phi_10890_: i32;
    var local_40: f32;
    var phi_10894_: f32;
    var phi_10898_: f32;
    var phi_10900_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_10911_: f32;
    var phi_6413_: bool;
    var phi_6420_: bool;
    var phi_6427_: bool;
    var local_45: f32;
    var phi_10929_: vec2<f32>;
    var phi_10927_: f32;
    var phi_10926_: f32;
    var phi_10925_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_10917_: f32;
    var phi_10914_: i32;
    var phi_10923_: f32;
    var phi_10920_: i32;
    var local_48: f32;
    var phi_10924_: f32;
    var phi_10928_: f32;
    var phi_10930_: f32;
    var phi_10956_: f32;
    var phi_10953_: vec3<f32>;
    var phi_10955_: f32;
    var phi_10952_: vec3<f32>;
    var phi_10958_: vec3<f32>;
    var phi_10957_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_11018_: f32;
    var phi_11017_: f32;
    var phi_11016_: f32;
    var phi_11015_: i32;
    var phi_11025_: f32;
    var phi_11033_: f32;
    var phi_11029_: f32;
    var phi_11024_: f32;
    var phi_11020_: i32;
    var phi_11886_: f32;
    var phi_6916_: bool;
    var phi_6924_: bool;
    var local_51: f32;
    var phi_11890_: f32;
    var phi_11898_: f32;
    var phi_11897_: f32;
    var phi_11895_: f32;
    var phi_11887_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_11019_: f32;
    var phi_11038_: f32;
    var phi_11301_: f32;
    var phi_11300_: f32;
    var phi_11088_: vec3<f32>;
    var phi_11391_: f32;
    var phi_11570_: vec3<f32>;
    var phi_11569_: i32;
    var local_56: vec3<f32>;
    var phi_11571_: vec3<f32>;
    var phi_11581_: vec3<f32>;
    var phi_11578_: u32;
    var phi_7411_: bool;
    var phi_7418_: bool;
    var phi_7425_: bool;
    var phi_7432_: bool;
    var phi_11770_: vec2<f32>;
    var phi_11768_: f32;
    var phi_11767_: f32;
    var phi_11766_: i32;
    var local_57: f32;
    var local_58: f32;
    var phi_11758_: f32;
    var phi_11755_: i32;
    var phi_11764_: f32;
    var phi_11761_: i32;
    var local_59: f32;
    var phi_11765_: f32;
    var phi_11769_: f32;
    var phi_7504_: bool;
    var phi_11738_: i32;
    var phi_11737_: i32;
    var phi_11735_: f32;
    var phi_11754_: vec2<f32>;
    var phi_11752_: f32;
    var phi_11751_: f32;
    var phi_11750_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_11742_: f32;
    var phi_11739_: i32;
    var phi_11748_: f32;
    var phi_11745_: i32;
    var local_62: f32;
    var phi_11749_: f32;
    var phi_11753_: f32;
    var phi_11771_: f32;
    var phi_11837_: vec3<f32>;
    var phi_11580_: vec3<f32>;
    var phi_11277_: f32;
    var phi_11276_: f32;
    var phi_11275_: vec3<f32>;
    var phi_11291_: vec3<f32>;
    var phi_11290_: vec3<f32>;
    var phi_11295_: f32;
    var phi_11294_: f32;
    var phi_11405_: vec3<f32>;
    var phi_11313_: vec3<f32>;
    var phi_11312_: i32;
    var local_63: vec3<f32>;
    var phi_11316_: i32;
    var phi_11317_: i32;
    var phi_11323_: i32;
    var phi_11324_: i32;
    var phi_11367_: vec3<f32>;
    var phi_11355_: vec2<f32>;
    var phi_11331_: vec3<f32>;
    var phi_3841_: bool;
    var phi_11351_: f32;
    var phi_11350_: vec3<f32>;
    var phi_11349_: i32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var phi_11352_: vec3<f32>;
    var phi_11376_: vec3<f32>;
    var phi_11527_: vec3<f32>;
    var phi_11408_: u32;
    var phi_9455_: bool;
    var phi_9462_: bool;
    var phi_9469_: bool;
    var phi_9476_: bool;
    var phi_11444_: vec2<f32>;
    var phi_11442_: f32;
    var phi_11441_: f32;
    var phi_11440_: i32;
    var local_66: f32;
    var local_67: f32;
    var phi_11432_: f32;
    var phi_11429_: i32;
    var phi_11438_: f32;
    var phi_11435_: i32;
    var local_68: f32;
    var phi_11439_: f32;
    var phi_11443_: f32;
    var phi_9548_: bool;
    var phi_11412_: i32;
    var phi_11411_: i32;
    var phi_11409_: f32;
    var phi_11428_: vec2<f32>;
    var phi_11426_: f32;
    var phi_11425_: f32;
    var phi_11424_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_11416_: f32;
    var phi_11413_: i32;
    var phi_11422_: f32;
    var phi_11419_: i32;
    var local_71: f32;
    var phi_11423_: f32;
    var phi_11427_: f32;
    var phi_11445_: f32;
    var phi_11525_: vec3<f32>;
    var phi_11582_: vec3<f32>;
    var phi_11583_: vec3<f32>;
    var phi_11579_: vec3<f32>;
    var phi_11625_: f32;
    var phi_11628_: f32;
    var phi_11629_: vec3<f32>;
    var phi_11734_: vec2<f32>;
    var local_72: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec3<f32>;

    let _e270 = global_24;
    let _e273 = global.member[0i];
    let _e276 = global.member[1i];
    let _e279 = global.member[2i];
    let _e282 = i32((_e273.x + 0.5f));
    let _e290 = ((_e270 * _e273.z) + vec2(_e273.w));
    let _e291 = textureSampleLevel(global_1, global_2, _e290, 0f);
    local_23 = _e291;
    if (_e282 > 4i) {
        let _e293 = textureSampleLevel(global_3, global_2, _e290, 0f);
        phi_10814_ = _e293;
    } else {
        phi_10814_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e295 = phi_10814_;
    local_24 = _e295;
    let _e298 = ((_e270 - vec2<f32>(0.5f, 0.5f)) * _e276.xy);
    let _e299 = dpdx(_e298);
    let _e300 = dpdy(_e298);
    phi_10826_ = 0f;
    phi_10823_ = vec3<f32>(0f, 0f, 0f);
    phi_10819_ = vec3<f32>(0f, 0f, 0f);
    phi_10815_ = 0i;
    loop {
        let _e302 = phi_10826_;
        let _e304 = phi_10823_;
        let _e306 = phi_10819_;
        let _e308 = phi_10815_;
        local_25 = _e302;
        local_26 = _e302;
        local_27 = _e306;
        local_28 = _e304;
        if (_e308 < 8i) {
            if (_e308 >= _e282) {
                break;
            }
            if (_e308 < 4i) {
                let _e313 = local_23[_e308];
                phi_10816_ = _e313;
            } else {
                let _e316 = local_24[(_e308 - 4i)];
                phi_10816_ = _e316;
            }
            let _e318 = phi_10816_;
            if (_e318 < 0.001953125f) {
                phi_11883_ = _e302;
                phi_11882_ = _e304;
                phi_11880_ = _e306;
                continue;
            }
            let _e332 = global.member[(3i + (_e308 / 4i))][(_e308 - (i32(floor((f32(_e308) / f32(4i)))) * 4i))];
            let _e334 = (_e299 * _e332);
            let _e335 = (_e300 * _e332);
            let _e348 = clamp((0.5f * log2(max(((max(dot(_e334, _e334), dot(_e335, _e335)) * _e279.w) * _e279.w), 0.00000001f))), 0f, max((log2(_e279.w) - 2f), 0f));
            let _e350 = f32(_e308);
            let _e361 = ((0.5f * exp2(ceil(_e348))) / _e279.w);
            let _e369 = ((vec2<f32>((_e350 - (floor((_e350 / _e279.y)) * _e279.y)), floor((_e350 / _e279.y))) + clamp(fract((_e298 * _e332)), vec2(_e361), vec2((1f - _e361)))) / _e279.yz);
            let _e370 = textureSampleLevel(global_4, global_2, _e369, _e348);
            phi_10820_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e273.y + 0.5f)) >> bitcast<u32>(_e308)) & 1i) != 0i) {
                let _e378 = textureSampleLevel(global_5, global_2, _e369, _e348);
                let _e381 = ((_e378.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e384 = (_e381.xy * _e276.z);
                let _e389 = vec3<f32>(_e384.x, _e381.y, _e381.z);
                phi_10820_ = vec3<f32>(_e389.x, _e384.y, _e389.z);
            }
            let _e396 = phi_10820_;
            phi_11883_ = (_e302 + _e318);
            phi_11882_ = (_e304 + (_e396 * _e318));
            phi_11880_ = (_e306 + (_e370.xyz * _e318));
            continue;
        } else {
            break;
        }
        continuing {
            let _e401 = phi_11883_;
            let _e403 = phi_11882_;
            let _e405 = phi_11880_;
            phi_10826_ = _e401;
            phi_10823_ = _e403;
            phi_10819_ = _e405;
            phi_10815_ = (_e308 + 1i);
        }
    }
    let _e408 = local_25;
    let _e409 = (_e408 > 0f);
    if _e409 {
        let _e411 = local_26;
        phi_10830_ = (1f / _e411);
    } else {
        phi_10830_ = 0f;
    }
    let _e414 = phi_10830_;
    let _e416 = local_27;
    if _e409 {
        let _e419 = local_28;
        phi_10836_ = (_e419 * _e414);
    } else {
        phi_10836_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e422 = phi_10836_;
    let _e425 = global_25;
    let _e428 = (_e425.xyz * max((_e416 * _e414), vec3<f32>(0f, 0f, 0f)));
    let _e430 = global_25[3u];
    let _e433 = global_26.member[1u];
    if (_e433 > 0.5f) {
        let _e437 = global_26.member[2u];
        if (1f < _e437) {
            discard;
        }
    }
    let _e439 = global_12;
    let _e440 = normalize(_e439);
    let _e441 = global_27;
    let _e442 = _e441.xyz;
    let _e445 = (_e442 - (_e440 * dot(_e440, _e442)));
    let _e447 = (dot(_e445, _e445) > 0.000000000001f);
    phi_3326_ = _e447;
    if _e447 {
        phi_3326_ = (dot(_e422, _e422) > 0.000000000001f);
    }
    let _e451 = phi_3326_;
    phi_10839_ = _e440;
    if _e451 {
        let _e452 = normalize(_e445);
        let _e455 = global_27[3u];
        let _e459 = normalize(_e422);
        phi_10839_ = normalize((((_e452 * _e459.x) + ((cross(_e440, _e452) * select(1f, -1f, (_e455 < 0f))) * _e459.y)) + (_e440 * _e459.z)));
    }
    let _e470 = phi_10839_;
    switch bitcast<i32>(0u) {
        default: {
            let _e474 = global_6.member_36[0u];
            let _e477 = global_6.member_36[1u];
            let _e480 = global_6.member_36[2u];
            if (((_e474 + _e477) + _e480) <= 0f) {
                phi_11218_ = 0f;
                phi_11158_ = 0f;
                phi_11094_ = 0f;
                phi_10875_ = _e428;
                phi_10872_ = _e470;
                break;
            }
            let _e484 = global_13;
            let _e486 = (_e440 * select(-1f, 1f, _e484));
            let _e487 = global_14;
            switch bitcast<i32>(0u) {
                default: {
                    let _e491 = global_6.member_37[0u];
                    if (_e491 < 0.5f) {
                        phi_10844_ = 1f;
                        break;
                    }
                    let _e494 = global_6.member_35;
                    let _e496 = (_e487 + (_e486 * 0.04f));
                    let _e501 = (_e494 * vec4<f32>(_e496.x, _e496.y, _e496.z, 1f));
                    let _e503 = (_e501.x <= 0f);
                    phi_4684_ = _e503;
                    if !(_e503) {
                        phi_4684_ = (_e501.y <= 0f);
                    }
                    let _e508 = phi_4684_;
                    phi_4691_ = _e508;
                    if !(_e508) {
                        phi_4691_ = (_e501.x >= 1f);
                    }
                    let _e512 = phi_4691_;
                    phi_4698_ = _e512;
                    if !(_e512) {
                        phi_4698_ = (_e501.y >= 1f);
                    }
                    let _e517 = phi_4698_;
                    if _e517 {
                        phi_10844_ = 1f;
                        break;
                    }
                    let _e520 = ((_e501.xy * _e491) - vec2<f32>(0.5f, 0.5f));
                    let _e521 = floor(_e520);
                    let _e522 = (_e520 - _e521);
                    let _e523 = i32(_e491);
                    phi_10843_ = 0i;
                    loop {
                        let _e525 = phi_10843_;
                        if (_e525 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e535 = clamp((vec2<i32>(_e521) + vec2<i32>((_e525 & 1i), (_e525 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e523 - 1i)));
                            let _e542 = global_11.member[((_e535.y * _e523) + _e535.x)];
                            let _e546 = global_6.member_37[3u];
                            local_22[_e525] = select(0f, 1f, (_e501.z <= (_e542 + _e546)));
                            phi_10843_ = (_e525 + 1i);
                        }
                    }
                    let _e553 = local_22[0i];
                    let _e555 = local_22[1i];
                    let _e559 = local_22[2i];
                    let _e561 = local_22[3i];
                    phi_10844_ = mix(mix(_e553, _e555, _e522.x), mix(_e559, _e561, _e522.x), _e522.y);
                    break;
                }
            }
            let _e566 = phi_10844_;
            if (_e566 <= 0f) {
                phi_11218_ = 0f;
                phi_11158_ = 0f;
                phi_11094_ = 0f;
                phi_10875_ = _e428;
                phi_10872_ = _e470;
                break;
            }
            let _e569 = _e487.xz;
            let _e570 = (_e569 * 1.3f);
            let _e571 = floor(_e570);
            let _e572 = (_e570 - _e571);
            let _e576 = ((_e572 * _e572) * (vec2<f32>(3f, 3f) - (_e572 * 2f)));
            let _e580 = bitcast<vec2<u32>>((vec2<i32>(floor(_e571)) + vec2<i32>(32768i, 32768i)));
            let _e586 = (((_e580.x * 1597334677u) ^ (_e580.y * 3812015801u)) * 1597334677u);
            let _e597 = bitcast<vec2<u32>>((vec2<i32>(floor((_e571 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e603 = (((_e597.x * 1597334677u) ^ (_e597.y * 3812015801u)) * 1597334677u);
            let _e616 = bitcast<vec2<u32>>((vec2<i32>(floor((_e571 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e622 = (((_e616.x * 1597334677u) ^ (_e616.y * 3812015801u)) * 1597334677u);
            let _e633 = bitcast<vec2<u32>>((vec2<i32>(floor((_e571 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e639 = (((_e633.x * 1597334677u) ^ (_e633.y * 3812015801u)) * 1597334677u);
            let _e650 = (_e569 * 6.1f);
            let _e651 = floor(_e650);
            let _e652 = (_e650 - _e651);
            let _e656 = ((_e652 * _e652) * (vec2<f32>(3f, 3f) - (_e652 * 2f)));
            let _e660 = bitcast<vec2<u32>>((vec2<i32>(floor(_e651)) + vec2<i32>(32768i, 32768i)));
            let _e666 = (((_e660.x * 1597334677u) ^ (_e660.y * 3812015801u)) * 1597334677u);
            let _e677 = bitcast<vec2<u32>>((vec2<i32>(floor((_e651 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e683 = (((_e677.x * 1597334677u) ^ (_e677.y * 3812015801u)) * 1597334677u);
            let _e696 = bitcast<vec2<u32>>((vec2<i32>(floor((_e651 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e702 = (((_e696.x * 1597334677u) ^ (_e696.y * 3812015801u)) * 1597334677u);
            let _e713 = bitcast<vec2<u32>>((vec2<i32>(floor((_e651 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e719 = (((_e713.x * 1597334677u) ^ (_e713.y * 3812015801u)) * 1597334677u);
            let _e733 = (((mix(mix((f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e603 ^ (_e603 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e576.x), mix((f32(((_e622 ^ (_e622 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e576.x), _e576.y) * 0.65f) + (mix(mix((f32(((_e666 ^ (_e666 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e683 ^ (_e683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e656.x), mix((f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e656.x), _e656.y) * 0.35f)) - 0.5f);
            let _e740 = ((_e480 * _e566) * smoothstep(0f, 0.18f, ((mix(_e486.y, _e470.y, 0.35f) + (_e733 * 0.4f)) - mix(1.05f, 0.05f, _e480))));
            let _e745 = (1f - _e740);
            let _e747 = (_e569 * 0.35f);
            let _e748 = floor(_e747);
            let _e749 = (_e747 - _e748);
            let _e753 = ((_e749 * _e749) * (vec2<f32>(3f, 3f) - (_e749 * 2f)));
            let _e757 = bitcast<vec2<u32>>((vec2<i32>(floor(_e748)) + vec2<i32>(32768i, 32768i)));
            let _e763 = (((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) * 1597334677u);
            let _e774 = bitcast<vec2<u32>>((vec2<i32>(floor((_e748 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e780 = (((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) * 1597334677u);
            let _e793 = bitcast<vec2<u32>>((vec2<i32>(floor((_e748 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e799 = (((_e793.x * 1597334677u) ^ (_e793.y * 3812015801u)) * 1597334677u);
            let _e810 = bitcast<vec2<u32>>((vec2<i32>(floor((_e748 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e816 = (((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) * 1597334677u);
            let _e827 = (_e569 * 1.4f);
            let _e828 = floor(_e827);
            let _e829 = (_e827 - _e828);
            let _e833 = ((_e829 * _e829) * (vec2<f32>(3f, 3f) - (_e829 * 2f)));
            let _e837 = bitcast<vec2<u32>>((vec2<i32>(floor(_e828)) + vec2<i32>(32768i, 32768i)));
            let _e843 = (((_e837.x * 1597334677u) ^ (_e837.y * 3812015801u)) * 1597334677u);
            let _e854 = bitcast<vec2<u32>>((vec2<i32>(floor((_e828 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e860 = (((_e854.x * 1597334677u) ^ (_e854.y * 3812015801u)) * 1597334677u);
            let _e873 = bitcast<vec2<u32>>((vec2<i32>(floor((_e828 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e879 = (((_e873.x * 1597334677u) ^ (_e873.y * 3812015801u)) * 1597334677u);
            let _e890 = bitcast<vec2<u32>>((vec2<i32>(floor((_e828 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e896 = (((_e890.x * 1597334677u) ^ (_e890.y * 3812015801u)) * 1597334677u);
            let _e915 = (((clamp((((_e477 * 0.85f) - ((mix(mix((f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e753.x), mix((f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e753.x), _e753.y) * 0.7f) + (mix(mix((f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e860 ^ (_e860 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e833.x), mix((f32(((_e879 ^ (_e879 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e896 ^ (_e896 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e833.x), _e833.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e486.y)) * _e566) * _e745);
            phi_10860_ = _e470;
            if (_e915 > 0f) {
                let _e920 = global_6.member_37[1u];
                if (_e920 > 0f) {
                    let _e924 = global_6.member_36[3u];
                    phi_10851_ = vec2<f32>(0f, 0f);
                    phi_10850_ = 0i;
                    loop {
                        let _e926 = phi_10851_;
                        let _e928 = phi_10850_;
                        local_29 = _e926;
                        if (_e928 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e930 = f32(_e928);
                            let _e933 = ((_e569 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e930));
                            let _e934 = floor(_e933);
                            let _e942 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e934 + vec2<f32>(3.1f, 3.1f)) + vec2((_e930 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e948 = (((_e942.x * 1597334677u) ^ (_e942.y * 3812015801u)) * 1597334677u);
                            let _e962 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e934 + vec2<f32>(5.7f, 5.7f)) + vec2((_e930 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e968 = (((_e962.x * 1597334677u) ^ (_e962.y * 3812015801u)) * 1597334677u);
                            let _e979 = (fract(_e933) - ((vec2<f32>((f32(((_e948 ^ (_e948 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e968 ^ (_e968 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e980 = length(_e979);
                            let _e983 = clamp((1f - (_e980 * 2.6f)), 0f, 1f);
                            let _e990 = bitcast<vec2<u32>>((vec2<i32>(floor((_e934 + vec2((_e930 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e996 = (((_e990.x * 1597334677u) ^ (_e990.y * 3812015801u)) * 1597334677u);
                            let _e1007 = fract(((f32(((_e996 ^ (_e996 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e924 * (1f + (0.13f * _e930)))));
                            phi_10851_ = (_e926 + (((_e979 / vec2(max(_e980, 0.0001f))) * ((clamp(((0.2f + (_e920 * 0.8f)) - _e1007), 0f, 1f) * _e983) * sin((clamp((((_e1007 - 1f) + _e983) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_10850_ = (_e928 + 1i);
                        }
                    }
                    let _e1028 = local_29;
                    phi_10852_ = (_e1028 * _e920);
                } else {
                    phi_10852_ = vec2<f32>(0f, 0f);
                }
                let _e1031 = phi_10852_;
                phi_10860_ = normalize(mix(_e470, normalize((_e486 + vec3<f32>(_e1031.x, 0f, _e1031.y))), vec3(_e915)));
            }
            let _e1041 = phi_10860_;
            phi_10876_ = _e428;
            phi_10873_ = _e1041;
            if (_e740 > 0f) {
                let _e1043 = (_e650 + vec2<f32>(7f, 7f));
                let _e1044 = floor(_e1043);
                let _e1045 = (_e1043 - _e1044);
                let _e1049 = ((_e1045 * _e1045) * (vec2<f32>(3f, 3f) - (_e1045 * 2f)));
                let _e1053 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1044)) + vec2<i32>(32768i, 32768i)));
                let _e1059 = (((_e1053.x * 1597334677u) ^ (_e1053.y * 3812015801u)) * 1597334677u);
                let _e1070 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1044 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1076 = (((_e1070.x * 1597334677u) ^ (_e1070.y * 3812015801u)) * 1597334677u);
                let _e1089 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1044 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1095 = (((_e1089.x * 1597334677u) ^ (_e1089.y * 3812015801u)) * 1597334677u);
                let _e1106 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1044 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1112 = (((_e1106.x * 1597334677u) ^ (_e1106.y * 3812015801u)) * 1597334677u);
                let _e1133 = global_6.member_37[2u];
                if (_e1133 > 0f) {
                    phi_10861_ = (vec3(_e1133) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_10861_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1138 = phi_10861_;
                phi_10876_ = mix(_e428, _e1138, vec3(_e740));
                phi_10873_ = normalize(mix(_e1041, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e733, 0f, (mix(mix((f32(((_e1059 ^ (_e1059 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1076 ^ (_e1076 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1049.x), mix((f32(((_e1095 ^ (_e1095 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1112 ^ (_e1112 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1049.x), _e1049.y) - 0.5f)) * 0.25f))), vec3((_e740 * 0.85f))));
            }
            let _e1142 = phi_10876_;
            let _e1144 = phi_10873_;
            phi_11218_ = _e915;
            phi_11158_ = _e740;
            phi_11094_ = max((((_e474 * _e566) * mix(0.55f, 1f, clamp(_e486.y, 0f, 1f))) * _e745), _e915);
            phi_10875_ = _e1142;
            phi_10872_ = _e1144;
            break;
        }
    }
    let _e1146 = phi_11218_;
    let _e1148 = phi_11158_;
    let _e1150 = phi_11094_;
    let _e1152 = phi_10875_;
    let _e1154 = phi_10872_;
    let _e1157 = global_28.member_5[3u];
    let _e1158 = (_e1157 > 0.5f);
    if _e1158 {
        let _e1161 = global_28.member_1[2u];
        phi_10877_ = clamp(_e1161, 0f, 1f);
    } else {
        phi_10877_ = 0f;
    }
    let _e1164 = phi_10877_;
    phi_3388_ = _e1158;
    if _e1158 {
        let _e1165 = global_13;
        phi_3388_ = !(_e1165);
    }
    let _e1168 = phi_3388_;
    phi_10989_ = _e1154;
    if (_e1168 && (_e1164 <= 0f)) {
        phi_10989_ = -(_e1154);
    }
    let _e1173 = phi_10989_;
    let _e1175 = global_6.member_4;
    let _e1177 = normalize(_e1175.xyz);
    let _e1179 = global_6.member_6;
    let _e1180 = _e1179.xyz;
    let _e1181 = global_14;
    let _e1182 = (_e1180 - _e1181);
    let _e1183 = normalize(_e1182);
    let _e1185 = normalize((_e1177 + _e1183));
    let _e1186 = global_13;
    let _e1188 = (_e440 * select(-1f, 1f, _e1186));
    let _e1190 = global_29[0u];
    let _e1191 = (_e1190 > 0.5f);
    let _e1194 = global_6.member_5[3u];
    phi_11300_ = 1f;
    phi_11088_ = _e1152;
    if ((_e1194 > 0.5f) && _e1191) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1200 = global_6.member_21[0u];
                let _e1201 = i32(_e1200);
                let _e1203 = global_6.member_20;
                let _e1208 = global_6.member_20[3u];
                let _e1209 = (dot(_e1203.xyz, _e1181) + _e1208);
                phi_10880_ = 0i;
                local_49 = _e1209;
                local_50 = _e1209;
                local_51 = _e1209;
                loop {
                    let _e1211 = phi_10880_;
                    local_30 = _e1211;
                    local_31 = _e1211;
                    local_32 = _e1211;
                    local_33 = _e1211;
                    local_34 = _e1211;
                    local_35 = _e1211;
                    local_36 = _e1211;
                    local_41 = _e1211;
                    local_42 = _e1211;
                    local_43 = _e1211;
                    let _e1213 = (_e1211 < (_e1201 - 1i));
                    phi_5737_ = _e1213;
                    if _e1213 {
                        let _e1216 = global_6.member_16[_e1211];
                        phi_5737_ = (_e1209 > _e1216);
                    }
                    let _e1219 = phi_5737_;
                    if _e1219 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_10880_ = (_e1211 + 1i);
                    }
                }
                let _e1223 = local_30;
                let _e1225 = global_6.member_16[_e1223];
                if (_e1209 > _e1225) {
                    phi_10958_ = vec3<f32>(1f, 1f, 1f);
                    phi_10957_ = 1f;
                    break;
                }
                let _e1227 = dot(_e1188, _e1177);
                let _e1231 = sqrt(max((1f - (_e1227 * _e1227)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1235 = global_6.member_25[2u];
                        let _e1236 = (_e1235 <= 0f);
                        local_37 = _e1235;
                        local_44 = _e1236;
                        local_45 = _e1235;
                        if _e1236 {
                            let _e1239 = global_6.member_22[2u];
                            phi_10882_ = _e1239;
                            break;
                        }
                        let _e1242 = global_6.member_14[0i];
                        let _e1245 = local_31;
                        let _e1247 = global_6.member_14[_e1245];
                        let _e1267 = global_6.member_25[3u];
                        phi_10882_ = max((_e1267 * (length(vec3<f32>(_e1247[0].x, _e1247[1].x, _e1247[2].x)) / length(vec3<f32>(_e1242[0].x, _e1242[1].x, _e1242[2].x)))), min(_e1267, 1f));
                        break;
                    }
                }
                let _e1272 = phi_10882_;
                let _e1275 = local_32;
                let _e1277 = global_6.member_18[_e1275];
                let _e1282 = (_e1181 + (_e1188 * (_e1277 * (1f + (_e1272 * _e1231)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1286 = local_33;
                        let _e1288 = global_6.member_14[_e1286];
                        let _e1293 = (_e1288 * vec4<f32>(_e1282.x, _e1282.y, _e1282.z, 1f));
                        let _e1295 = (_e1293.x < 0f);
                        phi_5927_ = _e1295;
                        if !(_e1295) {
                            phi_5927_ = (_e1293.x > 1f);
                        }
                        let _e1299 = phi_5927_;
                        phi_5934_ = _e1299;
                        if !(_e1299) {
                            phi_5934_ = (_e1293.y < 0f);
                        }
                        let _e1304 = phi_5934_;
                        phi_5941_ = _e1304;
                        if !(_e1304) {
                            phi_5941_ = (_e1293.y > 1f);
                        }
                        let _e1309 = phi_5941_;
                        if _e1309 {
                            phi_10900_ = 1f;
                            break;
                        }
                        let _e1311 = local_34;
                        let _e1315 = local_35;
                        let _e1321 = global_6.member_23;
                        let _e1322 = _e1321.xy;
                        let _e1323 = (vec2<f32>(f32((_e1311 & 1i)), f32((_e1315 >> bitcast<u32>(1i)))) * _e1322);
                        let _e1328 = local_36;
                        let _e1330 = global_6.member_19[_e1328];
                        let _e1331 = (min(_e1293.z, 1f) - _e1330);
                        let _e1334 = (_e1323 + (_e1293.xy * _e1322));
                        let _e1336 = global_6.member_22;
                        let _e1337 = _e1336.xy;
                        let _e1338 = (_e1337 * 0.5f);
                        let _e1339 = (_e1323 + _e1338);
                        let _e1341 = ((_e1323 + _e1322) - _e1338);
                        let _e1346 = vec4<f32>(_e1339.x, _e1339.y, _e1341.x, _e1341.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1349 = local_37;
                                let _e1350 = i32(_e1349);
                                if (_e1350 > 0i) {
                                    let _e1353 = global_9;
                                    let _e1357 = global_6.member_10[3u];
                                    let _e1365 = (fract((52.982918f * fract(dot((_e1353.xy + vec2((5.588238f * _e1357))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_10899_ = vec2<f32>(cos(_e1365), sin(_e1365));
                                    phi_10897_ = 0f;
                                    phi_10896_ = 0f;
                                    phi_10895_ = 0i;
                                    loop {
                                        let _e1372 = phi_10899_;
                                        let _e1374 = phi_10897_;
                                        let _e1376 = phi_10896_;
                                        let _e1378 = phi_10895_;
                                        local_38 = _e1376;
                                        local_39 = _e1374;
                                        if (_e1378 < _e1350) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1382 = ((f32(_e1378) + 0.5f) * (1f / f32(_e1350)));
                                            let _e1386 = (1f - (0.5f * _e1382));
                                            let _e1391 = clamp((_e1334 + ((_e1372 * sqrt(_e1382)) * (_e1337 * _e1272))), _e1346.xy, _e1346.zw);
                                            let _e1396 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1391.x, _e1391.y, _e1331).xy, _e1331);
                                            phi_10899_ = vec2<f32>(((_e1372.x * -0.7373688f) - (_e1372.y * 0.6754903f)), ((_e1372.x * 0.6754903f) + (_e1372.y * -0.7373688f)));
                                            phi_10897_ = (_e1374 + _e1386);
                                            phi_10896_ = (_e1376 + (_e1386 * _e1396));
                                            phi_10895_ = (_e1378 + 1i);
                                        }
                                    }
                                    let _e1411 = local_38;
                                    let _e1413 = local_39;
                                    phi_10898_ = (_e1411 / _e1413);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1418 = global_6.member_22[2u];
                                        let _e1419 = i32(_e1418);
                                        if (_e1419 <= 0i) {
                                            let _e1423 = clamp(_e1334, _e1346.xy, _e1346.zw);
                                            let _e1428 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1423.x, _e1423.y, _e1331).xy, _e1331);
                                            phi_10894_ = _e1428;
                                            break;
                                        }
                                        let _e1430 = ((_e1334 / _e1337) + vec2<f32>(0.5f, 0.5f));
                                        let _e1431 = floor(_e1430);
                                        let _e1432 = (_e1430 - _e1431);
                                        let _e1434 = (_e1419 == 1i);
                                        if _e1434 {
                                            let _e1435 = (_e1432 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1435);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1435);
                                            let _e1441 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1432) / _e1441) - vec2<f32>(1f, 1f));
                                            let _e1445 = local_18[1i];
                                            local_19[1i] = ((_e1432 / _e1445) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1449 = (_e1432 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1449);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1449);
                                            let _e1457 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1432 * 2f)) / _e1457) - vec2<f32>(2f, 2f));
                                            let _e1462 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1432) / _e1462);
                                            let _e1465 = local_18[2i];
                                            local_19[2i] = ((_e1432 / _e1465) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1470 = select(3i, 2i, _e1434);
                                        phi_10887_ = 0f;
                                        phi_10884_ = 0i;
                                        loop {
                                            let _e1472 = phi_10887_;
                                            let _e1474 = phi_10884_;
                                            local_40 = _e1472;
                                            if (_e1474 < _e1470) {
                                                phi_10893_ = _e1472;
                                                phi_10890_ = 0i;
                                                loop {
                                                    let _e1477 = phi_10893_;
                                                    let _e1479 = phi_10890_;
                                                    local_72 = _e1477;
                                                    if (_e1479 < _e1470) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1483 = local_19[_e1479][0u];
                                                        let _e1486 = local_19[_e1474][1u];
                                                        let _e1492 = clamp((_e1337 * ((_e1431 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1483, _e1486))), _e1346.xy, _e1346.zw);
                                                        let _e1495 = local_18[_e1479][0u];
                                                        let _e1498 = local_18[_e1474][1u];
                                                        let _e1504 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1492.x, _e1492.y, _e1331).xy, _e1331);
                                                        phi_10893_ = (_e1477 + ((_e1495 * _e1498) * _e1504));
                                                        phi_10890_ = (_e1479 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4111 = local_72;
                                                phi_10887_ = _e4111;
                                                phi_10884_ = (_e1474 + 1i);
                                            }
                                        }
                                        let _e1510 = local_40;
                                        phi_10894_ = (_e1510 * select(0.0069444445f, 0.0625f, _e1434));
                                        break;
                                    }
                                }
                                let _e1513 = phi_10894_;
                                phi_10898_ = _e1513;
                                break;
                            }
                        }
                        let _e1515 = phi_10898_;
                        phi_10900_ = _e1515;
                        break;
                    }
                }
                let _e1517 = phi_10900_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1519 = local_41;
                let _e1521 = local_20[_e1519];
                let _e1524 = local_42;
                let _e1526 = global_6.member_17[_e1524];
                phi_10955_ = _e1517;
                phi_10952_ = _e1521;
                if (_e1209 > _e1526) {
                    let _e1530 = ((_e1209 - _e1526) / (_e1225 - _e1526));
                    let _e1532 = local_43;
                    let _e1533 = (_e1532 + 1i);
                    if (_e1533 < _e1201) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1537 = local_44;
                                if _e1537 {
                                    let _e1540 = global_6.member_22[2u];
                                    phi_10911_ = _e1540;
                                    break;
                                }
                                let _e1543 = global_6.member_14[0i];
                                let _e1546 = global_6.member_14[_e1533];
                                let _e1566 = global_6.member_25[3u];
                                phi_10911_ = max((_e1566 * (length(vec3<f32>(_e1546[0].x, _e1546[1].x, _e1546[2].x)) / length(vec3<f32>(_e1543[0].x, _e1543[1].x, _e1543[2].x)))), min(_e1566, 1f));
                                break;
                            }
                        }
                        let _e1571 = phi_10911_;
                        let _e1574 = global_6.member_18[_e1533];
                        let _e1579 = (_e1181 + (_e1188 * (_e1574 * (1f + (_e1571 * _e1231)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1583 = global_6.member_14[_e1533];
                                let _e1588 = (_e1583 * vec4<f32>(_e1579.x, _e1579.y, _e1579.z, 1f));
                                let _e1590 = (_e1588.x < 0f);
                                phi_6413_ = _e1590;
                                if !(_e1590) {
                                    phi_6413_ = (_e1588.x > 1f);
                                }
                                let _e1594 = phi_6413_;
                                phi_6420_ = _e1594;
                                if !(_e1594) {
                                    phi_6420_ = (_e1588.y < 0f);
                                }
                                let _e1599 = phi_6420_;
                                phi_6427_ = _e1599;
                                if !(_e1599) {
                                    phi_6427_ = (_e1588.y > 1f);
                                }
                                let _e1604 = phi_6427_;
                                if _e1604 {
                                    phi_10930_ = 1f;
                                    break;
                                }
                                let _e1612 = global_6.member_23;
                                let _e1613 = _e1612.xy;
                                let _e1614 = (vec2<f32>(f32((_e1533 & 1i)), f32((_e1533 >> bitcast<u32>(1i)))) * _e1613);
                                let _e1619 = global_6.member_19[_e1533];
                                let _e1620 = (min(_e1588.z, 1f) - _e1619);
                                let _e1623 = (_e1614 + (_e1588.xy * _e1613));
                                let _e1625 = global_6.member_22;
                                let _e1626 = _e1625.xy;
                                let _e1627 = (_e1626 * 0.5f);
                                let _e1628 = (_e1614 + _e1627);
                                let _e1630 = ((_e1614 + _e1613) - _e1627);
                                let _e1635 = vec4<f32>(_e1628.x, _e1628.y, _e1630.x, _e1630.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1638 = local_45;
                                        let _e1639 = i32(_e1638);
                                        if (_e1639 > 0i) {
                                            let _e1642 = global_9;
                                            let _e1646 = global_6.member_10[3u];
                                            let _e1654 = (fract((52.982918f * fract(dot((_e1642.xy + vec2((5.588238f * _e1646))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_10929_ = vec2<f32>(cos(_e1654), sin(_e1654));
                                            phi_10927_ = 0f;
                                            phi_10926_ = 0f;
                                            phi_10925_ = 0i;
                                            loop {
                                                let _e1661 = phi_10929_;
                                                let _e1663 = phi_10927_;
                                                let _e1665 = phi_10926_;
                                                let _e1667 = phi_10925_;
                                                local_46 = _e1665;
                                                local_47 = _e1663;
                                                if (_e1667 < _e1639) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1671 = ((f32(_e1667) + 0.5f) * (1f / f32(_e1639)));
                                                    let _e1675 = (1f - (0.5f * _e1671));
                                                    let _e1680 = clamp((_e1623 + ((_e1661 * sqrt(_e1671)) * (_e1626 * _e1571))), _e1635.xy, _e1635.zw);
                                                    let _e1685 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1680.x, _e1680.y, _e1620).xy, _e1620);
                                                    phi_10929_ = vec2<f32>(((_e1661.x * -0.7373688f) - (_e1661.y * 0.6754903f)), ((_e1661.x * 0.6754903f) + (_e1661.y * -0.7373688f)));
                                                    phi_10927_ = (_e1663 + _e1675);
                                                    phi_10926_ = (_e1665 + (_e1675 * _e1685));
                                                    phi_10925_ = (_e1667 + 1i);
                                                }
                                            }
                                            let _e1700 = local_46;
                                            let _e1702 = local_47;
                                            phi_10928_ = (_e1700 / _e1702);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1707 = global_6.member_22[2u];
                                                let _e1708 = i32(_e1707);
                                                if (_e1708 <= 0i) {
                                                    let _e1712 = clamp(_e1623, _e1635.xy, _e1635.zw);
                                                    let _e1717 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1712.x, _e1712.y, _e1620).xy, _e1620);
                                                    phi_10924_ = _e1717;
                                                    break;
                                                }
                                                let _e1719 = ((_e1623 / _e1626) + vec2<f32>(0.5f, 0.5f));
                                                let _e1720 = floor(_e1719);
                                                let _e1721 = (_e1719 - _e1720);
                                                let _e1723 = (_e1708 == 1i);
                                                if _e1723 {
                                                    let _e1724 = (_e1721 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1724);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1724);
                                                    let _e1730 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1721) / _e1730) - vec2<f32>(1f, 1f));
                                                    let _e1734 = local_16[1i];
                                                    local_17[1i] = ((_e1721 / _e1734) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1738 = (_e1721 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1738);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1738);
                                                    let _e1746 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1721 * 2f)) / _e1746) - vec2<f32>(2f, 2f));
                                                    let _e1751 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1721) / _e1751);
                                                    let _e1754 = local_16[2i];
                                                    local_17[2i] = ((_e1721 / _e1754) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1759 = select(3i, 2i, _e1723);
                                                phi_10917_ = 0f;
                                                phi_10914_ = 0i;
                                                loop {
                                                    let _e1761 = phi_10917_;
                                                    let _e1763 = phi_10914_;
                                                    local_48 = _e1761;
                                                    if (_e1763 < _e1759) {
                                                        phi_10923_ = _e1761;
                                                        phi_10920_ = 0i;
                                                        loop {
                                                            let _e1766 = phi_10923_;
                                                            let _e1768 = phi_10920_;
                                                            local_73 = _e1766;
                                                            if (_e1768 < _e1759) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1772 = local_17[_e1768][0u];
                                                                let _e1775 = local_17[_e1763][1u];
                                                                let _e1781 = clamp((_e1626 * ((_e1720 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1772, _e1775))), _e1635.xy, _e1635.zw);
                                                                let _e1784 = local_16[_e1768][0u];
                                                                let _e1787 = local_16[_e1763][1u];
                                                                let _e1793 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1781.x, _e1781.y, _e1620).xy, _e1620);
                                                                phi_10923_ = (_e1766 + ((_e1784 * _e1787) * _e1793));
                                                                phi_10920_ = (_e1768 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4136 = local_73;
                                                        phi_10917_ = _e4136;
                                                        phi_10914_ = (_e1763 + 1i);
                                                    }
                                                }
                                                let _e1799 = local_48;
                                                phi_10924_ = (_e1799 * select(0.0069444445f, 0.0625f, _e1723));
                                                break;
                                            }
                                        }
                                        let _e1802 = phi_10924_;
                                        phi_10928_ = _e1802;
                                        break;
                                    }
                                }
                                let _e1804 = phi_10928_;
                                phi_10930_ = _e1804;
                                break;
                            }
                        }
                        let _e1806 = phi_10930_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1809 = local_21[_e1533];
                        phi_10956_ = mix(_e1517, _e1806, _e1530);
                        phi_10953_ = mix(_e1521, _e1809, vec3(_e1530));
                    } else {
                        phi_10956_ = mix(_e1517, 1f, _e1530);
                        phi_10953_ = _e1521;
                    }
                    let _e1814 = phi_10956_;
                    let _e1816 = phi_10953_;
                    phi_10955_ = _e1814;
                    phi_10952_ = _e1816;
                }
                let _e1818 = phi_10955_;
                let _e1820 = phi_10952_;
                let _e1823 = global_6.member_22[3u];
                phi_10958_ = select(vec3<f32>(1f, 1f, 1f), _e1820, vec3((_e1823 > 0.5f)));
                phi_10957_ = _e1818;
                break;
            }
        }
        let _e1828 = phi_10958_;
        let _e1830 = phi_10957_;
        phi_11301_ = _e1830;
        if (_e1830 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1834 = smoothstep(0f, 0.05f, dot(_e1173, _e1177));
                    let _e1837 = global_6.member_21[1u];
                    if ((_e1837 < 0.5f) || (_e1834 <= 0f)) {
                        phi_11038_ = 1f;
                        break;
                    }
                    let _e1843 = global_6.member_24[3u];
                    let _e1844 = i32(_e1843);
                    let _e1845 = global_9;
                    let _e1847 = vec2<i32>(_e1845.xy);
                    let _e1857 = i32(_e1837);
                    let _e1859 = local_49;
                    let _e1863 = local_50;
                    phi_11018_ = 0f;
                    phi_11017_ = 255f;
                    phi_11016_ = 0f;
                    phi_11015_ = -1i;
                    phi_11025_ = (0.1f * _e1863);
                    loop {
                        let _e1866 = phi_11018_;
                        let _e1868 = phi_11017_;
                        let _e1870 = phi_11016_;
                        let _e1872 = phi_11015_;
                        let _e1874 = phi_11025_;
                        local_52 = _e1870;
                        local_53 = _e1870;
                        local_54 = _e1866;
                        local_55 = _e1868;
                        if (_e1872 <= 1i) {
                            phi_11033_ = _e1870;
                            phi_11029_ = _e1866;
                            phi_11024_ = _e1874;
                            phi_11020_ = -1i;
                            phi_11886_ = _e1868;
                            loop {
                                let _e1877 = phi_11033_;
                                let _e1879 = phi_11029_;
                                let _e1881 = phi_11024_;
                                let _e1883 = phi_11020_;
                                let _e1885 = phi_11886_;
                                local_74 = _e1879;
                                local_75 = _e1885;
                                local_76 = _e1877;
                                local_77 = _e1881;
                                if (_e1883 <= 1i) {
                                    let _e1888 = ((_e1847 >> bitcast<vec2<u32>>(vec2(_e1844))) + vec2<i32>(_e1883, _e1872));
                                    let _e1890 = (_e1888.x < 0i);
                                    phi_6916_ = _e1890;
                                    if !(_e1890) {
                                        phi_6916_ = (_e1888.y < 0i);
                                    }
                                    let _e1895 = phi_6916_;
                                    phi_6924_ = _e1895;
                                    if !(_e1895) {
                                        phi_6924_ = (_e1888.x >= _e1857);
                                    }
                                    let _e1899 = phi_6924_;
                                    if _e1899 {
                                        phi_11898_ = _e1877;
                                        phi_11897_ = _e1879;
                                        phi_11895_ = _e1881;
                                        phi_11887_ = _e1885;
                                        continue;
                                    }
                                    let _e1904 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1847) / vec2(f32((1i << bitcast<u32>(_e1844))))) - vec2<f32>(_e1888)))), vec2<f32>(0f, 0f));
                                    let _e1907 = (_e1904.x * _e1904.y);
                                    let _e1913 = global_10.member[((_e1888.y * _e1857) + _e1888.x)];
                                    let _e1917 = local_51;
                                    let _e1919 = abs((bitcast<f32>((_e1913 & 4294967040u)) - _e1917));
                                    let _e1920 = (_e1919 < _e1881);
                                    phi_11890_ = _e1885;
                                    if _e1920 {
                                        phi_11890_ = f32((_e1913 & 255u));
                                    }
                                    let _e1924 = phi_11890_;
                                    let _e1925 = select(_e1881, _e1919, _e1920);
                                    if ((_e1907 <= 0f) || (_e1919 > ((0.005f * _e1859) + 0.001f))) {
                                        phi_11898_ = _e1877;
                                        phi_11897_ = _e1879;
                                        phi_11895_ = _e1925;
                                        phi_11887_ = _e1924;
                                        continue;
                                    }
                                    phi_11898_ = (_e1877 + _e1907);
                                    phi_11897_ = (_e1879 + (_e1907 * f32((_e1913 & 255u))));
                                    phi_11895_ = _e1925;
                                    phi_11887_ = _e1924;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1935 = phi_11898_;
                                    let _e1937 = phi_11897_;
                                    let _e1939 = phi_11895_;
                                    let _e1941 = phi_11887_;
                                    phi_11033_ = _e1935;
                                    phi_11029_ = _e1937;
                                    phi_11024_ = _e1939;
                                    phi_11020_ = (_e1883 + 1i);
                                    phi_11886_ = _e1941;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4154 = local_74;
                            phi_11018_ = _e4154;
                            let _e4157 = local_75;
                            phi_11017_ = _e4157;
                            let _e4160 = local_76;
                            phi_11016_ = _e4160;
                            phi_11015_ = (_e1872 + 1i);
                            let _e4164 = local_77;
                            phi_11025_ = _e4164;
                        }
                    }
                    let _e1945 = local_52;
                    if (_e1945 > 0f) {
                        let _e1948 = local_53;
                        let _e1951 = local_54;
                        phi_11019_ = (_e1951 / (255f * _e1948));
                    } else {
                        let _e1954 = local_55;
                        phi_11019_ = (_e1954 * 0.003921569f);
                    }
                    let _e1957 = phi_11019_;
                    phi_11038_ = mix(1f, _e1957, _e1834);
                    break;
                }
            }
            let _e1960 = phi_11038_;
            phi_11301_ = (_e1830 * _e1960);
        }
        let _e1963 = phi_11301_;
        phi_11300_ = _e1963;
        phi_11088_ = (_e1152 * _e1828);
    }
    let _e1966 = phi_11300_;
    let _e1968 = phi_11088_;
    let _e1970 = global_6.member_5;
    let _e1974 = global_6.member_4[3u];
    let _e1975 = (_e1970.xyz * _e1974);
    let _e1977 = global_27[3u];
    let _e1978 = abs(_e1977);
    phi_11391_ = 1f;
    if (_e1978 > 0f) {
        phi_11391_ = min(_e1978, 1f);
    }
    let _e1982 = phi_11391_;
    if !(_e1158) {
        let _e1985 = (_e1968 * mix(1f, 0.55f, _e1150));
        let _e1986 = dot(_e1173, _e1177);
        let _e1993 = global_28.member_1[3u];
        let _e1997 = global_28.member_1[2u];
        let _e2004 = global_6.member_29[0u];
        if (_e2004 > 0.5f) {
            let _e2007 = global_6.member_29;
            let _e2014 = ((_e2007.z * _e1173.x) - (_e2007.w * _e1173.z));
            let _e2018 = ((_e2007.w * _e1173.x) + (_e2007.z * _e1173.z));
            let _e2022 = (1.092548f * _e2014);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1173.y), (0.488603f * _e2018), (0.488603f * _e2014), (_e2022 * _e1173.y), ((1.092548f * _e1173.y) * _e2018), (0.315392f * (((3f * _e2018) * _e2018) - 1f)), (_e2022 * _e2018), (0.546274f * ((_e2014 * _e2014) - (_e1173.y * _e1173.y))));
            phi_11570_ = vec3<f32>(0f, 0f, 0f);
            phi_11569_ = 0i;
            loop {
                let _e2037 = phi_11570_;
                let _e2039 = phi_11569_;
                local_56 = _e2037;
                if (_e2039 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2043 = textureLoad(global_15, (vec2<i32>(496i, 256i) + vec2<i32>(_e2039, 0i)), 0i);
                    let _e2046 = local_15[_e2039];
                    phi_11570_ = (_e2037 + (_e2043.xyz * _e2046));
                    phi_11569_ = (_e2039 + 1i);
                }
            }
            let _e2051 = local_56;
            let _e2055 = global_6.member_29[1u];
            phi_11571_ = (max(_e2051, vec3<f32>(0f, 0f, 0f)) * _e2055);
        } else {
            let _e2058 = global_6.member_9;
            let _e2061 = global_6.member_8;
            let _e2070 = global_6.member_8[3u];
            phi_11571_ = (mix(_e2058.xyz, _e2061.xyz, vec3(((_e1173.y * 0.5f) + 0.5f))) * _e2070);
        }
        let _e2073 = phi_11571_;
        let _e2079 = ((_e1985 * ((_e2073 * _e1982) + ((_e1975 * max(_e1986, 0f)) * _e1966))) + ((_e1975 * ((pow(max(dot(_e1173, _e1185), 0f), _e1993) * _e1997) * step(0f, _e1986))) * _e1966));
        let _e2082 = global_6.member_13[3u];
        phi_11580_ = _e2079;
        if (_e2082 > 0.5f) {
            let _e2085 = global_6.member_11;
            let _e2090 = global_6.member_11[3u];
            let _e2092 = global_9;
            let _e2093 = _e2092.xy;
            let _e2095 = global_6.member_12;
            let _e2100 = global_6.member_13;
            let _e2103 = clamp(floor((_e2093 * _e2095.xy)), vec2<f32>(0f, 0f), (_e2100.xy - vec2<f32>(1f, 1f)));
            let _e2108 = global_6.member_12[2u];
            let _e2112 = global_6.member_12[3u];
            let _e2117 = global_6.member_13[2u];
            let _e2122 = global_6.member_13[1u];
            let _e2128 = global_6.member_13[0u];
            let _e2132 = u32(((((clamp(floor(((log2(max((dot(_e2085.xyz, _e1181) + _e2090), 0.000001f)) * _e2108) + _e2112)), 0f, (_e2117 - 1f)) * _e2122) + _e2103.y) * _e2128) + _e2103.x));
            let _e2139 = global_21.member[(_e2132 >> bitcast<u32>(2i))][(_e2132 & 3u)];
            let _e2140 = (_e2139 & 65535u);
            phi_11581_ = _e2079;
            phi_11578_ = _e2140;
            loop {
                let _e2144 = phi_11581_;
                let _e2146 = phi_11578_;
                local_81 = _e2144;
                if (_e2146 < (_e2140 + (_e2139 >> bitcast<u32>(16i)))) {
                    let _e2149 = (_e2146 / 3u);
                    let _e2156 = global_22.member[(_e2149 >> bitcast<u32>(2i))][(_e2149 & 3u)];
                    let _e2162 = ((_e2156 >> bitcast<u32>(((_e2146 - (_e2149 * 3u)) * 10u))) & 1023u);
                    let _e2165 = global_18.member[_e2162];
                    let _e2167 = (_e2165.xyz - _e1181);
                    let _e2168 = dot(_e2167, _e2167);
                    let _e2170 = (_e2168 * _e2165.w);
                    let _e2173 = clamp((1f - (_e2170 * _e2170)), 0f, 1f);
                    let _e2176 = (_e2167 * inverseSqrt(max(_e2168, 0.00000001f)));
                    let _e2179 = global_19.member[_e2162];
                    let _e2182 = global_20.member[_e2162];
                    let _e2190 = clamp(((dot(-(_e2176), _e2182.xyz) * _e2179.w) + _e2182.w), 0f, 1f);
                    let _e2197 = (_e2179.xyz * ((((_e2173 * _e2173) * _e2190) * _e2190) / max(_e2168, 0.0001f)));
                    phi_11837_ = _e2197;
                    if _e1191 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2201 = global_6.member_21[2u];
                                let _e2202 = u32(_e2201);
                                if (_e2162 < _e2202) {
                                    let _e2206 = global_6.member_26[_e2162];
                                    let _e2209 = global_6.member_15[_e2162];
                                    let _e2218 = (_e2206.z * max((_e2209 * vec4<f32>(_e1181.x, _e1181.y, _e1181.z, 1f)).w, 0f));
                                    let _e2221 = global_6.member_25[0u];
                                    let _e2227 = global_6.member_25[1u];
                                    let _e2230 = ((_e1181 + (_e1188 * (_e2218 * _e2221))) + (_e2176 * (_e2218 * _e2227)));
                                    let _e2235 = (_e2209 * vec4<f32>(_e2230.x, _e2230.y, _e2230.z, 1f));
                                    if (_e2235.w <= 0f) {
                                        phi_11771_ = 1f;
                                        break;
                                    }
                                    let _e2240 = (_e2235.xyz / vec3(_e2235.w));
                                    let _e2242 = (_e2240.x < 0f);
                                    phi_7411_ = _e2242;
                                    if !(_e2242) {
                                        phi_7411_ = (_e2240.x > 1f);
                                    }
                                    let _e2246 = phi_7411_;
                                    phi_7418_ = _e2246;
                                    if !(_e2246) {
                                        phi_7418_ = (_e2240.y < 0f);
                                    }
                                    let _e2251 = phi_7418_;
                                    phi_7425_ = _e2251;
                                    if !(_e2251) {
                                        phi_7425_ = (_e2240.y > 1f);
                                    }
                                    let _e2256 = phi_7425_;
                                    phi_7432_ = _e2256;
                                    if !(_e2256) {
                                        phi_7432_ = (_e2240.z > 1f);
                                    }
                                    let _e2261 = phi_7432_;
                                    if _e2261 {
                                        phi_11771_ = 1f;
                                        break;
                                    }
                                    let _e2264 = _e2206.xy;
                                    let _e2266 = global_6.member_23;
                                    let _e2267 = _e2266.zw;
                                    let _e2270 = global_6.member_25[3u];
                                    let _e2272 = (_e2264 + (_e2240.xy * _e2267));
                                    let _e2274 = global_6.member_22;
                                    let _e2275 = _e2274.xy;
                                    let _e2276 = (_e2275 * 0.5f);
                                    let _e2277 = (_e2264 + _e2276);
                                    let _e2279 = ((_e2264 + _e2267) - _e2276);
                                    let _e2284 = vec4<f32>(_e2277.x, _e2277.y, _e2279.x, _e2279.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2288 = global_6.member_25[2u];
                                            let _e2289 = i32(_e2288);
                                            if (_e2289 > 0i) {
                                                let _e2294 = global_6.member_10[3u];
                                                let _e2302 = (fract((52.982918f * fract(dot((_e2093 + vec2((5.588238f * _e2294))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11770_ = vec2<f32>(cos(_e2302), sin(_e2302));
                                                phi_11768_ = 0f;
                                                phi_11767_ = 0f;
                                                phi_11766_ = 0i;
                                                loop {
                                                    let _e2309 = phi_11770_;
                                                    let _e2311 = phi_11768_;
                                                    let _e2313 = phi_11767_;
                                                    let _e2315 = phi_11766_;
                                                    local_57 = _e2313;
                                                    local_58 = _e2311;
                                                    if (_e2315 < _e2289) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2319 = ((f32(_e2315) + 0.5f) * (1f / f32(_e2289)));
                                                        let _e2323 = (1f - (0.5f * _e2319));
                                                        let _e2328 = clamp((_e2272 + ((_e2309 * sqrt(_e2319)) * (_e2275 * _e2270))), _e2284.xy, _e2284.zw);
                                                        let _e2333 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2328.x, _e2328.y, _e2240.z).xy, _e2240.z);
                                                        phi_11770_ = vec2<f32>(((_e2309.x * -0.7373688f) - (_e2309.y * 0.6754903f)), ((_e2309.x * 0.6754903f) + (_e2309.y * -0.7373688f)));
                                                        phi_11768_ = (_e2311 + _e2323);
                                                        phi_11767_ = (_e2313 + (_e2323 * _e2333));
                                                        phi_11766_ = (_e2315 + 1i);
                                                    }
                                                }
                                                let _e2348 = local_57;
                                                let _e2350 = local_58;
                                                phi_11769_ = (_e2348 / _e2350);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2355 = global_6.member_22[2u];
                                                    let _e2356 = i32(_e2355);
                                                    if (_e2356 <= 0i) {
                                                        let _e2360 = clamp(_e2272, _e2284.xy, _e2284.zw);
                                                        let _e2365 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2360.x, _e2360.y, _e2240.z).xy, _e2240.z);
                                                        phi_11765_ = _e2365;
                                                        break;
                                                    }
                                                    let _e2367 = ((_e2272 / _e2275) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2368 = floor(_e2367);
                                                    let _e2369 = (_e2367 - _e2368);
                                                    let _e2371 = (_e2356 == 1i);
                                                    if _e2371 {
                                                        let _e2372 = (_e2369 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2372);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2372);
                                                        let _e2378 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2369) / _e2378) - vec2<f32>(1f, 1f));
                                                        let _e2382 = local_11[1i];
                                                        local_12[1i] = ((_e2369 / _e2382) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2386 = (_e2369 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2386);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2386);
                                                        let _e2394 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2369 * 2f)) / _e2394) - vec2<f32>(2f, 2f));
                                                        let _e2399 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2369) / _e2399);
                                                        let _e2402 = local_11[2i];
                                                        local_12[2i] = ((_e2369 / _e2402) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2407 = select(3i, 2i, _e2371);
                                                    phi_11758_ = 0f;
                                                    phi_11755_ = 0i;
                                                    loop {
                                                        let _e2409 = phi_11758_;
                                                        let _e2411 = phi_11755_;
                                                        local_59 = _e2409;
                                                        if (_e2411 < _e2407) {
                                                            phi_11764_ = _e2409;
                                                            phi_11761_ = 0i;
                                                            loop {
                                                                let _e2414 = phi_11764_;
                                                                let _e2416 = phi_11761_;
                                                                local_79 = _e2414;
                                                                if (_e2416 < _e2407) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2420 = local_12[_e2416][0u];
                                                                    let _e2423 = local_12[_e2411][1u];
                                                                    let _e2429 = clamp((_e2275 * ((_e2368 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2420, _e2423))), _e2284.xy, _e2284.zw);
                                                                    let _e2432 = local_11[_e2416][0u];
                                                                    let _e2435 = local_11[_e2411][1u];
                                                                    let _e2441 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2429.x, _e2429.y, _e2240.z).xy, _e2240.z);
                                                                    phi_11764_ = (_e2414 + ((_e2432 * _e2435) * _e2441));
                                                                    phi_11761_ = (_e2416 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4208 = local_79;
                                                            phi_11758_ = _e4208;
                                                            phi_11755_ = (_e2411 + 1i);
                                                        }
                                                    }
                                                    let _e2447 = local_59;
                                                    phi_11765_ = (_e2447 * select(0.0069444445f, 0.0625f, _e2371));
                                                    break;
                                                }
                                            }
                                            let _e2450 = phi_11765_;
                                            phi_11769_ = _e2450;
                                            break;
                                        }
                                    }
                                    let _e2452 = phi_11769_;
                                    phi_11771_ = _e2452;
                                    break;
                                }
                                let _e2453 = (_e2162 - _e2202);
                                let _e2456 = global_6.member_21[3u];
                                if (_e2453 >= u32(_e2456)) {
                                    phi_11771_ = 1f;
                                    break;
                                }
                                let _e2461 = global_6.member_27[_e2453];
                                let _e2464 = global_6.member_28[_e2453];
                                let _e2466 = _e2461.xyz;
                                let _e2469 = (_e2461.w * length((_e1181 - _e2466)));
                                let _e2472 = global_6.member_25[0u];
                                let _e2478 = global_6.member_25[1u];
                                let _e2482 = (((_e1181 + (_e1188 * (_e2469 * _e2472))) + (_e2176 * (_e2469 * _e2478))) - _e2466);
                                let _e2483 = abs(_e2482);
                                let _e2486 = (_e2483.x >= _e2483.y);
                                phi_7504_ = _e2486;
                                if _e2486 {
                                    phi_7504_ = (_e2483.x >= _e2483.z);
                                }
                                let _e2490 = phi_7504_;
                                if _e2490 {
                                    phi_11737_ = select(1i, 0i, (_e2482.x > 0f));
                                    phi_11735_ = _e2483.x;
                                } else {
                                    let _e2495 = (_e2483.y >= _e2483.z);
                                    if _e2495 {
                                        phi_11738_ = select(3i, 2i, (_e2482.y > 0f));
                                    } else {
                                        phi_11738_ = select(5i, 4i, (_e2482.z > 0f));
                                    }
                                    let _e2503 = phi_11738_;
                                    phi_11737_ = _e2503;
                                    phi_11735_ = select(_e2483.z, _e2483.y, _e2495);
                                }
                                let _e2506 = phi_11737_;
                                let _e2508 = phi_11735_;
                                if (_e2508 <= 0f) {
                                    phi_11771_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2511 = local_13[_e2506];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2514 = local_14[_e2506];
                                let _e2519 = global_6.member_24[2u];
                                let _e2522 = (vec2<f32>(dot(_e2482, _e2511), dot(_e2482, _e2514)) / vec2((_e2508 * _e2519)));
                                let _e2526 = (_e2464.z + (_e2464.w / _e2508));
                                if (_e2526 > 1f) {
                                    phi_11771_ = 1f;
                                    break;
                                }
                                let _e2541 = global_6.member_24;
                                let _e2542 = _e2541.xy;
                                let _e2544 = (_e2464.xy + (vec2<f32>(f32((_e2506 - (i32(floor((f32(_e2506) / f32(3i)))) * 3i))), f32((_e2506 / 3i))) * _e2542));
                                let _e2554 = global_6.member_25[3u];
                                let _e2556 = (_e2544 + (vec2<f32>((0.5f + (0.5f * _e2522.x)), (0.5f - (0.5f * _e2522.y))) * _e2542));
                                let _e2558 = global_6.member_22;
                                let _e2559 = _e2558.xy;
                                let _e2560 = (_e2559 * 0.5f);
                                let _e2561 = (_e2544 + _e2560);
                                let _e2563 = ((_e2544 + _e2542) - _e2560);
                                let _e2568 = vec4<f32>(_e2561.x, _e2561.y, _e2563.x, _e2563.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2572 = global_6.member_25[2u];
                                        let _e2573 = i32(_e2572);
                                        if (_e2573 > 0i) {
                                            let _e2578 = global_6.member_10[3u];
                                            let _e2586 = (fract((52.982918f * fract(dot((_e2093 + vec2((5.588238f * _e2578))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11754_ = vec2<f32>(cos(_e2586), sin(_e2586));
                                            phi_11752_ = 0f;
                                            phi_11751_ = 0f;
                                            phi_11750_ = 0i;
                                            loop {
                                                let _e2593 = phi_11754_;
                                                let _e2595 = phi_11752_;
                                                let _e2597 = phi_11751_;
                                                let _e2599 = phi_11750_;
                                                local_60 = _e2597;
                                                local_61 = _e2595;
                                                if (_e2599 < _e2573) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2603 = ((f32(_e2599) + 0.5f) * (1f / f32(_e2573)));
                                                    let _e2607 = (1f - (0.5f * _e2603));
                                                    let _e2612 = clamp((_e2556 + ((_e2593 * sqrt(_e2603)) * (_e2559 * _e2554))), _e2568.xy, _e2568.zw);
                                                    let _e2617 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2612.x, _e2612.y, _e2526).xy, _e2526);
                                                    phi_11754_ = vec2<f32>(((_e2593.x * -0.7373688f) - (_e2593.y * 0.6754903f)), ((_e2593.x * 0.6754903f) + (_e2593.y * -0.7373688f)));
                                                    phi_11752_ = (_e2595 + _e2607);
                                                    phi_11751_ = (_e2597 + (_e2607 * _e2617));
                                                    phi_11750_ = (_e2599 + 1i);
                                                }
                                            }
                                            let _e2632 = local_60;
                                            let _e2634 = local_61;
                                            phi_11753_ = (_e2632 / _e2634);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2639 = global_6.member_22[2u];
                                                let _e2640 = i32(_e2639);
                                                if (_e2640 <= 0i) {
                                                    let _e2644 = clamp(_e2556, _e2568.xy, _e2568.zw);
                                                    let _e2649 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2644.x, _e2644.y, _e2526).xy, _e2526);
                                                    phi_11749_ = _e2649;
                                                    break;
                                                }
                                                let _e2651 = ((_e2556 / _e2559) + vec2<f32>(0.5f, 0.5f));
                                                let _e2652 = floor(_e2651);
                                                let _e2653 = (_e2651 - _e2652);
                                                let _e2655 = (_e2640 == 1i);
                                                if _e2655 {
                                                    let _e2656 = (_e2653 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2656);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2656);
                                                    let _e2662 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2653) / _e2662) - vec2<f32>(1f, 1f));
                                                    let _e2666 = local_9[1i];
                                                    local_10[1i] = ((_e2653 / _e2666) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2670 = (_e2653 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2670);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2670);
                                                    let _e2678 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2653 * 2f)) / _e2678) - vec2<f32>(2f, 2f));
                                                    let _e2683 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2653) / _e2683);
                                                    let _e2686 = local_9[2i];
                                                    local_10[2i] = ((_e2653 / _e2686) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2691 = select(3i, 2i, _e2655);
                                                phi_11742_ = 0f;
                                                phi_11739_ = 0i;
                                                loop {
                                                    let _e2693 = phi_11742_;
                                                    let _e2695 = phi_11739_;
                                                    local_62 = _e2693;
                                                    if (_e2695 < _e2691) {
                                                        phi_11748_ = _e2693;
                                                        phi_11745_ = 0i;
                                                        loop {
                                                            let _e2698 = phi_11748_;
                                                            let _e2700 = phi_11745_;
                                                            local_80 = _e2698;
                                                            if (_e2700 < _e2691) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2704 = local_10[_e2700][0u];
                                                                let _e2707 = local_10[_e2695][1u];
                                                                let _e2713 = clamp((_e2559 * ((_e2652 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2704, _e2707))), _e2568.xy, _e2568.zw);
                                                                let _e2716 = local_9[_e2700][0u];
                                                                let _e2719 = local_9[_e2695][1u];
                                                                let _e2725 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2713.x, _e2713.y, _e2526).xy, _e2526);
                                                                phi_11748_ = (_e2698 + ((_e2716 * _e2719) * _e2725));
                                                                phi_11745_ = (_e2700 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4227 = local_80;
                                                        phi_11742_ = _e4227;
                                                        phi_11739_ = (_e2695 + 1i);
                                                    }
                                                }
                                                let _e2731 = local_62;
                                                phi_11749_ = (_e2731 * select(0.0069444445f, 0.0625f, _e2655));
                                                break;
                                            }
                                        }
                                        let _e2734 = phi_11749_;
                                        phi_11753_ = _e2734;
                                        break;
                                    }
                                }
                                let _e2736 = phi_11753_;
                                phi_11771_ = _e2736;
                                break;
                            }
                        }
                        let _e2738 = phi_11771_;
                        phi_11837_ = (_e2197 * _e2738);
                    }
                    let _e2741 = phi_11837_;
                    let _e2742 = dot(_e1173, _e2176);
                    local_78 = (_e2144 + (((_e1985 * max(_e2742, 0f)) * _e2741) + (_e2741 * ((pow(max(dot(_e1173, normalize((_e2176 + _e1183))), 0f), _e1993) * _e1997) * step(0f, _e2742)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4194 = local_78;
                    phi_11581_ = _e4194;
                    phi_11578_ = (_e2146 + bitcast<u32>(1i));
                }
            }
            let _e4238 = local_81;
            phi_11580_ = _e4238;
        }
        let _e2760 = phi_11580_;
        phi_11583_ = _e1985;
        phi_11579_ = _e2760;
    } else {
        let _e2761 = clamp(_e279.x, 0f, 1f);
        let _e2762 = clamp(_e276.w, 0.045f, 1f);
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1150 + _e1148) <= 0f) {
                    phi_11277_ = _e2762;
                    phi_11276_ = _e2761;
                    phi_11275_ = _e1968;
                    break;
                }
                let _e2771 = mix(1f, 0.2f, ((1f - _e2761) * clamp(((_e2762 - 0.5f) * 2.5f), 0f, 1f)));
                let _e2776 = (_e2762 * mix(1f, _e2771, (0.5f * _e1150)));
                phi_11277_ = clamp(mix(mix(mix(_e2776, min(_e2776, 0.3f), (_e1150 * 0.6f)), 0.03f, _e1146), 0.75f, _e1148), 0.045f, 1f);
                phi_11276_ = mix(mix(_e2761, 0f, _e1146), 0f, _e1148);
                phi_11275_ = ((_e1968 * mix(1f, _e2771, _e1150)) * mix(1f, 0.7f, _e1146));
                break;
            }
        }
        let _e2788 = phi_11277_;
        let _e2790 = phi_11276_;
        let _e2792 = phi_11275_;
        let _e2793 = (_e2788 * _e2788);
        let _e2795 = (_e2792 * (1f - _e2790));
        let _e2797 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2792, vec3(_e2790));
        let _e2798 = (_e1164 > 0f);
        phi_11290_ = _e1173;
        if _e2798 {
            let _e2799 = dpdx(_e1181);
            let _e2800 = dpdy(_e1181);
            let _e2801 = cross(_e2799, _e2800);
            phi_11291_ = _e1173;
            if (dot(_e2801, _e2801) > 0.00000000000000000001f) {
                phi_11291_ = normalize(((normalize(_e2801) * select(1f, -1f, (dot(_e2801, _e1183) < 0f))) + (_e1173 - _e440)));
            }
            let _e2813 = phi_11291_;
            phi_11290_ = _e2813;
        }
        let _e2815 = phi_11290_;
        let _e2817 = max(dot(_e2815, _e1183), 0.0001f);
        let _e2820 = dot(_e2815, _e1177);
        let _e2821 = clamp(_e2820, 0f, 1f);
        let _e2823 = clamp(dot(_e2815, _e1185), 0f, 1f);
        let _e2825 = clamp(dot(_e1183, _e1185), 0f, 1f);
        phi_11295_ = _e2817;
        phi_11294_ = _e2825;
        if _e2798 {
            phi_11295_ = max(_e2817, 0.5f);
            phi_11294_ = max(_e2825, 0.5f);
        }
        let _e2829 = phi_11295_;
        let _e2831 = phi_11294_;
        let _e2834 = (vec3<f32>(1f, 1f, 1f) - _e2797);
        let _e2836 = (_e2797 + (_e2834 * pow((1f - _e2831), 5f)));
        let _e2837 = (_e2793 * _e2793);
        let _e2839 = (_e2837 - 1f);
        let _e2841 = (((_e2823 * _e2823) * _e2839) + 1f);
        let _e2846 = (1f - _e2837);
        let _e2849 = sqrt((((_e2829 * _e2829) * _e2846) + _e2837));
        let _e2868 = ((((((vec3<f32>(1f, 1f, 1f) - _e2836) * _e2795) * clamp(dot(_e1173, _e1177), 0f, 1f)) + (((_e2836 * ((_e2837 / ((3.1415927f * _e2841) * _e2841)) * (0.5f / max(((_e2821 * _e2849) + (_e2829 * sqrt((((_e2821 * _e2821) * _e2846) + _e2837)))), 0.00001f)))) * 3.1415927f) * _e2821)) * _e1975) * _e1966);
        phi_11405_ = _e2868;
        if _e2798 {
            phi_11405_ = (_e2868 + (((((_e2795 * _e1975) * _e1966) * _e1164) * clamp(-(_e2820), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1183), _e1177), 0f, 1f), 3f)))));
        }
        let _e2884 = phi_11405_;
        let _e2887 = global_6.member_29[0u];
        if (_e2887 > 0.5f) {
            let _e2893 = textureSample(global_16, global_17, (((vec2<f32>(_e2829, _e2788) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2896 = global_6.member_29;
            let _e2903 = ((_e2896.z * _e1173.x) - (_e2896.w * _e1173.z));
            let _e2907 = ((_e2896.w * _e1173.x) + (_e2896.z * _e1173.z));
            let _e2911 = (1.092548f * _e2903);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1173.y), (0.488603f * _e2907), (0.488603f * _e2903), (_e2911 * _e1173.y), ((1.092548f * _e1173.y) * _e2907), (0.315392f * (((3f * _e2907) * _e2907) - 1f)), (_e2911 * _e2907), (0.546274f * ((_e2903 * _e2903) - (_e1173.y * _e1173.y))));
            phi_11313_ = vec3<f32>(0f, 0f, 0f);
            phi_11312_ = 0i;
            loop {
                let _e2926 = phi_11313_;
                let _e2928 = phi_11312_;
                local_63 = _e2926;
                if (_e2928 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2932 = textureLoad(global_15, (vec2<i32>(496i, 256i) + vec2<i32>(_e2928, 0i)), 0i);
                    let _e2935 = local_8[_e2928];
                    phi_11313_ = (_e2926 + (_e2932.xyz * _e2935));
                    phi_11312_ = (_e2928 + 1i);
                }
            }
            let _e2940 = local_63;
            let _e2944 = global_6.member_29[1u];
            let _e2947 = reflect(-(_e1183), _e2815);
            let _e2964 = vec2<f32>(((atan2(((_e2896.z * _e2947.x) - (_e2896.w * _e2947.z)), -(((_e2896.w * _e2947.x) + (_e2896.z * _e2947.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2947.y, -1f, 1f)) * 0.31830987f));
            let _e2965 = (_e2788 * 5f);
            let _e2967 = min(i32(_e2965), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2969 = local_6[_e2967];
            let _e2973 = ((_e2964 * vec2<f32>(_e2969.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2974 = floor(_e2973);
            let _e2975 = (_e2973 - _e2974);
            let _e2977 = i32(_e2974.x);
            let _e2979 = i32(_e2974.y);
            phi_11316_ = _e2977;
            if (_e2977 < 0i) {
                phi_11316_ = (_e2977 + _e2969.z);
            }
            let _e2984 = phi_11316_;
            phi_11317_ = _e2984;
            if (_e2984 >= _e2969.z) {
                phi_11317_ = (_e2984 - _e2969.z);
            }
            let _e2989 = phi_11317_;
            let _e2990 = (_e2989 + 1i);
            let _e2992 = select(_e2990, 0i, (_e2990 == _e2969.z));
            let _e2996 = min((_e2979 + 1i), (_e2969.w - 1i));
            let _e2997 = max(_e2979, 0i);
            let _e2998 = _e2969.xy;
            let _e3001 = textureLoad(global_15, (_e2998 + vec2<i32>(_e2989, _e2997)), 0i);
            let _e3005 = textureLoad(global_15, (_e2998 + vec2<i32>(_e2992, _e2997)), 0i);
            let _e3009 = textureLoad(global_15, (_e2998 + vec2<i32>(_e2989, _e2996)), 0i);
            let _e3013 = textureLoad(global_15, (_e2998 + vec2<i32>(_e2992, _e2996)), 0i);
            let _e3016 = vec3(_e2975.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3024 = local_7[(_e2967 + 1i)];
            let _e3028 = ((_e2964 * vec2<f32>(_e3024.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3029 = floor(_e3028);
            let _e3030 = (_e3028 - _e3029);
            let _e3032 = i32(_e3029.x);
            let _e3034 = i32(_e3029.y);
            phi_11323_ = _e3032;
            if (_e3032 < 0i) {
                phi_11323_ = (_e3032 + _e3024.z);
            }
            let _e3039 = phi_11323_;
            phi_11324_ = _e3039;
            if (_e3039 >= _e3024.z) {
                phi_11324_ = (_e3039 - _e3024.z);
            }
            let _e3044 = phi_11324_;
            let _e3045 = (_e3044 + 1i);
            let _e3047 = select(_e3045, 0i, (_e3045 == _e3024.z));
            let _e3051 = min((_e3034 + 1i), (_e3024.w - 1i));
            let _e3052 = max(_e3034, 0i);
            let _e3053 = _e3024.xy;
            let _e3056 = textureLoad(global_15, (_e3053 + vec2<i32>(_e3044, _e3052)), 0i);
            let _e3060 = textureLoad(global_15, (_e3053 + vec2<i32>(_e3047, _e3052)), 0i);
            let _e3064 = textureLoad(global_15, (_e3053 + vec2<i32>(_e3044, _e3051)), 0i);
            let _e3068 = textureLoad(global_15, (_e3053 + vec2<i32>(_e3047, _e3051)), 0i);
            let _e3071 = vec3(_e3030.x);
            phi_11367_ = (max(_e2940, vec3<f32>(0f, 0f, 0f)) * _e2944);
            phi_11355_ = _e2893.xy;
            phi_11331_ = (mix(mix(mix(_e3001.xyz, _e3005.xyz, _e3016), mix(_e3009.xyz, _e3013.xyz, _e3016), vec3(_e2975.y)), mix(mix(_e3056.xyz, _e3060.xyz, _e3071), mix(_e3064.xyz, _e3068.xyz, _e3071), vec3(_e3030.y)), vec3((_e2965 - f32(_e2967)))) * _e2944);
        } else {
            let _e3083 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2788) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3096 = global_6.member_9;
            let _e3097 = _e3096.xyz;
            let _e3099 = global_6.member_8;
            let _e3100 = _e3099.xyz;
            let _e3108 = global_6.member_8[3u];
            let _e3109 = (mix(_e3097, _e3100, vec3(((_e1173.y * 0.5f) + 0.5f))) * _e3108);
            phi_11367_ = _e3109;
            phi_11355_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3083.x * _e3083.x), exp2((-9.28f * _e2829))) * _e3083.x) + _e3083.y)) + _e3083.zw);
            phi_11331_ = mix((mix(_e3097, _e3100, vec3(((reflect(-(_e1183), _e2815).y * 0.5f) + 0.5f))) * _e3108), _e3109, vec3(_e2788));
        }
        let _e3121 = phi_11367_;
        let _e3123 = phi_11355_;
        let _e3125 = phi_11331_;
        let _e3128 = global_28.member_6[3u];
        let _e3129 = (_e3128 > 0.5f);
        phi_3841_ = _e3129;
        if _e3129 {
            let _e3132 = global_6.member_33[2u];
            phi_3841_ = (_e3132 > 0.5f);
        }
        let _e3135 = phi_3841_;
        phi_11376_ = _e3125;
        if _e3135 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3138 = global_6.member_31;
                    let _e3139 = _e3138.xyz;
                    let _e3142 = global_6.member_33[0u];
                    let _e3147 = global_6.member_31[3u];
                    let _e3156 = global_6.member_32[1u];
                    let _e3162 = global_6.member_32[0u];
                    let _e3165 = (((_e3162 * (1f - smoothstep((_e3142 * 0.5f), _e3142, abs((dot(_e3139, _e1181) - _e3147))))) * smoothstep(0.5f, 0.9f, dot(_e1188, _e3139))) * (1f - smoothstep((_e3156 * 0.5f), _e3156, _e2788)));
                    if (_e3165 <= 0f) {
                        phi_11352_ = _e3125;
                        break;
                    }
                    let _e3172 = global_6.member_32[3u];
                    let _e3174 = (_e1181 + ((_e1173 - (_e3139 * dot(_e1173, _e3139))) * _e3172));
                    let _e3176 = global_6.member_30;
                    let _e3181 = (_e3176 * vec4<f32>(_e3174.x, _e3174.y, _e3174.z, 1f));
                    let _e3193 = global_6.member_32[2u];
                    phi_11351_ = 0f;
                    phi_11350_ = vec3<f32>(0f, 0f, 0f);
                    phi_11349_ = 0i;
                    loop {
                        let _e3196 = phi_11351_;
                        let _e3198 = phi_11350_;
                        let _e3200 = phi_11349_;
                        local_64 = _e3198;
                        local_65 = _e3196;
                        if (_e3200 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3202 = f32(_e3200);
                            let _e3207 = (_e3202 * 2.3999631f);
                            let _e3211 = global_6.member_33[1u];
                            let _e3216 = ((((vec2<f32>(_e3181.x, -(_e3181.y)) / vec2(_e3181.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3207) * _e3211), sin(_e3207)) * (sqrt(((_e3202 + 0.5f) * 0.083333336f)) * (_e3193 * _e2788))));
                            let _e3218 = min(_e3216, (vec2<f32>(1f, 1f) - _e3216));
                            let _e3222 = smoothstep(0f, 0.04f, min(_e3218.x, _e3218.y));
                            let _e3224 = textureSampleLevel(global_23, global_2, clamp(_e3216, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3225 = _e3224.xyz;
                            phi_11351_ = (_e3196 + (_e3224.w * _e3222));
                            phi_11350_ = (_e3198 + ((_e3225 / (vec3<f32>(1f, 1f, 1f) - min(_e3225, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3222));
                            phi_11349_ = (_e3200 + 1i);
                        }
                    }
                    let _e3236 = local_64;
                    let _e3239 = local_65;
                    phi_11352_ = mix(_e3125, ((_e3236 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3125 * (1f - (_e3239 * 0.083333336f)))), vec3(_e3165));
                    break;
                }
            }
            let _e3247 = phi_11352_;
            phi_11376_ = _e3247;
        }
        let _e3249 = phi_11376_;
        let _e3254 = ((_e2797 * _e3123.x) + vec3(_e3123.y));
        let _e3261 = (_e2884 + (((((vec3<f32>(1f, 1f, 1f) - _e3254) * _e2795) * _e3121) + (_e3254 * _e3249)) * _e1982));
        let _e3264 = global_6.member_13[3u];
        phi_11582_ = _e3261;
        if (_e3264 > 0.5f) {
            let _e3267 = global_6.member_11;
            let _e3272 = global_6.member_11[3u];
            let _e3274 = global_9;
            let _e3275 = _e3274.xy;
            let _e3277 = global_6.member_12;
            let _e3282 = global_6.member_13;
            let _e3285 = clamp(floor((_e3275 * _e3277.xy)), vec2<f32>(0f, 0f), (_e3282.xy - vec2<f32>(1f, 1f)));
            let _e3290 = global_6.member_12[2u];
            let _e3294 = global_6.member_12[3u];
            let _e3299 = global_6.member_13[2u];
            let _e3304 = global_6.member_13[1u];
            let _e3310 = global_6.member_13[0u];
            let _e3314 = u32(((((clamp(floor(((log2(max((dot(_e3267.xyz, _e1181) + _e3272), 0.000001f)) * _e3290) + _e3294)), 0f, (_e3299 - 1f)) * _e3304) + _e3285.y) * _e3310) + _e3285.x));
            let _e3321 = global_21.member[(_e3314 >> bitcast<u32>(2i))][(_e3314 & 3u)];
            let _e3322 = (_e3321 & 65535u);
            phi_11527_ = _e3261;
            phi_11408_ = _e3322;
            loop {
                let _e3326 = phi_11527_;
                let _e3328 = phi_11408_;
                local_85 = _e3326;
                if (_e3328 < (_e3322 + (_e3321 >> bitcast<u32>(16i)))) {
                    let _e3331 = (_e3328 / 3u);
                    let _e3338 = global_22.member[(_e3331 >> bitcast<u32>(2i))][(_e3331 & 3u)];
                    let _e3344 = ((_e3338 >> bitcast<u32>(((_e3328 - (_e3331 * 3u)) * 10u))) & 1023u);
                    let _e3347 = global_18.member[_e3344];
                    let _e3349 = (_e3347.xyz - _e1181);
                    let _e3350 = dot(_e3349, _e3349);
                    let _e3352 = (_e3350 * _e3347.w);
                    let _e3355 = clamp((1f - (_e3352 * _e3352)), 0f, 1f);
                    let _e3358 = (_e3349 * inverseSqrt(max(_e3350, 0.00000001f)));
                    let _e3361 = global_19.member[_e3344];
                    let _e3364 = global_20.member[_e3344];
                    let _e3372 = clamp(((dot(-(_e3358), _e3364.xyz) * _e3361.w) + _e3364.w), 0f, 1f);
                    let _e3379 = (_e3361.xyz * ((((_e3355 * _e3355) * _e3372) * _e3372) / max(_e3350, 0.0001f)));
                    phi_11525_ = _e3379;
                    if _e1191 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3383 = global_6.member_21[2u];
                                let _e3384 = u32(_e3383);
                                if (_e3344 < _e3384) {
                                    let _e3388 = global_6.member_26[_e3344];
                                    let _e3391 = global_6.member_15[_e3344];
                                    let _e3400 = (_e3388.z * max((_e3391 * vec4<f32>(_e1181.x, _e1181.y, _e1181.z, 1f)).w, 0f));
                                    let _e3403 = global_6.member_25[0u];
                                    let _e3409 = global_6.member_25[1u];
                                    let _e3412 = ((_e1181 + (_e1188 * (_e3400 * _e3403))) + (_e3358 * (_e3400 * _e3409)));
                                    let _e3417 = (_e3391 * vec4<f32>(_e3412.x, _e3412.y, _e3412.z, 1f));
                                    if (_e3417.w <= 0f) {
                                        phi_11445_ = 1f;
                                        break;
                                    }
                                    let _e3422 = (_e3417.xyz / vec3(_e3417.w));
                                    let _e3424 = (_e3422.x < 0f);
                                    phi_9455_ = _e3424;
                                    if !(_e3424) {
                                        phi_9455_ = (_e3422.x > 1f);
                                    }
                                    let _e3428 = phi_9455_;
                                    phi_9462_ = _e3428;
                                    if !(_e3428) {
                                        phi_9462_ = (_e3422.y < 0f);
                                    }
                                    let _e3433 = phi_9462_;
                                    phi_9469_ = _e3433;
                                    if !(_e3433) {
                                        phi_9469_ = (_e3422.y > 1f);
                                    }
                                    let _e3438 = phi_9469_;
                                    phi_9476_ = _e3438;
                                    if !(_e3438) {
                                        phi_9476_ = (_e3422.z > 1f);
                                    }
                                    let _e3443 = phi_9476_;
                                    if _e3443 {
                                        phi_11445_ = 1f;
                                        break;
                                    }
                                    let _e3446 = _e3388.xy;
                                    let _e3448 = global_6.member_23;
                                    let _e3449 = _e3448.zw;
                                    let _e3452 = global_6.member_25[3u];
                                    let _e3454 = (_e3446 + (_e3422.xy * _e3449));
                                    let _e3456 = global_6.member_22;
                                    let _e3457 = _e3456.xy;
                                    let _e3458 = (_e3457 * 0.5f);
                                    let _e3459 = (_e3446 + _e3458);
                                    let _e3461 = ((_e3446 + _e3449) - _e3458);
                                    let _e3466 = vec4<f32>(_e3459.x, _e3459.y, _e3461.x, _e3461.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3470 = global_6.member_25[2u];
                                            let _e3471 = i32(_e3470);
                                            if (_e3471 > 0i) {
                                                let _e3476 = global_6.member_10[3u];
                                                let _e3484 = (fract((52.982918f * fract(dot((_e3275 + vec2((5.588238f * _e3476))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11444_ = vec2<f32>(cos(_e3484), sin(_e3484));
                                                phi_11442_ = 0f;
                                                phi_11441_ = 0f;
                                                phi_11440_ = 0i;
                                                loop {
                                                    let _e3491 = phi_11444_;
                                                    let _e3493 = phi_11442_;
                                                    let _e3495 = phi_11441_;
                                                    let _e3497 = phi_11440_;
                                                    local_66 = _e3495;
                                                    local_67 = _e3493;
                                                    if (_e3497 < _e3471) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3501 = ((f32(_e3497) + 0.5f) * (1f / f32(_e3471)));
                                                        let _e3505 = (1f - (0.5f * _e3501));
                                                        let _e3510 = clamp((_e3454 + ((_e3491 * sqrt(_e3501)) * (_e3457 * _e3452))), _e3466.xy, _e3466.zw);
                                                        let _e3515 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3510.x, _e3510.y, _e3422.z).xy, _e3422.z);
                                                        phi_11444_ = vec2<f32>(((_e3491.x * -0.7373688f) - (_e3491.y * 0.6754903f)), ((_e3491.x * 0.6754903f) + (_e3491.y * -0.7373688f)));
                                                        phi_11442_ = (_e3493 + _e3505);
                                                        phi_11441_ = (_e3495 + (_e3505 * _e3515));
                                                        phi_11440_ = (_e3497 + 1i);
                                                    }
                                                }
                                                let _e3530 = local_66;
                                                let _e3532 = local_67;
                                                phi_11443_ = (_e3530 / _e3532);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3537 = global_6.member_22[2u];
                                                    let _e3538 = i32(_e3537);
                                                    if (_e3538 <= 0i) {
                                                        let _e3542 = clamp(_e3454, _e3466.xy, _e3466.zw);
                                                        let _e3547 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3542.x, _e3542.y, _e3422.z).xy, _e3422.z);
                                                        phi_11439_ = _e3547;
                                                        break;
                                                    }
                                                    let _e3549 = ((_e3454 / _e3457) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3550 = floor(_e3549);
                                                    let _e3551 = (_e3549 - _e3550);
                                                    let _e3553 = (_e3538 == 1i);
                                                    if _e3553 {
                                                        let _e3554 = (_e3551 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3554);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3554);
                                                        let _e3560 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3551) / _e3560) - vec2<f32>(1f, 1f));
                                                        let _e3564 = local_2[1i];
                                                        local_3[1i] = ((_e3551 / _e3564) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3568 = (_e3551 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3568);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3568);
                                                        let _e3576 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3551 * 2f)) / _e3576) - vec2<f32>(2f, 2f));
                                                        let _e3581 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3551) / _e3581);
                                                        let _e3584 = local_2[2i];
                                                        local_3[2i] = ((_e3551 / _e3584) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3589 = select(3i, 2i, _e3553);
                                                    phi_11432_ = 0f;
                                                    phi_11429_ = 0i;
                                                    loop {
                                                        let _e3591 = phi_11432_;
                                                        let _e3593 = phi_11429_;
                                                        local_68 = _e3591;
                                                        if (_e3593 < _e3589) {
                                                            phi_11438_ = _e3591;
                                                            phi_11435_ = 0i;
                                                            loop {
                                                                let _e3596 = phi_11438_;
                                                                let _e3598 = phi_11435_;
                                                                local_83 = _e3596;
                                                                if (_e3598 < _e3589) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3602 = local_3[_e3598][0u];
                                                                    let _e3605 = local_3[_e3593][1u];
                                                                    let _e3611 = clamp((_e3457 * ((_e3550 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3602, _e3605))), _e3466.xy, _e3466.zw);
                                                                    let _e3614 = local_2[_e3598][0u];
                                                                    let _e3617 = local_2[_e3593][1u];
                                                                    let _e3623 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3611.x, _e3611.y, _e3422.z).xy, _e3422.z);
                                                                    phi_11438_ = (_e3596 + ((_e3614 * _e3617) * _e3623));
                                                                    phi_11435_ = (_e3598 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4281 = local_83;
                                                            phi_11432_ = _e4281;
                                                            phi_11429_ = (_e3593 + 1i);
                                                        }
                                                    }
                                                    let _e3629 = local_68;
                                                    phi_11439_ = (_e3629 * select(0.0069444445f, 0.0625f, _e3553));
                                                    break;
                                                }
                                            }
                                            let _e3632 = phi_11439_;
                                            phi_11443_ = _e3632;
                                            break;
                                        }
                                    }
                                    let _e3634 = phi_11443_;
                                    phi_11445_ = _e3634;
                                    break;
                                }
                                let _e3635 = (_e3344 - _e3384);
                                let _e3638 = global_6.member_21[3u];
                                if (_e3635 >= u32(_e3638)) {
                                    phi_11445_ = 1f;
                                    break;
                                }
                                let _e3643 = global_6.member_27[_e3635];
                                let _e3646 = global_6.member_28[_e3635];
                                let _e3648 = _e3643.xyz;
                                let _e3651 = (_e3643.w * length((_e1181 - _e3648)));
                                let _e3654 = global_6.member_25[0u];
                                let _e3660 = global_6.member_25[1u];
                                let _e3664 = (((_e1181 + (_e1188 * (_e3651 * _e3654))) + (_e3358 * (_e3651 * _e3660))) - _e3648);
                                let _e3665 = abs(_e3664);
                                let _e3668 = (_e3665.x >= _e3665.y);
                                phi_9548_ = _e3668;
                                if _e3668 {
                                    phi_9548_ = (_e3665.x >= _e3665.z);
                                }
                                let _e3672 = phi_9548_;
                                if _e3672 {
                                    phi_11411_ = select(1i, 0i, (_e3664.x > 0f));
                                    phi_11409_ = _e3665.x;
                                } else {
                                    let _e3677 = (_e3665.y >= _e3665.z);
                                    if _e3677 {
                                        phi_11412_ = select(3i, 2i, (_e3664.y > 0f));
                                    } else {
                                        phi_11412_ = select(5i, 4i, (_e3664.z > 0f));
                                    }
                                    let _e3685 = phi_11412_;
                                    phi_11411_ = _e3685;
                                    phi_11409_ = select(_e3665.z, _e3665.y, _e3677);
                                }
                                let _e3688 = phi_11411_;
                                let _e3690 = phi_11409_;
                                if (_e3690 <= 0f) {
                                    phi_11445_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3693 = local_4[_e3688];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3696 = local_5[_e3688];
                                let _e3701 = global_6.member_24[2u];
                                let _e3704 = (vec2<f32>(dot(_e3664, _e3693), dot(_e3664, _e3696)) / vec2((_e3690 * _e3701)));
                                let _e3708 = (_e3646.z + (_e3646.w / _e3690));
                                if (_e3708 > 1f) {
                                    phi_11445_ = 1f;
                                    break;
                                }
                                let _e3723 = global_6.member_24;
                                let _e3724 = _e3723.xy;
                                let _e3726 = (_e3646.xy + (vec2<f32>(f32((_e3688 - (i32(floor((f32(_e3688) / f32(3i)))) * 3i))), f32((_e3688 / 3i))) * _e3724));
                                let _e3736 = global_6.member_25[3u];
                                let _e3738 = (_e3726 + (vec2<f32>((0.5f + (0.5f * _e3704.x)), (0.5f - (0.5f * _e3704.y))) * _e3724));
                                let _e3740 = global_6.member_22;
                                let _e3741 = _e3740.xy;
                                let _e3742 = (_e3741 * 0.5f);
                                let _e3743 = (_e3726 + _e3742);
                                let _e3745 = ((_e3726 + _e3724) - _e3742);
                                let _e3750 = vec4<f32>(_e3743.x, _e3743.y, _e3745.x, _e3745.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3754 = global_6.member_25[2u];
                                        let _e3755 = i32(_e3754);
                                        if (_e3755 > 0i) {
                                            let _e3760 = global_6.member_10[3u];
                                            let _e3768 = (fract((52.982918f * fract(dot((_e3275 + vec2((5.588238f * _e3760))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11428_ = vec2<f32>(cos(_e3768), sin(_e3768));
                                            phi_11426_ = 0f;
                                            phi_11425_ = 0f;
                                            phi_11424_ = 0i;
                                            loop {
                                                let _e3775 = phi_11428_;
                                                let _e3777 = phi_11426_;
                                                let _e3779 = phi_11425_;
                                                let _e3781 = phi_11424_;
                                                local_69 = _e3779;
                                                local_70 = _e3777;
                                                if (_e3781 < _e3755) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3785 = ((f32(_e3781) + 0.5f) * (1f / f32(_e3755)));
                                                    let _e3789 = (1f - (0.5f * _e3785));
                                                    let _e3794 = clamp((_e3738 + ((_e3775 * sqrt(_e3785)) * (_e3741 * _e3736))), _e3750.xy, _e3750.zw);
                                                    let _e3799 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3794.x, _e3794.y, _e3708).xy, _e3708);
                                                    phi_11428_ = vec2<f32>(((_e3775.x * -0.7373688f) - (_e3775.y * 0.6754903f)), ((_e3775.x * 0.6754903f) + (_e3775.y * -0.7373688f)));
                                                    phi_11426_ = (_e3777 + _e3789);
                                                    phi_11425_ = (_e3779 + (_e3789 * _e3799));
                                                    phi_11424_ = (_e3781 + 1i);
                                                }
                                            }
                                            let _e3814 = local_69;
                                            let _e3816 = local_70;
                                            phi_11427_ = (_e3814 / _e3816);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3821 = global_6.member_22[2u];
                                                let _e3822 = i32(_e3821);
                                                if (_e3822 <= 0i) {
                                                    let _e3826 = clamp(_e3738, _e3750.xy, _e3750.zw);
                                                    let _e3831 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3826.x, _e3826.y, _e3708).xy, _e3708);
                                                    phi_11423_ = _e3831;
                                                    break;
                                                }
                                                let _e3833 = ((_e3738 / _e3741) + vec2<f32>(0.5f, 0.5f));
                                                let _e3834 = floor(_e3833);
                                                let _e3835 = (_e3833 - _e3834);
                                                let _e3837 = (_e3822 == 1i);
                                                if _e3837 {
                                                    let _e3838 = (_e3835 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3838);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3838);
                                                    let _e3844 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3835) / _e3844) - vec2<f32>(1f, 1f));
                                                    let _e3848 = local[1i];
                                                    local_1[1i] = ((_e3835 / _e3848) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3852 = (_e3835 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3852);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3852);
                                                    let _e3860 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3835 * 2f)) / _e3860) - vec2<f32>(2f, 2f));
                                                    let _e3865 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3835) / _e3865);
                                                    let _e3868 = local[2i];
                                                    local_1[2i] = ((_e3835 / _e3868) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3873 = select(3i, 2i, _e3837);
                                                phi_11416_ = 0f;
                                                phi_11413_ = 0i;
                                                loop {
                                                    let _e3875 = phi_11416_;
                                                    let _e3877 = phi_11413_;
                                                    local_71 = _e3875;
                                                    if (_e3877 < _e3873) {
                                                        phi_11422_ = _e3875;
                                                        phi_11419_ = 0i;
                                                        loop {
                                                            let _e3880 = phi_11422_;
                                                            let _e3882 = phi_11419_;
                                                            local_84 = _e3880;
                                                            if (_e3882 < _e3873) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3886 = local_1[_e3882][0u];
                                                                let _e3889 = local_1[_e3877][1u];
                                                                let _e3895 = clamp((_e3741 * ((_e3834 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3886, _e3889))), _e3750.xy, _e3750.zw);
                                                                let _e3898 = local[_e3882][0u];
                                                                let _e3901 = local[_e3877][1u];
                                                                let _e3907 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3895.x, _e3895.y, _e3708).xy, _e3708);
                                                                phi_11422_ = (_e3880 + ((_e3898 * _e3901) * _e3907));
                                                                phi_11419_ = (_e3882 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4300 = local_84;
                                                        phi_11416_ = _e4300;
                                                        phi_11413_ = (_e3877 + 1i);
                                                    }
                                                }
                                                let _e3913 = local_71;
                                                phi_11423_ = (_e3913 * select(0.0069444445f, 0.0625f, _e3837));
                                                break;
                                            }
                                        }
                                        let _e3916 = phi_11423_;
                                        phi_11427_ = _e3916;
                                        break;
                                    }
                                }
                                let _e3918 = phi_11427_;
                                phi_11445_ = _e3918;
                                break;
                            }
                        }
                        let _e3920 = phi_11445_;
                        phi_11525_ = (_e3379 * _e3920);
                    }
                    let _e3923 = phi_11525_;
                    let _e3925 = normalize((_e3358 + _e1183));
                    let _e3927 = clamp(dot(_e1173, _e3358), 0f, 1f);
                    let _e3929 = clamp(dot(_e1173, _e3925), 0f, 1f);
                    let _e3935 = (_e2797 + (_e2834 * pow((1f - clamp(dot(_e1183, _e3925), 0f, 1f)), 5f)));
                    let _e3938 = (((_e3929 * _e3929) * _e2839) + 1f);
                    local_82 = (_e3326 + (((((vec3<f32>(1f, 1f, 1f) - _e3935) * _e2795) + ((_e3935 * ((_e2837 / ((3.1415927f * _e3938) * _e3938)) * (0.5f / max(((_e3927 * _e2849) + (_e2829 * sqrt((((_e3927 * _e3927) * _e2846) + _e2837)))), 0.00001f)))) * 3.1415927f)) * _e3927) * _e3923));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4267 = local_82;
                    phi_11527_ = _e4267;
                    phi_11408_ = (_e3328 + bitcast<u32>(1i));
                }
            }
            let _e4311 = local_85;
            phi_11582_ = _e4311;
        }
        let _e3963 = phi_11582_;
        phi_11583_ = _e2792;
        phi_11579_ = _e3963;
    }
    let _e3965 = phi_11583_;
    let _e3967 = phi_11579_;
    let _e3970 = global_28.member_1[1u];
    let _e3974 = -(length(_e1182));
    let _e3977 = global_6.member_7[3u];
    let _e3983 = global_6.member_9[3u];
    phi_11628_ = (1f - exp((_e3974 * _e3977)));
    if (_e3983 != 0f) {
        let _e3987 = (_e3983 * (_e1181 - _e1180).y);
        if (abs(_e3987) < 0.0001f) {
            phi_11625_ = (1f - (0.5f * _e3987));
        } else {
            phi_11625_ = ((1f - exp(min(-(_e3987), 60f))) / _e3987);
        }
        let _e3998 = phi_11625_;
        let _e4002 = global_6.member_6[1u];
        let _e4005 = global_6.member_6[3u];
        phi_11628_ = (1f - exp(((_e3974 * (_e3977 * exp(min((-(_e3983) * (_e4002 - _e4005)), 30f)))) * _e3998)));
    }
    let _e4016 = phi_11628_;
    let _e4018 = global_6.member_7;
    let _e4021 = mix(mix(_e3967, _e3965, vec3(_e3970)), _e4018.xyz, vec3(_e4016));
    let _e4024 = global_6.member_33[3u];
    phi_11629_ = _e4021;
    if (_e4024 > 0.5f) {
        phi_11629_ = (_e4021 / (vec3<f32>(1f, 1f, 1f) + _e4021));
    }
    let _e4029 = phi_11629_;
    global_30 = vec4<f32>(_e4029.x, _e4029.y, _e4029.z, _e430);
    let _e4034 = global_32;
    let _e4035 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4035.w <= 0f) {
                phi_11734_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_11734_ = (((_e4035.xy / vec2(_e4035.w)) - (_e4034.xy / vec2(_e4034.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4049 = phi_11734_;
    global_31 = _e4049;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(3) param_5: vec4<f32>, @location(8) param_6: vec4<f32>, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_12 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_24 = param_4;
    global_25 = param_5;
    global_27 = param_6;
    global_29 = param_7;
    global_32 = param_8;
    global_33 = param_9;
    function_();
    let _e22 = global_30;
    let _e23 = global_31;
    return FragmentOutput(_e22, _e23);
}
