// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7d00968d26fd3dcf
// glsl-fnv1a64: 508e69670ad04374

diagnostic(off, derivative_uniformity);

struct type_21 {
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

struct type_36 {
    member: array<u32>,
}

struct type_43 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_49 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
    member: array<vec4<u32>, 1024>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_4: type_36;
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
@group(2) @binding(13) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec2<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec4<f32>;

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
    var phi_11240_: vec2<f32>;
    var phi_11241_: vec2<f32>;
    var phi_11242_: vec2<f32>;
    var phi_11243_: vec2<f32>;
    var phi_11244_: vec2<f32>;
    var phi_11245_: vec2<f32>;
    var phi_11246_: vec2<f32>;
    var phi_11247_: vec2<f32>;
    var phi_11248_: vec2<f32>;
    var phi_11249_: vec4<f32>;
    var phi_11250_: vec4<f32>;
    var phi_11251_: vec4<f32>;
    var phi_11422_: vec4<f32>;
    var phi_11400_: vec2<f32>;
    var phi_11373_: vec4<f32>;
    var phi_11353_: vec2<f32>;
    var phi_11328_: vec4<f32>;
    var phi_11309_: vec2<f32>;
    var phi_11290_: vec3<f32>;
    var phi_11270_: vec3<f32>;
    var phi_11252_: vec4<f32>;
    var phi_11255_: vec3<f32>;
    var phi_11253_: f32;
    var local_22: vec3<f32>;
    var phi_12290_: vec2<f32>;
    var phi_12216_: f32;
    var phi_11627_: vec3<f32>;
    var phi_11258_: vec3<f32>;
    var phi_11285_: vec3<f32>;
    var phi_12099_: vec4<f32>;
    var phi_11267_: vec3<f32>;
    var phi_11259_: vec3<f32>;
    var phi_11340_: vec2<f32>;
    var phi_11341_: vec3<f32>;
    var phi_11391_: vec3<f32>;
    var phi_11384_: vec2<f32>;
    var phi_11385_: vec3<f32>;
    var phi_11440_: vec3<f32>;
    var phi_11433_: vec2<f32>;
    var phi_11434_: vec3<f32>;
    var phi_11441_: vec3<f32>;
    var phi_11261_: vec2<f32>;
    var phi_11262_: vec3<f32>;
    var phi_11447_: vec3<f32>;
    var phi_11446_: vec3<f32>;
    var phi_11445_: vec3<f32>;
    var phi_11442_: f32;
    var phi_3472_: bool;
    var phi_11557_: vec3<f32>;
    var phi_11448_: i32;
    var phi_5973_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11450_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6163_: bool;
    var phi_6170_: bool;
    var phi_6177_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11467_: vec2<f32>;
    var phi_11465_: f32;
    var phi_11464_: f32;
    var phi_11463_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11455_: f32;
    var phi_11452_: i32;
    var phi_11461_: f32;
    var phi_11458_: i32;
    var local_33: f32;
    var phi_11462_: f32;
    var phi_11466_: f32;
    var phi_11468_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11479_: f32;
    var phi_6649_: bool;
    var phi_6656_: bool;
    var phi_6663_: bool;
    var local_38: f32;
    var phi_11497_: vec2<f32>;
    var phi_11495_: f32;
    var phi_11494_: f32;
    var phi_11493_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11485_: f32;
    var phi_11482_: i32;
    var phi_11491_: f32;
    var phi_11488_: i32;
    var local_41: f32;
    var phi_11492_: f32;
    var phi_11496_: f32;
    var phi_11498_: f32;
    var phi_11524_: f32;
    var phi_11521_: vec3<f32>;
    var phi_11523_: f32;
    var phi_11520_: vec3<f32>;
    var phi_11526_: vec3<f32>;
    var phi_11525_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_11586_: f32;
    var phi_11585_: f32;
    var phi_11584_: f32;
    var phi_11583_: i32;
    var phi_11593_: f32;
    var phi_11601_: f32;
    var phi_11597_: f32;
    var phi_11592_: f32;
    var phi_11588_: i32;
    var phi_12899_: f32;
    var phi_7152_: bool;
    var phi_7160_: bool;
    var local_44: f32;
    var phi_12903_: f32;
    var phi_12911_: f32;
    var phi_12910_: f32;
    var phi_12908_: f32;
    var phi_12900_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_11587_: f32;
    var phi_11606_: f32;
    var phi_12410_: f32;
    var phi_12409_: f32;
    var phi_12357_: vec3<f32>;
    var phi_11939_: vec4<f32>;
    var phi_12043_: vec4<f32>;
    var phi_12044_: vec4<f32>;
    var phi_12045_: vec4<f32>;
    var phi_12046_: f32;
    var phi_12071_: vec4<f32>;
    var phi_12083_: vec4<f32>;
    var phi_12084_: vec4<f32>;
    var phi_12085_: vec4<f32>;
    var phi_12153_: f32;
    var phi_12512_: f32;
    var phi_12691_: vec3<f32>;
    var phi_12690_: i32;
    var local_49: vec3<f32>;
    var phi_12692_: vec3<f32>;
    var phi_12702_: vec3<f32>;
    var phi_12699_: u32;
    var phi_7764_: bool;
    var phi_7771_: bool;
    var phi_7778_: bool;
    var phi_7785_: bool;
    var phi_12787_: vec2<f32>;
    var phi_12785_: f32;
    var phi_12784_: f32;
    var phi_12783_: i32;
    var local_50: f32;
    var local_51: f32;
    var phi_12775_: f32;
    var phi_12772_: i32;
    var phi_12781_: f32;
    var phi_12778_: i32;
    var local_52: f32;
    var phi_12782_: f32;
    var phi_12786_: f32;
    var phi_7857_: bool;
    var phi_12755_: i32;
    var phi_12754_: i32;
    var phi_12752_: f32;
    var phi_12771_: vec2<f32>;
    var phi_12769_: f32;
    var phi_12768_: f32;
    var phi_12767_: i32;
    var local_53: f32;
    var local_54: f32;
    var phi_12759_: f32;
    var phi_12756_: i32;
    var phi_12765_: f32;
    var phi_12762_: i32;
    var local_55: f32;
    var phi_12766_: f32;
    var phi_12770_: f32;
    var phi_12788_: f32;
    var phi_12854_: vec3<f32>;
    var phi_12701_: vec3<f32>;
    var phi_12183_: vec4<f32>;
    var phi_12197_: vec4<f32>;
    var phi_12198_: vec4<f32>;
    var phi_12199_: vec4<f32>;
    var phi_12366_: f32;
    var phi_12348_: f32;
    var phi_12394_: vec3<f32>;
    var phi_12393_: vec3<f32>;
    var phi_12398_: f32;
    var phi_12397_: f32;
    var phi_12526_: vec3<f32>;
    var phi_12430_: vec3<f32>;
    var phi_12429_: i32;
    var local_56: vec3<f32>;
    var phi_12433_: i32;
    var phi_12434_: i32;
    var phi_12440_: i32;
    var phi_12441_: i32;
    var phi_12484_: vec3<f32>;
    var phi_12472_: vec2<f32>;
    var phi_12448_: vec3<f32>;
    var phi_3998_: bool;
    var phi_12468_: f32;
    var phi_12467_: vec3<f32>;
    var phi_12466_: i32;
    var local_57: vec3<f32>;
    var local_58: f32;
    var phi_12469_: vec3<f32>;
    var phi_12493_: vec3<f32>;
    var phi_12648_: vec3<f32>;
    var phi_12529_: u32;
    var phi_9813_: bool;
    var phi_9820_: bool;
    var phi_9827_: bool;
    var phi_9834_: bool;
    var phi_12565_: vec2<f32>;
    var phi_12563_: f32;
    var phi_12562_: f32;
    var phi_12561_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_12553_: f32;
    var phi_12550_: i32;
    var phi_12559_: f32;
    var phi_12556_: i32;
    var local_61: f32;
    var phi_12560_: f32;
    var phi_12564_: f32;
    var phi_9906_: bool;
    var phi_12533_: i32;
    var phi_12532_: i32;
    var phi_12530_: f32;
    var phi_12549_: vec2<f32>;
    var phi_12547_: f32;
    var phi_12546_: f32;
    var phi_12545_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_12537_: f32;
    var phi_12534_: i32;
    var phi_12543_: f32;
    var phi_12540_: i32;
    var local_64: f32;
    var phi_12544_: f32;
    var phi_12548_: f32;
    var phi_12566_: f32;
    var phi_12646_: vec3<f32>;
    var phi_12703_: vec3<f32>;
    var phi_12700_: vec3<f32>;
    var phi_12746_: f32;
    var phi_12749_: f32;
    var phi_12750_: vec3<f32>;
    var phi_12751_: vec2<f32>;
    var local_65: vec2<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var local_76: vec3<f32>;
    var local_77: f32;
    var local_78: f32;
    var local_79: vec3<f32>;

