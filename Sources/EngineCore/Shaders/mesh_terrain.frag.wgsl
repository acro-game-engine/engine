// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 27b2791cecd48458
// glsl-fnv1a64: 1ae9cada3c0054df

diagnostic(off, derivative_uniformity);

struct type_17 {
    member: array<vec4<f32>>,
}

struct type_27 {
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
}

struct type_42 {
    member: array<u32>,
}

struct type_48 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
    member: array<vec4<u32>, 1024>,
}

struct type_57 {
    member: vec4<f32>,
}

struct type_60 {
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
var<storage> global: type_17;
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
var<uniform> global_6: type_27;
@group(1) @binding(1) 
var global_7: sampler_comparison;
@group(1) @binding(0) 
var global_8: texture_depth_2d;
var<private> global_9: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_10: type_42;
@group(2) @binding(14) 
var global_11: texture_2d<f32>;
@group(2) @binding(15) 
var global_12: texture_2d<f32>;
@group(2) @binding(23) 
var global_13: sampler;
@group(2) @binding(3) 
var<uniform> global_14: type_48;
var<private> global_15: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_16: type_48;
@group(2) @binding(5) 
var<uniform> global_17: type_48;
@group(2) @binding(6) 
var<uniform> global_18: type_53;
@group(2) @binding(7) 
var<uniform> global_19: type_53;
@group(2) @binding(12) 
var global_20: texture_2d<f32>;
var<private> global_21: vec2<f32>;
var<private> global_22: vec3<f32>;
var<private> global_23: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_24: type_57;
var<private> global_25: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_26: type_60;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec2<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec4<f32>;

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
    var local_22: vec4<f32>;
    var local_23: vec4<f32>;
    var phi_8772_: vec4<f32>;
    var phi_8784_: f32;
    var phi_8781_: vec3<f32>;
    var phi_8777_: vec3<f32>;
    var phi_8773_: i32;
    var phi_8774_: f32;
    var phi_8778_: vec3<f32>;
    var phi_9590_: f32;
    var phi_9589_: vec3<f32>;
    var phi_9587_: vec3<f32>;
    var local_24: f32;
    var local_25: f32;
    var phi_8788_: f32;
    var local_26: vec3<f32>;
    var local_27: vec3<f32>;
    var phi_8794_: vec3<f32>;
    var phi_2682_: bool;
    var phi_8800_: vec3<f32>;
    var phi_8797_: f32;
    var phi_2739_: bool;
    var phi_8910_: vec3<f32>;
    var phi_8801_: i32;
    var phi_3831_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_8803_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_4021_: bool;
    var phi_4028_: bool;
    var phi_4035_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_8820_: vec2<f32>;
    var phi_8818_: f32;
    var phi_8817_: f32;
    var phi_8816_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_8808_: f32;
    var phi_8805_: i32;
    var phi_8814_: f32;
    var phi_8811_: i32;
    var local_38: f32;
    var phi_8815_: f32;
    var phi_8819_: f32;
    var phi_8821_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_8832_: f32;
    var phi_4507_: bool;
    var phi_4514_: bool;
    var phi_4521_: bool;
    var local_43: f32;
    var phi_8850_: vec2<f32>;
    var phi_8848_: f32;
    var phi_8847_: f32;
    var phi_8846_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_8838_: f32;
    var phi_8835_: i32;
    var phi_8844_: f32;
    var phi_8841_: i32;
    var local_46: f32;
    var phi_8845_: f32;
    var phi_8849_: f32;
    var phi_8851_: f32;
    var phi_8877_: f32;
    var phi_8874_: vec3<f32>;
    var phi_8876_: f32;
    var phi_8873_: vec3<f32>;
    var phi_8879_: vec3<f32>;
    var phi_8878_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_8939_: f32;
    var phi_8938_: f32;
    var phi_8937_: f32;
    var phi_8936_: i32;
    var phi_8946_: f32;
    var phi_8954_: f32;
    var phi_8950_: f32;
    var phi_8945_: f32;
    var phi_8941_: i32;
    var phi_9593_: f32;
    var phi_5010_: bool;
    var phi_5018_: bool;
    var local_49: f32;
    var phi_9597_: f32;
    var phi_9605_: f32;
    var phi_9604_: f32;
    var phi_9602_: f32;
    var phi_9594_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_8940_: f32;
    var phi_8959_: f32;
    var phi_9034_: f32;
    var phi_9033_: f32;
    var phi_9012_: vec3<f32>;
    var phi_9110_: f32;
    var phi_9289_: vec3<f32>;
    var phi_9288_: i32;
    var local_54: vec3<f32>;
    var phi_9290_: vec3<f32>;
    var phi_9300_: vec3<f32>;
    var phi_9297_: u32;
    var phi_5500_: bool;
    var phi_5507_: bool;
    var phi_5514_: bool;
    var phi_5521_: bool;
    var phi_9477_: vec2<f32>;
    var phi_9475_: f32;
    var phi_9474_: f32;
    var phi_9473_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_9465_: f32;
    var phi_9462_: i32;
    var phi_9471_: f32;
    var phi_9468_: i32;
    var local_57: f32;
    var phi_9472_: f32;
    var phi_9476_: f32;
    var phi_5593_: bool;
    var phi_9445_: i32;
    var phi_9444_: i32;
    var phi_9442_: f32;
    var phi_9461_: vec2<f32>;
    var phi_9459_: f32;
    var phi_9458_: f32;
    var phi_9457_: i32;
    var local_58: f32;
    var local_59: f32;
    var phi_9449_: f32;
    var phi_9446_: i32;
    var phi_9455_: f32;
    var phi_9452_: i32;
    var local_60: f32;
    var phi_9456_: f32;
    var phi_9460_: f32;
    var phi_9478_: f32;
    var phi_9544_: vec3<f32>;
    var phi_9299_: vec3<f32>;
    var phi_9025_: vec3<f32>;
    var phi_9024_: vec3<f32>;
    var phi_9029_: f32;
    var phi_9028_: f32;
    var phi_9124_: vec3<f32>;
    var phi_9042_: vec3<f32>;
    var phi_9041_: i32;
    var local_61: vec3<f32>;
    var phi_9044_: i32;
    var phi_9045_: i32;
    var phi_9051_: i32;
    var phi_9052_: i32;
    var phi_9087_: vec3<f32>;
    var phi_9075_: vec2<f32>;
    var phi_9059_: vec3<f32>;
    var phi_3182_: bool;
    var phi_9071_: f32;
    var phi_9070_: vec3<f32>;
    var phi_9069_: i32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var phi_9072_: vec3<f32>;
    var phi_9096_: vec3<f32>;
    var phi_9246_: vec3<f32>;
    var phi_9127_: u32;
    var phi_7488_: bool;
    var phi_7495_: bool;
    var phi_7502_: bool;
    var phi_7509_: bool;
    var phi_9163_: vec2<f32>;
    var phi_9161_: f32;
    var phi_9160_: f32;
    var phi_9159_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_9151_: f32;
    var phi_9148_: i32;
    var phi_9157_: f32;
    var phi_9154_: i32;
    var local_66: f32;
    var phi_9158_: f32;
    var phi_9162_: f32;
    var phi_7581_: bool;
    var phi_9131_: i32;
    var phi_9130_: i32;
    var phi_9128_: f32;
    var phi_9147_: vec2<f32>;
    var phi_9145_: f32;
    var phi_9144_: f32;
    var phi_9143_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_9135_: f32;
    var phi_9132_: i32;
    var phi_9141_: f32;
    var phi_9138_: i32;
    var local_69: f32;
    var phi_9142_: f32;
    var phi_9146_: f32;
    var phi_9164_: f32;
    var phi_9244_: vec3<f32>;
    var phi_9301_: vec3<f32>;
    var phi_9298_: vec3<f32>;
    var phi_9344_: f32;
    var phi_9347_: f32;
    var phi_9348_: vec3<f32>;
    var phi_9441_: vec2<f32>;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: vec3<f32>;
    var local_77: f32;
    var local_78: f32;
    var local_79: vec3<f32>;
    var local_80: vec3<f32>;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;