    let _e257 = global_9.member_2;
    let _e259 = global_24;
    let _e263 = global_9.member_2[2u];
    let _e266 = global_9.member_3;
    let _e271 = global_9.member_3[2u];
    let _e273 = vec2<f32>((dot(_e257.xy, _e259) + _e263), (dot(_e266.xy, _e259) + _e271));
    let _e276 = global_9.member_7[0u];
    let _e277 = (_e276 > 0f);
    if _e277 {
        let _e280 = global_9.member_7[1u];
        let _e281 = global_13;
        let _e282 = global_14;
        let _e283 = global_15;
        let _e286 = global_10;
        let _e289 = normalize((transpose(mat3x3<f32>(_e281, _e282, _e283)) * normalize(_e286)));
        let _e292 = max((abs(_e289) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e293 = (_e292 * _e292);
        let _e301 = (_e293 / vec3(max(((_e293.x + _e293.y) + _e293.z), 0.00000001f)));
        let _e302 = global_12;
        let _e303 = (_e302 * _e276);
        let _e304 = dpdx(_e302);
        let _e305 = (_e304 * _e276);
        let _e306 = dpdy(_e302);
        let _e307 = (_e306 * _e276);
        let _e309 = global_9.member_7;
        let _e310 = _e309.zw;
        let _e313 = ((_e280 > 0.5f) && (_e280 < 1.5f));
        if _e313 {
            phi_11240_ = _e303.yz;
        } else {
            phi_11240_ = vec2<f32>(_e303.z, -(_e303.y));
        }
        let _e320 = phi_11240_;
        let _e321 = (_e320 + _e310);
        let _e322 = (_e280 > 1.5f);
        if _e322 {
            phi_11241_ = _e303.zx;
        } else {
            phi_11241_ = _e303.xz;
        }
        let _e326 = phi_11241_;
        let _e327 = (_e326 + _e310);
        if _e313 {
            phi_11242_ = _e303.yx;
        } else {
            phi_11242_ = vec2<f32>(_e303.x, -(_e303.y));
        }
        let _e334 = phi_11242_;
        let _e335 = (_e334 + _e310);
        if _e313 {
            phi_11243_ = _e305.yz;
        } else {
            phi_11243_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e342 = phi_11243_;
        if _e313 {
            phi_11244_ = _e307.yz;
        } else {
            phi_11244_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e349 = phi_11244_;
        let _e354 = vec4<f32>(_e342.x, _e342.y, _e349.x, _e349.y);
        if _e322 {
            phi_11245_ = _e305.zx;
        } else {
            phi_11245_ = _e305.xz;
        }
        let _e358 = phi_11245_;
        if _e322 {
            phi_11246_ = _e307.zx;
        } else {
            phi_11246_ = _e307.xz;
        }
        let _e362 = phi_11246_;
        let _e367 = vec4<f32>(_e358.x, _e358.y, _e362.x, _e362.y);
        if _e313 {
            phi_11247_ = _e305.yx;
        } else {
            phi_11247_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e374 = phi_11247_;
        if _e313 {
            phi_11248_ = _e307.yx;
        } else {
            phi_11248_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e381 = phi_11248_;
        let _e386 = vec4<f32>(_e374.x, _e374.y, _e381.x, _e381.y);
        phi_11249_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e301.x > 0f) {
            let _e391 = textureSampleGrad(global_25, global_6, _e321, _e354.xy, _e354.zw);
            phi_11249_ = (_e391 * _e301.x);
        }
        let _e394 = phi_11249_;
        phi_11250_ = _e394;
        if (_e301.y > 0f) {
            let _e399 = textureSampleGrad(global_25, global_6, _e327, _e367.xy, _e367.zw);
            phi_11250_ = (_e394 + (_e399 * _e301.y));
        }
        let _e403 = phi_11250_;
        phi_11251_ = _e403;
        if (_e301.z > 0f) {
            let _e408 = textureSampleGrad(global_25, global_6, _e335, _e386.xy, _e386.zw);
            phi_11251_ = (_e403 + (_e408 * _e301.z));
        }
        let _e412 = phi_11251_;
        phi_11422_ = _e386;
        phi_11400_ = _e335;
        phi_11373_ = _e367;
        phi_11353_ = _e327;
        phi_11328_ = _e354;
        phi_11309_ = _e321;
        phi_11290_ = _e301;
        phi_11270_ = _e289;
        phi_11252_ = _e412;
    } else {
        let _e413 = textureSample(global_25, global_6, _e273);
        phi_11422_ = vec4<f32>();
        phi_11400_ = vec2<f32>();
        phi_11373_ = vec4<f32>();
        phi_11353_ = vec2<f32>();
        phi_11328_ = vec4<f32>();
        phi_11309_ = vec2<f32>();
        phi_11290_ = vec3<f32>();
        phi_11270_ = vec3<f32>();
        phi_11252_ = _e413;
    }
    let _e415 = phi_11422_;
    let _e417 = phi_11400_;
    let _e419 = phi_11373_;
    let _e421 = phi_11353_;
    let _e423 = phi_11328_;
    let _e425 = phi_11309_;
    let _e427 = phi_11290_;
    let _e429 = phi_11270_;
    let _e431 = phi_11252_;
    let _e432 = global_26;
    let _e433 = _e432.xyz;
    let _e435 = global_9.member;
    let _e438 = _e431.xyz;
    let _e439 = ((_e433 * _e435.xyz) * _e438);
    let _e441 = global_26[3u];
    let _e444 = global_9.member[3u];
    let _e450 = global_9.member_1[0u];
    phi_11255_ = _e439;
    if (_e450 > 0.5f) {
        let _e452 = global_18;
        let _e455 = floor((_e452.xz * vec2<f32>(0.5f, 0.5f)));
        let _e459 = abs((_e455.x + _e455.y));
        phi_11255_ = (_e439 * select(0.75f, 1f, ((_e459 - (floor((_e459 / 2f)) * 2f)) < 0.5f)));
    }
    let _e468 = phi_11255_;
    let _e471 = global_9.member_3[3u];
    phi_12290_ = vec2<f32>(0f, 0f);
    phi_12216_ = 0f;
    phi_11627_ = _e468;
    if (_e471 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e476 = global_9.member_2[3u];
                let _e478 = vec4<f32>(_e476, _e471, 0f, 0f).xyy;
                let _e480 = floor((_e478 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e482 = (_e478 - (_e480 * 65536f));
                let _e484 = floor((_e482 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e486 = (_e482 - (_e484 * 256f));
                let _e498 = (_e480.y - 128f);
                let _e505 = (floor((_e498 * 0.03125f)) * 0.33333334f);
                let _e509 = global_10;
                let _e510 = normalize(_e509);
                let _e511 = global_11;
                let _e512 = _e511.xyz;
                let _e513 = dot(_e510, _e512);
                let _e519 = ((_e513 / max(length((_e512 - (_e510 * _e513))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e486.x, _e484.x, _e480.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_65 = (vec2<f32>(_e486.y, _e484.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e519) < -2f) {
                    phi_11253_ = 0f;
                    break;
                }
                let _e522 = global_12;
                let _e523 = (_e522 * (4f * exp2(((_e498 - (floor((_e498 / 32f)) * 32f)) * 0.33333334f))));
                let _e524 = floor(_e523);
                let _e525 = (_e523 - _e524);
                let _e529 = ((_e525 * _e525) * (vec3<f32>(3f, 3f, 3f) - (_e525 * 2f)));
                let _e531 = bitcast<vec3<u32>>(vec3<i32>(_e524));
                let _e540 = ((((_e531.x * 1597334677u) ^ (_e531.y * 3812015801u)) ^ (_e531.z * 2798796415u)) * 1597334677u);
                let _e549 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 0f, 0f))));
                let _e558 = ((((_e549.x * 1597334677u) ^ (_e549.y * 3812015801u)) ^ (_e549.z * 2798796415u)) * 1597334677u);
                let _e569 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 1f, 0f))));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e587 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 1f, 0f))));
                let _e596 = ((((_e587.x * 1597334677u) ^ (_e587.y * 3812015801u)) ^ (_e587.z * 2798796415u)) * 1597334677u);
                let _e608 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 0f, 1f))));
                let _e617 = ((((_e608.x * 1597334677u) ^ (_e608.y * 3812015801u)) ^ (_e608.z * 2798796415u)) * 1597334677u);
                let _e626 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 0f, 1f))));
                let _e635 = ((((_e626.x * 1597334677u) ^ (_e626.y * 3812015801u)) ^ (_e626.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(0f, 1f, 1f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e663 = bitcast<vec3<u32>>(vec3<i32>((_e524 + vec3<f32>(1f, 1f, 1f))));
                let _e672 = ((((_e663.x * 1597334677u) ^ (_e663.y * 3812015801u)) ^ (_e663.z * 2798796415u)) * 1597334677u);
                let _e685 = ((_e523 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e686 = floor(_e685);
                let _e687 = (_e685 - _e686);
                let _e691 = ((_e687 * _e687) * (vec3<f32>(3f, 3f, 3f) - (_e687 * 2f)));
                let _e693 = bitcast<vec3<u32>>(vec3<i32>(_e686));
                let _e702 = ((((_e693.x * 1597334677u) ^ (_e693.y * 3812015801u)) ^ (_e693.z * 2798796415u)) * 1597334677u);
                let _e711 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 0f))));
                let _e720 = ((((_e711.x * 1597334677u) ^ (_e711.y * 3812015801u)) ^ (_e711.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e770 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 0f, 1f))));
                let _e779 = ((((_e770.x * 1597334677u) ^ (_e770.y * 3812015801u)) ^ (_e770.z * 2798796415u)) * 1597334677u);
                let _e788 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 0f, 1f))));
                let _e797 = ((((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) ^ (_e788.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(0f, 1f, 1f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e825 = bitcast<vec3<u32>>(vec3<i32>((_e686 + vec3<f32>(1f, 1f, 1f))));
                let _e834 = ((((_e825.x * 1597334677u) ^ (_e825.y * 3812015801u)) ^ (_e825.z * 2798796415u)) * 1597334677u);
                let _e847 = mix(0.45f, 0.05f, _e505);
                phi_11253_ = smoothstep(-(_e847), _e847, ((_e519 + -24.45f) + ((((mix(mix(mix((f32(((_e540 ^ (_e540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e558 ^ (_e558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e596 ^ (_e596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), mix(mix((f32(((_e617 ^ (_e617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e635 ^ (_e635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), mix((f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e672 ^ (_e672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e529.x), _e529.y), _e529.z) * 0.65f) + (mix(mix(mix((f32(((_e702 ^ (_e702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e720 ^ (_e720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), mix(mix((f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), mix((f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e834 ^ (_e834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e691.x), _e691.y), _e691.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e505))));
                break;
            }
        }
        let _e856 = phi_11253_;
        let _e858 = local_22;
        let _e4247 = local_65;
        phi_12290_ = _e4247;
        phi_12216_ = _e856;
        phi_11627_ = mix(_e468, ((_e433 * _e858) * mix(vec3<f32>(1f, 1f, 1f), (_e438 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e856));
    }
    let _e866 = phi_12290_;
    let _e868 = phi_12216_;
    let _e870 = phi_11627_;
    let _e871 = global_10;
    let _e872 = normalize(_e871);
    let _e875 = global_9.member_6[3u];
    let _e876 = (_e875 < -0.5f);
    phi_12099_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11267_ = _e429;
    phi_11259_ = _e872;
    if _e876 {
        let _e877 = textureSample(global_23, global_6, _e259);
        let _e878 = global_11;
        let _e879 = _e878.xyz;
        let _e882 = (_e879 - (_e872 * dot(_e872, _e879)));
        phi_11258_ = _e872;
        if (dot(_e882, _e882) > 0.000000000001f) {
            let _e885 = normalize(_e882);
            let _e888 = global_11[3u];
            phi_11258_ = normalize((((_e885 * ((_e877.x * 2f) - 1f)) + ((cross(_e872, _e885) * select(1f, -1f, (_e888 < 0f))) * ((_e877.y * 2f) - 1f))) + (_e872 * ((_e877.z * 2f) - 1f))));
        }
        let _e908 = phi_11258_;
        phi_11285_ = _e429;
        if _e277 {
            let _e909 = global_13;
            let _e910 = global_14;
            let _e911 = global_15;
            phi_11285_ = normalize((transpose(mat3x3<f32>(_e909, _e910, _e911)) * _e908));
        }
        let _e917 = phi_11285_;
        phi_12099_ = _e877;
        phi_11267_ = _e917;
        phi_11259_ = _e908;
    }
    let _e919 = phi_12099_;
    let _e921 = phi_11267_;
    let _e923 = phi_11259_;
    let _e926 = global_9.member_6[1u];
    let _e927 = (_e926 > 0.5f);
    if (_e927 && _e277) {
        let _e931 = global_9.member_7[1u];
        let _e934 = ((_e931 > 0.5f) && (_e931 < 1.5f));
        let _e936 = sign((_e921 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11391_ = vec3<f32>(0f, 0f, 0f);
        if (_e427.x > 0f) {
            let _e939 = vec3(_e934);
            let _e940 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e939);
            let _e941 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e939);
            let _e943 = vec3<f32>(_e936.x, 0f, 0f);
            let _e946 = textureSampleGrad(global_16, global_6, _e425, _e423.xy, _e423.zw);
            let _e949 = global_9.member_6[2u];
            if (_e949 > 0.5f) {
                if (_e949 > 1.5f) {
                    phi_11340_ = _e946.xw;
                } else {
                    phi_11340_ = _e946.xy;
                }
                let _e955 = phi_11340_;
                let _e957 = ((_e955 * 2f) - vec2<f32>(1f, 1f));
                phi_11341_ = vec3<f32>(_e957.x, _e957.y, sqrt(clamp((1f - dot(_e957, _e957)), 0f, 1f)));
            } else {
                phi_11341_ = ((_e946.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e969 = phi_11341_;
            let _e972 = global_9.member_4[2u];
            let _e974 = (_e969.xy * _e972);
            let _e979 = vec3<f32>(_e974.x, _e969.y, _e969.z);
            let _e989 = (vec3<f32>(dot(_e921, _e940), dot(_e921, _e941), dot(_e921, _e943)) + vec3<f32>(0f, 0f, 1f));
            let _e990 = (vec3<f32>(_e979.x, _e974.y, _e979.z) * vec3<f32>(-1f, -1f, 1f));
            let _e996 = (((_e989 * dot(_e989, _e990)) / vec3(_e989.z)) - _e990);
            phi_11391_ = ((((_e940 * _e996.x) + (_e941 * _e996.y)) + (_e943 * _e996.z)) * _e427.x);
        }
        let _e1007 = phi_11391_;
        phi_11440_ = _e1007;
        if (_e427.y > 0f) {
            let _e1011 = vec3((_e931 > 1.5f));
            let _e1012 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1011);
            let _e1013 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1011);
            let _e1015 = vec3<f32>(0f, _e936.y, 0f);
            let _e1018 = textureSampleGrad(global_16, global_6, _e421, _e419.xy, _e419.zw);
            let _e1021 = global_9.member_6[2u];
            if (_e1021 > 0.5f) {
                if (_e1021 > 1.5f) {
                    phi_11384_ = _e1018.xw;
                } else {
                    phi_11384_ = _e1018.xy;
                }
                let _e1027 = phi_11384_;
                let _e1029 = ((_e1027 * 2f) - vec2<f32>(1f, 1f));
                phi_11385_ = vec3<f32>(_e1029.x, _e1029.y, sqrt(clamp((1f - dot(_e1029, _e1029)), 0f, 1f)));
            } else {
                phi_11385_ = ((_e1018.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1041 = phi_11385_;
            let _e1044 = global_9.member_4[2u];
            let _e1046 = (_e1041.xy * _e1044);
            let _e1051 = vec3<f32>(_e1046.x, _e1041.y, _e1041.z);
            let _e1061 = (vec3<f32>(dot(_e921, _e1012), dot(_e921, _e1013), dot(_e921, _e1015)) + vec3<f32>(0f, 0f, 1f));
            let _e1062 = (vec3<f32>(_e1051.x, _e1046.y, _e1051.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1068 = (((_e1061 * dot(_e1061, _e1062)) / vec3(_e1061.z)) - _e1062);
            phi_11440_ = (_e1007 + ((((_e1012 * _e1068.x) + (_e1013 * _e1068.y)) + (_e1015 * _e1068.z)) * _e427.y));
        }
        let _e1080 = phi_11440_;
        phi_11441_ = _e1080;
        if (_e427.z > 0f) {
            let _e1083 = vec3(_e934);
            let _e1084 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1083);
            let _e1085 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1083);
            let _e1087 = vec3<f32>(0f, 0f, _e936.z);
            let _e1090 = textureSampleGrad(global_16, global_6, _e417, _e415.xy, _e415.zw);
            let _e1093 = global_9.member_6[2u];
            if (_e1093 > 0.5f) {
                if (_e1093 > 1.5f) {
                    phi_11433_ = _e1090.xw;
                } else {
                    phi_11433_ = _e1090.xy;
                }
                let _e1099 = phi_11433_;
                let _e1101 = ((_e1099 * 2f) - vec2<f32>(1f, 1f));
                phi_11434_ = vec3<f32>(_e1101.x, _e1101.y, sqrt(clamp((1f - dot(_e1101, _e1101)), 0f, 1f)));
            } else {
                phi_11434_ = ((_e1090.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1113 = phi_11434_;
            let _e1116 = global_9.member_4[2u];
            let _e1118 = (_e1113.xy * _e1116);
            let _e1123 = vec3<f32>(_e1118.x, _e1113.y, _e1113.z);
            let _e1133 = (vec3<f32>(dot(_e921, _e1084), dot(_e921, _e1085), dot(_e921, _e1087)) + vec3<f32>(0f, 0f, 1f));
            let _e1134 = (vec3<f32>(_e1123.x, _e1118.y, _e1123.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1140 = (((_e1133 * dot(_e1133, _e1134)) / vec3(_e1133.z)) - _e1134);
            phi_11441_ = (_e1080 + ((((_e1084 * _e1140.x) + (_e1085 * _e1140.y)) + (_e1087 * _e1140.z)) * _e427.z));
        }
        let _e1152 = phi_11441_;
        let _e1153 = global_13;
        let _e1154 = global_14;
        let _e1155 = global_15;
        let _e1158 = cross(_e1153, _e1154);
        phi_11445_ = normalize(((mat3x3<f32>(cross(_e1154, _e1155), cross(_e1155, _e1153), _e1158) * _e1152) * select(1f, -1f, (dot(_e1158, _e1155) < 0f))));
    } else {
        phi_11446_ = _e923;
        if _e927 {
            let _e1166 = global_11;
            let _e1167 = _e1166.xyz;
            let _e1170 = (_e1167 - (_e923 * dot(_e923, _e1167)));
            phi_11447_ = _e923;
            if (dot(_e1170, _e1170) > 0.000000000001f) {
                let _e1173 = normalize(_e1170);
                let _e1176 = global_11[3u];
                let _e1180 = textureSample(global_16, global_6, _e273);
                let _e1183 = global_9.member_6[2u];
                if (_e1183 > 0.5f) {
                    if (_e1183 > 1.5f) {
                        phi_11261_ = _e1180.xw;
                    } else {
                        phi_11261_ = _e1180.xy;
                    }
                    let _e1189 = phi_11261_;
                    let _e1191 = ((_e1189 * 2f) - vec2<f32>(1f, 1f));
                    phi_11262_ = vec3<f32>(_e1191.x, _e1191.y, sqrt(clamp((1f - dot(_e1191, _e1191)), 0f, 1f)));
                } else {
                    phi_11262_ = ((_e1180.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1203 = phi_11262_;
                let _e1206 = global_9.member_4[2u];
                let _e1208 = (_e1203.xy * _e1206);
                phi_11447_ = normalize((((_e1173 * _e1208.x) + ((cross(_e923, _e1173) * select(1f, -1f, (_e1176 < 0f))) * _e1208.y)) + (_e923 * _e1203.z)));
            }
            let _e1219 = phi_11447_;
            phi_11446_ = _e1219;
        }
        let _e1221 = phi_11446_;
        phi_11445_ = _e1221;
    }
    let _e1223 = phi_11445_;
    let _e1226 = global_9.member_5[3u];
    let _e1227 = (_e1226 > 0.5f);
    if _e1227 {
        let _e1230 = global_9.member_1[2u];
        phi_11442_ = clamp(_e1230, 0f, 1f);
    } else {
        phi_11442_ = 0f;
    }
    let _e1233 = phi_11442_;
    phi_3472_ = _e1227;
    if _e1227 {
        let _e1234 = global_27;
        phi_3472_ = !(_e1234);
    }
    let _e1237 = phi_3472_;
    phi_11557_ = _e1223;
    if (_e1237 && (_e1233 <= 0f)) {
        phi_11557_ = -(_e1223);
    }
    let _e1242 = phi_11557_;
    let _e1244 = global.member_4;
    let _e1246 = normalize(_e1244.xyz);
    let _e1248 = global.member_6;
    let _e1249 = _e1248.xyz;
    let _e1250 = global_18;
    let _e1251 = (_e1249 - _e1250);
    let _e1252 = normalize(_e1251);
    let _e1254 = normalize((_e1246 + _e1252));
    let _e1255 = global_27;
    let _e1257 = (_e872 * select(-1f, 1f, _e1255));
    let _e1259 = global_28[0u];
    let _e1260 = (_e1259 > 0.5f);
    let _e1263 = global.member_5[3u];
    phi_12409_ = 1f;
    phi_12357_ = _e870;
    if ((_e1263 > 0.5f) && _e1260) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1269 = global.member_21[0u];
                let _e1270 = i32(_e1269);
                let _e1272 = global.member_20;
                let _e1277 = global.member_20[3u];
                let _e1278 = (dot(_e1272.xyz, _e1250) + _e1277);
                phi_11448_ = 0i;
                local_42 = _e1278;
                local_43 = _e1278;
                local_44 = _e1278;
                loop {
                    let _e1280 = phi_11448_;
                    local_23 = _e1280;
                    local_24 = _e1280;
                    local_25 = _e1280;
                    local_26 = _e1280;
                    local_27 = _e1280;
                    local_28 = _e1280;
                    local_29 = _e1280;
                    local_34 = _e1280;
                    local_35 = _e1280;
                    local_36 = _e1280;
                    let _e1282 = (_e1280 < (_e1270 - 1i));
                    phi_5973_ = _e1282;
                    if _e1282 {
                        let _e1285 = global.member_16[_e1280];
                        phi_5973_ = (_e1278 > _e1285);
                    }
                    let _e1288 = phi_5973_;
                    if _e1288 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11448_ = (_e1280 + 1i);
                    }
                }
                let _e1292 = local_23;
                let _e1294 = global.member_16[_e1292];
                if (_e1278 > _e1294) {
                    phi_11526_ = vec3<f32>(1f, 1f, 1f);
                    phi_11525_ = 1f;
                    break;
                }
                let _e1296 = dot(_e1257, _e1246);
                let _e1300 = sqrt(max((1f - (_e1296 * _e1296)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1304 = global.member_25[2u];
                        let _e1305 = (_e1304 <= 0f);
                        local_30 = _e1304;
                        local_37 = _e1305;
                        local_38 = _e1304;
                        if _e1305 {
                            let _e1308 = global.member_22[2u];
                            phi_11450_ = _e1308;
                            break;
                        }
                        let _e1311 = global.member_14[0i];
                        let _e1314 = local_24;
                        let _e1316 = global.member_14[_e1314];
                        let _e1336 = global.member_25[3u];
                        phi_11450_ = max((_e1336 * (length(vec3<f32>(_e1316[0].x, _e1316[1].x, _e1316[2].x)) / length(vec3<f32>(_e1311[0].x, _e1311[1].x, _e1311[2].x)))), min(_e1336, 1f));
                        break;
                    }
                }
                let _e1341 = phi_11450_;
                let _e1344 = local_25;
                let _e1346 = global.member_18[_e1344];
                let _e1351 = (_e1250 + (_e1257 * (_e1346 * (1f + (_e1341 * _e1300)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1355 = local_26;
                        let _e1357 = global.member_14[_e1355];
                        let _e1362 = (_e1357 * vec4<f32>(_e1351.x, _e1351.y, _e1351.z, 1f));
                        let _e1364 = (_e1362.x < 0f);
                        phi_6163_ = _e1364;
                        if !(_e1364) {
                            phi_6163_ = (_e1362.x > 1f);
                        }
                        let _e1368 = phi_6163_;
                        phi_6170_ = _e1368;
                        if !(_e1368) {
                            phi_6170_ = (_e1362.y < 0f);
                        }
                        let _e1373 = phi_6170_;
                        phi_6177_ = _e1373;
                        if !(_e1373) {
                            phi_6177_ = (_e1362.y > 1f);
                        }
                        let _e1378 = phi_6177_;
                        if _e1378 {
                            phi_11468_ = 1f;
                            break;
                        }
                        let _e1380 = local_27;
                        let _e1384 = local_28;
                        let _e1390 = global.member_23;
                        let _e1391 = _e1390.xy;
                        let _e1392 = (vec2<f32>(f32((_e1380 & 1i)), f32((_e1384 >> bitcast<u32>(1i)))) * _e1391);
                        let _e1397 = local_29;
                        let _e1399 = global.member_19[_e1397];
                        let _e1400 = (min(_e1362.z, 1f) - _e1399);
                        let _e1403 = (_e1392 + (_e1362.xy * _e1391));
                        let _e1405 = global.member_22;
                        let _e1406 = _e1405.xy;
                        let _e1407 = (_e1406 * 0.5f);
                        let _e1408 = (_e1392 + _e1407);
                        let _e1410 = ((_e1392 + _e1391) - _e1407);
                        let _e1415 = vec4<f32>(_e1408.x, _e1408.y, _e1410.x, _e1410.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1418 = local_30;
                                let _e1419 = i32(_e1418);
                                if (_e1419 > 0i) {
                                    let _e1422 = global_3;
                                    let _e1426 = global.member_10[3u];
                                    let _e1434 = (fract((52.982918f * fract(dot((_e1422.xy + vec2((5.588238f * _e1426))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11467_ = vec2<f32>(cos(_e1434), sin(_e1434));
                                    phi_11465_ = 0f;
                                    phi_11464_ = 0f;
                                    phi_11463_ = 0i;
                                    loop {
                                        let _e1441 = phi_11467_;
                                        let _e1443 = phi_11465_;
                                        let _e1445 = phi_11464_;
                                        let _e1447 = phi_11463_;
                                        local_31 = _e1445;
                                        local_32 = _e1443;
                                        if (_e1447 < _e1419) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1451 = ((f32(_e1447) + 0.5f) * (1f / f32(_e1419)));
                                            let _e1455 = (1f - (0.5f * _e1451));
                                            let _e1460 = clamp((_e1403 + ((_e1441 * sqrt(_e1451)) * (_e1406 * _e1341))), _e1415.xy, _e1415.zw);
                                            let _e1465 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1460.x, _e1460.y, _e1400).xy, _e1400);
                                            phi_11467_ = vec2<f32>(((_e1441.x * -0.7373688f) - (_e1441.y * 0.6754903f)), ((_e1441.x * 0.6754903f) + (_e1441.y * -0.7373688f)));
                                            phi_11465_ = (_e1443 + _e1455);
                                            phi_11464_ = (_e1445 + (_e1455 * _e1465));
                                            phi_11463_ = (_e1447 + 1i);
                                        }
                                    }
                                    let _e1480 = local_31;
                                    let _e1482 = local_32;
                                    phi_11466_ = (_e1480 / _e1482);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1487 = global.member_22[2u];
                                        let _e1488 = i32(_e1487);
                                        if (_e1488 <= 0i) {
                                            let _e1492 = clamp(_e1403, _e1415.xy, _e1415.zw);
                                            let _e1497 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1492.x, _e1492.y, _e1400).xy, _e1400);
                                            phi_11462_ = _e1497;
                                            break;
                                        }
                                        let _e1499 = ((_e1403 / _e1406) + vec2<f32>(0.5f, 0.5f));
                                        let _e1500 = floor(_e1499);
                                        let _e1501 = (_e1499 - _e1500);
                                        let _e1503 = (_e1488 == 1i);
                                        if _e1503 {
                                            let _e1504 = (_e1501 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1504);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1504);
                                            let _e1510 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1501) / _e1510) - vec2<f32>(1f, 1f));
                                            let _e1514 = local_18[1i];
                                            local_19[1i] = ((_e1501 / _e1514) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1518 = (_e1501 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1518);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1518);
                                            let _e1526 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1501 * 2f)) / _e1526) - vec2<f32>(2f, 2f));
                                            let _e1531 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1501) / _e1531);
                                            let _e1534 = local_18[2i];
                                            local_19[2i] = ((_e1501 / _e1534) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1539 = select(3i, 2i, _e1503);
                                        phi_11455_ = 0f;
                                        phi_11452_ = 0i;
                                        loop {
                                            let _e1541 = phi_11455_;
                                            let _e1543 = phi_11452_;
                                            local_33 = _e1541;
                                            if (_e1543 < _e1539) {
                                                phi_11461_ = _e1541;
                                                phi_11458_ = 0i;
                                                loop {
                                                    let _e1546 = phi_11461_;
                                                    let _e1548 = phi_11458_;
                                                    local_66 = _e1546;
                                                    if (_e1548 < _e1539) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1552 = local_19[_e1548][0u];
                                                        let _e1555 = local_19[_e1543][1u];
                                                        let _e1561 = clamp((_e1406 * ((_e1500 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1552, _e1555))), _e1415.xy, _e1415.zw);
                                                        let _e1564 = local_18[_e1548][0u];
                                                        let _e1567 = local_18[_e1543][1u];
                                                        let _e1573 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1561.x, _e1561.y, _e1400).xy, _e1400);
                                                        phi_11461_ = (_e1546 + ((_e1564 * _e1567) * _e1573));
                                                        phi_11458_ = (_e1548 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4294 = local_66;
                                                phi_11455_ = _e4294;
                                                phi_11452_ = (_e1543 + 1i);
                                            }
                                        }
                                        let _e1579 = local_33;
                                        phi_11462_ = (_e1579 * select(0.0069444445f, 0.0625f, _e1503));
                                        break;
                                    }
                                }
                                let _e1582 = phi_11462_;
                                phi_11466_ = _e1582;
                                break;
                            }
                        }
                        let _e1584 = phi_11466_;
                        phi_11468_ = _e1584;
                        break;
                    }
                }
                let _e1586 = phi_11468_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1588 = local_34;
                let _e1590 = local_20[_e1588];
                let _e1593 = local_35;
                let _e1595 = global.member_17[_e1593];
                phi_11523_ = _e1586;
                phi_11520_ = _e1590;
                if (_e1278 > _e1595) {
                    let _e1599 = ((_e1278 - _e1595) / (_e1294 - _e1595));
                    let _e1601 = local_36;
                    let _e1602 = (_e1601 + 1i);
                    if (_e1602 < _e1270) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1606 = local_37;
                                if _e1606 {
                                    let _e1609 = global.member_22[2u];
                                    phi_11479_ = _e1609;
                                    break;
                                }
                                let _e1612 = global.member_14[0i];
                                let _e1615 = global.member_14[_e1602];
                                let _e1635 = global.member_25[3u];
                                phi_11479_ = max((_e1635 * (length(vec3<f32>(_e1615[0].x, _e1615[1].x, _e1615[2].x)) / length(vec3<f32>(_e1612[0].x, _e1612[1].x, _e1612[2].x)))), min(_e1635, 1f));
                                break;
                            }
                        }
                        let _e1640 = phi_11479_;
                        let _e1643 = global.member_18[_e1602];
                        let _e1648 = (_e1250 + (_e1257 * (_e1643 * (1f + (_e1640 * _e1300)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1652 = global.member_14[_e1602];
                                let _e1657 = (_e1652 * vec4<f32>(_e1648.x, _e1648.y, _e1648.z, 1f));
                                let _e1659 = (_e1657.x < 0f);
                                phi_6649_ = _e1659;
                                if !(_e1659) {
                                    phi_6649_ = (_e1657.x > 1f);
                                }
                                let _e1663 = phi_6649_;
                                phi_6656_ = _e1663;
                                if !(_e1663) {
                                    phi_6656_ = (_e1657.y < 0f);
                                }
                                let _e1668 = phi_6656_;
                                phi_6663_ = _e1668;
                                if !(_e1668) {
                                    phi_6663_ = (_e1657.y > 1f);
                                }
                                let _e1673 = phi_6663_;
                                if _e1673 {
                                    phi_11498_ = 1f;
                                    break;
                                }
                                let _e1681 = global.member_23;
                                let _e1682 = _e1681.xy;
                                let _e1683 = (vec2<f32>(f32((_e1602 & 1i)), f32((_e1602 >> bitcast<u32>(1i)))) * _e1682);
                                let _e1688 = global.member_19[_e1602];
                                let _e1689 = (min(_e1657.z, 1f) - _e1688);
                                let _e1692 = (_e1683 + (_e1657.xy * _e1682));
                                let _e1694 = global.member_22;
                                let _e1695 = _e1694.xy;
                                let _e1696 = (_e1695 * 0.5f);
                                let _e1697 = (_e1683 + _e1696);
                                let _e1699 = ((_e1683 + _e1682) - _e1696);
                                let _e1704 = vec4<f32>(_e1697.x, _e1697.y, _e1699.x, _e1699.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1707 = local_38;
                                        let _e1708 = i32(_e1707);
                                        if (_e1708 > 0i) {
                                            let _e1711 = global_3;
                                            let _e1715 = global.member_10[3u];
                                            let _e1723 = (fract((52.982918f * fract(dot((_e1711.xy + vec2((5.588238f * _e1715))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11497_ = vec2<f32>(cos(_e1723), sin(_e1723));
                                            phi_11495_ = 0f;
                                            phi_11494_ = 0f;
                                            phi_11493_ = 0i;
                                            loop {
                                                let _e1730 = phi_11497_;
                                                let _e1732 = phi_11495_;
                                                let _e1734 = phi_11494_;
                                                let _e1736 = phi_11493_;
                                                local_39 = _e1734;
                                                local_40 = _e1732;
                                                if (_e1736 < _e1708) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1740 = ((f32(_e1736) + 0.5f) * (1f / f32(_e1708)));
                                                    let _e1744 = (1f - (0.5f * _e1740));
                                                    let _e1749 = clamp((_e1692 + ((_e1730 * sqrt(_e1740)) * (_e1695 * _e1640))), _e1704.xy, _e1704.zw);
                                                    let _e1754 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1749.x, _e1749.y, _e1689).xy, _e1689);
                                                    phi_11497_ = vec2<f32>(((_e1730.x * -0.7373688f) - (_e1730.y * 0.6754903f)), ((_e1730.x * 0.6754903f) + (_e1730.y * -0.7373688f)));
                                                    phi_11495_ = (_e1732 + _e1744);
                                                    phi_11494_ = (_e1734 + (_e1744 * _e1754));
                                                    phi_11493_ = (_e1736 + 1i);
                                                }
                                            }
                                            let _e1769 = local_39;
                                            let _e1771 = local_40;
                                            phi_11496_ = (_e1769 / _e1771);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1776 = global.member_22[2u];
                                                let _e1777 = i32(_e1776);
                                                if (_e1777 <= 0i) {
                                                    let _e1781 = clamp(_e1692, _e1704.xy, _e1704.zw);
                                                    let _e1786 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1781.x, _e1781.y, _e1689).xy, _e1689);
                                                    phi_11492_ = _e1786;
                                                    break;
                                                }
                                                let _e1788 = ((_e1692 / _e1695) + vec2<f32>(0.5f, 0.5f));
                                                let _e1789 = floor(_e1788);
                                                let _e1790 = (_e1788 - _e1789);
                                                let _e1792 = (_e1777 == 1i);
                                                if _e1792 {
                                                    let _e1793 = (_e1790 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1793);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1793);
                                                    let _e1799 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1790) / _e1799) - vec2<f32>(1f, 1f));
                                                    let _e1803 = local_16[1i];
                                                    local_17[1i] = ((_e1790 / _e1803) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1807 = (_e1790 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1807);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1807);
                                                    let _e1815 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1790 * 2f)) / _e1815) - vec2<f32>(2f, 2f));
                                                    let _e1820 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1790) / _e1820);
                                                    let _e1823 = local_16[2i];
                                                    local_17[2i] = ((_e1790 / _e1823) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1828 = select(3i, 2i, _e1792);
                                                phi_11485_ = 0f;
                                                phi_11482_ = 0i;
                                                loop {
                                                    let _e1830 = phi_11485_;
                                                    let _e1832 = phi_11482_;
                                                    local_41 = _e1830;
                                                    if (_e1832 < _e1828) {
                                                        phi_11491_ = _e1830;
                                                        phi_11488_ = 0i;
                                                        loop {
                                                            let _e1835 = phi_11491_;
                                                            let _e1837 = phi_11488_;
                                                            local_67 = _e1835;
                                                            if (_e1837 < _e1828) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1841 = local_17[_e1837][0u];
                                                                let _e1844 = local_17[_e1832][1u];
                                                                let _e1850 = clamp((_e1695 * ((_e1789 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1841, _e1844))), _e1704.xy, _e1704.zw);
                                                                let _e1853 = local_16[_e1837][0u];
                                                                let _e1856 = local_16[_e1832][1u];
                                                                let _e1862 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1850.x, _e1850.y, _e1689).xy, _e1689);
                                                                phi_11491_ = (_e1835 + ((_e1853 * _e1856) * _e1862));
                                                                phi_11488_ = (_e1837 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4319 = local_67;
                                                        phi_11485_ = _e4319;
                                                        phi_11482_ = (_e1832 + 1i);
                                                    }
                                                }
                                                let _e1868 = local_41;
                                                phi_11492_ = (_e1868 * select(0.0069444445f, 0.0625f, _e1792));
                                                break;
                                            }
                                        }
                                        let _e1871 = phi_11492_;
                                        phi_11496_ = _e1871;
                                        break;
                                    }
                                }
                                let _e1873 = phi_11496_;
                                phi_11498_ = _e1873;
                                break;
                            }
                        }
                        let _e1875 = phi_11498_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1878 = local_21[_e1602];
                        phi_11524_ = mix(_e1586, _e1875, _e1599);
                        phi_11521_ = mix(_e1590, _e1878, vec3(_e1599));
                    } else {
                        phi_11524_ = mix(_e1586, 1f, _e1599);
                        phi_11521_ = _e1590;
                    }
                    let _e1883 = phi_11524_;
                    let _e1885 = phi_11521_;
                    phi_11523_ = _e1883;
                    phi_11520_ = _e1885;
                }
                let _e1887 = phi_11523_;
                let _e1889 = phi_11520_;
                let _e1892 = global.member_22[3u];
                phi_11526_ = select(vec3<f32>(1f, 1f, 1f), _e1889, vec3((_e1892 > 0.5f)));
                phi_11525_ = _e1887;
                break;
            }
        }
        let _e1897 = phi_11526_;
        let _e1899 = phi_11525_;
        phi_12410_ = _e1899;
        if (_e1899 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1903 = smoothstep(0f, 0.05f, dot(_e1242, _e1246));
                    let _e1906 = global.member_21[1u];
                    if ((_e1906 < 0.5f) || (_e1903 <= 0f)) {
                        phi_11606_ = 1f;
                        break;
                    }
                    let _e1912 = global.member_24[3u];
                    let _e1913 = i32(_e1912);
                    let _e1914 = global_3;
                    let _e1916 = vec2<i32>(_e1914.xy);
                    let _e1926 = i32(_e1906);
                    let _e1928 = local_42;
                    let _e1932 = local_43;
                    phi_11586_ = 0f;
                    phi_11585_ = 255f;
                    phi_11584_ = 0f;
                    phi_11583_ = -1i;
                    phi_11593_ = (0.1f * _e1932);
                    loop {
                        let _e1935 = phi_11586_;
                        let _e1937 = phi_11585_;
                        let _e1939 = phi_11584_;
                        let _e1941 = phi_11583_;
                        let _e1943 = phi_11593_;
                        local_45 = _e1939;
                        local_46 = _e1939;
                        local_47 = _e1935;
                        local_48 = _e1937;
                        if (_e1941 <= 1i) {
                            phi_11601_ = _e1939;
                            phi_11597_ = _e1935;
                            phi_11592_ = _e1943;
                            phi_11588_ = -1i;
                            phi_12899_ = _e1937;
                            loop {
                                let _e1946 = phi_11601_;
                                let _e1948 = phi_11597_;
                                let _e1950 = phi_11592_;
                                let _e1952 = phi_11588_;
                                let _e1954 = phi_12899_;
                                local_68 = _e1948;
                                local_69 = _e1954;
                                local_70 = _e1946;
                                local_71 = _e1950;
                                if (_e1952 <= 1i) {
                                    let _e1957 = ((_e1916 >> bitcast<vec2<u32>>(vec2(_e1913))) + vec2<i32>(_e1952, _e1941));
                                    let _e1959 = (_e1957.x < 0i);
                                    phi_7152_ = _e1959;
                                    if !(_e1959) {
                                        phi_7152_ = (_e1957.y < 0i);
                                    }
                                    let _e1964 = phi_7152_;
                                    phi_7160_ = _e1964;
                                    if !(_e1964) {
                                        phi_7160_ = (_e1957.x >= _e1926);
                                    }
                                    let _e1968 = phi_7160_;
                                    if _e1968 {
                                        phi_12911_ = _e1946;
                                        phi_12910_ = _e1948;
                                        phi_12908_ = _e1950;
                                        phi_12900_ = _e1954;
                                        continue;
                                    }
                                    let _e1973 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1916) / vec2(f32((1i << bitcast<u32>(_e1913))))) - vec2<f32>(_e1957)))), vec2<f32>(0f, 0f));
                                    let _e1976 = (_e1973.x * _e1973.y);
                                    let _e1982 = global_4.member[((_e1957.y * _e1926) + _e1957.x)];
                                    let _e1986 = local_44;
                                    let _e1988 = abs((bitcast<f32>((_e1982 & 4294967040u)) - _e1986));
                                    let _e1989 = (_e1988 < _e1950);
                                    phi_12903_ = _e1954;
                                    if _e1989 {
                                        phi_12903_ = f32((_e1982 & 255u));
                                    }
                                    let _e1993 = phi_12903_;
                                    let _e1994 = select(_e1950, _e1988, _e1989);
                                    if ((_e1976 <= 0f) || (_e1988 > ((0.005f * _e1928) + 0.001f))) {
                                        phi_12911_ = _e1946;
                                        phi_12910_ = _e1948;
                                        phi_12908_ = _e1994;
                                        phi_12900_ = _e1993;
                                        continue;
                                    }
                                    phi_12911_ = (_e1946 + _e1976);
                                    phi_12910_ = (_e1948 + (_e1976 * f32((_e1982 & 255u))));
                                    phi_12908_ = _e1994;
                                    phi_12900_ = _e1993;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2004 = phi_12911_;
                                    let _e2006 = phi_12910_;
                                    let _e2008 = phi_12908_;
                                    let _e2010 = phi_12900_;
                                    phi_11601_ = _e2004;
                                    phi_11597_ = _e2006;
                                    phi_11592_ = _e2008;
                                    phi_11588_ = (_e1952 + 1i);
                                    phi_12899_ = _e2010;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4337 = local_68;
                            phi_11586_ = _e4337;
                            let _e4340 = local_69;
                            phi_11585_ = _e4340;
                            let _e4343 = local_70;
                            phi_11584_ = _e4343;
                            phi_11583_ = (_e1941 + 1i);
                            let _e4347 = local_71;
                            phi_11593_ = _e4347;
                        }
                    }
                    let _e2014 = local_45;
                    if (_e2014 > 0f) {
                        let _e2017 = local_46;
                        let _e2020 = local_47;
                        phi_11587_ = (_e2020 / (255f * _e2017));
                    } else {
                        let _e2023 = local_48;
                        phi_11587_ = (_e2023 * 0.003921569f);
                    }
                    let _e2026 = phi_11587_;
                    phi_11606_ = mix(1f, _e2026, _e1903);
                    break;
                }
            }
            let _e2029 = phi_11606_;
            phi_12410_ = (_e1899 * _e2029);
        }
        let _e2032 = phi_12410_;
        phi_12409_ = _e2032;
        phi_12357_ = (_e870 * _e1897);
    }
    let _e2035 = phi_12409_;
    let _e2037 = phi_12357_;
    let _e2039 = global.member_5;
    let _e2043 = global.member_4[3u];
    let _e2044 = (_e2039.xyz * _e2043);
    let _e2045 = (_e875 > 0.5f);
    if _e2045 {
        phi_12046_ = 1f;
    } else {
        let _e2048 = global_9.member_4[3u];
        if _e277 {
            phi_11939_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2053 = textureSampleGrad(global_23, global_6, _e425, _e423.xy, _e423.zw);
                phi_11939_ = (_e2053 * _e427.x);
            }
            let _e2056 = phi_11939_;
            phi_12043_ = _e2056;
            if (_e427.y > 0f) {
                let _e2061 = textureSampleGrad(global_23, global_6, _e421, _e419.xy, _e419.zw);
                phi_12043_ = (_e2056 + (_e2061 * _e427.y));
            }
            let _e2065 = phi_12043_;
            phi_12044_ = _e2065;
            if (_e427.z > 0f) {
                let _e2070 = textureSampleGrad(global_23, global_6, _e417, _e415.xy, _e415.zw);
                phi_12044_ = (_e2065 + (_e2070 * _e427.z));
            }
            let _e2074 = phi_12044_;
            phi_12045_ = _e2074;
        } else {
            let _e2075 = textureSample(global_23, global_6, _e273);
            phi_12045_ = _e2075;
        }
        let _e2077 = phi_12045_;
        phi_12046_ = (1f + (_e2048 * (_e2077.x - 1f)));
    }
    let _e2083 = phi_12046_;
    phi_12153_ = _e2083;
    if _e876 {
        let _e2086 = global_9.member_4[3u];
        if _e277 {
            phi_12071_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2091 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12071_ = (_e2091 * _e427.x);
            }
            let _e2094 = phi_12071_;
            phi_12083_ = _e2094;
            if (_e427.y > 0f) {
                let _e2099 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12083_ = (_e2094 + (_e2099 * _e427.y));
            }
            let _e2103 = phi_12083_;
            phi_12084_ = _e2103;
            if (_e427.z > 0f) {
                let _e2108 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12084_ = (_e2103 + (_e2108 * _e427.z));
            }
            let _e2112 = phi_12084_;
            phi_12085_ = _e2112;
        } else {
            let _e2113 = textureSample(global_29, global_6, _e273);
            phi_12085_ = _e2113;
        }
        let _e2115 = phi_12085_;
        phi_12153_ = ((1f + (_e2086 * (_e2115.x - 1f))) * _e919.w);
    }
    let _e2123 = phi_12153_;
    let _e2125 = global_11[3u];
    let _e2126 = abs(_e2125);
    phi_12512_ = _e2123;
    if (_e2126 > 0f) {
        phi_12512_ = (_e2123 * min(_e2126, 1f));
    }
    let _e2131 = phi_12512_;
    if !(_e1227) {
        let _e2133 = dot(_e1242, _e1246);
        let _e2140 = global_9.member_1[3u];
        let _e2144 = global_9.member_1[2u];
        let _e2151 = global.member_29[0u];
        if (_e2151 > 0.5f) {
            let _e2154 = global.member_29;
            let _e2161 = ((_e2154.z * _e1242.x) - (_e2154.w * _e1242.z));
            let _e2165 = ((_e2154.w * _e1242.x) + (_e2154.z * _e1242.z));
            let _e2169 = (1.092548f * _e2161);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e2165), (0.488603f * _e2161), (_e2169 * _e1242.y), ((1.092548f * _e1242.y) * _e2165), (0.315392f * (((3f * _e2165) * _e2165) - 1f)), (_e2169 * _e2165), (0.546274f * ((_e2161 * _e2161) - (_e1242.y * _e1242.y))));
            phi_12691_ = vec3<f32>(0f, 0f, 0f);
            phi_12690_ = 0i;
            loop {
                let _e2184 = phi_12691_;
                let _e2186 = phi_12690_;
                local_49 = _e2184;
                if (_e2186 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2190 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2186, 0i)), 0i);
                    let _e2193 = local_15[_e2186];
                    phi_12691_ = (_e2184 + (_e2190.xyz * _e2193));
                    phi_12690_ = (_e2186 + 1i);
                }
            }
            let _e2198 = local_49;
            let _e2202 = global.member_29[1u];
            phi_12692_ = (max(_e2198, vec3<f32>(0f, 0f, 0f)) * _e2202);
        } else {
            let _e2205 = global.member_9;
            let _e2208 = global.member_8;
            let _e2217 = global.member_8[3u];
            phi_12692_ = (mix(_e2205.xyz, _e2208.xyz, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e2217);
        }
        let _e2220 = phi_12692_;
        let _e2226 = ((_e2037 * ((_e2220 * _e2131) + ((_e2044 * max(_e2133, 0f)) * _e2035))) + ((_e2044 * ((pow(max(dot(_e1242, _e1254), 0f), _e2140) * _e2144) * step(0f, _e2133))) * _e2035));
        let _e2229 = global.member_13[3u];
        phi_12701_ = _e2226;
        if (_e2229 > 0.5f) {
            let _e2232 = global.member_11;
            let _e2237 = global.member_11[3u];
            let _e2239 = global_3;
            let _e2240 = _e2239.xy;
            let _e2242 = global.member_12;
            let _e2247 = global.member_13;
            let _e2250 = clamp(floor((_e2240 * _e2242.xy)), vec2<f32>(0f, 0f), (_e2247.xy - vec2<f32>(1f, 1f)));
            let _e2255 = global.member_12[2u];
            let _e2259 = global.member_12[3u];
            let _e2264 = global.member_13[2u];
            let _e2269 = global.member_13[1u];
            let _e2275 = global.member_13[0u];
            let _e2279 = u32(((((clamp(floor(((log2(max((dot(_e2232.xyz, _e1250) + _e2237), 0.000001f)) * _e2255) + _e2259)), 0f, (_e2264 - 1f)) * _e2269) + _e2250.y) * _e2275) + _e2250.x));
            let _e2286 = global_21.member[(_e2279 >> bitcast<u32>(2i))][(_e2279 & 3u)];
            let _e2287 = (_e2286 & 65535u);
            phi_12702_ = _e2226;
            phi_12699_ = _e2287;
            loop {
                let _e2291 = phi_12702_;
                let _e2293 = phi_12699_;
                local_75 = _e2291;
                if (_e2293 < (_e2287 + (_e2286 >> bitcast<u32>(16i)))) {
                    let _e2296 = (_e2293 / 3u);
                    let _e2303 = global_22.member[(_e2296 >> bitcast<u32>(2i))][(_e2296 & 3u)];
                    let _e2309 = ((_e2303 >> bitcast<u32>(((_e2293 - (_e2296 * 3u)) * 10u))) & 1023u);
                    let _e2312 = global_17.member[_e2309];
                    let _e2314 = (_e2312.xyz - _e1250);
                    let _e2315 = dot(_e2314, _e2314);
                    let _e2317 = (_e2315 * _e2312.w);
                    let _e2320 = clamp((1f - (_e2317 * _e2317)), 0f, 1f);
                    let _e2323 = (_e2314 * inverseSqrt(max(_e2315, 0.00000001f)));
                    let _e2326 = global_19.member[_e2309];
                    let _e2329 = global_20.member[_e2309];
                    let _e2337 = clamp(((dot(-(_e2323), _e2329.xyz) * _e2326.w) + _e2329.w), 0f, 1f);
                    let _e2344 = (_e2326.xyz * ((((_e2320 * _e2320) * _e2337) * _e2337) / max(_e2315, 0.0001f)));
                    phi_12854_ = _e2344;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2348 = global.member_21[2u];
                                let _e2349 = u32(_e2348);
                                if (_e2309 < _e2349) {
                                    let _e2353 = global.member_26[_e2309];
                                    let _e2356 = global.member_15[_e2309];
                                    let _e2365 = (_e2353.z * max((_e2356 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e2368 = global.member_25[0u];
                                    let _e2374 = global.member_25[1u];
                                    let _e2377 = ((_e1250 + (_e1257 * (_e2365 * _e2368))) + (_e2323 * (_e2365 * _e2374)));
                                    let _e2382 = (_e2356 * vec4<f32>(_e2377.x, _e2377.y, _e2377.z, 1f));
                                    if (_e2382.w <= 0f) {
                                        phi_12788_ = 1f;
                                        break;
                                    }
                                    let _e2387 = (_e2382.xyz / vec3(_e2382.w));
                                    let _e2389 = (_e2387.x < 0f);
                                    phi_7764_ = _e2389;
                                    if !(_e2389) {
                                        phi_7764_ = (_e2387.x > 1f);
                                    }
                                    let _e2393 = phi_7764_;
                                    phi_7771_ = _e2393;
                                    if !(_e2393) {
                                        phi_7771_ = (_e2387.y < 0f);
                                    }
                                    let _e2398 = phi_7771_;
                                    phi_7778_ = _e2398;
                                    if !(_e2398) {
                                        phi_7778_ = (_e2387.y > 1f);
                                    }
                                    let _e2403 = phi_7778_;
                                    phi_7785_ = _e2403;
                                    if !(_e2403) {
                                        phi_7785_ = (_e2387.z > 1f);
                                    }
                                    let _e2408 = phi_7785_;
                                    if _e2408 {
                                        phi_12788_ = 1f;
                                        break;
                                    }
                                    let _e2411 = _e2353.xy;
                                    let _e2413 = global.member_23;
                                    let _e2414 = _e2413.zw;
                                    let _e2417 = global.member_25[3u];
                                    let _e2419 = (_e2411 + (_e2387.xy * _e2414));
                                    let _e2421 = global.member_22;
                                    let _e2422 = _e2421.xy;
                                    let _e2423 = (_e2422 * 0.5f);
                                    let _e2424 = (_e2411 + _e2423);
                                    let _e2426 = ((_e2411 + _e2414) - _e2423);
                                    let _e2431 = vec4<f32>(_e2424.x, _e2424.y, _e2426.x, _e2426.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2435 = global.member_25[2u];
                                            let _e2436 = i32(_e2435);
                                            if (_e2436 > 0i) {
                                                let _e2441 = global.member_10[3u];
                                                let _e2449 = (fract((52.982918f * fract(dot((_e2240 + vec2((5.588238f * _e2441))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12787_ = vec2<f32>(cos(_e2449), sin(_e2449));
                                                phi_12785_ = 0f;
                                                phi_12784_ = 0f;
                                                phi_12783_ = 0i;
                                                loop {
                                                    let _e2456 = phi_12787_;
                                                    let _e2458 = phi_12785_;
                                                    let _e2460 = phi_12784_;
                                                    let _e2462 = phi_12783_;
                                                    local_50 = _e2460;
                                                    local_51 = _e2458;
                                                    if (_e2462 < _e2436) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2466 = ((f32(_e2462) + 0.5f) * (1f / f32(_e2436)));
                                                        let _e2470 = (1f - (0.5f * _e2466));
                                                        let _e2475 = clamp((_e2419 + ((_e2456 * sqrt(_e2466)) * (_e2422 * _e2417))), _e2431.xy, _e2431.zw);
                                                        let _e2480 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2475.x, _e2475.y, _e2387.z).xy, _e2387.z);
                                                        phi_12787_ = vec2<f32>(((_e2456.x * -0.7373688f) - (_e2456.y * 0.6754903f)), ((_e2456.x * 0.6754903f) + (_e2456.y * -0.7373688f)));
                                                        phi_12785_ = (_e2458 + _e2470);
                                                        phi_12784_ = (_e2460 + (_e2470 * _e2480));
                                                        phi_12783_ = (_e2462 + 1i);
                                                    }
                                                }
                                                let _e2495 = local_50;
                                                let _e2497 = local_51;
                                                phi_12786_ = (_e2495 / _e2497);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2502 = global.member_22[2u];
                                                    let _e2503 = i32(_e2502);
                                                    if (_e2503 <= 0i) {
                                                        let _e2507 = clamp(_e2419, _e2431.xy, _e2431.zw);
                                                        let _e2512 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2507.x, _e2507.y, _e2387.z).xy, _e2387.z);
                                                        phi_12782_ = _e2512;
                                                        break;
                                                    }
                                                    let _e2514 = ((_e2419 / _e2422) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2515 = floor(_e2514);
                                                    let _e2516 = (_e2514 - _e2515);
                                                    let _e2518 = (_e2503 == 1i);
                                                    if _e2518 {
                                                        let _e2519 = (_e2516 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2519);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2519);
                                                        let _e2525 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2516) / _e2525) - vec2<f32>(1f, 1f));
                                                        let _e2529 = local_11[1i];
                                                        local_12[1i] = ((_e2516 / _e2529) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2533 = (_e2516 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2533);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2533);
                                                        let _e2541 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2516 * 2f)) / _e2541) - vec2<f32>(2f, 2f));
                                                        let _e2546 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2516) / _e2546);
                                                        let _e2549 = local_11[2i];
                                                        local_12[2i] = ((_e2516 / _e2549) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2554 = select(3i, 2i, _e2518);
                                                    phi_12775_ = 0f;
                                                    phi_12772_ = 0i;
                                                    loop {
                                                        let _e2556 = phi_12775_;
                                                        let _e2558 = phi_12772_;
                                                        local_52 = _e2556;
                                                        if (_e2558 < _e2554) {
                                                            phi_12781_ = _e2556;
                                                            phi_12778_ = 0i;
                                                            loop {
                                                                let _e2561 = phi_12781_;
                                                                let _e2563 = phi_12778_;
                                                                local_73 = _e2561;
                                                                if (_e2563 < _e2554) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2567 = local_12[_e2563][0u];
                                                                    let _e2570 = local_12[_e2558][1u];
                                                                    let _e2576 = clamp((_e2422 * ((_e2515 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2567, _e2570))), _e2431.xy, _e2431.zw);
                                                                    let _e2579 = local_11[_e2563][0u];
                                                                    let _e2582 = local_11[_e2558][1u];
                                                                    let _e2588 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2576.x, _e2576.y, _e2387.z).xy, _e2387.z);
                                                                    phi_12781_ = (_e2561 + ((_e2579 * _e2582) * _e2588));
                                                                    phi_12778_ = (_e2563 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4401 = local_73;
                                                            phi_12775_ = _e4401;
                                                            phi_12772_ = (_e2558 + 1i);
                                                        }
                                                    }
                                                    let _e2594 = local_52;
                                                    phi_12782_ = (_e2594 * select(0.0069444445f, 0.0625f, _e2518));
                                                    break;
                                                }
                                            }
                                            let _e2597 = phi_12782_;
                                            phi_12786_ = _e2597;
                                            break;
                                        }
                                    }
                                    let _e2599 = phi_12786_;
                                    phi_12788_ = _e2599;
                                    break;
                                }
                                let _e2600 = (_e2309 - _e2349);
                                let _e2603 = global.member_21[3u];
                                if (_e2600 >= u32(_e2603)) {
                                    phi_12788_ = 1f;
                                    break;
                                }
                                let _e2608 = global.member_27[_e2600];
                                let _e2611 = global.member_28[_e2600];
                                let _e2613 = _e2608.xyz;
                                let _e2616 = (_e2608.w * length((_e1250 - _e2613)));
                                let _e2619 = global.member_25[0u];
                                let _e2625 = global.member_25[1u];
                                let _e2629 = (((_e1250 + (_e1257 * (_e2616 * _e2619))) + (_e2323 * (_e2616 * _e2625))) - _e2613);
                                let _e2630 = abs(_e2629);
                                let _e2633 = (_e2630.x >= _e2630.y);
                                phi_7857_ = _e2633;
                                if _e2633 {
                                    phi_7857_ = (_e2630.x >= _e2630.z);
                                }
                                let _e2637 = phi_7857_;
                                if _e2637 {
                                    phi_12754_ = select(1i, 0i, (_e2629.x > 0f));
                                    phi_12752_ = _e2630.x;
                                } else {
                                    let _e2642 = (_e2630.y >= _e2630.z);
                                    if _e2642 {
                                        phi_12755_ = select(3i, 2i, (_e2629.y > 0f));
                                    } else {
                                        phi_12755_ = select(5i, 4i, (_e2629.z > 0f));
                                    }
                                    let _e2650 = phi_12755_;
                                    phi_12754_ = _e2650;
                                    phi_12752_ = select(_e2630.z, _e2630.y, _e2642);
                                }
                                let _e2653 = phi_12754_;
                                let _e2655 = phi_12752_;
                                if (_e2655 <= 0f) {
                                    phi_12788_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2658 = local_13[_e2653];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2661 = local_14[_e2653];
                                let _e2666 = global.member_24[2u];
                                let _e2669 = (vec2<f32>(dot(_e2629, _e2658), dot(_e2629, _e2661)) / vec2((_e2655 * _e2666)));
                                let _e2673 = (_e2611.z + (_e2611.w / _e2655));
                                if (_e2673 > 1f) {
                                    phi_12788_ = 1f;
                                    break;
                                }
                                let _e2688 = global.member_24;
                                let _e2689 = _e2688.xy;
                                let _e2691 = (_e2611.xy + (vec2<f32>(f32((_e2653 - (i32(floor((f32(_e2653) / f32(3i)))) * 3i))), f32((_e2653 / 3i))) * _e2689));
                                let _e2701 = global.member_25[3u];
                                let _e2703 = (_e2691 + (vec2<f32>((0.5f + (0.5f * _e2669.x)), (0.5f - (0.5f * _e2669.y))) * _e2689));
                                let _e2705 = global.member_22;
                                let _e2706 = _e2705.xy;
                                let _e2707 = (_e2706 * 0.5f);
                                let _e2708 = (_e2691 + _e2707);
                                let _e2710 = ((_e2691 + _e2689) - _e2707);
                                let _e2715 = vec4<f32>(_e2708.x, _e2708.y, _e2710.x, _e2710.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2719 = global.member_25[2u];
                                        let _e2720 = i32(_e2719);
                                        if (_e2720 > 0i) {
                                            let _e2725 = global.member_10[3u];
                                            let _e2733 = (fract((52.982918f * fract(dot((_e2240 + vec2((5.588238f * _e2725))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12771_ = vec2<f32>(cos(_e2733), sin(_e2733));
                                            phi_12769_ = 0f;
                                            phi_12768_ = 0f;
                                            phi_12767_ = 0i;
                                            loop {
                                                let _e2740 = phi_12771_;
                                                let _e2742 = phi_12769_;
                                                let _e2744 = phi_12768_;
                                                let _e2746 = phi_12767_;
                                                local_53 = _e2744;
                                                local_54 = _e2742;
                                                if (_e2746 < _e2720) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2750 = ((f32(_e2746) + 0.5f) * (1f / f32(_e2720)));
                                                    let _e2754 = (1f - (0.5f * _e2750));
                                                    let _e2759 = clamp((_e2703 + ((_e2740 * sqrt(_e2750)) * (_e2706 * _e2701))), _e2715.xy, _e2715.zw);
                                                    let _e2764 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2759.x, _e2759.y, _e2673).xy, _e2673);
                                                    phi_12771_ = vec2<f32>(((_e2740.x * -0.7373688f) - (_e2740.y * 0.6754903f)), ((_e2740.x * 0.6754903f) + (_e2740.y * -0.7373688f)));
                                                    phi_12769_ = (_e2742 + _e2754);
                                                    phi_12768_ = (_e2744 + (_e2754 * _e2764));
                                                    phi_12767_ = (_e2746 + 1i);
                                                }
                                            }
                                            let _e2779 = local_53;
                                            let _e2781 = local_54;
                                            phi_12770_ = (_e2779 / _e2781);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2786 = global.member_22[2u];
                                                let _e2787 = i32(_e2786);
                                                if (_e2787 <= 0i) {
                                                    let _e2791 = clamp(_e2703, _e2715.xy, _e2715.zw);
                                                    let _e2796 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2791.x, _e2791.y, _e2673).xy, _e2673);
                                                    phi_12766_ = _e2796;
                                                    break;
                                                }
                                                let _e2798 = ((_e2703 / _e2706) + vec2<f32>(0.5f, 0.5f));
                                                let _e2799 = floor(_e2798);
                                                let _e2800 = (_e2798 - _e2799);
                                                let _e2802 = (_e2787 == 1i);
                                                if _e2802 {
                                                    let _e2803 = (_e2800 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2803);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2803);
                                                    let _e2809 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2800) / _e2809) - vec2<f32>(1f, 1f));
                                                    let _e2813 = local_9[1i];
                                                    local_10[1i] = ((_e2800 / _e2813) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2817 = (_e2800 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2817);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2817);
                                                    let _e2825 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2800 * 2f)) / _e2825) - vec2<f32>(2f, 2f));
                                                    let _e2830 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2800) / _e2830);
                                                    let _e2833 = local_9[2i];
                                                    local_10[2i] = ((_e2800 / _e2833) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2838 = select(3i, 2i, _e2802);
                                                phi_12759_ = 0f;
                                                phi_12756_ = 0i;
                                                loop {
                                                    let _e2840 = phi_12759_;
                                                    let _e2842 = phi_12756_;
                                                    local_55 = _e2840;
                                                    if (_e2842 < _e2838) {
                                                        phi_12765_ = _e2840;
                                                        phi_12762_ = 0i;
                                                        loop {
                                                            let _e2845 = phi_12765_;
                                                            let _e2847 = phi_12762_;
                                                            local_74 = _e2845;
                                                            if (_e2847 < _e2838) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2851 = local_10[_e2847][0u];
                                                                let _e2854 = local_10[_e2842][1u];
                                                                let _e2860 = clamp((_e2706 * ((_e2799 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2851, _e2854))), _e2715.xy, _e2715.zw);
                                                                let _e2863 = local_9[_e2847][0u];
                                                                let _e2866 = local_9[_e2842][1u];
                                                                let _e2872 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2860.x, _e2860.y, _e2673).xy, _e2673);
                                                                phi_12765_ = (_e2845 + ((_e2863 * _e2866) * _e2872));
                                                                phi_12762_ = (_e2847 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4420 = local_74;
                                                        phi_12759_ = _e4420;
                                                        phi_12756_ = (_e2842 + 1i);
                                                    }
                                                }
                                                let _e2878 = local_55;
                                                phi_12766_ = (_e2878 * select(0.0069444445f, 0.0625f, _e2802));
                                                break;
                                            }
                                        }
                                        let _e2881 = phi_12766_;
                                        phi_12770_ = _e2881;
                                        break;
                                    }
                                }
                                let _e2883 = phi_12770_;
                                phi_12788_ = _e2883;
                                break;
                            }
                        }
                        let _e2885 = phi_12788_;
                        phi_12854_ = (_e2344 * _e2885);
                    }
                    let _e2888 = phi_12854_;
                    let _e2889 = dot(_e1242, _e2323);
                    local_72 = (_e2291 + (((_e2037 * max(_e2889, 0f)) * _e2888) + (_e2888 * ((pow(max(dot(_e1242, normalize((_e2323 + _e1252))), 0f), _e2140) * _e2144) * step(0f, _e2889)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4387 = local_72;
                    phi_12702_ = _e4387;
                    phi_12699_ = (_e2293 + bitcast<u32>(1i));
                }
            }
            let _e4431 = local_75;
            phi_12701_ = _e4431;
        }
        let _e2907 = phi_12701_;
        phi_12700_ = _e2907;
    } else {
        if _e277 {
            phi_12183_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2912 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12183_ = (_e2912 * _e427.x);
            }
            let _e2915 = phi_12183_;
            phi_12197_ = _e2915;
            if (_e427.y > 0f) {
                let _e2920 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12197_ = (_e2915 + (_e2920 * _e427.y));
            }
            let _e2924 = phi_12197_;
            phi_12198_ = _e2924;
            if (_e427.z > 0f) {
                let _e2929 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12198_ = (_e2924 + (_e2929 * _e427.z));
            }
            let _e2933 = phi_12198_;
            phi_12199_ = _e2933;
        } else {
            let _e2934 = textureSample(global_29, global_6, _e273);
            phi_12199_ = _e2934;
        }
        let _e2936 = phi_12199_;
        let _e2939 = global_9.member_4[0u];
        let _e2942 = clamp((_e2939 * _e2936.z), 0f, 1f);
        let _e2945 = global_9.member_4[1u];
        let _e2948 = clamp((_e2945 * _e2936.y), 0.045f, 1f);
        phi_12366_ = _e2942;
        phi_12348_ = _e2948;
        if (_e868 > 0f) {
            phi_12366_ = mix(_e2942, _e866.y, _e868);
            phi_12348_ = mix(_e2948, max(_e866.x, 0.045f), _e868);
        }
        let _e2956 = phi_12366_;
        let _e2958 = phi_12348_;
        let _e2959 = (_e2958 * _e2958);
        let _e2961 = (_e2037 * (1f - _e2956));
        let _e2963 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2037, vec3(_e2956));
        let _e2964 = (_e1233 > 0f);
        phi_12393_ = _e1242;
        if _e2964 {
            let _e2965 = dpdx(_e1250);
            let _e2966 = dpdy(_e1250);
            let _e2967 = cross(_e2965, _e2966);
            phi_12394_ = _e1242;
            if (dot(_e2967, _e2967) > 0.00000000000000000001f) {
                phi_12394_ = normalize(((normalize(_e2967) * select(1f, -1f, (dot(_e2967, _e1252) < 0f))) + (_e1242 - _e872)));
            }
            let _e2979 = phi_12394_;
            phi_12393_ = _e2979;
        }
        let _e2981 = phi_12393_;
        let _e2983 = max(dot(_e2981, _e1252), 0.0001f);
        let _e2986 = dot(_e2981, _e1246);
        let _e2987 = clamp(_e2986, 0f, 1f);
        let _e2989 = clamp(dot(_e2981, _e1254), 0f, 1f);
        let _e2991 = clamp(dot(_e1252, _e1254), 0f, 1f);
        phi_12398_ = _e2983;
        phi_12397_ = _e2991;
        if _e2964 {
            phi_12398_ = max(_e2983, 0.5f);
            phi_12397_ = max(_e2991, 0.5f);
        }
        let _e2995 = phi_12398_;
        let _e2997 = phi_12397_;
        let _e3000 = (vec3<f32>(1f, 1f, 1f) - _e2963);
        let _e3002 = (_e2963 + (_e3000 * pow((1f - _e2997), 5f)));
        let _e3003 = (_e2959 * _e2959);
        let _e3005 = (_e3003 - 1f);
        let _e3007 = (((_e2989 * _e2989) * _e3005) + 1f);
        let _e3012 = (1f - _e3003);
        let _e3015 = sqrt((((_e2995 * _e2995) * _e3012) + _e3003));
        let _e3034 = ((((((vec3<f32>(1f, 1f, 1f) - _e3002) * _e2961) * clamp(dot(_e1242, _e1246), 0f, 1f)) + (((_e3002 * ((_e3003 / ((3.1415927f * _e3007) * _e3007)) * (0.5f / max(((_e2987 * _e3015) + (_e2995 * sqrt((((_e2987 * _e2987) * _e3012) + _e3003)))), 0.00001f)))) * 3.1415927f) * _e2987)) * _e2044) * _e2035);
        phi_12526_ = _e3034;
        if _e2964 {
            phi_12526_ = (_e3034 + (((((_e2961 * _e2044) * _e2035) * _e1233) * clamp(-(_e2986), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1252), _e1246), 0f, 1f), 3f)))));
        }
        let _e3050 = phi_12526_;
        let _e3053 = global.member_29[0u];
        if (_e3053 > 0.5f) {
            let _e3059 = textureSample(global_7, global_8, (((vec2<f32>(_e2995, _e2958) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3062 = global.member_29;
            let _e3069 = ((_e3062.z * _e1242.x) - (_e3062.w * _e1242.z));
            let _e3073 = ((_e3062.w * _e1242.x) + (_e3062.z * _e1242.z));
            let _e3077 = (1.092548f * _e3069);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1242.y), (0.488603f * _e3073), (0.488603f * _e3069), (_e3077 * _e1242.y), ((1.092548f * _e1242.y) * _e3073), (0.315392f * (((3f * _e3073) * _e3073) - 1f)), (_e3077 * _e3073), (0.546274f * ((_e3069 * _e3069) - (_e1242.y * _e1242.y))));
            phi_12430_ = vec3<f32>(0f, 0f, 0f);
            phi_12429_ = 0i;
            loop {
                let _e3092 = phi_12430_;
                let _e3094 = phi_12429_;
                local_56 = _e3092;
                if (_e3094 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3098 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3094, 0i)), 0i);
                    let _e3101 = local_8[_e3094];
                    phi_12430_ = (_e3092 + (_e3098.xyz * _e3101));
                    phi_12429_ = (_e3094 + 1i);
                }
            }
            let _e3106 = local_56;
            let _e3110 = global.member_29[1u];
            let _e3113 = reflect(-(_e1252), _e2981);
            let _e3130 = vec2<f32>(((atan2(((_e3062.z * _e3113.x) - (_e3062.w * _e3113.z)), -(((_e3062.w * _e3113.x) + (_e3062.z * _e3113.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3113.y, -1f, 1f)) * 0.31830987f));
            let _e3131 = (_e2958 * 5f);
            let _e3133 = min(i32(_e3131), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3135 = local_6[_e3133];
            let _e3139 = ((_e3130 * vec2<f32>(_e3135.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3140 = floor(_e3139);
            let _e3141 = (_e3139 - _e3140);
            let _e3143 = i32(_e3140.x);
            let _e3145 = i32(_e3140.y);
            phi_12433_ = _e3143;
            if (_e3143 < 0i) {
                phi_12433_ = (_e3143 + _e3135.z);
            }
            let _e3150 = phi_12433_;
            phi_12434_ = _e3150;
            if (_e3150 >= _e3135.z) {
                phi_12434_ = (_e3150 - _e3135.z);
            }
            let _e3155 = phi_12434_;
            let _e3156 = (_e3155 + 1i);
            let _e3158 = select(_e3156, 0i, (_e3156 == _e3135.z));
            let _e3162 = min((_e3145 + 1i), (_e3135.w - 1i));
            let _e3163 = max(_e3145, 0i);
            let _e3164 = _e3135.xy;
            let _e3167 = textureLoad(global_5, (_e3164 + vec2<i32>(_e3155, _e3163)), 0i);
            let _e3171 = textureLoad(global_5, (_e3164 + vec2<i32>(_e3158, _e3163)), 0i);
            let _e3175 = textureLoad(global_5, (_e3164 + vec2<i32>(_e3155, _e3162)), 0i);
            let _e3179 = textureLoad(global_5, (_e3164 + vec2<i32>(_e3158, _e3162)), 0i);
            let _e3182 = vec3(_e3141.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3190 = local_7[(_e3133 + 1i)];
            let _e3194 = ((_e3130 * vec2<f32>(_e3190.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3195 = floor(_e3194);
            let _e3196 = (_e3194 - _e3195);
            let _e3198 = i32(_e3195.x);
            let _e3200 = i32(_e3195.y);
            phi_12440_ = _e3198;
            if (_e3198 < 0i) {
                phi_12440_ = (_e3198 + _e3190.z);
            }
            let _e3205 = phi_12440_;
            phi_12441_ = _e3205;
            if (_e3205 >= _e3190.z) {
                phi_12441_ = (_e3205 - _e3190.z);
            }
            let _e3210 = phi_12441_;
            let _e3211 = (_e3210 + 1i);
            let _e3213 = select(_e3211, 0i, (_e3211 == _e3190.z));
            let _e3217 = min((_e3200 + 1i), (_e3190.w - 1i));
            let _e3218 = max(_e3200, 0i);
            let _e3219 = _e3190.xy;
            let _e3222 = textureLoad(global_5, (_e3219 + vec2<i32>(_e3210, _e3218)), 0i);
            let _e3226 = textureLoad(global_5, (_e3219 + vec2<i32>(_e3213, _e3218)), 0i);
            let _e3230 = textureLoad(global_5, (_e3219 + vec2<i32>(_e3210, _e3217)), 0i);
            let _e3234 = textureLoad(global_5, (_e3219 + vec2<i32>(_e3213, _e3217)), 0i);
            let _e3237 = vec3(_e3196.x);
            phi_12484_ = (max(_e3106, vec3<f32>(0f, 0f, 0f)) * _e3110);
            phi_12472_ = _e3059.xy;
            phi_12448_ = (mix(mix(mix(_e3167.xyz, _e3171.xyz, _e3182), mix(_e3175.xyz, _e3179.xyz, _e3182), vec3(_e3141.y)), mix(mix(_e3222.xyz, _e3226.xyz, _e3237), mix(_e3230.xyz, _e3234.xyz, _e3237), vec3(_e3196.y)), vec3((_e3131 - f32(_e3133)))) * _e3110);
        } else {
            let _e3249 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2958) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3262 = global.member_9;
            let _e3263 = _e3262.xyz;
            let _e3265 = global.member_8;
            let _e3266 = _e3265.xyz;
            let _e3274 = global.member_8[3u];
            let _e3275 = (mix(_e3263, _e3266, vec3(((_e1242.y * 0.5f) + 0.5f))) * _e3274);
            phi_12484_ = _e3275;
            phi_12472_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3249.x * _e3249.x), exp2((-9.28f * _e2995))) * _e3249.x) + _e3249.y)) + _e3249.zw);
            phi_12448_ = mix((mix(_e3263, _e3266, vec3(((reflect(-(_e1252), _e2981).y * 0.5f) + 0.5f))) * _e3274), _e3275, vec3(_e2958));
        }
        let _e3287 = phi_12484_;
        let _e3289 = phi_12472_;
        let _e3291 = phi_12448_;
        phi_3998_ = _e2045;
        if _e2045 {
            let _e3294 = global.member_33[2u];
            phi_3998_ = (_e3294 > 0.5f);
        }
        let _e3297 = phi_3998_;
        phi_12493_ = _e3291;
        if _e3297 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3300 = global.member_31;
                    let _e3301 = _e3300.xyz;
                    let _e3304 = global.member_33[0u];
                    let _e3309 = global.member_31[3u];
                    let _e3318 = global.member_32[1u];
                    let _e3324 = global.member_32[0u];
                    let _e3327 = (((_e3324 * (1f - smoothstep((_e3304 * 0.5f), _e3304, abs((dot(_e3301, _e1250) - _e3309))))) * smoothstep(0.5f, 0.9f, dot(_e1257, _e3301))) * (1f - smoothstep((_e3318 * 0.5f), _e3318, _e2958)));
                    if (_e3327 <= 0f) {
                        phi_12469_ = _e3291;
                        break;
                    }
                    let _e3334 = global.member_32[3u];
                    let _e3336 = (_e1250 + ((_e1242 - (_e3301 * dot(_e1242, _e3301))) * _e3334));
                    let _e3338 = global.member_30;
                    let _e3343 = (_e3338 * vec4<f32>(_e3336.x, _e3336.y, _e3336.z, 1f));
                    let _e3355 = global.member_32[2u];
                    phi_12468_ = 0f;
                    phi_12467_ = vec3<f32>(0f, 0f, 0f);
                    phi_12466_ = 0i;
                    loop {
                        let _e3358 = phi_12468_;
                        let _e3360 = phi_12467_;
                        let _e3362 = phi_12466_;
                        local_57 = _e3360;
                        local_58 = _e3358;
                        if (_e3362 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3364 = f32(_e3362);
                            let _e3369 = (_e3364 * 2.3999631f);
                            let _e3373 = global.member_33[1u];
                            let _e3378 = ((((vec2<f32>(_e3343.x, -(_e3343.y)) / vec2(_e3343.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3369) * _e3373), sin(_e3369)) * (sqrt(((_e3364 + 0.5f) * 0.083333336f)) * (_e3355 * _e2958))));
                            let _e3380 = min(_e3378, (vec2<f32>(1f, 1f) - _e3378));
                            let _e3384 = smoothstep(0f, 0.04f, min(_e3380.x, _e3380.y));
                            let _e3386 = textureSampleLevel(global_23, global_6, clamp(_e3378, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3387 = _e3386.xyz;
                            phi_12468_ = (_e3358 + (_e3386.w * _e3384));
                            phi_12467_ = (_e3360 + ((_e3387 / (vec3<f32>(1f, 1f, 1f) - min(_e3387, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3384));
                            phi_12466_ = (_e3362 + 1i);
                        }
                    }
                    let _e3398 = local_57;
                    let _e3401 = local_58;
                    phi_12469_ = mix(_e3291, ((_e3398 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3291 * (1f - (_e3401 * 0.083333336f)))), vec3(_e3327));
                    break;
                }
            }
            let _e3409 = phi_12469_;
            phi_12493_ = _e3409;
        }
        let _e3411 = phi_12493_;
        let _e3416 = ((_e2963 * _e3289.x) + vec3(_e3289.y));
        let _e3423 = (_e3050 + (((((vec3<f32>(1f, 1f, 1f) - _e3416) * _e2961) * _e3287) + (_e3416 * _e3411)) * _e2131));
        let _e3426 = global.member_13[3u];
        phi_12703_ = _e3423;
        if (_e3426 > 0.5f) {
            let _e3429 = global.member_11;
            let _e3434 = global.member_11[3u];
            let _e3436 = global_3;
            let _e3437 = _e3436.xy;
            let _e3439 = global.member_12;
            let _e3444 = global.member_13;
            let _e3447 = clamp(floor((_e3437 * _e3439.xy)), vec2<f32>(0f, 0f), (_e3444.xy - vec2<f32>(1f, 1f)));
            let _e3452 = global.member_12[2u];
            let _e3456 = global.member_12[3u];
            let _e3461 = global.member_13[2u];
            let _e3466 = global.member_13[1u];
            let _e3472 = global.member_13[0u];
            let _e3476 = u32(((((clamp(floor(((log2(max((dot(_e3429.xyz, _e1250) + _e3434), 0.000001f)) * _e3452) + _e3456)), 0f, (_e3461 - 1f)) * _e3466) + _e3447.y) * _e3472) + _e3447.x));
            let _e3483 = global_21.member[(_e3476 >> bitcast<u32>(2i))][(_e3476 & 3u)];
            let _e3484 = (_e3483 & 65535u);
            phi_12648_ = _e3423;
            phi_12529_ = _e3484;
            loop {
                let _e3488 = phi_12648_;
                let _e3490 = phi_12529_;
                local_79 = _e3488;
                if (_e3490 < (_e3484 + (_e3483 >> bitcast<u32>(16i)))) {
                    let _e3493 = (_e3490 / 3u);
                    let _e3500 = global_22.member[(_e3493 >> bitcast<u32>(2i))][(_e3493 & 3u)];
                    let _e3506 = ((_e3500 >> bitcast<u32>(((_e3490 - (_e3493 * 3u)) * 10u))) & 1023u);
                    let _e3509 = global_17.member[_e3506];
                    let _e3511 = (_e3509.xyz - _e1250);
                    let _e3512 = dot(_e3511, _e3511);
                    let _e3514 = (_e3512 * _e3509.w);
                    let _e3517 = clamp((1f - (_e3514 * _e3514)), 0f, 1f);
                    let _e3520 = (_e3511 * inverseSqrt(max(_e3512, 0.00000001f)));
                    let _e3523 = global_19.member[_e3506];
                    let _e3526 = global_20.member[_e3506];
                    let _e3534 = clamp(((dot(-(_e3520), _e3526.xyz) * _e3523.w) + _e3526.w), 0f, 1f);
                    let _e3541 = (_e3523.xyz * ((((_e3517 * _e3517) * _e3534) * _e3534) / max(_e3512, 0.0001f)));
                    phi_12646_ = _e3541;
                    if _e1260 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3545 = global.member_21[2u];
                                let _e3546 = u32(_e3545);
                                if (_e3506 < _e3546) {
                                    let _e3550 = global.member_26[_e3506];
                                    let _e3553 = global.member_15[_e3506];
                                    let _e3562 = (_e3550.z * max((_e3553 * vec4<f32>(_e1250.x, _e1250.y, _e1250.z, 1f)).w, 0f));
                                    let _e3565 = global.member_25[0u];
                                    let _e3571 = global.member_25[1u];
                                    let _e3574 = ((_e1250 + (_e1257 * (_e3562 * _e3565))) + (_e3520 * (_e3562 * _e3571)));
                                    let _e3579 = (_e3553 * vec4<f32>(_e3574.x, _e3574.y, _e3574.z, 1f));
                                    if (_e3579.w <= 0f) {
                                        phi_12566_ = 1f;
                                        break;
                                    }
                                    let _e3584 = (_e3579.xyz / vec3(_e3579.w));
                                    let _e3586 = (_e3584.x < 0f);
                                    phi_9813_ = _e3586;
                                    if !(_e3586) {
                                        phi_9813_ = (_e3584.x > 1f);
                                    }
                                    let _e3590 = phi_9813_;
                                    phi_9820_ = _e3590;
                                    if !(_e3590) {
                                        phi_9820_ = (_e3584.y < 0f);
                                    }
                                    let _e3595 = phi_9820_;
                                    phi_9827_ = _e3595;
                                    if !(_e3595) {
                                        phi_9827_ = (_e3584.y > 1f);
                                    }
                                    let _e3600 = phi_9827_;
                                    phi_9834_ = _e3600;
                                    if !(_e3600) {
                                        phi_9834_ = (_e3584.z > 1f);
                                    }
                                    let _e3605 = phi_9834_;
                                    if _e3605 {
                                        phi_12566_ = 1f;
                                        break;
                                    }
                                    let _e3608 = _e3550.xy;
                                    let _e3610 = global.member_23;
                                    let _e3611 = _e3610.zw;
                                    let _e3614 = global.member_25[3u];
                                    let _e3616 = (_e3608 + (_e3584.xy * _e3611));
                                    let _e3618 = global.member_22;
                                    let _e3619 = _e3618.xy;
                                    let _e3620 = (_e3619 * 0.5f);
                                    let _e3621 = (_e3608 + _e3620);
                                    let _e3623 = ((_e3608 + _e3611) - _e3620);
                                    let _e3628 = vec4<f32>(_e3621.x, _e3621.y, _e3623.x, _e3623.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3632 = global.member_25[2u];
                                            let _e3633 = i32(_e3632);
                                            if (_e3633 > 0i) {
                                                let _e3638 = global.member_10[3u];
                                                let _e3646 = (fract((52.982918f * fract(dot((_e3437 + vec2((5.588238f * _e3638))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12565_ = vec2<f32>(cos(_e3646), sin(_e3646));
                                                phi_12563_ = 0f;
                                                phi_12562_ = 0f;
                                                phi_12561_ = 0i;
                                                loop {
                                                    let _e3653 = phi_12565_;
                                                    let _e3655 = phi_12563_;
                                                    let _e3657 = phi_12562_;
                                                    let _e3659 = phi_12561_;
                                                    local_59 = _e3657;
                                                    local_60 = _e3655;
                                                    if (_e3659 < _e3633) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3663 = ((f32(_e3659) + 0.5f) * (1f / f32(_e3633)));
                                                        let _e3667 = (1f - (0.5f * _e3663));
                                                        let _e3672 = clamp((_e3616 + ((_e3653 * sqrt(_e3663)) * (_e3619 * _e3614))), _e3628.xy, _e3628.zw);
                                                        let _e3677 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3672.x, _e3672.y, _e3584.z).xy, _e3584.z);
                                                        phi_12565_ = vec2<f32>(((_e3653.x * -0.7373688f) - (_e3653.y * 0.6754903f)), ((_e3653.x * 0.6754903f) + (_e3653.y * -0.7373688f)));
                                                        phi_12563_ = (_e3655 + _e3667);
                                                        phi_12562_ = (_e3657 + (_e3667 * _e3677));
                                                        phi_12561_ = (_e3659 + 1i);
                                                    }
                                                }
                                                let _e3692 = local_59;
                                                let _e3694 = local_60;
                                                phi_12564_ = (_e3692 / _e3694);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3699 = global.member_22[2u];
                                                    let _e3700 = i32(_e3699);
                                                    if (_e3700 <= 0i) {
                                                        let _e3704 = clamp(_e3616, _e3628.xy, _e3628.zw);
                                                        let _e3709 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3704.x, _e3704.y, _e3584.z).xy, _e3584.z);
                                                        phi_12560_ = _e3709;
                                                        break;
                                                    }
                                                    let _e3711 = ((_e3616 / _e3619) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3712 = floor(_e3711);
                                                    let _e3713 = (_e3711 - _e3712);
                                                    let _e3715 = (_e3700 == 1i);
                                                    if _e3715 {
                                                        let _e3716 = (_e3713 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3716);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3716);
                                                        let _e3722 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3713) / _e3722) - vec2<f32>(1f, 1f));
                                                        let _e3726 = local_2[1i];
                                                        local_3[1i] = ((_e3713 / _e3726) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3730 = (_e3713 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3730);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3730);
                                                        let _e3738 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3713 * 2f)) / _e3738) - vec2<f32>(2f, 2f));
                                                        let _e3743 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3713) / _e3743);
                                                        let _e3746 = local_2[2i];
                                                        local_3[2i] = ((_e3713 / _e3746) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3751 = select(3i, 2i, _e3715);
                                                    phi_12553_ = 0f;
                                                    phi_12550_ = 0i;
                                                    loop {
                                                        let _e3753 = phi_12553_;
                                                        let _e3755 = phi_12550_;
                                                        local_61 = _e3753;
                                                        if (_e3755 < _e3751) {
                                                            phi_12559_ = _e3753;
                                                            phi_12556_ = 0i;
                                                            loop {
                                                                let _e3758 = phi_12559_;
                                                                let _e3760 = phi_12556_;
                                                                local_77 = _e3758;
                                                                if (_e3760 < _e3751) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3764 = local_3[_e3760][0u];
                                                                    let _e3767 = local_3[_e3755][1u];
                                                                    let _e3773 = clamp((_e3619 * ((_e3712 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3764, _e3767))), _e3628.xy, _e3628.zw);
                                                                    let _e3776 = local_2[_e3760][0u];
                                                                    let _e3779 = local_2[_e3755][1u];
                                                                    let _e3785 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3773.x, _e3773.y, _e3584.z).xy, _e3584.z);
                                                                    phi_12559_ = (_e3758 + ((_e3776 * _e3779) * _e3785));
                                                                    phi_12556_ = (_e3760 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4477 = local_77;
                                                            phi_12553_ = _e4477;
                                                            phi_12550_ = (_e3755 + 1i);
                                                        }
                                                    }
                                                    let _e3791 = local_61;
                                                    phi_12560_ = (_e3791 * select(0.0069444445f, 0.0625f, _e3715));
                                                    break;
                                                }
                                            }
                                            let _e3794 = phi_12560_;
                                            phi_12564_ = _e3794;
                                            break;
                                        }
                                    }
                                    let _e3796 = phi_12564_;
                                    phi_12566_ = _e3796;
                                    break;
                                }
                                let _e3797 = (_e3506 - _e3546);
                                let _e3800 = global.member_21[3u];
                                if (_e3797 >= u32(_e3800)) {
                                    phi_12566_ = 1f;
                                    break;
                                }
                                let _e3805 = global.member_27[_e3797];
                                let _e3808 = global.member_28[_e3797];
                                let _e3810 = _e3805.xyz;
                                let _e3813 = (_e3805.w * length((_e1250 - _e3810)));
                                let _e3816 = global.member_25[0u];
                                let _e3822 = global.member_25[1u];
                                let _e3826 = (((_e1250 + (_e1257 * (_e3813 * _e3816))) + (_e3520 * (_e3813 * _e3822))) - _e3810);
                                let _e3827 = abs(_e3826);
                                let _e3830 = (_e3827.x >= _e3827.y);
                                phi_9906_ = _e3830;
                                if _e3830 {
                                    phi_9906_ = (_e3827.x >= _e3827.z);
                                }
                                let _e3834 = phi_9906_;
                                if _e3834 {
                                    phi_12532_ = select(1i, 0i, (_e3826.x > 0f));
                                    phi_12530_ = _e3827.x;
                                } else {
                                    let _e3839 = (_e3827.y >= _e3827.z);
                                    if _e3839 {
                                        phi_12533_ = select(3i, 2i, (_e3826.y > 0f));
                                    } else {
                                        phi_12533_ = select(5i, 4i, (_e3826.z > 0f));
                                    }
                                    let _e3847 = phi_12533_;
                                    phi_12532_ = _e3847;
                                    phi_12530_ = select(_e3827.z, _e3827.y, _e3839);
                                }
                                let _e3850 = phi_12532_;
                                let _e3852 = phi_12530_;
                                if (_e3852 <= 0f) {
                                    phi_12566_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3855 = local_4[_e3850];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3858 = local_5[_e3850];
                                let _e3863 = global.member_24[2u];
                                let _e3866 = (vec2<f32>(dot(_e3826, _e3855), dot(_e3826, _e3858)) / vec2((_e3852 * _e3863)));
                                let _e3870 = (_e3808.z + (_e3808.w / _e3852));
                                if (_e3870 > 1f) {
                                    phi_12566_ = 1f;
                                    break;
                                }
                                let _e3885 = global.member_24;
                                let _e3886 = _e3885.xy;
                                let _e3888 = (_e3808.xy + (vec2<f32>(f32((_e3850 - (i32(floor((f32(_e3850) / f32(3i)))) * 3i))), f32((_e3850 / 3i))) * _e3886));
                                let _e3898 = global.member_25[3u];
                                let _e3900 = (_e3888 + (vec2<f32>((0.5f + (0.5f * _e3866.x)), (0.5f - (0.5f * _e3866.y))) * _e3886));
                                let _e3902 = global.member_22;
                                let _e3903 = _e3902.xy;
                                let _e3904 = (_e3903 * 0.5f);
                                let _e3905 = (_e3888 + _e3904);
                                let _e3907 = ((_e3888 + _e3886) - _e3904);
                                let _e3912 = vec4<f32>(_e3905.x, _e3905.y, _e3907.x, _e3907.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3916 = global.member_25[2u];
                                        let _e3917 = i32(_e3916);
                                        if (_e3917 > 0i) {
                                            let _e3922 = global.member_10[3u];
                                            let _e3930 = (fract((52.982918f * fract(dot((_e3437 + vec2((5.588238f * _e3922))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12549_ = vec2<f32>(cos(_e3930), sin(_e3930));
                                            phi_12547_ = 0f;
                                            phi_12546_ = 0f;
                                            phi_12545_ = 0i;
                                            loop {
                                                let _e3937 = phi_12549_;
                                                let _e3939 = phi_12547_;
                                                let _e3941 = phi_12546_;
                                                let _e3943 = phi_12545_;
                                                local_62 = _e3941;
                                                local_63 = _e3939;
                                                if (_e3943 < _e3917) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3947 = ((f32(_e3943) + 0.5f) * (1f / f32(_e3917)));
                                                    let _e3951 = (1f - (0.5f * _e3947));
                                                    let _e3956 = clamp((_e3900 + ((_e3937 * sqrt(_e3947)) * (_e3903 * _e3898))), _e3912.xy, _e3912.zw);
                                                    let _e3961 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3956.x, _e3956.y, _e3870).xy, _e3870);
                                                    phi_12549_ = vec2<f32>(((_e3937.x * -0.7373688f) - (_e3937.y * 0.6754903f)), ((_e3937.x * 0.6754903f) + (_e3937.y * -0.7373688f)));
                                                    phi_12547_ = (_e3939 + _e3951);
                                                    phi_12546_ = (_e3941 + (_e3951 * _e3961));
                                                    phi_12545_ = (_e3943 + 1i);
                                                }
                                            }
                                            let _e3976 = local_62;
                                            let _e3978 = local_63;
                                            phi_12548_ = (_e3976 / _e3978);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3983 = global.member_22[2u];
                                                let _e3984 = i32(_e3983);
                                                if (_e3984 <= 0i) {
                                                    let _e3988 = clamp(_e3900, _e3912.xy, _e3912.zw);
                                                    let _e3993 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3988.x, _e3988.y, _e3870).xy, _e3870);
                                                    phi_12544_ = _e3993;
                                                    break;
                                                }
                                                let _e3995 = ((_e3900 / _e3903) + vec2<f32>(0.5f, 0.5f));
                                                let _e3996 = floor(_e3995);
                                                let _e3997 = (_e3995 - _e3996);
                                                let _e3999 = (_e3984 == 1i);
                                                if _e3999 {
                                                    let _e4000 = (_e3997 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4000);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4000);
                                                    let _e4006 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3997) / _e4006) - vec2<f32>(1f, 1f));
                                                    let _e4010 = local[1i];
                                                    local_1[1i] = ((_e3997 / _e4010) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4014 = (_e3997 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4014);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4014);
                                                    let _e4022 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3997 * 2f)) / _e4022) - vec2<f32>(2f, 2f));
                                                    let _e4027 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3997) / _e4027);
                                                    let _e4030 = local[2i];
                                                    local_1[2i] = ((_e3997 / _e4030) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4035 = select(3i, 2i, _e3999);
                                                phi_12537_ = 0f;
                                                phi_12534_ = 0i;
                                                loop {
                                                    let _e4037 = phi_12537_;
                                                    let _e4039 = phi_12534_;
                                                    local_64 = _e4037;
                                                    if (_e4039 < _e4035) {
                                                        phi_12543_ = _e4037;
                                                        phi_12540_ = 0i;
                                                        loop {
                                                            let _e4042 = phi_12543_;
                                                            let _e4044 = phi_12540_;
                                                            local_78 = _e4042;
                                                            if (_e4044 < _e4035) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4048 = local_1[_e4044][0u];
                                                                let _e4051 = local_1[_e4039][1u];
                                                                let _e4057 = clamp((_e3903 * ((_e3996 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4048, _e4051))), _e3912.xy, _e3912.zw);
                                                                let _e4060 = local[_e4044][0u];
                                                                let _e4063 = local[_e4039][1u];
                                                                let _e4069 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4057.x, _e4057.y, _e3870).xy, _e3870);
                                                                phi_12543_ = (_e4042 + ((_e4060 * _e4063) * _e4069));
                                                                phi_12540_ = (_e4044 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4496 = local_78;
                                                        phi_12537_ = _e4496;
                                                        phi_12534_ = (_e4039 + 1i);
                                                    }
                                                }
                                                let _e4075 = local_64;
                                                phi_12544_ = (_e4075 * select(0.0069444445f, 0.0625f, _e3999));
                                                break;
                                            }
                                        }
                                        let _e4078 = phi_12544_;
                                        phi_12548_ = _e4078;
                                        break;
                                    }
                                }
                                let _e4080 = phi_12548_;
                                phi_12566_ = _e4080;
                                break;
                            }
                        }
                        let _e4082 = phi_12566_;
                        phi_12646_ = (_e3541 * _e4082);
                    }
                    let _e4085 = phi_12646_;
                    let _e4087 = normalize((_e3520 + _e1252));
                    let _e4089 = clamp(dot(_e1242, _e3520), 0f, 1f);
                    let _e4091 = clamp(dot(_e1242, _e4087), 0f, 1f);
                    let _e4097 = (_e2963 + (_e3000 * pow((1f - clamp(dot(_e1252, _e4087), 0f, 1f)), 5f)));
                    let _e4100 = (((_e4091 * _e4091) * _e3005) + 1f);
                    local_76 = (_e3488 + (((((vec3<f32>(1f, 1f, 1f) - _e4097) * _e2961) + ((_e4097 * ((_e3003 / ((3.1415927f * _e4100) * _e4100)) * (0.5f / max(((_e4089 * _e3015) + (_e2995 * sqrt((((_e4089 * _e4089) * _e3012) + _e3003)))), 0.00001f)))) * 3.1415927f)) * _e4089) * _e4085));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4463 = local_76;
                    phi_12648_ = _e4463;
                    phi_12529_ = (_e3490 + bitcast<u32>(1i));
                }
            }
            let _e4507 = local_79;
            phi_12703_ = _e4507;
        }
        let _e4125 = phi_12703_;
        phi_12700_ = _e4125;
    }
    let _e4127 = phi_12700_;
    let _e4130 = global_9.member_1[1u];
    let _e4134 = global_9.member_5;
    let _e4136 = textureSample(global_30, global_6, _e273);
    let _e4139 = global_28;
    let _e4145 = -(length(_e1251));
    let _e4148 = global.member_7[3u];
    let _e4154 = global.member_9[3u];
    phi_12749_ = (1f - exp((_e4145 * _e4148)));
    if (_e4154 != 0f) {
        let _e4158 = (_e4154 * (_e1250 - _e1249).y);
        if (abs(_e4158) < 0.0001f) {
            phi_12746_ = (1f - (0.5f * _e4158));
        } else {
            phi_12746_ = ((1f - exp(min(-(_e4158), 60f))) / _e4158);
        }
        let _e4169 = phi_12746_;
        let _e4173 = global.member_6[1u];
        let _e4176 = global.member_6[3u];
        phi_12749_ = (1f - exp(((_e4145 * (_e4148 * exp(min((-(_e4154) * (_e4173 - _e4176)), 30f)))) * _e4169)));
    }
    let _e4187 = phi_12749_;
    let _e4189 = global.member_7;
    let _e4192 = mix((mix(_e4127, _e2037, vec3(_e4130)) + ((_e4134.xyz * _e4136.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4139.yzw))), _e4189.xyz, vec3(_e4187));
    let _e4195 = global.member_33[3u];
    phi_12750_ = _e4192;
    if (_e4195 > 0.5f) {
        phi_12750_ = (_e4192 / (vec3<f32>(1f, 1f, 1f) + _e4192));
    }
    let _e4200 = phi_12750_;
    global_31 = vec4<f32>(_e4200.x, _e4200.y, _e4200.z, ((_e441 * _e444) * _e431.w));
    let _e4205 = global_33;
    let _e4206 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4206.w <= 0f) {
                phi_12751_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12751_ = (((_e4206.xy / vec2(_e4206.w)) - (_e4205.xy / vec2(_e4205.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4220 = phi_12751_;
    global_32 = _e4220;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_26 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}