    let _e219 = global_21;
    let _e222 = global.member[0i];
    let _e225 = global.member[1i];
    let _e228 = global.member[2i];
    let _e231 = i32((_e222.x + 0.5f));
    let _e239 = ((_e219 * _e222.z) + vec2(_e222.w));
    let _e240 = textureSampleLevel(global_1, global_2, _e239, 0f);
    local_22 = _e240;
    if (_e231 > 4i) {
        let _e242 = textureSampleLevel(global_3, global_2, _e239, 0f);
        phi_8772_ = _e242;
    } else {
        phi_8772_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e244 = phi_8772_;
    local_23 = _e244;
    let _e247 = ((_e219 - vec2<f32>(0.5f, 0.5f)) * _e225.xy);
    let _e248 = dpdx(_e247);
    let _e249 = dpdy(_e247);
    phi_8784_ = 0f;
    phi_8781_ = vec3<f32>(0f, 0f, 0f);
    phi_8777_ = vec3<f32>(0f, 0f, 0f);
    phi_8773_ = 0i;
    loop {
        let _e251 = phi_8784_;
        let _e253 = phi_8781_;
        let _e255 = phi_8777_;
        let _e257 = phi_8773_;
        local_24 = _e251;
        local_25 = _e251;
        local_26 = _e255;
        local_27 = _e253;
        if (_e257 < 8i) {
            if (_e257 >= _e231) {
                break;
            }
            if (_e257 < 4i) {
                let _e262 = local_22[_e257];
                phi_8774_ = _e262;
            } else {
                let _e265 = local_23[(_e257 - 4i)];
                phi_8774_ = _e265;
            }
            let _e267 = phi_8774_;
            if (_e267 < 0.001953125f) {
                phi_9590_ = _e251;
                phi_9589_ = _e253;
                phi_9587_ = _e255;
                continue;
            }
            let _e281 = global.member[(3i + (_e257 / 4i))][(_e257 - (i32(floor((f32(_e257) / f32(4i)))) * 4i))];
            let _e283 = (_e248 * _e281);
            let _e284 = (_e249 * _e281);
            let _e297 = clamp((0.5f * log2(max(((max(dot(_e283, _e283), dot(_e284, _e284)) * _e228.w) * _e228.w), 0.00000001f))), 0f, max((log2(_e228.w) - 2f), 0f));
            let _e299 = f32(_e257);
            let _e310 = ((0.5f * exp2(ceil(_e297))) / _e228.w);
            let _e318 = ((vec2<f32>((_e299 - (floor((_e299 / _e228.y)) * _e228.y)), floor((_e299 / _e228.y))) + clamp(fract((_e247 * _e281)), vec2(_e310), vec2((1f - _e310)))) / _e228.yz);
            let _e319 = textureSampleLevel(global_4, global_2, _e318, _e297);
            phi_8778_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e222.y + 0.5f)) >> bitcast<u32>(_e257)) & 1i) != 0i) {
                let _e327 = textureSampleLevel(global_5, global_2, _e318, _e297);
                let _e330 = ((_e327.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e333 = (_e330.xy * _e225.z);
                let _e338 = vec3<f32>(_e333.x, _e330.y, _e330.z);
                phi_8778_ = vec3<f32>(_e338.x, _e333.y, _e338.z);
            }
            let _e345 = phi_8778_;
            phi_9590_ = (_e251 + _e267);
            phi_9589_ = (_e253 + (_e345 * _e267));
            phi_9587_ = (_e255 + (_e319.xyz * _e267));
            continue;
        } else {
            break;
        }
        continuing {
            let _e350 = phi_9590_;
            let _e352 = phi_9589_;
            let _e354 = phi_9587_;
            phi_8784_ = _e350;
            phi_8781_ = _e352;
            phi_8777_ = _e354;
            phi_8773_ = (_e257 + 1i);
        }
    }
    let _e357 = local_24;
    let _e358 = (_e357 > 0f);
    if _e358 {
        let _e360 = local_25;
        phi_8788_ = (1f / _e360);
    } else {
        phi_8788_ = 0f;
    }
    let _e363 = phi_8788_;
    let _e365 = local_26;
    if _e358 {
        let _e368 = local_27;
        phi_8794_ = (_e368 * _e363);
    } else {
        phi_8794_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e371 = phi_8794_;
    let _e374 = global_23;
    let _e377 = (_e374.xyz * max((_e365 * _e363), vec3<f32>(0f, 0f, 0f)));
    let _e379 = global_23[3u];
    let _e382 = global_24.member[1u];
    if (_e382 > 0.5f) {
        let _e386 = global_24.member[2u];
        if (1f < _e386) {
            discard;
        }
    }
    let _e388 = global_22;
    let _e389 = normalize(_e388);
    let _e390 = global_25;
    let _e391 = _e390.xyz;
    let _e394 = (_e391 - (_e389 * dot(_e389, _e391)));
    let _e396 = (dot(_e394, _e394) > 0.000000000001f);
    phi_2682_ = _e396;
    if _e396 {
        phi_2682_ = (dot(_e371, _e371) > 0.000000000001f);
    }
    let _e400 = phi_2682_;
    phi_8800_ = _e389;
    if _e400 {
        let _e401 = normalize(_e394);
        let _e404 = global_25[3u];
        let _e408 = normalize(_e371);
        phi_8800_ = normalize((((_e401 * _e408.x) + ((cross(_e389, _e401) * select(1f, -1f, (_e404 < 0f))) * _e408.y)) + (_e389 * _e408.z)));
    }
    let _e419 = phi_8800_;
    let _e422 = global_26.member_5[3u];
    let _e423 = (_e422 > 0.5f);
    if _e423 {
        let _e426 = global_26.member_1[2u];
        phi_8797_ = clamp(_e426, 0f, 1f);
    } else {
        phi_8797_ = 0f;
    }
    let _e429 = phi_8797_;
    phi_2739_ = _e423;
    if _e423 {
        let _e430 = global_27;
        phi_2739_ = !(_e430);
    }
    let _e433 = phi_2739_;
    phi_8910_ = _e419;
    if (_e433 && (_e429 <= 0f)) {
        phi_8910_ = -(_e419);
    }
    let _e438 = phi_8910_;
    let _e440 = global_6.member_4;
    let _e442 = normalize(_e440.xyz);
    let _e444 = global_6.member_6;
    let _e445 = _e444.xyz;
    let _e446 = global_15;
    let _e447 = (_e445 - _e446);
    let _e448 = normalize(_e447);
    let _e450 = normalize((_e442 + _e448));
    let _e451 = global_27;
    let _e453 = (_e389 * select(-1f, 1f, _e451));
    let _e455 = global_28[0u];
    let _e456 = (_e455 > 0.5f);
    let _e459 = global_6.member_5[3u];
    phi_9033_ = 1f;
    phi_9012_ = _e377;
    if ((_e459 > 0.5f) && _e456) {
        switch bitcast<i32>(0u) {
            default: {
                let _e465 = global_6.member_21[0u];
                let _e466 = i32(_e465);
                let _e468 = global_6.member_20;
                let _e473 = global_6.member_20[3u];
                let _e474 = (dot(_e468.xyz, _e446) + _e473);
                phi_8801_ = 0i;
                local_47 = _e474;
                local_48 = _e474;
                local_49 = _e474;
                loop {
                    let _e476 = phi_8801_;
                    local_28 = _e476;
                    local_29 = _e476;
                    local_30 = _e476;
                    local_31 = _e476;
                    local_32 = _e476;
                    local_33 = _e476;
                    local_34 = _e476;
                    local_39 = _e476;
                    local_40 = _e476;
                    local_41 = _e476;
                    let _e478 = (_e476 < (_e466 - 1i));
                    phi_3831_ = _e478;
                    if _e478 {
                        let _e481 = global_6.member_16[_e476];
                        phi_3831_ = (_e474 > _e481);
                    }
                    let _e484 = phi_3831_;
                    if _e484 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_8801_ = (_e476 + 1i);
                    }
                }
                let _e488 = local_28;
                let _e490 = global_6.member_16[_e488];
                if (_e474 > _e490) {
                    phi_8879_ = vec3<f32>(1f, 1f, 1f);
                    phi_8878_ = 1f;
                    break;
                }
                let _e492 = dot(_e453, _e442);
                let _e496 = sqrt(max((1f - (_e492 * _e492)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e500 = global_6.member_25[2u];
                        let _e501 = (_e500 <= 0f);
                        local_35 = _e500;
                        local_42 = _e501;
                        local_43 = _e500;
                        if _e501 {
                            let _e504 = global_6.member_22[2u];
                            phi_8803_ = _e504;
                            break;
                        }
                        let _e507 = global_6.member_14[0i];
                        let _e510 = local_29;
                        let _e512 = global_6.member_14[_e510];
                        let _e532 = global_6.member_25[3u];
                        phi_8803_ = max((_e532 * (length(vec3<f32>(_e512[0].x, _e512[1].x, _e512[2].x)) / length(vec3<f32>(_e507[0].x, _e507[1].x, _e507[2].x)))), min(_e532, 1f));
                        break;
                    }
                }
                let _e537 = phi_8803_;
                let _e540 = local_30;
                let _e542 = global_6.member_18[_e540];
                let _e547 = (_e446 + (_e453 * (_e542 * (1f + (_e537 * _e496)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e551 = local_31;
                        let _e553 = global_6.member_14[_e551];
                        let _e558 = (_e553 * vec4<f32>(_e547.x, _e547.y, _e547.z, 1f));
                        let _e560 = (_e558.x < 0f);
                        phi_4021_ = _e560;
                        if !(_e560) {
                            phi_4021_ = (_e558.x > 1f);
                        }
                        let _e564 = phi_4021_;
                        phi_4028_ = _e564;
                        if !(_e564) {
                            phi_4028_ = (_e558.y < 0f);
                        }
                        let _e569 = phi_4028_;
                        phi_4035_ = _e569;
                        if !(_e569) {
                            phi_4035_ = (_e558.y > 1f);
                        }
                        let _e574 = phi_4035_;
                        if _e574 {
                            phi_8821_ = 1f;
                            break;
                        }
                        let _e576 = local_32;
                        let _e580 = local_33;
                        let _e586 = global_6.member_23;
                        let _e587 = _e586.xy;
                        let _e588 = (vec2<f32>(f32((_e576 & 1i)), f32((_e580 >> bitcast<u32>(1i)))) * _e587);
                        let _e593 = local_34;
                        let _e595 = global_6.member_19[_e593];
                        let _e596 = (min(_e558.z, 1f) - _e595);
                        let _e599 = (_e588 + (_e558.xy * _e587));
                        let _e601 = global_6.member_22;
                        let _e602 = _e601.xy;
                        let _e603 = (_e602 * 0.5f);
                        let _e604 = (_e588 + _e603);
                        let _e606 = ((_e588 + _e587) - _e603);
                        let _e611 = vec4<f32>(_e604.x, _e604.y, _e606.x, _e606.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e614 = local_35;
                                let _e615 = i32(_e614);
                                if (_e615 > 0i) {
                                    let _e618 = global_9;
                                    let _e622 = global_6.member_10[3u];
                                    let _e630 = (fract((52.982918f * fract(dot((_e618.xy + vec2((5.588238f * _e622))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_8820_ = vec2<f32>(cos(_e630), sin(_e630));
                                    phi_8818_ = 0f;
                                    phi_8817_ = 0f;
                                    phi_8816_ = 0i;
                                    loop {
                                        let _e637 = phi_8820_;
                                        let _e639 = phi_8818_;
                                        let _e641 = phi_8817_;
                                        let _e643 = phi_8816_;
                                        local_36 = _e641;
                                        local_37 = _e639;
                                        if (_e643 < _e615) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e647 = ((f32(_e643) + 0.5f) * (1f / f32(_e615)));
                                            let _e651 = (1f - (0.5f * _e647));
                                            let _e656 = clamp((_e599 + ((_e637 * sqrt(_e647)) * (_e602 * _e537))), _e611.xy, _e611.zw);
                                            let _e661 = textureSampleCompare(global_8, global_7, vec3<f32>(_e656.x, _e656.y, _e596).xy, _e596);
                                            phi_8820_ = vec2<f32>(((_e637.x * -0.7373688f) - (_e637.y * 0.6754903f)), ((_e637.x * 0.6754903f) + (_e637.y * -0.7373688f)));
                                            phi_8818_ = (_e639 + _e651);
                                            phi_8817_ = (_e641 + (_e651 * _e661));
                                            phi_8816_ = (_e643 + 1i);
                                        }
                                    }
                                    let _e676 = local_36;
                                    let _e678 = local_37;
                                    phi_8819_ = (_e676 / _e678);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e683 = global_6.member_22[2u];
                                        let _e684 = i32(_e683);
                                        if (_e684 <= 0i) {
                                            let _e688 = clamp(_e599, _e611.xy, _e611.zw);
                                            let _e693 = textureSampleCompare(global_8, global_7, vec3<f32>(_e688.x, _e688.y, _e596).xy, _e596);
                                            phi_8815_ = _e693;
                                            break;
                                        }
                                        let _e695 = ((_e599 / _e602) + vec2<f32>(0.5f, 0.5f));
                                        let _e696 = floor(_e695);
                                        let _e697 = (_e695 - _e696);
                                        let _e699 = (_e684 == 1i);
                                        if _e699 {
                                            let _e700 = (_e697 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e700);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e700);
                                            let _e706 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e697) / _e706) - vec2<f32>(1f, 1f));
                                            let _e710 = local_18[1i];
                                            local_19[1i] = ((_e697 / _e710) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e714 = (_e697 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e714);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e714);
                                            let _e722 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e697 * 2f)) / _e722) - vec2<f32>(2f, 2f));
                                            let _e727 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e697) / _e727);
                                            let _e730 = local_18[2i];
                                            local_19[2i] = ((_e697 / _e730) + vec2<f32>(2f, 2f));
                                        }
                                        let _e735 = select(3i, 2i, _e699);
                                        phi_8808_ = 0f;
                                        phi_8805_ = 0i;
                                        loop {
                                            let _e737 = phi_8808_;
                                            let _e739 = phi_8805_;
                                            local_38 = _e737;
                                            if (_e739 < _e735) {
                                                phi_8814_ = _e737;
                                                phi_8811_ = 0i;
                                                loop {
                                                    let _e742 = phi_8814_;
                                                    let _e744 = phi_8811_;
                                                    local_70 = _e742;
                                                    if (_e744 < _e735) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e748 = local_19[_e744][0u];
                                                        let _e751 = local_19[_e739][1u];
                                                        let _e757 = clamp((_e602 * ((_e696 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e748, _e751))), _e611.xy, _e611.zw);
                                                        let _e760 = local_18[_e744][0u];
                                                        let _e763 = local_18[_e739][1u];
                                                        let _e769 = textureSampleCompare(global_8, global_7, vec3<f32>(_e757.x, _e757.y, _e596).xy, _e596);
                                                        phi_8814_ = (_e742 + ((_e760 * _e763) * _e769));
                                                        phi_8811_ = (_e744 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3324 = local_70;
                                                phi_8808_ = _e3324;
                                                phi_8805_ = (_e739 + 1i);
                                            }
                                        }
                                        let _e775 = local_38;
                                        phi_8815_ = (_e775 * select(0.0069444445f, 0.0625f, _e699));
                                        break;
                                    }
                                }
                                let _e778 = phi_8815_;
                                phi_8819_ = _e778;
                                break;
                            }
                        }
                        let _e780 = phi_8819_;
                        phi_8821_ = _e780;
                        break;
                    }
                }
                let _e782 = phi_8821_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e784 = local_39;
                let _e786 = local_20[_e784];
                let _e789 = local_40;
                let _e791 = global_6.member_17[_e789];
                phi_8876_ = _e782;
                phi_8873_ = _e786;
                if (_e474 > _e791) {
                    let _e795 = ((_e474 - _e791) / (_e490 - _e791));
                    let _e797 = local_41;
                    let _e798 = (_e797 + 1i);
                    if (_e798 < _e466) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e802 = local_42;
                                if _e802 {
                                    let _e805 = global_6.member_22[2u];
                                    phi_8832_ = _e805;
                                    break;
                                }
                                let _e808 = global_6.member_14[0i];
                                let _e811 = global_6.member_14[_e798];
                                let _e831 = global_6.member_25[3u];
                                phi_8832_ = max((_e831 * (length(vec3<f32>(_e811[0].x, _e811[1].x, _e811[2].x)) / length(vec3<f32>(_e808[0].x, _e808[1].x, _e808[2].x)))), min(_e831, 1f));
                                break;
                            }
                        }
                        let _e836 = phi_8832_;
                        let _e839 = global_6.member_18[_e798];
                        let _e844 = (_e446 + (_e453 * (_e839 * (1f + (_e836 * _e496)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e848 = global_6.member_14[_e798];
                                let _e853 = (_e848 * vec4<f32>(_e844.x, _e844.y, _e844.z, 1f));
                                let _e855 = (_e853.x < 0f);
                                phi_4507_ = _e855;
                                if !(_e855) {
                                    phi_4507_ = (_e853.x > 1f);
                                }
                                let _e859 = phi_4507_;
                                phi_4514_ = _e859;
                                if !(_e859) {
                                    phi_4514_ = (_e853.y < 0f);
                                }
                                let _e864 = phi_4514_;
                                phi_4521_ = _e864;
                                if !(_e864) {
                                    phi_4521_ = (_e853.y > 1f);
                                }
                                let _e869 = phi_4521_;
                                if _e869 {
                                    phi_8851_ = 1f;
                                    break;
                                }
                                let _e877 = global_6.member_23;
                                let _e878 = _e877.xy;
                                let _e879 = (vec2<f32>(f32((_e798 & 1i)), f32((_e798 >> bitcast<u32>(1i)))) * _e878);
                                let _e884 = global_6.member_19[_e798];
                                let _e885 = (min(_e853.z, 1f) - _e884);
                                let _e888 = (_e879 + (_e853.xy * _e878));
                                let _e890 = global_6.member_22;
                                let _e891 = _e890.xy;
                                let _e892 = (_e891 * 0.5f);
                                let _e893 = (_e879 + _e892);
                                let _e895 = ((_e879 + _e878) - _e892);
                                let _e900 = vec4<f32>(_e893.x, _e893.y, _e895.x, _e895.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e903 = local_43;
                                        let _e904 = i32(_e903);
                                        if (_e904 > 0i) {
                                            let _e907 = global_9;
                                            let _e911 = global_6.member_10[3u];
                                            let _e919 = (fract((52.982918f * fract(dot((_e907.xy + vec2((5.588238f * _e911))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_8850_ = vec2<f32>(cos(_e919), sin(_e919));
                                            phi_8848_ = 0f;
                                            phi_8847_ = 0f;
                                            phi_8846_ = 0i;
                                            loop {
                                                let _e926 = phi_8850_;
                                                let _e928 = phi_8848_;
                                                let _e930 = phi_8847_;
                                                let _e932 = phi_8846_;
                                                local_44 = _e930;
                                                local_45 = _e928;
                                                if (_e932 < _e904) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e936 = ((f32(_e932) + 0.5f) * (1f / f32(_e904)));
                                                    let _e940 = (1f - (0.5f * _e936));
                                                    let _e945 = clamp((_e888 + ((_e926 * sqrt(_e936)) * (_e891 * _e836))), _e900.xy, _e900.zw);
                                                    let _e950 = textureSampleCompare(global_8, global_7, vec3<f32>(_e945.x, _e945.y, _e885).xy, _e885);
                                                    phi_8850_ = vec2<f32>(((_e926.x * -0.7373688f) - (_e926.y * 0.6754903f)), ((_e926.x * 0.6754903f) + (_e926.y * -0.7373688f)));
                                                    phi_8848_ = (_e928 + _e940);
                                                    phi_8847_ = (_e930 + (_e940 * _e950));
                                                    phi_8846_ = (_e932 + 1i);
                                                }
                                            }
                                            let _e965 = local_44;
                                            let _e967 = local_45;
                                            phi_8849_ = (_e965 / _e967);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e972 = global_6.member_22[2u];
                                                let _e973 = i32(_e972);
                                                if (_e973 <= 0i) {
                                                    let _e977 = clamp(_e888, _e900.xy, _e900.zw);
                                                    let _e982 = textureSampleCompare(global_8, global_7, vec3<f32>(_e977.x, _e977.y, _e885).xy, _e885);
                                                    phi_8845_ = _e982;
                                                    break;
                                                }
                                                let _e984 = ((_e888 / _e891) + vec2<f32>(0.5f, 0.5f));
                                                let _e985 = floor(_e984);
                                                let _e986 = (_e984 - _e985);
                                                let _e988 = (_e973 == 1i);
                                                if _e988 {
                                                    let _e989 = (_e986 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e989);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e989);
                                                    let _e995 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e986) / _e995) - vec2<f32>(1f, 1f));
                                                    let _e999 = local_16[1i];
                                                    local_17[1i] = ((_e986 / _e999) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1003 = (_e986 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1003);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1003);
                                                    let _e1011 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e986 * 2f)) / _e1011) - vec2<f32>(2f, 2f));
                                                    let _e1016 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e986) / _e1016);
                                                    let _e1019 = local_16[2i];
                                                    local_17[2i] = ((_e986 / _e1019) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1024 = select(3i, 2i, _e988);
                                                phi_8838_ = 0f;
                                                phi_8835_ = 0i;
                                                loop {
                                                    let _e1026 = phi_8838_;
                                                    let _e1028 = phi_8835_;
                                                    local_46 = _e1026;
                                                    if (_e1028 < _e1024) {
                                                        phi_8844_ = _e1026;
                                                        phi_8841_ = 0i;
                                                        loop {
                                                            let _e1031 = phi_8844_;
                                                            let _e1033 = phi_8841_;
                                                            local_71 = _e1031;
                                                            if (_e1033 < _e1024) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1037 = local_17[_e1033][0u];
                                                                let _e1040 = local_17[_e1028][1u];
                                                                let _e1046 = clamp((_e891 * ((_e985 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1037, _e1040))), _e900.xy, _e900.zw);
                                                                let _e1049 = local_16[_e1033][0u];
                                                                let _e1052 = local_16[_e1028][1u];
                                                                let _e1058 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1046.x, _e1046.y, _e885).xy, _e885);
                                                                phi_8844_ = (_e1031 + ((_e1049 * _e1052) * _e1058));
                                                                phi_8841_ = (_e1033 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3349 = local_71;
                                                        phi_8838_ = _e3349;
                                                        phi_8835_ = (_e1028 + 1i);
                                                    }
                                                }
                                                let _e1064 = local_46;
                                                phi_8845_ = (_e1064 * select(0.0069444445f, 0.0625f, _e988));
                                                break;
                                            }
                                        }
                                        let _e1067 = phi_8845_;
                                        phi_8849_ = _e1067;
                                        break;
                                    }
                                }
                                let _e1069 = phi_8849_;
                                phi_8851_ = _e1069;
                                break;
                            }
                        }
                        let _e1071 = phi_8851_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1074 = local_21[_e798];
                        phi_8877_ = mix(_e782, _e1071, _e795);
                        phi_8874_ = mix(_e786, _e1074, vec3(_e795));
                    } else {
                        phi_8877_ = mix(_e782, 1f, _e795);
                        phi_8874_ = _e786;
                    }
                    let _e1079 = phi_8877_;
                    let _e1081 = phi_8874_;
                    phi_8876_ = _e1079;
                    phi_8873_ = _e1081;
                }
                let _e1083 = phi_8876_;
                let _e1085 = phi_8873_;
                let _e1088 = global_6.member_22[3u];
                phi_8879_ = select(vec3<f32>(1f, 1f, 1f), _e1085, vec3((_e1088 > 0.5f)));
                phi_8878_ = _e1083;
                break;
            }
        }
        let _e1093 = phi_8879_;
        let _e1095 = phi_8878_;
        phi_9034_ = _e1095;
        if (_e1095 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1099 = smoothstep(0f, 0.05f, dot(_e438, _e442));
                    let _e1102 = global_6.member_21[1u];
                    if ((_e1102 < 0.5f) || (_e1099 <= 0f)) {
                        phi_8959_ = 1f;
                        break;
                    }
                    let _e1108 = global_6.member_24[3u];
                    let _e1109 = i32(_e1108);
                    let _e1110 = global_9;
                    let _e1112 = vec2<i32>(_e1110.xy);
                    let _e1122 = i32(_e1102);
                    let _e1124 = local_47;
                    let _e1128 = local_48;
                    phi_8939_ = 0f;
                    phi_8938_ = 255f;
                    phi_8937_ = 0f;
                    phi_8936_ = -1i;
                    phi_8946_ = (0.1f * _e1128);
                    loop {
                        let _e1131 = phi_8939_;
                        let _e1133 = phi_8938_;
                        let _e1135 = phi_8937_;
                        let _e1137 = phi_8936_;
                        let _e1139 = phi_8946_;
                        local_50 = _e1135;
                        local_51 = _e1135;
                        local_52 = _e1131;
                        local_53 = _e1133;
                        if (_e1137 <= 1i) {
                            phi_8954_ = _e1135;
                            phi_8950_ = _e1131;
                            phi_8945_ = _e1139;
                            phi_8941_ = -1i;
                            phi_9593_ = _e1133;
                            loop {
                                let _e1142 = phi_8954_;
                                let _e1144 = phi_8950_;
                                let _e1146 = phi_8945_;
                                let _e1148 = phi_8941_;
                                let _e1150 = phi_9593_;
                                local_72 = _e1144;
                                local_73 = _e1150;
                                local_74 = _e1142;
                                local_75 = _e1146;
                                if (_e1148 <= 1i) {
                                    let _e1153 = ((_e1112 >> bitcast<vec2<u32>>(vec2(_e1109))) + vec2<i32>(_e1148, _e1137));
                                    let _e1155 = (_e1153.x < 0i);
                                    phi_5010_ = _e1155;
                                    if !(_e1155) {
                                        phi_5010_ = (_e1153.y < 0i);
                                    }
                                    let _e1160 = phi_5010_;
                                    phi_5018_ = _e1160;
                                    if !(_e1160) {
                                        phi_5018_ = (_e1153.x >= _e1122);
                                    }
                                    let _e1164 = phi_5018_;
                                    if _e1164 {
                                        phi_9605_ = _e1142;
                                        phi_9604_ = _e1144;
                                        phi_9602_ = _e1146;
                                        phi_9594_ = _e1150;
                                        continue;
                                    }
                                    let _e1169 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1112) / vec2(f32((1i << bitcast<u32>(_e1109))))) - vec2<f32>(_e1153)))), vec2<f32>(0f, 0f));
                                    let _e1172 = (_e1169.x * _e1169.y);
                                    let _e1178 = global_10.member[((_e1153.y * _e1122) + _e1153.x)];
                                    let _e1182 = local_49;
                                    let _e1184 = abs((bitcast<f32>((_e1178 & 4294967040u)) - _e1182));
                                    let _e1185 = (_e1184 < _e1146);
                                    phi_9597_ = _e1150;
                                    if _e1185 {
                                        phi_9597_ = f32((_e1178 & 255u));
                                    }
                                    let _e1189 = phi_9597_;
                                    let _e1190 = select(_e1146, _e1184, _e1185);
                                    if ((_e1172 <= 0f) || (_e1184 > ((0.005f * _e1124) + 0.001f))) {
                                        phi_9605_ = _e1142;
                                        phi_9604_ = _e1144;
                                        phi_9602_ = _e1190;
                                        phi_9594_ = _e1189;
                                        continue;
                                    }
                                    phi_9605_ = (_e1142 + _e1172);
                                    phi_9604_ = (_e1144 + (_e1172 * f32((_e1178 & 255u))));
                                    phi_9602_ = _e1190;
                                    phi_9594_ = _e1189;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1200 = phi_9605_;
                                    let _e1202 = phi_9604_;
                                    let _e1204 = phi_9602_;
                                    let _e1206 = phi_9594_;
                                    phi_8954_ = _e1200;
                                    phi_8950_ = _e1202;
                                    phi_8945_ = _e1204;
                                    phi_8941_ = (_e1148 + 1i);
                                    phi_9593_ = _e1206;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3367 = local_72;
                            phi_8939_ = _e3367;
                            let _e3370 = local_73;
                            phi_8938_ = _e3370;
                            let _e3373 = local_74;
                            phi_8937_ = _e3373;
                            phi_8936_ = (_e1137 + 1i);
                            let _e3377 = local_75;
                            phi_8946_ = _e3377;
                        }
                    }
                    let _e1210 = local_50;
                    if (_e1210 > 0f) {
                        let _e1213 = local_51;
                        let _e1216 = local_52;
                        phi_8940_ = (_e1216 / (255f * _e1213));
                    } else {
                        let _e1219 = local_53;
                        phi_8940_ = (_e1219 * 0.003921569f);
                    }
                    let _e1222 = phi_8940_;
                    phi_8959_ = mix(1f, _e1222, _e1099);
                    break;
                }
            }
            let _e1225 = phi_8959_;
            phi_9034_ = (_e1095 * _e1225);
        }
        let _e1228 = phi_9034_;
        phi_9033_ = _e1228;
        phi_9012_ = (_e377 * _e1093);
    }
    let _e1231 = phi_9033_;
    let _e1233 = phi_9012_;
    let _e1235 = global_6.member_5;
    let _e1239 = global_6.member_4[3u];
    let _e1240 = (_e1235.xyz * _e1239);
    let _e1242 = global_25[3u];
    let _e1243 = abs(_e1242);
    phi_9110_ = 1f;
    if (_e1243 > 0f) {
        phi_9110_ = min(_e1243, 1f);
    }
    let _e1247 = phi_9110_;
    if !(_e423) {
        let _e1249 = dot(_e438, _e442);
        let _e1256 = global_26.member_1[3u];
        let _e1260 = global_26.member_1[2u];
        let _e1267 = global_6.member_29[0u];
        if (_e1267 > 0.5f) {
            let _e1270 = global_6.member_29;
            let _e1277 = ((_e1270.z * _e438.x) - (_e1270.w * _e438.z));
            let _e1281 = ((_e1270.w * _e438.x) + (_e1270.z * _e438.z));
            let _e1285 = (1.092548f * _e1277);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e438.y), (0.488603f * _e1281), (0.488603f * _e1277), (_e1285 * _e438.y), ((1.092548f * _e438.y) * _e1281), (0.315392f * (((3f * _e1281) * _e1281) - 1f)), (_e1285 * _e1281), (0.546274f * ((_e1277 * _e1277) - (_e438.y * _e438.y))));
            phi_9289_ = vec3<f32>(0f, 0f, 0f);
            phi_9288_ = 0i;
            loop {
                let _e1300 = phi_9289_;
                let _e1302 = phi_9288_;
                local_54 = _e1300;
                if (_e1302 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1306 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e1302, 0i)), 0i);
                    let _e1309 = local_15[_e1302];
                    phi_9289_ = (_e1300 + (_e1306.xyz * _e1309));
                    phi_9288_ = (_e1302 + 1i);
                }
            }
            let _e1314 = local_54;
            let _e1318 = global_6.member_29[1u];
            phi_9290_ = (max(_e1314, vec3<f32>(0f, 0f, 0f)) * _e1318);
        } else {
            let _e1321 = global_6.member_9;
            let _e1324 = global_6.member_8;
            let _e1333 = global_6.member_8[3u];
            phi_9290_ = (mix(_e1321.xyz, _e1324.xyz, vec3(((_e438.y * 0.5f) + 0.5f))) * _e1333);
        }
        let _e1336 = phi_9290_;
        let _e1342 = ((_e1233 * ((_e1336 * _e1247) + ((_e1240 * max(_e1249, 0f)) * _e1231))) + ((_e1240 * ((pow(max(dot(_e438, _e450), 0f), _e1256) * _e1260) * step(0f, _e1249))) * _e1231));
        let _e1345 = global_6.member_13[3u];
        phi_9299_ = _e1342;
        if (_e1345 > 0.5f) {
            let _e1348 = global_6.member_11;
            let _e1353 = global_6.member_11[3u];
            let _e1355 = global_9;
            let _e1356 = _e1355.xy;
            let _e1358 = global_6.member_12;
            let _e1363 = global_6.member_13;
            let _e1366 = clamp(floor((_e1356 * _e1358.xy)), vec2<f32>(0f, 0f), (_e1363.xy - vec2<f32>(1f, 1f)));
            let _e1371 = global_6.member_12[2u];
            let _e1375 = global_6.member_12[3u];
            let _e1380 = global_6.member_13[2u];
            let _e1385 = global_6.member_13[1u];
            let _e1391 = global_6.member_13[0u];
            let _e1395 = u32(((((clamp(floor(((log2(max((dot(_e1348.xyz, _e446) + _e1353), 0.000001f)) * _e1371) + _e1375)), 0f, (_e1380 - 1f)) * _e1385) + _e1366.y) * _e1391) + _e1366.x));
            let _e1402 = global_18.member[(_e1395 >> bitcast<u32>(2i))][(_e1395 & 3u)];
            let _e1403 = (_e1402 & 65535u);
            phi_9300_ = _e1342;
            phi_9297_ = _e1403;
            loop {
                let _e1407 = phi_9300_;
                let _e1409 = phi_9297_;
                local_79 = _e1407;
                if (_e1409 < (_e1403 + (_e1402 >> bitcast<u32>(16i)))) {
                    let _e1412 = (_e1409 / 3u);
                    let _e1419 = global_19.member[(_e1412 >> bitcast<u32>(2i))][(_e1412 & 3u)];
                    let _e1425 = ((_e1419 >> bitcast<u32>(((_e1409 - (_e1412 * 3u)) * 10u))) & 1023u);
                    let _e1428 = global_14.member[_e1425];
                    let _e1430 = (_e1428.xyz - _e446);
                    let _e1431 = dot(_e1430, _e1430);
                    let _e1433 = (_e1431 * _e1428.w);
                    let _e1436 = clamp((1f - (_e1433 * _e1433)), 0f, 1f);
                    let _e1439 = (_e1430 * inverseSqrt(max(_e1431, 0.00000001f)));
                    let _e1442 = global_16.member[_e1425];
                    let _e1445 = global_17.member[_e1425];
                    let _e1453 = clamp(((dot(-(_e1439), _e1445.xyz) * _e1442.w) + _e1445.w), 0f, 1f);
                    let _e1460 = (_e1442.xyz * ((((_e1436 * _e1436) * _e1453) * _e1453) / max(_e1431, 0.0001f)));
                    phi_9544_ = _e1460;
                    if _e456 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1464 = global_6.member_21[2u];
                                let _e1465 = u32(_e1464);
                                if (_e1425 < _e1465) {
                                    let _e1469 = global_6.member_26[_e1425];
                                    let _e1472 = global_6.member_15[_e1425];
                                    let _e1481 = (_e1469.z * max((_e1472 * vec4<f32>(_e446.x, _e446.y, _e446.z, 1f)).w, 0f));
                                    let _e1484 = global_6.member_25[0u];
                                    let _e1490 = global_6.member_25[1u];
                                    let _e1493 = ((_e446 + (_e453 * (_e1481 * _e1484))) + (_e1439 * (_e1481 * _e1490)));
                                    let _e1498 = (_e1472 * vec4<f32>(_e1493.x, _e1493.y, _e1493.z, 1f));
                                    if (_e1498.w <= 0f) {
                                        phi_9478_ = 1f;
                                        break;
                                    }
                                    let _e1503 = (_e1498.xyz / vec3(_e1498.w));
                                    let _e1505 = (_e1503.x < 0f);
                                    phi_5500_ = _e1505;
                                    if !(_e1505) {
                                        phi_5500_ = (_e1503.x > 1f);
                                    }
                                    let _e1509 = phi_5500_;
                                    phi_5507_ = _e1509;
                                    if !(_e1509) {
                                        phi_5507_ = (_e1503.y < 0f);
                                    }
                                    let _e1514 = phi_5507_;
                                    phi_5514_ = _e1514;
                                    if !(_e1514) {
                                        phi_5514_ = (_e1503.y > 1f);
                                    }
                                    let _e1519 = phi_5514_;
                                    phi_5521_ = _e1519;
                                    if !(_e1519) {
                                        phi_5521_ = (_e1503.z > 1f);
                                    }
                                    let _e1524 = phi_5521_;
                                    if _e1524 {
                                        phi_9478_ = 1f;
                                        break;
                                    }
                                    let _e1527 = _e1469.xy;
                                    let _e1529 = global_6.member_23;
                                    let _e1530 = _e1529.zw;
                                    let _e1533 = global_6.member_25[3u];
                                    let _e1535 = (_e1527 + (_e1503.xy * _e1530));
                                    let _e1537 = global_6.member_22;
                                    let _e1538 = _e1537.xy;
                                    let _e1539 = (_e1538 * 0.5f);
                                    let _e1540 = (_e1527 + _e1539);
                                    let _e1542 = ((_e1527 + _e1530) - _e1539);
                                    let _e1547 = vec4<f32>(_e1540.x, _e1540.y, _e1542.x, _e1542.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1551 = global_6.member_25[2u];
                                            let _e1552 = i32(_e1551);
                                            if (_e1552 > 0i) {
                                                let _e1557 = global_6.member_10[3u];
                                                let _e1565 = (fract((52.982918f * fract(dot((_e1356 + vec2((5.588238f * _e1557))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_9477_ = vec2<f32>(cos(_e1565), sin(_e1565));
                                                phi_9475_ = 0f;
                                                phi_9474_ = 0f;
                                                phi_9473_ = 0i;
                                                loop {
                                                    let _e1572 = phi_9477_;
                                                    let _e1574 = phi_9475_;
                                                    let _e1576 = phi_9474_;
                                                    let _e1578 = phi_9473_;
                                                    local_55 = _e1576;
                                                    local_56 = _e1574;
                                                    if (_e1578 < _e1552) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1582 = ((f32(_e1578) + 0.5f) * (1f / f32(_e1552)));
                                                        let _e1586 = (1f - (0.5f * _e1582));
                                                        let _e1591 = clamp((_e1535 + ((_e1572 * sqrt(_e1582)) * (_e1538 * _e1533))), _e1547.xy, _e1547.zw);
                                                        let _e1596 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1591.x, _e1591.y, _e1503.z).xy, _e1503.z);
                                                        phi_9477_ = vec2<f32>(((_e1572.x * -0.7373688f) - (_e1572.y * 0.6754903f)), ((_e1572.x * 0.6754903f) + (_e1572.y * -0.7373688f)));
                                                        phi_9475_ = (_e1574 + _e1586);
                                                        phi_9474_ = (_e1576 + (_e1586 * _e1596));
                                                        phi_9473_ = (_e1578 + 1i);
                                                    }
                                                }
                                                let _e1611 = local_55;
                                                let _e1613 = local_56;
                                                phi_9476_ = (_e1611 / _e1613);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1618 = global_6.member_22[2u];
                                                    let _e1619 = i32(_e1618);
                                                    if (_e1619 <= 0i) {
                                                        let _e1623 = clamp(_e1535, _e1547.xy, _e1547.zw);
                                                        let _e1628 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1623.x, _e1623.y, _e1503.z).xy, _e1503.z);
                                                        phi_9472_ = _e1628;
                                                        break;
                                                    }
                                                    let _e1630 = ((_e1535 / _e1538) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1631 = floor(_e1630);
                                                    let _e1632 = (_e1630 - _e1631);
                                                    let _e1634 = (_e1619 == 1i);
                                                    if _e1634 {
                                                        let _e1635 = (_e1632 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e1635);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e1635);
                                                        let _e1641 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e1632) / _e1641) - vec2<f32>(1f, 1f));
                                                        let _e1645 = local_11[1i];
                                                        local_12[1i] = ((_e1632 / _e1645) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1649 = (_e1632 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e1649);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e1649);
                                                        let _e1657 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1632 * 2f)) / _e1657) - vec2<f32>(2f, 2f));
                                                        let _e1662 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e1632) / _e1662);
                                                        let _e1665 = local_11[2i];
                                                        local_12[2i] = ((_e1632 / _e1665) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1670 = select(3i, 2i, _e1634);
                                                    phi_9465_ = 0f;
                                                    phi_9462_ = 0i;
                                                    loop {
                                                        let _e1672 = phi_9465_;
                                                        let _e1674 = phi_9462_;
                                                        local_57 = _e1672;
                                                        if (_e1674 < _e1670) {
                                                            phi_9471_ = _e1672;
                                                            phi_9468_ = 0i;
                                                            loop {
                                                                let _e1677 = phi_9471_;
                                                                let _e1679 = phi_9468_;
                                                                local_77 = _e1677;
                                                                if (_e1679 < _e1670) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1683 = local_12[_e1679][0u];
                                                                    let _e1686 = local_12[_e1674][1u];
                                                                    let _e1692 = clamp((_e1538 * ((_e1631 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1683, _e1686))), _e1547.xy, _e1547.zw);
                                                                    let _e1695 = local_11[_e1679][0u];
                                                                    let _e1698 = local_11[_e1674][1u];
                                                                    let _e1704 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1692.x, _e1692.y, _e1503.z).xy, _e1503.z);
                                                                    phi_9471_ = (_e1677 + ((_e1695 * _e1698) * _e1704));
                                                                    phi_9468_ = (_e1679 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3421 = local_77;
                                                            phi_9465_ = _e3421;
                                                            phi_9462_ = (_e1674 + 1i);
                                                        }
                                                    }
                                                    let _e1710 = local_57;
                                                    phi_9472_ = (_e1710 * select(0.0069444445f, 0.0625f, _e1634));
                                                    break;
                                                }
                                            }
                                            let _e1713 = phi_9472_;
                                            phi_9476_ = _e1713;
                                            break;
                                        }
                                    }
                                    let _e1715 = phi_9476_;
                                    phi_9478_ = _e1715;
                                    break;
                                }
                                let _e1716 = (_e1425 - _e1465);
                                let _e1719 = global_6.member_21[3u];
                                if (_e1716 >= u32(_e1719)) {
                                    phi_9478_ = 1f;
                                    break;
                                }
                                let _e1724 = global_6.member_27[_e1716];
                                let _e1727 = global_6.member_28[_e1716];
                                let _e1729 = _e1724.xyz;
                                let _e1732 = (_e1724.w * length((_e446 - _e1729)));
                                let _e1735 = global_6.member_25[0u];
                                let _e1741 = global_6.member_25[1u];
                                let _e1745 = (((_e446 + (_e453 * (_e1732 * _e1735))) + (_e1439 * (_e1732 * _e1741))) - _e1729);
                                let _e1746 = abs(_e1745);
                                let _e1749 = (_e1746.x >= _e1746.y);
                                phi_5593_ = _e1749;
                                if _e1749 {
                                    phi_5593_ = (_e1746.x >= _e1746.z);
                                }
                                let _e1753 = phi_5593_;
                                if _e1753 {
                                    phi_9444_ = select(1i, 0i, (_e1745.x > 0f));
                                    phi_9442_ = _e1746.x;
                                } else {
                                    let _e1758 = (_e1746.y >= _e1746.z);
                                    if _e1758 {
                                        phi_9445_ = select(3i, 2i, (_e1745.y > 0f));
                                    } else {
                                        phi_9445_ = select(5i, 4i, (_e1745.z > 0f));
                                    }
                                    let _e1766 = phi_9445_;
                                    phi_9444_ = _e1766;
                                    phi_9442_ = select(_e1746.z, _e1746.y, _e1758);
                                }
                                let _e1769 = phi_9444_;
                                let _e1771 = phi_9442_;
                                if (_e1771 <= 0f) {
                                    phi_9478_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e1774 = local_13[_e1769];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e1777 = local_14[_e1769];
                                let _e1782 = global_6.member_24[2u];
                                let _e1785 = (vec2<f32>(dot(_e1745, _e1774), dot(_e1745, _e1777)) / vec2((_e1771 * _e1782)));
                                let _e1789 = (_e1727.z + (_e1727.w / _e1771));
                                if (_e1789 > 1f) {
                                    phi_9478_ = 1f;
                                    break;
                                }
                                let _e1804 = global_6.member_24;
                                let _e1805 = _e1804.xy;
                                let _e1807 = (_e1727.xy + (vec2<f32>(f32((_e1769 - (i32(floor((f32(_e1769) / f32(3i)))) * 3i))), f32((_e1769 / 3i))) * _e1805));
                                let _e1817 = global_6.member_25[3u];
                                let _e1819 = (_e1807 + (vec2<f32>((0.5f + (0.5f * _e1785.x)), (0.5f - (0.5f * _e1785.y))) * _e1805));
                                let _e1821 = global_6.member_22;
                                let _e1822 = _e1821.xy;
                                let _e1823 = (_e1822 * 0.5f);
                                let _e1824 = (_e1807 + _e1823);
                                let _e1826 = ((_e1807 + _e1805) - _e1823);
                                let _e1831 = vec4<f32>(_e1824.x, _e1824.y, _e1826.x, _e1826.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1835 = global_6.member_25[2u];
                                        let _e1836 = i32(_e1835);
                                        if (_e1836 > 0i) {
                                            let _e1841 = global_6.member_10[3u];
                                            let _e1849 = (fract((52.982918f * fract(dot((_e1356 + vec2((5.588238f * _e1841))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_9461_ = vec2<f32>(cos(_e1849), sin(_e1849));
                                            phi_9459_ = 0f;
                                            phi_9458_ = 0f;
                                            phi_9457_ = 0i;
                                            loop {
                                                let _e1856 = phi_9461_;
                                                let _e1858 = phi_9459_;
                                                let _e1860 = phi_9458_;
                                                let _e1862 = phi_9457_;
                                                local_58 = _e1860;
                                                local_59 = _e1858;
                                                if (_e1862 < _e1836) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1866 = ((f32(_e1862) + 0.5f) * (1f / f32(_e1836)));
                                                    let _e1870 = (1f - (0.5f * _e1866));
                                                    let _e1875 = clamp((_e1819 + ((_e1856 * sqrt(_e1866)) * (_e1822 * _e1817))), _e1831.xy, _e1831.zw);
                                                    let _e1880 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1875.x, _e1875.y, _e1789).xy, _e1789);
                                                    phi_9461_ = vec2<f32>(((_e1856.x * -0.7373688f) - (_e1856.y * 0.6754903f)), ((_e1856.x * 0.6754903f) + (_e1856.y * -0.7373688f)));
                                                    phi_9459_ = (_e1858 + _e1870);
                                                    phi_9458_ = (_e1860 + (_e1870 * _e1880));
                                                    phi_9457_ = (_e1862 + 1i);
                                                }
                                            }
                                            let _e1895 = local_58;
                                            let _e1897 = local_59;
                                            phi_9460_ = (_e1895 / _e1897);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1902 = global_6.member_22[2u];
                                                let _e1903 = i32(_e1902);
                                                if (_e1903 <= 0i) {
                                                    let _e1907 = clamp(_e1819, _e1831.xy, _e1831.zw);
                                                    let _e1912 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1907.x, _e1907.y, _e1789).xy, _e1789);
                                                    phi_9456_ = _e1912;
                                                    break;
                                                }
                                                let _e1914 = ((_e1819 / _e1822) + vec2<f32>(0.5f, 0.5f));
                                                let _e1915 = floor(_e1914);
                                                let _e1916 = (_e1914 - _e1915);
                                                let _e1918 = (_e1903 == 1i);
                                                if _e1918 {
                                                    let _e1919 = (_e1916 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e1919);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e1919);
                                                    let _e1925 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e1916) / _e1925) - vec2<f32>(1f, 1f));
                                                    let _e1929 = local_9[1i];
                                                    local_10[1i] = ((_e1916 / _e1929) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1933 = (_e1916 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e1933);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e1933);
                                                    let _e1941 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e1916 * 2f)) / _e1941) - vec2<f32>(2f, 2f));
                                                    let _e1946 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e1916) / _e1946);
                                                    let _e1949 = local_9[2i];
                                                    local_10[2i] = ((_e1916 / _e1949) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1954 = select(3i, 2i, _e1918);
                                                phi_9449_ = 0f;
                                                phi_9446_ = 0i;
                                                loop {
                                                    let _e1956 = phi_9449_;
                                                    let _e1958 = phi_9446_;
                                                    local_60 = _e1956;
                                                    if (_e1958 < _e1954) {
                                                        phi_9455_ = _e1956;
                                                        phi_9452_ = 0i;
                                                        loop {
                                                            let _e1961 = phi_9455_;
                                                            let _e1963 = phi_9452_;
                                                            local_78 = _e1961;
                                                            if (_e1963 < _e1954) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1967 = local_10[_e1963][0u];
                                                                let _e1970 = local_10[_e1958][1u];
                                                                let _e1976 = clamp((_e1822 * ((_e1915 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1967, _e1970))), _e1831.xy, _e1831.zw);
                                                                let _e1979 = local_9[_e1963][0u];
                                                                let _e1982 = local_9[_e1958][1u];
                                                                let _e1988 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1976.x, _e1976.y, _e1789).xy, _e1789);
                                                                phi_9455_ = (_e1961 + ((_e1979 * _e1982) * _e1988));
                                                                phi_9452_ = (_e1963 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3440 = local_78;
                                                        phi_9449_ = _e3440;
                                                        phi_9446_ = (_e1958 + 1i);
                                                    }
                                                }
                                                let _e1994 = local_60;
                                                phi_9456_ = (_e1994 * select(0.0069444445f, 0.0625f, _e1918));
                                                break;
                                            }
                                        }
                                        let _e1997 = phi_9456_;
                                        phi_9460_ = _e1997;
                                        break;
                                    }
                                }
                                let _e1999 = phi_9460_;
                                phi_9478_ = _e1999;
                                break;
                            }
                        }
                        let _e2001 = phi_9478_;
                        phi_9544_ = (_e1460 * _e2001);
                    }
                    let _e2004 = phi_9544_;
                    let _e2005 = dot(_e438, _e1439);
                    local_76 = (_e1407 + (((_e1233 * max(_e2005, 0f)) * _e2004) + (_e2004 * ((pow(max(dot(_e438, normalize((_e1439 + _e448))), 0f), _e1256) * _e1260) * step(0f, _e2005)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3407 = local_76;
                    phi_9300_ = _e3407;
                    phi_9297_ = (_e1409 + bitcast<u32>(1i));
                }
            }
            let _e3451 = local_79;
            phi_9299_ = _e3451;
        }
        let _e2023 = phi_9299_;
        phi_9298_ = _e2023;
    } else {
        let _e2024 = clamp(_e228.x, 0f, 1f);
        let _e2025 = clamp(_e225.w, 0.045f, 1f);
        let _e2026 = (_e2025 * _e2025);
        let _e2028 = (_e1233 * (1f - _e2024));
        let _e2030 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1233, vec3(_e2024));
        let _e2031 = (_e429 > 0f);
        phi_9024_ = _e438;
        if _e2031 {
            let _e2032 = dpdx(_e446);
            let _e2033 = dpdy(_e446);
            let _e2034 = cross(_e2032, _e2033);
            phi_9025_ = _e438;
            if (dot(_e2034, _e2034) > 0.00000000000000000001f) {
                phi_9025_ = normalize(((normalize(_e2034) * select(1f, -1f, (dot(_e2034, _e448) < 0f))) + (_e438 - _e389)));
            }
            let _e2046 = phi_9025_;
            phi_9024_ = _e2046;
        }
        let _e2048 = phi_9024_;
        let _e2050 = max(dot(_e2048, _e448), 0.0001f);
        let _e2053 = dot(_e2048, _e442);
        let _e2054 = clamp(_e2053, 0f, 1f);
        let _e2056 = clamp(dot(_e2048, _e450), 0f, 1f);
        let _e2058 = clamp(dot(_e448, _e450), 0f, 1f);
        phi_9029_ = _e2050;
        phi_9028_ = _e2058;
        if _e2031 {
            phi_9029_ = max(_e2050, 0.5f);
            phi_9028_ = max(_e2058, 0.5f);
        }
        let _e2062 = phi_9029_;
        let _e2064 = phi_9028_;
        let _e2067 = (vec3<f32>(1f, 1f, 1f) - _e2030);
        let _e2069 = (_e2030 + (_e2067 * pow((1f - _e2064), 5f)));
        let _e2070 = (_e2026 * _e2026);
        let _e2072 = (_e2070 - 1f);
        let _e2074 = (((_e2056 * _e2056) * _e2072) + 1f);
        let _e2079 = (1f - _e2070);
        let _e2082 = sqrt((((_e2062 * _e2062) * _e2079) + _e2070));
        let _e2101 = ((((((vec3<f32>(1f, 1f, 1f) - _e2069) * _e2028) * clamp(dot(_e438, _e442), 0f, 1f)) + (((_e2069 * ((_e2070 / ((3.1415927f * _e2074) * _e2074)) * (0.5f / max(((_e2054 * _e2082) + (_e2062 * sqrt((((_e2054 * _e2054) * _e2079) + _e2070)))), 0.00001f)))) * 3.1415927f) * _e2054)) * _e1240) * _e1231);
        phi_9124_ = _e2101;
        if _e2031 {
            phi_9124_ = (_e2101 + (((((_e2028 * _e1240) * _e1231) * _e429) * clamp(-(_e2053), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e448), _e442), 0f, 1f), 3f)))));
        }
        let _e2117 = phi_9124_;
        let _e2120 = global_6.member_29[0u];
        if (_e2120 > 0.5f) {
            let _e2126 = textureSample(global_12, global_13, (((vec2<f32>(_e2062, _e2025) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2129 = global_6.member_29;
            let _e2136 = ((_e2129.z * _e438.x) - (_e2129.w * _e438.z));
            let _e2140 = ((_e2129.w * _e438.x) + (_e2129.z * _e438.z));
            let _e2144 = (1.092548f * _e2136);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e438.y), (0.488603f * _e2140), (0.488603f * _e2136), (_e2144 * _e438.y), ((1.092548f * _e438.y) * _e2140), (0.315392f * (((3f * _e2140) * _e2140) - 1f)), (_e2144 * _e2140), (0.546274f * ((_e2136 * _e2136) - (_e438.y * _e438.y))));
            phi_9042_ = vec3<f32>(0f, 0f, 0f);
            phi_9041_ = 0i;
            loop {
                let _e2159 = phi_9042_;
                let _e2161 = phi_9041_;
                local_61 = _e2159;
                if (_e2161 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2165 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2161, 0i)), 0i);
                    let _e2168 = local_8[_e2161];
                    phi_9042_ = (_e2159 + (_e2165.xyz * _e2168));
                    phi_9041_ = (_e2161 + 1i);
                }
            }
            let _e2173 = local_61;
            let _e2177 = global_6.member_29[1u];
            let _e2180 = reflect(-(_e448), _e2048);
            let _e2197 = vec2<f32>(((atan2(((_e2129.z * _e2180.x) - (_e2129.w * _e2180.z)), -(((_e2129.w * _e2180.x) + (_e2129.z * _e2180.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2180.y, -1f, 1f)) * 0.31830987f));
            let _e2198 = (_e2025 * 5f);
            let _e2200 = min(i32(_e2198), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2202 = local_6[_e2200];
            let _e2206 = ((_e2197 * vec2<f32>(_e2202.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2207 = floor(_e2206);
            let _e2208 = (_e2206 - _e2207);
            let _e2210 = i32(_e2207.x);
            let _e2212 = i32(_e2207.y);
            phi_9044_ = _e2210;
            if (_e2210 < 0i) {
                phi_9044_ = (_e2210 + _e2202.z);
            }
            let _e2217 = phi_9044_;
            phi_9045_ = _e2217;
            if (_e2217 >= _e2202.z) {
                phi_9045_ = (_e2217 - _e2202.z);
            }
            let _e2222 = phi_9045_;
            let _e2223 = (_e2222 + 1i);
            let _e2225 = select(_e2223, 0i, (_e2223 == _e2202.z));
            let _e2229 = min((_e2212 + 1i), (_e2202.w - 1i));
            let _e2230 = max(_e2212, 0i);
            let _e2231 = _e2202.xy;
            let _e2234 = textureLoad(global_11, (_e2231 + vec2<i32>(_e2222, _e2230)), 0i);
            let _e2238 = textureLoad(global_11, (_e2231 + vec2<i32>(_e2225, _e2230)), 0i);
            let _e2242 = textureLoad(global_11, (_e2231 + vec2<i32>(_e2222, _e2229)), 0i);
            let _e2246 = textureLoad(global_11, (_e2231 + vec2<i32>(_e2225, _e2229)), 0i);
            let _e2249 = vec3(_e2208.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2257 = local_7[(_e2200 + 1i)];
            let _e2261 = ((_e2197 * vec2<f32>(_e2257.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2262 = floor(_e2261);
            let _e2263 = (_e2261 - _e2262);
            let _e2265 = i32(_e2262.x);
            let _e2267 = i32(_e2262.y);
            phi_9051_ = _e2265;
            if (_e2265 < 0i) {
                phi_9051_ = (_e2265 + _e2257.z);
            }
            let _e2272 = phi_9051_;
            phi_9052_ = _e2272;
            if (_e2272 >= _e2257.z) {
                phi_9052_ = (_e2272 - _e2257.z);
            }
            let _e2277 = phi_9052_;
            let _e2278 = (_e2277 + 1i);
            let _e2280 = select(_e2278, 0i, (_e2278 == _e2257.z));
            let _e2284 = min((_e2267 + 1i), (_e2257.w - 1i));
            let _e2285 = max(_e2267, 0i);
            let _e2286 = _e2257.xy;
            let _e2289 = textureLoad(global_11, (_e2286 + vec2<i32>(_e2277, _e2285)), 0i);
            let _e2293 = textureLoad(global_11, (_e2286 + vec2<i32>(_e2280, _e2285)), 0i);
            let _e2297 = textureLoad(global_11, (_e2286 + vec2<i32>(_e2277, _e2284)), 0i);
            let _e2301 = textureLoad(global_11, (_e2286 + vec2<i32>(_e2280, _e2284)), 0i);
            let _e2304 = vec3(_e2263.x);
            phi_9087_ = (max(_e2173, vec3<f32>(0f, 0f, 0f)) * _e2177);
            phi_9075_ = _e2126.xy;
            phi_9059_ = (mix(mix(mix(_e2234.xyz, _e2238.xyz, _e2249), mix(_e2242.xyz, _e2246.xyz, _e2249), vec3(_e2208.y)), mix(mix(_e2289.xyz, _e2293.xyz, _e2304), mix(_e2297.xyz, _e2301.xyz, _e2304), vec3(_e2263.y)), vec3((_e2198 - f32(_e2200)))) * _e2177);
        } else {
            let _e2316 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2025) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2329 = global_6.member_9;
            let _e2330 = _e2329.xyz;
            let _e2332 = global_6.member_8;
            let _e2333 = _e2332.xyz;
            let _e2341 = global_6.member_8[3u];
            let _e2342 = (mix(_e2330, _e2333, vec3(((_e438.y * 0.5f) + 0.5f))) * _e2341);
            phi_9087_ = _e2342;
            phi_9075_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2316.x * _e2316.x), exp2((-9.28f * _e2062))) * _e2316.x) + _e2316.y)) + _e2316.zw);
            phi_9059_ = mix((mix(_e2330, _e2333, vec3(((reflect(-(_e448), _e2048).y * 0.5f) + 0.5f))) * _e2341), _e2342, vec3(_e2025));
        }
        let _e2354 = phi_9087_;
        let _e2356 = phi_9075_;
        let _e2358 = phi_9059_;
        let _e2361 = global_26.member_6[3u];
        let _e2362 = (_e2361 > 0.5f);
        phi_3182_ = _e2362;
        if _e2362 {
            let _e2365 = global_6.member_33[2u];
            phi_3182_ = (_e2365 > 0.5f);
        }
        let _e2368 = phi_3182_;
        phi_9096_ = _e2358;
        if _e2368 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2371 = global_6.member_31;
                    let _e2372 = _e2371.xyz;
                    let _e2375 = global_6.member_33[0u];
                    let _e2380 = global_6.member_31[3u];
                    let _e2389 = global_6.member_32[1u];
                    let _e2395 = global_6.member_32[0u];
                    let _e2398 = (((_e2395 * (1f - smoothstep((_e2375 * 0.5f), _e2375, abs((dot(_e2372, _e446) - _e2380))))) * smoothstep(0.5f, 0.9f, dot(_e453, _e2372))) * (1f - smoothstep((_e2389 * 0.5f), _e2389, _e2025)));
                    if (_e2398 <= 0f) {
                        phi_9072_ = _e2358;
                        break;
                    }
                    let _e2405 = global_6.member_32[3u];
                    let _e2407 = (_e446 + ((_e438 - (_e2372 * dot(_e438, _e2372))) * _e2405));
                    let _e2409 = global_6.member_30;
                    let _e2414 = (_e2409 * vec4<f32>(_e2407.x, _e2407.y, _e2407.z, 1f));
                    let _e2426 = global_6.member_32[2u];
                    phi_9071_ = 0f;
                    phi_9070_ = vec3<f32>(0f, 0f, 0f);
                    phi_9069_ = 0i;
                    loop {
                        let _e2429 = phi_9071_;
                        let _e2431 = phi_9070_;
                        let _e2433 = phi_9069_;
                        local_62 = _e2431;
                        local_63 = _e2429;
                        if (_e2433 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2435 = f32(_e2433);
                            let _e2440 = (_e2435 * 2.3999631f);
                            let _e2444 = global_6.member_33[1u];
                            let _e2449 = ((((vec2<f32>(_e2414.x, -(_e2414.y)) / vec2(_e2414.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2440) * _e2444), sin(_e2440)) * (sqrt(((_e2435 + 0.5f) * 0.083333336f)) * (_e2426 * _e2025))));
                            let _e2451 = min(_e2449, (vec2<f32>(1f, 1f) - _e2449));
                            let _e2455 = smoothstep(0f, 0.04f, min(_e2451.x, _e2451.y));
                            let _e2457 = textureSampleLevel(global_20, global_2, clamp(_e2449, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2458 = _e2457.xyz;
                            phi_9071_ = (_e2429 + (_e2457.w * _e2455));
                            phi_9070_ = (_e2431 + ((_e2458 / (vec3<f32>(1f, 1f, 1f) - min(_e2458, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2455));
                            phi_9069_ = (_e2433 + 1i);
                        }
                    }
                    let _e2469 = local_62;
                    let _e2472 = local_63;
                    phi_9072_ = mix(_e2358, ((_e2469 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2358 * (1f - (_e2472 * 0.083333336f)))), vec3(_e2398));
                    break;
                }
            }
            let _e2480 = phi_9072_;
            phi_9096_ = _e2480;
        }
        let _e2482 = phi_9096_;
        let _e2487 = ((_e2030 * _e2356.x) + vec3(_e2356.y));
        let _e2494 = (_e2117 + (((((vec3<f32>(1f, 1f, 1f) - _e2487) * _e2028) * _e2354) + (_e2487 * _e2482)) * _e1247));
        let _e2497 = global_6.member_13[3u];
        phi_9301_ = _e2494;
        if (_e2497 > 0.5f) {
            let _e2500 = global_6.member_11;
            let _e2505 = global_6.member_11[3u];
            let _e2507 = global_9;
            let _e2508 = _e2507.xy;
            let _e2510 = global_6.member_12;
            let _e2515 = global_6.member_13;
            let _e2518 = clamp(floor((_e2508 * _e2510.xy)), vec2<f32>(0f, 0f), (_e2515.xy - vec2<f32>(1f, 1f)));
            let _e2523 = global_6.member_12[2u];
            let _e2527 = global_6.member_12[3u];
            let _e2532 = global_6.member_13[2u];
            let _e2537 = global_6.member_13[1u];
            let _e2543 = global_6.member_13[0u];
            let _e2547 = u32(((((clamp(floor(((log2(max((dot(_e2500.xyz, _e446) + _e2505), 0.000001f)) * _e2523) + _e2527)), 0f, (_e2532 - 1f)) * _e2537) + _e2518.y) * _e2543) + _e2518.x));
            let _e2554 = global_18.member[(_e2547 >> bitcast<u32>(2i))][(_e2547 & 3u)];
            let _e2555 = (_e2554 & 65535u);
            phi_9246_ = _e2494;
            phi_9127_ = _e2555;
            loop {
                let _e2559 = phi_9246_;
                let _e2561 = phi_9127_;
                local_83 = _e2559;
                if (_e2561 < (_e2555 + (_e2554 >> bitcast<u32>(16i)))) {
                    let _e2564 = (_e2561 / 3u);
                    let _e2571 = global_19.member[(_e2564 >> bitcast<u32>(2i))][(_e2564 & 3u)];
                    let _e2577 = ((_e2571 >> bitcast<u32>(((_e2561 - (_e2564 * 3u)) * 10u))) & 1023u);
                    let _e2580 = global_14.member[_e2577];
                    let _e2582 = (_e2580.xyz - _e446);
                    let _e2583 = dot(_e2582, _e2582);
                    let _e2585 = (_e2583 * _e2580.w);
                    let _e2588 = clamp((1f - (_e2585 * _e2585)), 0f, 1f);
                    let _e2591 = (_e2582 * inverseSqrt(max(_e2583, 0.00000001f)));
                    let _e2594 = global_16.member[_e2577];
                    let _e2597 = global_17.member[_e2577];
                    let _e2605 = clamp(((dot(-(_e2591), _e2597.xyz) * _e2594.w) + _e2597.w), 0f, 1f);
                    let _e2612 = (_e2594.xyz * ((((_e2588 * _e2588) * _e2605) * _e2605) / max(_e2583, 0.0001f)));
                    phi_9244_ = _e2612;
                    if _e456 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2616 = global_6.member_21[2u];
                                let _e2617 = u32(_e2616);
                                if (_e2577 < _e2617) {
                                    let _e2621 = global_6.member_26[_e2577];
                                    let _e2624 = global_6.member_15[_e2577];
                                    let _e2633 = (_e2621.z * max((_e2624 * vec4<f32>(_e446.x, _e446.y, _e446.z, 1f)).w, 0f));
                                    let _e2636 = global_6.member_25[0u];
                                    let _e2642 = global_6.member_25[1u];
                                    let _e2645 = ((_e446 + (_e453 * (_e2633 * _e2636))) + (_e2591 * (_e2633 * _e2642)));
                                    let _e2650 = (_e2624 * vec4<f32>(_e2645.x, _e2645.y, _e2645.z, 1f));
                                    if (_e2650.w <= 0f) {
                                        phi_9164_ = 1f;
                                        break;
                                    }
                                    let _e2655 = (_e2650.xyz / vec3(_e2650.w));
                                    let _e2657 = (_e2655.x < 0f);
                                    phi_7488_ = _e2657;
                                    if !(_e2657) {
                                        phi_7488_ = (_e2655.x > 1f);
                                    }
                                    let _e2661 = phi_7488_;
                                    phi_7495_ = _e2661;
                                    if !(_e2661) {
                                        phi_7495_ = (_e2655.y < 0f);
                                    }
                                    let _e2666 = phi_7495_;
                                    phi_7502_ = _e2666;
                                    if !(_e2666) {
                                        phi_7502_ = (_e2655.y > 1f);
                                    }
                                    let _e2671 = phi_7502_;
                                    phi_7509_ = _e2671;
                                    if !(_e2671) {
                                        phi_7509_ = (_e2655.z > 1f);
                                    }
                                    let _e2676 = phi_7509_;
                                    if _e2676 {
                                        phi_9164_ = 1f;
                                        break;
                                    }
                                    let _e2679 = _e2621.xy;
                                    let _e2681 = global_6.member_23;
                                    let _e2682 = _e2681.zw;
                                    let _e2685 = global_6.member_25[3u];
                                    let _e2687 = (_e2679 + (_e2655.xy * _e2682));
                                    let _e2689 = global_6.member_22;
                                    let _e2690 = _e2689.xy;
                                    let _e2691 = (_e2690 * 0.5f);
                                    let _e2692 = (_e2679 + _e2691);
                                    let _e2694 = ((_e2679 + _e2682) - _e2691);
                                    let _e2699 = vec4<f32>(_e2692.x, _e2692.y, _e2694.x, _e2694.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2703 = global_6.member_25[2u];
                                            let _e2704 = i32(_e2703);
                                            if (_e2704 > 0i) {
                                                let _e2709 = global_6.member_10[3u];
                                                let _e2717 = (fract((52.982918f * fract(dot((_e2508 + vec2((5.588238f * _e2709))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_9163_ = vec2<f32>(cos(_e2717), sin(_e2717));
                                                phi_9161_ = 0f;
                                                phi_9160_ = 0f;
                                                phi_9159_ = 0i;
                                                loop {
                                                    let _e2724 = phi_9163_;
                                                    let _e2726 = phi_9161_;
                                                    let _e2728 = phi_9160_;
                                                    let _e2730 = phi_9159_;
                                                    local_64 = _e2728;
                                                    local_65 = _e2726;
                                                    if (_e2730 < _e2704) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2734 = ((f32(_e2730) + 0.5f) * (1f / f32(_e2704)));
                                                        let _e2738 = (1f - (0.5f * _e2734));
                                                        let _e2743 = clamp((_e2687 + ((_e2724 * sqrt(_e2734)) * (_e2690 * _e2685))), _e2699.xy, _e2699.zw);
                                                        let _e2748 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2743.x, _e2743.y, _e2655.z).xy, _e2655.z);
                                                        phi_9163_ = vec2<f32>(((_e2724.x * -0.7373688f) - (_e2724.y * 0.6754903f)), ((_e2724.x * 0.6754903f) + (_e2724.y * -0.7373688f)));
                                                        phi_9161_ = (_e2726 + _e2738);
                                                        phi_9160_ = (_e2728 + (_e2738 * _e2748));
                                                        phi_9159_ = (_e2730 + 1i);
                                                    }
                                                }
                                                let _e2763 = local_64;
                                                let _e2765 = local_65;
                                                phi_9162_ = (_e2763 / _e2765);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2770 = global_6.member_22[2u];
                                                    let _e2771 = i32(_e2770);
                                                    if (_e2771 <= 0i) {
                                                        let _e2775 = clamp(_e2687, _e2699.xy, _e2699.zw);
                                                        let _e2780 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2775.x, _e2775.y, _e2655.z).xy, _e2655.z);
                                                        phi_9158_ = _e2780;
                                                        break;
                                                    }
                                                    let _e2782 = ((_e2687 / _e2690) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2783 = floor(_e2782);
                                                    let _e2784 = (_e2782 - _e2783);
                                                    let _e2786 = (_e2771 == 1i);
                                                    if _e2786 {
                                                        let _e2787 = (_e2784 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e2787);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e2787);
                                                        let _e2793 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e2784) / _e2793) - vec2<f32>(1f, 1f));
                                                        let _e2797 = local_2[1i];
                                                        local_3[1i] = ((_e2784 / _e2797) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2801 = (_e2784 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e2801);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e2801);
                                                        let _e2809 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2784 * 2f)) / _e2809) - vec2<f32>(2f, 2f));
                                                        let _e2814 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e2784) / _e2814);
                                                        let _e2817 = local_2[2i];
                                                        local_3[2i] = ((_e2784 / _e2817) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2822 = select(3i, 2i, _e2786);
                                                    phi_9151_ = 0f;
                                                    phi_9148_ = 0i;
                                                    loop {
                                                        let _e2824 = phi_9151_;
                                                        let _e2826 = phi_9148_;
                                                        local_66 = _e2824;
                                                        if (_e2826 < _e2822) {
                                                            phi_9157_ = _e2824;
                                                            phi_9154_ = 0i;
                                                            loop {
                                                                let _e2829 = phi_9157_;
                                                                let _e2831 = phi_9154_;
                                                                local_81 = _e2829;
                                                                if (_e2831 < _e2822) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2835 = local_3[_e2831][0u];
                                                                    let _e2838 = local_3[_e2826][1u];
                                                                    let _e2844 = clamp((_e2690 * ((_e2783 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2835, _e2838))), _e2699.xy, _e2699.zw);
                                                                    let _e2847 = local_2[_e2831][0u];
                                                                    let _e2850 = local_2[_e2826][1u];
                                                                    let _e2856 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2844.x, _e2844.y, _e2655.z).xy, _e2655.z);
                                                                    phi_9157_ = (_e2829 + ((_e2847 * _e2850) * _e2856));
                                                                    phi_9154_ = (_e2831 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e3491 = local_81;
                                                            phi_9151_ = _e3491;
                                                            phi_9148_ = (_e2826 + 1i);
                                                        }
                                                    }
                                                    let _e2862 = local_66;
                                                    phi_9158_ = (_e2862 * select(0.0069444445f, 0.0625f, _e2786));
                                                    break;
                                                }
                                            }
                                            let _e2865 = phi_9158_;
                                            phi_9162_ = _e2865;
                                            break;
                                        }
                                    }
                                    let _e2867 = phi_9162_;
                                    phi_9164_ = _e2867;
                                    break;
                                }
                                let _e2868 = (_e2577 - _e2617);
                                let _e2871 = global_6.member_21[3u];
                                if (_e2868 >= u32(_e2871)) {
                                    phi_9164_ = 1f;
                                    break;
                                }
                                let _e2876 = global_6.member_27[_e2868];
                                let _e2879 = global_6.member_28[_e2868];
                                let _e2881 = _e2876.xyz;
                                let _e2884 = (_e2876.w * length((_e446 - _e2881)));
                                let _e2887 = global_6.member_25[0u];
                                let _e2893 = global_6.member_25[1u];
                                let _e2897 = (((_e446 + (_e453 * (_e2884 * _e2887))) + (_e2591 * (_e2884 * _e2893))) - _e2881);
                                let _e2898 = abs(_e2897);
                                let _e2901 = (_e2898.x >= _e2898.y);
                                phi_7581_ = _e2901;
                                if _e2901 {
                                    phi_7581_ = (_e2898.x >= _e2898.z);
                                }
                                let _e2905 = phi_7581_;
                                if _e2905 {
                                    phi_9130_ = select(1i, 0i, (_e2897.x > 0f));
                                    phi_9128_ = _e2898.x;
                                } else {
                                    let _e2910 = (_e2898.y >= _e2898.z);
                                    if _e2910 {
                                        phi_9131_ = select(3i, 2i, (_e2897.y > 0f));
                                    } else {
                                        phi_9131_ = select(5i, 4i, (_e2897.z > 0f));
                                    }
                                    let _e2918 = phi_9131_;
                                    phi_9130_ = _e2918;
                                    phi_9128_ = select(_e2898.z, _e2898.y, _e2910);
                                }
                                let _e2921 = phi_9130_;
                                let _e2923 = phi_9128_;
                                if (_e2923 <= 0f) {
                                    phi_9164_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2926 = local_4[_e2921];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2929 = local_5[_e2921];
                                let _e2934 = global_6.member_24[2u];
                                let _e2937 = (vec2<f32>(dot(_e2897, _e2926), dot(_e2897, _e2929)) / vec2((_e2923 * _e2934)));
                                let _e2941 = (_e2879.z + (_e2879.w / _e2923));
                                if (_e2941 > 1f) {
                                    phi_9164_ = 1f;
                                    break;
                                }
                                let _e2956 = global_6.member_24;
                                let _e2957 = _e2956.xy;
                                let _e2959 = (_e2879.xy + (vec2<f32>(f32((_e2921 - (i32(floor((f32(_e2921) / f32(3i)))) * 3i))), f32((_e2921 / 3i))) * _e2957));
                                let _e2969 = global_6.member_25[3u];
                                let _e2971 = (_e2959 + (vec2<f32>((0.5f + (0.5f * _e2937.x)), (0.5f - (0.5f * _e2937.y))) * _e2957));
                                let _e2973 = global_6.member_22;
                                let _e2974 = _e2973.xy;
                                let _e2975 = (_e2974 * 0.5f);
                                let _e2976 = (_e2959 + _e2975);
                                let _e2978 = ((_e2959 + _e2957) - _e2975);
                                let _e2983 = vec4<f32>(_e2976.x, _e2976.y, _e2978.x, _e2978.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2987 = global_6.member_25[2u];
                                        let _e2988 = i32(_e2987);
                                        if (_e2988 > 0i) {
                                            let _e2993 = global_6.member_10[3u];
                                            let _e3001 = (fract((52.982918f * fract(dot((_e2508 + vec2((5.588238f * _e2993))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_9147_ = vec2<f32>(cos(_e3001), sin(_e3001));
                                            phi_9145_ = 0f;
                                            phi_9144_ = 0f;
                                            phi_9143_ = 0i;
                                            loop {
                                                let _e3008 = phi_9147_;
                                                let _e3010 = phi_9145_;
                                                let _e3012 = phi_9144_;
                                                let _e3014 = phi_9143_;
                                                local_67 = _e3012;
                                                local_68 = _e3010;
                                                if (_e3014 < _e2988) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3018 = ((f32(_e3014) + 0.5f) * (1f / f32(_e2988)));
                                                    let _e3022 = (1f - (0.5f * _e3018));
                                                    let _e3027 = clamp((_e2971 + ((_e3008 * sqrt(_e3018)) * (_e2974 * _e2969))), _e2983.xy, _e2983.zw);
                                                    let _e3032 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3027.x, _e3027.y, _e2941).xy, _e2941);
                                                    phi_9147_ = vec2<f32>(((_e3008.x * -0.7373688f) - (_e3008.y * 0.6754903f)), ((_e3008.x * 0.6754903f) + (_e3008.y * -0.7373688f)));
                                                    phi_9145_ = (_e3010 + _e3022);
                                                    phi_9144_ = (_e3012 + (_e3022 * _e3032));
                                                    phi_9143_ = (_e3014 + 1i);
                                                }
                                            }
                                            let _e3047 = local_67;
                                            let _e3049 = local_68;
                                            phi_9146_ = (_e3047 / _e3049);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3054 = global_6.member_22[2u];
                                                let _e3055 = i32(_e3054);
                                                if (_e3055 <= 0i) {
                                                    let _e3059 = clamp(_e2971, _e2983.xy, _e2983.zw);
                                                    let _e3064 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3059.x, _e3059.y, _e2941).xy, _e2941);
                                                    phi_9142_ = _e3064;
                                                    break;
                                                }
                                                let _e3066 = ((_e2971 / _e2974) + vec2<f32>(0.5f, 0.5f));
                                                let _e3067 = floor(_e3066);
                                                let _e3068 = (_e3066 - _e3067);
                                                let _e3070 = (_e3055 == 1i);
                                                if _e3070 {
                                                    let _e3071 = (_e3068 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3071);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3071);
                                                    let _e3077 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3068) / _e3077) - vec2<f32>(1f, 1f));
                                                    let _e3081 = local[1i];
                                                    local_1[1i] = ((_e3068 / _e3081) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3085 = (_e3068 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3085);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3085);
                                                    let _e3093 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3068 * 2f)) / _e3093) - vec2<f32>(2f, 2f));
                                                    let _e3098 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3068) / _e3098);
                                                    let _e3101 = local[2i];
                                                    local_1[2i] = ((_e3068 / _e3101) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3106 = select(3i, 2i, _e3070);
                                                phi_9135_ = 0f;
                                                phi_9132_ = 0i;
                                                loop {
                                                    let _e3108 = phi_9135_;
                                                    let _e3110 = phi_9132_;
                                                    local_69 = _e3108;
                                                    if (_e3110 < _e3106) {
                                                        phi_9141_ = _e3108;
                                                        phi_9138_ = 0i;
                                                        loop {
                                                            let _e3113 = phi_9141_;
                                                            let _e3115 = phi_9138_;
                                                            local_82 = _e3113;
                                                            if (_e3115 < _e3106) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3119 = local_1[_e3115][0u];
                                                                let _e3122 = local_1[_e3110][1u];
                                                                let _e3128 = clamp((_e2974 * ((_e3067 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3119, _e3122))), _e2983.xy, _e2983.zw);
                                                                let _e3131 = local[_e3115][0u];
                                                                let _e3134 = local[_e3110][1u];
                                                                let _e3140 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3128.x, _e3128.y, _e2941).xy, _e2941);
                                                                phi_9141_ = (_e3113 + ((_e3131 * _e3134) * _e3140));
                                                                phi_9138_ = (_e3115 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3510 = local_82;
                                                        phi_9135_ = _e3510;
                                                        phi_9132_ = (_e3110 + 1i);
                                                    }
                                                }
                                                let _e3146 = local_69;
                                                phi_9142_ = (_e3146 * select(0.0069444445f, 0.0625f, _e3070));
                                                break;
                                            }
                                        }
                                        let _e3149 = phi_9142_;
                                        phi_9146_ = _e3149;
                                        break;
                                    }
                                }
                                let _e3151 = phi_9146_;
                                phi_9164_ = _e3151;
                                break;
                            }
                        }
                        let _e3153 = phi_9164_;
                        phi_9244_ = (_e2612 * _e3153);
                    }
                    let _e3156 = phi_9244_;
                    let _e3158 = normalize((_e2591 + _e448));
                    let _e3160 = clamp(dot(_e438, _e2591), 0f, 1f);
                    let _e3162 = clamp(dot(_e438, _e3158), 0f, 1f);
                    let _e3168 = (_e2030 + (_e2067 * pow((1f - clamp(dot(_e448, _e3158), 0f, 1f)), 5f)));
                    let _e3171 = (((_e3162 * _e3162) * _e2072) + 1f);
                    local_80 = (_e2559 + (((((vec3<f32>(1f, 1f, 1f) - _e3168) * _e2028) + ((_e3168 * ((_e2070 / ((3.1415927f * _e3171) * _e3171)) * (0.5f / max(((_e3160 * _e2082) + (_e2062 * sqrt((((_e3160 * _e3160) * _e2079) + _e2070)))), 0.00001f)))) * 3.1415927f)) * _e3160) * _e3156));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3477 = local_80;
                    phi_9246_ = _e3477;
                    phi_9127_ = (_e2561 + bitcast<u32>(1i));
                }
            }
            let _e3521 = local_83;
            phi_9301_ = _e3521;
        }
        let _e3196 = phi_9301_;
        phi_9298_ = _e3196;
    }
    let _e3198 = phi_9298_;
    let _e3201 = global_26.member_1[1u];
    let _e3205 = -(length(_e447));
    let _e3208 = global_6.member_7[3u];
    let _e3214 = global_6.member_9[3u];
    phi_9347_ = (1f - exp((_e3205 * _e3208)));
    if (_e3214 != 0f) {
        let _e3218 = (_e3214 * (_e446 - _e445).y);
        if (abs(_e3218) < 0.0001f) {
            phi_9344_ = (1f - (0.5f * _e3218));
        } else {
            phi_9344_ = ((1f - exp(min(-(_e3218), 60f))) / _e3218);
        }
        let _e3229 = phi_9344_;
        let _e3233 = global_6.member_6[1u];
        let _e3236 = global_6.member_6[3u];
        phi_9347_ = (1f - exp(((_e3205 * (_e3208 * exp(min((-(_e3214) * (_e3233 - _e3236)), 30f)))) * _e3229)));
    }
    let _e3247 = phi_9347_;
    let _e3249 = global_6.member_7;
    let _e3252 = mix(mix(_e3198, _e1233, vec3(_e3201)), _e3249.xyz, vec3(_e3247));
    let _e3255 = global_6.member_33[3u];
    phi_9348_ = _e3252;
    if (_e3255 > 0.5f) {
        phi_9348_ = (_e3252 / (vec3<f32>(1f, 1f, 1f) + _e3252));
    }
    let _e3260 = phi_9348_;
    global_29 = vec4<f32>(_e3260.x, _e3260.y, _e3260.z, _e379);
    let _e3265 = global_31;
    let _e3266 = global_32;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3266.w <= 0f) {
                phi_9441_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_9441_ = (((_e3266.xy / vec2(_e3266.w)) - (_e3265.xy / vec2(_e3265.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3280 = phi_9441_;
    global_30 = _e3280;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(2) param_2: vec2<f32>, @location(1) param_3: vec3<f32>, @location(3) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @builtin(front_facing) param_6: bool, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_15 = param_1;
    global_21 = param_2;
    global_22 = param_3;
    global_23 = param_4;
    global_25 = param_5;
    global_27 = param_6;
    global_28 = param_7;
    global_31 = param_8;
    global_32 = param_9;
    function_();
    let _e22 = global_29;
    let _e23 = global_30;
    return FragmentOutput(_e22, _e23);
}
